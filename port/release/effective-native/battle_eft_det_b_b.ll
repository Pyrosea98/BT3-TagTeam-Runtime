; ModuleID = '/src/src/battle/eft_det_b_b.c'
source_filename = "/src/src/battle/eft_det_b_b.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.StgNavNode = type { %struct.StgNavPoint, i32, i32, [2 x i32], [8 x i16] }
%struct.StgNavPoint = type { [4 x float] }
%struct.StgColVec = type { float, float, float, float }
%struct.StgNavEntry = type { i32, i32, i32 }

@gStgNav = external local_unnamed_addr global i32, align 4
@gCommonRes = external local_unnamed_addr global i32, align 4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @StgNav_IsReady() local_unnamed_addr #0 !dbg !72 {
  %1 = load ptr addrspace(271), ptr @gStgNav, align 4, !dbg !75
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !77
  br i1 %2, label %11, label %3, !dbg !78

3:                                                ; preds = %0
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 4, !dbg !79
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !79
  %6 = icmp eq i32 %5, 0, !dbg !81
  br i1 %6, label %11, label %7, !dbg !82

7:                                                ; preds = %3
  %8 = tail call i32 @BtlStage_IsReady() #7, !dbg !83
  %9 = icmp ne i32 %8, 0, !dbg !84
  %10 = zext i1 %9 to i32, !dbg !85
  br label %11, !dbg !86

11:                                               ; preds = %3, %0, %7
  %12 = phi i32 [ 0, %0 ], [ %10, %7 ], [ 0, %3 ], !dbg !87
  ret i32 %12, !dbg !88
}

; Function Attrs: noimplicitfloat
declare !dbg !89 dso_local i32 @BtlStage_IsReady() local_unnamed_addr #1

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 -3, 1) i32 @StgNav_Bind() local_unnamed_addr #2 !dbg !90 {
  %1 = load ptr addrspace(271), ptr @gStgNav, align 4, !dbg !96
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 4, !dbg !98
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !98
  %4 = icmp eq i32 %3, 1, !dbg !99
  br i1 %4, label %27, label %5, !dbg !100

5:                                                ; preds = %0
  %6 = load ptr addrspace(271), ptr @gCommonRes, align 4, !dbg !101
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 36, !dbg !102
  %8 = load ptr addrspace(271), ptr addrspace(271) %7, align 4, !dbg !103
    #dbg_value(ptr addrspace(271) %8, !92, !DIExpression(), !104)
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 64, !dbg !105
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !106
    #dbg_value(i32 %10, !93, !DIExpression(), !104)
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 68, !dbg !107
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !108
    #dbg_value(i32 %12, !94, !DIExpression(), !104)
    #dbg_value(!DIArgList(ptr addrspace(271) %8, i32 %10), !95, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 2, DW_OP_shr, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_constu, 4, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !104)
  %13 = icmp eq i32 %12, %10, !dbg !109
  br i1 %13, label %27, label %14, !dbg !111

14:                                               ; preds = %5
  %15 = lshr i32 %10, 2, !dbg !112
    #dbg_value(!DIArgList(ptr addrspace(271) %8, i32 %15), !95, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_constu, 4, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !104)
  %16 = getelementptr inbounds nuw i32, ptr addrspace(271) %8, i32 %15, !dbg !113
    #dbg_value(ptr addrspace(271) %16, !95, !DIExpression(), !104)
  store ptr addrspace(271) %16, ptr addrspace(271) %1, align 4, !dbg !114
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 16, !dbg !115
  %18 = load ptr addrspace(271), ptr @gStgNav, align 4, !dbg !116
  %19 = load ptr addrspace(271), ptr addrspace(271) %18, align 4, !dbg !117
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 12, !dbg !118
  store ptr addrspace(271) %17, ptr addrspace(271) %20, align 4, !dbg !119
  %21 = load ptr addrspace(271), ptr @gStgNav, align 4, !dbg !120
  %22 = load ptr addrspace(271), ptr addrspace(271) %21, align 4, !dbg !122
  %23 = load i32, ptr addrspace(271) %22, align 4, !dbg !123
  %24 = icmp eq i32 %23, 1, !dbg !124
  br i1 %24, label %25, label %27, !dbg !125

25:                                               ; preds = %14
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 4, !dbg !126
  store i32 1, ptr addrspace(271) %26, align 4, !dbg !127
  br label %27, !dbg !128

27:                                               ; preds = %14, %5, %0, %25
  %28 = phi i32 [ 0, %25 ], [ -1, %0 ], [ -2, %5 ], [ -3, %14 ], !dbg !104
  ret i32 %28, !dbg !129
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgNav_Term() local_unnamed_addr #0 !dbg !130 {
  %1 = load ptr addrspace(271), ptr @gStgNav, align 4, !dbg !133
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !135
  br i1 %2, label %27, label %3, !dbg !136

3:                                                ; preds = %0
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 12, !dbg !137
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !137
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !140
  br i1 %6, label %12, label %7, !dbg !141

7:                                                ; preds = %3
  %8 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !142
  tail call void @Heap_Free(ptr noundef %8) #7, !dbg !144
  %9 = load ptr addrspace(271), ptr @gStgNav, align 4, !dbg !145
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 12, !dbg !146
  store ptr addrspace(271) null, ptr addrspace(271) %10, align 4, !dbg !147
  %11 = load ptr addrspace(271), ptr @gStgNav, align 4, !dbg !148
  br label %12, !dbg !150

12:                                               ; preds = %7, %3
  %13 = phi ptr addrspace(271) [ %11, %7 ], [ %1, %3 ], !dbg !148
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 16, !dbg !151
  %15 = load ptr addrspace(271), ptr addrspace(271) %14, align 4, !dbg !151
  %16 = icmp eq ptr addrspace(271) %15, null, !dbg !152
  br i1 %16, label %22, label %17, !dbg !153

17:                                               ; preds = %12
  %18 = addrspacecast ptr addrspace(271) %15 to ptr, !dbg !154
  tail call void @Heap_Free(ptr noundef %18) #7, !dbg !156
  %19 = load ptr addrspace(271), ptr @gStgNav, align 4, !dbg !157
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 16, !dbg !158
  store ptr addrspace(271) null, ptr addrspace(271) %20, align 4, !dbg !159
  %21 = load ptr addrspace(271), ptr @gStgNav, align 4, !dbg !160
  br label %22, !dbg !162

22:                                               ; preds = %17, %12
  %23 = phi ptr addrspace(271) [ %21, %17 ], [ %13, %12 ], !dbg !160
  %24 = icmp eq ptr addrspace(271) %23, null, !dbg !163
  br i1 %24, label %27, label %25, !dbg !164

25:                                               ; preds = %22
  %26 = addrspacecast ptr addrspace(271) %23 to ptr, !dbg !165
  tail call void @Heap_Free(ptr noundef %26) #7, !dbg !167
  store ptr addrspace(271) null, ptr @gStgNav, align 4, !dbg !168
  br label %27, !dbg !169

27:                                               ; preds = %22, %25, %0
  ret void, !dbg !170
}

; Function Attrs: noimplicitfloat
declare !dbg !171 dso_local void @Heap_Free(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgNav_Rebind() local_unnamed_addr #0 !dbg !176 {
  %1 = load ptr addrspace(271), ptr @gStgNav, align 4, !dbg !177
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !180
  br i1 %2, label %78, label %3, !dbg !181

3:                                                ; preds = %0
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 4, !dbg !182
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !182
  %6 = icmp eq i32 %5, 0, !dbg !183
  br i1 %6, label %78, label %7, !dbg !184

7:                                                ; preds = %3
  %8 = tail call i32 @BtlStage_IsReady() #7, !dbg !185
  %9 = icmp eq i32 %8, 0, !dbg !186
  br i1 %9, label %78, label %10, !dbg !187

10:                                               ; preds = %7
  %11 = load ptr addrspace(271), ptr @gStgNav, align 4, !dbg !188
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 4, !dbg !190
  store i32 0, ptr addrspace(271) %12, align 4, !dbg !191
  %13 = load ptr addrspace(271), ptr @gStgNav, align 4, !dbg !192
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 4, !dbg !195
  %15 = load i32, ptr addrspace(271) %14, align 4, !dbg !195
  %16 = icmp eq i32 %15, 1, !dbg !196
  br i1 %16, label %78, label %17, !dbg !197

17:                                               ; preds = %10
  %18 = load ptr addrspace(271), ptr @gCommonRes, align 4, !dbg !198
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 36, !dbg !199
  %20 = load ptr addrspace(271), ptr addrspace(271) %19, align 4, !dbg !200
    #dbg_value(ptr addrspace(271) %20, !92, !DIExpression(), !201)
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 64, !dbg !202
  %22 = load i32, ptr addrspace(271) %21, align 4, !dbg !203
    #dbg_value(i32 %22, !93, !DIExpression(), !201)
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 68, !dbg !204
  %24 = load i32, ptr addrspace(271) %23, align 4, !dbg !205
    #dbg_value(i32 %24, !94, !DIExpression(), !201)
    #dbg_value(!DIArgList(ptr addrspace(271) %20, i32 %22), !95, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 2, DW_OP_shr, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_constu, 4, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !201)
  %25 = icmp eq i32 %24, %22, !dbg !206
  br i1 %25, label %78, label %26, !dbg !207

26:                                               ; preds = %17
  %27 = lshr i32 %22, 2, !dbg !208
    #dbg_value(!DIArgList(ptr addrspace(271) %20, i32 %27), !95, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_constu, 4, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !201)
  %28 = getelementptr inbounds nuw i32, ptr addrspace(271) %20, i32 %27, !dbg !209
    #dbg_value(ptr addrspace(271) %28, !95, !DIExpression(), !201)
  store ptr addrspace(271) %28, ptr addrspace(271) %13, align 4, !dbg !210
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 16, !dbg !211
  %30 = load ptr addrspace(271), ptr @gStgNav, align 4, !dbg !212
  %31 = load ptr addrspace(271), ptr addrspace(271) %30, align 4, !dbg !213
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 12, !dbg !214
  store ptr addrspace(271) %29, ptr addrspace(271) %32, align 4, !dbg !215
  %33 = load ptr addrspace(271), ptr @gStgNav, align 4, !dbg !216
  %34 = load ptr addrspace(271), ptr addrspace(271) %33, align 4, !dbg !217
  %35 = load i32, ptr addrspace(271) %34, align 4, !dbg !218
  %36 = icmp eq i32 %35, 1, !dbg !219
  br i1 %36, label %37, label %78, !dbg !220

37:                                               ; preds = %26
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 4, !dbg !221
  store i32 1, ptr addrspace(271) %38, align 4, !dbg !222
    #dbg_value(i32 -1, !223, !DIExpression(), !229)
  %39 = load ptr addrspace(271), ptr @gStgNav, align 4, !dbg !232
  %40 = icmp eq ptr addrspace(271) %39, null, !dbg !235
  br i1 %40, label %78, label %41, !dbg !236

41:                                               ; preds = %37
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 4, !dbg !237
  %43 = load i32, ptr addrspace(271) %42, align 4, !dbg !237
  %44 = icmp eq i32 %43, 0, !dbg !238
  br i1 %44, label %78, label %45, !dbg !239

45:                                               ; preds = %41
  %46 = tail call i32 @BtlStage_IsReady() #7, !dbg !240
  %47 = icmp eq i32 %46, 0, !dbg !241
  br i1 %47, label %78, label %48, !dbg !242

48:                                               ; preds = %45
  %49 = load ptr addrspace(271), ptr @gStgNav, align 4, !dbg !243
  %50 = load ptr addrspace(271), ptr addrspace(271) %49, align 4, !dbg !244
    #dbg_value(ptr addrspace(271) poison, !228, !DIExpression(), !229)
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 4, !dbg !245
  %52 = load i32, ptr addrspace(271) %51, align 4, !dbg !245
  %53 = icmp eq i32 %52, 0, !dbg !247
  br i1 %53, label %78, label %54, !dbg !248

54:                                               ; preds = %48
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 12, !dbg !249
  %56 = load ptr addrspace(271), ptr addrspace(271) %55, align 4, !dbg !250
    #dbg_value(ptr addrspace(271) %56, !228, !DIExpression(), !229)
  br label %57, !dbg !248

57:                                               ; preds = %69, %54
  %58 = phi ptr addrspace(271) [ %50, %54 ], [ %70, %69 ]
  %59 = phi ptr addrspace(271) [ %56, %54 ], [ %71, %69 ]
    #dbg_value(ptr addrspace(271) %59, !228, !DIExpression(), !229)
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 20, !dbg !251
  %61 = load i32, ptr addrspace(271) %60, align 4, !dbg !251
  %62 = icmp eq i32 %61, -1, !dbg !254
  br i1 %62, label %69, label %63, !dbg !255

63:                                               ; preds = %57
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 16, !dbg !256
  %65 = load i32, ptr addrspace(271) %64, align 4, !dbg !260
  %66 = or i32 %65, 2, !dbg !261
  store i32 %66, ptr addrspace(271) %64, align 4, !dbg !262
  %67 = load ptr addrspace(271), ptr @gStgNav, align 4, !dbg !263
  %68 = load ptr addrspace(271), ptr addrspace(271) %67, align 4, !dbg !264
  br label %69, !dbg !265

69:                                               ; preds = %63, %57
  %70 = phi ptr addrspace(271) [ %58, %57 ], [ %68, %63 ], !dbg !264
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 48, !dbg !266
    #dbg_value(ptr addrspace(271) %71, !228, !DIExpression(), !229)
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %70, i32 12, !dbg !267
  %73 = load ptr addrspace(271), ptr addrspace(271) %72, align 4, !dbg !267
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %70, i32 4, !dbg !245
  %75 = load i32, ptr addrspace(271) %74, align 4, !dbg !245
  %76 = getelementptr inbounds %struct.StgNavNode, ptr addrspace(271) %73, i32 %75, !dbg !263
  %77 = icmp eq ptr addrspace(271) %71, %76, !dbg !268
  br i1 %77, label %78, label %57, !dbg !269, !llvm.loop !270

78:                                               ; preds = %69, %26, %17, %10, %3, %0, %48, %45, %41, %37, %7
  ret void, !dbg !273
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgNav_BlockObj(i32 noundef %0) local_unnamed_addr #0 !dbg !224 {
    #dbg_value(i32 %0, !223, !DIExpression(), !274)
  %2 = load ptr addrspace(271), ptr @gStgNav, align 4, !dbg !275
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !277
  br i1 %3, label %45, label %4, !dbg !278

4:                                                ; preds = %1
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 4, !dbg !279
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !279
  %7 = icmp eq i32 %6, 0, !dbg !280
  br i1 %7, label %45, label %8, !dbg !281

8:                                                ; preds = %4
  %9 = tail call i32 @BtlStage_IsReady() #7, !dbg !282
  %10 = icmp eq i32 %9, 0, !dbg !283
  br i1 %10, label %45, label %11, !dbg !284

11:                                               ; preds = %8
  %12 = load ptr addrspace(271), ptr @gStgNav, align 4, !dbg !285
  %13 = load ptr addrspace(271), ptr addrspace(271) %12, align 4, !dbg !286
    #dbg_value(ptr addrspace(271) poison, !228, !DIExpression(), !274)
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 4, !dbg !287
  %15 = load i32, ptr addrspace(271) %14, align 4, !dbg !287
  %16 = icmp eq i32 %15, 0, !dbg !288
  br i1 %16, label %45, label %17, !dbg !289

17:                                               ; preds = %11
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 12, !dbg !290
  %19 = load ptr addrspace(271), ptr addrspace(271) %18, align 4, !dbg !291
    #dbg_value(ptr addrspace(271) %19, !228, !DIExpression(), !274)
  %20 = icmp eq i32 %0, -1
  br label %21, !dbg !289

21:                                               ; preds = %17, %36
  %22 = phi ptr addrspace(271) [ %13, %17 ], [ %37, %36 ]
  %23 = phi ptr addrspace(271) [ %19, %17 ], [ %38, %36 ]
    #dbg_value(ptr addrspace(271) %23, !228, !DIExpression(), !274)
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 20, !dbg !292
  %25 = load i32, ptr addrspace(271) %24, align 4, !dbg !292
  %26 = icmp ne i32 %25, -1, !dbg !293
  %27 = icmp eq i32 %0, %25
  %28 = or i1 %20, %27
  %29 = and i1 %26, %28, !dbg !294
  br i1 %29, label %30, label %36, !dbg !294

30:                                               ; preds = %21
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 16, !dbg !295
  %32 = load i32, ptr addrspace(271) %31, align 4, !dbg !296
  %33 = or i32 %32, 2, !dbg !297
  store i32 %33, ptr addrspace(271) %31, align 4, !dbg !298
  %34 = load ptr addrspace(271), ptr @gStgNav, align 4, !dbg !299
  %35 = load ptr addrspace(271), ptr addrspace(271) %34, align 4, !dbg !300
  br label %36, !dbg !301

36:                                               ; preds = %21, %30
  %37 = phi ptr addrspace(271) [ %22, %21 ], [ %35, %30 ], !dbg !300
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 48, !dbg !302
    #dbg_value(ptr addrspace(271) %38, !228, !DIExpression(), !274)
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 12, !dbg !303
  %40 = load ptr addrspace(271), ptr addrspace(271) %39, align 4, !dbg !303
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 4, !dbg !287
  %42 = load i32, ptr addrspace(271) %41, align 4, !dbg !287
  %43 = getelementptr inbounds %struct.StgNavNode, ptr addrspace(271) %40, i32 %42, !dbg !299
  %44 = icmp eq ptr addrspace(271) %38, %43, !dbg !304
  br i1 %44, label %45, label %21, !dbg !305, !llvm.loop !306

45:                                               ; preds = %36, %11, %4, %1, %8
  ret void, !dbg !309
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @StgNav_Init() local_unnamed_addr #0 !dbg !310 {
  %1 = load ptr addrspace(271), ptr @gStgNav, align 4, !dbg !311
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !313
  br i1 %2, label %3, label %61, !dbg !314

3:                                                ; preds = %0
  %4 = tail call ptr @Heap_Alloc(i32 noundef 20, i32 noundef 32, i32 noundef 0, i32 noundef 2) #7, !dbg !315
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !317
  store ptr addrspace(271) %5, ptr @gStgNav, align 4, !dbg !318
  %6 = tail call ptr @memset(ptr noundef %4, i32 noundef 0, i32 noundef 20) #7, !dbg !319
  %7 = load ptr addrspace(271), ptr @gStgNav, align 4, !dbg !320
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 4, !dbg !321
  store i32 0, ptr addrspace(271) %8, align 4, !dbg !322
  %9 = load ptr addrspace(271), ptr @gStgNav, align 4, !dbg !323
  store ptr addrspace(271) null, ptr addrspace(271) %9, align 4, !dbg !324
  %10 = load ptr addrspace(271), ptr @gStgNav, align 4, !dbg !325
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 12, !dbg !326
  store ptr addrspace(271) null, ptr addrspace(271) %11, align 4, !dbg !327
  %12 = load ptr addrspace(271), ptr @gStgNav, align 4, !dbg !328
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 16, !dbg !329
  store ptr addrspace(271) null, ptr addrspace(271) %13, align 4, !dbg !330
  %14 = tail call i32 @Battle_GetStage() #7, !dbg !331
  %15 = load ptr addrspace(271), ptr @gStgNav, align 4, !dbg !332
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 8, !dbg !333
  store i32 %14, ptr addrspace(271) %16, align 4, !dbg !334
  %17 = tail call ptr @Heap_Alloc(i32 noundef 3072, i32 noundef 32, i32 noundef 0, i32 noundef 2) #7, !dbg !335
  %18 = addrspacecast ptr %17 to ptr addrspace(271), !dbg !336
  %19 = load ptr addrspace(271), ptr @gStgNav, align 4, !dbg !337
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 12, !dbg !338
  store ptr addrspace(271) %18, ptr addrspace(271) %20, align 4, !dbg !339
  %21 = load ptr addrspace(271), ptr @gStgNav, align 4, !dbg !340
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 12, !dbg !341
  %23 = load ptr addrspace(271), ptr addrspace(271) %22, align 4, !dbg !341
  %24 = addrspacecast ptr addrspace(271) %23 to ptr, !dbg !340
  %25 = tail call ptr @memset(ptr noundef %24, i32 noundef 0, i32 noundef 3072) #7, !dbg !342
  %26 = tail call ptr @Heap_Alloc(i32 noundef 3072, i32 noundef 32, i32 noundef 0, i32 noundef 2) #7, !dbg !343
  %27 = addrspacecast ptr %26 to ptr addrspace(271), !dbg !344
  %28 = load ptr addrspace(271), ptr @gStgNav, align 4, !dbg !345
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 16, !dbg !346
  store ptr addrspace(271) %27, ptr addrspace(271) %29, align 4, !dbg !347
  %30 = load ptr addrspace(271), ptr @gStgNav, align 4, !dbg !348
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 16, !dbg !349
  %32 = load ptr addrspace(271), ptr addrspace(271) %31, align 4, !dbg !349
  %33 = addrspacecast ptr addrspace(271) %32 to ptr, !dbg !348
  %34 = tail call ptr @memset(ptr noundef %33, i32 noundef 0, i32 noundef 3072) #7, !dbg !350
  %35 = load ptr addrspace(271), ptr @gStgNav, align 4, !dbg !351
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 4, !dbg !353
  %37 = load i32, ptr addrspace(271) %36, align 4, !dbg !353
  %38 = icmp eq i32 %37, 1, !dbg !354
  br i1 %38, label %61, label %39, !dbg !355

39:                                               ; preds = %3
  %40 = load ptr addrspace(271), ptr @gCommonRes, align 4, !dbg !356
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 36, !dbg !357
  %42 = load ptr addrspace(271), ptr addrspace(271) %41, align 4, !dbg !358
    #dbg_value(ptr addrspace(271) %42, !92, !DIExpression(), !359)
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 64, !dbg !360
  %44 = load i32, ptr addrspace(271) %43, align 4, !dbg !361
    #dbg_value(i32 %44, !93, !DIExpression(), !359)
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 68, !dbg !362
  %46 = load i32, ptr addrspace(271) %45, align 4, !dbg !363
    #dbg_value(i32 %46, !94, !DIExpression(), !359)
    #dbg_value(!DIArgList(ptr addrspace(271) %42, i32 %44), !95, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 2, DW_OP_shr, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_constu, 4, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !359)
  %47 = icmp eq i32 %46, %44, !dbg !364
  br i1 %47, label %61, label %48, !dbg !365

48:                                               ; preds = %39
  %49 = lshr i32 %44, 2, !dbg !366
    #dbg_value(!DIArgList(ptr addrspace(271) %42, i32 %49), !95, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_constu, 4, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !359)
  %50 = getelementptr inbounds nuw i32, ptr addrspace(271) %42, i32 %49, !dbg !367
    #dbg_value(ptr addrspace(271) %50, !95, !DIExpression(), !359)
  store ptr addrspace(271) %50, ptr addrspace(271) %35, align 4, !dbg !368
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 16, !dbg !369
  %52 = load ptr addrspace(271), ptr @gStgNav, align 4, !dbg !370
  %53 = load ptr addrspace(271), ptr addrspace(271) %52, align 4, !dbg !371
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %53, i32 12, !dbg !372
  store ptr addrspace(271) %51, ptr addrspace(271) %54, align 4, !dbg !373
  %55 = load ptr addrspace(271), ptr @gStgNav, align 4, !dbg !374
  %56 = load ptr addrspace(271), ptr addrspace(271) %55, align 4, !dbg !375
  %57 = load i32, ptr addrspace(271) %56, align 4, !dbg !376
  %58 = icmp eq i32 %57, 1, !dbg !377
  br i1 %58, label %59, label %61, !dbg !378

59:                                               ; preds = %48
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %55, i32 4, !dbg !379
  store i32 1, ptr addrspace(271) %60, align 4, !dbg !380
  br label %61, !dbg !381

61:                                               ; preds = %59, %48, %39, %3, %0
  ret i32 undef, !dbg !382
}

; Function Attrs: noimplicitfloat
declare !dbg !383 dso_local ptr @Heap_Alloc(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !386 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !389 dso_local i32 @Battle_GetStage() local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @StgNav_FindNearest(ptr noundef %0) local_unnamed_addr #0 !dbg !390 {
  %2 = alloca %struct.StgColVec, align 16, !DIAssignID !404
    #dbg_assign(i1 poison, !396, !DIExpression(), !404, ptr %2, !DIExpression(), !405)
    #dbg_value(ptr %0, !395, !DIExpression(), !405)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #8, !dbg !406
    #dbg_value(i32 -1, !397, !DIExpression(), !405)
    #dbg_value(float 1.000000e+04, !398, !DIExpression(), !405)
    #dbg_value(i32 0, !399, !DIExpression(), !405)
  %3 = load ptr addrspace(271), ptr @gStgNav, align 4, !dbg !407
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 4, !dbg !408
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4, !dbg !409
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !409
  %7 = icmp sgt i32 %6, 0, !dbg !410
  br i1 %7, label %8, label %36, !dbg !411

8:                                                ; preds = %1, %28
  %9 = phi ptr addrspace(271) [ %29, %28 ], [ %4, %1 ]
  %10 = phi i32 [ %31, %28 ], [ -1, %1 ]
  %11 = phi float [ %30, %28 ], [ 1.000000e+04, %1 ]
  %12 = phi i32 [ %32, %28 ], [ 0, %1 ]
    #dbg_value(i32 %10, !397, !DIExpression(), !405)
    #dbg_value(float %11, !398, !DIExpression(), !405)
    #dbg_value(i32 %12, !399, !DIExpression(), !405)
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 12, !dbg !412
  %14 = load ptr addrspace(271), ptr addrspace(271) %13, align 4, !dbg !412
  %15 = getelementptr inbounds nuw %struct.StgNavNode, ptr addrspace(271) %14, i32 %12, !dbg !413
    #dbg_value(ptr addrspace(271) %15, !400, !DIExpression(), !414)
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 16, !dbg !415
  %17 = load i32, ptr addrspace(271) %16, align 4, !dbg !415
  %18 = and i32 %17, 1, !dbg !417
  %19 = icmp eq i32 %18, 0, !dbg !418
  br i1 %19, label %20, label %28, !dbg !419

20:                                               ; preds = %8
  %21 = addrspacecast ptr addrspace(271) %15 to ptr, !dbg !420
  call void @Vec3_Sub(ptr noundef nonnull %2, ptr noundef %0, ptr noundef %21) #7, !dbg !421
  %22 = call float @Vec3_Length(ptr noundef nonnull %2) #7, !dbg !422
    #dbg_value(float %22, !403, !DIExpression(), !414)
  %23 = fcmp olt float %11, %22, !dbg !423
  %24 = select i1 %23, float %11, float %22, !dbg !425
  %25 = select i1 %23, i32 %10, i32 %12, !dbg !425
  %26 = load ptr addrspace(271), ptr @gStgNav, align 4, !dbg !407
  %27 = load ptr addrspace(271), ptr addrspace(271) %26, align 4, !dbg !408
  br label %28, !dbg !425

28:                                               ; preds = %20, %8
  %29 = phi ptr addrspace(271) [ %9, %8 ], [ %27, %20 ], !dbg !408
  %30 = phi float [ %11, %8 ], [ %24, %20 ], !dbg !405
  %31 = phi i32 [ %10, %8 ], [ %25, %20 ], !dbg !405
    #dbg_value(i32 %31, !397, !DIExpression(), !405)
    #dbg_value(float %30, !398, !DIExpression(), !405)
  %32 = add nuw nsw i32 %12, 1, !dbg !426
    #dbg_value(i32 %32, !399, !DIExpression(), !405)
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 4, !dbg !409
  %34 = load i32, ptr addrspace(271) %33, align 4, !dbg !409
  %35 = icmp slt i32 %32, %34, !dbg !427
  br i1 %35, label %8, label %36, !dbg !428, !llvm.loop !429

36:                                               ; preds = %28, %1
  %37 = phi i32 [ -1, %1 ], [ %31, %28 ], !dbg !432
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #8, !dbg !433
  ret i32 %37, !dbg !434
}

; Function Attrs: noimplicitfloat
declare !dbg !435 dso_local void @Vec3_Sub(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !438 dso_local float @Vec3_Length(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgNavNode_Clear(ptr noundef %0) local_unnamed_addr #0 !dbg !441 {
    #dbg_value(ptr %0, !446, !DIExpression(), !449)
  tail call void @Vec4_Set(ptr noundef %0, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00) #7, !dbg !450
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !451
  store i32 0, ptr %2, align 4, !dbg !452
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !453
  store i32 -1, ptr %3, align 4, !dbg !454
    #dbg_value(i32 2, !447, !DIExpression(), !449)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 24
    #dbg_value(i32 2, !447, !DIExpression(), !449)
    #dbg_value(i64 2, !447, !DIExpression(), !449)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !455
  store i32 -1, ptr %5, align 4, !dbg !458
    #dbg_value(i64 1, !447, !DIExpression(), !449)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 28, !dbg !455
  store i32 0, ptr %6, align 4, !dbg !459
    #dbg_value(i64 0, !447, !DIExpression(), !449)
  store i32 0, ptr %4, align 4, !dbg !460
    #dbg_value(i64 -1, !447, !DIExpression(), !449)
    #dbg_value(i32 7, !447, !DIExpression(), !449)
    #dbg_value(i64 7, !447, !DIExpression(), !449)
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 46, !dbg !461
  store i16 -1, ptr %7, align 2, !dbg !464
    #dbg_value(i64 6, !447, !DIExpression(), !449)
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 44, !dbg !461
  store i16 -1, ptr %8, align 4, !dbg !465
    #dbg_value(i64 5, !447, !DIExpression(), !449)
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 42, !dbg !461
  store i16 -1, ptr %9, align 2, !dbg !466
    #dbg_value(i64 4, !447, !DIExpression(), !449)
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !461
  store i16 -1, ptr %10, align 4, !dbg !467
    #dbg_value(i64 3, !447, !DIExpression(), !449)
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 38, !dbg !461
  store i16 -1, ptr %11, align 2, !dbg !468
    #dbg_value(i64 2, !447, !DIExpression(), !449)
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !461
  store i16 -1, ptr %12, align 4, !dbg !469
    #dbg_value(i64 1, !447, !DIExpression(), !449)
    #dbg_value(i64 0, !447, !DIExpression(), !449)
    #dbg_value(i64 -1, !447, !DIExpression(), !449)
  ret void, !dbg !470
}

; Function Attrs: noimplicitfloat
declare !dbg !471 dso_local void @Vec4_Set(ptr noundef, float noundef, float noundef, float noundef, float noundef) local_unnamed_addr #1

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @StgNav_SwapEntries(ptr noundef captures(none) %0, ptr noundef captures(none) %1) local_unnamed_addr #4 !dbg !474 {
  %3 = alloca %struct.StgNavEntry, align 4, !DIAssignID !489
    #dbg_assign(i1 poison, !488, !DIExpression(), !489, ptr %3, !DIExpression(), !490)
    #dbg_value(ptr %0, !486, !DIExpression(), !490)
    #dbg_value(ptr %1, !487, !DIExpression(), !490)
  call void @llvm.lifetime.start.p0(ptr nonnull %3), !dbg !491
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(12) %3, ptr noundef nonnull align 4 dereferenceable(12) %0, i64 12, i1 false), !dbg !492, !DIAssignID !493
    #dbg_assign(i1 poison, !488, !DIExpression(), !493, ptr %3, !DIExpression(), !490)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(12) %0, ptr noundef nonnull align 4 dereferenceable(12) %1, i64 12, i1 false), !dbg !494
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(12) %1, ptr noundef nonnull align 4 dereferenceable(12) %3, i64 12, i1 false), !dbg !495
  call void @llvm.lifetime.end.p0(ptr nonnull %3), !dbg !496
  ret void, !dbg !497
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #5

; Function Attrs: nofree noimplicitfloat nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @StgNav_SortEntries(i32 noundef %0, i32 noundef %1, ptr noundef captures(none) %2) local_unnamed_addr #6 !dbg !498 {
  %4 = alloca %struct.StgNavEntry, align 4, !DIAssignID !514
  %5 = alloca %struct.StgNavEntry, align 4, !DIAssignID !515
  %6 = alloca %struct.StgNavEntry, align 4, !DIAssignID !516
    #dbg_value(i32 %0, !502, !DIExpression(), !517)
    #dbg_value(i32 %1, !503, !DIExpression(), !517)
    #dbg_value(ptr %2, !504, !DIExpression(), !517)
  %7 = icmp slt i32 %0, %1, !dbg !518
  br i1 %7, label %8, label %41, !dbg !520

8:                                                ; preds = %3
  %9 = sext i32 %1 to i64, !dbg !521
  br label %10, !dbg !521

10:                                               ; preds = %8, %35
  %11 = phi i32 [ %39, %35 ], [ %0, %8 ]
    #dbg_value(i32 %11, !502, !DIExpression(), !517)
  %12 = sext i32 %11 to i64, !dbg !522
  %13 = getelementptr inbounds %struct.StgNavEntry, ptr %2, i64 %12, !dbg !522
  %14 = add nsw i32 %11, %1, !dbg !523
  %15 = sdiv i32 %14, 2, !dbg !524
  %16 = sext i32 %15 to i64, !dbg !525
  %17 = getelementptr inbounds %struct.StgNavEntry, ptr %2, i64 %16, !dbg !525
    #dbg_assign(i1 poison, !488, !DIExpression(), !516, ptr %6, !DIExpression(), !526)
    #dbg_value(ptr %13, !486, !DIExpression(), !526)
    #dbg_value(ptr %17, !487, !DIExpression(), !526)
  call void @llvm.lifetime.start.p0(ptr nonnull %6), !dbg !528
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(12) %6, ptr noundef nonnull align 4 dereferenceable(12) %13, i64 12, i1 false), !dbg !529, !DIAssignID !530
    #dbg_assign(i1 poison, !488, !DIExpression(), !530, ptr %6, !DIExpression(), !526)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(12) %13, ptr noundef nonnull align 4 dereferenceable(12) %17, i64 12, i1 false), !dbg !531
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(12) %17, ptr noundef nonnull align 4 dereferenceable(12) %6, i64 12, i1 false), !dbg !532
  call void @llvm.lifetime.end.p0(ptr nonnull %6), !dbg !533
    #dbg_value(i32 %11, !505, !DIExpression(), !517)
    #dbg_value(i32 %11, !506, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !517)
  %18 = getelementptr inbounds nuw i8, ptr %13, i64 8
  br label %19, !dbg !521

19:                                               ; preds = %10, %32
  %20 = phi i64 [ %12, %10 ], [ %22, %32 ]
  %21 = phi i32 [ %11, %10 ], [ %33, %32 ]
  %22 = add nsw i64 %20, 1, !dbg !534
    #dbg_value(i32 %21, !505, !DIExpression(), !517)
  %23 = getelementptr inbounds %struct.StgNavEntry, ptr %2, i64 %22, !dbg !535
  %24 = getelementptr inbounds nuw i8, ptr %23, i64 8, !dbg !536
  %25 = load i32, ptr %24, align 4, !dbg !536
  %26 = load i32, ptr %18, align 4, !dbg !537
  %27 = icmp sgt i32 %25, %26, !dbg !538
  br i1 %27, label %28, label %32, !dbg !539

28:                                               ; preds = %19
    #dbg_value(ptr %23, !507, !DIExpression(), !540)
  %29 = add nsw i32 %21, 1, !dbg !541
    #dbg_value(i32 %29, !505, !DIExpression(), !517)
  %30 = sext i32 %29 to i64, !dbg !542
  %31 = getelementptr inbounds %struct.StgNavEntry, ptr %2, i64 %30, !dbg !543
    #dbg_value(ptr %31, !513, !DIExpression(), !540)
    #dbg_assign(i1 poison, !488, !DIExpression(), !515, ptr %5, !DIExpression(), !544)
    #dbg_value(ptr %31, !486, !DIExpression(), !544)
    #dbg_value(ptr %23, !487, !DIExpression(), !544)
  call void @llvm.lifetime.start.p0(ptr nonnull %5), !dbg !546
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(12) %5, ptr noundef nonnull align 4 dereferenceable(12) %31, i64 12, i1 false), !dbg !547, !DIAssignID !548
    #dbg_assign(i1 poison, !488, !DIExpression(), !548, ptr %5, !DIExpression(), !544)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(12) %31, ptr noundef nonnull align 4 dereferenceable(12) %23, i64 12, i1 false), !dbg !549
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(12) %23, ptr noundef nonnull align 4 dereferenceable(12) %5, i64 12, i1 false), !dbg !550
  call void @llvm.lifetime.end.p0(ptr nonnull %5), !dbg !551
  br label %32, !dbg !552

32:                                               ; preds = %19, %28
  %33 = phi i32 [ %29, %28 ], [ %21, %19 ], !dbg !517
    #dbg_value(i32 %33, !505, !DIExpression(), !517)
    #dbg_value(i64 %22, !506, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !517)
  %34 = icmp slt i64 %22, %9, !dbg !553
  br i1 %34, label %19, label %35, !dbg !554, !llvm.loop !555

35:                                               ; preds = %32
  %36 = sext i32 %33 to i64, !dbg !558
  %37 = getelementptr inbounds %struct.StgNavEntry, ptr %2, i64 %36, !dbg !558
    #dbg_assign(i1 poison, !488, !DIExpression(), !514, ptr %4, !DIExpression(), !559)
    #dbg_value(ptr %37, !486, !DIExpression(), !559)
    #dbg_value(ptr %13, !487, !DIExpression(), !559)
  call void @llvm.lifetime.start.p0(ptr nonnull %4), !dbg !561
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(12) %4, ptr noundef nonnull align 4 dereferenceable(12) %37, i64 12, i1 false), !dbg !562, !DIAssignID !563
    #dbg_assign(i1 poison, !488, !DIExpression(), !563, ptr %4, !DIExpression(), !559)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(12) %37, ptr noundef nonnull align 4 dereferenceable(12) %13, i64 12, i1 false), !dbg !564
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(12) %13, ptr noundef nonnull align 4 dereferenceable(12) %4, i64 12, i1 false), !dbg !565
  call void @llvm.lifetime.end.p0(ptr nonnull %4), !dbg !566
  %38 = add nsw i32 %33, -1, !dbg !567
  tail call void @StgNav_SortEntries(i32 noundef %11, i32 noundef %38, ptr noundef nonnull %2) #9, !dbg !568
  %39 = add nsw i32 %33, 1, !dbg !569
    #dbg_value(i32 %39, !502, !DIExpression(), !517)
    #dbg_value(i32 %1, !503, !DIExpression(), !517)
    #dbg_value(ptr %2, !504, !DIExpression(), !517)
  %40 = icmp slt i32 %39, %1, !dbg !570
  br i1 %40, label %10, label %41, !dbg !571

41:                                               ; preds = %35, %3
  ret void, !dbg !572
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgNav_FindPath(ptr noundef %0, ptr noundef %1, ptr noundef captures(none) initializes((256, 260)) %2) local_unnamed_addr #0 !dbg !573 {
  %4 = alloca %struct.StgColVec, align 16, !DIAssignID !603
  %5 = alloca %struct.StgColVec, align 16, !DIAssignID !604
    #dbg_value(ptr %0, !588, !DIExpression(), !605)
    #dbg_value(ptr %1, !589, !DIExpression(), !605)
    #dbg_value(ptr %2, !590, !DIExpression(), !605)
    #dbg_value(i32 0, !591, !DIExpression(), !605)
  %6 = getelementptr inbounds nuw i8, ptr %2, i64 256, !dbg !606
  store i32 0, ptr %6, align 4, !dbg !607
  %7 = load ptr addrspace(271), ptr @gStgNav, align 4, !dbg !608
  %8 = icmp eq ptr addrspace(271) %7, null, !dbg !611
  br i1 %8, label %228, label %9, !dbg !612

9:                                                ; preds = %3
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 4, !dbg !613
  %11 = load i32, ptr addrspace(271) %10, align 4, !dbg !613
  %12 = icmp eq i32 %11, 0, !dbg !614
  br i1 %12, label %228, label %13, !dbg !615

13:                                               ; preds = %9
  %14 = tail call i32 @BtlStage_IsReady() #7, !dbg !616
  %15 = icmp eq i32 %14, 0, !dbg !617
  br i1 %15, label %228, label %16, !dbg !618

16:                                               ; preds = %13
    #dbg_assign(i1 poison, !396, !DIExpression(), !604, ptr %5, !DIExpression(), !619)
    #dbg_value(ptr %0, !395, !DIExpression(), !619)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #8, !dbg !621
    #dbg_value(i32 -1, !397, !DIExpression(), !619)
    #dbg_value(float 1.000000e+04, !398, !DIExpression(), !619)
    #dbg_value(i32 0, !399, !DIExpression(), !619)
  %17 = load ptr addrspace(271), ptr @gStgNav, align 4, !dbg !622
  %18 = load ptr addrspace(271), ptr addrspace(271) %17, align 4, !dbg !623
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 4, !dbg !624
  %20 = load i32, ptr addrspace(271) %19, align 4, !dbg !624
  %21 = icmp sgt i32 %20, 0, !dbg !625
  br i1 %21, label %22, label %52, !dbg !626

22:                                               ; preds = %16, %43
  %23 = phi ptr addrspace(271) [ %44, %43 ], [ %17, %16 ]
  %24 = phi ptr addrspace(271) [ %45, %43 ], [ %18, %16 ]
  %25 = phi i32 [ %47, %43 ], [ -1, %16 ]
  %26 = phi float [ %46, %43 ], [ 1.000000e+04, %16 ]
  %27 = phi i32 [ %48, %43 ], [ 0, %16 ]
    #dbg_value(i32 %25, !397, !DIExpression(), !619)
    #dbg_value(float %26, !398, !DIExpression(), !619)
    #dbg_value(i32 %27, !399, !DIExpression(), !619)
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 12, !dbg !627
  %29 = load ptr addrspace(271), ptr addrspace(271) %28, align 4, !dbg !627
  %30 = getelementptr inbounds nuw %struct.StgNavNode, ptr addrspace(271) %29, i32 %27, !dbg !628
    #dbg_value(ptr addrspace(271) %30, !400, !DIExpression(), !629)
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 16, !dbg !630
  %32 = load i32, ptr addrspace(271) %31, align 4, !dbg !630
  %33 = and i32 %32, 1, !dbg !631
  %34 = icmp eq i32 %33, 0, !dbg !632
  br i1 %34, label %35, label %43, !dbg !633

35:                                               ; preds = %22
  %36 = addrspacecast ptr addrspace(271) %30 to ptr, !dbg !634
  call void @Vec3_Sub(ptr noundef nonnull %5, ptr noundef %0, ptr noundef %36) #7, !dbg !635
  %37 = call float @Vec3_Length(ptr noundef nonnull %5) #7, !dbg !636
    #dbg_value(float %37, !403, !DIExpression(), !629)
  %38 = fcmp olt float %26, %37, !dbg !637
  %39 = select i1 %38, float %26, float %37, !dbg !638
  %40 = select i1 %38, i32 %25, i32 %27, !dbg !638
  %41 = load ptr addrspace(271), ptr @gStgNav, align 4, !dbg !622
  %42 = load ptr addrspace(271), ptr addrspace(271) %41, align 4, !dbg !623
  br label %43, !dbg !638

43:                                               ; preds = %35, %22
  %44 = phi ptr addrspace(271) [ %23, %22 ], [ %41, %35 ]
  %45 = phi ptr addrspace(271) [ %24, %22 ], [ %42, %35 ], !dbg !623
  %46 = phi float [ %26, %22 ], [ %39, %35 ], !dbg !619
  %47 = phi i32 [ %25, %22 ], [ %40, %35 ], !dbg !619
    #dbg_value(i32 %47, !397, !DIExpression(), !619)
    #dbg_value(float %46, !398, !DIExpression(), !619)
  %48 = add nuw nsw i32 %27, 1, !dbg !639
    #dbg_value(i32 %48, !399, !DIExpression(), !619)
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %45, i32 4, !dbg !624
  %50 = load i32, ptr addrspace(271) %49, align 4, !dbg !624
  %51 = icmp slt i32 %48, %50, !dbg !640
  br i1 %51, label %22, label %52, !dbg !641, !llvm.loop !642

52:                                               ; preds = %43, %16
  %53 = phi ptr addrspace(271) [ %17, %16 ], [ %44, %43 ], !dbg !645
  %54 = phi i32 [ -1, %16 ], [ %47, %43 ], !dbg !647
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #8, !dbg !648
    #dbg_value(i32 %54, !593, !DIExpression(), !605)
    #dbg_assign(i1 poison, !396, !DIExpression(), !603, ptr %4, !DIExpression(), !649)
    #dbg_value(ptr %1, !395, !DIExpression(), !649)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #8, !dbg !650
    #dbg_value(i32 -1, !397, !DIExpression(), !649)
    #dbg_value(float 1.000000e+04, !398, !DIExpression(), !649)
    #dbg_value(i32 0, !399, !DIExpression(), !649)
  %55 = load ptr addrspace(271), ptr addrspace(271) %53, align 4, !dbg !651
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %55, i32 4, !dbg !652
  %57 = load i32, ptr addrspace(271) %56, align 4, !dbg !652
  %58 = icmp sgt i32 %57, 0, !dbg !653
  br i1 %58, label %60, label %59, !dbg !654

59:                                               ; preds = %52
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #8, !dbg !655
    #dbg_value(i32 -1, !594, !DIExpression(), !605)
  br label %228, !dbg !656

60:                                               ; preds = %52, %81
  %61 = phi ptr addrspace(271) [ %82, %81 ], [ %53, %52 ]
  %62 = phi ptr addrspace(271) [ %83, %81 ], [ %55, %52 ]
  %63 = phi i32 [ %85, %81 ], [ -1, %52 ]
  %64 = phi float [ %84, %81 ], [ 1.000000e+04, %52 ]
  %65 = phi i32 [ %86, %81 ], [ 0, %52 ]
    #dbg_value(i32 %63, !397, !DIExpression(), !649)
    #dbg_value(float %64, !398, !DIExpression(), !649)
    #dbg_value(i32 %65, !399, !DIExpression(), !649)
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 12, !dbg !658
  %67 = load ptr addrspace(271), ptr addrspace(271) %66, align 4, !dbg !658
  %68 = getelementptr inbounds nuw %struct.StgNavNode, ptr addrspace(271) %67, i32 %65, !dbg !659
    #dbg_value(ptr addrspace(271) %68, !400, !DIExpression(), !660)
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 16, !dbg !661
  %70 = load i32, ptr addrspace(271) %69, align 4, !dbg !661
  %71 = and i32 %70, 1, !dbg !662
  %72 = icmp eq i32 %71, 0, !dbg !663
  br i1 %72, label %73, label %81, !dbg !664

73:                                               ; preds = %60
  %74 = addrspacecast ptr addrspace(271) %68 to ptr, !dbg !665
  call void @Vec3_Sub(ptr noundef nonnull %4, ptr noundef %1, ptr noundef %74) #7, !dbg !666
  %75 = call float @Vec3_Length(ptr noundef nonnull %4) #7, !dbg !667
    #dbg_value(float %75, !403, !DIExpression(), !660)
  %76 = fcmp olt float %64, %75, !dbg !668
  %77 = select i1 %76, float %64, float %75, !dbg !669
  %78 = select i1 %76, i32 %63, i32 %65, !dbg !669
  %79 = load ptr addrspace(271), ptr @gStgNav, align 4, !dbg !645
  %80 = load ptr addrspace(271), ptr addrspace(271) %79, align 4, !dbg !651
  br label %81, !dbg !669

81:                                               ; preds = %73, %60
  %82 = phi ptr addrspace(271) [ %61, %60 ], [ %79, %73 ]
  %83 = phi ptr addrspace(271) [ %62, %60 ], [ %80, %73 ], !dbg !651
  %84 = phi float [ %64, %60 ], [ %77, %73 ], !dbg !649
  %85 = phi i32 [ %63, %60 ], [ %78, %73 ], !dbg !649
    #dbg_value(i32 %85, !397, !DIExpression(), !649)
    #dbg_value(float %84, !398, !DIExpression(), !649)
  %86 = add nuw nsw i32 %65, 1, !dbg !670
    #dbg_value(i32 %86, !399, !DIExpression(), !649)
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %83, i32 4, !dbg !652
  %88 = load i32, ptr addrspace(271) %87, align 4, !dbg !652
  %89 = icmp slt i32 %86, %88, !dbg !671
  br i1 %89, label %60, label %90, !dbg !672, !llvm.loop !673

90:                                               ; preds = %81
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #8, !dbg !655
    #dbg_value(i32 %85, !594, !DIExpression(), !605)
  %91 = icmp eq i32 %54, -1, !dbg !676
  %92 = icmp eq i32 %85, -1
  %93 = select i1 %91, i1 true, i1 %92, !dbg !677
  br i1 %93, label %228, label %94, !dbg !677

94:                                               ; preds = %90
    #dbg_value(i32 1, !592, !DIExpression(), !605)
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %82, i32 12, !dbg !678
  %96 = load ptr addrspace(271), ptr addrspace(271) %95, align 4, !dbg !679
    #dbg_value(ptr addrspace(271) %96, !595, !DIExpression(), !605)
  store i32 %54, ptr addrspace(271) %96, align 4, !dbg !680
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %96, i32 4, !dbg !681
  store ptr addrspace(271) null, ptr addrspace(271) %97, align 4, !dbg !682
  %98 = getelementptr inbounds nuw i8, ptr addrspace(271) %96, i32 8, !dbg !683
  store i32 0, ptr addrspace(271) %98, align 4, !dbg !684
  br label %99, !dbg !685

99:                                               ; preds = %215, %94
  %100 = phi i32 [ %227, %215 ], [ 1, %94 ], !dbg !605
  %101 = phi i32 [ %212, %215 ], [ 1, %94 ], !dbg !605
  %102 = phi ptr addrspace(271) [ %225, %215 ], [ %96, %94 ], !dbg !605
  %103 = phi i32 [ %216, %215 ], [ 0, %94 ], !dbg !605
    #dbg_value(i32 %103, !591, !DIExpression(), !605)
    #dbg_value(ptr addrspace(271) %102, !595, !DIExpression(), !605)
    #dbg_value(i32 %101, !592, !DIExpression(), !605)
  %104 = load i32, ptr addrspace(271) %102, align 4, !dbg !686
  %105 = icmp eq i32 %104, %85, !dbg !689
  br i1 %105, label %106, label %143, !dbg !690

106:                                              ; preds = %99
  %107 = load i32, ptr %6, align 4, !dbg !691
  %108 = add nsw i32 %107, 1, !dbg !693
  store i32 %108, ptr %6, align 4, !dbg !694
  %109 = sext i32 %107 to i64, !dbg !695
  %110 = getelementptr inbounds %struct.StgNavPoint, ptr %2, i64 %109, !dbg !695
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(16) %110, ptr noundef nonnull align 4 dereferenceable(16) %1, i64 16, i1 false), !dbg !696
  %111 = load i32, ptr %6, align 4, !dbg !697
  %112 = icmp sgt i32 %111, 15, !dbg !699
  br i1 %112, label %228, label %113, !dbg !700

113:                                              ; preds = %106
  %114 = load ptr addrspace(271), ptr @gStgNav, align 4, !dbg !701
  %115 = load ptr addrspace(271), ptr addrspace(271) %114, align 4, !dbg !702
  %116 = getelementptr inbounds nuw i8, ptr addrspace(271) %115, i32 12, !dbg !703
  %117 = load ptr addrspace(271), ptr addrspace(271) %116, align 4, !dbg !703
  %118 = load i32, ptr addrspace(271) %102, align 4, !dbg !704
  %119 = getelementptr inbounds %struct.StgNavNode, ptr addrspace(271) %117, i32 %118, !dbg !705
    #dbg_value(ptr addrspace(271) %119, !599, !DIExpression(), !605)
  %120 = add nsw i32 %111, 1, !dbg !706
  store i32 %120, ptr %6, align 4, !dbg !707
  %121 = sext i32 %111 to i64, !dbg !708
  %122 = getelementptr inbounds %struct.StgNavPoint, ptr %2, i64 %121, !dbg !708
  %p32fix.1 = addrspacecast ptr addrspace(271) %119 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(16) %122, ptr noundef align 4 dereferenceable(16) %p32fix.1, i64 16, i1 false), !dbg !709
    #dbg_value(ptr addrspace(271) %102, !597, !DIExpression(), !605)
  %123 = getelementptr inbounds nuw i8, ptr addrspace(271) %102, i32 4, !dbg !710
  %124 = load ptr addrspace(271), ptr addrspace(271) %123, align 4, !dbg !710
  %125 = icmp eq ptr addrspace(271) %124, null, !dbg !711
  br i1 %125, label %228, label %126, !dbg !712

126:                                              ; preds = %113, %130
  %127 = phi ptr addrspace(271) [ %141, %130 ], [ %124, %113 ]
    #dbg_value(ptr addrspace(271) %127, !597, !DIExpression(), !605)
  %128 = load i32, ptr %6, align 4, !dbg !713
  %129 = icmp sgt i32 %128, 15, !dbg !716
  br i1 %129, label %228, label %130, !dbg !717

130:                                              ; preds = %126
  %131 = load ptr addrspace(271), ptr @gStgNav, align 4, !dbg !718
  %132 = load ptr addrspace(271), ptr addrspace(271) %131, align 4, !dbg !719
  %133 = getelementptr inbounds nuw i8, ptr addrspace(271) %132, i32 12, !dbg !720
  %134 = load ptr addrspace(271), ptr addrspace(271) %133, align 4, !dbg !720
  %135 = load i32, ptr addrspace(271) %127, align 4, !dbg !721
  %136 = getelementptr inbounds %struct.StgNavNode, ptr addrspace(271) %134, i32 %135, !dbg !722
    #dbg_value(ptr addrspace(271) %136, !599, !DIExpression(), !605)
  %137 = add nsw i32 %128, 1, !dbg !723
  store i32 %137, ptr %6, align 4, !dbg !724
  %138 = sext i32 %128 to i64, !dbg !725
  %139 = getelementptr inbounds %struct.StgNavPoint, ptr %2, i64 %138, !dbg !725
  %p32fix.2 = addrspacecast ptr addrspace(271) %136 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(16) %139, ptr noundef align 4 dereferenceable(16) %p32fix.2, i64 16, i1 false), !dbg !726
    #dbg_value(ptr addrspace(271) %127, !597, !DIExpression(), !605)
  %140 = getelementptr inbounds nuw i8, ptr addrspace(271) %127, i32 4, !dbg !710
  %141 = load ptr addrspace(271), ptr addrspace(271) %140, align 4, !dbg !710
  %142 = icmp eq ptr addrspace(271) %141, null, !dbg !727
  br i1 %142, label %228, label %126, !dbg !728, !llvm.loop !729

143:                                              ; preds = %99
  %144 = load ptr addrspace(271), ptr @gStgNav, align 4, !dbg !732
  %145 = getelementptr inbounds nuw i8, ptr addrspace(271) %144, i32 16, !dbg !733
  %146 = load ptr addrspace(271), ptr addrspace(271) %145, align 4, !dbg !733
  %147 = getelementptr inbounds nuw %struct.StgNavEntry, ptr addrspace(271) %146, i32 %103, !dbg !732
  %p32fix.3 = addrspacecast ptr addrspace(271) %147 to ptr
  %p32fix.4 = addrspacecast ptr addrspace(271) %102 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef align 4 dereferenceable(12) %p32fix.3, ptr noundef align 4 dereferenceable(12) %p32fix.4, i64 12, i1 false), !dbg !734
    #dbg_value(i32 %216, !591, !DIExpression(), !605)
  %148 = add nsw i32 %101, -1, !dbg !735
    #dbg_value(i32 %148, !592, !DIExpression(), !605)
  %149 = load ptr addrspace(271), ptr @gStgNav, align 4, !dbg !736
  %150 = load ptr addrspace(271), ptr addrspace(271) %149, align 4, !dbg !737
  %151 = getelementptr inbounds nuw i8, ptr addrspace(271) %150, i32 12, !dbg !738
  %152 = load ptr addrspace(271), ptr addrspace(271) %151, align 4, !dbg !738
  %153 = load i32, ptr addrspace(271) %102, align 4, !dbg !739
  %154 = getelementptr inbounds %struct.StgNavNode, ptr addrspace(271) %152, i32 %153, !dbg !740
    #dbg_value(ptr addrspace(271) %154, !598, !DIExpression(), !605)
    #dbg_value(i32 0, !601, !DIExpression(), !605)
  %155 = getelementptr inbounds nuw i8, ptr addrspace(271) %154, i32 32
  %156 = getelementptr inbounds nuw i8, ptr addrspace(271) %154, i32 16
  %157 = getelementptr inbounds nuw i8, ptr addrspace(271) %102, i32 8
  br label %158, !dbg !741

158:                                              ; preds = %143, %211
  %159 = phi i32 [ 0, %143 ], [ %213, %211 ]
  %160 = phi i32 [ %148, %143 ], [ %212, %211 ]
    #dbg_value(i32 %159, !601, !DIExpression(), !605)
    #dbg_value(i32 %160, !592, !DIExpression(), !605)
  %161 = getelementptr inbounds nuw i16, ptr addrspace(271) %155, i32 %159, !dbg !742
  %162 = load i16, ptr addrspace(271) %161, align 2, !dbg !742
  %163 = icmp eq i16 %162, -1, !dbg !746
  br i1 %163, label %211, label %164, !dbg !747

164:                                              ; preds = %158
  %165 = load i32, ptr addrspace(271) %156, align 4, !dbg !748
  %166 = and i32 %165, 1, !dbg !750
  %167 = icmp eq i32 %166, 0, !dbg !751
  br i1 %167, label %168, label %211, !dbg !752

168:                                              ; preds = %164
  %169 = load ptr addrspace(271), ptr @gStgNav, align 4
  %170 = getelementptr inbounds nuw i8, ptr addrspace(271) %169, i32 16
  %171 = load ptr addrspace(271), ptr addrspace(271) %170, align 4
  %172 = sext i16 %162 to i32
    #dbg_value(i32 0, !602, !DIExpression(), !605)
  br label %180, !dbg !753

173:                                              ; preds = %180
  %174 = add nuw i32 %181, 1, !dbg !754
    #dbg_value(i32 poison, !602, !DIExpression(), !605)
  %175 = icmp eq i32 %174, %100, !dbg !756
  br i1 %175, label %176, label %180, !dbg !757, !llvm.loop !758

176:                                              ; preds = %173
    #dbg_value(i32 0, !602, !DIExpression(), !605)
  %177 = icmp sgt i32 %160, 0, !dbg !761
  %178 = getelementptr inbounds nuw i8, ptr addrspace(271) %169, i32 12
  %179 = load ptr addrspace(271), ptr addrspace(271) %178, align 4
  br i1 %177, label %188, label %193, !dbg !763

180:                                              ; preds = %168, %173
  %181 = phi i32 [ 0, %168 ], [ %174, %173 ]
    #dbg_value(i32 %181, !602, !DIExpression(), !605)
  %182 = getelementptr inbounds nuw %struct.StgNavEntry, ptr addrspace(271) %171, i32 %181, !dbg !764
  %183 = load i32, ptr addrspace(271) %182, align 4, !dbg !767
  %184 = icmp eq i32 %183, %172, !dbg !768
    #dbg_value(i32 %181, !602, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !605)
  br i1 %184, label %211, label %173, !dbg !769

185:                                              ; preds = %188
  %186 = add nuw nsw i32 %189, 1, !dbg !770
    #dbg_value(i32 poison, !602, !DIExpression(), !605)
  %187 = icmp eq i32 %186, %160, !dbg !771
  br i1 %187, label %193, label %188, !dbg !772, !llvm.loop !773

188:                                              ; preds = %176, %185
  %189 = phi i32 [ %186, %185 ], [ 0, %176 ]
    #dbg_value(i32 %189, !602, !DIExpression(), !605)
  %190 = getelementptr inbounds nuw %struct.StgNavEntry, ptr addrspace(271) %179, i32 %189, !dbg !776
  %191 = load i32, ptr addrspace(271) %190, align 4, !dbg !779
  %192 = icmp eq i32 %191, %172, !dbg !780
    #dbg_value(i32 %189, !602, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !605)
  br i1 %192, label %211, label %185, !dbg !781

193:                                              ; preds = %185, %176
  %194 = getelementptr inbounds %struct.StgNavEntry, ptr addrspace(271) %179, i32 %160, !dbg !782
  store i32 %172, ptr addrspace(271) %194, align 4, !dbg !783
  %195 = load ptr addrspace(271), ptr @gStgNav, align 4, !dbg !784
  %196 = getelementptr inbounds nuw i8, ptr addrspace(271) %195, i32 16, !dbg !785
  %197 = load ptr addrspace(271), ptr addrspace(271) %196, align 4, !dbg !785
  %198 = getelementptr inbounds nuw %struct.StgNavEntry, ptr addrspace(271) %197, i32 %103, !dbg !786
  %199 = getelementptr inbounds nuw i8, ptr addrspace(271) %195, i32 12, !dbg !787
  %200 = load ptr addrspace(271), ptr addrspace(271) %199, align 4, !dbg !787
  %201 = getelementptr inbounds %struct.StgNavEntry, ptr addrspace(271) %200, i32 %160, !dbg !788
  %202 = getelementptr inbounds nuw i8, ptr addrspace(271) %201, i32 4, !dbg !789
  store ptr addrspace(271) %198, ptr addrspace(271) %202, align 4, !dbg !790
  %203 = load i32, ptr addrspace(271) %157, align 4, !dbg !791
  %204 = add nsw i32 %203, 1, !dbg !792
  %205 = load ptr addrspace(271), ptr @gStgNav, align 4, !dbg !793
  %206 = getelementptr inbounds nuw i8, ptr addrspace(271) %205, i32 12, !dbg !794
  %207 = load ptr addrspace(271), ptr addrspace(271) %206, align 4, !dbg !794
  %208 = getelementptr inbounds %struct.StgNavEntry, ptr addrspace(271) %207, i32 %160, !dbg !793
  %209 = getelementptr inbounds nuw i8, ptr addrspace(271) %208, i32 8, !dbg !795
  store i32 %204, ptr addrspace(271) %209, align 4, !dbg !796
  %210 = add nsw i32 %160, 1, !dbg !797
    #dbg_value(i32 %210, !592, !DIExpression(), !605)
  br label %211, !dbg !798

211:                                              ; preds = %180, %188, %164, %158, %193
  %212 = phi i32 [ %160, %158 ], [ %160, %164 ], [ %210, %193 ], [ %160, %188 ], [ %160, %180 ], !dbg !799
    #dbg_value(i32 %212, !592, !DIExpression(), !605)
  %213 = add nuw nsw i32 %159, 1, !dbg !800
    #dbg_value(i32 %213, !601, !DIExpression(), !605)
  %214 = icmp eq i32 %213, 8, !dbg !801
  br i1 %214, label %215, label %158, !dbg !802, !llvm.loop !803

215:                                              ; preds = %211
  %216 = add nuw nsw i32 %103, 1, !dbg !806
  %217 = add nsw i32 %212, -1, !dbg !807
  %218 = load ptr addrspace(271), ptr @gStgNav, align 4, !dbg !808
  %219 = getelementptr inbounds nuw i8, ptr addrspace(271) %218, i32 12, !dbg !809
  %220 = load ptr addrspace(271), ptr addrspace(271) %219, align 4, !dbg !809
  %221 = addrspacecast ptr addrspace(271) %220 to ptr, !dbg !808
  call void @StgNav_SortEntries(i32 noundef 0, i32 noundef %217, ptr noundef %221) #9, !dbg !810
  %222 = load ptr addrspace(271), ptr @gStgNav, align 4, !dbg !811
  %223 = getelementptr inbounds nuw i8, ptr addrspace(271) %222, i32 12, !dbg !812
  %224 = load ptr addrspace(271), ptr addrspace(271) %223, align 4, !dbg !812
  %225 = getelementptr inbounds %struct.StgNavEntry, ptr addrspace(271) %224, i32 %217, !dbg !813
    #dbg_value(ptr addrspace(271) %225, !595, !DIExpression(), !605)
  %226 = icmp eq i32 %212, 0, !dbg !814
  %227 = add nuw i32 %100, 1, !dbg !815
  br i1 %226, label %228, label %99, !dbg !815, !llvm.loop !816

228:                                              ; preds = %215, %126, %130, %113, %9, %3, %59, %106, %90, %13
  ret void, !dbg !818
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p271.i64(ptr noalias writeonly captures(none), ptr addrspace(271) noalias readonly captures(none), i64, i1 immarg) #5

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p271.p271.i64(ptr addrspace(271) noalias writeonly captures(none), ptr addrspace(271) noalias readonly captures(none), i64, i1 immarg) #5

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgNav_UnblockObj(i32 noundef %0) local_unnamed_addr #0 !dbg !819 {
    #dbg_value(i32 %0, !821, !DIExpression(), !823)
  %2 = load ptr addrspace(271), ptr @gStgNav, align 4, !dbg !824
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !827
  br i1 %3, label %46, label %4, !dbg !828

4:                                                ; preds = %1
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 4, !dbg !829
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !829
  %7 = icmp eq i32 %6, 0, !dbg !830
  br i1 %7, label %46, label %8, !dbg !831

8:                                                ; preds = %4
  %9 = tail call i32 @BtlStage_IsReady() #7, !dbg !832
  %10 = icmp eq i32 %9, 0, !dbg !833
  br i1 %10, label %46, label %11, !dbg !834

11:                                               ; preds = %8
  %12 = load ptr addrspace(271), ptr @gStgNav, align 4, !dbg !835
  %13 = load ptr addrspace(271), ptr addrspace(271) %12, align 4, !dbg !836
    #dbg_value(ptr addrspace(271) poison, !822, !DIExpression(), !823)
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 4, !dbg !837
  %15 = load i32, ptr addrspace(271) %14, align 4, !dbg !837
  %16 = icmp eq i32 %15, 0, !dbg !839
  br i1 %16, label %46, label %17, !dbg !840

17:                                               ; preds = %11
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 12, !dbg !841
  %19 = load ptr addrspace(271), ptr addrspace(271) %18, align 4, !dbg !842
    #dbg_value(ptr addrspace(271) %19, !822, !DIExpression(), !823)
  %20 = icmp eq i32 %0, -1
  br label %21, !dbg !840

21:                                               ; preds = %17, %37
  %22 = phi ptr addrspace(271) [ %13, %17 ], [ %38, %37 ]
  %23 = phi ptr addrspace(271) [ %19, %17 ], [ %39, %37 ]
    #dbg_value(ptr addrspace(271) %23, !822, !DIExpression(), !823)
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 16, !dbg !843
  %25 = load i32, ptr addrspace(271) %24, align 4, !dbg !843
  %26 = and i32 %25, 2, !dbg !846
  %27 = icmp eq i32 %26, 0, !dbg !847
  br i1 %27, label %37, label %28, !dbg !848

28:                                               ; preds = %21
  br i1 %20, label %33, label %29, !dbg !849

29:                                               ; preds = %28
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 20, !dbg !852
  %31 = load i32, ptr addrspace(271) %30, align 4, !dbg !852
  %32 = icmp eq i32 %0, %31, !dbg !853
  br i1 %32, label %33, label %37, !dbg !854

33:                                               ; preds = %29, %28
  %34 = and i32 %25, -3, !dbg !855
  store i32 %34, ptr addrspace(271) %24, align 4, !dbg !857
  %35 = load ptr addrspace(271), ptr @gStgNav, align 4, !dbg !858
  %36 = load ptr addrspace(271), ptr addrspace(271) %35, align 4, !dbg !859
  br label %37, !dbg !860

37:                                               ; preds = %21, %33, %29
  %38 = phi ptr addrspace(271) [ %22, %21 ], [ %36, %33 ], [ %22, %29 ], !dbg !859
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 48, !dbg !861
    #dbg_value(ptr addrspace(271) %39, !822, !DIExpression(), !823)
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 12, !dbg !862
  %41 = load ptr addrspace(271), ptr addrspace(271) %40, align 4, !dbg !862
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 4, !dbg !837
  %43 = load i32, ptr addrspace(271) %42, align 4, !dbg !837
  %44 = getelementptr inbounds %struct.StgNavNode, ptr addrspace(271) %41, i32 %43, !dbg !858
  %45 = icmp eq ptr addrspace(271) %39, %44, !dbg !863
  br i1 %45, label %46, label %21, !dbg !864, !llvm.loop !865

46:                                               ; preds = %37, %11, %4, %1, %8
  ret void, !dbg !868
}

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #4 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #6 = { nofree noimplicitfloat nosync nounwind memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #7 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #8 = { nounwind }
attributes #9 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!64, !65, !66, !67, !68, !69, !70}
!llvm.ident = !{!71}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !2, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/src/battle/eft_det_b_b.c", directory: "/src")
!2 = !{!3, !19, !30, !55, !56}
!3 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 32)
!4 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgNavRes", file: !5, line: 26, baseType: !6)
!5 = !DIFile(filename: "src/battle/eft_det_b_b.c", directory: "/src")
!6 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgNavRes", file: !5, line: 23, size: 320, elements: !7)
!7 = !{!8, !15}
!8 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !6, file: !5, line: 24, baseType: !9, size: 288)
!9 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 288, elements: !13)
!10 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !11, line: 14, baseType: !12)
!11 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!12 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!13 = !{!14}
!14 = !DISubrange(count: 36)
!15 = !DIDerivedType(tag: DW_TAG_member, name: "stageFile", scope: !6, file: !5, line: 25, baseType: !16, size: 32, offset: 288)
!16 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !17, size: 32)
!17 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !11, line: 18, baseType: !18)
!18 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!19 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !20, size: 32)
!20 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgNavData", file: !21, line: 291, baseType: !22)
!21 = !DIFile(filename: "include/battle/eft_det_b.h", directory: "/src")
!22 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgNavData", file: !21, line: 286, size: 128, elements: !23)
!23 = !{!24, !27, !28, !29}
!24 = !DIDerivedType(tag: DW_TAG_member, name: "version", scope: !22, file: !21, line: 287, baseType: !25, size: 32)
!25 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !11, line: 17, baseType: !26)
!26 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!27 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !22, file: !21, line: 288, baseType: !25, size: 32, offset: 32)
!28 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !22, file: !21, line: 289, baseType: !25, size: 32, offset: 64)
!29 = !DIDerivedType(tag: DW_TAG_member, name: "nodes", scope: !22, file: !21, line: 290, baseType: !30, size: 32, offset: 96)
!30 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !31, size: 32)
!31 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgNavNode", file: !21, line: 279, baseType: !32)
!32 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgNavNode", file: !21, line: 273, size: 384, elements: !33)
!33 = !{!34, !43, !44, !45, !49}
!34 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !32, file: !21, line: 274, baseType: !35, size: 128)
!35 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgNavPoint", file: !21, line: 274, size: 128, elements: !36)
!36 = !{!37}
!37 = !DIDerivedType(tag: DW_TAG_member, name: "v", scope: !35, file: !21, line: 274, baseType: !38, size: 128)
!38 = !DICompositeType(tag: DW_TAG_array_type, baseType: !39, size: 128, elements: !41)
!39 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !11, line: 21, baseType: !40)
!40 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!41 = !{!42}
!42 = !DISubrange(count: 4)
!43 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !32, file: !21, line: 275, baseType: !25, size: 32, offset: 128)
!44 = !DIDerivedType(tag: DW_TAG_member, name: "obj", scope: !32, file: !21, line: 276, baseType: !25, size: 32, offset: 160)
!45 = !DIDerivedType(tag: DW_TAG_member, name: "unk18", scope: !32, file: !21, line: 277, baseType: !46, size: 64, offset: 192)
!46 = !DICompositeType(tag: DW_TAG_array_type, baseType: !25, size: 64, elements: !47)
!47 = !{!48}
!48 = !DISubrange(count: 2)
!49 = !DIDerivedType(tag: DW_TAG_member, name: "link", scope: !32, file: !21, line: 278, baseType: !50, size: 128, offset: 256)
!50 = !DICompositeType(tag: DW_TAG_array_type, baseType: !51, size: 128, elements: !53)
!51 = !DIDerivedType(tag: DW_TAG_typedef, name: "s16", file: !11, line: 15, baseType: !52)
!52 = !DIBasicType(name: "short", size: 16, encoding: DW_ATE_signed)
!53 = !{!54}
!54 = !DISubrange(count: 8)
!55 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !10, size: 32)
!56 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !57, size: 32)
!57 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgColVec", file: !21, line: 37, baseType: !58)
!58 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgColVec", file: !21, line: 32, size: 128, align: 128, elements: !59)
!59 = !{!60, !61, !62, !63}
!60 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !58, file: !21, line: 33, baseType: !39, size: 32)
!61 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !58, file: !21, line: 34, baseType: !39, size: 32, offset: 32)
!62 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !58, file: !21, line: 35, baseType: !39, size: 32, offset: 64)
!63 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !58, file: !21, line: 36, baseType: !39, size: 32, offset: 96)
!64 = !{i32 7, !"Dwarf Version", i32 4}
!65 = !{i32 2, !"Debug Info Version", i32 3}
!66 = !{i32 1, !"wchar_size", i32 2}
!67 = !{i32 8, !"PIC Level", i32 2}
!68 = !{i32 7, !"uwtable", i32 2}
!69 = !{i32 1, !"MaxTLSAlign", i32 65536}
!70 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!71 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!72 = distinct !DISubprogram(name: "StgNav_IsReady", scope: !5, file: !5, line: 31, type: !73, scopeLine: 31, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!73 = !DISubroutineType(types: !74)
!74 = !{!25}
!75 = !DILocation(line: 32, column: 9, scope: !76)
!76 = distinct !DILexicalBlock(scope: !72, file: !5, line: 32, column: 9)
!77 = !DILocation(line: 32, column: 17, scope: !76, atomGroup: 1, atomRank: 2)
!78 = !DILocation(line: 32, column: 17, scope: !76, atomGroup: 1, atomRank: 1)
!79 = !DILocation(line: 35, column: 19, scope: !80)
!80 = distinct !DILexicalBlock(scope: !72, file: !5, line: 35, column: 9)
!81 = !DILocation(line: 35, column: 10, scope: !80, atomGroup: 3, atomRank: 2)
!82 = !DILocation(line: 35, column: 9, scope: !80, atomGroup: 3, atomRank: 1)
!83 = !DILocation(line: 38, column: 12, scope: !72)
!84 = !DILocation(line: 38, column: 31, scope: !72, atomGroup: 5, atomRank: 3)
!85 = !DILocation(line: 38, column: 31, scope: !72, atomGroup: 5, atomRank: 2)
!86 = !DILocation(line: 38, column: 5, scope: !72, atomGroup: 5, atomRank: 1)
!87 = !DILocation(line: 0, scope: !72)
!88 = !DILocation(line: 39, column: 1, scope: !72, atomGroup: 6, atomRank: 1)
!89 = !DISubprogram(name: "BtlStage_IsReady", scope: !5, file: !5, line: 19, type: !73, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!90 = distinct !DISubprogram(name: "StgNav_Bind", scope: !5, file: !5, line: 43, type: !73, scopeLine: 43, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !91, keyInstructions: true)
!91 = !{!92, !93, !94, !95}
!92 = !DILocalVariable(name: "file", scope: !90, file: !5, line: 44, type: !16)
!93 = !DILocalVariable(name: "start", scope: !90, file: !5, line: 45, type: !17)
!94 = !DILocalVariable(name: "end", scope: !90, file: !5, line: 46, type: !17)
!95 = !DILocalVariable(name: "data", scope: !90, file: !5, line: 47, type: !19)
!96 = !DILocation(line: 49, column: 9, scope: !97)
!97 = distinct !DILexicalBlock(scope: !90, file: !5, line: 49, column: 9)
!98 = !DILocation(line: 49, column: 18, scope: !97)
!99 = !DILocation(line: 49, column: 24, scope: !97, atomGroup: 1, atomRank: 2)
!100 = !DILocation(line: 49, column: 24, scope: !97, atomGroup: 1, atomRank: 1)
!101 = !DILocation(line: 52, column: 42, scope: !90)
!102 = !DILocation(line: 52, column: 55, scope: !90)
!103 = !DILocation(line: 52, column: 55, scope: !90, atomGroup: 3, atomRank: 2)
!104 = !DILocation(line: 0, scope: !90)
!105 = !DILocation(line: 53, column: 13, scope: !90)
!106 = !DILocation(line: 53, column: 13, scope: !90, atomGroup: 4, atomRank: 2)
!107 = !DILocation(line: 54, column: 11, scope: !90)
!108 = !DILocation(line: 54, column: 11, scope: !90, atomGroup: 5, atomRank: 2)
!109 = !DILocation(line: 56, column: 13, scope: !110, atomGroup: 7, atomRank: 2)
!110 = distinct !DILexicalBlock(scope: !90, file: !5, line: 56, column: 9)
!111 = !DILocation(line: 56, column: 13, scope: !110, atomGroup: 7, atomRank: 1)
!112 = !DILocation(line: 55, column: 54, scope: !90)
!113 = !DILocation(line: 55, column: 43, scope: !90, atomGroup: 6, atomRank: 2)
!114 = !DILocation(line: 59, column: 19, scope: !90, atomGroup: 9, atomRank: 1)
!115 = !DILocation(line: 60, column: 86, scope: !90, atomGroup: 10, atomRank: 2)
!116 = !DILocation(line: 60, column: 5, scope: !90)
!117 = !DILocation(line: 60, column: 14, scope: !90)
!118 = !DILocation(line: 60, column: 20, scope: !90)
!119 = !DILocation(line: 60, column: 26, scope: !90, atomGroup: 10, atomRank: 1)
!120 = !DILocation(line: 61, column: 9, scope: !121)
!121 = distinct !DILexicalBlock(scope: !90, file: !5, line: 61, column: 9)
!122 = !DILocation(line: 61, column: 18, scope: !121)
!123 = !DILocation(line: 61, column: 24, scope: !121)
!124 = !DILocation(line: 61, column: 32, scope: !121, atomGroup: 11, atomRank: 2)
!125 = !DILocation(line: 61, column: 32, scope: !121, atomGroup: 11, atomRank: 1)
!126 = !DILocation(line: 64, column: 14, scope: !90)
!127 = !DILocation(line: 64, column: 20, scope: !90, atomGroup: 13, atomRank: 1)
!128 = !DILocation(line: 65, column: 5, scope: !90, atomGroup: 14, atomRank: 1)
!129 = !DILocation(line: 66, column: 1, scope: !90, atomGroup: 15, atomRank: 1)
!130 = distinct !DISubprogram(name: "StgNav_Term", scope: !5, file: !5, line: 69, type: !131, scopeLine: 69, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!131 = !DISubroutineType(types: !132)
!132 = !{null}
!133 = !DILocation(line: 70, column: 9, scope: !134)
!134 = distinct !DILexicalBlock(scope: !130, file: !5, line: 70, column: 9)
!135 = !DILocation(line: 70, column: 17, scope: !134, atomGroup: 1, atomRank: 2)
!136 = !DILocation(line: 70, column: 17, scope: !134, atomGroup: 1, atomRank: 1)
!137 = !DILocation(line: 71, column: 22, scope: !138)
!138 = distinct !DILexicalBlock(scope: !139, file: !5, line: 71, column: 13)
!139 = distinct !DILexicalBlock(scope: !134, file: !5, line: 70, column: 23)
!140 = !DILocation(line: 71, column: 27, scope: !138, atomGroup: 2, atomRank: 2)
!141 = !DILocation(line: 71, column: 27, scope: !138, atomGroup: 2, atomRank: 1)
!142 = !DILocation(line: 72, column: 23, scope: !143)
!143 = distinct !DILexicalBlock(scope: !138, file: !5, line: 71, column: 33)
!144 = !DILocation(line: 72, column: 13, scope: !143)
!145 = !DILocation(line: 73, column: 13, scope: !143)
!146 = !DILocation(line: 73, column: 22, scope: !143)
!147 = !DILocation(line: 73, column: 27, scope: !143, atomGroup: 3, atomRank: 1)
!148 = !DILocation(line: 75, column: 13, scope: !149)
!149 = distinct !DILexicalBlock(scope: !139, file: !5, line: 75, column: 13)
!150 = !DILocation(line: 74, column: 9, scope: !143)
!151 = !DILocation(line: 75, column: 22, scope: !149)
!152 = !DILocation(line: 75, column: 29, scope: !149, atomGroup: 4, atomRank: 2)
!153 = !DILocation(line: 75, column: 29, scope: !149, atomGroup: 4, atomRank: 1)
!154 = !DILocation(line: 76, column: 23, scope: !155)
!155 = distinct !DILexicalBlock(scope: !149, file: !5, line: 75, column: 35)
!156 = !DILocation(line: 76, column: 13, scope: !155)
!157 = !DILocation(line: 77, column: 13, scope: !155)
!158 = !DILocation(line: 77, column: 22, scope: !155)
!159 = !DILocation(line: 77, column: 29, scope: !155, atomGroup: 5, atomRank: 1)
!160 = !DILocation(line: 79, column: 13, scope: !161)
!161 = distinct !DILexicalBlock(scope: !139, file: !5, line: 79, column: 13)
!162 = !DILocation(line: 78, column: 9, scope: !155)
!163 = !DILocation(line: 79, column: 21, scope: !161, atomGroup: 6, atomRank: 2)
!164 = !DILocation(line: 79, column: 21, scope: !161, atomGroup: 6, atomRank: 1)
!165 = !DILocation(line: 80, column: 23, scope: !166)
!166 = distinct !DILexicalBlock(scope: !161, file: !5, line: 79, column: 27)
!167 = !DILocation(line: 80, column: 13, scope: !166)
!168 = !DILocation(line: 81, column: 21, scope: !166, atomGroup: 7, atomRank: 1)
!169 = !DILocation(line: 82, column: 9, scope: !166)
!170 = !DILocation(line: 84, column: 1, scope: !130, atomGroup: 8, atomRank: 1)
!171 = !DISubprogram(name: "Heap_Free", scope: !172, file: !172, line: 24, type: !173, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!172 = !DIFile(filename: "include/sys/heap.h", directory: "/src")
!173 = !DISubroutineType(types: !174)
!174 = !{null, !175}
!175 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!176 = distinct !DISubprogram(name: "StgNav_Rebind", scope: !5, file: !5, line: 87, type: !131, scopeLine: 87, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!177 = !DILocation(line: 32, column: 9, scope: !76, inlinedAt: !178)
!178 = distinct !DILocation(line: 88, column: 9, scope: !179)
!179 = distinct !DILexicalBlock(scope: !176, file: !5, line: 88, column: 9)
!180 = !DILocation(line: 32, column: 17, scope: !76, inlinedAt: !178, atomGroup: 1, atomRank: 2)
!181 = !DILocation(line: 32, column: 17, scope: !76, inlinedAt: !178, atomGroup: 1, atomRank: 1)
!182 = !DILocation(line: 35, column: 19, scope: !80, inlinedAt: !178)
!183 = !DILocation(line: 35, column: 10, scope: !80, inlinedAt: !178, atomGroup: 3, atomRank: 2)
!184 = !DILocation(line: 35, column: 9, scope: !80, inlinedAt: !178, atomGroup: 3, atomRank: 1)
!185 = !DILocation(line: 38, column: 12, scope: !72, inlinedAt: !178)
!186 = !DILocation(line: 38, column: 31, scope: !72, inlinedAt: !178, atomGroup: 5, atomRank: 3)
!187 = !DILocation(line: 88, column: 9, scope: !179, atomGroup: 1, atomRank: 1)
!188 = !DILocation(line: 89, column: 9, scope: !189)
!189 = distinct !DILexicalBlock(scope: !179, file: !5, line: 88, column: 27)
!190 = !DILocation(line: 89, column: 18, scope: !189)
!191 = !DILocation(line: 89, column: 24, scope: !189, atomGroup: 2, atomRank: 1)
!192 = !DILocation(line: 49, column: 9, scope: !97, inlinedAt: !193)
!193 = distinct !DILocation(line: 90, column: 13, scope: !194)
!194 = distinct !DILexicalBlock(scope: !189, file: !5, line: 90, column: 13)
!195 = !DILocation(line: 49, column: 18, scope: !97, inlinedAt: !193)
!196 = !DILocation(line: 49, column: 24, scope: !97, inlinedAt: !193, atomGroup: 1, atomRank: 2)
!197 = !DILocation(line: 49, column: 24, scope: !97, inlinedAt: !193, atomGroup: 1, atomRank: 1)
!198 = !DILocation(line: 52, column: 42, scope: !90, inlinedAt: !193)
!199 = !DILocation(line: 52, column: 55, scope: !90, inlinedAt: !193)
!200 = !DILocation(line: 52, column: 55, scope: !90, inlinedAt: !193, atomGroup: 3, atomRank: 2)
!201 = !DILocation(line: 0, scope: !90, inlinedAt: !193)
!202 = !DILocation(line: 53, column: 13, scope: !90, inlinedAt: !193)
!203 = !DILocation(line: 53, column: 13, scope: !90, inlinedAt: !193, atomGroup: 4, atomRank: 2)
!204 = !DILocation(line: 54, column: 11, scope: !90, inlinedAt: !193)
!205 = !DILocation(line: 54, column: 11, scope: !90, inlinedAt: !193, atomGroup: 5, atomRank: 2)
!206 = !DILocation(line: 56, column: 13, scope: !110, inlinedAt: !193, atomGroup: 7, atomRank: 2)
!207 = !DILocation(line: 56, column: 13, scope: !110, inlinedAt: !193, atomGroup: 7, atomRank: 1)
!208 = !DILocation(line: 55, column: 54, scope: !90, inlinedAt: !193)
!209 = !DILocation(line: 55, column: 43, scope: !90, inlinedAt: !193, atomGroup: 6, atomRank: 2)
!210 = !DILocation(line: 59, column: 19, scope: !90, inlinedAt: !193, atomGroup: 9, atomRank: 1)
!211 = !DILocation(line: 60, column: 86, scope: !90, inlinedAt: !193, atomGroup: 10, atomRank: 2)
!212 = !DILocation(line: 60, column: 5, scope: !90, inlinedAt: !193)
!213 = !DILocation(line: 60, column: 14, scope: !90, inlinedAt: !193)
!214 = !DILocation(line: 60, column: 20, scope: !90, inlinedAt: !193)
!215 = !DILocation(line: 60, column: 26, scope: !90, inlinedAt: !193, atomGroup: 10, atomRank: 1)
!216 = !DILocation(line: 61, column: 9, scope: !121, inlinedAt: !193)
!217 = !DILocation(line: 61, column: 18, scope: !121, inlinedAt: !193)
!218 = !DILocation(line: 61, column: 24, scope: !121, inlinedAt: !193)
!219 = !DILocation(line: 61, column: 32, scope: !121, inlinedAt: !193, atomGroup: 11, atomRank: 2)
!220 = !DILocation(line: 61, column: 32, scope: !121, inlinedAt: !193, atomGroup: 11, atomRank: 1)
!221 = !DILocation(line: 64, column: 14, scope: !90, inlinedAt: !193)
!222 = !DILocation(line: 64, column: 20, scope: !90, inlinedAt: !193, atomGroup: 13, atomRank: 1)
!223 = !DILocalVariable(name: "idx", arg: 1, scope: !224, file: !5, line: 296, type: !25)
!224 = distinct !DISubprogram(name: "StgNav_BlockObj", scope: !5, file: !5, line: 296, type: !225, scopeLine: 296, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !227, keyInstructions: true)
!225 = !DISubroutineType(types: !226)
!226 = !{null, !25}
!227 = !{!223, !228}
!228 = !DILocalVariable(name: "node", scope: !224, file: !5, line: 297, type: !30)
!229 = !DILocation(line: 0, scope: !224, inlinedAt: !230)
!230 = distinct !DILocation(line: 91, column: 13, scope: !231)
!231 = distinct !DILexicalBlock(scope: !194, file: !5, line: 90, column: 33)
!232 = !DILocation(line: 32, column: 9, scope: !76, inlinedAt: !233)
!233 = distinct !DILocation(line: 299, column: 10, scope: !234, inlinedAt: !230)
!234 = distinct !DILexicalBlock(scope: !224, file: !5, line: 299, column: 9)
!235 = !DILocation(line: 32, column: 17, scope: !76, inlinedAt: !233, atomGroup: 1, atomRank: 2)
!236 = !DILocation(line: 32, column: 17, scope: !76, inlinedAt: !233, atomGroup: 1, atomRank: 1)
!237 = !DILocation(line: 35, column: 19, scope: !80, inlinedAt: !233)
!238 = !DILocation(line: 35, column: 10, scope: !80, inlinedAt: !233, atomGroup: 3, atomRank: 2)
!239 = !DILocation(line: 35, column: 9, scope: !80, inlinedAt: !233, atomGroup: 3, atomRank: 1)
!240 = !DILocation(line: 38, column: 12, scope: !72, inlinedAt: !233)
!241 = !DILocation(line: 38, column: 31, scope: !72, inlinedAt: !233, atomGroup: 5, atomRank: 3)
!242 = !DILocation(line: 299, column: 9, scope: !234, inlinedAt: !230, atomGroup: 1, atomRank: 1)
!243 = !DILocation(line: 302, column: 17, scope: !224, inlinedAt: !230)
!244 = !DILocation(line: 302, column: 26, scope: !224, inlinedAt: !230)
!245 = !DILocation(line: 302, column: 84, scope: !246, inlinedAt: !230)
!246 = distinct !DILexicalBlock(scope: !224, file: !5, line: 302, column: 5)
!247 = !DILocation(line: 302, column: 44, scope: !246, inlinedAt: !230, atomGroup: 77, atomRank: 1)
!248 = !DILocation(line: 302, column: 5, scope: !224, inlinedAt: !230, atomGroup: 78, atomRank: 1)
!249 = !DILocation(line: 302, column: 32, scope: !224, inlinedAt: !230)
!250 = !DILocation(line: 302, column: 32, scope: !224, inlinedAt: !230, atomGroup: 3, atomRank: 2)
!251 = !DILocation(line: 303, column: 19, scope: !252, inlinedAt: !230)
!252 = distinct !DILexicalBlock(scope: !253, file: !5, line: 303, column: 13)
!253 = distinct !DILexicalBlock(scope: !246, file: !5, line: 302, column: 100)
!254 = !DILocation(line: 303, column: 23, scope: !252, inlinedAt: !230, atomGroup: 6, atomRank: 2)
!255 = !DILocation(line: 303, column: 23, scope: !252, inlinedAt: !230, atomGroup: 6, atomRank: 1)
!256 = !DILocation(line: 305, column: 23, scope: !257, inlinedAt: !230)
!257 = distinct !DILexicalBlock(scope: !258, file: !5, line: 304, column: 48)
!258 = distinct !DILexicalBlock(scope: !259, file: !5, line: 304, column: 17)
!259 = distinct !DILexicalBlock(scope: !252, file: !5, line: 303, column: 30)
!260 = !DILocation(line: 305, column: 29, scope: !257, inlinedAt: !230)
!261 = !DILocation(line: 305, column: 29, scope: !257, inlinedAt: !230, atomGroup: 9, atomRank: 2)
!262 = !DILocation(line: 305, column: 29, scope: !257, inlinedAt: !230, atomGroup: 9, atomRank: 1)
!263 = !DILocation(line: 302, column: 48, scope: !246, inlinedAt: !230)
!264 = !DILocation(line: 302, column: 57, scope: !246, inlinedAt: !230)
!265 = !DILocation(line: 306, column: 13, scope: !257, inlinedAt: !230)
!266 = !DILocation(line: 302, column: 96, scope: !246, inlinedAt: !230, atomGroup: 10, atomRank: 2)
!267 = !DILocation(line: 302, column: 63, scope: !246, inlinedAt: !230)
!268 = !DILocation(line: 302, column: 44, scope: !246, inlinedAt: !230, atomGroup: 4, atomRank: 1)
!269 = !DILocation(line: 302, column: 5, scope: !224, inlinedAt: !230, atomGroup: 5, atomRank: 1)
!270 = distinct !{!270, !271, !272}
!271 = !DILocation(line: 302, column: 5, scope: !224, inlinedAt: !230)
!272 = !DILocation(line: 308, column: 5, scope: !224, inlinedAt: !230)
!273 = !DILocation(line: 94, column: 1, scope: !176, atomGroup: 4, atomRank: 1)
!274 = !DILocation(line: 0, scope: !224)
!275 = !DILocation(line: 32, column: 9, scope: !76, inlinedAt: !276)
!276 = distinct !DILocation(line: 299, column: 10, scope: !234)
!277 = !DILocation(line: 32, column: 17, scope: !76, inlinedAt: !276, atomGroup: 1, atomRank: 2)
!278 = !DILocation(line: 32, column: 17, scope: !76, inlinedAt: !276, atomGroup: 1, atomRank: 1)
!279 = !DILocation(line: 35, column: 19, scope: !80, inlinedAt: !276)
!280 = !DILocation(line: 35, column: 10, scope: !80, inlinedAt: !276, atomGroup: 3, atomRank: 2)
!281 = !DILocation(line: 35, column: 9, scope: !80, inlinedAt: !276, atomGroup: 3, atomRank: 1)
!282 = !DILocation(line: 38, column: 12, scope: !72, inlinedAt: !276)
!283 = !DILocation(line: 38, column: 31, scope: !72, inlinedAt: !276, atomGroup: 5, atomRank: 3)
!284 = !DILocation(line: 299, column: 9, scope: !234, atomGroup: 1, atomRank: 1)
!285 = !DILocation(line: 302, column: 17, scope: !224)
!286 = !DILocation(line: 302, column: 26, scope: !224)
!287 = !DILocation(line: 302, column: 84, scope: !246)
!288 = !DILocation(line: 302, column: 44, scope: !246, atomGroup: 77, atomRank: 1)
!289 = !DILocation(line: 302, column: 5, scope: !224, atomGroup: 78, atomRank: 1)
!290 = !DILocation(line: 302, column: 32, scope: !224)
!291 = !DILocation(line: 302, column: 32, scope: !224, atomGroup: 3, atomRank: 2)
!292 = !DILocation(line: 303, column: 19, scope: !252)
!293 = !DILocation(line: 303, column: 23, scope: !252, atomGroup: 6, atomRank: 2)
!294 = !DILocation(line: 303, column: 23, scope: !252, atomGroup: 6, atomRank: 1)
!295 = !DILocation(line: 305, column: 23, scope: !257)
!296 = !DILocation(line: 305, column: 29, scope: !257)
!297 = !DILocation(line: 305, column: 29, scope: !257, atomGroup: 9, atomRank: 2)
!298 = !DILocation(line: 305, column: 29, scope: !257, atomGroup: 9, atomRank: 1)
!299 = !DILocation(line: 302, column: 48, scope: !246)
!300 = !DILocation(line: 302, column: 57, scope: !246)
!301 = !DILocation(line: 306, column: 13, scope: !257)
!302 = !DILocation(line: 302, column: 96, scope: !246, atomGroup: 10, atomRank: 2)
!303 = !DILocation(line: 302, column: 63, scope: !246)
!304 = !DILocation(line: 302, column: 44, scope: !246, atomGroup: 4, atomRank: 1)
!305 = !DILocation(line: 302, column: 5, scope: !224, atomGroup: 5, atomRank: 1)
!306 = distinct !{!306, !307, !308}
!307 = !DILocation(line: 302, column: 5, scope: !224)
!308 = !DILocation(line: 308, column: 5, scope: !224)
!309 = !DILocation(line: 309, column: 1, scope: !224, atomGroup: 12, atomRank: 1)
!310 = distinct !DISubprogram(name: "StgNav_Init", scope: !5, file: !5, line: 98, type: !73, scopeLine: 98, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!311 = !DILocation(line: 99, column: 9, scope: !312)
!312 = distinct !DILexicalBlock(scope: !310, file: !5, line: 99, column: 9)
!313 = !DILocation(line: 99, column: 17, scope: !312, atomGroup: 1, atomRank: 2)
!314 = !DILocation(line: 99, column: 17, scope: !312, atomGroup: 1, atomRank: 1)
!315 = !DILocation(line: 100, column: 19, scope: !316, atomGroup: 2, atomRank: 3)
!316 = distinct !DILexicalBlock(scope: !312, file: !5, line: 99, column: 23)
!317 = !DILocation(line: 100, column: 19, scope: !316, atomGroup: 2, atomRank: 2)
!318 = !DILocation(line: 100, column: 17, scope: !316, atomGroup: 2, atomRank: 1)
!319 = !DILocation(line: 101, column: 9, scope: !316)
!320 = !DILocation(line: 102, column: 9, scope: !316)
!321 = !DILocation(line: 102, column: 18, scope: !316)
!322 = !DILocation(line: 102, column: 24, scope: !316, atomGroup: 3, atomRank: 1)
!323 = !DILocation(line: 103, column: 9, scope: !316)
!324 = !DILocation(line: 103, column: 23, scope: !316, atomGroup: 4, atomRank: 1)
!325 = !DILocation(line: 104, column: 9, scope: !316)
!326 = !DILocation(line: 104, column: 18, scope: !316)
!327 = !DILocation(line: 104, column: 23, scope: !316, atomGroup: 5, atomRank: 1)
!328 = !DILocation(line: 105, column: 9, scope: !316)
!329 = !DILocation(line: 105, column: 18, scope: !316)
!330 = !DILocation(line: 105, column: 25, scope: !316, atomGroup: 6, atomRank: 1)
!331 = !DILocation(line: 106, column: 26, scope: !316, atomGroup: 7, atomRank: 2)
!332 = !DILocation(line: 106, column: 9, scope: !316)
!333 = !DILocation(line: 106, column: 18, scope: !316)
!334 = !DILocation(line: 106, column: 24, scope: !316, atomGroup: 7, atomRank: 1)
!335 = !DILocation(line: 107, column: 25, scope: !316, atomGroup: 8, atomRank: 3)
!336 = !DILocation(line: 107, column: 25, scope: !316, atomGroup: 8, atomRank: 2)
!337 = !DILocation(line: 107, column: 9, scope: !316)
!338 = !DILocation(line: 107, column: 18, scope: !316)
!339 = !DILocation(line: 107, column: 23, scope: !316, atomGroup: 8, atomRank: 1)
!340 = !DILocation(line: 108, column: 16, scope: !316)
!341 = !DILocation(line: 108, column: 25, scope: !316)
!342 = !DILocation(line: 108, column: 9, scope: !316)
!343 = !DILocation(line: 109, column: 27, scope: !316, atomGroup: 9, atomRank: 3)
!344 = !DILocation(line: 109, column: 27, scope: !316, atomGroup: 9, atomRank: 2)
!345 = !DILocation(line: 109, column: 9, scope: !316)
!346 = !DILocation(line: 109, column: 18, scope: !316)
!347 = !DILocation(line: 109, column: 25, scope: !316, atomGroup: 9, atomRank: 1)
!348 = !DILocation(line: 110, column: 16, scope: !316)
!349 = !DILocation(line: 110, column: 25, scope: !316)
!350 = !DILocation(line: 110, column: 9, scope: !316)
!351 = !DILocation(line: 49, column: 9, scope: !97, inlinedAt: !352)
!352 = distinct !DILocation(line: 111, column: 9, scope: !316)
!353 = !DILocation(line: 49, column: 18, scope: !97, inlinedAt: !352)
!354 = !DILocation(line: 49, column: 24, scope: !97, inlinedAt: !352, atomGroup: 1, atomRank: 2)
!355 = !DILocation(line: 49, column: 24, scope: !97, inlinedAt: !352, atomGroup: 1, atomRank: 1)
!356 = !DILocation(line: 52, column: 42, scope: !90, inlinedAt: !352)
!357 = !DILocation(line: 52, column: 55, scope: !90, inlinedAt: !352)
!358 = !DILocation(line: 52, column: 55, scope: !90, inlinedAt: !352, atomGroup: 3, atomRank: 2)
!359 = !DILocation(line: 0, scope: !90, inlinedAt: !352)
!360 = !DILocation(line: 53, column: 13, scope: !90, inlinedAt: !352)
!361 = !DILocation(line: 53, column: 13, scope: !90, inlinedAt: !352, atomGroup: 4, atomRank: 2)
!362 = !DILocation(line: 54, column: 11, scope: !90, inlinedAt: !352)
!363 = !DILocation(line: 54, column: 11, scope: !90, inlinedAt: !352, atomGroup: 5, atomRank: 2)
!364 = !DILocation(line: 56, column: 13, scope: !110, inlinedAt: !352, atomGroup: 7, atomRank: 2)
!365 = !DILocation(line: 56, column: 13, scope: !110, inlinedAt: !352, atomGroup: 7, atomRank: 1)
!366 = !DILocation(line: 55, column: 54, scope: !90, inlinedAt: !352)
!367 = !DILocation(line: 55, column: 43, scope: !90, inlinedAt: !352, atomGroup: 6, atomRank: 2)
!368 = !DILocation(line: 59, column: 19, scope: !90, inlinedAt: !352, atomGroup: 9, atomRank: 1)
!369 = !DILocation(line: 60, column: 86, scope: !90, inlinedAt: !352, atomGroup: 10, atomRank: 2)
!370 = !DILocation(line: 60, column: 5, scope: !90, inlinedAt: !352)
!371 = !DILocation(line: 60, column: 14, scope: !90, inlinedAt: !352)
!372 = !DILocation(line: 60, column: 20, scope: !90, inlinedAt: !352)
!373 = !DILocation(line: 60, column: 26, scope: !90, inlinedAt: !352, atomGroup: 10, atomRank: 1)
!374 = !DILocation(line: 61, column: 9, scope: !121, inlinedAt: !352)
!375 = !DILocation(line: 61, column: 18, scope: !121, inlinedAt: !352)
!376 = !DILocation(line: 61, column: 24, scope: !121, inlinedAt: !352)
!377 = !DILocation(line: 61, column: 32, scope: !121, inlinedAt: !352, atomGroup: 11, atomRank: 2)
!378 = !DILocation(line: 61, column: 32, scope: !121, inlinedAt: !352, atomGroup: 11, atomRank: 1)
!379 = !DILocation(line: 64, column: 14, scope: !90, inlinedAt: !352)
!380 = !DILocation(line: 64, column: 20, scope: !90, inlinedAt: !352, atomGroup: 13, atomRank: 1)
!381 = !DILocation(line: 65, column: 5, scope: !90, inlinedAt: !352, atomGroup: 14, atomRank: 1)
!382 = !DILocation(line: 113, column: 1, scope: !310, atomGroup: 10, atomRank: 1)
!383 = !DISubprogram(name: "Heap_Alloc", scope: !172, file: !172, line: 23, type: !384, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!384 = !DISubroutineType(types: !385)
!385 = !{!175, !25, !17, !25, !25}
!386 = !DISubprogram(name: "memset", scope: !5, file: !5, line: 14, type: !387, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!387 = !DISubroutineType(types: !388)
!388 = !{!175, !175, !25, !17}
!389 = !DISubprogram(name: "Battle_GetStage", scope: !5, file: !5, line: 20, type: !73, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!390 = distinct !DISubprogram(name: "StgNav_FindNearest", scope: !5, file: !5, line: 117, type: !391, scopeLine: 117, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !394, keyInstructions: true)
!391 = !DISubroutineType(types: !392)
!392 = !{!25, !393}
!393 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !57, size: 64)
!394 = !{!395, !396, !397, !398, !399, !400, !403}
!395 = !DILocalVariable(name: "pos", arg: 1, scope: !390, file: !5, line: 117, type: !393)
!396 = !DILocalVariable(name: "d", scope: !390, file: !5, line: 118, type: !57)
!397 = !DILocalVariable(name: "best", scope: !390, file: !5, line: 119, type: !25)
!398 = !DILocalVariable(name: "bestDist", scope: !390, file: !5, line: 120, type: !39)
!399 = !DILocalVariable(name: "i", scope: !390, file: !5, line: 121, type: !25)
!400 = !DILocalVariable(name: "node", scope: !401, file: !5, line: 124, type: !30)
!401 = distinct !DILexicalBlock(scope: !402, file: !5, line: 123, column: 48)
!402 = distinct !DILexicalBlock(scope: !390, file: !5, line: 123, column: 5)
!403 = !DILocalVariable(name: "dist", scope: !401, file: !5, line: 125, type: !39)
!404 = distinct !DIAssignID()
!405 = !DILocation(line: 0, scope: !390)
!406 = !DILocation(line: 118, column: 5, scope: !390)
!407 = !DILocation(line: 123, column: 21, scope: !402)
!408 = !DILocation(line: 123, column: 30, scope: !402)
!409 = !DILocation(line: 123, column: 36, scope: !402)
!410 = !DILocation(line: 123, column: 19, scope: !402, atomGroup: 81, atomRank: 1)
!411 = !DILocation(line: 123, column: 5, scope: !390, atomGroup: 82, atomRank: 1)
!412 = !DILocation(line: 124, column: 60, scope: !401)
!413 = !DILocation(line: 124, column: 45, scope: !401, atomGroup: 6, atomRank: 2)
!414 = !DILocation(line: 0, scope: !401)
!415 = !DILocation(line: 127, column: 19, scope: !416)
!416 = distinct !DILexicalBlock(scope: !401, file: !5, line: 127, column: 13)
!417 = !DILocation(line: 127, column: 25, scope: !416)
!418 = !DILocation(line: 127, column: 25, scope: !416, atomGroup: 7, atomRank: 2)
!419 = !DILocation(line: 127, column: 25, scope: !416, atomGroup: 7, atomRank: 1)
!420 = !DILocation(line: 130, column: 27, scope: !401)
!421 = !DILocation(line: 130, column: 9, scope: !401)
!422 = !DILocation(line: 131, column: 16, scope: !401, atomGroup: 9, atomRank: 2)
!423 = !DILocation(line: 132, column: 22, scope: !424, atomGroup: 10, atomRank: 2)
!424 = distinct !DILexicalBlock(scope: !401, file: !5, line: 132, column: 13)
!425 = !DILocation(line: 0, scope: !402)
!426 = !DILocation(line: 123, column: 44, scope: !402, atomGroup: 14, atomRank: 2)
!427 = !DILocation(line: 123, column: 19, scope: !402, atomGroup: 4, atomRank: 1)
!428 = !DILocation(line: 123, column: 5, scope: !390, atomGroup: 5, atomRank: 1)
!429 = distinct !{!429, !430, !431}
!430 = !DILocation(line: 123, column: 5, scope: !390)
!431 = !DILocation(line: 137, column: 5, scope: !390)
!432 = !DILocation(line: 119, column: 9, scope: !390, atomGroup: 1, atomRank: 1)
!433 = !DILocation(line: 139, column: 1, scope: !390)
!434 = !DILocation(line: 138, column: 5, scope: !390, atomGroup: 17, atomRank: 1)
!435 = !DISubprogram(name: "Vec3_Sub", scope: !5, file: !5, line: 17, type: !436, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!436 = !DISubroutineType(types: !437)
!437 = !{null, !393, !393, !393}
!438 = !DISubprogram(name: "Vec3_Length", scope: !5, file: !5, line: 18, type: !439, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!439 = !DISubroutineType(types: !440)
!440 = !{!39, !393}
!441 = distinct !DISubprogram(name: "StgNavNode_Clear", scope: !5, file: !5, line: 142, type: !442, scopeLine: 142, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !445, keyInstructions: true)
!442 = !DISubroutineType(types: !443)
!443 = !{null, !444}
!444 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !31, size: 64)
!445 = !{!446, !447, !448}
!446 = !DILocalVariable(name: "node", arg: 1, scope: !441, file: !5, line: 142, type: !444)
!447 = !DILocalVariable(name: "i", scope: !441, file: !5, line: 143, type: !25)
!448 = !DILocalVariable(name: "none", scope: !441, file: !5, line: 144, type: !51)
!449 = !DILocation(line: 0, scope: !441)
!450 = !DILocation(line: 146, column: 5, scope: !441)
!451 = !DILocation(line: 147, column: 11, scope: !441)
!452 = !DILocation(line: 147, column: 17, scope: !441, atomGroup: 1, atomRank: 1)
!453 = !DILocation(line: 148, column: 11, scope: !441)
!454 = !DILocation(line: 148, column: 15, scope: !441, atomGroup: 2, atomRank: 1)
!455 = !DILocation(line: 150, column: 9, scope: !456)
!456 = distinct !DILexicalBlock(scope: !457, file: !5, line: 149, column: 30)
!457 = distinct !DILexicalBlock(scope: !441, file: !5, line: 149, column: 5)
!458 = !DILocation(line: 150, column: 24, scope: !456, atomGroup: 6, atomRank: 1)
!459 = !DILocation(line: 150, column: 24, scope: !456, atomGroup: 87, atomRank: 1)
!460 = !DILocation(line: 150, column: 24, scope: !456, atomGroup: 91, atomRank: 1)
!461 = !DILocation(line: 154, column: 9, scope: !462)
!462 = distinct !DILexicalBlock(scope: !463, file: !5, line: 153, column: 30)
!463 = distinct !DILexicalBlock(scope: !441, file: !5, line: 153, column: 5)
!464 = !DILocation(line: 154, column: 23, scope: !462, atomGroup: 13, atomRank: 1)
!465 = !DILocation(line: 154, column: 23, scope: !462, atomGroup: 95, atomRank: 1)
!466 = !DILocation(line: 154, column: 23, scope: !462, atomGroup: 99, atomRank: 1)
!467 = !DILocation(line: 154, column: 23, scope: !462, atomGroup: 103, atomRank: 1)
!468 = !DILocation(line: 154, column: 23, scope: !462, atomGroup: 107, atomRank: 1)
!469 = !DILocation(line: 154, column: 23, scope: !462, atomGroup: 111, atomRank: 1)
!470 = !DILocation(line: 156, column: 1, scope: !441, atomGroup: 16, atomRank: 1)
!471 = !DISubprogram(name: "Vec4_Set", scope: !5, file: !5, line: 16, type: !472, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!472 = !DISubroutineType(types: !473)
!473 = !{null, !393, !39, !39, !39, !39}
!474 = distinct !DISubprogram(name: "StgNav_SwapEntries", scope: !5, file: !5, line: 159, type: !475, scopeLine: 159, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !485, keyInstructions: true)
!475 = !DISubroutineType(types: !476)
!476 = !{null, !477, !477}
!477 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !478, size: 64)
!478 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgNavEntry", file: !21, line: 298, baseType: !479)
!479 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgNavEntry", file: !21, line: 294, size: 96, elements: !480)
!480 = !{!481, !482, !484}
!481 = !DIDerivedType(tag: DW_TAG_member, name: "node", scope: !479, file: !21, line: 295, baseType: !25, size: 32)
!482 = !DIDerivedType(tag: DW_TAG_member, name: "from", scope: !479, file: !21, line: 296, baseType: !483, size: 32, offset: 32)
!483 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !479, size: 32)
!484 = !DIDerivedType(tag: DW_TAG_member, name: "steps", scope: !479, file: !21, line: 297, baseType: !25, size: 32, offset: 64)
!485 = !{!486, !487, !488}
!486 = !DILocalVariable(name: "a", arg: 1, scope: !474, file: !5, line: 159, type: !477)
!487 = !DILocalVariable(name: "b", arg: 2, scope: !474, file: !5, line: 159, type: !477)
!488 = !DILocalVariable(name: "tmp", scope: !474, file: !5, line: 160, type: !478)
!489 = distinct !DIAssignID()
!490 = !DILocation(line: 0, scope: !474)
!491 = !DILocation(line: 160, column: 5, scope: !474)
!492 = !DILocation(line: 162, column: 11, scope: !474, atomGroup: 1, atomRank: 1)
!493 = distinct !DIAssignID()
!494 = !DILocation(line: 163, column: 10, scope: !474, atomGroup: 2, atomRank: 1)
!495 = !DILocation(line: 164, column: 10, scope: !474, atomGroup: 3, atomRank: 1)
!496 = !DILocation(line: 165, column: 1, scope: !474)
!497 = !DILocation(line: 165, column: 1, scope: !474, atomGroup: 4, atomRank: 1)
!498 = distinct !DISubprogram(name: "StgNav_SortEntries", scope: !5, file: !5, line: 168, type: !499, scopeLine: 168, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !501, keyInstructions: true)
!499 = !DISubroutineType(types: !500)
!500 = !{null, !25, !25, !477}
!501 = !{!502, !503, !504, !505, !506, !507, !513}
!502 = !DILocalVariable(name: "lo", arg: 1, scope: !498, file: !5, line: 168, type: !25)
!503 = !DILocalVariable(name: "hi", arg: 2, scope: !498, file: !5, line: 168, type: !25)
!504 = !DILocalVariable(name: "list", arg: 3, scope: !498, file: !5, line: 168, type: !477)
!505 = !DILocalVariable(name: "last", scope: !498, file: !5, line: 169, type: !25)
!506 = !DILocalVariable(name: "i", scope: !498, file: !5, line: 170, type: !25)
!507 = !DILocalVariable(name: "__r2l1", scope: !508, file: !5, line: 179, type: !477)
!508 = distinct !DILexicalBlock(scope: !509, file: !5, line: 179, column: 14)
!509 = distinct !DILexicalBlock(scope: !510, file: !5, line: 178, column: 45)
!510 = distinct !DILexicalBlock(scope: !511, file: !5, line: 178, column: 13)
!511 = distinct !DILexicalBlock(scope: !512, file: !5, line: 177, column: 36)
!512 = distinct !DILexicalBlock(scope: !498, file: !5, line: 177, column: 5)
!513 = !DILocalVariable(name: "__r2l2", scope: !508, file: !5, line: 179, type: !477)
!514 = distinct !DIAssignID()
!515 = distinct !DIAssignID()
!516 = distinct !DIAssignID()
!517 = !DILocation(line: 0, scope: !498)
!518 = !DILocation(line: 172, column: 12, scope: !519, atomGroup: 126, atomRank: 2)
!519 = distinct !DILexicalBlock(scope: !498, file: !5, line: 172, column: 9)
!520 = !DILocation(line: 172, column: 12, scope: !519, atomGroup: 126, atomRank: 1)
!521 = !DILocation(line: 177, column: 5, scope: !498, atomGroup: 125, atomRank: 1)
!522 = !DILocation(line: 175, column: 25, scope: !498)
!523 = !DILocation(line: 175, column: 45, scope: !498)
!524 = !DILocation(line: 175, column: 51, scope: !498)
!525 = !DILocation(line: 175, column: 36, scope: !498)
!526 = !DILocation(line: 0, scope: !474, inlinedAt: !527)
!527 = distinct !DILocation(line: 175, column: 5, scope: !498)
!528 = !DILocation(line: 160, column: 5, scope: !474, inlinedAt: !527)
!529 = !DILocation(line: 162, column: 11, scope: !474, inlinedAt: !527, atomGroup: 1, atomRank: 1)
!530 = distinct !DIAssignID()
!531 = !DILocation(line: 163, column: 10, scope: !474, inlinedAt: !527, atomGroup: 2, atomRank: 1)
!532 = !DILocation(line: 164, column: 10, scope: !474, inlinedAt: !527, atomGroup: 3, atomRank: 1)
!533 = !DILocation(line: 165, column: 1, scope: !474, inlinedAt: !527)
!534 = !DILocation(line: 177, scope: !498, atomGroup: 4, atomRank: 2)
!535 = !DILocation(line: 178, column: 13, scope: !510)
!536 = !DILocation(line: 178, column: 21, scope: !510)
!537 = !DILocation(line: 178, column: 38, scope: !510)
!538 = !DILocation(line: 178, column: 27, scope: !510, atomGroup: 7, atomRank: 2)
!539 = !DILocation(line: 178, column: 27, scope: !510, atomGroup: 7, atomRank: 1)
!540 = !DILocation(line: 0, scope: !508)
!541 = !DILocation(line: 179, column: 77, scope: !508, atomGroup: 10, atomRank: 2)
!542 = !DILocation(line: 179, column: 72, scope: !508)
!543 = !DILocation(line: 179, column: 72, scope: !508, atomGroup: 9, atomRank: 2)
!544 = !DILocation(line: 0, scope: !474, inlinedAt: !545)
!545 = distinct !DILocation(line: 179, column: 87, scope: !508)
!546 = !DILocation(line: 160, column: 5, scope: !474, inlinedAt: !545)
!547 = !DILocation(line: 162, column: 11, scope: !474, inlinedAt: !545, atomGroup: 1, atomRank: 1)
!548 = distinct !DIAssignID()
!549 = !DILocation(line: 163, column: 10, scope: !474, inlinedAt: !545, atomGroup: 2, atomRank: 1)
!550 = !DILocation(line: 164, column: 10, scope: !474, inlinedAt: !545, atomGroup: 3, atomRank: 1)
!551 = !DILocation(line: 165, column: 1, scope: !474, inlinedAt: !545)
!552 = !DILocation(line: 180, column: 9, scope: !509)
!553 = !DILocation(line: 177, column: 24, scope: !512, atomGroup: 5, atomRank: 1)
!554 = !DILocation(line: 177, column: 5, scope: !498, atomGroup: 6, atomRank: 1)
!555 = distinct !{!555, !556, !557}
!556 = !DILocation(line: 177, column: 5, scope: !498)
!557 = !DILocation(line: 181, column: 5, scope: !498)
!558 = !DILocation(line: 182, column: 25, scope: !498)
!559 = !DILocation(line: 0, scope: !474, inlinedAt: !560)
!560 = distinct !DILocation(line: 182, column: 5, scope: !498)
!561 = !DILocation(line: 160, column: 5, scope: !474, inlinedAt: !560)
!562 = !DILocation(line: 162, column: 11, scope: !474, inlinedAt: !560, atomGroup: 1, atomRank: 1)
!563 = distinct !DIAssignID()
!564 = !DILocation(line: 163, column: 10, scope: !474, inlinedAt: !560, atomGroup: 2, atomRank: 1)
!565 = !DILocation(line: 164, column: 10, scope: !474, inlinedAt: !560, atomGroup: 3, atomRank: 1)
!566 = !DILocation(line: 165, column: 1, scope: !474, inlinedAt: !560)
!567 = !DILocation(line: 183, column: 33, scope: !498)
!568 = !DILocation(line: 183, column: 5, scope: !498)
!569 = !DILocation(line: 184, column: 29, scope: !498)
!570 = !DILocation(line: 172, column: 12, scope: !519, atomGroup: 1, atomRank: 2)
!571 = !DILocation(line: 172, column: 12, scope: !519, atomGroup: 1, atomRank: 1)
!572 = !DILocation(line: 185, column: 1, scope: !498, atomGroup: 13, atomRank: 1)
!573 = distinct !DISubprogram(name: "StgNav_FindPath", scope: !5, file: !5, line: 190, type: !574, scopeLine: 190, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !587, keyInstructions: true)
!574 = !DISubroutineType(types: !575)
!575 = !{null, !393, !576, !578}
!576 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !577, size: 64)
!577 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgNavPoint", file: !21, line: 310, baseType: !35)
!578 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !579, size: 64)
!579 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgNavPath", file: !21, line: 315, baseType: !580)
!580 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgNavPath", file: !21, line: 312, size: 2080, elements: !581)
!581 = !{!582, !586}
!582 = !DIDerivedType(tag: DW_TAG_member, name: "pts", scope: !580, file: !21, line: 313, baseType: !583, size: 2048)
!583 = !DICompositeType(tag: DW_TAG_array_type, baseType: !577, size: 2048, elements: !584)
!584 = !{!585}
!585 = !DISubrange(count: 16)
!586 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !580, file: !21, line: 314, baseType: !25, size: 32, offset: 2048)
!587 = !{!588, !589, !590, !591, !592, !593, !594, !595, !597, !598, !599, !600, !601, !602}
!588 = !DILocalVariable(name: "from", arg: 1, scope: !573, file: !5, line: 190, type: !393)
!589 = !DILocalVariable(name: "to", arg: 2, scope: !573, file: !5, line: 190, type: !576)
!590 = !DILocalVariable(name: "path", arg: 3, scope: !573, file: !5, line: 190, type: !578)
!591 = !DILocalVariable(name: "closedCount", scope: !573, file: !5, line: 191, type: !25)
!592 = !DILocalVariable(name: "openCount", scope: !573, file: !5, line: 192, type: !25)
!593 = !DILocalVariable(name: "start", scope: !573, file: !5, line: 193, type: !25)
!594 = !DILocalVariable(name: "goal", scope: !573, file: !5, line: 194, type: !25)
!595 = !DILocalVariable(name: "e", scope: !573, file: !5, line: 195, type: !596)
!596 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !478, size: 32)
!597 = !DILocalVariable(name: "p", scope: !573, file: !5, line: 196, type: !596)
!598 = !DILocalVariable(name: "node", scope: !573, file: !5, line: 197, type: !30)
!599 = !DILocalVariable(name: "n", scope: !573, file: !5, line: 198, type: !30)
!600 = !DILocalVariable(name: "found", scope: !573, file: !5, line: 199, type: !25)
!601 = !DILocalVariable(name: "i", scope: !573, file: !5, line: 200, type: !25)
!602 = !DILocalVariable(name: "j", scope: !573, file: !5, line: 201, type: !25)
!603 = distinct !DIAssignID()
!604 = distinct !DIAssignID()
!605 = !DILocation(line: 0, scope: !573)
!606 = !DILocation(line: 203, column: 11, scope: !573)
!607 = !DILocation(line: 203, column: 17, scope: !573, atomGroup: 2, atomRank: 1)
!608 = !DILocation(line: 32, column: 9, scope: !76, inlinedAt: !609)
!609 = distinct !DILocation(line: 204, column: 10, scope: !610)
!610 = distinct !DILexicalBlock(scope: !573, file: !5, line: 204, column: 9)
!611 = !DILocation(line: 32, column: 17, scope: !76, inlinedAt: !609, atomGroup: 1, atomRank: 2)
!612 = !DILocation(line: 32, column: 17, scope: !76, inlinedAt: !609, atomGroup: 1, atomRank: 1)
!613 = !DILocation(line: 35, column: 19, scope: !80, inlinedAt: !609)
!614 = !DILocation(line: 35, column: 10, scope: !80, inlinedAt: !609, atomGroup: 3, atomRank: 2)
!615 = !DILocation(line: 35, column: 9, scope: !80, inlinedAt: !609, atomGroup: 3, atomRank: 1)
!616 = !DILocation(line: 38, column: 12, scope: !72, inlinedAt: !609)
!617 = !DILocation(line: 38, column: 31, scope: !72, inlinedAt: !609, atomGroup: 5, atomRank: 3)
!618 = !DILocation(line: 204, column: 9, scope: !610, atomGroup: 3, atomRank: 1)
!619 = !DILocation(line: 0, scope: !390, inlinedAt: !620)
!620 = distinct !DILocation(line: 207, column: 13, scope: !573)
!621 = !DILocation(line: 118, column: 5, scope: !390, inlinedAt: !620)
!622 = !DILocation(line: 123, column: 21, scope: !402, inlinedAt: !620)
!623 = !DILocation(line: 123, column: 30, scope: !402, inlinedAt: !620)
!624 = !DILocation(line: 123, column: 36, scope: !402, inlinedAt: !620)
!625 = !DILocation(line: 123, column: 19, scope: !402, inlinedAt: !620, atomGroup: 81, atomRank: 1)
!626 = !DILocation(line: 123, column: 5, scope: !390, inlinedAt: !620, atomGroup: 82, atomRank: 1)
!627 = !DILocation(line: 124, column: 60, scope: !401, inlinedAt: !620)
!628 = !DILocation(line: 124, column: 45, scope: !401, inlinedAt: !620, atomGroup: 6, atomRank: 2)
!629 = !DILocation(line: 0, scope: !401, inlinedAt: !620)
!630 = !DILocation(line: 127, column: 19, scope: !416, inlinedAt: !620)
!631 = !DILocation(line: 127, column: 25, scope: !416, inlinedAt: !620)
!632 = !DILocation(line: 127, column: 25, scope: !416, inlinedAt: !620, atomGroup: 7, atomRank: 2)
!633 = !DILocation(line: 127, column: 25, scope: !416, inlinedAt: !620, atomGroup: 7, atomRank: 1)
!634 = !DILocation(line: 130, column: 27, scope: !401, inlinedAt: !620)
!635 = !DILocation(line: 130, column: 9, scope: !401, inlinedAt: !620)
!636 = !DILocation(line: 131, column: 16, scope: !401, inlinedAt: !620, atomGroup: 9, atomRank: 2)
!637 = !DILocation(line: 132, column: 22, scope: !424, inlinedAt: !620, atomGroup: 10, atomRank: 2)
!638 = !DILocation(line: 0, scope: !402, inlinedAt: !620)
!639 = !DILocation(line: 123, column: 44, scope: !402, inlinedAt: !620, atomGroup: 14, atomRank: 2)
!640 = !DILocation(line: 123, column: 19, scope: !402, inlinedAt: !620, atomGroup: 4, atomRank: 1)
!641 = !DILocation(line: 123, column: 5, scope: !390, inlinedAt: !620, atomGroup: 5, atomRank: 1)
!642 = distinct !{!642, !643, !644}
!643 = !DILocation(line: 123, column: 5, scope: !390, inlinedAt: !620)
!644 = !DILocation(line: 137, column: 5, scope: !390, inlinedAt: !620)
!645 = !DILocation(line: 123, column: 21, scope: !402, inlinedAt: !646)
!646 = distinct !DILocation(line: 208, column: 12, scope: !573)
!647 = !DILocation(line: 119, column: 9, scope: !390, inlinedAt: !620, atomGroup: 1, atomRank: 1)
!648 = !DILocation(line: 139, column: 1, scope: !390, inlinedAt: !620)
!649 = !DILocation(line: 0, scope: !390, inlinedAt: !646)
!650 = !DILocation(line: 118, column: 5, scope: !390, inlinedAt: !646)
!651 = !DILocation(line: 123, column: 30, scope: !402, inlinedAt: !646)
!652 = !DILocation(line: 123, column: 36, scope: !402, inlinedAt: !646)
!653 = !DILocation(line: 123, column: 19, scope: !402, inlinedAt: !646, atomGroup: 81, atomRank: 1)
!654 = !DILocation(line: 123, column: 5, scope: !390, inlinedAt: !646, atomGroup: 82, atomRank: 1)
!655 = !DILocation(line: 139, column: 1, scope: !390, inlinedAt: !646)
!656 = !DILocation(line: 209, column: 15, scope: !657, atomGroup: 129, atomRank: 1)
!657 = distinct !DILexicalBlock(scope: !573, file: !5, line: 209, column: 9)
!658 = !DILocation(line: 124, column: 60, scope: !401, inlinedAt: !646)
!659 = !DILocation(line: 124, column: 45, scope: !401, inlinedAt: !646, atomGroup: 6, atomRank: 2)
!660 = !DILocation(line: 0, scope: !401, inlinedAt: !646)
!661 = !DILocation(line: 127, column: 19, scope: !416, inlinedAt: !646)
!662 = !DILocation(line: 127, column: 25, scope: !416, inlinedAt: !646)
!663 = !DILocation(line: 127, column: 25, scope: !416, inlinedAt: !646, atomGroup: 7, atomRank: 2)
!664 = !DILocation(line: 127, column: 25, scope: !416, inlinedAt: !646, atomGroup: 7, atomRank: 1)
!665 = !DILocation(line: 130, column: 27, scope: !401, inlinedAt: !646)
!666 = !DILocation(line: 130, column: 9, scope: !401, inlinedAt: !646)
!667 = !DILocation(line: 131, column: 16, scope: !401, inlinedAt: !646, atomGroup: 9, atomRank: 2)
!668 = !DILocation(line: 132, column: 22, scope: !424, inlinedAt: !646, atomGroup: 10, atomRank: 2)
!669 = !DILocation(line: 0, scope: !402, inlinedAt: !646)
!670 = !DILocation(line: 123, column: 44, scope: !402, inlinedAt: !646, atomGroup: 14, atomRank: 2)
!671 = !DILocation(line: 123, column: 19, scope: !402, inlinedAt: !646, atomGroup: 4, atomRank: 1)
!672 = !DILocation(line: 123, column: 5, scope: !390, inlinedAt: !646, atomGroup: 5, atomRank: 1)
!673 = distinct !{!673, !674, !675}
!674 = !DILocation(line: 123, column: 5, scope: !390, inlinedAt: !646)
!675 = !DILocation(line: 137, column: 5, scope: !390, inlinedAt: !646)
!676 = !DILocation(line: 209, column: 15, scope: !657, atomGroup: 7, atomRank: 2)
!677 = !DILocation(line: 209, column: 15, scope: !657, atomGroup: 7, atomRank: 1)
!678 = !DILocation(line: 216, column: 18, scope: !573)
!679 = !DILocation(line: 216, column: 18, scope: !573, atomGroup: 12, atomRank: 2)
!680 = !DILocation(line: 217, column: 13, scope: !573, atomGroup: 13, atomRank: 1)
!681 = !DILocation(line: 218, column: 8, scope: !573)
!682 = !DILocation(line: 218, column: 13, scope: !573, atomGroup: 14, atomRank: 1)
!683 = !DILocation(line: 219, column: 8, scope: !573)
!684 = !DILocation(line: 219, column: 14, scope: !573, atomGroup: 15, atomRank: 1)
!685 = !DILocation(line: 220, column: 5, scope: !573)
!686 = !DILocation(line: 221, column: 16, scope: !687)
!687 = distinct !DILexicalBlock(scope: !688, file: !5, line: 221, column: 13)
!688 = distinct !DILexicalBlock(scope: !573, file: !5, line: 220, column: 8)
!689 = !DILocation(line: 221, column: 21, scope: !687, atomGroup: 16, atomRank: 2)
!690 = !DILocation(line: 221, column: 21, scope: !687, atomGroup: 16, atomRank: 1)
!691 = !DILocation(line: 222, column: 34, scope: !692)
!692 = distinct !DILexicalBlock(scope: !687, file: !5, line: 221, column: 30)
!693 = !DILocation(line: 222, column: 34, scope: !692, atomGroup: 18, atomRank: 2)
!694 = !DILocation(line: 222, column: 34, scope: !692, atomGroup: 18, atomRank: 1)
!695 = !DILocation(line: 222, column: 13, scope: !692)
!696 = !DILocation(line: 222, column: 40, scope: !692, atomGroup: 17, atomRank: 1)
!697 = !DILocation(line: 223, column: 23, scope: !698)
!698 = distinct !DILexicalBlock(scope: !692, file: !5, line: 223, column: 17)
!699 = !DILocation(line: 223, column: 29, scope: !698, atomGroup: 19, atomRank: 2)
!700 = !DILocation(line: 223, column: 29, scope: !698, atomGroup: 19, atomRank: 1)
!701 = !DILocation(line: 226, column: 18, scope: !692)
!702 = !DILocation(line: 226, column: 27, scope: !692)
!703 = !DILocation(line: 226, column: 33, scope: !692)
!704 = !DILocation(line: 226, column: 42, scope: !692)
!705 = !DILocation(line: 226, column: 18, scope: !692, atomGroup: 21, atomRank: 2)
!706 = !DILocation(line: 227, column: 34, scope: !692, atomGroup: 23, atomRank: 2)
!707 = !DILocation(line: 227, column: 34, scope: !692, atomGroup: 23, atomRank: 1)
!708 = !DILocation(line: 227, column: 13, scope: !692)
!709 = !DILocation(line: 227, column: 43, scope: !692, atomGroup: 22, atomRank: 1)
!710 = !DILocation(line: 229, column: 23, scope: !692)
!711 = !DILocation(line: 229, column: 28, scope: !692, atomGroup: 136, atomRank: 1)
!712 = !DILocation(line: 229, column: 13, scope: !692, atomGroup: 137, atomRank: 1)
!713 = !DILocation(line: 231, column: 27, scope: !714)
!714 = distinct !DILexicalBlock(scope: !715, file: !5, line: 231, column: 21)
!715 = distinct !DILexicalBlock(scope: !692, file: !5, line: 229, column: 34)
!716 = !DILocation(line: 231, column: 33, scope: !714, atomGroup: 28, atomRank: 2)
!717 = !DILocation(line: 231, column: 33, scope: !714, atomGroup: 28, atomRank: 1)
!718 = !DILocation(line: 234, column: 22, scope: !715)
!719 = !DILocation(line: 234, column: 31, scope: !715)
!720 = !DILocation(line: 234, column: 37, scope: !715)
!721 = !DILocation(line: 234, column: 46, scope: !715)
!722 = !DILocation(line: 234, column: 22, scope: !715, atomGroup: 30, atomRank: 2)
!723 = !DILocation(line: 235, column: 38, scope: !715, atomGroup: 32, atomRank: 2)
!724 = !DILocation(line: 235, column: 38, scope: !715, atomGroup: 32, atomRank: 1)
!725 = !DILocation(line: 235, column: 17, scope: !715)
!726 = !DILocation(line: 235, column: 47, scope: !715, atomGroup: 31, atomRank: 1)
!727 = !DILocation(line: 229, column: 28, scope: !692, atomGroup: 25, atomRank: 1)
!728 = !DILocation(line: 229, column: 13, scope: !692, atomGroup: 26, atomRank: 1)
!729 = distinct !{!729, !730, !731}
!730 = !DILocation(line: 229, column: 13, scope: !692)
!731 = !DILocation(line: 236, column: 13, scope: !692)
!732 = !DILocation(line: 239, column: 9, scope: !688)
!733 = !DILocation(line: 239, column: 18, scope: !688)
!734 = !DILocation(line: 239, column: 40, scope: !688, atomGroup: 34, atomRank: 1)
!735 = !DILocation(line: 241, column: 18, scope: !688, atomGroup: 36, atomRank: 2)
!736 = !DILocation(line: 242, column: 17, scope: !688)
!737 = !DILocation(line: 242, column: 26, scope: !688)
!738 = !DILocation(line: 242, column: 32, scope: !688)
!739 = !DILocation(line: 242, column: 41, scope: !688)
!740 = !DILocation(line: 242, column: 17, scope: !688, atomGroup: 37, atomRank: 2)
!741 = !DILocation(line: 243, column: 9, scope: !688, atomGroup: 135, atomRank: 1)
!742 = !DILocation(line: 244, column: 17, scope: !743)
!743 = distinct !DILexicalBlock(scope: !744, file: !5, line: 244, column: 17)
!744 = distinct !DILexicalBlock(scope: !745, file: !5, line: 243, column: 33)
!745 = distinct !DILexicalBlock(scope: !688, file: !5, line: 243, column: 9)
!746 = !DILocation(line: 244, column: 31, scope: !743, atomGroup: 41, atomRank: 2)
!747 = !DILocation(line: 244, column: 31, scope: !743, atomGroup: 41, atomRank: 1)
!748 = !DILocation(line: 247, column: 23, scope: !749)
!749 = distinct !DILexicalBlock(scope: !744, file: !5, line: 247, column: 17)
!750 = !DILocation(line: 247, column: 29, scope: !749)
!751 = !DILocation(line: 247, column: 29, scope: !749, atomGroup: 43, atomRank: 2)
!752 = !DILocation(line: 247, column: 29, scope: !749, atomGroup: 43, atomRank: 1)
!753 = !DILocation(line: 251, column: 13, scope: !744, atomGroup: 131, atomRank: 1)
!754 = !DILocation(line: 251, column: 43, scope: !755, atomGroup: 52, atomRank: 2)
!755 = distinct !DILexicalBlock(scope: !744, file: !5, line: 251, column: 13)
!756 = !DILocation(line: 251, column: 27, scope: !755, atomGroup: 47, atomRank: 1)
!757 = !DILocation(line: 251, column: 13, scope: !744, atomGroup: 48, atomRank: 1)
!758 = distinct !{!758, !759, !760}
!759 = !DILocation(line: 251, column: 13, scope: !744)
!760 = !DILocation(line: 256, column: 13, scope: !744)
!761 = !DILocation(line: 260, column: 27, scope: !762, atomGroup: 132, atomRank: 1)
!762 = distinct !DILexicalBlock(scope: !744, file: !5, line: 260, column: 13)
!763 = !DILocation(line: 260, column: 13, scope: !744, atomGroup: 133, atomRank: 1)
!764 = !DILocation(line: 252, column: 21, scope: !765)
!765 = distinct !DILexicalBlock(scope: !766, file: !5, line: 252, column: 21)
!766 = distinct !DILexicalBlock(scope: !755, file: !5, line: 251, column: 47)
!767 = !DILocation(line: 252, column: 40, scope: !765)
!768 = !DILocation(line: 252, column: 45, scope: !765, atomGroup: 49, atomRank: 2)
!769 = !DILocation(line: 252, column: 45, scope: !765, atomGroup: 49, atomRank: 1)
!770 = !DILocation(line: 260, column: 41, scope: !762, atomGroup: 62, atomRank: 2)
!771 = !DILocation(line: 260, column: 27, scope: !762, atomGroup: 57, atomRank: 1)
!772 = !DILocation(line: 260, column: 13, scope: !744, atomGroup: 58, atomRank: 1)
!773 = distinct !{!773, !774, !775}
!774 = !DILocation(line: 260, column: 13, scope: !744)
!775 = !DILocation(line: 265, column: 13, scope: !744)
!776 = !DILocation(line: 261, column: 21, scope: !777)
!777 = distinct !DILexicalBlock(scope: !778, file: !5, line: 261, column: 21)
!778 = distinct !DILexicalBlock(scope: !762, file: !5, line: 260, column: 45)
!779 = !DILocation(line: 261, column: 38, scope: !777)
!780 = !DILocation(line: 261, column: 43, scope: !777, atomGroup: 59, atomRank: 2)
!781 = !DILocation(line: 261, column: 43, scope: !777, atomGroup: 59, atomRank: 1)
!782 = !DILocation(line: 269, column: 13, scope: !744)
!783 = !DILocation(line: 269, column: 43, scope: !744, atomGroup: 66, atomRank: 1)
!784 = !DILocation(line: 270, column: 46, scope: !744)
!785 = !DILocation(line: 270, column: 55, scope: !744)
!786 = !DILocation(line: 270, column: 46, scope: !744, atomGroup: 67, atomRank: 2)
!787 = !DILocation(line: 270, column: 22, scope: !744)
!788 = !DILocation(line: 270, column: 13, scope: !744)
!789 = !DILocation(line: 270, column: 38, scope: !744)
!790 = !DILocation(line: 270, column: 43, scope: !744, atomGroup: 67, atomRank: 1)
!791 = !DILocation(line: 271, column: 49, scope: !744)
!792 = !DILocation(line: 271, column: 55, scope: !744, atomGroup: 68, atomRank: 2)
!793 = !DILocation(line: 271, column: 13, scope: !744)
!794 = !DILocation(line: 271, column: 22, scope: !744)
!795 = !DILocation(line: 271, column: 38, scope: !744)
!796 = !DILocation(line: 271, column: 44, scope: !744, atomGroup: 68, atomRank: 1)
!797 = !DILocation(line: 272, column: 22, scope: !744, atomGroup: 69, atomRank: 2)
!798 = !DILocation(line: 273, column: 9, scope: !744, atomGroup: 71, atomRank: 1)
!799 = !DILocation(line: 0, scope: !688)
!800 = !DILocation(line: 243, column: 29, scope: !745, atomGroup: 70, atomRank: 2)
!801 = !DILocation(line: 243, column: 23, scope: !745, atomGroup: 39, atomRank: 1)
!802 = !DILocation(line: 243, column: 9, scope: !688, atomGroup: 40, atomRank: 1)
!803 = distinct !{!803, !804, !805}
!804 = !DILocation(line: 243, column: 9, scope: !688)
!805 = !DILocation(line: 273, column: 9, scope: !688)
!806 = !DILocation(line: 240, column: 20, scope: !688, atomGroup: 35, atomRank: 2)
!807 = !DILocation(line: 274, column: 41, scope: !688)
!808 = !DILocation(line: 274, column: 46, scope: !688)
!809 = !DILocation(line: 274, column: 55, scope: !688)
!810 = !DILocation(line: 274, column: 9, scope: !688)
!811 = !DILocation(line: 275, column: 14, scope: !688)
!812 = !DILocation(line: 275, column: 23, scope: !688)
!813 = !DILocation(line: 275, column: 14, scope: !688, atomGroup: 72, atomRank: 2)
!814 = !DILocation(line: 276, column: 24, scope: !573, atomGroup: 73, atomRank: 1)
!815 = !DILocation(line: 276, column: 5, scope: !688, atomGroup: 74, atomRank: 1)
!816 = distinct !{!816, !685, !817}
!817 = !DILocation(line: 276, column: 28, scope: !573)
!818 = !DILocation(line: 277, column: 1, scope: !573, atomGroup: 75, atomRank: 1)
!819 = distinct !DISubprogram(name: "StgNav_UnblockObj", scope: !5, file: !5, line: 280, type: !225, scopeLine: 280, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !820, keyInstructions: true)
!820 = !{!821, !822}
!821 = !DILocalVariable(name: "idx", arg: 1, scope: !819, file: !5, line: 280, type: !25)
!822 = !DILocalVariable(name: "node", scope: !819, file: !5, line: 281, type: !30)
!823 = !DILocation(line: 0, scope: !819)
!824 = !DILocation(line: 32, column: 9, scope: !76, inlinedAt: !825)
!825 = distinct !DILocation(line: 283, column: 10, scope: !826)
!826 = distinct !DILexicalBlock(scope: !819, file: !5, line: 283, column: 9)
!827 = !DILocation(line: 32, column: 17, scope: !76, inlinedAt: !825, atomGroup: 1, atomRank: 2)
!828 = !DILocation(line: 32, column: 17, scope: !76, inlinedAt: !825, atomGroup: 1, atomRank: 1)
!829 = !DILocation(line: 35, column: 19, scope: !80, inlinedAt: !825)
!830 = !DILocation(line: 35, column: 10, scope: !80, inlinedAt: !825, atomGroup: 3, atomRank: 2)
!831 = !DILocation(line: 35, column: 9, scope: !80, inlinedAt: !825, atomGroup: 3, atomRank: 1)
!832 = !DILocation(line: 38, column: 12, scope: !72, inlinedAt: !825)
!833 = !DILocation(line: 38, column: 31, scope: !72, inlinedAt: !825, atomGroup: 5, atomRank: 3)
!834 = !DILocation(line: 283, column: 9, scope: !826, atomGroup: 1, atomRank: 1)
!835 = !DILocation(line: 286, column: 17, scope: !819)
!836 = !DILocation(line: 286, column: 26, scope: !819)
!837 = !DILocation(line: 286, column: 84, scope: !838)
!838 = distinct !DILexicalBlock(scope: !819, file: !5, line: 286, column: 5)
!839 = !DILocation(line: 286, column: 44, scope: !838, atomGroup: 139, atomRank: 1)
!840 = !DILocation(line: 286, column: 5, scope: !819, atomGroup: 140, atomRank: 1)
!841 = !DILocation(line: 286, column: 32, scope: !819)
!842 = !DILocation(line: 286, column: 32, scope: !819, atomGroup: 3, atomRank: 2)
!843 = !DILocation(line: 287, column: 19, scope: !844)
!844 = distinct !DILexicalBlock(scope: !845, file: !5, line: 287, column: 13)
!845 = distinct !DILexicalBlock(scope: !838, file: !5, line: 286, column: 100)
!846 = !DILocation(line: 287, column: 25, scope: !844)
!847 = !DILocation(line: 287, column: 25, scope: !844, atomGroup: 6, atomRank: 2)
!848 = !DILocation(line: 287, column: 25, scope: !844, atomGroup: 6, atomRank: 1)
!849 = !DILocation(line: 288, column: 27, scope: !850, atomGroup: 7, atomRank: 1)
!850 = distinct !DILexicalBlock(scope: !851, file: !5, line: 288, column: 17)
!851 = distinct !DILexicalBlock(scope: !844, file: !5, line: 287, column: 30)
!852 = !DILocation(line: 288, column: 43, scope: !850)
!853 = !DILocation(line: 288, column: 34, scope: !850, atomGroup: 8, atomRank: 2)
!854 = !DILocation(line: 288, column: 27, scope: !850, atomGroup: 8, atomRank: 1)
!855 = !DILocation(line: 289, column: 29, scope: !856, atomGroup: 9, atomRank: 2)
!856 = distinct !DILexicalBlock(scope: !850, file: !5, line: 288, column: 48)
!857 = !DILocation(line: 289, column: 29, scope: !856, atomGroup: 9, atomRank: 1)
!858 = !DILocation(line: 286, column: 48, scope: !838)
!859 = !DILocation(line: 286, column: 57, scope: !838)
!860 = !DILocation(line: 290, column: 13, scope: !856)
!861 = !DILocation(line: 286, column: 96, scope: !838, atomGroup: 10, atomRank: 2)
!862 = !DILocation(line: 286, column: 63, scope: !838)
!863 = !DILocation(line: 286, column: 44, scope: !838, atomGroup: 4, atomRank: 1)
!864 = !DILocation(line: 286, column: 5, scope: !819, atomGroup: 5, atomRank: 1)
!865 = distinct !{!865, !866, !867}
!866 = !DILocation(line: 286, column: 5, scope: !819)
!867 = !DILocation(line: 292, column: 5, scope: !819)
!868 = !DILocation(line: 293, column: 1, scope: !819, atomGroup: 12, atomRank: 1)
