; ModuleID = '/src/src/sys/gfxm_b_b.c'
source_filename = "/src/src/sys/gfxm_b_b.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.TexBltPacket = type { [4 x i32], [2 x i64], i64, i64 }
%struct.TexChainEnt = type { i32, i32, i64 }
%struct.TexChain = type { i32, i32, i32, i32 }
%struct.TexEntry = type { i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, [8 x i8], i64, i32, i32 }

@gTexBltPacket = external global %struct.TexBltPacket, align 8

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @TexChain_WriteTags(ptr dead_on_return noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !61 {
    #dbg_value(ptr %0, !73, !DIExpression(DW_OP_deref), !76)
    #dbg_value(i32 0, !75, !DIExpression(), !76)
    #dbg_value(i32 0, !74, !DIExpression(), !76)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %3 = load i32, ptr %2, align 4, !dbg !77
  %4 = icmp eq i32 %3, 0, !dbg !79
  br i1 %4, label %35, label %5, !dbg !80

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 4
  br label %7, !dbg !80

7:                                                ; preds = %5, %7
  %8 = phi i32 [ 0, %5 ], [ %29, %7 ]
  %9 = phi i32 [ 0, %5 ], [ %32, %7 ]
    #dbg_value(i32 %8, !75, !DIExpression(), !76)
    #dbg_value(i32 %9, !74, !DIExpression(), !76)
  %10 = load ptr addrspace(271), ptr %0, align 4, !dbg !81
  %11 = getelementptr inbounds nuw %struct.TexChainEnt, ptr addrspace(271) %10, i32 %9, !dbg !83
  %12 = load i32, ptr addrspace(271) %11, align 8, !dbg !84
  %13 = sdiv i32 %12, 16, !dbg !85
  %14 = add nsw i32 %13, 805306368, !dbg !86
  %15 = load ptr addrspace(271), ptr %6, align 4, !dbg !87
    #dbg_value(i32 %8, !75, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !76)
  %16 = getelementptr inbounds nuw i32, ptr addrspace(271) %15, i32 %8, !dbg !88
  store i32 %14, ptr addrspace(271) %16, align 4, !dbg !89
  %17 = load ptr addrspace(271), ptr %0, align 4, !dbg !90
  %18 = getelementptr inbounds nuw %struct.TexChainEnt, ptr addrspace(271) %17, i32 %9, !dbg !91
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 4, !dbg !92
  %20 = load ptr addrspace(271), ptr addrspace(271) %19, align 4, !dbg !93
  %21 = ptrtoint ptr addrspace(271) %20 to i32, !dbg !94
  %22 = load ptr addrspace(271), ptr %6, align 4, !dbg !95
    #dbg_value(i32 %8, !75, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !76)
  %23 = getelementptr i32, ptr addrspace(271) %22, i32 %8, !dbg !96
  %24 = getelementptr i8, ptr addrspace(271) %23, i32 4, !dbg !96
  store i32 %21, ptr addrspace(271) %24, align 4, !dbg !97
  %25 = load ptr addrspace(271), ptr %6, align 4, !dbg !98
    #dbg_value(i32 %8, !75, !DIExpression(DW_OP_constu, 3, DW_OP_or, DW_OP_stack_value), !76)
  %26 = getelementptr i32, ptr addrspace(271) %25, i32 %8, !dbg !99
  %27 = getelementptr i8, ptr addrspace(271) %26, i32 8, !dbg !99
  store i32 0, ptr addrspace(271) %27, align 4, !dbg !100
  %28 = load ptr addrspace(271), ptr %6, align 4, !dbg !101
  %29 = add nuw nsw i32 %8, 4, !dbg !102
    #dbg_value(i32 %29, !75, !DIExpression(), !76)
  %30 = getelementptr inbounds nuw i32, ptr addrspace(271) %28, i32 %8, !dbg !103
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 12, !dbg !103
  store i32 0, ptr addrspace(271) %31, align 4, !dbg !104
  %32 = add nuw i32 %9, 1, !dbg !105
    #dbg_value(i32 %32, !74, !DIExpression(), !76)
  %33 = load i32, ptr %2, align 4, !dbg !77
  %34 = icmp ult i32 %32, %33, !dbg !106
  br i1 %34, label %7, label %35, !dbg !107, !llvm.loop !108

35:                                               ; preds = %7, %1
  %36 = phi i32 [ 0, %1 ], [ %29, %7 ], !dbg !76
  %37 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !111
  %38 = load ptr addrspace(271), ptr %37, align 4, !dbg !111
    #dbg_value(i32 %36, !75, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !76)
  %39 = getelementptr inbounds nuw i32, ptr addrspace(271) %38, i32 %36, !dbg !112
  store i32 1879048192, ptr addrspace(271) %39, align 4, !dbg !113
  %40 = load ptr addrspace(271), ptr %37, align 4, !dbg !114
    #dbg_value(i32 %36, !75, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !76)
  %41 = getelementptr i32, ptr addrspace(271) %40, i32 %36, !dbg !115
  %42 = getelementptr i8, ptr addrspace(271) %41, i32 4, !dbg !115
  store i32 0, ptr addrspace(271) %42, align 4, !dbg !116
  %43 = load ptr addrspace(271), ptr %37, align 4, !dbg !117
    #dbg_value(i32 %36, !75, !DIExpression(DW_OP_plus_uconst, 3, DW_OP_stack_value), !76)
  %44 = getelementptr i32, ptr addrspace(271) %43, i32 %36, !dbg !118
  %45 = getelementptr i8, ptr addrspace(271) %44, i32 8, !dbg !118
  store i32 0, ptr addrspace(271) %45, align 4, !dbg !119
  %46 = load ptr addrspace(271), ptr %37, align 4, !dbg !120
    #dbg_value(i32 %36, !75, !DIExpression(DW_OP_plus_uconst, 4, DW_OP_stack_value), !76)
  %47 = getelementptr i32, ptr addrspace(271) %46, i32 %36, !dbg !121
  %48 = getelementptr i8, ptr addrspace(271) %47, i32 12, !dbg !121
  store i32 0, ptr addrspace(271) %48, align 4, !dbg !122
  ret void, !dbg !123
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @TexChain_Build(ptr dead_on_unwind noalias writable sret(%struct.TexChain) align 4 %0, ptr noundef %1) local_unnamed_addr #2 !dbg !124 {
    #dbg_value(ptr %0, !130, !DIExpression(DW_OP_deref), !137)
    #dbg_value(ptr %1, !129, !DIExpression(), !137)
    #dbg_value(i32 16, !132, !DIExpression(), !137)
    #dbg_value(i32 1, !133, !DIExpression(), !137)
  %3 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !138
    #dbg_value(ptr addrspace(271) %3, !131, !DIExpression(), !137)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 8, !dbg !139
  %5 = load i32, ptr addrspace(271) %4, align 8, !dbg !140
  %6 = icmp eq i32 %5, 0, !dbg !141
  br i1 %6, label %7, label %20, !dbg !143

7:                                                ; preds = %20, %2
  %8 = phi i32 [ 16, %2 ], [ %29, %20 ], !dbg !137
  %9 = phi i32 [ 1, %2 ], [ %25, %20 ], !dbg !144
  %10 = phi ptr addrspace(271) [ %3, %2 ], [ %28, %20 ], !dbg !145
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 12, !dbg !146
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !146
  %13 = add nsw i32 %12, %8, !dbg !148
    #dbg_value(i32 %13, !132, !DIExpression(), !137)
  %14 = and i32 %13, 63, !dbg !149
  %15 = icmp eq i32 %14, 0, !dbg !149
  br i1 %15, label %33, label %16, !dbg !151

16:                                               ; preds = %7
  %17 = sdiv i32 %13, 64, !dbg !152
  %18 = shl nsw i32 %17, 6, !dbg !154
  %19 = add nsw i32 %18, 64, !dbg !155
    #dbg_value(i32 %19, !132, !DIExpression(), !137)
  br label %33, !dbg !156

20:                                               ; preds = %2, %20
  %21 = phi i32 [ %31, %20 ], [ %5, %2 ]
  %22 = phi i32 [ %25, %20 ], [ 1, %2 ]
  %23 = phi i32 [ %29, %20 ], [ 16, %2 ]
    #dbg_value(i32 %22, !133, !DIExpression(), !137)
    #dbg_value(i32 %23, !132, !DIExpression(), !137)
  %24 = add nsw i32 %21, %23, !dbg !157
    #dbg_value(i32 %24, !132, !DIExpression(), !137)
  %25 = add nuw nsw i32 %22, 1, !dbg !158
    #dbg_value(i32 %25, !133, !DIExpression(), !137)
  %26 = sext i32 %24 to i64, !dbg !159
  %27 = getelementptr inbounds i8, ptr %1, i64 %26, !dbg !160
  %28 = addrspacecast ptr %27 to ptr addrspace(271), !dbg !161
    #dbg_value(ptr addrspace(271) %28, !131, !DIExpression(), !137)
  %29 = add nsw i32 %24, 16, !dbg !162
    #dbg_value(i32 %29, !132, !DIExpression(), !137)
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 8, !dbg !139
  %31 = load i32, ptr addrspace(271) %30, align 8, !dbg !163
    #dbg_value(i32 %31, !135, !DIExpression(), !164)
  %32 = icmp eq i32 %31, 0, !dbg !165
  br i1 %32, label %7, label %20, !dbg !166

33:                                               ; preds = %16, %7
  %34 = phi i32 [ %13, %7 ], [ %19, %16 ]
    #dbg_value(ptr addrspace(271) poison, !131, !DIExpression(), !137)
    #dbg_value(i32 %9, !133, !DIExpression(), !137)
    #dbg_value(i32 %34, !132, !DIExpression(), !137)
  %35 = tail call ptr @memset(ptr noundef %0, i32 noundef 0, i32 noundef 16) #9, !dbg !167
  %36 = sext i32 %34 to i64, !dbg !168
  %37 = getelementptr inbounds i8, ptr %1, i64 %36, !dbg !169
  %38 = addrspacecast ptr %37 to ptr addrspace(271), !dbg !170
  store ptr addrspace(271) %38, ptr %0, align 4, !dbg !171
  %39 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !172
  store ptr addrspace(271) %3, ptr %39, align 4, !dbg !173
  %40 = shl nsw i32 %9, 4, !dbg !174
    #dbg_value(i32 %40, !134, !DIExpression(), !137)
  %41 = and i32 %9, 3, !dbg !175
  %42 = icmp eq i32 %41, 0, !dbg !175
  %43 = and i32 %40, 2147483584, !dbg !177
  %44 = add nuw nsw i32 %43, 64, !dbg !177
  %45 = select i1 %42, i32 %40, i32 %44, !dbg !177
    #dbg_value(i32 %45, !134, !DIExpression(), !137)
  %46 = add nsw i32 %34, %45, !dbg !178
    #dbg_value(i32 %46, !132, !DIExpression(), !137)
  %47 = sext i32 %46 to i64, !dbg !179
  %48 = getelementptr inbounds i8, ptr %1, i64 %47, !dbg !180
  %49 = addrspacecast ptr %48 to ptr addrspace(271), !dbg !181
  %50 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !182
  store ptr addrspace(271) %49, ptr %50, align 4, !dbg !183
    #dbg_value(i32 0, !133, !DIExpression(), !137)
    #dbg_value(i32 0, !132, !DIExpression(), !137)
  br label %51, !dbg !184

51:                                               ; preds = %69, %33
  %52 = phi i32 [ %83, %69 ], [ 1, %33 ], !dbg !137
  %53 = phi i32 [ %81, %69 ], [ 0, %33 ], !dbg !137
  %54 = phi i32 [ %79, %69 ], [ 0, %33 ], !dbg !137
    #dbg_value(i32 %54, !133, !DIExpression(), !137)
    #dbg_value(i32 %53, !132, !DIExpression(), !137)
  %55 = sext i32 %53 to i64, !dbg !185
  %56 = getelementptr inbounds i8, ptr %1, i64 %55, !dbg !187
  %57 = addrspacecast ptr %56 to ptr addrspace(271), !dbg !188
    #dbg_value(ptr addrspace(271) %57, !131, !DIExpression(), !137)
  %58 = add nsw i32 %53, 16, !dbg !189
    #dbg_value(i32 %58, !132, !DIExpression(), !137)
  %59 = load i64, ptr addrspace(271) %57, align 8, !dbg !190
  %60 = load ptr addrspace(271), ptr %0, align 4, !dbg !191
  %61 = getelementptr inbounds nuw %struct.TexChainEnt, ptr addrspace(271) %60, i32 %54, !dbg !192
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 8, !dbg !193
  store i64 %59, ptr addrspace(271) %62, align 8, !dbg !194
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 8, !dbg !195
  %64 = load i32, ptr addrspace(271) %63, align 8, !dbg !195
  %65 = icmp eq i32 %64, 0, !dbg !197
  br i1 %65, label %66, label %69, !dbg !198

66:                                               ; preds = %51
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 12, !dbg !199
  %68 = load i32, ptr addrspace(271) %67, align 4, !dbg !201
  br label %69, !dbg !202

69:                                               ; preds = %51, %66
  %70 = phi i32 [ %68, %66 ], [ %64, %51 ]
  %71 = load ptr addrspace(271), ptr %0, align 4, !dbg !203
  %72 = getelementptr inbounds nuw %struct.TexChainEnt, ptr addrspace(271) %71, i32 %54, !dbg !203
  store i32 %70, ptr addrspace(271) %72, align 8, !dbg !203
  %73 = sext i32 %58 to i64, !dbg !204
  %74 = getelementptr inbounds i8, ptr %1, i64 %73, !dbg !205
  %75 = addrspacecast ptr %74 to ptr addrspace(271), !dbg !206
  %76 = load ptr addrspace(271), ptr %0, align 4, !dbg !207
  %77 = getelementptr inbounds nuw %struct.TexChainEnt, ptr addrspace(271) %76, i32 %54, !dbg !208
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %77, i32 4, !dbg !209
  store ptr addrspace(271) %75, ptr addrspace(271) %78, align 4, !dbg !210
  %79 = add nuw nsw i32 %54, 1, !dbg !211
    #dbg_value(i32 %79, !133, !DIExpression(), !137)
  %80 = load i32, ptr addrspace(271) %63, align 8, !dbg !212
  %81 = add nsw i32 %80, %58, !dbg !213
    #dbg_value(i32 %81, !132, !DIExpression(), !137)
  %82 = icmp eq i32 %80, 0, !dbg !214
  %83 = add nuw i32 %52, 1, !dbg !215
  br i1 %82, label %84, label %51, !dbg !215, !llvm.loop !216

84:                                               ; preds = %69
  %85 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !218
  store i32 %79, ptr %85, align 4, !dbg !219
  %86 = load ptr addrspace(271), ptr %0, align 4, !dbg !220
    #dbg_value(ptr addrspace(271) %86, !73, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !221)
  %87 = load ptr addrspace(271), ptr %50, align 4, !dbg !220
    #dbg_value(ptr addrspace(271) %87, !73, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !221)
    #dbg_value(i32 %79, !73, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !221)
    #dbg_value(ptr addrspace(271) poison, !73, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !221)
    #dbg_value(ptr undef, !73, !DIExpression(DW_OP_deref), !221)
    #dbg_value(i32 0, !75, !DIExpression(), !221)
    #dbg_value(i32 0, !74, !DIExpression(), !221)
  br label %88, !dbg !223

88:                                               ; preds = %88, %84
  %89 = phi i32 [ 0, %84 ], [ %101, %88 ]
  %90 = phi i32 [ 0, %84 ], [ %103, %88 ]
    #dbg_value(i32 %89, !75, !DIExpression(), !221)
    #dbg_value(i32 %90, !74, !DIExpression(), !221)
  %91 = getelementptr inbounds nuw %struct.TexChainEnt, ptr addrspace(271) %86, i32 %90, !dbg !224
  %92 = load i32, ptr addrspace(271) %91, align 8, !dbg !225
  %93 = sdiv i32 %92, 16, !dbg !226
  %94 = add nsw i32 %93, 805306368, !dbg !227
    #dbg_value(i32 %89, !75, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !221)
  %95 = getelementptr inbounds nuw i32, ptr addrspace(271) %87, i32 %89, !dbg !228
  store i32 %94, ptr addrspace(271) %95, align 4, !dbg !229
  %96 = getelementptr inbounds nuw i8, ptr addrspace(271) %91, i32 4, !dbg !230
  %97 = load ptr addrspace(271), ptr addrspace(271) %96, align 4, !dbg !231
  %98 = ptrtoint ptr addrspace(271) %97 to i32, !dbg !232
    #dbg_value(i32 %89, !75, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !221)
  %99 = getelementptr i8, ptr addrspace(271) %95, i32 4, !dbg !233
  store i32 %98, ptr addrspace(271) %99, align 4, !dbg !234
    #dbg_value(i32 %89, !75, !DIExpression(DW_OP_constu, 3, DW_OP_or, DW_OP_stack_value), !221)
  %100 = getelementptr i8, ptr addrspace(271) %95, i32 8, !dbg !235
  store i32 0, ptr addrspace(271) %100, align 4, !dbg !236
  %101 = add nuw nsw i32 %89, 4, !dbg !237
    #dbg_value(i32 %101, !75, !DIExpression(), !221)
  %102 = getelementptr inbounds nuw i8, ptr addrspace(271) %95, i32 12, !dbg !238
  store i32 0, ptr addrspace(271) %102, align 4, !dbg !239
  %103 = add nuw i32 %90, 1, !dbg !240
    #dbg_value(i32 %103, !74, !DIExpression(), !221)
  %104 = icmp eq i32 %103, %52, !dbg !241
  br i1 %104, label %105, label %88, !dbg !242, !llvm.loop !243

105:                                              ; preds = %88
    #dbg_value(i32 %101, !75, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !221)
  %106 = getelementptr inbounds nuw i32, ptr addrspace(271) %87, i32 %101, !dbg !246
  store i32 1879048192, ptr addrspace(271) %106, align 4, !dbg !247
    #dbg_value(i32 %101, !75, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !221)
  %107 = getelementptr i8, ptr addrspace(271) %106, i32 4, !dbg !248
  store i32 0, ptr addrspace(271) %107, align 4, !dbg !249
    #dbg_value(i32 %101, !75, !DIExpression(DW_OP_plus_uconst, 3, DW_OP_stack_value), !221)
  %108 = getelementptr i8, ptr addrspace(271) %106, i32 8, !dbg !250
  store i32 0, ptr addrspace(271) %108, align 4, !dbg !251
    #dbg_value(i32 %101, !75, !DIExpression(DW_OP_plus_uconst, 4, DW_OP_stack_value), !221)
  %109 = getelementptr i8, ptr addrspace(271) %106, i32 12, !dbg !252
  store i32 0, ptr addrspace(271) %109, align 4, !dbg !253
  ret void, !dbg !254
}

; Function Attrs: noimplicitfloat
declare !dbg !255 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @TexChain_BuildAt(ptr dead_on_unwind noalias writable sret(%struct.TexChain) align 4 captures(none) %0, ptr noundef %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #2 !dbg !259 {
    #dbg_value(ptr %0, !266, !DIExpression(DW_OP_deref), !267)
    #dbg_value(ptr %1, !263, !DIExpression(), !267)
    #dbg_value(i32 %2, !264, !DIExpression(), !267)
    #dbg_value(i32 %3, !265, !DIExpression(), !267)
  tail call void @TexChain_Build(ptr dead_on_unwind nonnull writable sret(%struct.TexChain) align 4 %0, ptr noundef %1) #10, !dbg !268
  %5 = load ptr addrspace(271), ptr %0, align 4, !dbg !269
    #dbg_value(ptr addrspace(271) %5, !270, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !277)
    #dbg_value(ptr addrspace(271) poison, !270, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !277)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !269
  %7 = load i32, ptr %6, align 4, !dbg !269
    #dbg_value(i32 %7, !270, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !277)
    #dbg_value(ptr addrspace(271) poison, !270, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !277)
    #dbg_value(ptr undef, !270, !DIExpression(DW_OP_deref), !277)
    #dbg_value(i32 %3, !275, !DIExpression(), !277)
    #dbg_value(i32 0, !276, !DIExpression(), !277)
  %8 = icmp eq i32 %7, 0, !dbg !279
  br i1 %8, label %61, label %9, !dbg !281

9:                                                ; preds = %4
  %10 = and i32 %7, 3, !dbg !282
  %11 = icmp ult i32 %7, 4, !dbg !282
  br i1 %11, label %46, label %12, !dbg !282

12:                                               ; preds = %9
  %13 = and i32 %7, -4, !dbg !282
  br label %14, !dbg !282

14:                                               ; preds = %14, %12
  %15 = phi i32 [ 0, %12 ], [ %41, %14 ]
  %16 = phi i32 [ 0, %12 ], [ %42, %14 ]
    #dbg_value(i32 %15, !276, !DIExpression(), !277)
  %17 = getelementptr inbounds nuw %struct.TexChainEnt, ptr addrspace(271) %5, i32 %15, !dbg !283
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 4, !dbg !285
  %19 = load ptr addrspace(271), ptr addrspace(271) %18, align 4, !dbg !285
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 36, !dbg !283
  %21 = load i32, ptr addrspace(271) %20, align 4, !dbg !283
  %22 = add i32 %21, %3, !dbg !286
  store i32 %22, ptr addrspace(271) %20, align 4, !dbg !287
    #dbg_value(i32 %15, !276, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !277)
  %23 = getelementptr inbounds nuw %struct.TexChainEnt, ptr addrspace(271) %5, i32 %15, !dbg !283
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 20, !dbg !285
  %25 = load ptr addrspace(271), ptr addrspace(271) %24, align 4, !dbg !285
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 36, !dbg !283
  %27 = load i32, ptr addrspace(271) %26, align 4, !dbg !283
  %28 = add i32 %27, %3, !dbg !288
  store i32 %28, ptr addrspace(271) %26, align 4, !dbg !289
    #dbg_value(i32 %15, !276, !DIExpression(DW_OP_constu, 2, DW_OP_or, DW_OP_stack_value), !277)
  %29 = getelementptr inbounds nuw %struct.TexChainEnt, ptr addrspace(271) %5, i32 %15, !dbg !283
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 36, !dbg !285
  %31 = load ptr addrspace(271), ptr addrspace(271) %30, align 4, !dbg !285
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 36, !dbg !283
  %33 = load i32, ptr addrspace(271) %32, align 4, !dbg !283
  %34 = add i32 %33, %3, !dbg !290
  store i32 %34, ptr addrspace(271) %32, align 4, !dbg !291
    #dbg_value(i32 %15, !276, !DIExpression(DW_OP_constu, 3, DW_OP_or, DW_OP_stack_value), !277)
  %35 = getelementptr inbounds nuw %struct.TexChainEnt, ptr addrspace(271) %5, i32 %15, !dbg !283
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 52, !dbg !285
  %37 = load ptr addrspace(271), ptr addrspace(271) %36, align 4, !dbg !285
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 36, !dbg !283
  %39 = load i32, ptr addrspace(271) %38, align 4, !dbg !283
  %40 = add i32 %39, %3, !dbg !292
  store i32 %40, ptr addrspace(271) %38, align 4, !dbg !293
  %41 = add nuw i32 %15, 4, !dbg !294
    #dbg_value(i32 %41, !276, !DIExpression(), !277)
  %42 = add i32 %16, 4, !dbg !295
  %43 = icmp eq i32 %42, %13, !dbg !295
  br i1 %43, label %44, label %14, !dbg !295, !llvm.loop !296

44:                                               ; preds = %14
  %45 = icmp eq i32 %10, 0, !dbg !282
  br i1 %45, label %61, label %46, !dbg !282

46:                                               ; preds = %44, %9
  %47 = phi i32 [ 0, %9 ], [ %41, %44 ]
  %48 = icmp ne i32 %10, 0, !dbg !298
  tail call void @llvm.assume(i1 %48), !dbg !298
  br label %49, !dbg !298

49:                                               ; preds = %49, %46
  %50 = phi i32 [ %58, %49 ], [ %47, %46 ]
  %51 = phi i32 [ %59, %49 ], [ 0, %46 ]
    #dbg_value(i32 %50, !276, !DIExpression(), !277)
  %52 = getelementptr inbounds nuw %struct.TexChainEnt, ptr addrspace(271) %5, i32 %50, !dbg !283
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 4, !dbg !285
  %54 = load ptr addrspace(271), ptr addrspace(271) %53, align 4, !dbg !285
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %54, i32 36, !dbg !283
  %56 = load i32, ptr addrspace(271) %55, align 4, !dbg !283
  %57 = add i32 %56, %3, !dbg !299
  store i32 %57, ptr addrspace(271) %55, align 4, !dbg !300
  %58 = add nuw i32 %50, 1, !dbg !301
    #dbg_value(i32 %58, !276, !DIExpression(), !277)
  %59 = add i32 %51, 1, !dbg !302
  %60 = icmp eq i32 %59, %10, !dbg !302
  br i1 %60, label %61, label %49, !dbg !302, !llvm.loop !303

61:                                               ; preds = %44, %49, %4
  ret void, !dbg !305
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @TexChain_AddCbp(ptr dead_on_return noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #0 !dbg !271 {
    #dbg_value(ptr %0, !270, !DIExpression(DW_OP_deref), !306)
    #dbg_value(i32 %1, !275, !DIExpression(), !306)
    #dbg_value(i32 0, !276, !DIExpression(), !306)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load i32, ptr %3, align 4, !dbg !307
  %5 = icmp eq i32 %4, 0, !dbg !308
  br i1 %5, label %18, label %6, !dbg !309

6:                                                ; preds = %2, %6
  %7 = phi i32 [ %15, %6 ], [ 0, %2 ]
    #dbg_value(i32 %7, !276, !DIExpression(), !306)
  %8 = load ptr addrspace(271), ptr %0, align 4, !dbg !310
  %9 = getelementptr inbounds nuw %struct.TexChainEnt, ptr addrspace(271) %8, i32 %7, !dbg !311
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 4, !dbg !312
  %11 = load ptr addrspace(271), ptr addrspace(271) %10, align 4, !dbg !312
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 36, !dbg !311
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !311
  %14 = add i32 %13, %1, !dbg !313
  store i32 %14, ptr addrspace(271) %12, align 4, !dbg !314
  %15 = add nuw i32 %7, 1, !dbg !315
    #dbg_value(i32 %15, !276, !DIExpression(), !306)
  %16 = load i32, ptr %3, align 4, !dbg !307
  %17 = icmp ult i32 %15, %16, !dbg !316
  br i1 %17, label %6, label %18, !dbg !317, !llvm.loop !318

18:                                               ; preds = %6, %2
  ret void, !dbg !321
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @TexChain_BuildPair(ptr dead_on_unwind noalias writable sret(%struct.TexChain) align 4 %0, ptr noundef %1, i32 noundef %2) local_unnamed_addr #2 !dbg !322 {
    #dbg_value(ptr %0, !328, !DIExpression(DW_OP_deref), !337)
    #dbg_value(ptr %1, !326, !DIExpression(), !337)
    #dbg_value(i32 %2, !327, !DIExpression(), !337)
    #dbg_value(i32 16, !330, !DIExpression(), !337)
    #dbg_value(i32 1, !331, !DIExpression(), !337)
    #dbg_value(i32 2, !334, !DIExpression(), !337)
  %4 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !338
    #dbg_value(ptr addrspace(271) %4, !329, !DIExpression(), !337)
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 8, !dbg !339
  %6 = load i32, ptr addrspace(271) %5, align 8, !dbg !340
  %7 = icmp eq i32 %6, 0, !dbg !341
  br i1 %7, label %8, label %21, !dbg !343

8:                                                ; preds = %21, %3
  %9 = phi i32 [ 1, %3 ], [ %26, %21 ], !dbg !344
  %10 = phi i32 [ 16, %3 ], [ %30, %21 ], !dbg !337
  %11 = phi ptr addrspace(271) [ %4, %3 ], [ %29, %21 ], !dbg !345
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 12, !dbg !346
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !346
  %14 = add nsw i32 %13, %10, !dbg !348
    #dbg_value(i32 %14, !330, !DIExpression(), !337)
  %15 = and i32 %14, 63, !dbg !349
  %16 = icmp eq i32 %15, 0, !dbg !349
  br i1 %16, label %34, label %17, !dbg !351

17:                                               ; preds = %8
  %18 = sdiv i32 %14, 64, !dbg !352
  %19 = shl nsw i32 %18, 6, !dbg !354
  %20 = add nsw i32 %19, 64, !dbg !355
    #dbg_value(i32 %20, !330, !DIExpression(), !337)
  br label %34, !dbg !356

21:                                               ; preds = %3, %21
  %22 = phi i32 [ %32, %21 ], [ %6, %3 ]
  %23 = phi i32 [ %30, %21 ], [ 16, %3 ]
  %24 = phi i32 [ %26, %21 ], [ 1, %3 ]
    #dbg_value(i32 %23, !330, !DIExpression(), !337)
    #dbg_value(i32 %24, !331, !DIExpression(), !337)
  %25 = add nsw i32 %22, %23, !dbg !357
    #dbg_value(i32 %25, !330, !DIExpression(), !337)
  %26 = add nuw nsw i32 %24, 1, !dbg !358
    #dbg_value(i32 %26, !331, !DIExpression(), !337)
  %27 = sext i32 %25 to i64, !dbg !359
  %28 = getelementptr inbounds i8, ptr %1, i64 %27, !dbg !360
  %29 = addrspacecast ptr %28 to ptr addrspace(271), !dbg !361
    #dbg_value(ptr addrspace(271) %29, !329, !DIExpression(), !337)
  %30 = add nsw i32 %25, 16, !dbg !362
    #dbg_value(i32 %30, !330, !DIExpression(), !337)
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 8, !dbg !339
  %32 = load i32, ptr addrspace(271) %31, align 8, !dbg !363
    #dbg_value(i32 %32, !335, !DIExpression(), !364)
  %33 = icmp eq i32 %32, 0, !dbg !365
  br i1 %33, label %8, label %21, !dbg !366

34:                                               ; preds = %17, %8
  %35 = phi i32 [ %14, %8 ], [ %20, %17 ]
    #dbg_value(ptr addrspace(271) poison, !329, !DIExpression(), !337)
    #dbg_value(i32 %35, !330, !DIExpression(), !337)
    #dbg_value(i32 %9, !331, !DIExpression(), !337)
  %36 = tail call ptr @memset(ptr noundef %0, i32 noundef 0, i32 noundef 16) #9, !dbg !367
  %37 = sext i32 %35 to i64, !dbg !368
  %38 = getelementptr inbounds i8, ptr %1, i64 %37, !dbg !368
  %39 = shl nsw i32 %2, 5, !dbg !369
  %40 = sext i32 %39 to i64, !dbg !370
  %41 = getelementptr inbounds i8, ptr %38, i64 %40, !dbg !371
  %42 = addrspacecast ptr %41 to ptr addrspace(271), !dbg !372
  store ptr addrspace(271) %42, ptr %0, align 4, !dbg !373
  %43 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !374
  store ptr addrspace(271) %4, ptr %43, align 4, !dbg !375
  %44 = shl nsw i32 %9, 4, !dbg !376
    #dbg_value(i32 %44, !332, !DIExpression(), !337)
  %45 = and i32 %9, 3, !dbg !377
  %46 = icmp eq i32 %45, 0, !dbg !377
  %47 = and i32 %44, 2147483584, !dbg !379
  %48 = add nuw nsw i32 %47, 64, !dbg !379
  %49 = select i1 %46, i32 %44, i32 %48, !dbg !379
    #dbg_value(i32 %49, !332, !DIExpression(), !337)
  %50 = add nsw i32 %35, %49, !dbg !380
    #dbg_value(i32 %50, !330, !DIExpression(), !337)
  %51 = sext i32 %50 to i64, !dbg !381
  %52 = getelementptr inbounds i8, ptr %1, i64 %51, !dbg !381
  %53 = shl nsw i32 %2, 6, !dbg !382
  %54 = sext i32 %53 to i64, !dbg !383
  %55 = getelementptr inbounds i8, ptr %52, i64 %54, !dbg !384
  %56 = addrspacecast ptr %55 to ptr addrspace(271), !dbg !385
  %57 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !386
  store ptr addrspace(271) %56, ptr %57, align 4, !dbg !387
    #dbg_value(i32 0, !330, !DIExpression(), !337)
    #dbg_value(i32 0, !333, !DIExpression(), !337)
  %58 = icmp sgt i32 %2, 0, !dbg !388
  br i1 %58, label %59, label %76, !dbg !390

59:                                               ; preds = %34
  %60 = shl nuw i32 %2, 1
  %61 = tail call i32 @llvm.smax.i32(i32 %60, i32 1), !dbg !391
  br label %62, !dbg !391

62:                                               ; preds = %59, %72
  %63 = phi i32 [ %73, %72 ], [ 0, %59 ]
  %64 = phi i32 [ %74, %72 ], [ 0, %59 ]
    #dbg_value(i32 %63, !330, !DIExpression(), !337)
    #dbg_value(i32 %64, !333, !DIExpression(), !337)
  %65 = sext i32 %63 to i64, !dbg !392
  %66 = getelementptr inbounds i8, ptr %1, i64 %65, !dbg !394
  %67 = addrspacecast ptr %66 to ptr addrspace(271), !dbg !395
    #dbg_value(ptr addrspace(271) %67, !329, !DIExpression(), !337)
  %68 = add nsw i32 %63, 16, !dbg !396
    #dbg_value(i32 %68, !330, !DIExpression(), !337)
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %67, i32 8, !dbg !397
  %70 = load i32, ptr addrspace(271) %69, align 8, !dbg !397
  %71 = icmp eq i32 %70, 0, !dbg !399
  br i1 %71, label %76, label %72, !dbg !400

72:                                               ; preds = %62
  %73 = add nsw i32 %70, %68, !dbg !401
    #dbg_value(i32 %73, !330, !DIExpression(), !337)
  %74 = add nuw nsw i32 %64, 1, !dbg !402
    #dbg_value(i32 %74, !333, !DIExpression(), !337)
  %75 = icmp eq i32 %74, %61, !dbg !403
  br i1 %75, label %76, label %62, !dbg !404, !llvm.loop !405

76:                                               ; preds = %72, %62, %34
  %77 = phi i32 [ 0, %34 ], [ %68, %62 ], [ %73, %72 ], !dbg !337
    #dbg_value(i32 %77, !330, !DIExpression(), !337)
    #dbg_value(i32 0, !333, !DIExpression(), !337)
  %78 = sext i32 %77 to i64, !dbg !407
  %79 = getelementptr inbounds i8, ptr %1, i64 %78, !dbg !410
  %80 = addrspacecast ptr %79 to ptr addrspace(271), !dbg !411
    #dbg_value(ptr addrspace(271) %80, !329, !DIExpression(), !337)
  %81 = add nsw i32 %77, 16, !dbg !412
    #dbg_value(i32 %81, !330, !DIExpression(), !337)
  %82 = load i64, ptr addrspace(271) %80, align 8, !dbg !413
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 8, !dbg !414
  store i64 %82, ptr addrspace(271) %83, align 8, !dbg !415
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %80, i32 8, !dbg !416
  %85 = load i32, ptr addrspace(271) %84, align 8, !dbg !416
  %86 = icmp eq i32 %85, 0, !dbg !418
  br i1 %86, label %87, label %90, !dbg !419

87:                                               ; preds = %76
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %80, i32 12, !dbg !420
  %89 = load i32, ptr addrspace(271) %88, align 4, !dbg !422
  br label %90, !dbg !423

90:                                               ; preds = %76, %87
  %91 = phi i32 [ %89, %87 ], [ %85, %76 ], !dbg !424
  store i32 %91, ptr addrspace(271) %42, align 8, !dbg !424
  %92 = sext i32 %81 to i64, !dbg !425
  %93 = getelementptr inbounds i8, ptr %1, i64 %92, !dbg !426
  %94 = addrspacecast ptr %93 to ptr addrspace(271), !dbg !427
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 4, !dbg !428
  store ptr addrspace(271) %94, ptr addrspace(271) %95, align 4, !dbg !429
  %96 = load i32, ptr addrspace(271) %84, align 8, !dbg !430
  %97 = icmp eq i32 %96, 0, !dbg !432
  br i1 %97, label %119, label %98, !dbg !433

98:                                               ; preds = %90
  %99 = add nsw i32 %96, %81, !dbg !434
    #dbg_value(i32 %99, !330, !DIExpression(), !337)
    #dbg_value(i32 1, !333, !DIExpression(), !337)
  %100 = sext i32 %99 to i64, !dbg !407
  %101 = getelementptr inbounds i8, ptr %1, i64 %100, !dbg !435
  %102 = addrspacecast ptr %101 to ptr addrspace(271), !dbg !436
    #dbg_value(ptr addrspace(271) %102, !329, !DIExpression(), !337)
    #dbg_value(i32 %99, !330, !DIExpression(DW_OP_plus_uconst, 16, DW_OP_stack_value), !337)
  %103 = load i64, ptr addrspace(271) %102, align 8, !dbg !437
  %104 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 16, !dbg !438
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 24, !dbg !414
  store i64 %103, ptr addrspace(271) %105, align 8, !dbg !439
  %106 = getelementptr inbounds nuw i8, ptr addrspace(271) %102, i32 8, !dbg !416
  %107 = load i32, ptr addrspace(271) %106, align 8, !dbg !416
  %108 = icmp eq i32 %107, 0, !dbg !440
  br i1 %108, label %109, label %112, !dbg !441

109:                                              ; preds = %98
  %110 = getelementptr inbounds nuw i8, ptr addrspace(271) %102, i32 12, !dbg !420
  %111 = load i32, ptr addrspace(271) %110, align 4, !dbg !442
  br label %112, !dbg !423

112:                                              ; preds = %98, %109
  %113 = phi i32 [ %111, %109 ], [ %107, %98 ], !dbg !424
  store i32 %113, ptr addrspace(271) %104, align 8, !dbg !424
  %114 = sext i32 %99 to i64, !dbg !443
  %115 = getelementptr i8, ptr %1, i64 %114, !dbg !443
  %116 = getelementptr i8, ptr %115, i64 16, !dbg !443
  %117 = addrspacecast ptr %116 to ptr addrspace(271), !dbg !444
  %118 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 20, !dbg !428
  store ptr addrspace(271) %117, ptr addrspace(271) %118, align 4, !dbg !445
  br label %119, !dbg !446

119:                                              ; preds = %112, %90
  %120 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !447
  store i32 2, ptr %120, align 4, !dbg !448
    #dbg_value(ptr addrspace(271) %42, !73, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !449)
    #dbg_value(ptr addrspace(271) %56, !73, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !449)
    #dbg_value(i32 2, !73, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !449)
    #dbg_value(ptr addrspace(271) poison, !73, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !449)
    #dbg_value(ptr undef, !73, !DIExpression(DW_OP_deref), !449)
    #dbg_value(i32 0, !75, !DIExpression(), !449)
    #dbg_value(i32 0, !74, !DIExpression(), !449)
  %121 = load i32, ptr addrspace(271) %42, align 8, !dbg !451
  %122 = sdiv i32 %121, 16, !dbg !452
  %123 = add nsw i32 %122, 805306368, !dbg !453
    #dbg_value(i32 0, !75, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !449)
  store i32 %123, ptr addrspace(271) %56, align 4, !dbg !454
  %124 = load ptr addrspace(271), ptr addrspace(271) %95, align 4, !dbg !455
  %125 = ptrtoint ptr addrspace(271) %124 to i32, !dbg !456
    #dbg_value(i32 0, !75, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !449)
  %126 = getelementptr i8, ptr addrspace(271) %56, i32 4, !dbg !457
  store i32 %125, ptr addrspace(271) %126, align 4, !dbg !458
    #dbg_value(i32 0, !75, !DIExpression(DW_OP_constu, 3, DW_OP_or, DW_OP_stack_value), !449)
  %127 = getelementptr i8, ptr addrspace(271) %56, i32 8, !dbg !459
  store i32 0, ptr addrspace(271) %127, align 4, !dbg !460
    #dbg_value(i32 4, !75, !DIExpression(), !449)
  %128 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 12, !dbg !461
  store i32 0, ptr addrspace(271) %128, align 4, !dbg !462
    #dbg_value(i32 1, !74, !DIExpression(), !449)
  %129 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 16, !dbg !463
  %130 = load i32, ptr addrspace(271) %129, align 8, !dbg !451
  %131 = sdiv i32 %130, 16, !dbg !452
  %132 = add nsw i32 %131, 805306368, !dbg !464
    #dbg_value(i32 4, !75, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !449)
  %133 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 16, !dbg !465
  store i32 %132, ptr addrspace(271) %133, align 4, !dbg !466
  %134 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 20, !dbg !467
  %135 = load ptr addrspace(271), ptr addrspace(271) %134, align 4, !dbg !468
  %136 = ptrtoint ptr addrspace(271) %135 to i32, !dbg !469
    #dbg_value(i32 4, !75, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !449)
  %137 = getelementptr i8, ptr addrspace(271) %56, i32 20, !dbg !457
  store i32 %136, ptr addrspace(271) %137, align 4, !dbg !470
    #dbg_value(i32 4, !75, !DIExpression(DW_OP_constu, 3, DW_OP_or, DW_OP_stack_value), !449)
  %138 = getelementptr i8, ptr addrspace(271) %56, i32 24, !dbg !459
  store i32 0, ptr addrspace(271) %138, align 4, !dbg !471
    #dbg_value(i32 8, !75, !DIExpression(), !449)
  %139 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 28, !dbg !461
  store i32 0, ptr addrspace(271) %139, align 4, !dbg !472
    #dbg_value(i32 1, !74, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !449)
    #dbg_value(i32 8, !75, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !449)
  %140 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 32, !dbg !473
  store i32 1879048192, ptr addrspace(271) %140, align 4, !dbg !474
    #dbg_value(i32 8, !75, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !449)
  %141 = getelementptr i8, ptr addrspace(271) %56, i32 36, !dbg !475
  store i32 0, ptr addrspace(271) %141, align 4, !dbg !476
    #dbg_value(i32 8, !75, !DIExpression(DW_OP_plus_uconst, 3, DW_OP_stack_value), !449)
  %142 = getelementptr i8, ptr addrspace(271) %56, i32 40, !dbg !477
  store i32 0, ptr addrspace(271) %142, align 4, !dbg !478
    #dbg_value(i32 8, !75, !DIExpression(DW_OP_plus_uconst, 4, DW_OP_stack_value), !449)
  %143 = getelementptr i8, ptr addrspace(271) %56, i32 44, !dbg !479
  store i32 0, ptr addrspace(271) %143, align 4, !dbg !480
  ret void, !dbg !481
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @TexChain_BuildPairs(ptr noundef captures(none) %0, ptr noundef %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #2 !dbg !482 {
  %5 = alloca %struct.TexChain, align 4
    #dbg_value(ptr %0, !487, !DIExpression(), !492)
    #dbg_value(ptr %1, !488, !DIExpression(), !492)
    #dbg_value(i32 %2, !489, !DIExpression(), !492)
    #dbg_value(i32 %3, !490, !DIExpression(), !492)
    #dbg_value(i32 0, !491, !DIExpression(), !492)
  %6 = icmp sgt i32 %3, 0, !dbg !493
  br i1 %6, label %7, label %72, !dbg !495

7:                                                ; preds = %4
  %8 = zext nneg i32 %3 to i64, !dbg !496
  br label %9, !dbg !497

9:                                                ; preds = %7, %69
  %10 = phi i64 [ 0, %7 ], [ %70, %69 ]
    #dbg_value(i64 %10, !491, !DIExpression(), !492)
  %11 = getelementptr inbounds nuw %struct.TexChain, ptr %0, i64 %10, !dbg !498
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #11, !dbg !500
  %12 = trunc nuw nsw i64 %10 to i32, !dbg !500
  call void @TexChain_BuildPair(ptr dead_on_unwind nonnull writable sret(%struct.TexChain) align 4 %5, ptr noundef %1, i32 noundef %12) #10, !dbg !500
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(16) %11, ptr noundef nonnull align 4 dereferenceable(16) %5, i64 16, i1 false), !dbg !501
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #11, !dbg !500
  %13 = load ptr addrspace(271), ptr %11, align 4, !dbg !502
    #dbg_value(ptr addrspace(271) %13, !270, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !503)
    #dbg_value(ptr addrspace(271) poison, !270, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !503)
  %14 = getelementptr inbounds nuw i8, ptr %11, i64 8, !dbg !502
  %15 = load i32, ptr %14, align 4, !dbg !502
    #dbg_value(i32 %15, !270, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !503)
    #dbg_value(ptr addrspace(271) poison, !270, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !503)
    #dbg_value(ptr undef, !270, !DIExpression(DW_OP_deref), !503)
    #dbg_value(i32 %2, !275, !DIExpression(), !503)
    #dbg_value(i32 0, !276, !DIExpression(), !503)
  %16 = icmp eq i32 %15, 0, !dbg !505
  br i1 %16, label %69, label %17, !dbg !506

17:                                               ; preds = %9
  %18 = and i32 %15, 3, !dbg !507
  %19 = icmp ult i32 %15, 4, !dbg !507
  br i1 %19, label %54, label %20, !dbg !507

20:                                               ; preds = %17
  %21 = and i32 %15, -4, !dbg !507
  br label %22, !dbg !507

22:                                               ; preds = %22, %20
  %23 = phi i32 [ 0, %20 ], [ %49, %22 ]
  %24 = phi i32 [ 0, %20 ], [ %50, %22 ]
    #dbg_value(i32 %23, !276, !DIExpression(), !503)
  %25 = getelementptr inbounds nuw %struct.TexChainEnt, ptr addrspace(271) %13, i32 %23, !dbg !508
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 4, !dbg !509
  %27 = load ptr addrspace(271), ptr addrspace(271) %26, align 4, !dbg !509
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 36, !dbg !508
  %29 = load i32, ptr addrspace(271) %28, align 4, !dbg !508
  %30 = add i32 %29, %2, !dbg !510
  store i32 %30, ptr addrspace(271) %28, align 4, !dbg !511
    #dbg_value(i32 %23, !276, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !503)
  %31 = getelementptr inbounds nuw %struct.TexChainEnt, ptr addrspace(271) %13, i32 %23, !dbg !508
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 20, !dbg !509
  %33 = load ptr addrspace(271), ptr addrspace(271) %32, align 4, !dbg !509
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 36, !dbg !508
  %35 = load i32, ptr addrspace(271) %34, align 4, !dbg !508
  %36 = add i32 %35, %2, !dbg !512
  store i32 %36, ptr addrspace(271) %34, align 4, !dbg !513
    #dbg_value(i32 %23, !276, !DIExpression(DW_OP_constu, 2, DW_OP_or, DW_OP_stack_value), !503)
  %37 = getelementptr inbounds nuw %struct.TexChainEnt, ptr addrspace(271) %13, i32 %23, !dbg !508
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 36, !dbg !509
  %39 = load ptr addrspace(271), ptr addrspace(271) %38, align 4, !dbg !509
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 36, !dbg !508
  %41 = load i32, ptr addrspace(271) %40, align 4, !dbg !508
  %42 = add i32 %41, %2, !dbg !514
  store i32 %42, ptr addrspace(271) %40, align 4, !dbg !515
    #dbg_value(i32 %23, !276, !DIExpression(DW_OP_constu, 3, DW_OP_or, DW_OP_stack_value), !503)
  %43 = getelementptr inbounds nuw %struct.TexChainEnt, ptr addrspace(271) %13, i32 %23, !dbg !508
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 52, !dbg !509
  %45 = load ptr addrspace(271), ptr addrspace(271) %44, align 4, !dbg !509
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %45, i32 36, !dbg !508
  %47 = load i32, ptr addrspace(271) %46, align 4, !dbg !508
  %48 = add i32 %47, %2, !dbg !516
  store i32 %48, ptr addrspace(271) %46, align 4, !dbg !517
  %49 = add nuw i32 %23, 4, !dbg !518
    #dbg_value(i32 %49, !276, !DIExpression(), !503)
  %50 = add i32 %24, 4, !dbg !519
  %51 = icmp eq i32 %50, %21, !dbg !519
  br i1 %51, label %52, label %22, !dbg !519, !llvm.loop !520

52:                                               ; preds = %22
  %53 = icmp eq i32 %18, 0, !dbg !507
  br i1 %53, label %69, label %54, !dbg !507

54:                                               ; preds = %52, %17
  %55 = phi i32 [ 0, %17 ], [ %49, %52 ]
  %56 = icmp ne i32 %18, 0, !dbg !522
  call void @llvm.assume(i1 %56), !dbg !522
  br label %57, !dbg !522

57:                                               ; preds = %57, %54
  %58 = phi i32 [ %66, %57 ], [ %55, %54 ]
  %59 = phi i32 [ %67, %57 ], [ 0, %54 ]
    #dbg_value(i32 %58, !276, !DIExpression(), !503)
  %60 = getelementptr inbounds nuw %struct.TexChainEnt, ptr addrspace(271) %13, i32 %58, !dbg !508
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 4, !dbg !509
  %62 = load ptr addrspace(271), ptr addrspace(271) %61, align 4, !dbg !509
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 36, !dbg !508
  %64 = load i32, ptr addrspace(271) %63, align 4, !dbg !508
  %65 = add i32 %64, %2, !dbg !523
  store i32 %65, ptr addrspace(271) %63, align 4, !dbg !524
  %66 = add nuw i32 %58, 1, !dbg !525
    #dbg_value(i32 %66, !276, !DIExpression(), !503)
  %67 = add i32 %59, 1, !dbg !526
  %68 = icmp eq i32 %67, %18, !dbg !526
  br i1 %68, label %69, label %57, !dbg !526, !llvm.loop !527

69:                                               ; preds = %52, %57, %9
  %70 = add nuw nsw i64 %10, 1, !dbg !528
    #dbg_value(i64 %70, !491, !DIExpression(), !492)
  %71 = icmp eq i64 %70, %8, !dbg !496
  br i1 %71, label %72, label %9, !dbg !529, !llvm.loop !530

72:                                               ; preds = %69, %4
  ret void, !dbg !532
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local range(i32 1, 11) i32 @Tex_Log2Size(i32 noundef %0) local_unnamed_addr #5 !dbg !533 {
    #dbg_value(i32 %0, !537, !DIExpression(), !539)
  switch i32 %0, label %10 [
    i32 640, label %9
    i32 4, label %11
    i32 8, label %2
    i32 16, label %3
    i32 32, label %4
    i32 64, label %5
    i32 112, label %6
    i32 128, label %6
    i32 224, label %7
    i32 256, label %7
    i32 448, label %8
    i32 512, label %8
  ], !dbg !540

2:                                                ; preds = %1
    #dbg_value(i32 3, !538, !DIExpression(), !539)
  br label %11, !dbg !541

3:                                                ; preds = %1
    #dbg_value(i32 4, !538, !DIExpression(), !539)
  br label %11, !dbg !543

4:                                                ; preds = %1
    #dbg_value(i32 5, !538, !DIExpression(), !539)
  br label %11, !dbg !544

5:                                                ; preds = %1
    #dbg_value(i32 6, !538, !DIExpression(), !539)
  br label %11, !dbg !545

6:                                                ; preds = %1, %1
    #dbg_value(i32 7, !538, !DIExpression(), !539)
  br label %11, !dbg !546

7:                                                ; preds = %1, %1
    #dbg_value(i32 8, !538, !DIExpression(), !539)
  br label %11, !dbg !547

8:                                                ; preds = %1, %1
    #dbg_value(i32 9, !538, !DIExpression(), !539)
  br label %11, !dbg !548

9:                                                ; preds = %1
    #dbg_value(i32 10, !538, !DIExpression(), !539)
  br label %11, !dbg !549

10:                                               ; preds = %1
    #dbg_value(i32 1, !538, !DIExpression(), !539)
  br label %11, !dbg !550

11:                                               ; preds = %1, %10, %9, %8, %7, %6, %5, %4, %3, %2
  %12 = phi i32 [ 1, %10 ], [ 10, %9 ], [ 9, %8 ], [ 3, %2 ], [ 4, %3 ], [ 5, %4 ], [ 6, %5 ], [ 7, %6 ], [ 2, %1 ], [ 8, %7 ], !dbg !551
    #dbg_value(i32 %12, !538, !DIExpression(), !539)
  ret i32 %12, !dbg !552
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Res_RelocateOffsets(ptr noundef captures(none) initializes((0, 4)) %0, ptr noundef %1, ptr noundef %2) local_unnamed_addr #0 !dbg !553 {
    #dbg_value(ptr %0, !567, !DIExpression(), !572)
    #dbg_value(ptr %1, !568, !DIExpression(), !572)
    #dbg_value(ptr %2, !569, !DIExpression(), !572)
  %4 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !573
  store ptr addrspace(271) %4, ptr %0, align 4, !dbg !574
  %5 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !575
  %6 = load i32, ptr %5, align 4, !dbg !575
  %7 = shl i32 %6, 2, !dbg !576
  %8 = zext i32 %7 to i64, !dbg !577
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 %8, !dbg !578
  %10 = addrspacecast ptr %9 to ptr addrspace(271), !dbg !579
  %11 = getelementptr inbounds nuw i8, ptr %2, i64 16, !dbg !580
  store ptr addrspace(271) %10, ptr %11, align 4, !dbg !581
    #dbg_value(i32 0, !570, !DIExpression(), !572)
  %12 = load ptr addrspace(271), ptr %0, align 4, !dbg !582
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !584
  %14 = icmp eq i32 %13, 0, !dbg !585
  br i1 %14, label %44, label %15, !dbg !586

15:                                               ; preds = %3, %39
  %16 = phi ptr addrspace(271) [ %41, %39 ], [ %12, %3 ]
  %17 = phi i32 [ %40, %39 ], [ 0, %3 ]
    #dbg_value(i32 %17, !570, !DIExpression(), !572)
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 16, !dbg !587
  %19 = load ptr addrspace(271), ptr addrspace(271) %18, align 4, !dbg !587
  %20 = getelementptr inbounds nuw %struct.TexEntry, ptr addrspace(271) %19, i32 %17, !dbg !589
    #dbg_value(ptr addrspace(271) %20, !571, !DIExpression(), !572)
  %21 = load i32, ptr addrspace(271) %20, align 8, !dbg !590
  %22 = icmp eq i32 %21, 0, !dbg !592
  br i1 %22, label %29, label %23, !dbg !593

23:                                               ; preds = %15
  %24 = shl i32 %21, 2, !dbg !594
  %25 = zext i32 %24 to i64, !dbg !596
  %26 = getelementptr inbounds nuw i8, ptr %1, i64 %25, !dbg !597
  %27 = addrspacecast ptr %26 to ptr addrspace(271), !dbg !598
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 56, !dbg !599
  store ptr addrspace(271) %27, ptr addrspace(271) %28, align 8, !dbg !600
  br label %29, !dbg !601

29:                                               ; preds = %23, %15
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 4, !dbg !602
  %31 = load i32, ptr addrspace(271) %30, align 4, !dbg !602
  %32 = icmp eq i32 %31, 0, !dbg !604
  br i1 %32, label %39, label %33, !dbg !605

33:                                               ; preds = %29
  %34 = shl i32 %31, 2, !dbg !606
  %35 = zext i32 %34 to i64, !dbg !608
  %36 = getelementptr inbounds nuw i8, ptr %1, i64 %35, !dbg !609
  %37 = addrspacecast ptr %36 to ptr addrspace(271), !dbg !610
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 60, !dbg !611
  store ptr addrspace(271) %37, ptr addrspace(271) %38, align 4, !dbg !612
  br label %39, !dbg !613

39:                                               ; preds = %29, %33
  %40 = add nuw i32 %17, 1, !dbg !614
    #dbg_value(i32 %40, !570, !DIExpression(), !572)
  %41 = load ptr addrspace(271), ptr %0, align 4, !dbg !582
  %42 = load i32, ptr addrspace(271) %41, align 4, !dbg !584
  %43 = icmp ult i32 %40, %42, !dbg !615
  br i1 %43, label %15, label %44, !dbg !616, !llvm.loop !617

44:                                               ; preds = %39, %3
  ret void, !dbg !620
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Tex_UploadPixels(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #2 !dbg !621 {
    #dbg_value(ptr %0, !626, !DIExpression(), !628)
    #dbg_value(i32 %1, !627, !DIExpression(), !628)
  %3 = load i32, ptr %0, align 8, !dbg !629
  %4 = icmp eq i32 %3, 0, !dbg !631
  br i1 %4, label %18, label %5, !dbg !632

5:                                                ; preds = %2
  %6 = sext i32 %1 to i64, !dbg !633
  %7 = shl nsw i64 %6, 32, !dbg !635
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !636
  %9 = load i32, ptr %8, align 8, !dbg !636
  %10 = zext i32 %9 to i64, !dbg !637
  %11 = shl i64 %10, 48, !dbg !638
  %12 = or i64 %11, %7, !dbg !639
  store i64 %12, ptr getelementptr inbounds nuw (i8, ptr @gTexBltPacket, i64 32), align 8, !dbg !640
  tail call void @Dma_AddData(ptr noundef nonnull @gTexBltPacket, i32 noundef 48) #9, !dbg !641
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !642
  %14 = load ptr addrspace(271), ptr %13, align 8, !dbg !642
  %15 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !643
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !644
  %17 = load i32, ptr %16, align 8, !dbg !644
  tail call void @Dma_AddRef(ptr noundef %15, i32 noundef %17) #9, !dbg !645
  br label %18, !dbg !646

18:                                               ; preds = %5, %2
  ret void, !dbg !647
}

; Function Attrs: noimplicitfloat
declare !dbg !648 dso_local void @Dma_AddData(ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !652 dso_local void @Dma_AddRef(ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Tex_UploadClut(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #2 !dbg !653 {
    #dbg_value(ptr %0, !655, !DIExpression(), !657)
    #dbg_value(i32 %1, !656, !DIExpression(), !657)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !658
  %4 = load i32, ptr %3, align 4, !dbg !658
  %5 = icmp eq i32 %4, 0, !dbg !660
  br i1 %5, label %19, label %6, !dbg !661

6:                                                ; preds = %2
  %7 = sext i32 %1 to i64, !dbg !662
  %8 = shl nsw i64 %7, 32, !dbg !664
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 28, !dbg !665
  %10 = load i32, ptr %9, align 4, !dbg !665
  %11 = zext i32 %10 to i64, !dbg !666
  %12 = shl i64 %11, 48, !dbg !667
  %13 = or i64 %12, %8, !dbg !668
  store i64 %13, ptr getelementptr inbounds nuw (i8, ptr @gTexBltPacket, i64 32), align 8, !dbg !669
  tail call void @Dma_AddData(ptr noundef nonnull @gTexBltPacket, i32 noundef 48) #9, !dbg !670
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 60, !dbg !671
  %15 = load ptr addrspace(271), ptr %14, align 4, !dbg !671
  %16 = addrspacecast ptr addrspace(271) %15 to ptr, !dbg !672
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !673
  %18 = load i32, ptr %17, align 4, !dbg !673
  tail call void @Dma_AddRef(ptr noundef %16, i32 noundef %18) #9, !dbg !674
  br label %19, !dbg !675

19:                                               ; preds = %6, %2
  ret void, !dbg !676
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @TexFile_UploadPacked(ptr noundef readonly captures(none) %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #2 !dbg !677 {
    #dbg_value(ptr %0, !681, !DIExpression(), !686)
    #dbg_value(i32 %1, !682, !DIExpression(), !686)
    #dbg_value(i32 %2, !683, !DIExpression(), !686)
    #dbg_value(i32 0, !684, !DIExpression(), !686)
  %4 = load i32, ptr %0, align 4, !dbg !687
  %5 = icmp eq i32 %4, 0, !dbg !689
  br i1 %5, label %57, label %6, !dbg !690

6:                                                ; preds = %3
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 16
  br label %8, !dbg !690

8:                                                ; preds = %6, %47
  %9 = phi i32 [ %1, %6 ], [ %50, %47 ]
  %10 = phi i32 [ 0, %6 ], [ %54, %47 ]
  %11 = phi i32 [ %2, %6 ], [ %53, %47 ]
    #dbg_value(i32 %9, !682, !DIExpression(), !686)
    #dbg_value(i32 %10, !684, !DIExpression(), !686)
    #dbg_value(i32 %11, !683, !DIExpression(), !686)
  %12 = load ptr addrspace(271), ptr %7, align 4, !dbg !691
  %13 = getelementptr inbounds nuw %struct.TexEntry, ptr addrspace(271) %12, i32 %10, !dbg !693
    #dbg_value(ptr addrspace(271) %13, !685, !DIExpression(), !686)
  %14 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !694
    #dbg_value(ptr %14, !626, !DIExpression(), !695)
    #dbg_value(i32 %9, !627, !DIExpression(), !695)
  %15 = load i32, ptr %14, align 8, !dbg !697
  %16 = icmp eq i32 %15, 0, !dbg !698
  br i1 %16, label %30, label %17, !dbg !699

17:                                               ; preds = %8
  %18 = sext i32 %9 to i64, !dbg !700
  %19 = shl nsw i64 %18, 32, !dbg !701
  %20 = getelementptr inbounds nuw i8, ptr %14, i64 24, !dbg !702
  %21 = load i32, ptr %20, align 8, !dbg !702
  %22 = zext i32 %21 to i64, !dbg !703
  %23 = shl i64 %22, 48, !dbg !704
  %24 = or i64 %23, %19, !dbg !705
  store i64 %24, ptr getelementptr inbounds nuw (i8, ptr @gTexBltPacket, i64 32), align 8, !dbg !706
  tail call void @Dma_AddData(ptr noundef nonnull @gTexBltPacket, i32 noundef 48) #9, !dbg !707
  %25 = getelementptr inbounds nuw i8, ptr %14, i64 56, !dbg !708
  %26 = load ptr addrspace(271), ptr %25, align 8, !dbg !708
  %27 = addrspacecast ptr addrspace(271) %26 to ptr, !dbg !709
  %28 = getelementptr inbounds nuw i8, ptr %14, i64 8, !dbg !710
  %29 = load i32, ptr %28, align 8, !dbg !710
  tail call void @Dma_AddRef(ptr noundef %27, i32 noundef %29) #9, !dbg !711
  br label %30, !dbg !712

30:                                               ; preds = %8, %17
    #dbg_value(ptr %14, !655, !DIExpression(), !713)
    #dbg_value(i32 %11, !656, !DIExpression(), !713)
  %31 = getelementptr inbounds nuw i8, ptr %14, i64 4, !dbg !715
  %32 = load i32, ptr %31, align 4, !dbg !715
  %33 = icmp eq i32 %32, 0, !dbg !716
  br i1 %33, label %47, label %34, !dbg !717

34:                                               ; preds = %30
  %35 = sext i32 %11 to i64, !dbg !718
  %36 = shl nsw i64 %35, 32, !dbg !719
  %37 = getelementptr inbounds nuw i8, ptr %14, i64 28, !dbg !720
  %38 = load i32, ptr %37, align 4, !dbg !720
  %39 = zext i32 %38 to i64, !dbg !721
  %40 = shl i64 %39, 48, !dbg !722
  %41 = or i64 %40, %36, !dbg !723
  store i64 %41, ptr getelementptr inbounds nuw (i8, ptr @gTexBltPacket, i64 32), align 8, !dbg !724
  tail call void @Dma_AddData(ptr noundef nonnull @gTexBltPacket, i32 noundef 48) #9, !dbg !725
  %42 = getelementptr inbounds nuw i8, ptr %14, i64 60, !dbg !726
  %43 = load ptr addrspace(271), ptr %42, align 4, !dbg !726
  %44 = addrspacecast ptr addrspace(271) %43 to ptr, !dbg !727
  %45 = getelementptr inbounds nuw i8, ptr %14, i64 12, !dbg !728
  %46 = load i32, ptr %45, align 4, !dbg !728
  tail call void @Dma_AddRef(ptr noundef %44, i32 noundef %46) #9, !dbg !729
  br label %47, !dbg !730

47:                                               ; preds = %30, %34
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 16, !dbg !731
  %49 = load i32, ptr addrspace(271) %48, align 8, !dbg !731
  %50 = add nsw i32 %49, %9, !dbg !732
    #dbg_value(i32 %50, !682, !DIExpression(), !686)
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 20, !dbg !733
  %52 = load i32, ptr addrspace(271) %51, align 4, !dbg !733
  %53 = add nsw i32 %52, %11, !dbg !734
    #dbg_value(i32 %53, !683, !DIExpression(), !686)
  %54 = add nuw i32 %10, 1, !dbg !735
    #dbg_value(i32 %54, !684, !DIExpression(), !686)
  %55 = load i32, ptr %0, align 4, !dbg !687
  %56 = icmp ult i32 %54, %55, !dbg !736
  br i1 %56, label %8, label %57, !dbg !737, !llvm.loop !738

57:                                               ; preds = %47, %3
  ret void, !dbg !741
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @TexFile_UploadOne(ptr noundef readonly captures(none) %0, i32 noundef %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #2 !dbg !742 {
    #dbg_value(ptr %0, !746, !DIExpression(), !751)
    #dbg_value(i32 %1, !747, !DIExpression(), !751)
    #dbg_value(i32 %2, !748, !DIExpression(), !751)
    #dbg_value(i32 %3, !749, !DIExpression(), !751)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !752
  %6 = load ptr addrspace(271), ptr %5, align 4, !dbg !752
  %7 = getelementptr inbounds %struct.TexEntry, ptr addrspace(271) %6, i32 %1, !dbg !753
    #dbg_value(ptr addrspace(271) %7, !750, !DIExpression(), !751)
  %8 = icmp sgt i32 %2, -1, !dbg !754
  br i1 %8, label %9, label %26, !dbg !756

9:                                                ; preds = %4
  %10 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !757
    #dbg_value(ptr %10, !626, !DIExpression(), !759)
    #dbg_value(i32 %2, !627, !DIExpression(), !759)
  %11 = load i32, ptr %10, align 8, !dbg !761
  %12 = icmp eq i32 %11, 0, !dbg !762
  br i1 %12, label %26, label %13, !dbg !763

13:                                               ; preds = %9
  %14 = zext nneg i32 %2 to i64, !dbg !764
  %15 = shl nuw nsw i64 %14, 32, !dbg !765
  %16 = getelementptr inbounds nuw i8, ptr %10, i64 24, !dbg !766
  %17 = load i32, ptr %16, align 8, !dbg !766
  %18 = zext i32 %17 to i64, !dbg !767
  %19 = shl i64 %18, 48, !dbg !768
  %20 = or i64 %19, %15, !dbg !769
  store i64 %20, ptr getelementptr inbounds nuw (i8, ptr @gTexBltPacket, i64 32), align 8, !dbg !770
  tail call void @Dma_AddData(ptr noundef nonnull @gTexBltPacket, i32 noundef 48) #9, !dbg !771
  %21 = getelementptr inbounds nuw i8, ptr %10, i64 56, !dbg !772
  %22 = load ptr addrspace(271), ptr %21, align 8, !dbg !772
  %23 = addrspacecast ptr addrspace(271) %22 to ptr, !dbg !773
  %24 = getelementptr inbounds nuw i8, ptr %10, i64 8, !dbg !774
  %25 = load i32, ptr %24, align 8, !dbg !774
  tail call void @Dma_AddRef(ptr noundef %23, i32 noundef %25) #9, !dbg !775
  br label %26, !dbg !776

26:                                               ; preds = %13, %9, %4
  %27 = icmp sgt i32 %3, -1, !dbg !777
  br i1 %27, label %28, label %46, !dbg !779

28:                                               ; preds = %26
  %29 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !780
    #dbg_value(ptr %29, !655, !DIExpression(), !782)
    #dbg_value(i32 %3, !656, !DIExpression(), !782)
  %30 = getelementptr inbounds nuw i8, ptr %29, i64 4, !dbg !784
  %31 = load i32, ptr %30, align 4, !dbg !784
  %32 = icmp eq i32 %31, 0, !dbg !785
  br i1 %32, label %46, label %33, !dbg !786

33:                                               ; preds = %28
  %34 = zext nneg i32 %3 to i64, !dbg !787
  %35 = shl nuw nsw i64 %34, 32, !dbg !788
  %36 = getelementptr inbounds nuw i8, ptr %29, i64 28, !dbg !789
  %37 = load i32, ptr %36, align 4, !dbg !789
  %38 = zext i32 %37 to i64, !dbg !790
  %39 = shl i64 %38, 48, !dbg !791
  %40 = or i64 %39, %35, !dbg !792
  store i64 %40, ptr getelementptr inbounds nuw (i8, ptr @gTexBltPacket, i64 32), align 8, !dbg !793
  tail call void @Dma_AddData(ptr noundef nonnull @gTexBltPacket, i32 noundef 48) #9, !dbg !794
  %41 = getelementptr inbounds nuw i8, ptr %29, i64 60, !dbg !795
  %42 = load ptr addrspace(271), ptr %41, align 4, !dbg !795
  %43 = addrspacecast ptr addrspace(271) %42 to ptr, !dbg !796
  %44 = getelementptr inbounds nuw i8, ptr %29, i64 12, !dbg !797
  %45 = load i32, ptr %44, align 4, !dbg !797
  tail call void @Dma_AddRef(ptr noundef %43, i32 noundef %45) #9, !dbg !798
  br label %46, !dbg !799

46:                                               ; preds = %33, %28, %26
  ret void, !dbg !800
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Tex_Upload(ptr noundef readonly captures(none) %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #2 !dbg !801 {
    #dbg_value(ptr %0, !805, !DIExpression(), !808)
    #dbg_value(i32 %1, !806, !DIExpression(), !808)
    #dbg_value(i32 %2, !807, !DIExpression(), !808)
  %4 = icmp sgt i32 %1, -1, !dbg !809
  br i1 %4, label %5, label %21, !dbg !811

5:                                                ; preds = %3
    #dbg_value(ptr %0, !626, !DIExpression(), !812)
    #dbg_value(i32 %1, !627, !DIExpression(), !812)
  %6 = load i32, ptr %0, align 8, !dbg !815
  %7 = icmp eq i32 %6, 0, !dbg !816
  br i1 %7, label %21, label %8, !dbg !817

8:                                                ; preds = %5
  %9 = zext nneg i32 %1 to i64, !dbg !818
  %10 = shl nuw nsw i64 %9, 32, !dbg !819
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !820
  %12 = load i32, ptr %11, align 8, !dbg !820
  %13 = zext i32 %12 to i64, !dbg !821
  %14 = shl i64 %13, 48, !dbg !822
  %15 = or i64 %14, %10, !dbg !823
  store i64 %15, ptr getelementptr inbounds nuw (i8, ptr @gTexBltPacket, i64 32), align 8, !dbg !824
  tail call void @Dma_AddData(ptr noundef nonnull @gTexBltPacket, i32 noundef 48) #9, !dbg !825
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !826
  %17 = load ptr addrspace(271), ptr %16, align 8, !dbg !826
  %18 = addrspacecast ptr addrspace(271) %17 to ptr, !dbg !827
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !828
  %20 = load i32, ptr %19, align 8, !dbg !828
  tail call void @Dma_AddRef(ptr noundef %18, i32 noundef %20) #9, !dbg !829
  br label %21, !dbg !830

21:                                               ; preds = %8, %5, %3
  %22 = icmp sgt i32 %2, -1, !dbg !831
  br i1 %22, label %23, label %40, !dbg !833

23:                                               ; preds = %21
    #dbg_value(ptr %0, !655, !DIExpression(), !834)
    #dbg_value(i32 %2, !656, !DIExpression(), !834)
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !837
  %25 = load i32, ptr %24, align 4, !dbg !837
  %26 = icmp eq i32 %25, 0, !dbg !838
  br i1 %26, label %40, label %27, !dbg !839

27:                                               ; preds = %23
  %28 = zext nneg i32 %2 to i64, !dbg !840
  %29 = shl nuw nsw i64 %28, 32, !dbg !841
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 28, !dbg !842
  %31 = load i32, ptr %30, align 4, !dbg !842
  %32 = zext i32 %31 to i64, !dbg !843
  %33 = shl i64 %32, 48, !dbg !844
  %34 = or i64 %33, %29, !dbg !845
  store i64 %34, ptr getelementptr inbounds nuw (i8, ptr @gTexBltPacket, i64 32), align 8, !dbg !846
  tail call void @Dma_AddData(ptr noundef nonnull @gTexBltPacket, i32 noundef 48) #9, !dbg !847
  %35 = getelementptr inbounds nuw i8, ptr %0, i64 60, !dbg !848
  %36 = load ptr addrspace(271), ptr %35, align 4, !dbg !848
  %37 = addrspacecast ptr addrspace(271) %36 to ptr, !dbg !849
  %38 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !850
  %39 = load i32, ptr %38, align 4, !dbg !850
  tail call void @Dma_AddRef(ptr noundef %37, i32 noundef %39) #9, !dbg !851
  br label %40, !dbg !852

40:                                               ; preds = %27, %23, %21
  ret void, !dbg !853
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @TexFile_UploadRangePacked(ptr noundef readonly captures(none) %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4) local_unnamed_addr #2 !dbg !854 {
    #dbg_value(ptr %0, !858, !DIExpression(), !865)
    #dbg_value(i32 %1, !859, !DIExpression(), !865)
    #dbg_value(i32 %2, !860, !DIExpression(), !865)
    #dbg_value(i32 %3, !861, !DIExpression(), !865)
    #dbg_value(i32 %4, !862, !DIExpression(), !865)
    #dbg_value(i32 0, !863, !DIExpression(), !865)
  %6 = load i32, ptr %0, align 4, !dbg !866
  %7 = icmp eq i32 %6, 0, !dbg !868
  br i1 %7, label %64, label %8, !dbg !869

8:                                                ; preds = %5
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %10 = add nsw i32 %2, %1
  br label %11, !dbg !869

11:                                               ; preds = %8, %54
  %12 = phi i32 [ %3, %8 ], [ %57, %54 ]
  %13 = phi i32 [ 0, %8 ], [ %61, %54 ]
  %14 = phi i32 [ %4, %8 ], [ %60, %54 ]
    #dbg_value(i32 %12, !861, !DIExpression(), !865)
    #dbg_value(i32 %13, !863, !DIExpression(), !865)
    #dbg_value(i32 %14, !862, !DIExpression(), !865)
  %15 = load ptr addrspace(271), ptr %9, align 4, !dbg !870
  %16 = getelementptr inbounds nuw %struct.TexEntry, ptr addrspace(271) %15, i32 %13, !dbg !872
    #dbg_value(ptr addrspace(271) %16, !864, !DIExpression(), !865)
  %17 = icmp sge i32 %13, %1, !dbg !873
  %18 = icmp slt i32 %13, %10
  %19 = select i1 %17, i1 %18, i1 false, !dbg !875
  br i1 %19, label %20, label %54, !dbg !875

20:                                               ; preds = %11
  %21 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !876
    #dbg_value(ptr %21, !626, !DIExpression(), !878)
    #dbg_value(i32 %12, !627, !DIExpression(), !878)
  %22 = load i32, ptr %21, align 8, !dbg !880
  %23 = icmp eq i32 %22, 0, !dbg !881
  br i1 %23, label %37, label %24, !dbg !882

24:                                               ; preds = %20
  %25 = sext i32 %12 to i64, !dbg !883
  %26 = shl nsw i64 %25, 32, !dbg !884
  %27 = getelementptr inbounds nuw i8, ptr %21, i64 24, !dbg !885
  %28 = load i32, ptr %27, align 8, !dbg !885
  %29 = zext i32 %28 to i64, !dbg !886
  %30 = shl i64 %29, 48, !dbg !887
  %31 = or i64 %30, %26, !dbg !888
  store i64 %31, ptr getelementptr inbounds nuw (i8, ptr @gTexBltPacket, i64 32), align 8, !dbg !889
  tail call void @Dma_AddData(ptr noundef nonnull @gTexBltPacket, i32 noundef 48) #9, !dbg !890
  %32 = getelementptr inbounds nuw i8, ptr %21, i64 56, !dbg !891
  %33 = load ptr addrspace(271), ptr %32, align 8, !dbg !891
  %34 = addrspacecast ptr addrspace(271) %33 to ptr, !dbg !892
  %35 = getelementptr inbounds nuw i8, ptr %21, i64 8, !dbg !893
  %36 = load i32, ptr %35, align 8, !dbg !893
  tail call void @Dma_AddRef(ptr noundef %34, i32 noundef %36) #9, !dbg !894
  br label %37, !dbg !895

37:                                               ; preds = %20, %24
    #dbg_value(ptr %21, !655, !DIExpression(), !896)
    #dbg_value(i32 %14, !656, !DIExpression(), !896)
  %38 = getelementptr inbounds nuw i8, ptr %21, i64 4, !dbg !898
  %39 = load i32, ptr %38, align 4, !dbg !898
  %40 = icmp eq i32 %39, 0, !dbg !899
  br i1 %40, label %54, label %41, !dbg !900

41:                                               ; preds = %37
  %42 = sext i32 %14 to i64, !dbg !901
  %43 = shl nsw i64 %42, 32, !dbg !902
  %44 = getelementptr inbounds nuw i8, ptr %21, i64 28, !dbg !903
  %45 = load i32, ptr %44, align 4, !dbg !903
  %46 = zext i32 %45 to i64, !dbg !904
  %47 = shl i64 %46, 48, !dbg !905
  %48 = or i64 %47, %43, !dbg !906
  store i64 %48, ptr getelementptr inbounds nuw (i8, ptr @gTexBltPacket, i64 32), align 8, !dbg !907
  tail call void @Dma_AddData(ptr noundef nonnull @gTexBltPacket, i32 noundef 48) #9, !dbg !908
  %49 = getelementptr inbounds nuw i8, ptr %21, i64 60, !dbg !909
  %50 = load ptr addrspace(271), ptr %49, align 4, !dbg !909
  %51 = addrspacecast ptr addrspace(271) %50 to ptr, !dbg !910
  %52 = getelementptr inbounds nuw i8, ptr %21, i64 12, !dbg !911
  %53 = load i32, ptr %52, align 4, !dbg !911
  tail call void @Dma_AddRef(ptr noundef %51, i32 noundef %53) #9, !dbg !912
  br label %54, !dbg !913

54:                                               ; preds = %41, %37, %11
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 16, !dbg !914
  %56 = load i32, ptr addrspace(271) %55, align 8, !dbg !914
  %57 = add nsw i32 %56, %12, !dbg !915
    #dbg_value(i32 %57, !861, !DIExpression(), !865)
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 20, !dbg !916
  %59 = load i32, ptr addrspace(271) %58, align 4, !dbg !916
  %60 = add nsw i32 %59, %14, !dbg !917
    #dbg_value(i32 %60, !862, !DIExpression(), !865)
  %61 = add nuw nsw i32 %13, 1, !dbg !918
    #dbg_value(i32 %61, !863, !DIExpression(), !865)
  %62 = load i32, ptr %0, align 4, !dbg !866
  %63 = icmp ult i32 %61, %62, !dbg !919
  br i1 %63, label %11, label %64, !dbg !920, !llvm.loop !921

64:                                               ; preds = %54, %5
  ret void, !dbg !924
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @TexFile_UploadRange(ptr noundef readonly captures(none) %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4) local_unnamed_addr #2 !dbg !925 {
    #dbg_value(ptr %0, !927, !DIExpression(), !934)
    #dbg_value(i32 %1, !928, !DIExpression(), !934)
    #dbg_value(i32 %2, !929, !DIExpression(), !934)
    #dbg_value(i32 %3, !930, !DIExpression(), !934)
    #dbg_value(i32 %4, !931, !DIExpression(), !934)
    #dbg_value(i32 0, !932, !DIExpression(), !934)
  %6 = load i32, ptr %0, align 4, !dbg !935
  %7 = icmp eq i32 %6, 0, !dbg !937
  br i1 %7, label %67, label %8, !dbg !938

8:                                                ; preds = %5
  %9 = add nsw i32 %2, %1
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %11 = icmp sgt i32 %3, -1
  %12 = icmp sgt i32 %4, -1
  br label %13, !dbg !938

13:                                               ; preds = %8, %63
  %14 = phi i32 [ 0, %8 ], [ %64, %63 ]
    #dbg_value(i32 %14, !932, !DIExpression(), !934)
  %15 = icmp sge i32 %14, %1, !dbg !939
  %16 = icmp slt i32 %14, %9
  %17 = select i1 %15, i1 %16, i1 false, !dbg !942
  br i1 %17, label %18, label %63, !dbg !942

18:                                               ; preds = %13
  %19 = load ptr addrspace(271), ptr %10, align 4, !dbg !943
  %20 = getelementptr inbounds nuw %struct.TexEntry, ptr addrspace(271) %19, i32 %14, !dbg !945
    #dbg_value(ptr addrspace(271) %20, !933, !DIExpression(), !934)
  br i1 %11, label %21, label %41, !dbg !946

21:                                               ; preds = %18
  %22 = addrspacecast ptr addrspace(271) %20 to ptr, !dbg !948
    #dbg_value(ptr %22, !626, !DIExpression(), !950)
    #dbg_value(!DIArgList(i32 poison, i32 poison), !627, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !950)
  %23 = load i32, ptr %22, align 8, !dbg !952
  %24 = icmp eq i32 %23, 0, !dbg !953
  br i1 %24, label %41, label %25, !dbg !954

25:                                               ; preds = %21
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 32, !dbg !955
  %27 = load i32, ptr addrspace(271) %26, align 8, !dbg !955
    #dbg_value(!DIArgList(i32 %27, i32 %3), !627, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !950)
  %28 = add nsw i32 %27, %3, !dbg !956
    #dbg_value(i32 %28, !627, !DIExpression(), !950)
  %29 = sext i32 %28 to i64, !dbg !957
  %30 = shl nsw i64 %29, 32, !dbg !958
  %31 = getelementptr inbounds nuw i8, ptr %22, i64 24, !dbg !959
  %32 = load i32, ptr %31, align 8, !dbg !959
  %33 = zext i32 %32 to i64, !dbg !960
  %34 = shl i64 %33, 48, !dbg !961
  %35 = or i64 %34, %30, !dbg !962
  store i64 %35, ptr getelementptr inbounds nuw (i8, ptr @gTexBltPacket, i64 32), align 8, !dbg !963
  tail call void @Dma_AddData(ptr noundef nonnull @gTexBltPacket, i32 noundef 48) #9, !dbg !964
  %36 = getelementptr inbounds nuw i8, ptr %22, i64 56, !dbg !965
  %37 = load ptr addrspace(271), ptr %36, align 8, !dbg !965
  %38 = addrspacecast ptr addrspace(271) %37 to ptr, !dbg !966
  %39 = getelementptr inbounds nuw i8, ptr %22, i64 8, !dbg !967
  %40 = load i32, ptr %39, align 8, !dbg !967
  tail call void @Dma_AddRef(ptr noundef %38, i32 noundef %40) #9, !dbg !968
  br label %41, !dbg !969

41:                                               ; preds = %25, %21, %18
  br i1 %12, label %42, label %63, !dbg !970

42:                                               ; preds = %41
  %43 = addrspacecast ptr addrspace(271) %20 to ptr, !dbg !972
    #dbg_value(ptr %43, !655, !DIExpression(), !974)
    #dbg_value(!DIArgList(i32 poison, i32 poison), !656, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !974)
  %44 = getelementptr inbounds nuw i8, ptr %43, i64 4, !dbg !976
  %45 = load i32, ptr %44, align 4, !dbg !976
  %46 = icmp eq i32 %45, 0, !dbg !977
  br i1 %46, label %63, label %47, !dbg !978

47:                                               ; preds = %42
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 36, !dbg !979
  %49 = load i32, ptr addrspace(271) %48, align 4, !dbg !979
    #dbg_value(!DIArgList(i32 %49, i32 %4), !656, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !974)
  %50 = add nsw i32 %49, %4, !dbg !980
    #dbg_value(i32 %50, !656, !DIExpression(), !974)
  %51 = sext i32 %50 to i64, !dbg !981
  %52 = shl nsw i64 %51, 32, !dbg !982
  %53 = getelementptr inbounds nuw i8, ptr %43, i64 28, !dbg !983
  %54 = load i32, ptr %53, align 4, !dbg !983
  %55 = zext i32 %54 to i64, !dbg !984
  %56 = shl i64 %55, 48, !dbg !985
  %57 = or i64 %56, %52, !dbg !986
  store i64 %57, ptr getelementptr inbounds nuw (i8, ptr @gTexBltPacket, i64 32), align 8, !dbg !987
  tail call void @Dma_AddData(ptr noundef nonnull @gTexBltPacket, i32 noundef 48) #9, !dbg !988
  %58 = getelementptr inbounds nuw i8, ptr %43, i64 60, !dbg !989
  %59 = load ptr addrspace(271), ptr %58, align 4, !dbg !989
  %60 = addrspacecast ptr addrspace(271) %59 to ptr, !dbg !990
  %61 = getelementptr inbounds nuw i8, ptr %43, i64 12, !dbg !991
  %62 = load i32, ptr %61, align 4, !dbg !991
  tail call void @Dma_AddRef(ptr noundef %60, i32 noundef %62) #9, !dbg !992
  br label %63, !dbg !993

63:                                               ; preds = %47, %42, %13, %41
  %64 = add nuw nsw i32 %14, 1, !dbg !994
    #dbg_value(i32 %64, !932, !DIExpression(), !934)
  %65 = load i32, ptr %0, align 4, !dbg !935
  %66 = icmp ult i32 %64, %65, !dbg !995
  br i1 %66, label %13, label %67, !dbg !996, !llvm.loop !997

67:                                               ; preds = %63, %5
  ret void, !dbg !1000
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @TexFile_UploadAll(ptr noundef readonly captures(none) %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #2 !dbg !1001 {
    #dbg_value(ptr %0, !1003, !DIExpression(), !1008)
    #dbg_value(i32 %1, !1004, !DIExpression(), !1008)
    #dbg_value(i32 %2, !1005, !DIExpression(), !1008)
    #dbg_value(i32 0, !1006, !DIExpression(), !1008)
  %4 = load i32, ptr %0, align 4, !dbg !1009
  %5 = icmp eq i32 %4, 0, !dbg !1011
  br i1 %5, label %64, label %6, !dbg !1012

6:                                                ; preds = %3
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 16
  br label %8, !dbg !1012

8:                                                ; preds = %6, %60
  %9 = phi i32 [ 0, %6 ], [ %61, %60 ]
    #dbg_value(i32 %9, !1006, !DIExpression(), !1008)
  %10 = load ptr addrspace(271), ptr %7, align 4, !dbg !1013
  %11 = getelementptr inbounds nuw %struct.TexEntry, ptr addrspace(271) %10, i32 %9, !dbg !1015
    #dbg_value(ptr addrspace(271) %11, !1007, !DIExpression(), !1008)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 8, !dbg !1016
  %13 = load i32, ptr addrspace(271) %12, align 8, !dbg !1016
  %14 = icmp eq i32 %13, 0, !dbg !1018
  br i1 %14, label %35, label %15, !dbg !1019

15:                                               ; preds = %8
  %16 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !1020
    #dbg_value(ptr %16, !626, !DIExpression(), !1022)
    #dbg_value(!DIArgList(i32 poison, i32 poison), !627, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !1022)
  %17 = load i32, ptr %16, align 8, !dbg !1024
  %18 = icmp eq i32 %17, 0, !dbg !1025
  br i1 %18, label %35, label %19, !dbg !1026

19:                                               ; preds = %15
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 32, !dbg !1027
  %21 = load i32, ptr addrspace(271) %20, align 8, !dbg !1027
    #dbg_value(!DIArgList(i32 %21, i32 %1), !627, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !1022)
  %22 = add nsw i32 %21, %1, !dbg !1028
    #dbg_value(i32 %22, !627, !DIExpression(), !1022)
  %23 = sext i32 %22 to i64, !dbg !1029
  %24 = shl nsw i64 %23, 32, !dbg !1030
  %25 = getelementptr inbounds nuw i8, ptr %16, i64 24, !dbg !1031
  %26 = load i32, ptr %25, align 8, !dbg !1031
  %27 = zext i32 %26 to i64, !dbg !1032
  %28 = shl i64 %27, 48, !dbg !1033
  %29 = or i64 %28, %24, !dbg !1034
  store i64 %29, ptr getelementptr inbounds nuw (i8, ptr @gTexBltPacket, i64 32), align 8, !dbg !1035
  tail call void @Dma_AddData(ptr noundef nonnull @gTexBltPacket, i32 noundef 48) #9, !dbg !1036
  %30 = getelementptr inbounds nuw i8, ptr %16, i64 56, !dbg !1037
  %31 = load ptr addrspace(271), ptr %30, align 8, !dbg !1037
  %32 = addrspacecast ptr addrspace(271) %31 to ptr, !dbg !1038
  %33 = getelementptr inbounds nuw i8, ptr %16, i64 8, !dbg !1039
  %34 = load i32, ptr %33, align 8, !dbg !1039
  tail call void @Dma_AddRef(ptr noundef %32, i32 noundef %34) #9, !dbg !1040
  br label %35, !dbg !1041

35:                                               ; preds = %19, %15, %8
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 12, !dbg !1042
  %37 = load i32, ptr addrspace(271) %36, align 4, !dbg !1042
  %38 = icmp eq i32 %37, 0, !dbg !1044
  br i1 %38, label %60, label %39, !dbg !1045

39:                                               ; preds = %35
  %40 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !1046
    #dbg_value(ptr %40, !655, !DIExpression(), !1048)
    #dbg_value(!DIArgList(i32 poison, i32 poison), !656, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !1048)
  %41 = getelementptr inbounds nuw i8, ptr %40, i64 4, !dbg !1050
  %42 = load i32, ptr %41, align 4, !dbg !1050
  %43 = icmp eq i32 %42, 0, !dbg !1051
  br i1 %43, label %60, label %44, !dbg !1052

44:                                               ; preds = %39
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 36, !dbg !1053
  %46 = load i32, ptr addrspace(271) %45, align 4, !dbg !1053
    #dbg_value(!DIArgList(i32 %46, i32 %2), !656, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !1048)
  %47 = add nsw i32 %46, %2, !dbg !1054
    #dbg_value(i32 %47, !656, !DIExpression(), !1048)
  %48 = sext i32 %47 to i64, !dbg !1055
  %49 = shl nsw i64 %48, 32, !dbg !1056
  %50 = getelementptr inbounds nuw i8, ptr %40, i64 28, !dbg !1057
  %51 = load i32, ptr %50, align 4, !dbg !1057
  %52 = zext i32 %51 to i64, !dbg !1058
  %53 = shl i64 %52, 48, !dbg !1059
  %54 = or i64 %53, %49, !dbg !1060
  store i64 %54, ptr getelementptr inbounds nuw (i8, ptr @gTexBltPacket, i64 32), align 8, !dbg !1061
  tail call void @Dma_AddData(ptr noundef nonnull @gTexBltPacket, i32 noundef 48) #9, !dbg !1062
  %55 = getelementptr inbounds nuw i8, ptr %40, i64 60, !dbg !1063
  %56 = load ptr addrspace(271), ptr %55, align 4, !dbg !1063
  %57 = addrspacecast ptr addrspace(271) %56 to ptr, !dbg !1064
  %58 = getelementptr inbounds nuw i8, ptr %40, i64 12, !dbg !1065
  %59 = load i32, ptr %58, align 4, !dbg !1065
  tail call void @Dma_AddRef(ptr noundef %57, i32 noundef %59) #9, !dbg !1066
  br label %60, !dbg !1067

60:                                               ; preds = %44, %39, %35
  %61 = add nuw i32 %9, 1, !dbg !1068
    #dbg_value(i32 %61, !1006, !DIExpression(), !1008)
  %62 = load i32, ptr %0, align 4, !dbg !1009
  %63 = icmp ult i32 %61, %62, !dbg !1069
  br i1 %63, label %8, label %64, !dbg !1070, !llvm.loop !1071

64:                                               ; preds = %60, %3
  ret void, !dbg !1074
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @TexFile_UploadAt(ptr noundef readonly captures(none) %0, i32 noundef %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #2 !dbg !1075 {
    #dbg_value(ptr %0, !1077, !DIExpression(), !1082)
    #dbg_value(i32 %1, !1078, !DIExpression(), !1082)
    #dbg_value(i32 %2, !1079, !DIExpression(), !1082)
    #dbg_value(i32 %3, !1080, !DIExpression(), !1082)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !1083
  %6 = load ptr addrspace(271), ptr %5, align 4, !dbg !1083
  %7 = getelementptr inbounds %struct.TexEntry, ptr addrspace(271) %6, i32 %1, !dbg !1084
    #dbg_value(ptr addrspace(271) %7, !1081, !DIExpression(), !1082)
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 8, !dbg !1085
  %9 = load i32, ptr addrspace(271) %8, align 8, !dbg !1085
  %10 = icmp eq i32 %9, 0, !dbg !1087
  br i1 %10, label %31, label %11, !dbg !1088

11:                                               ; preds = %4
  %12 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !1089
    #dbg_value(ptr %12, !626, !DIExpression(), !1091)
    #dbg_value(!DIArgList(i32 poison, i32 poison), !627, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !1091)
  %13 = load i32, ptr %12, align 8, !dbg !1093
  %14 = icmp eq i32 %13, 0, !dbg !1094
  br i1 %14, label %31, label %15, !dbg !1095

15:                                               ; preds = %11
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 32, !dbg !1096
  %17 = load i32, ptr addrspace(271) %16, align 8, !dbg !1096
    #dbg_value(!DIArgList(i32 %17, i32 %2), !627, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !1091)
  %18 = add nsw i32 %17, %2, !dbg !1097
    #dbg_value(i32 %18, !627, !DIExpression(), !1091)
  %19 = sext i32 %18 to i64, !dbg !1098
  %20 = shl nsw i64 %19, 32, !dbg !1099
  %21 = getelementptr inbounds nuw i8, ptr %12, i64 24, !dbg !1100
  %22 = load i32, ptr %21, align 8, !dbg !1100
  %23 = zext i32 %22 to i64, !dbg !1101
  %24 = shl i64 %23, 48, !dbg !1102
  %25 = or i64 %24, %20, !dbg !1103
  store i64 %25, ptr getelementptr inbounds nuw (i8, ptr @gTexBltPacket, i64 32), align 8, !dbg !1104
  tail call void @Dma_AddData(ptr noundef nonnull @gTexBltPacket, i32 noundef 48) #9, !dbg !1105
  %26 = getelementptr inbounds nuw i8, ptr %12, i64 56, !dbg !1106
  %27 = load ptr addrspace(271), ptr %26, align 8, !dbg !1106
  %28 = addrspacecast ptr addrspace(271) %27 to ptr, !dbg !1107
  %29 = getelementptr inbounds nuw i8, ptr %12, i64 8, !dbg !1108
  %30 = load i32, ptr %29, align 8, !dbg !1108
  tail call void @Dma_AddRef(ptr noundef %28, i32 noundef %30) #9, !dbg !1109
  br label %31, !dbg !1110

31:                                               ; preds = %15, %11, %4
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 12, !dbg !1111
  %33 = load i32, ptr addrspace(271) %32, align 4, !dbg !1111
  %34 = icmp eq i32 %33, 0, !dbg !1113
  br i1 %34, label %56, label %35, !dbg !1114

35:                                               ; preds = %31
  %36 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !1115
    #dbg_value(ptr %36, !655, !DIExpression(), !1117)
    #dbg_value(!DIArgList(i32 poison, i32 poison), !656, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !1117)
  %37 = getelementptr inbounds nuw i8, ptr %36, i64 4, !dbg !1119
  %38 = load i32, ptr %37, align 4, !dbg !1119
  %39 = icmp eq i32 %38, 0, !dbg !1120
  br i1 %39, label %56, label %40, !dbg !1121

40:                                               ; preds = %35
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 36, !dbg !1122
  %42 = load i32, ptr addrspace(271) %41, align 4, !dbg !1122
    #dbg_value(!DIArgList(i32 %42, i32 %3), !656, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !1117)
  %43 = add nsw i32 %42, %3, !dbg !1123
    #dbg_value(i32 %43, !656, !DIExpression(), !1117)
  %44 = sext i32 %43 to i64, !dbg !1124
  %45 = shl nsw i64 %44, 32, !dbg !1125
  %46 = getelementptr inbounds nuw i8, ptr %36, i64 28, !dbg !1126
  %47 = load i32, ptr %46, align 4, !dbg !1126
  %48 = zext i32 %47 to i64, !dbg !1127
  %49 = shl i64 %48, 48, !dbg !1128
  %50 = or i64 %49, %45, !dbg !1129
  store i64 %50, ptr getelementptr inbounds nuw (i8, ptr @gTexBltPacket, i64 32), align 8, !dbg !1130
  tail call void @Dma_AddData(ptr noundef nonnull @gTexBltPacket, i32 noundef 48) #9, !dbg !1131
  %51 = getelementptr inbounds nuw i8, ptr %36, i64 60, !dbg !1132
  %52 = load ptr addrspace(271), ptr %51, align 4, !dbg !1132
  %53 = addrspacecast ptr addrspace(271) %52 to ptr, !dbg !1133
  %54 = getelementptr inbounds nuw i8, ptr %36, i64 12, !dbg !1134
  %55 = load i32, ptr %54, align 4, !dbg !1134
  tail call void @Dma_AddRef(ptr noundef %53, i32 noundef %55) #9, !dbg !1135
  br label %56, !dbg !1136

56:                                               ; preds = %40, %35, %31
  ret void, !dbg !1137
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: write) uwtable
define dso_local void @GfxClut_InitPacket(ptr noundef %0, i16 noundef %1) local_unnamed_addr #6 !dbg !1138 {
    #dbg_value(ptr %0, !1164, !DIExpression(), !1169)
    #dbg_value(i16 %1, !1165, !DIExpression(), !1169)
  %3 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !1170
    #dbg_value(ptr addrspace(271) %3, !1166, !DIExpression(), !1169)
    #dbg_value(i16 %1, !1167, !DIExpression(DW_OP_LLVM_convert, 16, DW_ATE_unsigned, DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_constu, 32, DW_OP_shl, DW_OP_stack_value), !1169)
    #dbg_value(i32 1879048192, !1168, !DIExpression(), !1169)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 1204, !dbg !1171
  store i16 %1, ptr %4, align 4, !dbg !1172
  store i32 0, ptr addrspace(271) %3, align 4, !dbg !1173
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4, !dbg !1174
  store i32 0, ptr addrspace(271) %5, align 4, !dbg !1175
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 8, !dbg !1176
  store i32 0, ptr addrspace(271) %6, align 4, !dbg !1177
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 12, !dbg !1178
  store i32 1342177352, ptr addrspace(271) %7, align 4, !dbg !1179
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 16, !dbg !1180
  store i32 32772, ptr addrspace(271) %8, align 4, !dbg !1181
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 20, !dbg !1182
  store i32 268435456, ptr addrspace(271) %9, align 4, !dbg !1183
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 24, !dbg !1184
  store i32 14, ptr addrspace(271) %10, align 4, !dbg !1185
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 28, !dbg !1186
  store i32 0, ptr addrspace(271) %11, align 4, !dbg !1187
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 32, !dbg !1188
  store i32 0, ptr addrspace(271) %12, align 4, !dbg !1189
  %13 = zext i16 %1 to i32, !dbg !1190
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 36, !dbg !1191
  store i32 %13, ptr addrspace(271) %14, align 4, !dbg !1192
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 40, !dbg !1193
  store i32 80, ptr addrspace(271) %15, align 4, !dbg !1194
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 44, !dbg !1195
  store i32 0, ptr addrspace(271) %16, align 4, !dbg !1196
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 48, !dbg !1197
  store i32 0, ptr addrspace(271) %17, align 4, !dbg !1198
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 52, !dbg !1199
  store i32 0, ptr addrspace(271) %18, align 4, !dbg !1200
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 56, !dbg !1201
  store i32 81, ptr addrspace(271) %19, align 4, !dbg !1202
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 60, !dbg !1203
  store i32 0, ptr addrspace(271) %20, align 4, !dbg !1204
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 64, !dbg !1205
  store i32 16, ptr addrspace(271) %21, align 4, !dbg !1206
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 68, !dbg !1207
  store i32 16, ptr addrspace(271) %22, align 4, !dbg !1208
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 72, !dbg !1209
  store i32 82, ptr addrspace(271) %23, align 4, !dbg !1210
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 76, !dbg !1211
  store i32 0, ptr addrspace(271) %24, align 4, !dbg !1212
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 80, !dbg !1213
  store i32 0, ptr addrspace(271) %25, align 4, !dbg !1214
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 84, !dbg !1215
  store i32 0, ptr addrspace(271) %26, align 4, !dbg !1216
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 88, !dbg !1217
  store i32 83, ptr addrspace(271) %27, align 4, !dbg !1218
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 92, !dbg !1219
  store i32 0, ptr addrspace(271) %28, align 4, !dbg !1220
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 96, !dbg !1221
  store i32 32832, ptr addrspace(271) %29, align 4, !dbg !1222
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 100, !dbg !1223
  store i32 134217728, ptr addrspace(271) %30, align 4, !dbg !1224
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 104, !dbg !1225
  store i32 0, ptr addrspace(271) %31, align 4, !dbg !1226
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 108, !dbg !1227
  store i32 0, ptr addrspace(271) %32, align 4, !dbg !1228
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1136, !dbg !1229
  store i32 32769, ptr addrspace(271) %33, align 4, !dbg !1230
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1140, !dbg !1231
  store i32 268435456, ptr addrspace(271) %34, align 4, !dbg !1232
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1144, !dbg !1233
  store i32 14, ptr addrspace(271) %35, align 4, !dbg !1234
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1148, !dbg !1235
  store i32 0, ptr addrspace(271) %36, align 4, !dbg !1236
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1152, !dbg !1237
  store i32 0, ptr addrspace(271) %37, align 4, !dbg !1238
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1156, !dbg !1239
  store i32 0, ptr addrspace(271) %38, align 4, !dbg !1240
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 112, !dbg !1241
  %40 = getelementptr inbounds nuw i8, ptr %0, i64 1168, !dbg !1242
  store ptr addrspace(271) %39, ptr %40, align 4, !dbg !1243
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1160, !dbg !1244
  store i32 63, ptr addrspace(271) %41, align 4, !dbg !1245
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1164, !dbg !1246
  store i32 0, ptr addrspace(271) %42, align 4, !dbg !1247
  %43 = ptrtoint ptr %0 to i64, !dbg !1248
  %44 = trunc i64 %43 to i32, !dbg !1248
  %45 = getelementptr inbounds nuw i8, ptr %0, i64 1172, !dbg !1249
  %46 = getelementptr inbounds nuw i8, ptr %0, i64 1176, !dbg !1250
  store i32 %44, ptr %46, align 4, !dbg !1251
  %47 = getelementptr inbounds nuw i8, ptr %0, i64 1180, !dbg !1252
  store i32 0, ptr %47, align 4, !dbg !1253
  %48 = getelementptr inbounds nuw i8, ptr %0, i64 1184, !dbg !1254
  store i32 0, ptr %48, align 4, !dbg !1255
  %49 = getelementptr inbounds nuw i8, ptr %0, i64 1188, !dbg !1256
  store i32 1879048192, ptr %49, align 4, !dbg !1257
  %50 = getelementptr inbounds nuw i8, ptr %0, i64 1192, !dbg !1258
  store i32 0, ptr %50, align 4, !dbg !1259
  %51 = getelementptr inbounds nuw i8, ptr %0, i64 1196, !dbg !1260
  store i32 0, ptr %51, align 4, !dbg !1261
  %52 = getelementptr inbounds nuw i8, ptr %0, i64 1200, !dbg !1262
  store i32 0, ptr %52, align 4, !dbg !1263
  store i32 805306441, ptr %45, align 4, !dbg !1264
  ret void, !dbg !1265
}

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #7

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write)
declare void @llvm.assume(i1 noundef) #8

attributes #0 = { nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #5 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #6 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: write) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #7 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #8 = { nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write) }
attributes #9 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #10 = { nobuiltin noimplicitfloat "no-builtins" }
attributes #11 = { nounwind }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!53, !54, !55, !56, !57, !58, !59}
!llvm.ident = !{!60}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !2, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/src/sys/gfxm_b_b.c", directory: "/src")
!2 = !{!3, !6, !18, !24, !26, !50, !12, !52}
!3 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !4, line: 18, baseType: !5)
!4 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!5 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 32)
!7 = !DIDerivedType(tag: DW_TAG_typedef, name: "TexChunkHdr", file: !8, line: 11, baseType: !9)
!8 = !DIFile(filename: "include/sys/gfxm_b_b.h", directory: "/src")
!9 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "TexChunkHdr", file: !8, line: 7, size: 128, elements: !10)
!10 = !{!11, !14, !17}
!11 = !DIDerivedType(tag: DW_TAG_member, name: "tag", scope: !9, file: !8, line: 8, baseType: !12, size: 64)
!12 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !4, line: 20, baseType: !13)
!13 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!14 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !9, file: !8, line: 9, baseType: !15, size: 32, offset: 64)
!15 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !4, line: 17, baseType: !16)
!16 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!17 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !9, file: !8, line: 10, baseType: !15, size: 32, offset: 96)
!18 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !19, size: 32)
!19 = !DIDerivedType(tag: DW_TAG_typedef, name: "TexChainEnt", file: !8, line: 18, baseType: !20)
!20 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "TexChainEnt", file: !8, line: 14, size: 128, elements: !21)
!21 = !{!22, !23, !25}
!22 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !20, file: !8, line: 15, baseType: !15, size: 32)
!23 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !20, file: !8, line: 16, baseType: !24, size: 32, offset: 32)
!24 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3, size: 32)
!25 = !DIDerivedType(tag: DW_TAG_member, name: "tag", scope: !20, file: !8, line: 17, baseType: !12, size: 64, offset: 64)
!26 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !27, size: 32)
!27 = !DIDerivedType(tag: DW_TAG_typedef, name: "TexEntry", file: !8, line: 44, baseType: !28)
!28 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "TexEntry", file: !8, line: 29, size: 512, elements: !29)
!29 = !{!30, !31, !32, !33, !34, !35, !36, !37, !38, !39, !40, !46, !47, !49}
!30 = !DIDerivedType(tag: DW_TAG_member, name: "pixOfs", scope: !28, file: !8, line: 30, baseType: !3, size: 32)
!31 = !DIDerivedType(tag: DW_TAG_member, name: "clutOfs", scope: !28, file: !8, line: 31, baseType: !3, size: 32, offset: 32)
!32 = !DIDerivedType(tag: DW_TAG_member, name: "pixSize", scope: !28, file: !8, line: 32, baseType: !15, size: 32, offset: 64)
!33 = !DIDerivedType(tag: DW_TAG_member, name: "clutSize", scope: !28, file: !8, line: 33, baseType: !15, size: 32, offset: 96)
!34 = !DIDerivedType(tag: DW_TAG_member, name: "tbpStep", scope: !28, file: !8, line: 34, baseType: !15, size: 32, offset: 128)
!35 = !DIDerivedType(tag: DW_TAG_member, name: "cbpStep", scope: !28, file: !8, line: 35, baseType: !15, size: 32, offset: 160)
!36 = !DIDerivedType(tag: DW_TAG_member, name: "pixBlt", scope: !28, file: !8, line: 36, baseType: !3, size: 32, offset: 192)
!37 = !DIDerivedType(tag: DW_TAG_member, name: "clutBlt", scope: !28, file: !8, line: 37, baseType: !3, size: 32, offset: 224)
!38 = !DIDerivedType(tag: DW_TAG_member, name: "tbpOfs", scope: !28, file: !8, line: 38, baseType: !15, size: 32, offset: 256)
!39 = !DIDerivedType(tag: DW_TAG_member, name: "cbpOfs", scope: !28, file: !8, line: 39, baseType: !15, size: 32, offset: 288)
!40 = !DIDerivedType(tag: DW_TAG_member, name: "unk28", scope: !28, file: !8, line: 40, baseType: !41, size: 64, offset: 320)
!41 = !DICompositeType(tag: DW_TAG_array_type, baseType: !42, size: 64, elements: !44)
!42 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !4, line: 14, baseType: !43)
!43 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!44 = !{!45}
!45 = !DISubrange(count: 8)
!46 = !DIDerivedType(tag: DW_TAG_member, name: "tex0", scope: !28, file: !8, line: 41, baseType: !12, size: 64, offset: 384)
!47 = !DIDerivedType(tag: DW_TAG_member, name: "pix", scope: !28, file: !8, line: 42, baseType: !48, size: 32, offset: 448)
!48 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!49 = !DIDerivedType(tag: DW_TAG_member, name: "clut", scope: !28, file: !8, line: 43, baseType: !48, size: 32, offset: 480)
!50 = !DIDerivedType(tag: DW_TAG_typedef, name: "s64", file: !4, line: 19, baseType: !51)
!51 = !DIBasicType(name: "long long", size: 64, encoding: DW_ATE_signed)
!52 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !42, size: 32)
!53 = !{i32 7, !"Dwarf Version", i32 4}
!54 = !{i32 2, !"Debug Info Version", i32 3}
!55 = !{i32 1, !"wchar_size", i32 2}
!56 = !{i32 8, !"PIC Level", i32 2}
!57 = !{i32 7, !"uwtable", i32 2}
!58 = !{i32 1, !"MaxTLSAlign", i32 65536}
!59 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!60 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!61 = distinct !DISubprogram(name: "TexChain_WriteTags", scope: !62, file: !62, line: 21, type: !63, scopeLine: 21, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !72, keyInstructions: true)
!62 = !DIFile(filename: "src/sys/gfxm_b_b.c", directory: "/src")
!63 = !DISubroutineType(types: !64)
!64 = !{null, !65}
!65 = !DIDerivedType(tag: DW_TAG_typedef, name: "TexChain", file: !8, line: 26, baseType: !66)
!66 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "TexChain", file: !8, line: 21, size: 128, elements: !67)
!67 = !{!68, !69, !70, !71}
!68 = !DIDerivedType(tag: DW_TAG_member, name: "list", scope: !66, file: !8, line: 22, baseType: !18, size: 32)
!69 = !DIDerivedType(tag: DW_TAG_member, name: "tags", scope: !66, file: !8, line: 23, baseType: !24, size: 32, offset: 32)
!70 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !66, file: !8, line: 24, baseType: !3, size: 32, offset: 64)
!71 = !DIDerivedType(tag: DW_TAG_member, name: "file", scope: !66, file: !8, line: 25, baseType: !48, size: 32, offset: 96)
!72 = !{!73, !74, !75}
!73 = !DILocalVariable(name: "chain", arg: 1, scope: !61, file: !62, line: 21, type: !65)
!74 = !DILocalVariable(name: "i", scope: !61, file: !62, line: 22, type: !3)
!75 = !DILocalVariable(name: "n", scope: !61, file: !62, line: 23, type: !15)
!76 = !DILocation(line: 0, scope: !61)
!77 = !DILocation(line: 25, column: 27, scope: !78)
!78 = distinct !DILexicalBlock(scope: !61, file: !62, line: 25, column: 5)
!79 = !DILocation(line: 25, column: 19, scope: !78, atomGroup: 51, atomRank: 1)
!80 = !DILocation(line: 25, column: 5, scope: !61, atomGroup: 52, atomRank: 1)
!81 = !DILocation(line: 26, column: 46, scope: !82)
!82 = distinct !DILexicalBlock(scope: !78, file: !62, line: 25, column: 39)
!83 = !DILocation(line: 26, column: 40, scope: !82)
!84 = !DILocation(line: 26, column: 54, scope: !82)
!85 = !DILocation(line: 26, column: 59, scope: !82)
!86 = !DILocation(line: 26, column: 38, scope: !82, atomGroup: 5, atomRank: 2)
!87 = !DILocation(line: 26, column: 15, scope: !82)
!88 = !DILocation(line: 26, column: 9, scope: !82)
!89 = !DILocation(line: 26, column: 25, scope: !82, atomGroup: 5, atomRank: 1)
!90 = !DILocation(line: 27, column: 38, scope: !82)
!91 = !DILocation(line: 27, column: 32, scope: !82)
!92 = !DILocation(line: 27, column: 46, scope: !82)
!93 = !DILocation(line: 27, column: 46, scope: !82, atomGroup: 7, atomRank: 3)
!94 = !DILocation(line: 27, column: 27, scope: !82, atomGroup: 7, atomRank: 2)
!95 = !DILocation(line: 27, column: 15, scope: !82)
!96 = !DILocation(line: 27, column: 9, scope: !82)
!97 = !DILocation(line: 27, column: 25, scope: !82, atomGroup: 7, atomRank: 1)
!98 = !DILocation(line: 28, column: 15, scope: !82)
!99 = !DILocation(line: 28, column: 9, scope: !82)
!100 = !DILocation(line: 28, column: 25, scope: !82, atomGroup: 9, atomRank: 1)
!101 = !DILocation(line: 29, column: 15, scope: !82)
!102 = !DILocation(line: 29, column: 21, scope: !82, atomGroup: 12, atomRank: 2)
!103 = !DILocation(line: 29, column: 9, scope: !82)
!104 = !DILocation(line: 29, column: 25, scope: !82, atomGroup: 11, atomRank: 1)
!105 = !DILocation(line: 25, column: 35, scope: !78, atomGroup: 13, atomRank: 2)
!106 = !DILocation(line: 25, column: 19, scope: !78, atomGroup: 3, atomRank: 1)
!107 = !DILocation(line: 25, column: 5, scope: !61, atomGroup: 4, atomRank: 1)
!108 = distinct !{!108, !109, !110}
!109 = !DILocation(line: 25, column: 5, scope: !61)
!110 = !DILocation(line: 30, column: 5, scope: !61)
!111 = !DILocation(line: 31, column: 11, scope: !61)
!112 = !DILocation(line: 31, column: 5, scope: !61)
!113 = !DILocation(line: 31, column: 21, scope: !61, atomGroup: 15, atomRank: 1)
!114 = !DILocation(line: 32, column: 11, scope: !61)
!115 = !DILocation(line: 32, column: 5, scope: !61)
!116 = !DILocation(line: 32, column: 21, scope: !61, atomGroup: 17, atomRank: 1)
!117 = !DILocation(line: 33, column: 11, scope: !61)
!118 = !DILocation(line: 33, column: 5, scope: !61)
!119 = !DILocation(line: 33, column: 21, scope: !61, atomGroup: 19, atomRank: 1)
!120 = !DILocation(line: 34, column: 11, scope: !61)
!121 = !DILocation(line: 34, column: 5, scope: !61)
!122 = !DILocation(line: 34, column: 21, scope: !61, atomGroup: 21, atomRank: 1)
!123 = !DILocation(line: 35, column: 1, scope: !61, atomGroup: 23, atomRank: 1)
!124 = distinct !DISubprogram(name: "TexChain_Build", scope: !62, file: !62, line: 44, type: !125, scopeLine: 44, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !128, keyInstructions: true)
!125 = !DISubroutineType(types: !126)
!126 = !{!65, !127}
!127 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !42, size: 64)
!128 = !{!129, !130, !131, !132, !133, !134, !135}
!129 = !DILocalVariable(name: "file", arg: 1, scope: !124, file: !62, line: 44, type: !127)
!130 = !DILocalVariable(name: "chain", scope: !124, file: !62, line: 45, type: !65)
!131 = !DILocalVariable(name: "hdr", scope: !124, file: !62, line: 46, type: !6)
!132 = !DILocalVariable(name: "ofs", scope: !124, file: !62, line: 47, type: !15)
!133 = !DILocalVariable(name: "n", scope: !124, file: !62, line: 48, type: !15)
!134 = !DILocalVariable(name: "size", scope: !124, file: !62, line: 49, type: !15)
!135 = !DILocalVariable(name: "next", scope: !136, file: !62, line: 53, type: !15)
!136 = distinct !DILexicalBlock(scope: !124, file: !62, line: 52, column: 15)
!137 = !DILocation(line: 0, scope: !124)
!138 = !DILocation(line: 51, column: 11, scope: !124, atomGroup: 3, atomRank: 2)
!139 = !DILocation(line: 53, column: 25, scope: !136)
!140 = !DILocation(line: 53, column: 25, scope: !136, atomGroup: 53, atomRank: 2)
!141 = !DILocation(line: 55, column: 18, scope: !142, atomGroup: 54, atomRank: 2)
!142 = distinct !DILexicalBlock(scope: !136, file: !62, line: 55, column: 13)
!143 = !DILocation(line: 55, column: 18, scope: !142, atomGroup: 54, atomRank: 1)
!144 = !DILocation(line: 48, column: 9, scope: !124, atomGroup: 2, atomRank: 1)
!145 = !DILocation(line: 51, column: 9, scope: !124, atomGroup: 3, atomRank: 1)
!146 = !DILocation(line: 56, column: 24, scope: !147)
!147 = distinct !DILexicalBlock(scope: !142, file: !62, line: 55, column: 24)
!148 = !DILocation(line: 56, column: 29, scope: !147, atomGroup: 6, atomRank: 2)
!149 = !DILocation(line: 57, column: 26, scope: !150, atomGroup: 7, atomRank: 2)
!150 = distinct !DILexicalBlock(scope: !147, file: !62, line: 57, column: 17)
!151 = !DILocation(line: 57, column: 26, scope: !150, atomGroup: 7, atomRank: 1)
!152 = !DILocation(line: 58, column: 27, scope: !153)
!153 = distinct !DILexicalBlock(scope: !150, file: !62, line: 57, column: 32)
!154 = !DILocation(line: 58, column: 32, scope: !153)
!155 = !DILocation(line: 58, column: 37, scope: !153, atomGroup: 8, atomRank: 2)
!156 = !DILocation(line: 59, column: 13, scope: !153)
!157 = !DILocation(line: 62, column: 13, scope: !136, atomGroup: 10, atomRank: 2)
!158 = !DILocation(line: 63, column: 10, scope: !136, atomGroup: 11, atomRank: 2)
!159 = !DILocation(line: 64, column: 52, scope: !136)
!160 = !DILocation(line: 64, column: 52, scope: !136, atomGroup: 12, atomRank: 3)
!161 = !DILocation(line: 64, column: 15, scope: !136, atomGroup: 12, atomRank: 2)
!162 = !DILocation(line: 65, column: 13, scope: !136, atomGroup: 13, atomRank: 2)
!163 = !DILocation(line: 53, column: 25, scope: !136, atomGroup: 4, atomRank: 2)
!164 = !DILocation(line: 0, scope: !136)
!165 = !DILocation(line: 55, column: 18, scope: !142, atomGroup: 5, atomRank: 2)
!166 = !DILocation(line: 55, column: 18, scope: !142, atomGroup: 5, atomRank: 1)
!167 = !DILocation(line: 67, column: 5, scope: !124)
!168 = !DILocation(line: 68, column: 55, scope: !124)
!169 = !DILocation(line: 68, column: 55, scope: !124, atomGroup: 14, atomRank: 3)
!170 = !DILocation(line: 68, column: 18, scope: !124, atomGroup: 14, atomRank: 2)
!171 = !DILocation(line: 68, column: 16, scope: !124, atomGroup: 14, atomRank: 1)
!172 = !DILocation(line: 69, column: 11, scope: !124)
!173 = !DILocation(line: 69, column: 16, scope: !124, atomGroup: 15, atomRank: 1)
!174 = !DILocation(line: 70, column: 14, scope: !124, atomGroup: 16, atomRank: 2)
!175 = !DILocation(line: 71, column: 19, scope: !176, atomGroup: 17, atomRank: 2)
!176 = distinct !DILexicalBlock(scope: !124, file: !62, line: 71, column: 9)
!177 = !DILocation(line: 71, column: 19, scope: !176, atomGroup: 17, atomRank: 1)
!178 = !DILocation(line: 74, column: 9, scope: !124, atomGroup: 19, atomRank: 2)
!179 = !DILocation(line: 75, column: 47, scope: !124)
!180 = !DILocation(line: 75, column: 47, scope: !124, atomGroup: 20, atomRank: 3)
!181 = !DILocation(line: 75, column: 18, scope: !124, atomGroup: 20, atomRank: 2)
!182 = !DILocation(line: 75, column: 11, scope: !124)
!183 = !DILocation(line: 75, column: 16, scope: !124, atomGroup: 20, atomRank: 1)
!184 = !DILocation(line: 78, column: 5, scope: !124)
!185 = !DILocation(line: 79, column: 52, scope: !186)
!186 = distinct !DILexicalBlock(scope: !124, file: !62, line: 78, column: 8)
!187 = !DILocation(line: 79, column: 52, scope: !186, atomGroup: 23, atomRank: 3)
!188 = !DILocation(line: 79, column: 15, scope: !186, atomGroup: 23, atomRank: 2)
!189 = !DILocation(line: 80, column: 13, scope: !186, atomGroup: 24, atomRank: 2)
!190 = !DILocation(line: 81, column: 34, scope: !186, atomGroup: 25, atomRank: 2)
!191 = !DILocation(line: 81, column: 15, scope: !186)
!192 = !DILocation(line: 81, column: 9, scope: !186)
!193 = !DILocation(line: 81, column: 23, scope: !186)
!194 = !DILocation(line: 81, column: 27, scope: !186, atomGroup: 25, atomRank: 1)
!195 = !DILocation(line: 82, column: 18, scope: !196)
!196 = distinct !DILexicalBlock(scope: !186, file: !62, line: 82, column: 13)
!197 = !DILocation(line: 82, column: 23, scope: !196, atomGroup: 26, atomRank: 2)
!198 = !DILocation(line: 82, column: 23, scope: !196, atomGroup: 26, atomRank: 1)
!199 = !DILocation(line: 83, column: 39, scope: !200)
!200 = distinct !DILexicalBlock(scope: !196, file: !62, line: 82, column: 29)
!201 = !DILocation(line: 83, column: 39, scope: !200, atomGroup: 27, atomRank: 2)
!202 = !DILocation(line: 84, column: 9, scope: !200)
!203 = !DILocation(line: 0, scope: !196)
!204 = !DILocation(line: 87, column: 59, scope: !186)
!205 = !DILocation(line: 87, column: 59, scope: !186, atomGroup: 29, atomRank: 3)
!206 = !DILocation(line: 87, column: 30, scope: !186, atomGroup: 29, atomRank: 2)
!207 = !DILocation(line: 87, column: 15, scope: !186)
!208 = !DILocation(line: 87, column: 9, scope: !186)
!209 = !DILocation(line: 87, column: 23, scope: !186)
!210 = !DILocation(line: 87, column: 28, scope: !186, atomGroup: 29, atomRank: 1)
!211 = !DILocation(line: 88, column: 10, scope: !186, atomGroup: 30, atomRank: 2)
!212 = !DILocation(line: 89, column: 21, scope: !186)
!213 = !DILocation(line: 89, column: 13, scope: !186, atomGroup: 31, atomRank: 2)
!214 = !DILocation(line: 90, column: 24, scope: !124, atomGroup: 32, atomRank: 1)
!215 = !DILocation(line: 90, column: 5, scope: !186, atomGroup: 33, atomRank: 1)
!216 = distinct !{!216, !184, !217}
!217 = !DILocation(line: 90, column: 28, scope: !124)
!218 = !DILocation(line: 91, column: 11, scope: !124)
!219 = !DILocation(line: 91, column: 17, scope: !124, atomGroup: 34, atomRank: 1)
!220 = !DILocation(line: 92, column: 5, scope: !124)
!221 = !DILocation(line: 0, scope: !61, inlinedAt: !222)
!222 = distinct !DILocation(line: 92, column: 5, scope: !124)
!223 = !DILocation(line: 25, column: 5, scope: !61, inlinedAt: !222, atomGroup: 52, atomRank: 1)
!224 = !DILocation(line: 26, column: 40, scope: !82, inlinedAt: !222)
!225 = !DILocation(line: 26, column: 54, scope: !82, inlinedAt: !222)
!226 = !DILocation(line: 26, column: 59, scope: !82, inlinedAt: !222)
!227 = !DILocation(line: 26, column: 38, scope: !82, inlinedAt: !222, atomGroup: 5, atomRank: 2)
!228 = !DILocation(line: 26, column: 9, scope: !82, inlinedAt: !222)
!229 = !DILocation(line: 26, column: 25, scope: !82, inlinedAt: !222, atomGroup: 5, atomRank: 1)
!230 = !DILocation(line: 27, column: 46, scope: !82, inlinedAt: !222)
!231 = !DILocation(line: 27, column: 46, scope: !82, inlinedAt: !222, atomGroup: 7, atomRank: 3)
!232 = !DILocation(line: 27, column: 27, scope: !82, inlinedAt: !222, atomGroup: 7, atomRank: 2)
!233 = !DILocation(line: 27, column: 9, scope: !82, inlinedAt: !222)
!234 = !DILocation(line: 27, column: 25, scope: !82, inlinedAt: !222, atomGroup: 7, atomRank: 1)
!235 = !DILocation(line: 28, column: 9, scope: !82, inlinedAt: !222)
!236 = !DILocation(line: 28, column: 25, scope: !82, inlinedAt: !222, atomGroup: 9, atomRank: 1)
!237 = !DILocation(line: 29, column: 21, scope: !82, inlinedAt: !222, atomGroup: 12, atomRank: 2)
!238 = !DILocation(line: 29, column: 9, scope: !82, inlinedAt: !222)
!239 = !DILocation(line: 29, column: 25, scope: !82, inlinedAt: !222, atomGroup: 11, atomRank: 1)
!240 = !DILocation(line: 25, column: 35, scope: !78, inlinedAt: !222, atomGroup: 13, atomRank: 2)
!241 = !DILocation(line: 25, column: 19, scope: !78, inlinedAt: !222, atomGroup: 3, atomRank: 1)
!242 = !DILocation(line: 25, column: 5, scope: !61, inlinedAt: !222, atomGroup: 4, atomRank: 1)
!243 = distinct !{!243, !244, !245}
!244 = !DILocation(line: 25, column: 5, scope: !61, inlinedAt: !222)
!245 = !DILocation(line: 30, column: 5, scope: !61, inlinedAt: !222)
!246 = !DILocation(line: 31, column: 5, scope: !61, inlinedAt: !222)
!247 = !DILocation(line: 31, column: 21, scope: !61, inlinedAt: !222, atomGroup: 15, atomRank: 1)
!248 = !DILocation(line: 32, column: 5, scope: !61, inlinedAt: !222)
!249 = !DILocation(line: 32, column: 21, scope: !61, inlinedAt: !222, atomGroup: 17, atomRank: 1)
!250 = !DILocation(line: 33, column: 5, scope: !61, inlinedAt: !222)
!251 = !DILocation(line: 33, column: 21, scope: !61, inlinedAt: !222, atomGroup: 19, atomRank: 1)
!252 = !DILocation(line: 34, column: 5, scope: !61, inlinedAt: !222)
!253 = !DILocation(line: 34, column: 21, scope: !61, inlinedAt: !222, atomGroup: 21, atomRank: 1)
!254 = !DILocation(line: 94, column: 1, scope: !124, atomGroup: 36, atomRank: 1)
!255 = !DISubprogram(name: "memset", scope: !62, file: !62, line: 12, type: !256, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!256 = !DISubroutineType(types: !257)
!257 = !{!258, !258, !15, !3}
!258 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!259 = distinct !DISubprogram(name: "TexChain_BuildAt", scope: !62, file: !62, line: 97, type: !260, scopeLine: 97, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !262, keyInstructions: true)
!260 = !DISubroutineType(types: !261)
!261 = !{!65, !127, !15, !15}
!262 = !{!263, !264, !265, !266}
!263 = !DILocalVariable(name: "file", arg: 1, scope: !259, file: !62, line: 97, type: !127)
!264 = !DILocalVariable(name: "unused", arg: 2, scope: !259, file: !62, line: 97, type: !15)
!265 = !DILocalVariable(name: "cbp", arg: 3, scope: !259, file: !62, line: 97, type: !15)
!266 = !DILocalVariable(name: "chain", scope: !259, file: !62, line: 98, type: !65)
!267 = !DILocation(line: 0, scope: !259)
!268 = !DILocation(line: 100, column: 13, scope: !259)
!269 = !DILocation(line: 101, column: 5, scope: !259)
!270 = !DILocalVariable(name: "chain", arg: 1, scope: !271, file: !62, line: 184, type: !65)
!271 = distinct !DISubprogram(name: "TexChain_AddCbp", scope: !62, file: !62, line: 184, type: !272, scopeLine: 184, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !274, keyInstructions: true)
!272 = !DISubroutineType(types: !273)
!273 = !{null, !65, !15}
!274 = !{!270, !275, !276}
!275 = !DILocalVariable(name: "add", arg: 2, scope: !271, file: !62, line: 184, type: !15)
!276 = !DILocalVariable(name: "i", scope: !271, file: !62, line: 185, type: !3)
!277 = !DILocation(line: 0, scope: !271, inlinedAt: !278)
!278 = distinct !DILocation(line: 101, column: 5, scope: !259)
!279 = !DILocation(line: 187, column: 19, scope: !280, inlinedAt: !278, atomGroup: 55, atomRank: 1)
!280 = distinct !DILexicalBlock(scope: !271, file: !62, line: 187, column: 5)
!281 = !DILocation(line: 187, column: 5, scope: !271, inlinedAt: !278, atomGroup: 56, atomRank: 1)
!282 = !DILocation(line: 187, column: 5, scope: !271, inlinedAt: !278)
!283 = !DILocation(line: 188, column: 39, scope: !284, inlinedAt: !278)
!284 = distinct !DILexicalBlock(scope: !280, file: !62, line: 187, column: 39)
!285 = !DILocation(line: 188, column: 53, scope: !284, inlinedAt: !278)
!286 = !DILocation(line: 188, column: 37, scope: !284, inlinedAt: !278, atomGroup: 4, atomRank: 2)
!287 = !DILocation(line: 188, column: 31, scope: !284, inlinedAt: !278, atomGroup: 4, atomRank: 1)
!288 = !DILocation(line: 188, column: 37, scope: !284, inlinedAt: !278, atomGroup: 97, atomRank: 2)
!289 = !DILocation(line: 188, column: 31, scope: !284, inlinedAt: !278, atomGroup: 97, atomRank: 1)
!290 = !DILocation(line: 188, column: 37, scope: !284, inlinedAt: !278, atomGroup: 101, atomRank: 2)
!291 = !DILocation(line: 188, column: 31, scope: !284, inlinedAt: !278, atomGroup: 101, atomRank: 1)
!292 = !DILocation(line: 188, column: 37, scope: !284, inlinedAt: !278, atomGroup: 105, atomRank: 2)
!293 = !DILocation(line: 188, column: 31, scope: !284, inlinedAt: !278, atomGroup: 105, atomRank: 1)
!294 = !DILocation(line: 187, column: 35, scope: !280, inlinedAt: !278, atomGroup: 106, atomRank: 2)
!295 = !DILocation(line: 187, column: 5, scope: !271, inlinedAt: !278, atomGroup: 108, atomRank: 1)
!296 = distinct !{!296, !282, !297}
!297 = !DILocation(line: 189, column: 5, scope: !271, inlinedAt: !278)
!298 = !DILocation(line: 187, column: 5, scope: !271, inlinedAt: !278, atomGroup: 3, atomRank: 1)
!299 = !DILocation(line: 188, column: 37, scope: !284, inlinedAt: !278, atomGroup: 93, atomRank: 2)
!300 = !DILocation(line: 188, column: 31, scope: !284, inlinedAt: !278, atomGroup: 93, atomRank: 1)
!301 = !DILocation(line: 187, column: 35, scope: !280, inlinedAt: !278, atomGroup: 94, atomRank: 2)
!302 = !DILocation(line: 187, column: 5, scope: !271, inlinedAt: !278, atomGroup: 96, atomRank: 1)
!303 = distinct !{!303, !304}
!304 = !{!"llvm.loop.unroll.disable"}
!305 = !DILocation(line: 102, column: 5, scope: !259, atomGroup: 2, atomRank: 1)
!306 = !DILocation(line: 0, scope: !271)
!307 = !DILocation(line: 187, column: 27, scope: !280)
!308 = !DILocation(line: 187, column: 19, scope: !280, atomGroup: 55, atomRank: 1)
!309 = !DILocation(line: 187, column: 5, scope: !271, atomGroup: 56, atomRank: 1)
!310 = !DILocation(line: 188, column: 45, scope: !284)
!311 = !DILocation(line: 188, column: 39, scope: !284)
!312 = !DILocation(line: 188, column: 53, scope: !284)
!313 = !DILocation(line: 188, column: 37, scope: !284, atomGroup: 4, atomRank: 2)
!314 = !DILocation(line: 188, column: 31, scope: !284, atomGroup: 4, atomRank: 1)
!315 = !DILocation(line: 187, column: 35, scope: !280, atomGroup: 5, atomRank: 2)
!316 = !DILocation(line: 187, column: 19, scope: !280, atomGroup: 2, atomRank: 1)
!317 = !DILocation(line: 187, column: 5, scope: !271, atomGroup: 3, atomRank: 1)
!318 = distinct !{!318, !319, !320}
!319 = !DILocation(line: 187, column: 5, scope: !271)
!320 = !DILocation(line: 189, column: 5, scope: !271)
!321 = !DILocation(line: 190, column: 1, scope: !271, atomGroup: 7, atomRank: 1)
!322 = distinct !DISubprogram(name: "TexChain_BuildPair", scope: !62, file: !62, line: 110, type: !323, scopeLine: 110, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !325, keyInstructions: true)
!323 = !DISubroutineType(types: !324)
!324 = !{!65, !127, !15}
!325 = !{!326, !327, !328, !329, !330, !331, !332, !333, !334, !335}
!326 = !DILocalVariable(name: "file", arg: 1, scope: !322, file: !62, line: 110, type: !127)
!327 = !DILocalVariable(name: "index", arg: 2, scope: !322, file: !62, line: 110, type: !15)
!328 = !DILocalVariable(name: "chain", scope: !322, file: !62, line: 111, type: !65)
!329 = !DILocalVariable(name: "hdr", scope: !322, file: !62, line: 112, type: !6)
!330 = !DILocalVariable(name: "ofs", scope: !322, file: !62, line: 113, type: !15)
!331 = !DILocalVariable(name: "n", scope: !322, file: !62, line: 114, type: !15)
!332 = !DILocalVariable(name: "size", scope: !322, file: !62, line: 115, type: !15)
!333 = !DILocalVariable(name: "i", scope: !322, file: !62, line: 116, type: !15)
!334 = !DILocalVariable(name: "count", scope: !322, file: !62, line: 117, type: !15)
!335 = !DILocalVariable(name: "next", scope: !336, file: !62, line: 121, type: !15)
!336 = distinct !DILexicalBlock(scope: !322, file: !62, line: 120, column: 15)
!337 = !DILocation(line: 0, scope: !322)
!338 = !DILocation(line: 119, column: 11, scope: !322, atomGroup: 4, atomRank: 2)
!339 = !DILocation(line: 121, column: 25, scope: !336)
!340 = !DILocation(line: 121, column: 25, scope: !336, atomGroup: 57, atomRank: 2)
!341 = !DILocation(line: 123, column: 18, scope: !342, atomGroup: 58, atomRank: 2)
!342 = distinct !DILexicalBlock(scope: !336, file: !62, line: 123, column: 13)
!343 = !DILocation(line: 123, column: 18, scope: !342, atomGroup: 58, atomRank: 1)
!344 = !DILocation(line: 114, column: 9, scope: !322, atomGroup: 2, atomRank: 1)
!345 = !DILocation(line: 119, column: 9, scope: !322, atomGroup: 4, atomRank: 1)
!346 = !DILocation(line: 124, column: 24, scope: !347)
!347 = distinct !DILexicalBlock(scope: !342, file: !62, line: 123, column: 24)
!348 = !DILocation(line: 124, column: 29, scope: !347, atomGroup: 7, atomRank: 2)
!349 = !DILocation(line: 125, column: 26, scope: !350, atomGroup: 8, atomRank: 2)
!350 = distinct !DILexicalBlock(scope: !347, file: !62, line: 125, column: 17)
!351 = !DILocation(line: 125, column: 26, scope: !350, atomGroup: 8, atomRank: 1)
!352 = !DILocation(line: 126, column: 27, scope: !353)
!353 = distinct !DILexicalBlock(scope: !350, file: !62, line: 125, column: 32)
!354 = !DILocation(line: 126, column: 32, scope: !353)
!355 = !DILocation(line: 126, column: 37, scope: !353, atomGroup: 9, atomRank: 2)
!356 = !DILocation(line: 127, column: 13, scope: !353)
!357 = !DILocation(line: 130, column: 13, scope: !336, atomGroup: 11, atomRank: 2)
!358 = !DILocation(line: 131, column: 10, scope: !336, atomGroup: 12, atomRank: 2)
!359 = !DILocation(line: 132, column: 52, scope: !336)
!360 = !DILocation(line: 132, column: 52, scope: !336, atomGroup: 13, atomRank: 3)
!361 = !DILocation(line: 132, column: 15, scope: !336, atomGroup: 13, atomRank: 2)
!362 = !DILocation(line: 133, column: 13, scope: !336, atomGroup: 14, atomRank: 2)
!363 = !DILocation(line: 121, column: 25, scope: !336, atomGroup: 5, atomRank: 2)
!364 = !DILocation(line: 0, scope: !336)
!365 = !DILocation(line: 123, column: 18, scope: !342, atomGroup: 6, atomRank: 2)
!366 = !DILocation(line: 123, column: 18, scope: !342, atomGroup: 6, atomRank: 1)
!367 = !DILocation(line: 135, column: 5, scope: !322)
!368 = !DILocation(line: 136, column: 55, scope: !322)
!369 = !DILocation(line: 136, column: 69, scope: !322)
!370 = !DILocation(line: 136, column: 61, scope: !322)
!371 = !DILocation(line: 136, column: 61, scope: !322, atomGroup: 15, atomRank: 3)
!372 = !DILocation(line: 136, column: 18, scope: !322, atomGroup: 15, atomRank: 2)
!373 = !DILocation(line: 136, column: 16, scope: !322, atomGroup: 15, atomRank: 1)
!374 = !DILocation(line: 137, column: 11, scope: !322)
!375 = !DILocation(line: 137, column: 16, scope: !322, atomGroup: 16, atomRank: 1)
!376 = !DILocation(line: 138, column: 14, scope: !322, atomGroup: 17, atomRank: 2)
!377 = !DILocation(line: 139, column: 19, scope: !378, atomGroup: 18, atomRank: 2)
!378 = distinct !DILexicalBlock(scope: !322, file: !62, line: 139, column: 9)
!379 = !DILocation(line: 139, column: 19, scope: !378, atomGroup: 18, atomRank: 1)
!380 = !DILocation(line: 142, column: 9, scope: !322, atomGroup: 20, atomRank: 2)
!381 = !DILocation(line: 143, column: 47, scope: !322)
!382 = !DILocation(line: 143, column: 61, scope: !322)
!383 = !DILocation(line: 143, column: 53, scope: !322)
!384 = !DILocation(line: 143, column: 53, scope: !322, atomGroup: 21, atomRank: 3)
!385 = !DILocation(line: 143, column: 18, scope: !322, atomGroup: 21, atomRank: 2)
!386 = !DILocation(line: 143, column: 11, scope: !322)
!387 = !DILocation(line: 143, column: 16, scope: !322, atomGroup: 21, atomRank: 1)
!388 = !DILocation(line: 145, column: 19, scope: !389, atomGroup: 59, atomRank: 1)
!389 = distinct !DILexicalBlock(scope: !322, file: !62, line: 145, column: 5)
!390 = !DILocation(line: 145, column: 5, scope: !322, atomGroup: 60, atomRank: 1)
!391 = !DILocation(line: 145, column: 5, scope: !322)
!392 = !DILocation(line: 146, column: 52, scope: !393)
!393 = distinct !DILexicalBlock(scope: !389, file: !62, line: 145, column: 37)
!394 = !DILocation(line: 146, column: 52, scope: !393, atomGroup: 26, atomRank: 3)
!395 = !DILocation(line: 146, column: 15, scope: !393, atomGroup: 26, atomRank: 2)
!396 = !DILocation(line: 147, column: 13, scope: !393, atomGroup: 27, atomRank: 2)
!397 = !DILocation(line: 148, column: 18, scope: !398)
!398 = distinct !DILexicalBlock(scope: !393, file: !62, line: 148, column: 13)
!399 = !DILocation(line: 148, column: 23, scope: !398, atomGroup: 28, atomRank: 2)
!400 = !DILocation(line: 148, column: 23, scope: !398, atomGroup: 28, atomRank: 1)
!401 = !DILocation(line: 151, column: 13, scope: !393, atomGroup: 30, atomRank: 2)
!402 = !DILocation(line: 145, column: 33, scope: !389, atomGroup: 31, atomRank: 2)
!403 = !DILocation(line: 145, column: 19, scope: !389, atomGroup: 24, atomRank: 1)
!404 = !DILocation(line: 145, column: 5, scope: !322, atomGroup: 25, atomRank: 1)
!405 = distinct !{!405, !391, !406}
!406 = !DILocation(line: 152, column: 5, scope: !322)
!407 = !DILocation(line: 154, column: 52, scope: !408)
!408 = distinct !DILexicalBlock(scope: !409, file: !62, line: 153, column: 33)
!409 = distinct !DILexicalBlock(scope: !322, file: !62, line: 153, column: 5)
!410 = !DILocation(line: 154, column: 52, scope: !408, atomGroup: 36, atomRank: 3)
!411 = !DILocation(line: 154, column: 15, scope: !408, atomGroup: 36, atomRank: 2)
!412 = !DILocation(line: 155, column: 13, scope: !408, atomGroup: 37, atomRank: 2)
!413 = !DILocation(line: 156, column: 34, scope: !408, atomGroup: 38, atomRank: 2)
!414 = !DILocation(line: 156, column: 23, scope: !408)
!415 = !DILocation(line: 156, column: 27, scope: !408, atomGroup: 38, atomRank: 1)
!416 = !DILocation(line: 157, column: 18, scope: !417)
!417 = distinct !DILexicalBlock(scope: !408, file: !62, line: 157, column: 13)
!418 = !DILocation(line: 157, column: 23, scope: !417, atomGroup: 39, atomRank: 2)
!419 = !DILocation(line: 157, column: 23, scope: !417, atomGroup: 39, atomRank: 1)
!420 = !DILocation(line: 158, column: 39, scope: !421)
!421 = distinct !DILexicalBlock(scope: !417, file: !62, line: 157, column: 29)
!422 = !DILocation(line: 158, column: 39, scope: !421, atomGroup: 40, atomRank: 2)
!423 = !DILocation(line: 159, column: 9, scope: !421)
!424 = !DILocation(line: 0, scope: !417)
!425 = !DILocation(line: 162, column: 59, scope: !408)
!426 = !DILocation(line: 162, column: 59, scope: !408, atomGroup: 42, atomRank: 3)
!427 = !DILocation(line: 162, column: 30, scope: !408, atomGroup: 42, atomRank: 2)
!428 = !DILocation(line: 162, column: 23, scope: !408)
!429 = !DILocation(line: 162, column: 28, scope: !408, atomGroup: 42, atomRank: 1)
!430 = !DILocation(line: 163, column: 18, scope: !431)
!431 = distinct !DILexicalBlock(scope: !408, file: !62, line: 163, column: 13)
!432 = !DILocation(line: 163, column: 23, scope: !431, atomGroup: 43, atomRank: 2)
!433 = !DILocation(line: 163, column: 23, scope: !431, atomGroup: 43, atomRank: 1)
!434 = !DILocation(line: 166, column: 13, scope: !408, atomGroup: 45, atomRank: 2)
!435 = !DILocation(line: 154, column: 52, scope: !408, atomGroup: 63, atomRank: 3)
!436 = !DILocation(line: 154, column: 15, scope: !408, atomGroup: 63, atomRank: 2)
!437 = !DILocation(line: 156, column: 34, scope: !408, atomGroup: 65, atomRank: 2)
!438 = !DILocation(line: 156, column: 9, scope: !408)
!439 = !DILocation(line: 156, column: 27, scope: !408, atomGroup: 65, atomRank: 1)
!440 = !DILocation(line: 157, column: 23, scope: !417, atomGroup: 66, atomRank: 2)
!441 = !DILocation(line: 157, column: 23, scope: !417, atomGroup: 66, atomRank: 1)
!442 = !DILocation(line: 158, column: 39, scope: !421, atomGroup: 68, atomRank: 2)
!443 = !DILocation(line: 162, column: 59, scope: !408, atomGroup: 69, atomRank: 3)
!444 = !DILocation(line: 162, column: 30, scope: !408, atomGroup: 69, atomRank: 2)
!445 = !DILocation(line: 162, column: 28, scope: !408, atomGroup: 69, atomRank: 1)
!446 = !DILocation(line: 163, column: 23, scope: !431, atomGroup: 70, atomRank: 1)
!447 = !DILocation(line: 168, column: 11, scope: !322)
!448 = !DILocation(line: 168, column: 17, scope: !322, atomGroup: 48, atomRank: 1)
!449 = !DILocation(line: 0, scope: !61, inlinedAt: !450)
!450 = distinct !DILocation(line: 169, column: 5, scope: !322)
!451 = !DILocation(line: 26, column: 54, scope: !82, inlinedAt: !450)
!452 = !DILocation(line: 26, column: 59, scope: !82, inlinedAt: !450)
!453 = !DILocation(line: 26, column: 38, scope: !82, inlinedAt: !450, atomGroup: 5, atomRank: 2)
!454 = !DILocation(line: 26, column: 25, scope: !82, inlinedAt: !450, atomGroup: 5, atomRank: 1)
!455 = !DILocation(line: 27, column: 46, scope: !82, inlinedAt: !450, atomGroup: 7, atomRank: 3)
!456 = !DILocation(line: 27, column: 27, scope: !82, inlinedAt: !450, atomGroup: 7, atomRank: 2)
!457 = !DILocation(line: 27, column: 9, scope: !82, inlinedAt: !450)
!458 = !DILocation(line: 27, column: 25, scope: !82, inlinedAt: !450, atomGroup: 7, atomRank: 1)
!459 = !DILocation(line: 28, column: 9, scope: !82, inlinedAt: !450)
!460 = !DILocation(line: 28, column: 25, scope: !82, inlinedAt: !450, atomGroup: 9, atomRank: 1)
!461 = !DILocation(line: 29, column: 9, scope: !82, inlinedAt: !450)
!462 = !DILocation(line: 29, column: 25, scope: !82, inlinedAt: !450, atomGroup: 11, atomRank: 1)
!463 = !DILocation(line: 26, column: 40, scope: !82, inlinedAt: !450)
!464 = !DILocation(line: 26, column: 38, scope: !82, inlinedAt: !450, atomGroup: 75, atomRank: 2)
!465 = !DILocation(line: 26, column: 9, scope: !82, inlinedAt: !450)
!466 = !DILocation(line: 26, column: 25, scope: !82, inlinedAt: !450, atomGroup: 75, atomRank: 1)
!467 = !DILocation(line: 27, column: 46, scope: !82, inlinedAt: !450)
!468 = !DILocation(line: 27, column: 46, scope: !82, inlinedAt: !450, atomGroup: 76, atomRank: 3)
!469 = !DILocation(line: 27, column: 27, scope: !82, inlinedAt: !450, atomGroup: 76, atomRank: 2)
!470 = !DILocation(line: 27, column: 25, scope: !82, inlinedAt: !450, atomGroup: 76, atomRank: 1)
!471 = !DILocation(line: 28, column: 25, scope: !82, inlinedAt: !450, atomGroup: 77, atomRank: 1)
!472 = !DILocation(line: 29, column: 25, scope: !82, inlinedAt: !450, atomGroup: 79, atomRank: 1)
!473 = !DILocation(line: 31, column: 5, scope: !61, inlinedAt: !450)
!474 = !DILocation(line: 31, column: 21, scope: !61, inlinedAt: !450, atomGroup: 15, atomRank: 1)
!475 = !DILocation(line: 32, column: 5, scope: !61, inlinedAt: !450)
!476 = !DILocation(line: 32, column: 21, scope: !61, inlinedAt: !450, atomGroup: 17, atomRank: 1)
!477 = !DILocation(line: 33, column: 5, scope: !61, inlinedAt: !450)
!478 = !DILocation(line: 33, column: 21, scope: !61, inlinedAt: !450, atomGroup: 19, atomRank: 1)
!479 = !DILocation(line: 34, column: 5, scope: !61, inlinedAt: !450)
!480 = !DILocation(line: 34, column: 21, scope: !61, inlinedAt: !450, atomGroup: 21, atomRank: 1)
!481 = !DILocation(line: 171, column: 1, scope: !322, atomGroup: 50, atomRank: 1)
!482 = distinct !DISubprogram(name: "TexChain_BuildPairs", scope: !62, file: !62, line: 174, type: !483, scopeLine: 174, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !486, keyInstructions: true)
!483 = !DISubroutineType(types: !484)
!484 = !{null, !485, !127, !15, !15}
!485 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !65, size: 64)
!486 = !{!487, !488, !489, !490, !491}
!487 = !DILocalVariable(name: "out", arg: 1, scope: !482, file: !62, line: 174, type: !485)
!488 = !DILocalVariable(name: "file", arg: 2, scope: !482, file: !62, line: 174, type: !127)
!489 = !DILocalVariable(name: "cbp", arg: 3, scope: !482, file: !62, line: 174, type: !15)
!490 = !DILocalVariable(name: "count", arg: 4, scope: !482, file: !62, line: 174, type: !15)
!491 = !DILocalVariable(name: "i", scope: !482, file: !62, line: 175, type: !15)
!492 = !DILocation(line: 0, scope: !482)
!493 = !DILocation(line: 177, column: 19, scope: !494, atomGroup: 81, atomRank: 1)
!494 = distinct !DILexicalBlock(scope: !482, file: !62, line: 177, column: 5)
!495 = !DILocation(line: 177, column: 5, scope: !482, atomGroup: 82, atomRank: 1)
!496 = !DILocation(line: 177, column: 19, scope: !494, atomGroup: 2, atomRank: 1)
!497 = !DILocation(line: 177, column: 5, scope: !482)
!498 = !DILocation(line: 178, column: 9, scope: !499)
!499 = distinct !DILexicalBlock(scope: !494, file: !62, line: 177, column: 33)
!500 = !DILocation(line: 178, column: 18, scope: !499)
!501 = !DILocation(line: 178, column: 18, scope: !499, atomGroup: 4, atomRank: 1)
!502 = !DILocation(line: 179, column: 9, scope: !499)
!503 = !DILocation(line: 0, scope: !271, inlinedAt: !504)
!504 = distinct !DILocation(line: 179, column: 9, scope: !499)
!505 = !DILocation(line: 187, column: 19, scope: !280, inlinedAt: !504, atomGroup: 55, atomRank: 1)
!506 = !DILocation(line: 187, column: 5, scope: !271, inlinedAt: !504, atomGroup: 56, atomRank: 1)
!507 = !DILocation(line: 187, column: 5, scope: !271, inlinedAt: !504)
!508 = !DILocation(line: 188, column: 39, scope: !284, inlinedAt: !504)
!509 = !DILocation(line: 188, column: 53, scope: !284, inlinedAt: !504)
!510 = !DILocation(line: 188, column: 37, scope: !284, inlinedAt: !504, atomGroup: 4, atomRank: 2)
!511 = !DILocation(line: 188, column: 31, scope: !284, inlinedAt: !504, atomGroup: 4, atomRank: 1)
!512 = !DILocation(line: 188, column: 37, scope: !284, inlinedAt: !504, atomGroup: 113, atomRank: 2)
!513 = !DILocation(line: 188, column: 31, scope: !284, inlinedAt: !504, atomGroup: 113, atomRank: 1)
!514 = !DILocation(line: 188, column: 37, scope: !284, inlinedAt: !504, atomGroup: 117, atomRank: 2)
!515 = !DILocation(line: 188, column: 31, scope: !284, inlinedAt: !504, atomGroup: 117, atomRank: 1)
!516 = !DILocation(line: 188, column: 37, scope: !284, inlinedAt: !504, atomGroup: 121, atomRank: 2)
!517 = !DILocation(line: 188, column: 31, scope: !284, inlinedAt: !504, atomGroup: 121, atomRank: 1)
!518 = !DILocation(line: 187, column: 35, scope: !280, inlinedAt: !504, atomGroup: 122, atomRank: 2)
!519 = !DILocation(line: 187, column: 5, scope: !271, inlinedAt: !504, atomGroup: 124, atomRank: 1)
!520 = distinct !{!520, !507, !521}
!521 = !DILocation(line: 189, column: 5, scope: !271, inlinedAt: !504)
!522 = !DILocation(line: 187, column: 5, scope: !271, inlinedAt: !504, atomGroup: 3, atomRank: 1)
!523 = !DILocation(line: 188, column: 37, scope: !284, inlinedAt: !504, atomGroup: 109, atomRank: 2)
!524 = !DILocation(line: 188, column: 31, scope: !284, inlinedAt: !504, atomGroup: 109, atomRank: 1)
!525 = !DILocation(line: 187, column: 35, scope: !280, inlinedAt: !504, atomGroup: 110, atomRank: 2)
!526 = !DILocation(line: 187, column: 5, scope: !271, inlinedAt: !504, atomGroup: 112, atomRank: 1)
!527 = distinct !{!527, !304}
!528 = !DILocation(line: 177, column: 29, scope: !494, atomGroup: 5, atomRank: 2)
!529 = !DILocation(line: 177, column: 5, scope: !482, atomGroup: 3, atomRank: 1)
!530 = distinct !{!530, !497, !531}
!531 = !DILocation(line: 180, column: 5, scope: !482)
!532 = !DILocation(line: 181, column: 1, scope: !482, atomGroup: 7, atomRank: 1)
!533 = distinct !DISubprogram(name: "Tex_Log2Size", scope: !62, file: !62, line: 193, type: !534, scopeLine: 193, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !536, keyInstructions: true)
!534 = !DISubroutineType(types: !535)
!535 = !{!15, !15}
!536 = !{!537, !538}
!537 = !DILocalVariable(name: "size", arg: 1, scope: !533, file: !62, line: 193, type: !15)
!538 = !DILocalVariable(name: "n", scope: !533, file: !62, line: 194, type: !15)
!539 = !DILocation(line: 0, scope: !533)
!540 = !DILocation(line: 196, column: 5, scope: !533, atomGroup: 1, atomRank: 1)
!541 = !DILocation(line: 205, column: 13, scope: !542, atomGroup: 7, atomRank: 1)
!542 = distinct !DILexicalBlock(scope: !533, file: !62, line: 196, column: 19)
!543 = !DILocation(line: 208, column: 13, scope: !542, atomGroup: 9, atomRank: 1)
!544 = !DILocation(line: 211, column: 13, scope: !542, atomGroup: 11, atomRank: 1)
!545 = !DILocation(line: 214, column: 13, scope: !542, atomGroup: 13, atomRank: 1)
!546 = !DILocation(line: 217, column: 13, scope: !542, atomGroup: 15, atomRank: 1)
!547 = !DILocation(line: 223, column: 13, scope: !542, atomGroup: 19, atomRank: 1)
!548 = !DILocation(line: 229, column: 13, scope: !542, atomGroup: 23, atomRank: 1)
!549 = !DILocation(line: 235, column: 13, scope: !542, atomGroup: 27, atomRank: 1)
!550 = !DILocation(line: 238, column: 13, scope: !542, atomGroup: 29, atomRank: 1)
!551 = !DILocation(line: 0, scope: !542)
!552 = !DILocation(line: 240, column: 5, scope: !533, atomGroup: 31, atomRank: 1)
!553 = distinct !DISubprogram(name: "Res_RelocateOffsets", scope: !62, file: !62, line: 244, type: !554, scopeLine: 244, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !566, keyInstructions: true)
!554 = !DISubroutineType(types: !555)
!555 = !{null, !556, !127, !565}
!556 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !557, size: 64)
!557 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !558, size: 32)
!558 = !DIDerivedType(tag: DW_TAG_typedef, name: "TexFile", file: !8, line: 52, baseType: !559)
!559 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "TexFile", file: !8, line: 47, size: 160, elements: !560)
!560 = !{!561, !562, !563, !564}
!561 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !559, file: !8, line: 48, baseType: !3, size: 32)
!562 = !DIDerivedType(tag: DW_TAG_member, name: "entOfs", scope: !559, file: !8, line: 49, baseType: !3, size: 32, offset: 32)
!563 = !DIDerivedType(tag: DW_TAG_member, name: "unk08", scope: !559, file: !8, line: 50, baseType: !41, size: 64, offset: 64)
!564 = !DIDerivedType(tag: DW_TAG_member, name: "ent", scope: !559, file: !8, line: 51, baseType: !26, size: 32, offset: 128)
!565 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !558, size: 64)
!566 = !{!567, !568, !569, !570, !571}
!567 = !DILocalVariable(name: "out", arg: 1, scope: !553, file: !62, line: 244, type: !556)
!568 = !DILocalVariable(name: "base", arg: 2, scope: !553, file: !62, line: 244, type: !127)
!569 = !DILocalVariable(name: "hdr", arg: 3, scope: !553, file: !62, line: 244, type: !565)
!570 = !DILocalVariable(name: "i", scope: !553, file: !62, line: 245, type: !3)
!571 = !DILocalVariable(name: "e", scope: !553, file: !62, line: 246, type: !26)
!572 = !DILocation(line: 0, scope: !553)
!573 = !DILocation(line: 248, column: 12, scope: !553, atomGroup: 1, atomRank: 2)
!574 = !DILocation(line: 248, column: 10, scope: !553, atomGroup: 1, atomRank: 1)
!575 = !DILocation(line: 249, column: 57, scope: !553)
!576 = !DILocation(line: 249, column: 64, scope: !553)
!577 = !DILocation(line: 249, column: 50, scope: !553)
!578 = !DILocation(line: 249, column: 50, scope: !553, atomGroup: 2, atomRank: 3)
!579 = !DILocation(line: 249, column: 16, scope: !553, atomGroup: 2, atomRank: 2)
!580 = !DILocation(line: 249, column: 10, scope: !553)
!581 = !DILocation(line: 249, column: 14, scope: !553, atomGroup: 2, atomRank: 1)
!582 = !DILocation(line: 250, column: 22, scope: !583)
!583 = distinct !DILexicalBlock(scope: !553, file: !62, line: 250, column: 5)
!584 = !DILocation(line: 250, column: 29, scope: !583)
!585 = !DILocation(line: 250, column: 19, scope: !583, atomGroup: 83, atomRank: 1)
!586 = !DILocation(line: 250, column: 5, scope: !553, atomGroup: 84, atomRank: 1)
!587 = !DILocation(line: 251, column: 22, scope: !588)
!588 = distinct !DILexicalBlock(scope: !583, file: !62, line: 250, column: 41)
!589 = !DILocation(line: 251, column: 14, scope: !588, atomGroup: 6, atomRank: 2)
!590 = !DILocation(line: 252, column: 16, scope: !591)
!591 = distinct !DILexicalBlock(scope: !588, file: !62, line: 252, column: 13)
!592 = !DILocation(line: 252, column: 23, scope: !591, atomGroup: 7, atomRank: 2)
!593 = !DILocation(line: 252, column: 23, scope: !591, atomGroup: 7, atomRank: 1)
!594 = !DILocation(line: 253, column: 39, scope: !595)
!595 = distinct !DILexicalBlock(scope: !591, file: !62, line: 252, column: 29)
!596 = !DILocation(line: 253, column: 27, scope: !595)
!597 = !DILocation(line: 253, column: 27, scope: !595, atomGroup: 8, atomRank: 3)
!598 = !DILocation(line: 253, column: 22, scope: !595, atomGroup: 8, atomRank: 2)
!599 = !DILocation(line: 253, column: 16, scope: !595)
!600 = !DILocation(line: 253, column: 20, scope: !595, atomGroup: 8, atomRank: 1)
!601 = !DILocation(line: 254, column: 9, scope: !595)
!602 = !DILocation(line: 255, column: 16, scope: !603)
!603 = distinct !DILexicalBlock(scope: !588, file: !62, line: 255, column: 13)
!604 = !DILocation(line: 255, column: 24, scope: !603, atomGroup: 9, atomRank: 2)
!605 = !DILocation(line: 255, column: 24, scope: !603, atomGroup: 9, atomRank: 1)
!606 = !DILocation(line: 256, column: 41, scope: !607)
!607 = distinct !DILexicalBlock(scope: !603, file: !62, line: 255, column: 30)
!608 = !DILocation(line: 256, column: 28, scope: !607)
!609 = !DILocation(line: 256, column: 28, scope: !607, atomGroup: 10, atomRank: 3)
!610 = !DILocation(line: 256, column: 23, scope: !607, atomGroup: 10, atomRank: 2)
!611 = !DILocation(line: 256, column: 16, scope: !607)
!612 = !DILocation(line: 256, column: 21, scope: !607, atomGroup: 10, atomRank: 1)
!613 = !DILocation(line: 257, column: 9, scope: !607)
!614 = !DILocation(line: 250, column: 37, scope: !583, atomGroup: 11, atomRank: 2)
!615 = !DILocation(line: 250, column: 19, scope: !583, atomGroup: 4, atomRank: 1)
!616 = !DILocation(line: 250, column: 5, scope: !553, atomGroup: 5, atomRank: 1)
!617 = distinct !{!617, !618, !619}
!618 = !DILocation(line: 250, column: 5, scope: !553)
!619 = !DILocation(line: 258, column: 5, scope: !553)
!620 = !DILocation(line: 259, column: 1, scope: !553, atomGroup: 13, atomRank: 1)
!621 = distinct !DISubprogram(name: "Tex_UploadPixels", scope: !62, file: !62, line: 262, type: !622, scopeLine: 262, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !625, keyInstructions: true)
!622 = !DISubroutineType(types: !623)
!623 = !{null, !624, !15}
!624 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !27, size: 64)
!625 = !{!626, !627}
!626 = !DILocalVariable(name: "e", arg: 1, scope: !621, file: !62, line: 262, type: !624)
!627 = !DILocalVariable(name: "tbp", arg: 2, scope: !621, file: !62, line: 262, type: !15)
!628 = !DILocation(line: 0, scope: !621)
!629 = !DILocation(line: 263, column: 12, scope: !630)
!630 = distinct !DILexicalBlock(scope: !621, file: !62, line: 263, column: 9)
!631 = !DILocation(line: 263, column: 19, scope: !630, atomGroup: 1, atomRank: 2)
!632 = !DILocation(line: 263, column: 19, scope: !630, atomGroup: 1, atomRank: 1)
!633 = !DILocation(line: 264, column: 36, scope: !634)
!634 = distinct !DILexicalBlock(scope: !630, file: !62, line: 263, column: 25)
!635 = !DILocation(line: 264, column: 45, scope: !634)
!636 = !DILocation(line: 264, column: 63, scope: !634)
!637 = !DILocation(line: 264, column: 55, scope: !634)
!638 = !DILocation(line: 264, column: 70, scope: !634)
!639 = !DILocation(line: 264, column: 52, scope: !634, atomGroup: 2, atomRank: 2)
!640 = !DILocation(line: 264, column: 33, scope: !634, atomGroup: 2, atomRank: 1)
!641 = !DILocation(line: 265, column: 9, scope: !634)
!642 = !DILocation(line: 266, column: 23, scope: !634)
!643 = !DILocation(line: 266, column: 20, scope: !634)
!644 = !DILocation(line: 266, column: 31, scope: !634)
!645 = !DILocation(line: 266, column: 9, scope: !634)
!646 = !DILocation(line: 267, column: 5, scope: !634)
!647 = !DILocation(line: 268, column: 1, scope: !621, atomGroup: 3, atomRank: 1)
!648 = !DISubprogram(name: "Dma_AddData", scope: !649, file: !649, line: 120, type: !650, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!649 = !DIFile(filename: "include/sys/dma.h", directory: "/src")
!650 = !DISubroutineType(types: !651)
!651 = !{null, !258, !15}
!652 = !DISubprogram(name: "Dma_AddRef", scope: !649, file: !649, line: 121, type: !650, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!653 = distinct !DISubprogram(name: "Tex_UploadClut", scope: !62, file: !62, line: 271, type: !622, scopeLine: 271, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !654, keyInstructions: true)
!654 = !{!655, !656}
!655 = !DILocalVariable(name: "e", arg: 1, scope: !653, file: !62, line: 271, type: !624)
!656 = !DILocalVariable(name: "cbp", arg: 2, scope: !653, file: !62, line: 271, type: !15)
!657 = !DILocation(line: 0, scope: !653)
!658 = !DILocation(line: 272, column: 12, scope: !659)
!659 = distinct !DILexicalBlock(scope: !653, file: !62, line: 272, column: 9)
!660 = !DILocation(line: 272, column: 20, scope: !659, atomGroup: 1, atomRank: 2)
!661 = !DILocation(line: 272, column: 20, scope: !659, atomGroup: 1, atomRank: 1)
!662 = !DILocation(line: 273, column: 36, scope: !663)
!663 = distinct !DILexicalBlock(scope: !659, file: !62, line: 272, column: 26)
!664 = !DILocation(line: 273, column: 45, scope: !663)
!665 = !DILocation(line: 273, column: 63, scope: !663)
!666 = !DILocation(line: 273, column: 55, scope: !663)
!667 = !DILocation(line: 273, column: 71, scope: !663)
!668 = !DILocation(line: 273, column: 52, scope: !663, atomGroup: 2, atomRank: 2)
!669 = !DILocation(line: 273, column: 33, scope: !663, atomGroup: 2, atomRank: 1)
!670 = !DILocation(line: 274, column: 9, scope: !663)
!671 = !DILocation(line: 275, column: 23, scope: !663)
!672 = !DILocation(line: 275, column: 20, scope: !663)
!673 = !DILocation(line: 275, column: 32, scope: !663)
!674 = !DILocation(line: 275, column: 9, scope: !663)
!675 = !DILocation(line: 276, column: 5, scope: !663)
!676 = !DILocation(line: 277, column: 1, scope: !653, atomGroup: 3, atomRank: 1)
!677 = distinct !DISubprogram(name: "TexFile_UploadPacked", scope: !62, file: !62, line: 280, type: !678, scopeLine: 280, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !680, keyInstructions: true)
!678 = !DISubroutineType(types: !679)
!679 = !{null, !565, !15, !15}
!680 = !{!681, !682, !683, !684, !685}
!681 = !DILocalVariable(name: "file", arg: 1, scope: !677, file: !62, line: 280, type: !565)
!682 = !DILocalVariable(name: "tbp", arg: 2, scope: !677, file: !62, line: 280, type: !15)
!683 = !DILocalVariable(name: "cbp", arg: 3, scope: !677, file: !62, line: 280, type: !15)
!684 = !DILocalVariable(name: "i", scope: !677, file: !62, line: 281, type: !3)
!685 = !DILocalVariable(name: "e", scope: !677, file: !62, line: 282, type: !26)
!686 = !DILocation(line: 0, scope: !677)
!687 = !DILocation(line: 284, column: 27, scope: !688)
!688 = distinct !DILexicalBlock(scope: !677, file: !62, line: 284, column: 5)
!689 = !DILocation(line: 284, column: 19, scope: !688, atomGroup: 85, atomRank: 1)
!690 = !DILocation(line: 284, column: 5, scope: !677, atomGroup: 86, atomRank: 1)
!691 = !DILocation(line: 285, column: 20, scope: !692)
!692 = distinct !DILexicalBlock(scope: !688, file: !62, line: 284, column: 39)
!693 = !DILocation(line: 285, column: 14, scope: !692, atomGroup: 4, atomRank: 2)
!694 = !DILocation(line: 286, column: 26, scope: !692)
!695 = !DILocation(line: 0, scope: !621, inlinedAt: !696)
!696 = distinct !DILocation(line: 286, column: 9, scope: !692)
!697 = !DILocation(line: 263, column: 12, scope: !630, inlinedAt: !696)
!698 = !DILocation(line: 263, column: 19, scope: !630, inlinedAt: !696, atomGroup: 1, atomRank: 2)
!699 = !DILocation(line: 263, column: 19, scope: !630, inlinedAt: !696, atomGroup: 1, atomRank: 1)
!700 = !DILocation(line: 264, column: 36, scope: !634, inlinedAt: !696)
!701 = !DILocation(line: 264, column: 45, scope: !634, inlinedAt: !696)
!702 = !DILocation(line: 264, column: 63, scope: !634, inlinedAt: !696)
!703 = !DILocation(line: 264, column: 55, scope: !634, inlinedAt: !696)
!704 = !DILocation(line: 264, column: 70, scope: !634, inlinedAt: !696)
!705 = !DILocation(line: 264, column: 52, scope: !634, inlinedAt: !696, atomGroup: 2, atomRank: 2)
!706 = !DILocation(line: 264, column: 33, scope: !634, inlinedAt: !696, atomGroup: 2, atomRank: 1)
!707 = !DILocation(line: 265, column: 9, scope: !634, inlinedAt: !696)
!708 = !DILocation(line: 266, column: 23, scope: !634, inlinedAt: !696)
!709 = !DILocation(line: 266, column: 20, scope: !634, inlinedAt: !696)
!710 = !DILocation(line: 266, column: 31, scope: !634, inlinedAt: !696)
!711 = !DILocation(line: 266, column: 9, scope: !634, inlinedAt: !696)
!712 = !DILocation(line: 267, column: 5, scope: !634, inlinedAt: !696)
!713 = !DILocation(line: 0, scope: !653, inlinedAt: !714)
!714 = distinct !DILocation(line: 287, column: 9, scope: !692)
!715 = !DILocation(line: 272, column: 12, scope: !659, inlinedAt: !714)
!716 = !DILocation(line: 272, column: 20, scope: !659, inlinedAt: !714, atomGroup: 1, atomRank: 2)
!717 = !DILocation(line: 272, column: 20, scope: !659, inlinedAt: !714, atomGroup: 1, atomRank: 1)
!718 = !DILocation(line: 273, column: 36, scope: !663, inlinedAt: !714)
!719 = !DILocation(line: 273, column: 45, scope: !663, inlinedAt: !714)
!720 = !DILocation(line: 273, column: 63, scope: !663, inlinedAt: !714)
!721 = !DILocation(line: 273, column: 55, scope: !663, inlinedAt: !714)
!722 = !DILocation(line: 273, column: 71, scope: !663, inlinedAt: !714)
!723 = !DILocation(line: 273, column: 52, scope: !663, inlinedAt: !714, atomGroup: 2, atomRank: 2)
!724 = !DILocation(line: 273, column: 33, scope: !663, inlinedAt: !714, atomGroup: 2, atomRank: 1)
!725 = !DILocation(line: 274, column: 9, scope: !663, inlinedAt: !714)
!726 = !DILocation(line: 275, column: 23, scope: !663, inlinedAt: !714)
!727 = !DILocation(line: 275, column: 20, scope: !663, inlinedAt: !714)
!728 = !DILocation(line: 275, column: 32, scope: !663, inlinedAt: !714)
!729 = !DILocation(line: 275, column: 9, scope: !663, inlinedAt: !714)
!730 = !DILocation(line: 276, column: 5, scope: !663, inlinedAt: !714)
!731 = !DILocation(line: 288, column: 19, scope: !692)
!732 = !DILocation(line: 288, column: 13, scope: !692, atomGroup: 5, atomRank: 2)
!733 = !DILocation(line: 289, column: 19, scope: !692)
!734 = !DILocation(line: 289, column: 13, scope: !692, atomGroup: 6, atomRank: 2)
!735 = !DILocation(line: 284, column: 35, scope: !688, atomGroup: 7, atomRank: 2)
!736 = !DILocation(line: 284, column: 19, scope: !688, atomGroup: 2, atomRank: 1)
!737 = !DILocation(line: 284, column: 5, scope: !677, atomGroup: 3, atomRank: 1)
!738 = distinct !{!738, !739, !740}
!739 = !DILocation(line: 284, column: 5, scope: !677)
!740 = !DILocation(line: 290, column: 5, scope: !677)
!741 = !DILocation(line: 291, column: 1, scope: !677, atomGroup: 9, atomRank: 1)
!742 = distinct !DISubprogram(name: "TexFile_UploadOne", scope: !62, file: !62, line: 294, type: !743, scopeLine: 294, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !745, keyInstructions: true)
!743 = !DISubroutineType(types: !744)
!744 = !{null, !565, !15, !15, !15}
!745 = !{!746, !747, !748, !749, !750}
!746 = !DILocalVariable(name: "file", arg: 1, scope: !742, file: !62, line: 294, type: !565)
!747 = !DILocalVariable(name: "index", arg: 2, scope: !742, file: !62, line: 294, type: !15)
!748 = !DILocalVariable(name: "tbp", arg: 3, scope: !742, file: !62, line: 294, type: !15)
!749 = !DILocalVariable(name: "cbp", arg: 4, scope: !742, file: !62, line: 294, type: !15)
!750 = !DILocalVariable(name: "e", scope: !742, file: !62, line: 295, type: !26)
!751 = !DILocation(line: 0, scope: !742)
!752 = !DILocation(line: 295, column: 42, scope: !742)
!753 = !DILocation(line: 295, column: 36, scope: !742, atomGroup: 1, atomRank: 2)
!754 = !DILocation(line: 297, column: 13, scope: !755, atomGroup: 2, atomRank: 2)
!755 = distinct !DILexicalBlock(scope: !742, file: !62, line: 297, column: 9)
!756 = !DILocation(line: 297, column: 13, scope: !755, atomGroup: 2, atomRank: 1)
!757 = !DILocation(line: 298, column: 26, scope: !758)
!758 = distinct !DILexicalBlock(scope: !755, file: !62, line: 297, column: 19)
!759 = !DILocation(line: 0, scope: !621, inlinedAt: !760)
!760 = distinct !DILocation(line: 298, column: 9, scope: !758)
!761 = !DILocation(line: 263, column: 12, scope: !630, inlinedAt: !760)
!762 = !DILocation(line: 263, column: 19, scope: !630, inlinedAt: !760, atomGroup: 1, atomRank: 2)
!763 = !DILocation(line: 263, column: 19, scope: !630, inlinedAt: !760, atomGroup: 1, atomRank: 1)
!764 = !DILocation(line: 264, column: 36, scope: !634, inlinedAt: !760)
!765 = !DILocation(line: 264, column: 45, scope: !634, inlinedAt: !760)
!766 = !DILocation(line: 264, column: 63, scope: !634, inlinedAt: !760)
!767 = !DILocation(line: 264, column: 55, scope: !634, inlinedAt: !760)
!768 = !DILocation(line: 264, column: 70, scope: !634, inlinedAt: !760)
!769 = !DILocation(line: 264, column: 52, scope: !634, inlinedAt: !760, atomGroup: 2, atomRank: 2)
!770 = !DILocation(line: 264, column: 33, scope: !634, inlinedAt: !760, atomGroup: 2, atomRank: 1)
!771 = !DILocation(line: 265, column: 9, scope: !634, inlinedAt: !760)
!772 = !DILocation(line: 266, column: 23, scope: !634, inlinedAt: !760)
!773 = !DILocation(line: 266, column: 20, scope: !634, inlinedAt: !760)
!774 = !DILocation(line: 266, column: 31, scope: !634, inlinedAt: !760)
!775 = !DILocation(line: 266, column: 9, scope: !634, inlinedAt: !760)
!776 = !DILocation(line: 267, column: 5, scope: !634, inlinedAt: !760)
!777 = !DILocation(line: 300, column: 13, scope: !778, atomGroup: 3, atomRank: 2)
!778 = distinct !DILexicalBlock(scope: !742, file: !62, line: 300, column: 9)
!779 = !DILocation(line: 300, column: 13, scope: !778, atomGroup: 3, atomRank: 1)
!780 = !DILocation(line: 301, column: 24, scope: !781)
!781 = distinct !DILexicalBlock(scope: !778, file: !62, line: 300, column: 19)
!782 = !DILocation(line: 0, scope: !653, inlinedAt: !783)
!783 = distinct !DILocation(line: 301, column: 9, scope: !781)
!784 = !DILocation(line: 272, column: 12, scope: !659, inlinedAt: !783)
!785 = !DILocation(line: 272, column: 20, scope: !659, inlinedAt: !783, atomGroup: 1, atomRank: 2)
!786 = !DILocation(line: 272, column: 20, scope: !659, inlinedAt: !783, atomGroup: 1, atomRank: 1)
!787 = !DILocation(line: 273, column: 36, scope: !663, inlinedAt: !783)
!788 = !DILocation(line: 273, column: 45, scope: !663, inlinedAt: !783)
!789 = !DILocation(line: 273, column: 63, scope: !663, inlinedAt: !783)
!790 = !DILocation(line: 273, column: 55, scope: !663, inlinedAt: !783)
!791 = !DILocation(line: 273, column: 71, scope: !663, inlinedAt: !783)
!792 = !DILocation(line: 273, column: 52, scope: !663, inlinedAt: !783, atomGroup: 2, atomRank: 2)
!793 = !DILocation(line: 273, column: 33, scope: !663, inlinedAt: !783, atomGroup: 2, atomRank: 1)
!794 = !DILocation(line: 274, column: 9, scope: !663, inlinedAt: !783)
!795 = !DILocation(line: 275, column: 23, scope: !663, inlinedAt: !783)
!796 = !DILocation(line: 275, column: 20, scope: !663, inlinedAt: !783)
!797 = !DILocation(line: 275, column: 32, scope: !663, inlinedAt: !783)
!798 = !DILocation(line: 275, column: 9, scope: !663, inlinedAt: !783)
!799 = !DILocation(line: 276, column: 5, scope: !663, inlinedAt: !783)
!800 = !DILocation(line: 303, column: 1, scope: !742, atomGroup: 4, atomRank: 1)
!801 = distinct !DISubprogram(name: "Tex_Upload", scope: !62, file: !62, line: 306, type: !802, scopeLine: 306, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !804, keyInstructions: true)
!802 = !DISubroutineType(types: !803)
!803 = !{null, !624, !15, !15}
!804 = !{!805, !806, !807}
!805 = !DILocalVariable(name: "e", arg: 1, scope: !801, file: !62, line: 306, type: !624)
!806 = !DILocalVariable(name: "tbp", arg: 2, scope: !801, file: !62, line: 306, type: !15)
!807 = !DILocalVariable(name: "cbp", arg: 3, scope: !801, file: !62, line: 306, type: !15)
!808 = !DILocation(line: 0, scope: !801)
!809 = !DILocation(line: 307, column: 13, scope: !810, atomGroup: 1, atomRank: 2)
!810 = distinct !DILexicalBlock(scope: !801, file: !62, line: 307, column: 9)
!811 = !DILocation(line: 307, column: 13, scope: !810, atomGroup: 1, atomRank: 1)
!812 = !DILocation(line: 0, scope: !621, inlinedAt: !813)
!813 = distinct !DILocation(line: 308, column: 9, scope: !814)
!814 = distinct !DILexicalBlock(scope: !810, file: !62, line: 307, column: 19)
!815 = !DILocation(line: 263, column: 12, scope: !630, inlinedAt: !813)
!816 = !DILocation(line: 263, column: 19, scope: !630, inlinedAt: !813, atomGroup: 1, atomRank: 2)
!817 = !DILocation(line: 263, column: 19, scope: !630, inlinedAt: !813, atomGroup: 1, atomRank: 1)
!818 = !DILocation(line: 264, column: 36, scope: !634, inlinedAt: !813)
!819 = !DILocation(line: 264, column: 45, scope: !634, inlinedAt: !813)
!820 = !DILocation(line: 264, column: 63, scope: !634, inlinedAt: !813)
!821 = !DILocation(line: 264, column: 55, scope: !634, inlinedAt: !813)
!822 = !DILocation(line: 264, column: 70, scope: !634, inlinedAt: !813)
!823 = !DILocation(line: 264, column: 52, scope: !634, inlinedAt: !813, atomGroup: 2, atomRank: 2)
!824 = !DILocation(line: 264, column: 33, scope: !634, inlinedAt: !813, atomGroup: 2, atomRank: 1)
!825 = !DILocation(line: 265, column: 9, scope: !634, inlinedAt: !813)
!826 = !DILocation(line: 266, column: 23, scope: !634, inlinedAt: !813)
!827 = !DILocation(line: 266, column: 20, scope: !634, inlinedAt: !813)
!828 = !DILocation(line: 266, column: 31, scope: !634, inlinedAt: !813)
!829 = !DILocation(line: 266, column: 9, scope: !634, inlinedAt: !813)
!830 = !DILocation(line: 267, column: 5, scope: !634, inlinedAt: !813)
!831 = !DILocation(line: 310, column: 13, scope: !832, atomGroup: 2, atomRank: 2)
!832 = distinct !DILexicalBlock(scope: !801, file: !62, line: 310, column: 9)
!833 = !DILocation(line: 310, column: 13, scope: !832, atomGroup: 2, atomRank: 1)
!834 = !DILocation(line: 0, scope: !653, inlinedAt: !835)
!835 = distinct !DILocation(line: 311, column: 9, scope: !836)
!836 = distinct !DILexicalBlock(scope: !832, file: !62, line: 310, column: 19)
!837 = !DILocation(line: 272, column: 12, scope: !659, inlinedAt: !835)
!838 = !DILocation(line: 272, column: 20, scope: !659, inlinedAt: !835, atomGroup: 1, atomRank: 2)
!839 = !DILocation(line: 272, column: 20, scope: !659, inlinedAt: !835, atomGroup: 1, atomRank: 1)
!840 = !DILocation(line: 273, column: 36, scope: !663, inlinedAt: !835)
!841 = !DILocation(line: 273, column: 45, scope: !663, inlinedAt: !835)
!842 = !DILocation(line: 273, column: 63, scope: !663, inlinedAt: !835)
!843 = !DILocation(line: 273, column: 55, scope: !663, inlinedAt: !835)
!844 = !DILocation(line: 273, column: 71, scope: !663, inlinedAt: !835)
!845 = !DILocation(line: 273, column: 52, scope: !663, inlinedAt: !835, atomGroup: 2, atomRank: 2)
!846 = !DILocation(line: 273, column: 33, scope: !663, inlinedAt: !835, atomGroup: 2, atomRank: 1)
!847 = !DILocation(line: 274, column: 9, scope: !663, inlinedAt: !835)
!848 = !DILocation(line: 275, column: 23, scope: !663, inlinedAt: !835)
!849 = !DILocation(line: 275, column: 20, scope: !663, inlinedAt: !835)
!850 = !DILocation(line: 275, column: 32, scope: !663, inlinedAt: !835)
!851 = !DILocation(line: 275, column: 9, scope: !663, inlinedAt: !835)
!852 = !DILocation(line: 276, column: 5, scope: !663, inlinedAt: !835)
!853 = !DILocation(line: 313, column: 1, scope: !801, atomGroup: 3, atomRank: 1)
!854 = distinct !DISubprogram(name: "TexFile_UploadRangePacked", scope: !62, file: !62, line: 316, type: !855, scopeLine: 316, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !857, keyInstructions: true)
!855 = !DISubroutineType(types: !856)
!856 = !{null, !565, !15, !15, !15, !15}
!857 = !{!858, !859, !860, !861, !862, !863, !864}
!858 = !DILocalVariable(name: "file", arg: 1, scope: !854, file: !62, line: 316, type: !565)
!859 = !DILocalVariable(name: "first", arg: 2, scope: !854, file: !62, line: 316, type: !15)
!860 = !DILocalVariable(name: "count", arg: 3, scope: !854, file: !62, line: 316, type: !15)
!861 = !DILocalVariable(name: "tbp", arg: 4, scope: !854, file: !62, line: 316, type: !15)
!862 = !DILocalVariable(name: "cbp", arg: 5, scope: !854, file: !62, line: 316, type: !15)
!863 = !DILocalVariable(name: "i", scope: !854, file: !62, line: 317, type: !15)
!864 = !DILocalVariable(name: "e", scope: !854, file: !62, line: 318, type: !26)
!865 = !DILocation(line: 0, scope: !854)
!866 = !DILocation(line: 320, column: 32, scope: !867)
!867 = distinct !DILexicalBlock(scope: !854, file: !62, line: 320, column: 5)
!868 = !DILocation(line: 320, column: 24, scope: !867, atomGroup: 87, atomRank: 1)
!869 = !DILocation(line: 320, column: 5, scope: !854, atomGroup: 88, atomRank: 1)
!870 = !DILocation(line: 321, column: 20, scope: !871)
!871 = distinct !DILexicalBlock(scope: !867, file: !62, line: 320, column: 44)
!872 = !DILocation(line: 321, column: 14, scope: !871, atomGroup: 4, atomRank: 2)
!873 = !DILocation(line: 322, column: 15, scope: !874, atomGroup: 5, atomRank: 2)
!874 = distinct !DILexicalBlock(scope: !871, file: !62, line: 322, column: 13)
!875 = !DILocation(line: 322, column: 24, scope: !874, atomGroup: 5, atomRank: 1)
!876 = !DILocation(line: 323, column: 30, scope: !877)
!877 = distinct !DILexicalBlock(scope: !874, file: !62, line: 322, column: 46)
!878 = !DILocation(line: 0, scope: !621, inlinedAt: !879)
!879 = distinct !DILocation(line: 323, column: 13, scope: !877)
!880 = !DILocation(line: 263, column: 12, scope: !630, inlinedAt: !879)
!881 = !DILocation(line: 263, column: 19, scope: !630, inlinedAt: !879, atomGroup: 1, atomRank: 2)
!882 = !DILocation(line: 263, column: 19, scope: !630, inlinedAt: !879, atomGroup: 1, atomRank: 1)
!883 = !DILocation(line: 264, column: 36, scope: !634, inlinedAt: !879)
!884 = !DILocation(line: 264, column: 45, scope: !634, inlinedAt: !879)
!885 = !DILocation(line: 264, column: 63, scope: !634, inlinedAt: !879)
!886 = !DILocation(line: 264, column: 55, scope: !634, inlinedAt: !879)
!887 = !DILocation(line: 264, column: 70, scope: !634, inlinedAt: !879)
!888 = !DILocation(line: 264, column: 52, scope: !634, inlinedAt: !879, atomGroup: 2, atomRank: 2)
!889 = !DILocation(line: 264, column: 33, scope: !634, inlinedAt: !879, atomGroup: 2, atomRank: 1)
!890 = !DILocation(line: 265, column: 9, scope: !634, inlinedAt: !879)
!891 = !DILocation(line: 266, column: 23, scope: !634, inlinedAt: !879)
!892 = !DILocation(line: 266, column: 20, scope: !634, inlinedAt: !879)
!893 = !DILocation(line: 266, column: 31, scope: !634, inlinedAt: !879)
!894 = !DILocation(line: 266, column: 9, scope: !634, inlinedAt: !879)
!895 = !DILocation(line: 267, column: 5, scope: !634, inlinedAt: !879)
!896 = !DILocation(line: 0, scope: !653, inlinedAt: !897)
!897 = distinct !DILocation(line: 324, column: 13, scope: !877)
!898 = !DILocation(line: 272, column: 12, scope: !659, inlinedAt: !897)
!899 = !DILocation(line: 272, column: 20, scope: !659, inlinedAt: !897, atomGroup: 1, atomRank: 2)
!900 = !DILocation(line: 272, column: 20, scope: !659, inlinedAt: !897, atomGroup: 1, atomRank: 1)
!901 = !DILocation(line: 273, column: 36, scope: !663, inlinedAt: !897)
!902 = !DILocation(line: 273, column: 45, scope: !663, inlinedAt: !897)
!903 = !DILocation(line: 273, column: 63, scope: !663, inlinedAt: !897)
!904 = !DILocation(line: 273, column: 55, scope: !663, inlinedAt: !897)
!905 = !DILocation(line: 273, column: 71, scope: !663, inlinedAt: !897)
!906 = !DILocation(line: 273, column: 52, scope: !663, inlinedAt: !897, atomGroup: 2, atomRank: 2)
!907 = !DILocation(line: 273, column: 33, scope: !663, inlinedAt: !897, atomGroup: 2, atomRank: 1)
!908 = !DILocation(line: 274, column: 9, scope: !663, inlinedAt: !897)
!909 = !DILocation(line: 275, column: 23, scope: !663, inlinedAt: !897)
!910 = !DILocation(line: 275, column: 20, scope: !663, inlinedAt: !897)
!911 = !DILocation(line: 275, column: 32, scope: !663, inlinedAt: !897)
!912 = !DILocation(line: 275, column: 9, scope: !663, inlinedAt: !897)
!913 = !DILocation(line: 276, column: 5, scope: !663, inlinedAt: !897)
!914 = !DILocation(line: 326, column: 19, scope: !871)
!915 = !DILocation(line: 326, column: 13, scope: !871, atomGroup: 7, atomRank: 2)
!916 = !DILocation(line: 327, column: 19, scope: !871)
!917 = !DILocation(line: 327, column: 13, scope: !871, atomGroup: 8, atomRank: 2)
!918 = !DILocation(line: 320, column: 40, scope: !867, atomGroup: 9, atomRank: 2)
!919 = !DILocation(line: 320, column: 24, scope: !867, atomGroup: 2, atomRank: 1)
!920 = !DILocation(line: 320, column: 5, scope: !854, atomGroup: 3, atomRank: 1)
!921 = distinct !{!921, !922, !923}
!922 = !DILocation(line: 320, column: 5, scope: !854)
!923 = !DILocation(line: 328, column: 5, scope: !854)
!924 = !DILocation(line: 329, column: 1, scope: !854, atomGroup: 11, atomRank: 1)
!925 = distinct !DISubprogram(name: "TexFile_UploadRange", scope: !62, file: !62, line: 332, type: !855, scopeLine: 332, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !926, keyInstructions: true)
!926 = !{!927, !928, !929, !930, !931, !932, !933}
!927 = !DILocalVariable(name: "file", arg: 1, scope: !925, file: !62, line: 332, type: !565)
!928 = !DILocalVariable(name: "first", arg: 2, scope: !925, file: !62, line: 332, type: !15)
!929 = !DILocalVariable(name: "count", arg: 3, scope: !925, file: !62, line: 332, type: !15)
!930 = !DILocalVariable(name: "tbp", arg: 4, scope: !925, file: !62, line: 332, type: !15)
!931 = !DILocalVariable(name: "cbp", arg: 5, scope: !925, file: !62, line: 332, type: !15)
!932 = !DILocalVariable(name: "i", scope: !925, file: !62, line: 333, type: !15)
!933 = !DILocalVariable(name: "e", scope: !925, file: !62, line: 334, type: !26)
!934 = !DILocation(line: 0, scope: !925)
!935 = !DILocation(line: 336, column: 32, scope: !936)
!936 = distinct !DILexicalBlock(scope: !925, file: !62, line: 336, column: 5)
!937 = !DILocation(line: 336, column: 24, scope: !936, atomGroup: 89, atomRank: 1)
!938 = !DILocation(line: 336, column: 5, scope: !925, atomGroup: 90, atomRank: 1)
!939 = !DILocation(line: 337, column: 15, scope: !940, atomGroup: 4, atomRank: 2)
!940 = distinct !DILexicalBlock(scope: !941, file: !62, line: 337, column: 13)
!941 = distinct !DILexicalBlock(scope: !936, file: !62, line: 336, column: 44)
!942 = !DILocation(line: 337, column: 24, scope: !940, atomGroup: 4, atomRank: 1)
!943 = !DILocation(line: 338, column: 24, scope: !944)
!944 = distinct !DILexicalBlock(scope: !940, file: !62, line: 337, column: 46)
!945 = !DILocation(line: 338, column: 18, scope: !944, atomGroup: 6, atomRank: 2)
!946 = !DILocation(line: 339, column: 21, scope: !947, atomGroup: 7, atomRank: 1)
!947 = distinct !DILexicalBlock(scope: !944, file: !62, line: 339, column: 17)
!948 = !DILocation(line: 340, column: 34, scope: !949)
!949 = distinct !DILexicalBlock(scope: !947, file: !62, line: 339, column: 27)
!950 = !DILocation(line: 0, scope: !621, inlinedAt: !951)
!951 = distinct !DILocation(line: 340, column: 17, scope: !949)
!952 = !DILocation(line: 263, column: 12, scope: !630, inlinedAt: !951)
!953 = !DILocation(line: 263, column: 19, scope: !630, inlinedAt: !951, atomGroup: 1, atomRank: 2)
!954 = !DILocation(line: 263, column: 19, scope: !630, inlinedAt: !951, atomGroup: 1, atomRank: 1)
!955 = !DILocation(line: 340, column: 40, scope: !949)
!956 = !DILocation(line: 340, column: 47, scope: !949)
!957 = !DILocation(line: 264, column: 36, scope: !634, inlinedAt: !951)
!958 = !DILocation(line: 264, column: 45, scope: !634, inlinedAt: !951)
!959 = !DILocation(line: 264, column: 63, scope: !634, inlinedAt: !951)
!960 = !DILocation(line: 264, column: 55, scope: !634, inlinedAt: !951)
!961 = !DILocation(line: 264, column: 70, scope: !634, inlinedAt: !951)
!962 = !DILocation(line: 264, column: 52, scope: !634, inlinedAt: !951, atomGroup: 2, atomRank: 2)
!963 = !DILocation(line: 264, column: 33, scope: !634, inlinedAt: !951, atomGroup: 2, atomRank: 1)
!964 = !DILocation(line: 265, column: 9, scope: !634, inlinedAt: !951)
!965 = !DILocation(line: 266, column: 23, scope: !634, inlinedAt: !951)
!966 = !DILocation(line: 266, column: 20, scope: !634, inlinedAt: !951)
!967 = !DILocation(line: 266, column: 31, scope: !634, inlinedAt: !951)
!968 = !DILocation(line: 266, column: 9, scope: !634, inlinedAt: !951)
!969 = !DILocation(line: 267, column: 5, scope: !634, inlinedAt: !951)
!970 = !DILocation(line: 342, column: 21, scope: !971, atomGroup: 8, atomRank: 1)
!971 = distinct !DILexicalBlock(scope: !944, file: !62, line: 342, column: 17)
!972 = !DILocation(line: 343, column: 32, scope: !973)
!973 = distinct !DILexicalBlock(scope: !971, file: !62, line: 342, column: 27)
!974 = !DILocation(line: 0, scope: !653, inlinedAt: !975)
!975 = distinct !DILocation(line: 343, column: 17, scope: !973)
!976 = !DILocation(line: 272, column: 12, scope: !659, inlinedAt: !975)
!977 = !DILocation(line: 272, column: 20, scope: !659, inlinedAt: !975, atomGroup: 1, atomRank: 2)
!978 = !DILocation(line: 272, column: 20, scope: !659, inlinedAt: !975, atomGroup: 1, atomRank: 1)
!979 = !DILocation(line: 343, column: 38, scope: !973)
!980 = !DILocation(line: 343, column: 45, scope: !973)
!981 = !DILocation(line: 273, column: 36, scope: !663, inlinedAt: !975)
!982 = !DILocation(line: 273, column: 45, scope: !663, inlinedAt: !975)
!983 = !DILocation(line: 273, column: 63, scope: !663, inlinedAt: !975)
!984 = !DILocation(line: 273, column: 55, scope: !663, inlinedAt: !975)
!985 = !DILocation(line: 273, column: 71, scope: !663, inlinedAt: !975)
!986 = !DILocation(line: 273, column: 52, scope: !663, inlinedAt: !975, atomGroup: 2, atomRank: 2)
!987 = !DILocation(line: 273, column: 33, scope: !663, inlinedAt: !975, atomGroup: 2, atomRank: 1)
!988 = !DILocation(line: 274, column: 9, scope: !663, inlinedAt: !975)
!989 = !DILocation(line: 275, column: 23, scope: !663, inlinedAt: !975)
!990 = !DILocation(line: 275, column: 20, scope: !663, inlinedAt: !975)
!991 = !DILocation(line: 275, column: 32, scope: !663, inlinedAt: !975)
!992 = !DILocation(line: 275, column: 9, scope: !663, inlinedAt: !975)
!993 = !DILocation(line: 276, column: 5, scope: !663, inlinedAt: !975)
!994 = !DILocation(line: 336, column: 40, scope: !936, atomGroup: 9, atomRank: 2)
!995 = !DILocation(line: 336, column: 24, scope: !936, atomGroup: 2, atomRank: 1)
!996 = !DILocation(line: 336, column: 5, scope: !925, atomGroup: 3, atomRank: 1)
!997 = distinct !{!997, !998, !999}
!998 = !DILocation(line: 336, column: 5, scope: !925)
!999 = !DILocation(line: 346, column: 5, scope: !925)
!1000 = !DILocation(line: 347, column: 1, scope: !925, atomGroup: 11, atomRank: 1)
!1001 = distinct !DISubprogram(name: "TexFile_UploadAll", scope: !62, file: !62, line: 350, type: !678, scopeLine: 350, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1002, keyInstructions: true)
!1002 = !{!1003, !1004, !1005, !1006, !1007}
!1003 = !DILocalVariable(name: "file", arg: 1, scope: !1001, file: !62, line: 350, type: !565)
!1004 = !DILocalVariable(name: "tbp", arg: 2, scope: !1001, file: !62, line: 350, type: !15)
!1005 = !DILocalVariable(name: "cbp", arg: 3, scope: !1001, file: !62, line: 350, type: !15)
!1006 = !DILocalVariable(name: "i", scope: !1001, file: !62, line: 351, type: !3)
!1007 = !DILocalVariable(name: "e", scope: !1001, file: !62, line: 352, type: !26)
!1008 = !DILocation(line: 0, scope: !1001)
!1009 = !DILocation(line: 354, column: 27, scope: !1010)
!1010 = distinct !DILexicalBlock(scope: !1001, file: !62, line: 354, column: 5)
!1011 = !DILocation(line: 354, column: 19, scope: !1010, atomGroup: 91, atomRank: 1)
!1012 = !DILocation(line: 354, column: 5, scope: !1001, atomGroup: 92, atomRank: 1)
!1013 = !DILocation(line: 355, column: 20, scope: !1014)
!1014 = distinct !DILexicalBlock(scope: !1010, file: !62, line: 354, column: 39)
!1015 = !DILocation(line: 355, column: 14, scope: !1014, atomGroup: 4, atomRank: 2)
!1016 = !DILocation(line: 356, column: 16, scope: !1017)
!1017 = distinct !DILexicalBlock(scope: !1014, file: !62, line: 356, column: 13)
!1018 = !DILocation(line: 356, column: 24, scope: !1017, atomGroup: 5, atomRank: 2)
!1019 = !DILocation(line: 356, column: 24, scope: !1017, atomGroup: 5, atomRank: 1)
!1020 = !DILocation(line: 357, column: 30, scope: !1021)
!1021 = distinct !DILexicalBlock(scope: !1017, file: !62, line: 356, column: 30)
!1022 = !DILocation(line: 0, scope: !621, inlinedAt: !1023)
!1023 = distinct !DILocation(line: 357, column: 13, scope: !1021)
!1024 = !DILocation(line: 263, column: 12, scope: !630, inlinedAt: !1023)
!1025 = !DILocation(line: 263, column: 19, scope: !630, inlinedAt: !1023, atomGroup: 1, atomRank: 2)
!1026 = !DILocation(line: 263, column: 19, scope: !630, inlinedAt: !1023, atomGroup: 1, atomRank: 1)
!1027 = !DILocation(line: 357, column: 36, scope: !1021)
!1028 = !DILocation(line: 357, column: 43, scope: !1021)
!1029 = !DILocation(line: 264, column: 36, scope: !634, inlinedAt: !1023)
!1030 = !DILocation(line: 264, column: 45, scope: !634, inlinedAt: !1023)
!1031 = !DILocation(line: 264, column: 63, scope: !634, inlinedAt: !1023)
!1032 = !DILocation(line: 264, column: 55, scope: !634, inlinedAt: !1023)
!1033 = !DILocation(line: 264, column: 70, scope: !634, inlinedAt: !1023)
!1034 = !DILocation(line: 264, column: 52, scope: !634, inlinedAt: !1023, atomGroup: 2, atomRank: 2)
!1035 = !DILocation(line: 264, column: 33, scope: !634, inlinedAt: !1023, atomGroup: 2, atomRank: 1)
!1036 = !DILocation(line: 265, column: 9, scope: !634, inlinedAt: !1023)
!1037 = !DILocation(line: 266, column: 23, scope: !634, inlinedAt: !1023)
!1038 = !DILocation(line: 266, column: 20, scope: !634, inlinedAt: !1023)
!1039 = !DILocation(line: 266, column: 31, scope: !634, inlinedAt: !1023)
!1040 = !DILocation(line: 266, column: 9, scope: !634, inlinedAt: !1023)
!1041 = !DILocation(line: 267, column: 5, scope: !634, inlinedAt: !1023)
!1042 = !DILocation(line: 359, column: 16, scope: !1043)
!1043 = distinct !DILexicalBlock(scope: !1014, file: !62, line: 359, column: 13)
!1044 = !DILocation(line: 359, column: 25, scope: !1043, atomGroup: 6, atomRank: 2)
!1045 = !DILocation(line: 359, column: 25, scope: !1043, atomGroup: 6, atomRank: 1)
!1046 = !DILocation(line: 360, column: 28, scope: !1047)
!1047 = distinct !DILexicalBlock(scope: !1043, file: !62, line: 359, column: 31)
!1048 = !DILocation(line: 0, scope: !653, inlinedAt: !1049)
!1049 = distinct !DILocation(line: 360, column: 13, scope: !1047)
!1050 = !DILocation(line: 272, column: 12, scope: !659, inlinedAt: !1049)
!1051 = !DILocation(line: 272, column: 20, scope: !659, inlinedAt: !1049, atomGroup: 1, atomRank: 2)
!1052 = !DILocation(line: 272, column: 20, scope: !659, inlinedAt: !1049, atomGroup: 1, atomRank: 1)
!1053 = !DILocation(line: 360, column: 34, scope: !1047)
!1054 = !DILocation(line: 360, column: 41, scope: !1047)
!1055 = !DILocation(line: 273, column: 36, scope: !663, inlinedAt: !1049)
!1056 = !DILocation(line: 273, column: 45, scope: !663, inlinedAt: !1049)
!1057 = !DILocation(line: 273, column: 63, scope: !663, inlinedAt: !1049)
!1058 = !DILocation(line: 273, column: 55, scope: !663, inlinedAt: !1049)
!1059 = !DILocation(line: 273, column: 71, scope: !663, inlinedAt: !1049)
!1060 = !DILocation(line: 273, column: 52, scope: !663, inlinedAt: !1049, atomGroup: 2, atomRank: 2)
!1061 = !DILocation(line: 273, column: 33, scope: !663, inlinedAt: !1049, atomGroup: 2, atomRank: 1)
!1062 = !DILocation(line: 274, column: 9, scope: !663, inlinedAt: !1049)
!1063 = !DILocation(line: 275, column: 23, scope: !663, inlinedAt: !1049)
!1064 = !DILocation(line: 275, column: 20, scope: !663, inlinedAt: !1049)
!1065 = !DILocation(line: 275, column: 32, scope: !663, inlinedAt: !1049)
!1066 = !DILocation(line: 275, column: 9, scope: !663, inlinedAt: !1049)
!1067 = !DILocation(line: 276, column: 5, scope: !663, inlinedAt: !1049)
!1068 = !DILocation(line: 354, column: 35, scope: !1010, atomGroup: 7, atomRank: 2)
!1069 = !DILocation(line: 354, column: 19, scope: !1010, atomGroup: 2, atomRank: 1)
!1070 = !DILocation(line: 354, column: 5, scope: !1001, atomGroup: 3, atomRank: 1)
!1071 = distinct !{!1071, !1072, !1073}
!1072 = !DILocation(line: 354, column: 5, scope: !1001)
!1073 = !DILocation(line: 362, column: 5, scope: !1001)
!1074 = !DILocation(line: 363, column: 1, scope: !1001, atomGroup: 9, atomRank: 1)
!1075 = distinct !DISubprogram(name: "TexFile_UploadAt", scope: !62, file: !62, line: 366, type: !743, scopeLine: 366, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1076, keyInstructions: true)
!1076 = !{!1077, !1078, !1079, !1080, !1081}
!1077 = !DILocalVariable(name: "file", arg: 1, scope: !1075, file: !62, line: 366, type: !565)
!1078 = !DILocalVariable(name: "index", arg: 2, scope: !1075, file: !62, line: 366, type: !15)
!1079 = !DILocalVariable(name: "tbp", arg: 3, scope: !1075, file: !62, line: 366, type: !15)
!1080 = !DILocalVariable(name: "cbp", arg: 4, scope: !1075, file: !62, line: 366, type: !15)
!1081 = !DILocalVariable(name: "e", scope: !1075, file: !62, line: 367, type: !26)
!1082 = !DILocation(line: 0, scope: !1075)
!1083 = !DILocation(line: 367, column: 42, scope: !1075)
!1084 = !DILocation(line: 367, column: 36, scope: !1075, atomGroup: 1, atomRank: 2)
!1085 = !DILocation(line: 369, column: 12, scope: !1086)
!1086 = distinct !DILexicalBlock(scope: !1075, file: !62, line: 369, column: 9)
!1087 = !DILocation(line: 369, column: 20, scope: !1086, atomGroup: 2, atomRank: 2)
!1088 = !DILocation(line: 369, column: 20, scope: !1086, atomGroup: 2, atomRank: 1)
!1089 = !DILocation(line: 370, column: 26, scope: !1090)
!1090 = distinct !DILexicalBlock(scope: !1086, file: !62, line: 369, column: 26)
!1091 = !DILocation(line: 0, scope: !621, inlinedAt: !1092)
!1092 = distinct !DILocation(line: 370, column: 9, scope: !1090)
!1093 = !DILocation(line: 263, column: 12, scope: !630, inlinedAt: !1092)
!1094 = !DILocation(line: 263, column: 19, scope: !630, inlinedAt: !1092, atomGroup: 1, atomRank: 2)
!1095 = !DILocation(line: 263, column: 19, scope: !630, inlinedAt: !1092, atomGroup: 1, atomRank: 1)
!1096 = !DILocation(line: 370, column: 32, scope: !1090)
!1097 = !DILocation(line: 370, column: 39, scope: !1090)
!1098 = !DILocation(line: 264, column: 36, scope: !634, inlinedAt: !1092)
!1099 = !DILocation(line: 264, column: 45, scope: !634, inlinedAt: !1092)
!1100 = !DILocation(line: 264, column: 63, scope: !634, inlinedAt: !1092)
!1101 = !DILocation(line: 264, column: 55, scope: !634, inlinedAt: !1092)
!1102 = !DILocation(line: 264, column: 70, scope: !634, inlinedAt: !1092)
!1103 = !DILocation(line: 264, column: 52, scope: !634, inlinedAt: !1092, atomGroup: 2, atomRank: 2)
!1104 = !DILocation(line: 264, column: 33, scope: !634, inlinedAt: !1092, atomGroup: 2, atomRank: 1)
!1105 = !DILocation(line: 265, column: 9, scope: !634, inlinedAt: !1092)
!1106 = !DILocation(line: 266, column: 23, scope: !634, inlinedAt: !1092)
!1107 = !DILocation(line: 266, column: 20, scope: !634, inlinedAt: !1092)
!1108 = !DILocation(line: 266, column: 31, scope: !634, inlinedAt: !1092)
!1109 = !DILocation(line: 266, column: 9, scope: !634, inlinedAt: !1092)
!1110 = !DILocation(line: 267, column: 5, scope: !634, inlinedAt: !1092)
!1111 = !DILocation(line: 372, column: 12, scope: !1112)
!1112 = distinct !DILexicalBlock(scope: !1075, file: !62, line: 372, column: 9)
!1113 = !DILocation(line: 372, column: 21, scope: !1112, atomGroup: 3, atomRank: 2)
!1114 = !DILocation(line: 372, column: 21, scope: !1112, atomGroup: 3, atomRank: 1)
!1115 = !DILocation(line: 373, column: 24, scope: !1116)
!1116 = distinct !DILexicalBlock(scope: !1112, file: !62, line: 372, column: 27)
!1117 = !DILocation(line: 0, scope: !653, inlinedAt: !1118)
!1118 = distinct !DILocation(line: 373, column: 9, scope: !1116)
!1119 = !DILocation(line: 272, column: 12, scope: !659, inlinedAt: !1118)
!1120 = !DILocation(line: 272, column: 20, scope: !659, inlinedAt: !1118, atomGroup: 1, atomRank: 2)
!1121 = !DILocation(line: 272, column: 20, scope: !659, inlinedAt: !1118, atomGroup: 1, atomRank: 1)
!1122 = !DILocation(line: 373, column: 30, scope: !1116)
!1123 = !DILocation(line: 373, column: 37, scope: !1116)
!1124 = !DILocation(line: 273, column: 36, scope: !663, inlinedAt: !1118)
!1125 = !DILocation(line: 273, column: 45, scope: !663, inlinedAt: !1118)
!1126 = !DILocation(line: 273, column: 63, scope: !663, inlinedAt: !1118)
!1127 = !DILocation(line: 273, column: 55, scope: !663, inlinedAt: !1118)
!1128 = !DILocation(line: 273, column: 71, scope: !663, inlinedAt: !1118)
!1129 = !DILocation(line: 273, column: 52, scope: !663, inlinedAt: !1118, atomGroup: 2, atomRank: 2)
!1130 = !DILocation(line: 273, column: 33, scope: !663, inlinedAt: !1118, atomGroup: 2, atomRank: 1)
!1131 = !DILocation(line: 274, column: 9, scope: !663, inlinedAt: !1118)
!1132 = !DILocation(line: 275, column: 23, scope: !663, inlinedAt: !1118)
!1133 = !DILocation(line: 275, column: 20, scope: !663, inlinedAt: !1118)
!1134 = !DILocation(line: 275, column: 32, scope: !663, inlinedAt: !1118)
!1135 = !DILocation(line: 275, column: 9, scope: !663, inlinedAt: !1118)
!1136 = !DILocation(line: 276, column: 5, scope: !663, inlinedAt: !1118)
!1137 = !DILocation(line: 375, column: 1, scope: !1075, atomGroup: 4, atomRank: 1)
!1138 = distinct !DISubprogram(name: "GfxClut_InitPacket", scope: !62, file: !62, line: 379, type: !1139, scopeLine: 379, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1163, keyInstructions: true)
!1139 = !DISubroutineType(types: !1140)
!1140 = !{null, !1141, !1157}
!1141 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1142, size: 64)
!1142 = !DIDerivedType(tag: DW_TAG_typedef, name: "GfxClutWork", file: !1143, line: 54, baseType: !1144)
!1143 = !DIFile(filename: "include/sys/gfxm_b.h", directory: "/src")
!1144 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "GfxClutWork", file: !1143, line: 47, size: 9728, elements: !1145)
!1145 = !{!1146, !1150, !1151, !1155, !1156, !1159}
!1146 = !DIDerivedType(tag: DW_TAG_member, name: "packet", scope: !1144, file: !1143, line: 48, baseType: !1147, size: 9344)
!1147 = !DICompositeType(tag: DW_TAG_array_type, baseType: !42, size: 9344, elements: !1148)
!1148 = !{!1149}
!1149 = !DISubrange(count: 1168)
!1150 = !DIDerivedType(tag: DW_TAG_member, name: "clut", scope: !1144, file: !1143, line: 49, baseType: !52, size: 32, offset: 9344)
!1151 = !DIDerivedType(tag: DW_TAG_member, name: "ref", scope: !1144, file: !1143, line: 50, baseType: !1152, size: 128, offset: 9376)
!1152 = !DICompositeType(tag: DW_TAG_array_type, baseType: !3, size: 128, elements: !1153)
!1153 = !{!1154}
!1154 = !DISubrange(count: 4)
!1155 = !DIDerivedType(tag: DW_TAG_member, name: "end", scope: !1144, file: !1143, line: 51, baseType: !1152, size: 128, offset: 9504)
!1156 = !DIDerivedType(tag: DW_TAG_member, name: "cbp", scope: !1144, file: !1143, line: 52, baseType: !1157, size: 16, offset: 9632)
!1157 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !4, line: 16, baseType: !1158)
!1158 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!1159 = !DIDerivedType(tag: DW_TAG_member, name: "unk4B6", scope: !1144, file: !1143, line: 53, baseType: !1160, size: 80, offset: 9648)
!1160 = !DICompositeType(tag: DW_TAG_array_type, baseType: !42, size: 80, elements: !1161)
!1161 = !{!1162}
!1162 = !DISubrange(count: 10)
!1163 = !{!1164, !1165, !1166, !1167, !1168}
!1164 = !DILocalVariable(name: "work", arg: 1, scope: !1138, file: !62, line: 379, type: !1141)
!1165 = !DILocalVariable(name: "cbp", arg: 2, scope: !1138, file: !62, line: 379, type: !1157)
!1166 = !DILocalVariable(name: "w", scope: !1138, file: !62, line: 380, type: !24)
!1167 = !DILocalVariable(name: "blt", scope: !1138, file: !62, line: 381, type: !12)
!1168 = !DILocalVariable(name: "endTag", scope: !1138, file: !62, line: 382, type: !3)
!1169 = !DILocation(line: 0, scope: !1138)
!1170 = !DILocation(line: 380, column: 30, scope: !1138, atomGroup: 1, atomRank: 2)
!1171 = !DILocation(line: 385, column: 11, scope: !1138)
!1172 = !DILocation(line: 385, column: 15, scope: !1138, atomGroup: 4, atomRank: 1)
!1173 = !DILocation(line: 386, column: 10, scope: !1138, atomGroup: 5, atomRank: 1)
!1174 = !DILocation(line: 387, column: 5, scope: !1138)
!1175 = !DILocation(line: 387, column: 10, scope: !1138, atomGroup: 6, atomRank: 1)
!1176 = !DILocation(line: 388, column: 5, scope: !1138)
!1177 = !DILocation(line: 388, column: 10, scope: !1138, atomGroup: 7, atomRank: 1)
!1178 = !DILocation(line: 389, column: 5, scope: !1138)
!1179 = !DILocation(line: 389, column: 10, scope: !1138, atomGroup: 8, atomRank: 1)
!1180 = !DILocation(line: 390, column: 5, scope: !1138)
!1181 = !DILocation(line: 390, column: 10, scope: !1138, atomGroup: 9, atomRank: 1)
!1182 = !DILocation(line: 391, column: 5, scope: !1138)
!1183 = !DILocation(line: 391, column: 10, scope: !1138, atomGroup: 10, atomRank: 1)
!1184 = !DILocation(line: 392, column: 5, scope: !1138)
!1185 = !DILocation(line: 392, column: 10, scope: !1138, atomGroup: 11, atomRank: 1)
!1186 = !DILocation(line: 393, column: 5, scope: !1138)
!1187 = !DILocation(line: 393, column: 10, scope: !1138, atomGroup: 12, atomRank: 1)
!1188 = !DILocation(line: 394, column: 5, scope: !1138)
!1189 = !DILocation(line: 394, column: 10, scope: !1138, atomGroup: 13, atomRank: 1)
!1190 = !DILocation(line: 395, column: 12, scope: !1138, atomGroup: 14, atomRank: 2)
!1191 = !DILocation(line: 395, column: 5, scope: !1138)
!1192 = !DILocation(line: 395, column: 10, scope: !1138, atomGroup: 14, atomRank: 1)
!1193 = !DILocation(line: 396, column: 5, scope: !1138)
!1194 = !DILocation(line: 396, column: 11, scope: !1138, atomGroup: 15, atomRank: 1)
!1195 = !DILocation(line: 397, column: 5, scope: !1138)
!1196 = !DILocation(line: 397, column: 11, scope: !1138, atomGroup: 16, atomRank: 1)
!1197 = !DILocation(line: 398, column: 5, scope: !1138)
!1198 = !DILocation(line: 398, column: 11, scope: !1138, atomGroup: 17, atomRank: 1)
!1199 = !DILocation(line: 399, column: 5, scope: !1138)
!1200 = !DILocation(line: 399, column: 11, scope: !1138, atomGroup: 18, atomRank: 1)
!1201 = !DILocation(line: 400, column: 5, scope: !1138)
!1202 = !DILocation(line: 400, column: 11, scope: !1138, atomGroup: 19, atomRank: 1)
!1203 = !DILocation(line: 401, column: 5, scope: !1138)
!1204 = !DILocation(line: 401, column: 11, scope: !1138, atomGroup: 20, atomRank: 1)
!1205 = !DILocation(line: 402, column: 5, scope: !1138)
!1206 = !DILocation(line: 402, column: 11, scope: !1138, atomGroup: 21, atomRank: 1)
!1207 = !DILocation(line: 403, column: 5, scope: !1138)
!1208 = !DILocation(line: 403, column: 11, scope: !1138, atomGroup: 22, atomRank: 1)
!1209 = !DILocation(line: 404, column: 5, scope: !1138)
!1210 = !DILocation(line: 404, column: 11, scope: !1138, atomGroup: 23, atomRank: 1)
!1211 = !DILocation(line: 405, column: 5, scope: !1138)
!1212 = !DILocation(line: 405, column: 11, scope: !1138, atomGroup: 24, atomRank: 1)
!1213 = !DILocation(line: 406, column: 5, scope: !1138)
!1214 = !DILocation(line: 406, column: 11, scope: !1138, atomGroup: 25, atomRank: 1)
!1215 = !DILocation(line: 407, column: 5, scope: !1138)
!1216 = !DILocation(line: 407, column: 11, scope: !1138, atomGroup: 26, atomRank: 1)
!1217 = !DILocation(line: 408, column: 5, scope: !1138)
!1218 = !DILocation(line: 408, column: 11, scope: !1138, atomGroup: 27, atomRank: 1)
!1219 = !DILocation(line: 409, column: 5, scope: !1138)
!1220 = !DILocation(line: 409, column: 11, scope: !1138, atomGroup: 28, atomRank: 1)
!1221 = !DILocation(line: 410, column: 5, scope: !1138)
!1222 = !DILocation(line: 410, column: 11, scope: !1138, atomGroup: 29, atomRank: 1)
!1223 = !DILocation(line: 411, column: 5, scope: !1138)
!1224 = !DILocation(line: 411, column: 11, scope: !1138, atomGroup: 30, atomRank: 1)
!1225 = !DILocation(line: 412, column: 5, scope: !1138)
!1226 = !DILocation(line: 412, column: 11, scope: !1138, atomGroup: 31, atomRank: 1)
!1227 = !DILocation(line: 413, column: 5, scope: !1138)
!1228 = !DILocation(line: 413, column: 11, scope: !1138, atomGroup: 32, atomRank: 1)
!1229 = !DILocation(line: 414, column: 5, scope: !1138)
!1230 = !DILocation(line: 414, column: 18, scope: !1138, atomGroup: 33, atomRank: 1)
!1231 = !DILocation(line: 415, column: 5, scope: !1138)
!1232 = !DILocation(line: 415, column: 18, scope: !1138, atomGroup: 34, atomRank: 1)
!1233 = !DILocation(line: 416, column: 5, scope: !1138)
!1234 = !DILocation(line: 416, column: 18, scope: !1138, atomGroup: 35, atomRank: 1)
!1235 = !DILocation(line: 417, column: 5, scope: !1138)
!1236 = !DILocation(line: 417, column: 18, scope: !1138, atomGroup: 36, atomRank: 1)
!1237 = !DILocation(line: 418, column: 5, scope: !1138)
!1238 = !DILocation(line: 418, column: 18, scope: !1138, atomGroup: 37, atomRank: 1)
!1239 = !DILocation(line: 419, column: 5, scope: !1138)
!1240 = !DILocation(line: 419, column: 18, scope: !1138, atomGroup: 38, atomRank: 1)
!1241 = !DILocation(line: 420, column: 41, scope: !1138, atomGroup: 39, atomRank: 2)
!1242 = !DILocation(line: 420, column: 11, scope: !1138)
!1243 = !DILocation(line: 420, column: 16, scope: !1138, atomGroup: 39, atomRank: 1)
!1244 = !DILocation(line: 421, column: 5, scope: !1138)
!1245 = !DILocation(line: 421, column: 18, scope: !1138, atomGroup: 40, atomRank: 1)
!1246 = !DILocation(line: 422, column: 5, scope: !1138)
!1247 = !DILocation(line: 422, column: 18, scope: !1138, atomGroup: 41, atomRank: 1)
!1248 = !DILocation(line: 423, column: 20, scope: !1138, atomGroup: 42, atomRank: 2)
!1249 = !DILocation(line: 423, column: 11, scope: !1138)
!1250 = !DILocation(line: 423, column: 5, scope: !1138)
!1251 = !DILocation(line: 423, column: 18, scope: !1138, atomGroup: 42, atomRank: 1)
!1252 = !DILocation(line: 424, column: 5, scope: !1138)
!1253 = !DILocation(line: 424, column: 18, scope: !1138, atomGroup: 43, atomRank: 1)
!1254 = !DILocation(line: 425, column: 5, scope: !1138)
!1255 = !DILocation(line: 425, column: 18, scope: !1138, atomGroup: 44, atomRank: 1)
!1256 = !DILocation(line: 426, column: 11, scope: !1138)
!1257 = !DILocation(line: 426, column: 18, scope: !1138, atomGroup: 45, atomRank: 1)
!1258 = !DILocation(line: 427, column: 5, scope: !1138)
!1259 = !DILocation(line: 427, column: 18, scope: !1138, atomGroup: 46, atomRank: 1)
!1260 = !DILocation(line: 428, column: 5, scope: !1138)
!1261 = !DILocation(line: 428, column: 18, scope: !1138, atomGroup: 47, atomRank: 1)
!1262 = !DILocation(line: 429, column: 5, scope: !1138)
!1263 = !DILocation(line: 429, column: 18, scope: !1138, atomGroup: 48, atomRank: 1)
!1264 = !DILocation(line: 430, column: 18, scope: !1138, atomGroup: 49, atomRank: 1)
!1265 = !DILocation(line: 431, column: 1, scope: !1138, atomGroup: 50, atomRank: 1)
