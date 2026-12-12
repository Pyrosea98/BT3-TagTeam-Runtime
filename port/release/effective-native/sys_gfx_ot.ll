; ModuleID = '/src/port/build/gen/src/src/sys/gfx_ot.c'
source_filename = "/src/port/build/gen/src/src/sys/gfx_ot.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.Gfx = type { %struct.sceGsDBuff, i32, i32, [24 x i8] }
%struct.sceGsDBuff = type { [2 x %struct.sceGsDispEnv], [2 x i64], %struct.sceGsDrawEnv1, %struct.sceGsClear, [2 x i64], %struct.sceGsDrawEnv1, %struct.sceGsClear }
%struct.sceGsDispEnv = type { i64, i64, i64, i64, i64 }
%struct.sceGsDrawEnv1 = type { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }
%struct.sceGsClear = type { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }
%struct.OtEntry = type { i32, i32 }

@gOt = external local_unnamed_addr global i32, align 4
@gOtFirst = external local_unnamed_addr global i32, align 4
@gOtCur = external local_unnamed_addr global i32, align 4
@gOtZ = external local_unnamed_addr global i32, align 4
@gOtLast = external local_unnamed_addr global i32, align 4
@gOtHead = external local_unnamed_addr global i32, align 4
@gOtTail = external local_unnamed_addr global i32, align 4
@gGfx = external local_unnamed_addr global %struct.Gfx, align 8
@gBtlCamView = external local_unnamed_addr global i32, align 4
@__const.Ot_AddRestoreEnv.pkt = private unnamed_addr constant [36 x i32] [i32 268435464, i32 0, i32 268435456, i32 1342177288, i32 32775, i32 268435456, i32 14, i32 0, i32 68, i32 0, i32 66, i32 0, i32 68, i32 0, i32 67, i32 0, i32 822083808, i32 1, i32 78, i32 0, i32 458752, i32 0, i32 71, i32 0, i32 0, i32 0, i32 20, i32 0, i32 1, i32 0, i32 70, i32 0, i32 5, i32 0, i32 8, i32 0], align 16

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Ot_Init() local_unnamed_addr #0 !dbg !46 {
  %1 = tail call ptr @Heap_Alloc(i32 noundef 72, i32 noundef 32, i32 noundef 0, i32 noundef 2) #14, !dbg !57
  %2 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !58
  store ptr addrspace(271) %2, ptr @gOt, align 4, !dbg !59
  %3 = tail call ptr @memset(ptr noundef %1, i32 noundef 0, i32 noundef 72) #14, !dbg !60
    #dbg_value(i32 430079, !61, !DIExpression(), !66)
    #dbg_value(i32 430080, !61, !DIExpression(), !66)
    #dbg_value(i32 430080, !61, !DIExpression(), !66)
  %4 = load ptr addrspace(271), ptr @gOt, align 4, !dbg !68
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 64, !dbg !69
  store i32 430080, ptr addrspace(271) %5, align 8, !dbg !70
  %6 = load ptr addrspace(271), ptr @gOt, align 4, !dbg !71
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 64, !dbg !72
  %8 = load i32, ptr addrspace(271) %7, align 8, !dbg !73
  %9 = add nsw i32 %8, 40960, !dbg !74
  store i32 %9, ptr addrspace(271) %7, align 8, !dbg !75
  %10 = load ptr addrspace(271), ptr @gOt, align 4, !dbg !76
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 64, !dbg !77
  %12 = load i32, ptr addrspace(271) %11, align 8, !dbg !77
  %13 = add i32 %12, 65568, !dbg !78
    #dbg_value(i32 %13, !61, !DIExpression(), !79)
  %14 = and i32 %13, 63, !dbg !81
  %15 = icmp eq i32 %14, 0, !dbg !83
  br i1 %15, label %20, label %16, !dbg !84

16:                                               ; preds = %0
  %17 = sdiv i32 %13, 64, !dbg !85
  %18 = shl nsw i32 %17, 6, !dbg !87
  %19 = add nsw i32 %18, 64, !dbg !88
    #dbg_value(i32 %19, !61, !DIExpression(), !79)
  br label %20, !dbg !89

20:                                               ; preds = %0, %16
  %21 = phi i32 [ %19, %16 ], [ %13, %0 ]
    #dbg_value(i32 %21, !61, !DIExpression(), !79)
    #dbg_value(i32 %21, !53, !DIExpression(), !90)
  %22 = tail call ptr @Heap_Alloc(i32 noundef %21, i32 noundef 32, i32 noundef 0, i32 noundef 2) #14, !dbg !91
    #dbg_value(ptr addrspace(271) poison, !51, !DIExpression(), !92)
  %23 = tail call ptr @memset(ptr noundef %22, i32 noundef 0, i32 noundef 4) #14, !dbg !93
  %24 = load ptr addrspace(271), ptr @gOt, align 4, !dbg !94
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 64, !dbg !95
  %26 = load i32, ptr addrspace(271) %25, align 8, !dbg !95
    #dbg_value(ptr %22, !96, !DIExpression(), !103)
    #dbg_value(i32 %26, !102, !DIExpression(), !103)
  %27 = addrspacecast ptr %22 to ptr addrspace(271), !dbg !105
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 56, !dbg !106
  store ptr addrspace(271) %27, ptr addrspace(271) %28, align 8, !dbg !107
  %29 = getelementptr inbounds i8, ptr addrspace(271) %27, i32 %26, !dbg !108
  %30 = load ptr addrspace(271), ptr @gOt, align 4, !dbg !109
  store ptr addrspace(271) %29, ptr addrspace(271) %30, align 8, !dbg !110
  %31 = load ptr addrspace(271), ptr @gOt, align 4, !dbg !111
  %32 = load ptr addrspace(271), ptr addrspace(271) %31, align 8, !dbg !111
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 16, !dbg !112
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 4, !dbg !113
  store ptr addrspace(271) %33, ptr addrspace(271) %34, align 4, !dbg !114
  %35 = load ptr addrspace(271), ptr @gOt, align 4, !dbg !115
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 4, !dbg !115
  %37 = load ptr addrspace(271), ptr addrspace(271) %36, align 4, !dbg !115
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 65536, !dbg !116
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 8, !dbg !117
  store ptr addrspace(271) %38, ptr addrspace(271) %39, align 8, !dbg !118
  %40 = load ptr addrspace(271), ptr @gOt, align 4, !dbg !119
  %41 = load ptr addrspace(271), ptr addrspace(271) %40, align 8, !dbg !120
  store ptr addrspace(271) %41, ptr @gOtFirst, align 4, !dbg !121
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 4, !dbg !122
  %43 = load ptr addrspace(271), ptr addrspace(271) %42, align 4, !dbg !123
  store ptr addrspace(271) %43, ptr @gOtZ, align 4, !dbg !124
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 8, !dbg !125
  %45 = load ptr addrspace(271), ptr addrspace(271) %44, align 8, !dbg !126
  store ptr addrspace(271) %45, ptr @gOtLast, align 4, !dbg !127
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 56, !dbg !128
  %47 = load ptr addrspace(271), ptr addrspace(271) %46, align 8, !dbg !131
  store ptr addrspace(271) %47, ptr @gOtCur, align 4, !dbg !132
  tail call void @Ot_InitLayers() #15, !dbg !133
  %48 = load ptr addrspace(271), ptr @gOtFirst, align 4, !dbg !134
  %49 = addrspacecast ptr addrspace(271) %48 to ptr, !dbg !134
    #dbg_value(i32 8196, !135, !DIExpression(), !145)
    #dbg_value(ptr addrspace(271) poison, !142, !DIExpression(), !145)
    #dbg_value(i32 0, !144, !DIExpression(), !145)
    #dbg_value(ptr %49, !141, !DIExpression(), !145)
  %50 = getelementptr inbounds nuw i8, ptr %49, i64 4, !dbg !147
  %51 = addrspacecast ptr %50 to ptr addrspace(271), !dbg !148
    #dbg_value(ptr addrspace(271) %51, !142, !DIExpression(), !145)
  br label %52, !dbg !149

52:                                               ; preds = %52, %20
  %53 = phi i32 [ 0, %20 ], [ %73, %52 ]
  %54 = phi ptr addrspace(271) [ %51, %20 ], [ %74, %52 ]
  %55 = phi ptr [ %49, %20 ], [ %72, %52 ]
    #dbg_value(i32 %53, !144, !DIExpression(), !145)
    #dbg_value(ptr addrspace(271) %54, !142, !DIExpression(), !145)
    #dbg_value(ptr %55, !141, !DIExpression(), !145)
  %56 = load ptr addrspace(271), ptr %55, align 4, !dbg !150
  store ptr addrspace(271) %56, ptr addrspace(271) %54, align 4, !dbg !153
  %57 = getelementptr inbounds nuw i8, ptr %55, i64 8, !dbg !154
    #dbg_value(ptr %57, !141, !DIExpression(), !145)
    #dbg_value(i32 %53, !144, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !145)
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %54, i32 8, !dbg !155
    #dbg_value(ptr addrspace(271) %58, !142, !DIExpression(), !145)
  %59 = load ptr addrspace(271), ptr %57, align 4, !dbg !156
  store ptr addrspace(271) %59, ptr addrspace(271) %58, align 4, !dbg !157
  %60 = getelementptr inbounds nuw i8, ptr %55, i64 16, !dbg !158
    #dbg_value(ptr %60, !141, !DIExpression(), !145)
    #dbg_value(i32 %53, !144, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !145)
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %54, i32 16, !dbg !159
    #dbg_value(ptr addrspace(271) %61, !142, !DIExpression(), !145)
  %62 = load ptr addrspace(271), ptr %60, align 4, !dbg !160
  store ptr addrspace(271) %62, ptr addrspace(271) %61, align 4, !dbg !161
  %63 = getelementptr inbounds nuw i8, ptr %55, i64 24, !dbg !162
    #dbg_value(ptr %63, !141, !DIExpression(), !145)
    #dbg_value(i32 %53, !144, !DIExpression(DW_OP_plus_uconst, 3, DW_OP_stack_value), !145)
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %54, i32 24, !dbg !163
    #dbg_value(ptr addrspace(271) %64, !142, !DIExpression(), !145)
  %65 = load ptr addrspace(271), ptr %63, align 4, !dbg !164
  store ptr addrspace(271) %65, ptr addrspace(271) %64, align 4, !dbg !165
  %66 = getelementptr inbounds nuw i8, ptr %55, i64 32, !dbg !166
    #dbg_value(ptr %66, !141, !DIExpression(), !145)
    #dbg_value(i32 %53, !144, !DIExpression(DW_OP_plus_uconst, 4, DW_OP_stack_value), !145)
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %54, i32 32, !dbg !167
    #dbg_value(ptr addrspace(271) %67, !142, !DIExpression(), !145)
  %68 = load ptr addrspace(271), ptr %66, align 4, !dbg !168
  store ptr addrspace(271) %68, ptr addrspace(271) %67, align 4, !dbg !169
  %69 = getelementptr inbounds nuw i8, ptr %55, i64 40, !dbg !170
    #dbg_value(ptr %69, !141, !DIExpression(), !145)
    #dbg_value(i32 %53, !144, !DIExpression(DW_OP_plus_uconst, 5, DW_OP_stack_value), !145)
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %54, i32 40, !dbg !171
    #dbg_value(ptr addrspace(271) %70, !142, !DIExpression(), !145)
  %71 = load ptr addrspace(271), ptr %69, align 4, !dbg !172
  store ptr addrspace(271) %71, ptr addrspace(271) %70, align 4, !dbg !173
  %72 = getelementptr inbounds nuw i8, ptr %55, i64 48, !dbg !174
    #dbg_value(ptr %72, !141, !DIExpression(), !145)
  %73 = add nuw nsw i32 %53, 6, !dbg !175
    #dbg_value(i32 %73, !144, !DIExpression(), !145)
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %54, i32 48, !dbg !176
    #dbg_value(ptr addrspace(271) %74, !142, !DIExpression(), !145)
  %75 = icmp eq i32 %73, 8196, !dbg !177
  br i1 %75, label %76, label %52, !dbg !178, !llvm.loop !179

76:                                               ; preds = %52
  ret void, !dbg !181
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !182 dso_local ptr @Heap_Alloc(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !186 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local i32 @Ot_Align64(i32 noundef %0) local_unnamed_addr #3 !dbg !62 {
    #dbg_value(i32 %0, !61, !DIExpression(), !189)
  %2 = and i32 %0, 63, !dbg !190
  %3 = icmp eq i32 %2, 0, !dbg !191
  br i1 %3, label %8, label %4, !dbg !192

4:                                                ; preds = %1
  %5 = sdiv i32 %0, 64, !dbg !193
  %6 = shl nsw i32 %5, 6, !dbg !194
  %7 = add nsw i32 %6, 64, !dbg !195
    #dbg_value(i32 %7, !61, !DIExpression(), !189)
  br label %8, !dbg !196

8:                                                ; preds = %4, %1
  %9 = phi i32 [ %7, %4 ], [ %0, %1 ]
    #dbg_value(i32 %9, !61, !DIExpression(), !189)
  ret i32 %9, !dbg !197
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Ot_SetBuffer(ptr noundef %0, i32 noundef %1) local_unnamed_addr #4 !dbg !97 {
    #dbg_value(ptr %0, !96, !DIExpression(), !198)
    #dbg_value(i32 %1, !102, !DIExpression(), !198)
  %3 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !199
  %4 = load ptr addrspace(271), ptr @gOt, align 4, !dbg !200
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 56, !dbg !201
  store ptr addrspace(271) %3, ptr addrspace(271) %5, align 8, !dbg !202
  %6 = getelementptr inbounds i8, ptr addrspace(271) %3, i32 %1, !dbg !203
  %7 = load ptr addrspace(271), ptr @gOt, align 4, !dbg !204
  store ptr addrspace(271) %6, ptr addrspace(271) %7, align 8, !dbg !205
  %8 = load ptr addrspace(271), ptr @gOt, align 4, !dbg !206
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 8, !dbg !206
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 16, !dbg !207
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 4, !dbg !208
  store ptr addrspace(271) %10, ptr addrspace(271) %11, align 4, !dbg !209
  %12 = load ptr addrspace(271), ptr @gOt, align 4, !dbg !210
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 4, !dbg !210
  %14 = load ptr addrspace(271), ptr addrspace(271) %13, align 4, !dbg !210
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 65536, !dbg !211
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 8, !dbg !212
  store ptr addrspace(271) %15, ptr addrspace(271) %16, align 8, !dbg !213
  %17 = load ptr addrspace(271), ptr @gOt, align 4, !dbg !214
  %18 = load ptr addrspace(271), ptr addrspace(271) %17, align 8, !dbg !215
  store ptr addrspace(271) %18, ptr @gOtFirst, align 4, !dbg !216
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 4, !dbg !217
  %20 = load ptr addrspace(271), ptr addrspace(271) %19, align 4, !dbg !218
  store ptr addrspace(271) %20, ptr @gOtZ, align 4, !dbg !219
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 8, !dbg !220
  %22 = load ptr addrspace(271), ptr addrspace(271) %21, align 8, !dbg !221
  store ptr addrspace(271) %22, ptr @gOtLast, align 4, !dbg !222
  ret void, !dbg !223
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Ot_ResetCursor() local_unnamed_addr #5 !dbg !129 {
  %1 = load ptr addrspace(271), ptr @gOt, align 4, !dbg !224
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 56, !dbg !225
  %3 = load ptr addrspace(271), ptr addrspace(271) %2, align 8, !dbg !226
  store ptr addrspace(271) %3, ptr @gOtCur, align 4, !dbg !227
  ret void, !dbg !228
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Ot_InitLayers() local_unnamed_addr #0 !dbg !229 {
  %1 = load ptr addrspace(271), ptr @gOt, align 4, !dbg !232
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 16, !dbg !235
  store i64 68, ptr addrspace(271) %2, align 8, !dbg !236
  %3 = load ptr addrspace(271), ptr @gOt, align 4, !dbg !237
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 24, !dbg !237
  store i64 72, ptr addrspace(271) %4, align 8, !dbg !238
  %5 = load ptr addrspace(271), ptr @gOt, align 4, !dbg !239
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 32, !dbg !240
  store i64 66, ptr addrspace(271) %6, align 8, !dbg !241
  %7 = load ptr addrspace(271), ptr @gOt, align 4, !dbg !242
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 40, !dbg !242
  store i64 73, ptr addrspace(271) %8, align 8, !dbg !243
    #dbg_value(i32 0, !231, !DIExpression(), !244)
    #dbg_value(i32 0, !231, !DIExpression(), !244)
  %9 = tail call ptr @Heap_Alloc(i32 noundef 262272, i32 noundef 32, i32 noundef 0, i32 noundef 2) #14, !dbg !245
  %10 = addrspacecast ptr %9 to ptr addrspace(271), !dbg !248
  %11 = load ptr addrspace(271), ptr @gOt, align 4, !dbg !249
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 48, !dbg !250
  store ptr addrspace(271) %10, ptr addrspace(271) %12, align 4, !dbg !251
  %13 = load ptr addrspace(271), ptr @gOt, align 4, !dbg !252
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 48, !dbg !253
  %15 = load ptr addrspace(271), ptr addrspace(271) %14, align 4, !dbg !252
  %16 = addrspacecast ptr addrspace(271) %15 to ptr, !dbg !252
  %17 = tail call ptr @memset(ptr noundef %16, i32 noundef 0, i32 noundef 262272) #14, !dbg !254
    #dbg_value(i32 0, !255, !DIExpression(), !264)
  %18 = load ptr addrspace(271), ptr @gOtCur, align 4, !dbg !266
    #dbg_value(ptr addrspace(271) %18, !260, !DIExpression(), !264)
  %19 = load ptr addrspace(271), ptr @gOt, align 4, !dbg !267
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 48, !dbg !268
  %21 = load ptr addrspace(271), ptr addrspace(271) %20, align 4, !dbg !269
  store ptr addrspace(271) %21, ptr @gOtCur, align 4, !dbg !270
  %22 = load ptr addrspace(271), ptr addrspace(271) %19, align 8, !dbg !271
    #dbg_value(ptr addrspace(271) %22, !262, !DIExpression(), !264)
    #dbg_value(i32 0, !263, !DIExpression(), !264)
  br label %23, !dbg !272

23:                                               ; preds = %23, %0
  %24 = phi i32 [ 0, %0 ], [ %44, %23 ]
  %25 = phi ptr addrspace(271) [ %22, %0 ], [ %43, %23 ]
    #dbg_value(i32 %24, !263, !DIExpression(), !264)
    #dbg_value(ptr addrspace(271) %25, !262, !DIExpression(), !264)
    #dbg_value(i32 0, !273, !DIExpression(), !280)
  %26 = load ptr addrspace(271), ptr @gOtCur, align 4, !dbg !284
    #dbg_value(ptr addrspace(271) %26, !279, !DIExpression(), !280)
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 64, !dbg !285
  store ptr addrspace(271) %27, ptr @gOtCur, align 4, !dbg !286
  store i32 536870915, ptr addrspace(271) %26, align 4, !dbg !287
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 8, !dbg !288
  store i32 268435456, ptr addrspace(271) %28, align 4, !dbg !289
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 12, !dbg !290
  store i32 1342177283, ptr addrspace(271) %29, align 4, !dbg !291
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 16, !dbg !292
  store i64 1152921504606879746, ptr addrspace(271) %30, align 8, !dbg !293
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 24, !dbg !294
  store i64 14, ptr addrspace(271) %31, align 8, !dbg !295
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 40, !dbg !296
  store i64 66, ptr addrspace(271) %32, align 8, !dbg !297
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 56, !dbg !298
  store i64 67, ptr addrspace(271) %33, align 8, !dbg !299
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 4, !dbg !300
  store i32 0, ptr addrspace(271) %34, align 4, !dbg !301
  %35 = load ptr addrspace(271), ptr @gOt, align 4, !dbg !302
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 16, !dbg !303
  %37 = load i64, ptr addrspace(271) %36, align 8, !dbg !304
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 32, !dbg !305
  store i64 %37, ptr addrspace(271) %38, align 8, !dbg !306
  %39 = load ptr addrspace(271), ptr @gOt, align 4, !dbg !307
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 32, !dbg !308
  %41 = load i64, ptr addrspace(271) %40, align 8, !dbg !309
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 48, !dbg !310
  store i64 %41, ptr addrspace(271) %42, align 8, !dbg !311
  store ptr addrspace(271) %26, ptr addrspace(271) %25, align 4, !dbg !312
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 16, !dbg !313
    #dbg_value(ptr addrspace(271) %43, !262, !DIExpression(), !264)
  %44 = add nuw nsw i32 %24, 1, !dbg !314
    #dbg_value(i32 %44, !263, !DIExpression(), !264)
  %45 = icmp eq i32 %44, 4098, !dbg !315
  br i1 %45, label %46, label %23, !dbg !316, !llvm.loop !317

46:                                               ; preds = %23
  store ptr addrspace(271) %18, ptr @gOtCur, align 4, !dbg !320
    #dbg_value(i32 1, !231, !DIExpression(), !244)
  %47 = tail call ptr @Heap_Alloc(i32 noundef 262272, i32 noundef 32, i32 noundef 0, i32 noundef 2) #14, !dbg !321
  %48 = addrspacecast ptr %47 to ptr addrspace(271), !dbg !322
  %49 = load ptr addrspace(271), ptr @gOt, align 4, !dbg !249
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 52, !dbg !249
  store ptr addrspace(271) %48, ptr addrspace(271) %50, align 4, !dbg !323
  %51 = load ptr addrspace(271), ptr @gOt, align 4, !dbg !252
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 52, !dbg !252
  %53 = load ptr addrspace(271), ptr addrspace(271) %52, align 4, !dbg !252
  %54 = addrspacecast ptr addrspace(271) %53 to ptr, !dbg !252
  %55 = tail call ptr @memset(ptr noundef %54, i32 noundef 0, i32 noundef 262272) #14, !dbg !254
    #dbg_value(i32 1, !255, !DIExpression(), !264)
  %56 = load ptr addrspace(271), ptr @gOtCur, align 4, !dbg !324
    #dbg_value(ptr addrspace(271) %56, !260, !DIExpression(), !264)
  %57 = load ptr addrspace(271), ptr @gOt, align 4, !dbg !267
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 52, !dbg !267
  %59 = load ptr addrspace(271), ptr addrspace(271) %58, align 4, !dbg !325
  store ptr addrspace(271) %59, ptr @gOtCur, align 4, !dbg !326
  %60 = load ptr addrspace(271), ptr addrspace(271) %57, align 8, !dbg !327
    #dbg_value(ptr addrspace(271) %60, !262, !DIExpression(), !264)
    #dbg_value(i32 0, !263, !DIExpression(), !264)
  br label %61, !dbg !328

61:                                               ; preds = %61, %46
  %62 = phi i32 [ 0, %46 ], [ %83, %61 ]
  %63 = phi ptr addrspace(271) [ %60, %46 ], [ %82, %61 ]
    #dbg_value(i32 %62, !263, !DIExpression(), !264)
    #dbg_value(ptr addrspace(271) %63, !262, !DIExpression(), !264)
    #dbg_value(i32 1, !273, !DIExpression(), !280)
  %64 = load ptr addrspace(271), ptr @gOtCur, align 4, !dbg !329
    #dbg_value(ptr addrspace(271) %64, !279, !DIExpression(), !280)
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 64, !dbg !330
  store ptr addrspace(271) %65, ptr @gOtCur, align 4, !dbg !331
  store i32 536870915, ptr addrspace(271) %64, align 4, !dbg !332
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 8, !dbg !288
  store i32 268435456, ptr addrspace(271) %66, align 4, !dbg !333
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 12, !dbg !290
  store i32 1342177283, ptr addrspace(271) %67, align 4, !dbg !334
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 16, !dbg !292
  store i64 1152921504606879746, ptr addrspace(271) %68, align 8, !dbg !335
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 24, !dbg !294
  store i64 14, ptr addrspace(271) %69, align 8, !dbg !336
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 40, !dbg !296
  store i64 66, ptr addrspace(271) %70, align 8, !dbg !337
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 56, !dbg !298
  store i64 67, ptr addrspace(271) %71, align 8, !dbg !338
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 4, !dbg !300
  store i32 0, ptr addrspace(271) %72, align 4, !dbg !339
  %73 = load ptr addrspace(271), ptr @gOt, align 4, !dbg !302
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 24, !dbg !302
  %75 = load i64, ptr addrspace(271) %74, align 8, !dbg !340
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 32, !dbg !305
  store i64 %75, ptr addrspace(271) %76, align 8, !dbg !341
  %77 = load ptr addrspace(271), ptr @gOt, align 4, !dbg !307
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %77, i32 40, !dbg !307
  %79 = load i64, ptr addrspace(271) %78, align 8, !dbg !342
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 48, !dbg !310
  store i64 %79, ptr addrspace(271) %80, align 8, !dbg !343
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 8, !dbg !344
  store ptr addrspace(271) %64, ptr addrspace(271) %81, align 4, !dbg !345
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 16, !dbg !346
    #dbg_value(ptr addrspace(271) %82, !262, !DIExpression(), !264)
  %83 = add nuw nsw i32 %62, 1, !dbg !347
    #dbg_value(i32 %83, !263, !DIExpression(), !264)
  %84 = icmp eq i32 %83, 4098, !dbg !348
  br i1 %84, label %85, label %61, !dbg !349, !llvm.loop !317

85:                                               ; preds = %61
  store ptr addrspace(271) %56, ptr @gOtCur, align 4, !dbg !350
    #dbg_value(i32 2, !231, !DIExpression(), !244)
  ret void, !dbg !351
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local noundef i32 @Ot_ResetEntries(ptr noundef captures(none) %0, i32 noundef %1) local_unnamed_addr #6 !dbg !136 {
    #dbg_value(i32 %1, !135, !DIExpression(), !352)
    #dbg_value(ptr addrspace(271) poison, !142, !DIExpression(), !352)
    #dbg_value(i32 0, !144, !DIExpression(), !352)
    #dbg_value(ptr %0, !141, !DIExpression(), !352)
  %3 = icmp sgt i32 %1, 0, !dbg !353
  br i1 %3, label %4, label %56, !dbg !354

4:                                                ; preds = %2
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !355
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !356
    #dbg_value(ptr addrspace(271) %6, !142, !DIExpression(), !352)
  %7 = and i32 %1, 7, !dbg !357
  %8 = icmp ult i32 %1, 8, !dbg !357
  br i1 %8, label %43, label %9, !dbg !357

9:                                                ; preds = %4
  %10 = and i32 %1, 2147483640, !dbg !357
  br label %11, !dbg !357

11:                                               ; preds = %11, %9
  %12 = phi ptr addrspace(271) [ %6, %9 ], [ %38, %11 ]
  %13 = phi ptr [ %0, %9 ], [ %37, %11 ]
  %14 = phi i32 [ 0, %9 ], [ %39, %11 ]
    #dbg_value(i32 poison, !144, !DIExpression(), !352)
    #dbg_value(ptr addrspace(271) %12, !142, !DIExpression(), !352)
    #dbg_value(ptr %13, !141, !DIExpression(), !352)
  %15 = load ptr addrspace(271), ptr %13, align 4, !dbg !358
  store ptr addrspace(271) %15, ptr addrspace(271) %12, align 4, !dbg !359
  %16 = getelementptr inbounds nuw i8, ptr %13, i64 8, !dbg !360
    #dbg_value(ptr %16, !141, !DIExpression(), !352)
    #dbg_value(i32 poison, !144, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !352)
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 8, !dbg !361
    #dbg_value(ptr addrspace(271) %17, !142, !DIExpression(), !352)
  %18 = load ptr addrspace(271), ptr %16, align 4, !dbg !362
  store ptr addrspace(271) %18, ptr addrspace(271) %17, align 4, !dbg !363
  %19 = getelementptr inbounds nuw i8, ptr %13, i64 16, !dbg !364
    #dbg_value(ptr %19, !141, !DIExpression(), !352)
    #dbg_value(i32 poison, !144, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !352)
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 16, !dbg !365
    #dbg_value(ptr addrspace(271) %20, !142, !DIExpression(), !352)
  %21 = load ptr addrspace(271), ptr %19, align 4, !dbg !366
  store ptr addrspace(271) %21, ptr addrspace(271) %20, align 4, !dbg !367
  %22 = getelementptr inbounds nuw i8, ptr %13, i64 24, !dbg !368
    #dbg_value(ptr %22, !141, !DIExpression(), !352)
    #dbg_value(i32 poison, !144, !DIExpression(DW_OP_plus_uconst, 3, DW_OP_stack_value), !352)
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 24, !dbg !369
    #dbg_value(ptr addrspace(271) %23, !142, !DIExpression(), !352)
  %24 = load ptr addrspace(271), ptr %22, align 4, !dbg !370
  store ptr addrspace(271) %24, ptr addrspace(271) %23, align 4, !dbg !371
  %25 = getelementptr inbounds nuw i8, ptr %13, i64 32, !dbg !372
    #dbg_value(ptr %25, !141, !DIExpression(), !352)
    #dbg_value(i32 poison, !144, !DIExpression(DW_OP_plus_uconst, 4, DW_OP_stack_value), !352)
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 32, !dbg !373
    #dbg_value(ptr addrspace(271) %26, !142, !DIExpression(), !352)
  %27 = load ptr addrspace(271), ptr %25, align 4, !dbg !374
  store ptr addrspace(271) %27, ptr addrspace(271) %26, align 4, !dbg !375
  %28 = getelementptr inbounds nuw i8, ptr %13, i64 40, !dbg !376
    #dbg_value(ptr %28, !141, !DIExpression(), !352)
    #dbg_value(i32 poison, !144, !DIExpression(DW_OP_plus_uconst, 5, DW_OP_stack_value), !352)
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 40, !dbg !377
    #dbg_value(ptr addrspace(271) %29, !142, !DIExpression(), !352)
  %30 = load ptr addrspace(271), ptr %28, align 4, !dbg !378
  store ptr addrspace(271) %30, ptr addrspace(271) %29, align 4, !dbg !379
  %31 = getelementptr inbounds nuw i8, ptr %13, i64 48, !dbg !380
    #dbg_value(ptr %31, !141, !DIExpression(), !352)
    #dbg_value(i32 poison, !144, !DIExpression(DW_OP_plus_uconst, 6, DW_OP_stack_value), !352)
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 48, !dbg !381
    #dbg_value(ptr addrspace(271) %32, !142, !DIExpression(), !352)
  %33 = load ptr addrspace(271), ptr %31, align 4, !dbg !382
  store ptr addrspace(271) %33, ptr addrspace(271) %32, align 4, !dbg !383
  %34 = getelementptr inbounds nuw i8, ptr %13, i64 56, !dbg !384
    #dbg_value(ptr %34, !141, !DIExpression(), !352)
    #dbg_value(i32 poison, !144, !DIExpression(DW_OP_plus_uconst, 7, DW_OP_stack_value), !352)
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 56, !dbg !385
    #dbg_value(ptr addrspace(271) %35, !142, !DIExpression(), !352)
  %36 = load ptr addrspace(271), ptr %34, align 4, !dbg !386
  store ptr addrspace(271) %36, ptr addrspace(271) %35, align 4, !dbg !387
  %37 = getelementptr inbounds nuw i8, ptr %13, i64 64, !dbg !388
    #dbg_value(ptr %37, !141, !DIExpression(), !352)
    #dbg_value(i32 poison, !144, !DIExpression(DW_OP_plus_uconst, 8, DW_OP_stack_value), !352)
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 64, !dbg !389
    #dbg_value(ptr addrspace(271) %38, !142, !DIExpression(), !352)
  %39 = add i32 %14, 8, !dbg !390
  %40 = icmp eq i32 %39, %10, !dbg !390
  br i1 %40, label %41, label %11, !dbg !390, !llvm.loop !391

41:                                               ; preds = %11
  %42 = icmp eq i32 %7, 0, !dbg !357
  br i1 %42, label %56, label %43, !dbg !357

43:                                               ; preds = %41, %4
  %44 = phi ptr addrspace(271) [ %6, %4 ], [ %38, %41 ]
  %45 = phi ptr [ %0, %4 ], [ %37, %41 ]
  %46 = icmp ne i32 %7, 0, !dbg !393
  tail call void @llvm.assume(i1 %46), !dbg !393
  br label %47, !dbg !393

47:                                               ; preds = %47, %43
  %48 = phi ptr addrspace(271) [ %53, %47 ], [ %44, %43 ]
  %49 = phi ptr [ %52, %47 ], [ %45, %43 ]
  %50 = phi i32 [ %54, %47 ], [ 0, %43 ]
    #dbg_value(i32 poison, !144, !DIExpression(), !352)
    #dbg_value(ptr addrspace(271) %48, !142, !DIExpression(), !352)
    #dbg_value(ptr %49, !141, !DIExpression(), !352)
  %51 = load ptr addrspace(271), ptr %49, align 4, !dbg !394
  store ptr addrspace(271) %51, ptr addrspace(271) %48, align 4, !dbg !395
  %52 = getelementptr inbounds nuw i8, ptr %49, i64 8, !dbg !396
    #dbg_value(ptr %52, !141, !DIExpression(), !352)
    #dbg_value(i32 poison, !144, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !352)
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 8, !dbg !397
    #dbg_value(ptr addrspace(271) %53, !142, !DIExpression(), !352)
  %54 = add i32 %50, 1, !dbg !398
  %55 = icmp eq i32 %54, %7, !dbg !398
  br i1 %55, label %56, label %47, !dbg !398, !llvm.loop !399

56:                                               ; preds = %41, %47, %2
  ret i32 1, !dbg !401
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Ot_Term() local_unnamed_addr #0 !dbg !402 {
    #dbg_value(i32 0, !403, !DIExpression(), !406)
    #dbg_value(i32 0, !403, !DIExpression(), !406)
  %1 = load ptr addrspace(271), ptr @gOt, align 4, !dbg !408
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 48, !dbg !412
  %3 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !408
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !413
  br i1 %4, label %10, label %5, !dbg !414

5:                                                ; preds = %0
  %6 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !415
  tail call void @Heap_Free(ptr noundef %6) #14, !dbg !417
  %7 = load ptr addrspace(271), ptr @gOt, align 4, !dbg !418
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 48, !dbg !419
  store ptr addrspace(271) null, ptr addrspace(271) %8, align 4, !dbg !420
  %9 = load ptr addrspace(271), ptr @gOt, align 4, !dbg !408
  br label %10, !dbg !421

10:                                               ; preds = %5, %0
  %11 = phi ptr addrspace(271) [ %1, %0 ], [ %9, %5 ], !dbg !408
    #dbg_value(i32 1, !403, !DIExpression(), !406)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 52, !dbg !408
  %13 = load ptr addrspace(271), ptr addrspace(271) %12, align 4, !dbg !408
  %14 = icmp eq ptr addrspace(271) %13, null, !dbg !422
  br i1 %14, label %20, label %15, !dbg !423

15:                                               ; preds = %10
  %16 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !415
  tail call void @Heap_Free(ptr noundef %16) #14, !dbg !417
  %17 = load ptr addrspace(271), ptr @gOt, align 4, !dbg !418
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 52, !dbg !418
  store ptr addrspace(271) null, ptr addrspace(271) %18, align 4, !dbg !424
  %19 = load ptr addrspace(271), ptr @gOt, align 4, !dbg !425
  br label %20, !dbg !421

20:                                               ; preds = %10, %15
  %21 = phi ptr addrspace(271) [ %11, %10 ], [ %19, %15 ], !dbg !425
    #dbg_value(i32 2, !403, !DIExpression(), !406)
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 56, !dbg !426
  %23 = load ptr addrspace(271), ptr addrspace(271) %22, align 8, !dbg !426
  %24 = addrspacecast ptr addrspace(271) %23 to ptr, !dbg !425
  tail call void @Heap_Free(ptr noundef %24) #14, !dbg !427
  %25 = load ptr addrspace(271), ptr @gOt, align 4, !dbg !428
  %26 = addrspacecast ptr addrspace(271) %25 to ptr, !dbg !428
  tail call void @Heap_Free(ptr noundef %26) #14, !dbg !429
  store ptr addrspace(271) null, ptr @gOt, align 4, !dbg !430
  ret void, !dbg !431
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Ot_FreeLayers() local_unnamed_addr #0 !dbg !404 {
    #dbg_value(i32 0, !403, !DIExpression(), !432)
    #dbg_value(i32 0, !403, !DIExpression(), !432)
  %1 = load ptr addrspace(271), ptr @gOt, align 4, !dbg !433
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 48, !dbg !434
  %3 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !433
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !435
  br i1 %4, label %10, label %5, !dbg !436

5:                                                ; preds = %0
  %6 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !437
  tail call void @Heap_Free(ptr noundef %6) #14, !dbg !438
  %7 = load ptr addrspace(271), ptr @gOt, align 4, !dbg !439
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 48, !dbg !440
  store ptr addrspace(271) null, ptr addrspace(271) %8, align 4, !dbg !441
  %9 = load ptr addrspace(271), ptr @gOt, align 4, !dbg !433
  br label %10, !dbg !442

10:                                               ; preds = %0, %5
  %11 = phi ptr addrspace(271) [ %1, %0 ], [ %9, %5 ], !dbg !433
    #dbg_value(i32 1, !403, !DIExpression(), !432)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 52, !dbg !433
  %13 = load ptr addrspace(271), ptr addrspace(271) %12, align 4, !dbg !433
  %14 = icmp eq ptr addrspace(271) %13, null, !dbg !443
  br i1 %14, label %19, label %15, !dbg !444

15:                                               ; preds = %10
  %16 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !437
  tail call void @Heap_Free(ptr noundef %16) #14, !dbg !438
  %17 = load ptr addrspace(271), ptr @gOt, align 4, !dbg !439
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 52, !dbg !439
  store ptr addrspace(271) null, ptr addrspace(271) %18, align 4, !dbg !445
  br label %19, !dbg !442

19:                                               ; preds = %15, %10
    #dbg_value(i32 2, !403, !DIExpression(), !432)
  ret void, !dbg !446
}

; Function Attrs: noimplicitfloat
declare !dbg !447 dso_local void @Heap_Free(ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Ot_SetDefaultAlpha() local_unnamed_addr #7 !dbg !233 {
  %1 = load ptr addrspace(271), ptr @gOt, align 4, !dbg !450
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 16, !dbg !451
  store i64 68, ptr addrspace(271) %2, align 8, !dbg !452
  %3 = load ptr addrspace(271), ptr @gOt, align 4, !dbg !453
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 24, !dbg !453
  store i64 72, ptr addrspace(271) %4, align 8, !dbg !454
  %5 = load ptr addrspace(271), ptr @gOt, align 4, !dbg !455
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 32, !dbg !456
  store i64 66, ptr addrspace(271) %6, align 8, !dbg !457
  %7 = load ptr addrspace(271), ptr @gOt, align 4, !dbg !458
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 40, !dbg !458
  store i64 73, ptr addrspace(271) %8, align 8, !dbg !459
  ret void, !dbg !460
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local noundef i32 @Ot_Reset() local_unnamed_addr #8 !dbg !461 {
  %1 = load ptr addrspace(271), ptr @gOt, align 4, !dbg !467
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 60, !dbg !468
  store i32 0, ptr addrspace(271) %2, align 4, !dbg !469
  %3 = load ptr addrspace(271), ptr @gOt, align 4, !dbg !470
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 60, !dbg !471
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !471
  %6 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %3, i32 %5, !dbg !472
    #dbg_value(ptr addrspace(271) %6, !465, !DIExpression(), !473)
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !474
  store ptr addrspace(271) %7, ptr @gOtFirst, align 4, !dbg !475
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 4, !dbg !476
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !477
  store ptr addrspace(271) %9, ptr @gOtZ, align 4, !dbg !478
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 8, !dbg !479
  %11 = load ptr addrspace(271), ptr addrspace(271) %10, align 4, !dbg !480
  store ptr addrspace(271) %11, ptr @gOtLast, align 4, !dbg !481
  %12 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !482
    #dbg_value(i32 8196, !135, !DIExpression(), !483)
    #dbg_value(ptr addrspace(271) poison, !142, !DIExpression(), !483)
    #dbg_value(i32 0, !144, !DIExpression(), !483)
    #dbg_value(ptr %12, !141, !DIExpression(), !483)
  %13 = getelementptr inbounds nuw i8, ptr %12, i64 4, !dbg !485
  %14 = addrspacecast ptr %13 to ptr addrspace(271), !dbg !486
    #dbg_value(ptr addrspace(271) %14, !142, !DIExpression(), !483)
  br label %15, !dbg !487

15:                                               ; preds = %15, %0
  %16 = phi i32 [ 0, %0 ], [ %36, %15 ]
  %17 = phi ptr addrspace(271) [ %14, %0 ], [ %37, %15 ]
  %18 = phi ptr [ %12, %0 ], [ %35, %15 ]
    #dbg_value(i32 %16, !144, !DIExpression(), !483)
    #dbg_value(ptr addrspace(271) %17, !142, !DIExpression(), !483)
    #dbg_value(ptr %18, !141, !DIExpression(), !483)
  %19 = load ptr addrspace(271), ptr %18, align 4, !dbg !488
  store ptr addrspace(271) %19, ptr addrspace(271) %17, align 4, !dbg !489
  %20 = getelementptr inbounds nuw i8, ptr %18, i64 8, !dbg !490
    #dbg_value(ptr %20, !141, !DIExpression(), !483)
    #dbg_value(i32 %16, !144, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !483)
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 8, !dbg !491
    #dbg_value(ptr addrspace(271) %21, !142, !DIExpression(), !483)
  %22 = load ptr addrspace(271), ptr %20, align 4, !dbg !492
  store ptr addrspace(271) %22, ptr addrspace(271) %21, align 4, !dbg !493
  %23 = getelementptr inbounds nuw i8, ptr %18, i64 16, !dbg !494
    #dbg_value(ptr %23, !141, !DIExpression(), !483)
    #dbg_value(i32 %16, !144, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !483)
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 16, !dbg !495
    #dbg_value(ptr addrspace(271) %24, !142, !DIExpression(), !483)
  %25 = load ptr addrspace(271), ptr %23, align 4, !dbg !496
  store ptr addrspace(271) %25, ptr addrspace(271) %24, align 4, !dbg !497
  %26 = getelementptr inbounds nuw i8, ptr %18, i64 24, !dbg !498
    #dbg_value(ptr %26, !141, !DIExpression(), !483)
    #dbg_value(i32 %16, !144, !DIExpression(DW_OP_plus_uconst, 3, DW_OP_stack_value), !483)
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 24, !dbg !499
    #dbg_value(ptr addrspace(271) %27, !142, !DIExpression(), !483)
  %28 = load ptr addrspace(271), ptr %26, align 4, !dbg !500
  store ptr addrspace(271) %28, ptr addrspace(271) %27, align 4, !dbg !501
  %29 = getelementptr inbounds nuw i8, ptr %18, i64 32, !dbg !502
    #dbg_value(ptr %29, !141, !DIExpression(), !483)
    #dbg_value(i32 %16, !144, !DIExpression(DW_OP_plus_uconst, 4, DW_OP_stack_value), !483)
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 32, !dbg !503
    #dbg_value(ptr addrspace(271) %30, !142, !DIExpression(), !483)
  %31 = load ptr addrspace(271), ptr %29, align 4, !dbg !504
  store ptr addrspace(271) %31, ptr addrspace(271) %30, align 4, !dbg !505
  %32 = getelementptr inbounds nuw i8, ptr %18, i64 40, !dbg !506
    #dbg_value(ptr %32, !141, !DIExpression(), !483)
    #dbg_value(i32 %16, !144, !DIExpression(DW_OP_plus_uconst, 5, DW_OP_stack_value), !483)
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 40, !dbg !507
    #dbg_value(ptr addrspace(271) %33, !142, !DIExpression(), !483)
  %34 = load ptr addrspace(271), ptr %32, align 4, !dbg !508
  store ptr addrspace(271) %34, ptr addrspace(271) %33, align 4, !dbg !509
  %35 = getelementptr inbounds nuw i8, ptr %18, i64 48, !dbg !510
    #dbg_value(ptr %35, !141, !DIExpression(), !483)
  %36 = add nuw nsw i32 %16, 6, !dbg !511
    #dbg_value(i32 %36, !144, !DIExpression(), !483)
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 48, !dbg !512
    #dbg_value(ptr addrspace(271) %37, !142, !DIExpression(), !483)
  %38 = icmp eq i32 %36, 8196, !dbg !513
  br i1 %38, label %39, label %15, !dbg !514, !llvm.loop !515

39:                                               ; preds = %15
  %40 = load ptr addrspace(271), ptr @gOt, align 4, !dbg !517
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 56, !dbg !519
  %42 = load ptr addrspace(271), ptr addrspace(271) %41, align 8, !dbg !520
  store ptr addrspace(271) %42, ptr @gOtCur, align 4, !dbg !521
  ret i32 1, !dbg !522
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Ot_SetLayerAlpha(i32 noundef %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #8 !dbg !523 {
    #dbg_value(i32 %0, !528, !DIExpression(), !530)
    #dbg_value(ptr %1, !529, !DIExpression(), !530)
  %3 = load i64, ptr %1, align 8, !dbg !531
  %4 = load ptr addrspace(271), ptr @gOt, align 4, !dbg !532
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 16, !dbg !533
  %6 = getelementptr inbounds i64, ptr addrspace(271) %5, i32 %0, !dbg !532
  store i64 %3, ptr addrspace(271) %6, align 8, !dbg !534
    #dbg_value(i32 %0, !255, !DIExpression(), !535)
  %7 = load ptr addrspace(271), ptr @gOtCur, align 4, !dbg !537
    #dbg_value(ptr addrspace(271) %7, !260, !DIExpression(), !535)
  %8 = load ptr addrspace(271), ptr @gOt, align 4, !dbg !538
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 48, !dbg !539
  %10 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %9, i32 %0, !dbg !538
  %11 = load ptr addrspace(271), ptr addrspace(271) %10, align 4, !dbg !540
  store ptr addrspace(271) %11, ptr @gOtCur, align 4, !dbg !541
  %12 = load ptr addrspace(271), ptr addrspace(271) %8, align 8, !dbg !542
    #dbg_value(ptr addrspace(271) %12, !262, !DIExpression(), !535)
    #dbg_value(i32 0, !263, !DIExpression(), !535)
  br label %13, !dbg !543

13:                                               ; preds = %13, %2
  %14 = phi i32 [ 0, %2 ], [ %37, %13 ]
  %15 = phi ptr addrspace(271) [ %12, %2 ], [ %36, %13 ]
    #dbg_value(i32 %14, !263, !DIExpression(), !535)
    #dbg_value(ptr addrspace(271) %15, !262, !DIExpression(), !535)
    #dbg_value(i32 %0, !273, !DIExpression(), !544)
  %16 = load ptr addrspace(271), ptr @gOtCur, align 4, !dbg !546
    #dbg_value(ptr addrspace(271) %16, !279, !DIExpression(), !544)
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 64, !dbg !547
  store ptr addrspace(271) %17, ptr @gOtCur, align 4, !dbg !548
  store i32 536870915, ptr addrspace(271) %16, align 4, !dbg !549
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 8, !dbg !550
  store i32 268435456, ptr addrspace(271) %18, align 4, !dbg !551
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 12, !dbg !552
  store i32 1342177283, ptr addrspace(271) %19, align 4, !dbg !553
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 16, !dbg !554
  store i64 1152921504606879746, ptr addrspace(271) %20, align 8, !dbg !555
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 24, !dbg !556
  store i64 14, ptr addrspace(271) %21, align 8, !dbg !557
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 40, !dbg !558
  store i64 66, ptr addrspace(271) %22, align 8, !dbg !559
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 56, !dbg !560
  store i64 67, ptr addrspace(271) %23, align 8, !dbg !561
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 4, !dbg !562
  store i32 0, ptr addrspace(271) %24, align 4, !dbg !563
  %25 = load ptr addrspace(271), ptr @gOt, align 4, !dbg !564
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 16, !dbg !565
  %27 = getelementptr inbounds i64, ptr addrspace(271) %26, i32 %0, !dbg !564
  %28 = load i64, ptr addrspace(271) %27, align 8, !dbg !566
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 32, !dbg !567
  store i64 %28, ptr addrspace(271) %29, align 8, !dbg !568
  %30 = load ptr addrspace(271), ptr @gOt, align 4, !dbg !569
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 32, !dbg !570
  %32 = getelementptr inbounds i64, ptr addrspace(271) %31, i32 %0, !dbg !569
  %33 = load i64, ptr addrspace(271) %32, align 8, !dbg !571
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 48, !dbg !572
  store i64 %33, ptr addrspace(271) %34, align 8, !dbg !573
  %35 = getelementptr inbounds %struct.OtEntry, ptr addrspace(271) %15, i32 %0, !dbg !574
  store ptr addrspace(271) %16, ptr addrspace(271) %35, align 4, !dbg !575
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 16, !dbg !576
    #dbg_value(ptr addrspace(271) %36, !262, !DIExpression(), !535)
  %37 = add nuw nsw i32 %14, 1, !dbg !577
    #dbg_value(i32 %37, !263, !DIExpression(), !535)
  %38 = icmp eq i32 %37, 4098, !dbg !578
  br i1 %38, label %39, label %13, !dbg !579, !llvm.loop !580

39:                                               ; preds = %13
  store ptr addrspace(271) %7, ptr @gOtCur, align 4, !dbg !583
  ret void, !dbg !584
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Ot_BuildHeads(i32 noundef %0) local_unnamed_addr #8 !dbg !256 {
    #dbg_value(i32 %0, !255, !DIExpression(), !585)
  %2 = load ptr addrspace(271), ptr @gOtCur, align 4, !dbg !586
    #dbg_value(ptr addrspace(271) %2, !260, !DIExpression(), !585)
  %3 = load ptr addrspace(271), ptr @gOt, align 4, !dbg !587
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 48, !dbg !588
  %5 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %4, i32 %0, !dbg !587
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !589
  store ptr addrspace(271) %6, ptr @gOtCur, align 4, !dbg !590
  %7 = load ptr addrspace(271), ptr addrspace(271) %3, align 8, !dbg !591
    #dbg_value(ptr addrspace(271) %7, !262, !DIExpression(), !585)
    #dbg_value(i32 0, !263, !DIExpression(), !585)
  br label %8, !dbg !592

8:                                                ; preds = %1, %8
  %9 = phi i32 [ 0, %1 ], [ %32, %8 ]
  %10 = phi ptr addrspace(271) [ %7, %1 ], [ %31, %8 ]
    #dbg_value(i32 %9, !263, !DIExpression(), !585)
    #dbg_value(ptr addrspace(271) %10, !262, !DIExpression(), !585)
    #dbg_value(i32 %0, !273, !DIExpression(), !593)
  %11 = load ptr addrspace(271), ptr @gOtCur, align 4, !dbg !595
    #dbg_value(ptr addrspace(271) %11, !279, !DIExpression(), !593)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 64, !dbg !596
  store ptr addrspace(271) %12, ptr @gOtCur, align 4, !dbg !597
  store i32 536870915, ptr addrspace(271) %11, align 4, !dbg !598
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 8, !dbg !599
  store i32 268435456, ptr addrspace(271) %13, align 4, !dbg !600
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 12, !dbg !601
  store i32 1342177283, ptr addrspace(271) %14, align 4, !dbg !602
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 16, !dbg !603
  store i64 1152921504606879746, ptr addrspace(271) %15, align 8, !dbg !604
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 24, !dbg !605
  store i64 14, ptr addrspace(271) %16, align 8, !dbg !606
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 40, !dbg !607
  store i64 66, ptr addrspace(271) %17, align 8, !dbg !608
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 56, !dbg !609
  store i64 67, ptr addrspace(271) %18, align 8, !dbg !610
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 4, !dbg !611
  store i32 0, ptr addrspace(271) %19, align 4, !dbg !612
  %20 = load ptr addrspace(271), ptr @gOt, align 4, !dbg !613
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 16, !dbg !614
  %22 = getelementptr inbounds i64, ptr addrspace(271) %21, i32 %0, !dbg !613
  %23 = load i64, ptr addrspace(271) %22, align 8, !dbg !615
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 32, !dbg !616
  store i64 %23, ptr addrspace(271) %24, align 8, !dbg !617
  %25 = load ptr addrspace(271), ptr @gOt, align 4, !dbg !618
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 32, !dbg !619
  %27 = getelementptr inbounds i64, ptr addrspace(271) %26, i32 %0, !dbg !618
  %28 = load i64, ptr addrspace(271) %27, align 8, !dbg !620
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 48, !dbg !621
  store i64 %28, ptr addrspace(271) %29, align 8, !dbg !622
  %30 = getelementptr inbounds %struct.OtEntry, ptr addrspace(271) %10, i32 %0, !dbg !623
  store ptr addrspace(271) %11, ptr addrspace(271) %30, align 4, !dbg !624
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 16, !dbg !625
    #dbg_value(ptr addrspace(271) %31, !262, !DIExpression(), !585)
  %32 = add nuw nsw i32 %9, 1, !dbg !626
    #dbg_value(i32 %32, !263, !DIExpression(), !585)
  %33 = icmp eq i32 %32, 4098, !dbg !627
  br i1 %33, label %34, label %8, !dbg !628, !llvm.loop !629

34:                                               ; preds = %8
  store ptr addrspace(271) %2, ptr @gOtCur, align 4, !dbg !632
  ret void, !dbg !633
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Ot_Add(ptr noundef %0, ptr noundef captures(none) %1) local_unnamed_addr #9 !dbg !634 {
    #dbg_value(ptr %0, !638, !DIExpression(), !640)
    #dbg_value(ptr %1, !639, !DIExpression(), !640)
  %3 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !641
  %4 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !642
  %5 = load ptr addrspace(271), ptr %4, align 4, !dbg !642
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 4, !dbg !643
  store ptr addrspace(271) %3, ptr addrspace(271) %6, align 4, !dbg !644
  store ptr addrspace(271) %3, ptr %4, align 4, !dbg !645
  ret void, !dbg !646
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Ot_AddChain(ptr noundef %0, ptr noundef %1, ptr noundef captures(none) %2) local_unnamed_addr #9 !dbg !647 {
    #dbg_value(ptr %0, !651, !DIExpression(), !654)
    #dbg_value(ptr %1, !652, !DIExpression(), !654)
    #dbg_value(ptr %2, !653, !DIExpression(), !654)
  %4 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !655
  %5 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !656
  %6 = load ptr addrspace(271), ptr %5, align 4, !dbg !656
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 4, !dbg !657
  store ptr addrspace(271) %4, ptr addrspace(271) %7, align 4, !dbg !658
  %8 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !659
  store ptr addrspace(271) %8, ptr %5, align 4, !dbg !660
  ret void, !dbg !661
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(write, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Ot_Link(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #10 !dbg !662 {
    #dbg_value(ptr %0, !666, !DIExpression(), !669)
    #dbg_value(i32 %1, !667, !DIExpression(), !669)
  store ptr addrspace(271) null, ptr @gOtHead, align 4, !dbg !670
  store ptr addrspace(271) null, ptr @gOtTail, align 4, !dbg !671
    #dbg_value(i32 0, !668, !DIExpression(), !669)
  %3 = icmp sgt i32 %1, 0, !dbg !672
  br i1 %3, label %31, label %4, !dbg !674

4:                                                ; preds = %42, %2
  %5 = phi ptr addrspace(271) [ null, %2 ], [ %43, %42 ]
  %6 = phi ptr [ %0, %2 ], [ %46, %42 ]
  %7 = phi i32 [ 0, %2 ], [ %45, %42 ], !dbg !675
    #dbg_value(i32 %7, !668, !DIExpression(), !669)
    #dbg_value(ptr %6, !666, !DIExpression(), !669)
  %8 = icmp slt i32 %7, %1, !dbg !676
  br i1 %8, label %9, label %75, !dbg !678

9:                                                ; preds = %4
  %10 = sub i32 %1, %7, !dbg !679
  %11 = add i32 %7, 1, !dbg !679
  %12 = and i32 %10, 1, !dbg !679
  %13 = icmp eq i32 %12, 0, !dbg !679
  br i1 %13, label %26, label %14, !dbg !679

14:                                               ; preds = %9
    #dbg_value(i32 %7, !668, !DIExpression(), !669)
    #dbg_value(ptr %6, !666, !DIExpression(), !669)
  %15 = getelementptr inbounds nuw i8, ptr %6, i64 4, !dbg !680
  %16 = load ptr addrspace(271), ptr %15, align 4, !dbg !680
  %17 = load ptr addrspace(271), ptr %6, align 4, !dbg !683
  %18 = icmp eq ptr addrspace(271) %16, %17, !dbg !684
  br i1 %18, label %22, label %19, !dbg !685

19:                                               ; preds = %14
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 4, !dbg !686
  store ptr addrspace(271) %17, ptr addrspace(271) %20, align 4, !dbg !688
  %21 = load ptr addrspace(271), ptr %15, align 4, !dbg !689
  store ptr addrspace(271) %21, ptr @gOtTail, align 4, !dbg !690
  br label %22, !dbg !691

22:                                               ; preds = %19, %14
  %23 = phi ptr addrspace(271) [ %5, %14 ], [ %21, %19 ]
  %24 = add nuw nsw i32 %7, 1, !dbg !692
    #dbg_value(i32 %24, !668, !DIExpression(), !669)
  %25 = getelementptr inbounds nuw i8, ptr %6, i64 8, !dbg !693
    #dbg_value(ptr %25, !666, !DIExpression(), !669)
  br label %26, !dbg !679

26:                                               ; preds = %22, %9
  %27 = phi ptr addrspace(271) [ %5, %9 ], [ %23, %22 ]
  %28 = phi i32 [ %7, %9 ], [ %24, %22 ]
  %29 = phi ptr [ %6, %9 ], [ %25, %22 ]
  %30 = icmp eq i32 %1, %11, !dbg !679
  br i1 %30, label %75, label %49, !dbg !679

31:                                               ; preds = %2, %42
  %32 = phi ptr addrspace(271) [ %43, %42 ], [ null, %2 ]
  %33 = phi i32 [ %45, %42 ], [ 0, %2 ]
  %34 = phi ptr [ %46, %42 ], [ %0, %2 ]
    #dbg_value(i32 %33, !668, !DIExpression(), !669)
    #dbg_value(ptr %34, !666, !DIExpression(), !669)
  %35 = getelementptr inbounds nuw i8, ptr %34, i64 4, !dbg !694
  %36 = load ptr addrspace(271), ptr %35, align 4, !dbg !694
  %37 = load ptr addrspace(271), ptr %34, align 4, !dbg !697
  %38 = icmp eq ptr addrspace(271) %36, %37, !dbg !698
  br i1 %38, label %42, label %39, !dbg !699

39:                                               ; preds = %31
  store ptr addrspace(271) %36, ptr @gOtTail, align 4, !dbg !700
  %40 = load ptr addrspace(271), ptr %34, align 4, !dbg !702
  store ptr addrspace(271) %40, ptr @gOtHead, align 4, !dbg !703
  %41 = icmp eq ptr addrspace(271) %40, null, !dbg !704
  br label %42, !dbg !705

42:                                               ; preds = %31, %39
  %43 = phi ptr addrspace(271) [ %32, %31 ], [ %36, %39 ]
  %44 = phi i1 [ true, %31 ], [ %41, %39 ]
  %45 = add nuw nsw i32 %33, 1, !dbg !706
    #dbg_value(i32 %45, !668, !DIExpression(), !669)
  %46 = getelementptr inbounds nuw i8, ptr %34, i64 8, !dbg !707
    #dbg_value(ptr %46, !666, !DIExpression(), !669)
  %47 = icmp slt i32 %45, %1, !dbg !708
  %48 = select i1 %47, i1 %44, i1 false, !dbg !704
  br i1 %48, label %31, label %4, !dbg !709, !llvm.loop !710

49:                                               ; preds = %26, %70
  %50 = phi ptr addrspace(271) [ %71, %70 ], [ %27, %26 ]
  %51 = phi i32 [ %72, %70 ], [ %28, %26 ]
  %52 = phi ptr [ %73, %70 ], [ %29, %26 ]
    #dbg_value(i32 %51, !668, !DIExpression(), !669)
    #dbg_value(ptr %52, !666, !DIExpression(), !669)
  %53 = getelementptr inbounds nuw i8, ptr %52, i64 4, !dbg !680
  %54 = load ptr addrspace(271), ptr %53, align 4, !dbg !680
  %55 = load ptr addrspace(271), ptr %52, align 4, !dbg !683
  %56 = icmp eq ptr addrspace(271) %54, %55, !dbg !713
  br i1 %56, label %60, label %57, !dbg !714

57:                                               ; preds = %49
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 4, !dbg !686
  store ptr addrspace(271) %55, ptr addrspace(271) %58, align 4, !dbg !715
  %59 = load ptr addrspace(271), ptr %53, align 4, !dbg !716
  store ptr addrspace(271) %59, ptr @gOtTail, align 4, !dbg !717
  br label %60, !dbg !691

60:                                               ; preds = %49, %57
  %61 = phi ptr addrspace(271) [ %50, %49 ], [ %59, %57 ]
    #dbg_value(i32 %51, !668, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !669)
  %62 = getelementptr inbounds nuw i8, ptr %52, i64 8, !dbg !718
    #dbg_value(ptr %62, !666, !DIExpression(), !669)
  %63 = getelementptr inbounds nuw i8, ptr %52, i64 12, !dbg !680
  %64 = load ptr addrspace(271), ptr %63, align 4, !dbg !680
  %65 = load ptr addrspace(271), ptr %62, align 4, !dbg !683
  %66 = icmp eq ptr addrspace(271) %64, %65, !dbg !719
  br i1 %66, label %70, label %67, !dbg !720

67:                                               ; preds = %60
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 4, !dbg !686
  store ptr addrspace(271) %65, ptr addrspace(271) %68, align 4, !dbg !721
  %69 = load ptr addrspace(271), ptr %63, align 4, !dbg !722
  store ptr addrspace(271) %69, ptr @gOtTail, align 4, !dbg !723
  br label %70, !dbg !691

70:                                               ; preds = %67, %60
  %71 = phi ptr addrspace(271) [ %61, %60 ], [ %69, %67 ]
  %72 = add nuw nsw i32 %51, 2, !dbg !724
    #dbg_value(i32 %72, !668, !DIExpression(), !669)
  %73 = getelementptr inbounds nuw i8, ptr %52, i64 16, !dbg !725
    #dbg_value(ptr %73, !666, !DIExpression(), !669)
  %74 = icmp eq i32 %72, %1, !dbg !726
  br i1 %74, label %75, label %49, !dbg !727, !llvm.loop !728

75:                                               ; preds = %26, %70, %4
  ret void, !dbg !730
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef i32 @Ot_Draw() local_unnamed_addr #0 !dbg !731 {
  %1 = load ptr addrspace(271), ptr @gOtFirst, align 4, !dbg !732
  %2 = addrspacecast ptr addrspace(271) %1 to ptr, !dbg !732
    #dbg_value(ptr %2, !666, !DIExpression(), !733)
    #dbg_value(i32 8196, !667, !DIExpression(), !733)
  store ptr addrspace(271) null, ptr @gOtHead, align 4, !dbg !735
  store ptr addrspace(271) null, ptr @gOtTail, align 4, !dbg !736
    #dbg_value(i32 0, !668, !DIExpression(), !733)
  br label %24, !dbg !737

3:                                                ; preds = %35
    #dbg_value(i32 %38, !668, !DIExpression(), !733)
    #dbg_value(ptr %39, !666, !DIExpression(), !733)
  br i1 %40, label %4, label %68, !dbg !738

4:                                                ; preds = %3
  %5 = and i32 %26, 1, !dbg !739
  %6 = icmp eq i32 %5, 0, !dbg !739
  br i1 %6, label %7, label %19, !dbg !739

7:                                                ; preds = %4
    #dbg_value(i32 %38, !668, !DIExpression(), !733)
    #dbg_value(ptr %39, !666, !DIExpression(), !733)
  %8 = getelementptr inbounds nuw i8, ptr %27, i64 12, !dbg !740
  %9 = load ptr addrspace(271), ptr %8, align 4, !dbg !740
  %10 = load ptr addrspace(271), ptr %39, align 4, !dbg !741
  %11 = icmp eq ptr addrspace(271) %9, %10, !dbg !742
  br i1 %11, label %15, label %12, !dbg !743

12:                                               ; preds = %7
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 4, !dbg !744
  store ptr addrspace(271) %10, ptr addrspace(271) %13, align 4, !dbg !745
  %14 = load ptr addrspace(271), ptr %8, align 4, !dbg !746
  store ptr addrspace(271) %14, ptr @gOtTail, align 4, !dbg !747
  br label %15, !dbg !748

15:                                               ; preds = %12, %7
  %16 = phi ptr addrspace(271) [ %36, %7 ], [ %14, %12 ]
  %17 = add nuw nsw i32 %26, 2, !dbg !749
    #dbg_value(i32 %17, !668, !DIExpression(), !733)
  %18 = getelementptr inbounds nuw i8, ptr %27, i64 16, !dbg !750
    #dbg_value(ptr %18, !666, !DIExpression(), !733)
  br label %19, !dbg !739

19:                                               ; preds = %15, %4
  %20 = phi ptr addrspace(271) [ %36, %4 ], [ %16, %15 ]
  %21 = phi i32 [ %38, %4 ], [ %17, %15 ]
  %22 = phi ptr [ %39, %4 ], [ %18, %15 ]
  %23 = icmp eq i32 %26, 8194, !dbg !739
  br i1 %23, label %68, label %42, !dbg !739

24:                                               ; preds = %35, %0
  %25 = phi ptr addrspace(271) [ %36, %35 ], [ null, %0 ]
  %26 = phi i32 [ %38, %35 ], [ 0, %0 ]
  %27 = phi ptr [ %39, %35 ], [ %2, %0 ]
    #dbg_value(i32 %26, !668, !DIExpression(), !733)
    #dbg_value(ptr %27, !666, !DIExpression(), !733)
  %28 = getelementptr inbounds nuw i8, ptr %27, i64 4, !dbg !751
  %29 = load ptr addrspace(271), ptr %28, align 4, !dbg !751
  %30 = load ptr addrspace(271), ptr %27, align 4, !dbg !752
  %31 = icmp eq ptr addrspace(271) %29, %30, !dbg !753
  br i1 %31, label %35, label %32, !dbg !754

32:                                               ; preds = %24
  store ptr addrspace(271) %29, ptr @gOtTail, align 4, !dbg !755
  %33 = load ptr addrspace(271), ptr %27, align 4, !dbg !756
  store ptr addrspace(271) %33, ptr @gOtHead, align 4, !dbg !757
  %34 = icmp eq ptr addrspace(271) %33, null, !dbg !758
  br label %35, !dbg !759

35:                                               ; preds = %32, %24
  %36 = phi ptr addrspace(271) [ %25, %24 ], [ %29, %32 ]
  %37 = phi i1 [ true, %24 ], [ %34, %32 ]
  %38 = add nuw nsw i32 %26, 1, !dbg !760
    #dbg_value(i32 %38, !668, !DIExpression(), !733)
  %39 = getelementptr inbounds nuw i8, ptr %27, i64 8, !dbg !761
    #dbg_value(ptr %39, !666, !DIExpression(), !733)
  %40 = icmp samesign ult i32 %26, 8195, !dbg !762
  %41 = select i1 %40, i1 %37, i1 false, !dbg !758
  br i1 %41, label %24, label %3, !dbg !763, !llvm.loop !764

42:                                               ; preds = %19, %63
  %43 = phi ptr addrspace(271) [ %64, %63 ], [ %20, %19 ]
  %44 = phi i32 [ %65, %63 ], [ %21, %19 ]
  %45 = phi ptr [ %66, %63 ], [ %22, %19 ]
    #dbg_value(i32 %44, !668, !DIExpression(), !733)
    #dbg_value(ptr %45, !666, !DIExpression(), !733)
  %46 = getelementptr inbounds nuw i8, ptr %45, i64 4, !dbg !740
  %47 = load ptr addrspace(271), ptr %46, align 4, !dbg !740
  %48 = load ptr addrspace(271), ptr %45, align 4, !dbg !741
  %49 = icmp eq ptr addrspace(271) %47, %48, !dbg !767
  br i1 %49, label %53, label %50, !dbg !768

50:                                               ; preds = %42
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 4, !dbg !744
  store ptr addrspace(271) %48, ptr addrspace(271) %51, align 4, !dbg !769
  %52 = load ptr addrspace(271), ptr %46, align 4, !dbg !770
  store ptr addrspace(271) %52, ptr @gOtTail, align 4, !dbg !771
  br label %53, !dbg !748

53:                                               ; preds = %50, %42
  %54 = phi ptr addrspace(271) [ %43, %42 ], [ %52, %50 ]
    #dbg_value(i32 %44, !668, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !733)
  %55 = getelementptr inbounds nuw i8, ptr %45, i64 8, !dbg !772
    #dbg_value(ptr %55, !666, !DIExpression(), !733)
  %56 = getelementptr inbounds nuw i8, ptr %45, i64 12, !dbg !740
  %57 = load ptr addrspace(271), ptr %56, align 4, !dbg !740
  %58 = load ptr addrspace(271), ptr %55, align 4, !dbg !741
  %59 = icmp eq ptr addrspace(271) %57, %58, !dbg !773
  br i1 %59, label %63, label %60, !dbg !774

60:                                               ; preds = %53
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %54, i32 4, !dbg !744
  store ptr addrspace(271) %58, ptr addrspace(271) %61, align 4, !dbg !775
  %62 = load ptr addrspace(271), ptr %56, align 4, !dbg !776
  store ptr addrspace(271) %62, ptr @gOtTail, align 4, !dbg !777
  br label %63, !dbg !748

63:                                               ; preds = %60, %53
  %64 = phi ptr addrspace(271) [ %54, %53 ], [ %62, %60 ]
  %65 = add nuw nsw i32 %44, 2, !dbg !778
    #dbg_value(i32 %65, !668, !DIExpression(), !733)
  %66 = getelementptr inbounds nuw i8, ptr %45, i64 16, !dbg !779
    #dbg_value(ptr %66, !666, !DIExpression(), !733)
  %67 = icmp eq i32 %65, 8196, !dbg !780
  br i1 %67, label %68, label %42, !dbg !781, !llvm.loop !782

68:                                               ; preds = %19, %63, %3
  %69 = tail call i32 @BtlStage_IsReady() #14, !dbg !784
  %70 = icmp eq i32 %69, 0, !dbg !786
  br i1 %70, label %73, label %71, !dbg !787

71:                                               ; preds = %68
  %72 = tail call i32 @Ot_Send() #15, !dbg !788
  br label %73, !dbg !790

73:                                               ; preds = %71, %68
  %74 = load ptr addrspace(271), ptr @gOt, align 4, !dbg !791
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %74, i32 60, !dbg !793
  store i32 0, ptr addrspace(271) %75, align 4, !dbg !794
  %76 = load ptr addrspace(271), ptr @gOt, align 4, !dbg !795
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %76, i32 60, !dbg !796
  %78 = load i32, ptr addrspace(271) %77, align 4, !dbg !796
  %79 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %76, i32 %78, !dbg !797
    #dbg_value(ptr addrspace(271) %79, !465, !DIExpression(), !798)
  %80 = load ptr addrspace(271), ptr addrspace(271) %79, align 4, !dbg !799
  store ptr addrspace(271) %80, ptr @gOtFirst, align 4, !dbg !800
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %79, i32 4, !dbg !801
  %82 = load ptr addrspace(271), ptr addrspace(271) %81, align 4, !dbg !802
  store ptr addrspace(271) %82, ptr @gOtZ, align 4, !dbg !803
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %79, i32 8, !dbg !804
  %84 = load ptr addrspace(271), ptr addrspace(271) %83, align 4, !dbg !805
  store ptr addrspace(271) %84, ptr @gOtLast, align 4, !dbg !806
  %85 = addrspacecast ptr addrspace(271) %80 to ptr, !dbg !807
    #dbg_value(i32 8196, !135, !DIExpression(), !808)
    #dbg_value(ptr addrspace(271) poison, !142, !DIExpression(), !808)
    #dbg_value(i32 0, !144, !DIExpression(), !808)
    #dbg_value(ptr %85, !141, !DIExpression(), !808)
  %86 = getelementptr inbounds nuw i8, ptr %85, i64 4, !dbg !810
  %87 = addrspacecast ptr %86 to ptr addrspace(271), !dbg !811
    #dbg_value(ptr addrspace(271) %87, !142, !DIExpression(), !808)
  br label %88, !dbg !812

88:                                               ; preds = %88, %73
  %89 = phi i32 [ 0, %73 ], [ %109, %88 ]
  %90 = phi ptr addrspace(271) [ %87, %73 ], [ %110, %88 ]
  %91 = phi ptr [ %85, %73 ], [ %108, %88 ]
    #dbg_value(i32 %89, !144, !DIExpression(), !808)
    #dbg_value(ptr addrspace(271) %90, !142, !DIExpression(), !808)
    #dbg_value(ptr %91, !141, !DIExpression(), !808)
  %92 = load ptr addrspace(271), ptr %91, align 4, !dbg !813
  store ptr addrspace(271) %92, ptr addrspace(271) %90, align 4, !dbg !814
  %93 = getelementptr inbounds nuw i8, ptr %91, i64 8, !dbg !815
    #dbg_value(ptr %93, !141, !DIExpression(), !808)
    #dbg_value(i32 %89, !144, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !808)
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %90, i32 8, !dbg !816
    #dbg_value(ptr addrspace(271) %94, !142, !DIExpression(), !808)
  %95 = load ptr addrspace(271), ptr %93, align 4, !dbg !817
  store ptr addrspace(271) %95, ptr addrspace(271) %94, align 4, !dbg !818
  %96 = getelementptr inbounds nuw i8, ptr %91, i64 16, !dbg !819
    #dbg_value(ptr %96, !141, !DIExpression(), !808)
    #dbg_value(i32 %89, !144, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !808)
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %90, i32 16, !dbg !820
    #dbg_value(ptr addrspace(271) %97, !142, !DIExpression(), !808)
  %98 = load ptr addrspace(271), ptr %96, align 4, !dbg !821
  store ptr addrspace(271) %98, ptr addrspace(271) %97, align 4, !dbg !822
  %99 = getelementptr inbounds nuw i8, ptr %91, i64 24, !dbg !823
    #dbg_value(ptr %99, !141, !DIExpression(), !808)
    #dbg_value(i32 %89, !144, !DIExpression(DW_OP_plus_uconst, 3, DW_OP_stack_value), !808)
  %100 = getelementptr inbounds nuw i8, ptr addrspace(271) %90, i32 24, !dbg !824
    #dbg_value(ptr addrspace(271) %100, !142, !DIExpression(), !808)
  %101 = load ptr addrspace(271), ptr %99, align 4, !dbg !825
  store ptr addrspace(271) %101, ptr addrspace(271) %100, align 4, !dbg !826
  %102 = getelementptr inbounds nuw i8, ptr %91, i64 32, !dbg !827
    #dbg_value(ptr %102, !141, !DIExpression(), !808)
    #dbg_value(i32 %89, !144, !DIExpression(DW_OP_plus_uconst, 4, DW_OP_stack_value), !808)
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %90, i32 32, !dbg !828
    #dbg_value(ptr addrspace(271) %103, !142, !DIExpression(), !808)
  %104 = load ptr addrspace(271), ptr %102, align 4, !dbg !829
  store ptr addrspace(271) %104, ptr addrspace(271) %103, align 4, !dbg !830
  %105 = getelementptr inbounds nuw i8, ptr %91, i64 40, !dbg !831
    #dbg_value(ptr %105, !141, !DIExpression(), !808)
    #dbg_value(i32 %89, !144, !DIExpression(DW_OP_plus_uconst, 5, DW_OP_stack_value), !808)
  %106 = getelementptr inbounds nuw i8, ptr addrspace(271) %90, i32 40, !dbg !832
    #dbg_value(ptr addrspace(271) %106, !142, !DIExpression(), !808)
  %107 = load ptr addrspace(271), ptr %105, align 4, !dbg !833
  store ptr addrspace(271) %107, ptr addrspace(271) %106, align 4, !dbg !834
  %108 = getelementptr inbounds nuw i8, ptr %91, i64 48, !dbg !835
    #dbg_value(ptr %108, !141, !DIExpression(), !808)
  %109 = add nuw nsw i32 %89, 6, !dbg !836
    #dbg_value(i32 %109, !144, !DIExpression(), !808)
  %110 = getelementptr inbounds nuw i8, ptr addrspace(271) %90, i32 48, !dbg !837
    #dbg_value(ptr addrspace(271) %110, !142, !DIExpression(), !808)
  %111 = icmp eq i32 %109, 8196, !dbg !838
  br i1 %111, label %112, label %88, !dbg !839, !llvm.loop !840

112:                                              ; preds = %88
  %113 = load ptr addrspace(271), ptr @gOt, align 4, !dbg !842
  %114 = getelementptr inbounds nuw i8, ptr addrspace(271) %113, i32 56, !dbg !844
  %115 = load ptr addrspace(271), ptr addrspace(271) %114, align 8, !dbg !845
  store ptr addrspace(271) %115, ptr @gOtCur, align 4, !dbg !846
  ret i32 1, !dbg !847
}

; Function Attrs: noimplicitfloat
declare !dbg !848 dso_local i32 @BtlStage_IsReady() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @Ot_Send() local_unnamed_addr #0 !dbg !849 {
  %1 = alloca [36 x i32], align 16, !DIAssignID !853
  %2 = load ptr addrspace(271), ptr @gOtTail, align 4, !dbg !854
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !856
  br i1 %3, label %31, label %4, !dbg !857

4:                                                ; preds = %0
  tail call void @Ot_AddEnv(i32 noundef 0) #15, !dbg !858
  %5 = tail call ptr @Dma_BeginDirect() #14, !dbg !859
    #dbg_value(ptr addrspace(271) poison, !852, !DIExpression(), !860)
  %6 = load ptr addrspace(271), ptr @gOtHead, align 4, !dbg !861
    #dbg_value(ptr addrspace(271) %6, !851, !DIExpression(), !860)
    #dbg_value(ptr addrspace(271) poison, !852, !DIExpression(), !860)
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !862
  br i1 %7, label %29, label %8, !dbg !864

8:                                                ; preds = %4
  %9 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !865
    #dbg_value(ptr addrspace(271) %9, !852, !DIExpression(), !860)
  br label %10, !dbg !866

10:                                               ; preds = %8, %10
  %11 = phi ptr addrspace(271) [ %23, %10 ], [ %9, %8 ]
  %12 = phi ptr addrspace(271) [ %25, %10 ], [ %6, %8 ]
    #dbg_value(ptr addrspace(271) %11, !852, !DIExpression(), !860)
    #dbg_value(ptr addrspace(271) %12, !851, !DIExpression(), !860)
  %13 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !867
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 16, !dbg !869
  %15 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !870
  %16 = load i16, ptr addrspace(271) %12, align 4, !dbg !871
  %17 = zext i16 %16 to i32, !dbg !872
  %18 = shl nuw nsw i32 %17, 4, !dbg !873
  %19 = tail call ptr @memcpy(ptr noundef %13, ptr noundef %15, i32 noundef %18) #14, !dbg !874
  %20 = load i16, ptr addrspace(271) %12, align 4, !dbg !875
  %21 = zext i16 %20 to i32, !dbg !876
  %22 = shl nuw nsw i32 %21, 4, !dbg !877
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 %22, !dbg !878
    #dbg_value(ptr addrspace(271) %23, !852, !DIExpression(), !860)
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 4, !dbg !879
  %25 = load ptr addrspace(271), ptr addrspace(271) %24, align 4, !dbg !880
    #dbg_value(ptr addrspace(271) %25, !851, !DIExpression(), !860)
  %26 = icmp eq ptr addrspace(271) %25, null, !dbg !881
  br i1 %26, label %27, label %10, !dbg !882, !llvm.loop !883

27:                                               ; preds = %10
  %28 = addrspacecast ptr addrspace(271) %23 to ptr, !dbg !885
  br label %29, !dbg !885

29:                                               ; preds = %27, %4
  %30 = phi ptr [ %5, %4 ], [ %28, %27 ], !dbg !860
  tail call void @Dma_EndDirect(ptr noundef %30) #14, !dbg !886
    #dbg_assign(i1 poison, !887, !DIExpression(), !853, ptr %1, !DIExpression(), !893)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #16, !dbg !895
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(144) %1, ptr noundef nonnull align 16 dereferenceable(144) @__const.Ot_AddRestoreEnv.pkt, i64 144, i1 false), !dbg !896, !DIAssignID !897
    #dbg_assign(i1 poison, !887, !DIExpression(), !897, ptr %1, !DIExpression(), !893)
  call void @Dma_AddData(ptr noundef nonnull %1, i32 noundef 144) #14, !dbg !898
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #16, !dbg !899
  br label %31, !dbg !900

31:                                               ; preds = %0, %29
  %32 = phi i32 [ 1, %29 ], [ 0, %0 ], !dbg !860
  ret i32 %32, !dbg !901
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Ot_AddEnv(i32 noundef %0) local_unnamed_addr #0 !dbg !902 {
  %2 = alloca [92 x i32], align 16, !DIAssignID !910
    #dbg_assign(i1 poison, !906, !DIExpression(), !910, ptr %2, !DIExpression(), !911)
    #dbg_value(i32 %0, !904, !DIExpression(), !911)
  %3 = or i32 %0, 327692, !dbg !912
    #dbg_value(i32 %0, !905, !DIExpression(DW_OP_constu, 327692, DW_OP_or, DW_OP_stack_value), !911)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #16, !dbg !913
  store i32 268435478, ptr %2, align 16, !dbg !914, !DIAssignID !915
    #dbg_assign(i32 268435478, !906, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !915, ptr %2, !DIExpression(), !911)
  %4 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !916
  store i32 0, ptr %4, align 4, !dbg !914, !DIAssignID !917
    #dbg_assign(i32 0, !906, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !917, ptr %4, !DIExpression(), !911)
  %5 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !916
  store i32 268435456, ptr %5, align 8, !dbg !914, !DIAssignID !918
    #dbg_assign(i32 268435456, !906, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !918, ptr %5, !DIExpression(), !911)
  %6 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !916
  store i32 1342177302, ptr %6, align 4, !dbg !914, !DIAssignID !919
    #dbg_assign(i32 1342177302, !906, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !919, ptr %6, !DIExpression(), !911)
  %7 = getelementptr inbounds nuw i8, ptr %2, i64 16, !dbg !916
  store i32 32789, ptr %7, align 16, !dbg !914, !DIAssignID !920
    #dbg_assign(i32 32789, !906, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !920, ptr %7, !DIExpression(), !911)
  %8 = getelementptr inbounds nuw i8, ptr %2, i64 20, !dbg !916
  store i32 268435456, ptr %8, align 4, !dbg !914, !DIAssignID !921
    #dbg_assign(i32 268435456, !906, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !921, ptr %8, !DIExpression(), !911)
  %9 = getelementptr inbounds nuw i8, ptr %2, i64 24, !dbg !916
  store i32 14, ptr %9, align 8, !dbg !914, !DIAssignID !922
    #dbg_assign(i32 14, !906, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !922, ptr %9, !DIExpression(), !911)
  %10 = getelementptr inbounds nuw i8, ptr %2, i64 28, !dbg !916
  store i32 0, ptr %10, align 4, !dbg !914, !DIAssignID !923
    #dbg_assign(i32 0, !906, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !923, ptr %10, !DIExpression(), !911)
  %11 = getelementptr inbounds nuw i8, ptr %2, i64 32, !dbg !916
  %12 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 564), align 4, !dbg !924
  %13 = and i32 %12, 1, !dbg !925
  %14 = icmp eq i32 %13, 0, !dbg !926
  %15 = select i1 %14, i32 524400, i32 524288, !dbg !927
  store i32 %15, ptr %11, align 16, !dbg !914, !DIAssignID !928
    #dbg_assign(i32 %15, !906, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !928, ptr %11, !DIExpression(), !911)
  %16 = getelementptr inbounds nuw i8, ptr %2, i64 36, !dbg !916
  store i32 0, ptr %16, align 4, !dbg !914, !DIAssignID !929
    #dbg_assign(i32 0, !906, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !929, ptr %16, !DIExpression(), !911)
  %17 = getelementptr inbounds nuw i8, ptr %2, i64 40, !dbg !916
  store i32 76, ptr %17, align 8, !dbg !914, !DIAssignID !930
    #dbg_assign(i32 76, !906, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !930, ptr %17, !DIExpression(), !911)
  %18 = getelementptr inbounds nuw i8, ptr %2, i64 44, !dbg !916
  store i32 0, ptr %18, align 4, !dbg !914, !DIAssignID !931
    #dbg_assign(i32 0, !906, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !931, ptr %18, !DIExpression(), !911)
  %19 = getelementptr inbounds nuw i8, ptr %2, i64 48, !dbg !916
  store i32 %15, ptr %19, align 16, !dbg !914, !DIAssignID !932
    #dbg_assign(i32 %15, !906, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !932, ptr %19, !DIExpression(), !911)
  %20 = getelementptr inbounds nuw i8, ptr %2, i64 52, !dbg !916
  store i32 0, ptr %20, align 4, !dbg !914, !DIAssignID !933
    #dbg_assign(i32 0, !906, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !933, ptr %20, !DIExpression(), !911)
  %21 = getelementptr inbounds nuw i8, ptr %2, i64 56, !dbg !916
  store i32 77, ptr %21, align 8, !dbg !914, !DIAssignID !934
    #dbg_assign(i32 77, !906, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !934, ptr %21, !DIExpression(), !911)
  %22 = getelementptr inbounds nuw i8, ptr %2, i64 60, !dbg !916
  store i32 0, ptr %22, align 4, !dbg !914, !DIAssignID !935
    #dbg_assign(i32 0, !906, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !935, ptr %22, !DIExpression(), !911)
  %23 = getelementptr inbounds nuw i8, ptr %2, i64 64, !dbg !916
  store i32 822083808, ptr %23, align 16, !dbg !914, !DIAssignID !936
    #dbg_assign(i32 822083808, !906, !DIExpression(DW_OP_LLVM_fragment, 512, 32), !936, ptr %23, !DIExpression(), !911)
  %24 = getelementptr inbounds nuw i8, ptr %2, i64 68, !dbg !916
  store i32 0, ptr %24, align 4, !dbg !914, !DIAssignID !937
    #dbg_assign(i32 0, !906, !DIExpression(DW_OP_LLVM_fragment, 544, 32), !937, ptr %24, !DIExpression(), !911)
  %25 = getelementptr inbounds nuw i8, ptr %2, i64 72, !dbg !916
  store i32 78, ptr %25, align 8, !dbg !914, !DIAssignID !938
    #dbg_assign(i32 78, !906, !DIExpression(DW_OP_LLVM_fragment, 576, 32), !938, ptr %25, !DIExpression(), !911)
  %26 = getelementptr inbounds nuw i8, ptr %2, i64 76, !dbg !916
  store i32 0, ptr %26, align 4, !dbg !914, !DIAssignID !939
    #dbg_assign(i32 0, !906, !DIExpression(DW_OP_LLVM_fragment, 608, 32), !939, ptr %26, !DIExpression(), !911)
  %27 = getelementptr inbounds nuw i8, ptr %2, i64 80, !dbg !916
  store i32 822083808, ptr %27, align 16, !dbg !914, !DIAssignID !940
    #dbg_assign(i32 822083808, !906, !DIExpression(DW_OP_LLVM_fragment, 640, 32), !940, ptr %27, !DIExpression(), !911)
  %28 = getelementptr inbounds nuw i8, ptr %2, i64 84, !dbg !916
  store i32 0, ptr %28, align 4, !dbg !914, !DIAssignID !941
    #dbg_assign(i32 0, !906, !DIExpression(DW_OP_LLVM_fragment, 672, 32), !941, ptr %28, !DIExpression(), !911)
  %29 = getelementptr inbounds nuw i8, ptr %2, i64 88, !dbg !916
  store i32 79, ptr %29, align 8, !dbg !914, !DIAssignID !942
    #dbg_assign(i32 79, !906, !DIExpression(DW_OP_LLVM_fragment, 704, 32), !942, ptr %29, !DIExpression(), !911)
  %30 = getelementptr inbounds nuw i8, ptr %2, i64 92, !dbg !916
  store i32 0, ptr %30, align 4, !dbg !914, !DIAssignID !943
    #dbg_assign(i32 0, !906, !DIExpression(DW_OP_LLVM_fragment, 736, 32), !943, ptr %30, !DIExpression(), !911)
  %31 = getelementptr inbounds nuw i8, ptr %2, i64 96, !dbg !916
  store i32 28672, ptr %31, align 16, !dbg !914, !DIAssignID !944
    #dbg_assign(i32 28672, !906, !DIExpression(DW_OP_LLVM_fragment, 768, 32), !944, ptr %31, !DIExpression(), !911)
  %32 = getelementptr inbounds nuw i8, ptr %2, i64 100, !dbg !916
  store i32 29184, ptr %32, align 4, !dbg !914, !DIAssignID !945
    #dbg_assign(i32 29184, !906, !DIExpression(DW_OP_LLVM_fragment, 800, 32), !945, ptr %32, !DIExpression(), !911)
  %33 = getelementptr inbounds nuw i8, ptr %2, i64 104, !dbg !916
  store i32 24, ptr %33, align 8, !dbg !914, !DIAssignID !946
    #dbg_assign(i32 24, !906, !DIExpression(DW_OP_LLVM_fragment, 832, 32), !946, ptr %33, !DIExpression(), !911)
  %34 = getelementptr inbounds nuw i8, ptr %2, i64 108, !dbg !916
  store i32 0, ptr %34, align 4, !dbg !914, !DIAssignID !947
    #dbg_assign(i32 0, !906, !DIExpression(DW_OP_LLVM_fragment, 864, 32), !947, ptr %34, !DIExpression(), !911)
  %35 = getelementptr inbounds nuw i8, ptr %2, i64 112, !dbg !916
  store i32 28672, ptr %35, align 16, !dbg !914, !DIAssignID !948
    #dbg_assign(i32 28672, !906, !DIExpression(DW_OP_LLVM_fragment, 896, 32), !948, ptr %35, !DIExpression(), !911)
  %36 = getelementptr inbounds nuw i8, ptr %2, i64 116, !dbg !916
  store i32 29184, ptr %36, align 4, !dbg !914, !DIAssignID !949
    #dbg_assign(i32 29184, !906, !DIExpression(DW_OP_LLVM_fragment, 928, 32), !949, ptr %36, !DIExpression(), !911)
  %37 = getelementptr inbounds nuw i8, ptr %2, i64 120, !dbg !916
  store i32 25, ptr %37, align 8, !dbg !914, !DIAssignID !950
    #dbg_assign(i32 25, !906, !DIExpression(DW_OP_LLVM_fragment, 960, 32), !950, ptr %37, !DIExpression(), !911)
  %38 = getelementptr inbounds nuw i8, ptr %2, i64 124, !dbg !916
  store i32 0, ptr %38, align 4, !dbg !914, !DIAssignID !951
    #dbg_assign(i32 0, !906, !DIExpression(DW_OP_LLVM_fragment, 992, 32), !951, ptr %38, !DIExpression(), !911)
  %39 = getelementptr inbounds nuw i8, ptr %2, i64 128, !dbg !916
  %40 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !952
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 512, !dbg !953
  %42 = load i32, ptr addrspace(271) %41, align 4, !dbg !953
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 516, !dbg !954
  %44 = load i32, ptr addrspace(271) %43, align 4, !dbg !954
  %45 = shl i32 %44, 16, !dbg !955
  %46 = or i32 %45, %42, !dbg !956
  store i32 %46, ptr %39, align 16, !dbg !914, !DIAssignID !957
    #dbg_assign(i32 %46, !906, !DIExpression(DW_OP_LLVM_fragment, 1024, 32), !957, ptr %39, !DIExpression(), !911)
  %47 = getelementptr inbounds nuw i8, ptr %2, i64 132, !dbg !916
  %48 = load i32, ptr addrspace(271) %41, align 4, !dbg !958
  %49 = sext i32 %48 to i64, !dbg !959
  %50 = load i32, ptr addrspace(271) %43, align 4, !dbg !960
  %51 = sext i32 %50 to i64, !dbg !961
  %52 = shl nsw i64 %51, 16, !dbg !962
  %53 = or i64 %52, %49, !dbg !963
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 520, !dbg !964
  %55 = load i32, ptr addrspace(271) %54, align 4, !dbg !964
  %56 = sext i32 %55 to i64, !dbg !965
  %57 = shl nsw i64 %56, 32, !dbg !966
  %58 = or i64 %53, %57, !dbg !967
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 524, !dbg !968
  %60 = load i32, ptr addrspace(271) %59, align 4, !dbg !968
  %61 = zext i32 %60 to i64, !dbg !969
  %62 = shl i64 %61, 48, !dbg !970
  %63 = or i64 %58, %62, !dbg !971
  %64 = lshr i64 %63, 32, !dbg !972
  %65 = trunc nuw i64 %64 to i32, !dbg !973
  store i32 %65, ptr %47, align 4, !dbg !914, !DIAssignID !974
    #dbg_assign(i32 %65, !906, !DIExpression(DW_OP_LLVM_fragment, 1056, 32), !974, ptr %47, !DIExpression(), !911)
  %66 = getelementptr inbounds nuw i8, ptr %2, i64 136, !dbg !916
  store i32 64, ptr %66, align 8, !dbg !914, !DIAssignID !975
    #dbg_assign(i32 64, !906, !DIExpression(DW_OP_LLVM_fragment, 1088, 32), !975, ptr %66, !DIExpression(), !911)
  %67 = getelementptr inbounds nuw i8, ptr %2, i64 140, !dbg !916
  store i32 0, ptr %67, align 4, !dbg !914, !DIAssignID !976
    #dbg_assign(i32 0, !906, !DIExpression(DW_OP_LLVM_fragment, 1120, 32), !976, ptr %67, !DIExpression(), !911)
  %68 = getelementptr inbounds nuw i8, ptr %2, i64 144, !dbg !916
  %69 = load i32, ptr addrspace(271) %41, align 4, !dbg !977
  %70 = load i32, ptr addrspace(271) %43, align 4, !dbg !978
  %71 = shl i32 %70, 16, !dbg !979
  %72 = or i32 %71, %69, !dbg !980
  store i32 %72, ptr %68, align 16, !dbg !914, !DIAssignID !981
    #dbg_assign(i32 %72, !906, !DIExpression(DW_OP_LLVM_fragment, 1152, 32), !981, ptr %68, !DIExpression(), !911)
  %73 = getelementptr inbounds nuw i8, ptr %2, i64 148, !dbg !916
  %74 = load i32, ptr addrspace(271) %41, align 4, !dbg !982
  %75 = sext i32 %74 to i64, !dbg !983
  %76 = load i32, ptr addrspace(271) %43, align 4, !dbg !984
  %77 = sext i32 %76 to i64, !dbg !985
  %78 = shl nsw i64 %77, 16, !dbg !986
  %79 = or i64 %78, %75, !dbg !987
  %80 = load i32, ptr addrspace(271) %54, align 4, !dbg !988
  %81 = sext i32 %80 to i64, !dbg !989
  %82 = shl nsw i64 %81, 32, !dbg !990
  %83 = or i64 %79, %82, !dbg !991
  %84 = load i32, ptr addrspace(271) %59, align 4, !dbg !992
  %85 = zext i32 %84 to i64, !dbg !993
  %86 = shl i64 %85, 48, !dbg !994
  %87 = or i64 %83, %86, !dbg !995
  %88 = lshr i64 %87, 32, !dbg !996
  %89 = trunc nuw i64 %88 to i32, !dbg !997
  store i32 %89, ptr %73, align 4, !dbg !914, !DIAssignID !998
    #dbg_assign(i32 %89, !906, !DIExpression(DW_OP_LLVM_fragment, 1184, 32), !998, ptr %73, !DIExpression(), !911)
  %90 = getelementptr inbounds nuw i8, ptr %2, i64 152, !dbg !916
  store i32 65, ptr %90, align 8, !dbg !914, !DIAssignID !999
    #dbg_assign(i32 65, !906, !DIExpression(DW_OP_LLVM_fragment, 1216, 32), !999, ptr %90, !DIExpression(), !911)
  %91 = getelementptr inbounds nuw i8, ptr %2, i64 156, !dbg !916
  store i32 0, ptr %91, align 4, !dbg !914, !DIAssignID !1000
    #dbg_assign(i32 0, !906, !DIExpression(DW_OP_LLVM_fragment, 1248, 32), !1000, ptr %91, !DIExpression(), !911)
  %92 = getelementptr inbounds nuw i8, ptr %2, i64 160, !dbg !916
  store i32 68, ptr %92, align 16, !dbg !914, !DIAssignID !1001
    #dbg_assign(i32 68, !906, !DIExpression(DW_OP_LLVM_fragment, 1280, 32), !1001, ptr %92, !DIExpression(), !911)
  %93 = getelementptr inbounds nuw i8, ptr %2, i64 164, !dbg !916
  store i32 0, ptr %93, align 4, !dbg !914, !DIAssignID !1002
    #dbg_assign(i32 0, !906, !DIExpression(DW_OP_LLVM_fragment, 1312, 32), !1002, ptr %93, !DIExpression(), !911)
  %94 = getelementptr inbounds nuw i8, ptr %2, i64 168, !dbg !916
  store i32 66, ptr %94, align 8, !dbg !914, !DIAssignID !1003
    #dbg_assign(i32 66, !906, !DIExpression(DW_OP_LLVM_fragment, 1344, 32), !1003, ptr %94, !DIExpression(), !911)
  %95 = getelementptr inbounds nuw i8, ptr %2, i64 172, !dbg !916
  store i32 0, ptr %95, align 4, !dbg !914, !DIAssignID !1004
    #dbg_assign(i32 0, !906, !DIExpression(DW_OP_LLVM_fragment, 1376, 32), !1004, ptr %95, !DIExpression(), !911)
  %96 = getelementptr inbounds nuw i8, ptr %2, i64 176, !dbg !916
  store i32 68, ptr %96, align 16, !dbg !914, !DIAssignID !1005
    #dbg_assign(i32 68, !906, !DIExpression(DW_OP_LLVM_fragment, 1408, 32), !1005, ptr %96, !DIExpression(), !911)
  %97 = getelementptr inbounds nuw i8, ptr %2, i64 180, !dbg !916
  store i32 0, ptr %97, align 4, !dbg !914, !DIAssignID !1006
    #dbg_assign(i32 0, !906, !DIExpression(DW_OP_LLVM_fragment, 1440, 32), !1006, ptr %97, !DIExpression(), !911)
  %98 = getelementptr inbounds nuw i8, ptr %2, i64 184, !dbg !916
  store i32 67, ptr %98, align 8, !dbg !914, !DIAssignID !1007
    #dbg_assign(i32 67, !906, !DIExpression(DW_OP_LLVM_fragment, 1472, 32), !1007, ptr %98, !DIExpression(), !911)
  %99 = getelementptr inbounds nuw i8, ptr %2, i64 188, !dbg !916
  store i32 0, ptr %99, align 4, !dbg !914, !DIAssignID !1008
    #dbg_assign(i32 0, !906, !DIExpression(DW_OP_LLVM_fragment, 1504, 32), !1008, ptr %99, !DIExpression(), !911)
  %100 = getelementptr inbounds nuw i8, ptr %2, i64 192, !dbg !916
  store i32 822083808, ptr %100, align 16, !dbg !914, !DIAssignID !1009
    #dbg_assign(i32 822083808, !906, !DIExpression(DW_OP_LLVM_fragment, 1536, 32), !1009, ptr %100, !DIExpression(), !911)
  %101 = getelementptr inbounds nuw i8, ptr %2, i64 196, !dbg !916
  store i32 1, ptr %101, align 4, !dbg !914, !DIAssignID !1010
    #dbg_assign(i32 1, !906, !DIExpression(DW_OP_LLVM_fragment, 1568, 32), !1010, ptr %101, !DIExpression(), !911)
  %102 = getelementptr inbounds nuw i8, ptr %2, i64 200, !dbg !916
  store i32 78, ptr %102, align 8, !dbg !914, !DIAssignID !1011
    #dbg_assign(i32 78, !906, !DIExpression(DW_OP_LLVM_fragment, 1600, 32), !1011, ptr %102, !DIExpression(), !911)
  %103 = getelementptr inbounds nuw i8, ptr %2, i64 204, !dbg !916
  store i32 0, ptr %103, align 4, !dbg !914, !DIAssignID !1012
    #dbg_assign(i32 0, !906, !DIExpression(DW_OP_LLVM_fragment, 1632, 32), !1012, ptr %103, !DIExpression(), !911)
  %104 = getelementptr inbounds nuw i8, ptr %2, i64 208, !dbg !916
  store i32 822083808, ptr %104, align 16, !dbg !914, !DIAssignID !1013
    #dbg_assign(i32 822083808, !906, !DIExpression(DW_OP_LLVM_fragment, 1664, 32), !1013, ptr %104, !DIExpression(), !911)
  %105 = getelementptr inbounds nuw i8, ptr %2, i64 212, !dbg !916
  store i32 1, ptr %105, align 4, !dbg !914, !DIAssignID !1014
    #dbg_assign(i32 1, !906, !DIExpression(DW_OP_LLVM_fragment, 1696, 32), !1014, ptr %105, !DIExpression(), !911)
  %106 = getelementptr inbounds nuw i8, ptr %2, i64 216, !dbg !916
  store i32 79, ptr %106, align 8, !dbg !914, !DIAssignID !1015
    #dbg_assign(i32 79, !906, !DIExpression(DW_OP_LLVM_fragment, 1728, 32), !1015, ptr %106, !DIExpression(), !911)
  %107 = getelementptr inbounds nuw i8, ptr %2, i64 220, !dbg !916
  store i32 0, ptr %107, align 4, !dbg !914, !DIAssignID !1016
    #dbg_assign(i32 0, !906, !DIExpression(DW_OP_LLVM_fragment, 1760, 32), !1016, ptr %107, !DIExpression(), !911)
  %108 = getelementptr inbounds nuw i8, ptr %2, i64 224, !dbg !916
  store i32 %3, ptr %108, align 16, !dbg !914, !DIAssignID !1017
    #dbg_assign(i32 %0, !906, !DIExpression(DW_OP_constu, 327692, DW_OP_or, DW_OP_stack_value, DW_OP_LLVM_fragment, 1792, 32), !1017, ptr %108, !DIExpression(), !911)
  %109 = getelementptr inbounds nuw i8, ptr %2, i64 228, !dbg !916
  %110 = ashr i32 %0, 31, !dbg !1018
  store i32 %110, ptr %109, align 4, !dbg !914, !DIAssignID !1019
    #dbg_assign(i32 %110, !906, !DIExpression(DW_OP_LLVM_fragment, 1824, 32), !1019, ptr %109, !DIExpression(), !911)
  %111 = getelementptr inbounds nuw i8, ptr %2, i64 232, !dbg !916
  store i32 71, ptr %111, align 8, !dbg !914, !DIAssignID !1020
    #dbg_assign(i32 71, !906, !DIExpression(DW_OP_LLVM_fragment, 1856, 32), !1020, ptr %111, !DIExpression(), !911)
  %112 = getelementptr inbounds nuw i8, ptr %2, i64 236, !dbg !916
  store i32 0, ptr %112, align 4, !dbg !914, !DIAssignID !1021
    #dbg_assign(i32 0, !906, !DIExpression(DW_OP_LLVM_fragment, 1888, 32), !1021, ptr %112, !DIExpression(), !911)
  %113 = getelementptr inbounds nuw i8, ptr %2, i64 240, !dbg !916
  store i32 %3, ptr %113, align 16, !dbg !914, !DIAssignID !1022
    #dbg_assign(i32 %0, !906, !DIExpression(DW_OP_constu, 327692, DW_OP_or, DW_OP_stack_value, DW_OP_LLVM_fragment, 1920, 32), !1022, ptr %113, !DIExpression(), !911)
  %114 = getelementptr inbounds nuw i8, ptr %2, i64 244, !dbg !916
  store i32 %110, ptr %114, align 4, !dbg !914, !DIAssignID !1023
    #dbg_assign(i32 %110, !906, !DIExpression(DW_OP_LLVM_fragment, 1952, 32), !1023, ptr %114, !DIExpression(), !911)
  %115 = getelementptr inbounds nuw i8, ptr %2, i64 248, !dbg !916
  store i32 72, ptr %115, align 8, !dbg !914, !DIAssignID !1024
    #dbg_assign(i32 72, !906, !DIExpression(DW_OP_LLVM_fragment, 1984, 32), !1024, ptr %115, !DIExpression(), !911)
  %116 = getelementptr inbounds nuw i8, ptr %2, i64 252, !dbg !916
  store i32 0, ptr %116, align 4, !dbg !914, !DIAssignID !1025
    #dbg_assign(i32 0, !906, !DIExpression(DW_OP_LLVM_fragment, 2016, 32), !1025, ptr %116, !DIExpression(), !911)
  %117 = getelementptr inbounds nuw i8, ptr %2, i64 256, !dbg !916
  store i32 96, ptr %117, align 16, !dbg !914, !DIAssignID !1026
    #dbg_assign(i32 96, !906, !DIExpression(DW_OP_LLVM_fragment, 2048, 32), !1026, ptr %117, !DIExpression(), !911)
  %118 = getelementptr inbounds nuw i8, ptr %2, i64 260, !dbg !916
  store i32 0, ptr %118, align 4, !dbg !914, !DIAssignID !1027
    #dbg_assign(i32 0, !906, !DIExpression(DW_OP_LLVM_fragment, 2080, 32), !1027, ptr %118, !DIExpression(), !911)
  %119 = getelementptr inbounds nuw i8, ptr %2, i64 264, !dbg !916
  store i32 20, ptr %119, align 8, !dbg !914, !DIAssignID !1028
    #dbg_assign(i32 20, !906, !DIExpression(DW_OP_LLVM_fragment, 2112, 32), !1028, ptr %119, !DIExpression(), !911)
  %120 = getelementptr inbounds nuw i8, ptr %2, i64 268, !dbg !916
  store i32 0, ptr %120, align 4, !dbg !914, !DIAssignID !1029
    #dbg_assign(i32 0, !906, !DIExpression(DW_OP_LLVM_fragment, 2144, 32), !1029, ptr %120, !DIExpression(), !911)
  %121 = getelementptr inbounds nuw i8, ptr %2, i64 272, !dbg !916
  store i32 96, ptr %121, align 16, !dbg !914, !DIAssignID !1030
    #dbg_assign(i32 96, !906, !DIExpression(DW_OP_LLVM_fragment, 2176, 32), !1030, ptr %121, !DIExpression(), !911)
  %122 = getelementptr inbounds nuw i8, ptr %2, i64 276, !dbg !916
  store i32 0, ptr %122, align 4, !dbg !914, !DIAssignID !1031
    #dbg_assign(i32 0, !906, !DIExpression(DW_OP_LLVM_fragment, 2208, 32), !1031, ptr %122, !DIExpression(), !911)
  %123 = getelementptr inbounds nuw i8, ptr %2, i64 280, !dbg !916
  store i32 21, ptr %123, align 8, !dbg !914, !DIAssignID !1032
    #dbg_assign(i32 21, !906, !DIExpression(DW_OP_LLVM_fragment, 2240, 32), !1032, ptr %123, !DIExpression(), !911)
  %124 = getelementptr inbounds nuw i8, ptr %2, i64 284, !dbg !916
  store i32 0, ptr %124, align 4, !dbg !914, !DIAssignID !1033
    #dbg_assign(i32 0, !906, !DIExpression(DW_OP_LLVM_fragment, 2272, 32), !1033, ptr %124, !DIExpression(), !911)
  %125 = getelementptr inbounds nuw i8, ptr %2, i64 288, !dbg !916
  store i32 0, ptr %125, align 16, !dbg !914, !DIAssignID !1034
    #dbg_assign(i32 0, !906, !DIExpression(DW_OP_LLVM_fragment, 2304, 32), !1034, ptr %125, !DIExpression(), !911)
  %126 = getelementptr inbounds nuw i8, ptr %2, i64 292, !dbg !916
  store i32 0, ptr %126, align 4, !dbg !914, !DIAssignID !1035
    #dbg_assign(i32 0, !906, !DIExpression(DW_OP_LLVM_fragment, 2336, 32), !1035, ptr %126, !DIExpression(), !911)
  %127 = getelementptr inbounds nuw i8, ptr %2, i64 296, !dbg !916
  store i32 8, ptr %127, align 8, !dbg !914, !DIAssignID !1036
    #dbg_assign(i32 8, !906, !DIExpression(DW_OP_LLVM_fragment, 2368, 32), !1036, ptr %127, !DIExpression(), !911)
  %128 = getelementptr inbounds nuw i8, ptr %2, i64 300, !dbg !916
  store i32 0, ptr %128, align 4, !dbg !914, !DIAssignID !1037
    #dbg_assign(i32 0, !906, !DIExpression(DW_OP_LLVM_fragment, 2400, 32), !1037, ptr %128, !DIExpression(), !911)
  %129 = getelementptr inbounds nuw i8, ptr %2, i64 304, !dbg !916
  store i32 0, ptr %129, align 16, !dbg !914, !DIAssignID !1038
    #dbg_assign(i32 0, !906, !DIExpression(DW_OP_LLVM_fragment, 2432, 32), !1038, ptr %129, !DIExpression(), !911)
  %130 = getelementptr inbounds nuw i8, ptr %2, i64 308, !dbg !916
  store i32 0, ptr %130, align 4, !dbg !914, !DIAssignID !1039
    #dbg_assign(i32 0, !906, !DIExpression(DW_OP_LLVM_fragment, 2464, 32), !1039, ptr %130, !DIExpression(), !911)
  %131 = getelementptr inbounds nuw i8, ptr %2, i64 312, !dbg !916
  store i32 9, ptr %131, align 8, !dbg !914, !DIAssignID !1040
    #dbg_assign(i32 9, !906, !DIExpression(DW_OP_LLVM_fragment, 2496, 32), !1040, ptr %131, !DIExpression(), !911)
  %132 = getelementptr inbounds nuw i8, ptr %2, i64 316, !dbg !916
  store i32 0, ptr %132, align 4, !dbg !914, !DIAssignID !1041
    #dbg_assign(i32 0, !906, !DIExpression(DW_OP_LLVM_fragment, 2528, 32), !1041, ptr %132, !DIExpression(), !911)
  %133 = getelementptr inbounds nuw i8, ptr %2, i64 320, !dbg !916
  store i32 0, ptr %133, align 16, !dbg !914, !DIAssignID !1042
    #dbg_assign(i32 0, !906, !DIExpression(DW_OP_LLVM_fragment, 2560, 32), !1042, ptr %133, !DIExpression(), !911)
  %134 = getelementptr inbounds nuw i8, ptr %2, i64 324, !dbg !916
  store i32 0, ptr %134, align 4, !dbg !914, !DIAssignID !1043
    #dbg_assign(i32 0, !906, !DIExpression(DW_OP_LLVM_fragment, 2592, 32), !1043, ptr %134, !DIExpression(), !911)
  %135 = getelementptr inbounds nuw i8, ptr %2, i64 328, !dbg !916
  store i32 74, ptr %135, align 8, !dbg !914, !DIAssignID !1044
    #dbg_assign(i32 74, !906, !DIExpression(DW_OP_LLVM_fragment, 2624, 32), !1044, ptr %135, !DIExpression(), !911)
  %136 = getelementptr inbounds nuw i8, ptr %2, i64 332, !dbg !916
  store i32 0, ptr %136, align 4, !dbg !914, !DIAssignID !1045
    #dbg_assign(i32 0, !906, !DIExpression(DW_OP_LLVM_fragment, 2656, 32), !1045, ptr %136, !DIExpression(), !911)
  %137 = getelementptr inbounds nuw i8, ptr %2, i64 336, !dbg !916
  store i32 0, ptr %137, align 16, !dbg !914, !DIAssignID !1046
    #dbg_assign(i32 0, !906, !DIExpression(DW_OP_LLVM_fragment, 2688, 32), !1046, ptr %137, !DIExpression(), !911)
  %138 = getelementptr inbounds nuw i8, ptr %2, i64 340, !dbg !916
  store i32 0, ptr %138, align 4, !dbg !914, !DIAssignID !1047
    #dbg_assign(i32 0, !906, !DIExpression(DW_OP_LLVM_fragment, 2720, 32), !1047, ptr %138, !DIExpression(), !911)
  %139 = getelementptr inbounds nuw i8, ptr %2, i64 344, !dbg !916
  store i32 75, ptr %139, align 8, !dbg !914, !DIAssignID !1048
    #dbg_assign(i32 75, !906, !DIExpression(DW_OP_LLVM_fragment, 2752, 32), !1048, ptr %139, !DIExpression(), !911)
  %140 = getelementptr inbounds nuw i8, ptr %2, i64 348, !dbg !916
  store i32 0, ptr %140, align 4, !dbg !914, !DIAssignID !1049
    #dbg_assign(i32 0, !906, !DIExpression(DW_OP_LLVM_fragment, 2784, 32), !1049, ptr %140, !DIExpression(), !911)
  %141 = getelementptr inbounds nuw i8, ptr %2, i64 352, !dbg !916
  store i32 1, ptr %141, align 16, !dbg !914, !DIAssignID !1050
    #dbg_assign(i32 1, !906, !DIExpression(DW_OP_LLVM_fragment, 2816, 32), !1050, ptr %141, !DIExpression(), !911)
  %142 = getelementptr inbounds nuw i8, ptr %2, i64 356, !dbg !916
  store i32 0, ptr %142, align 4, !dbg !914, !DIAssignID !1051
    #dbg_assign(i32 0, !906, !DIExpression(DW_OP_LLVM_fragment, 2848, 32), !1051, ptr %142, !DIExpression(), !911)
  %143 = getelementptr inbounds nuw i8, ptr %2, i64 360, !dbg !916
  store i32 70, ptr %143, align 8, !dbg !914, !DIAssignID !1052
    #dbg_assign(i32 70, !906, !DIExpression(DW_OP_LLVM_fragment, 2880, 32), !1052, ptr %143, !DIExpression(), !911)
  %144 = getelementptr inbounds nuw i8, ptr %2, i64 364, !dbg !916
  store i32 0, ptr %144, align 4, !dbg !914, !DIAssignID !1053
    #dbg_assign(i32 0, !906, !DIExpression(DW_OP_LLVM_fragment, 2912, 32), !1053, ptr %144, !DIExpression(), !911)
  call void @Dma_AddData(ptr noundef nonnull %2, i32 noundef 368) #14, !dbg !1054
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #16, !dbg !1055
  ret void, !dbg !1056
}

; Function Attrs: noimplicitfloat
declare !dbg !1057 dso_local ptr @Dma_BeginDirect() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1061 dso_local ptr @memcpy(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1066 dso_local void @Dma_EndDirect(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Ot_AddRestoreEnv() local_unnamed_addr #0 !dbg !888 {
  %1 = alloca [36 x i32], align 16, !DIAssignID !1069
    #dbg_assign(i1 poison, !887, !DIExpression(), !1069, ptr %1, !DIExpression(), !1070)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #16, !dbg !1071
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(144) %1, ptr noundef nonnull align 16 dereferenceable(144) @__const.Ot_AddRestoreEnv.pkt, i64 144, i1 false), !dbg !1072, !DIAssignID !1073
    #dbg_assign(i1 poison, !887, !DIExpression(), !1073, ptr %1, !DIExpression(), !1070)
  call void @Dma_AddData(ptr noundef nonnull %1, i32 noundef 144) #14, !dbg !1074
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #16, !dbg !1075
  ret void, !dbg !1076
}

; Function Attrs: noimplicitfloat
declare !dbg !1077 dso_local void @Dma_AddData(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #11

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @Ot_Stub102C60() local_unnamed_addr #3 !dbg !1078 {
  ret i32 0, !dbg !1079
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @Ot_Stub102C68() local_unnamed_addr #3 !dbg !1080 {
  ret i32 0, !dbg !1081
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 -2147483648, 2147483632) i32 @Ot_GetCapacity() local_unnamed_addr #12 !dbg !1082 {
  %1 = load ptr addrspace(271), ptr @gOtCur, align 4, !dbg !1083
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !1085
  br i1 %2, label %14, label %3, !dbg !1086

3:                                                ; preds = %0
  %4 = load ptr addrspace(271), ptr @gOt, align 4, !dbg !1087
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !1089
  br i1 %5, label %14, label %6, !dbg !1090

6:                                                ; preds = %3
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 56, !dbg !1091
  %8 = load ptr addrspace(271), ptr addrspace(271) %7, align 8, !dbg !1091
  %9 = icmp eq ptr addrspace(271) %8, null, !dbg !1093
  br i1 %9, label %14, label %10, !dbg !1094

10:                                               ; preds = %6
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 64, !dbg !1095
  %12 = load i32, ptr addrspace(271) %11, align 8, !dbg !1095
  %13 = add nsw i32 %12, -16, !dbg !1096
  br label %14, !dbg !1097

14:                                               ; preds = %6, %3, %0, %10
  %15 = phi i32 [ %13, %10 ], [ 0, %0 ], [ 0, %3 ], [ 0, %6 ], !dbg !1098
  ret i32 %15, !dbg !1099
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @Ot_NewHead(i32 noundef %0) local_unnamed_addr #4 !dbg !274 {
    #dbg_value(i32 %0, !273, !DIExpression(), !1100)
  %2 = load ptr addrspace(271), ptr @gOtCur, align 4, !dbg !1101
    #dbg_value(ptr addrspace(271) %2, !279, !DIExpression(), !1100)
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 64, !dbg !1102
  store ptr addrspace(271) %3, ptr @gOtCur, align 4, !dbg !1103
  store i32 536870915, ptr addrspace(271) %2, align 4, !dbg !1104
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 8, !dbg !1105
  store i32 268435456, ptr addrspace(271) %4, align 4, !dbg !1106
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 12, !dbg !1107
  store i32 1342177283, ptr addrspace(271) %5, align 4, !dbg !1108
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 16, !dbg !1109
  store i64 1152921504606879746, ptr addrspace(271) %6, align 8, !dbg !1110
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 24, !dbg !1111
  store i64 14, ptr addrspace(271) %7, align 8, !dbg !1112
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 40, !dbg !1113
  store i64 66, ptr addrspace(271) %8, align 8, !dbg !1114
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 56, !dbg !1115
  store i64 67, ptr addrspace(271) %9, align 8, !dbg !1116
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 4, !dbg !1117
  store i32 0, ptr addrspace(271) %10, align 4, !dbg !1118
  %11 = load ptr addrspace(271), ptr @gOt, align 4, !dbg !1119
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 16, !dbg !1120
  %13 = getelementptr inbounds i64, ptr addrspace(271) %12, i32 %0, !dbg !1119
  %14 = load i64, ptr addrspace(271) %13, align 8, !dbg !1121
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 32, !dbg !1122
  store i64 %14, ptr addrspace(271) %15, align 8, !dbg !1123
  %16 = load ptr addrspace(271), ptr @gOt, align 4, !dbg !1124
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 32, !dbg !1125
  %18 = getelementptr inbounds i64, ptr addrspace(271) %17, i32 %0, !dbg !1124
  %19 = load i64, ptr addrspace(271) %18, align 8, !dbg !1126
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 48, !dbg !1127
  store i64 %19, ptr addrspace(271) %20, align 8, !dbg !1128
  %21 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !1129
  ret ptr %21, !dbg !1130
}

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write)
declare void @llvm.assume(i1 noundef) #13

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #6 = { nofree noimplicitfloat norecurse nosync nounwind memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #7 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #8 = { nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #9 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #10 = { nofree noimplicitfloat norecurse nosync nounwind memory(write, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #11 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #12 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #13 = { nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write) }
attributes #14 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #15 = { nobuiltin noimplicitfloat "no-builtins" }
attributes #16 = { nounwind }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!38, !39, !40, !41, !42, !43, !44}
!llvm.ident = !{!45}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !2, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/port/build/gen/src/src/sys/gfx_ot.c", directory: "/src")
!2 = !{!3, !7, !8, !10, !21}
!3 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 32)
!4 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !5, line: 14, baseType: !6)
!5 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!6 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!7 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !8, size: 32)
!8 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !5, line: 20, baseType: !9)
!9 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!10 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !11, size: 32)
!11 = !DIDerivedType(tag: DW_TAG_typedef, name: "OtSlot", file: !12, line: 35, baseType: !13)
!12 = !DIFile(filename: "include/sys/gfx_ot.h", directory: "/src")
!13 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "OtSlot", file: !12, line: 33, size: 128, elements: !14)
!14 = !{!15}
!15 = !DIDerivedType(tag: DW_TAG_member, name: "layer", scope: !13, file: !12, line: 34, baseType: !16, size: 128)
!16 = !DICompositeType(tag: DW_TAG_array_type, baseType: !17, size: 128, elements: !35)
!17 = !DIDerivedType(tag: DW_TAG_typedef, name: "OtEntry", file: !12, line: 30, baseType: !18)
!18 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "OtEntry", file: !12, line: 27, size: 64, elements: !19)
!19 = !{!20, !37}
!20 = !DIDerivedType(tag: DW_TAG_member, name: "head", scope: !18, file: !12, line: 28, baseType: !21, size: 32)
!21 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !22, size: 32)
!22 = !DIDerivedType(tag: DW_TAG_typedef, name: "OtPrim", file: !12, line: 24, baseType: !23)
!23 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "OtPrim", file: !12, line: 19, size: 128, elements: !24)
!24 = !{!25, !28, !29, !31}
!25 = !DIDerivedType(tag: DW_TAG_member, name: "qwc", scope: !23, file: !12, line: 20, baseType: !26, size: 16)
!26 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !5, line: 16, baseType: !27)
!27 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!28 = !DIDerivedType(tag: DW_TAG_member, name: "tagId", scope: !23, file: !12, line: 21, baseType: !26, size: 16, offset: 16)
!29 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !23, file: !12, line: 22, baseType: !30, size: 32, offset: 32)
!30 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !23, size: 32)
!31 = !DIDerivedType(tag: DW_TAG_member, name: "vif", scope: !23, file: !12, line: 23, baseType: !32, size: 64, offset: 64)
!32 = !DICompositeType(tag: DW_TAG_array_type, baseType: !33, size: 64, elements: !35)
!33 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !5, line: 18, baseType: !34)
!34 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!35 = !{!36}
!36 = !DISubrange(count: 2)
!37 = !DIDerivedType(tag: DW_TAG_member, name: "tail", scope: !18, file: !12, line: 29, baseType: !21, size: 32, offset: 32)
!38 = !{i32 7, !"Dwarf Version", i32 4}
!39 = !{i32 2, !"Debug Info Version", i32 3}
!40 = !{i32 1, !"wchar_size", i32 2}
!41 = !{i32 8, !"PIC Level", i32 2}
!42 = !{i32 7, !"uwtable", i32 2}
!43 = !{i32 1, !"MaxTLSAlign", i32 65536}
!44 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!45 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!46 = distinct !DISubprogram(name: "Ot_Init", scope: !47, file: !47, line: 55, type: !48, scopeLine: 55, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !50, keyInstructions: true)
!47 = !DIFile(filename: "port/build/gen/src/src/sys/gfx_ot.c", directory: "/src")
!48 = !DISubroutineType(types: !49)
!49 = !{null}
!50 = !{!51, !53}
!51 = !DILocalVariable(name: "buf", scope: !46, file: !47, line: 56, type: !52)
!52 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!53 = !DILocalVariable(name: "__r2l1", scope: !54, file: !47, line: 62, type: !55)
!54 = distinct !DILexicalBlock(scope: !46, file: !47, line: 62, column: 12)
!55 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !5, line: 17, baseType: !56)
!56 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!57 = !DILocation(line: 58, column: 11, scope: !46, atomGroup: 1, atomRank: 3)
!58 = !DILocation(line: 58, column: 11, scope: !46, atomGroup: 1, atomRank: 2)
!59 = !DILocation(line: 58, column: 9, scope: !46, atomGroup: 1, atomRank: 1)
!60 = !DILocation(line: 59, column: 5, scope: !46)
!61 = !DILocalVariable(name: "size", arg: 1, scope: !62, file: !47, line: 339, type: !55)
!62 = distinct !DISubprogram(name: "Ot_Align64", scope: !47, file: !47, line: 339, type: !63, scopeLine: 339, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !65, keyInstructions: true)
!63 = !DISubroutineType(types: !64)
!64 = !{!55, !55}
!65 = !{!61}
!66 = !DILocation(line: 0, scope: !62, inlinedAt: !67)
!67 = distinct !DILocation(line: 60, column: 20, scope: !46)
!68 = !DILocation(line: 60, column: 5, scope: !46)
!69 = !DILocation(line: 60, column: 10, scope: !46)
!70 = !DILocation(line: 60, column: 18, scope: !46, atomGroup: 2, atomRank: 1)
!71 = !DILocation(line: 61, column: 5, scope: !46)
!72 = !DILocation(line: 61, column: 10, scope: !46)
!73 = !DILocation(line: 61, column: 18, scope: !46)
!74 = !DILocation(line: 61, column: 18, scope: !46, atomGroup: 3, atomRank: 2)
!75 = !DILocation(line: 61, column: 18, scope: !46, atomGroup: 3, atomRank: 1)
!76 = !DILocation(line: 62, column: 47, scope: !54)
!77 = !DILocation(line: 62, column: 52, scope: !54)
!78 = !DILocation(line: 62, column: 60, scope: !54)
!79 = !DILocation(line: 0, scope: !62, inlinedAt: !80)
!80 = distinct !DILocation(line: 62, column: 36, scope: !54)
!81 = !DILocation(line: 340, column: 14, scope: !82, inlinedAt: !80)
!82 = distinct !DILexicalBlock(scope: !62, file: !47, line: 340, column: 9)
!83 = !DILocation(line: 340, column: 14, scope: !82, inlinedAt: !80, atomGroup: 1, atomRank: 2)
!84 = !DILocation(line: 340, column: 14, scope: !82, inlinedAt: !80, atomGroup: 1, atomRank: 1)
!85 = !DILocation(line: 341, column: 21, scope: !86, inlinedAt: !80)
!86 = distinct !DILexicalBlock(scope: !82, file: !47, line: 340, column: 22)
!87 = !DILocation(line: 341, column: 26, scope: !86, inlinedAt: !80)
!88 = !DILocation(line: 341, column: 31, scope: !86, inlinedAt: !80, atomGroup: 2, atomRank: 2)
!89 = !DILocation(line: 342, column: 5, scope: !86, inlinedAt: !80)
!90 = !DILocation(line: 0, scope: !54)
!91 = !DILocation(line: 62, column: 102, scope: !54, atomGroup: 4, atomRank: 2)
!92 = !DILocation(line: 0, scope: !46)
!93 = !DILocation(line: 63, column: 5, scope: !46)
!94 = !DILocation(line: 64, column: 23, scope: !46)
!95 = !DILocation(line: 64, column: 28, scope: !46)
!96 = !DILocalVariable(name: "buf", arg: 1, scope: !97, file: !47, line: 271, type: !100)
!97 = distinct !DISubprogram(name: "Ot_SetBuffer", scope: !47, file: !47, line: 271, type: !98, scopeLine: 271, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !101, keyInstructions: true)
!98 = !DISubroutineType(types: !99)
!99 = !{null, !100, !55}
!100 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!101 = !{!96, !102}
!102 = !DILocalVariable(name: "size", arg: 2, scope: !97, file: !47, line: 271, type: !55)
!103 = !DILocation(line: 0, scope: !97, inlinedAt: !104)
!104 = distinct !DILocation(line: 64, column: 5, scope: !46)
!105 = !DILocation(line: 272, column: 16, scope: !97, inlinedAt: !104, atomGroup: 1, atomRank: 2)
!106 = !DILocation(line: 272, column: 10, scope: !97, inlinedAt: !104)
!107 = !DILocation(line: 272, column: 14, scope: !97, inlinedAt: !104, atomGroup: 1, atomRank: 1)
!108 = !DILocation(line: 273, column: 74, scope: !97, inlinedAt: !104, atomGroup: 2, atomRank: 2)
!109 = !DILocation(line: 273, column: 5, scope: !97, inlinedAt: !104)
!110 = !DILocation(line: 273, column: 19, scope: !97, inlinedAt: !104, atomGroup: 2, atomRank: 1)
!111 = !DILocation(line: 274, column: 21, scope: !97, inlinedAt: !104)
!112 = !DILocation(line: 274, column: 35, scope: !97, inlinedAt: !104, atomGroup: 3, atomRank: 2)
!113 = !DILocation(line: 274, column: 5, scope: !97, inlinedAt: !104)
!114 = !DILocation(line: 274, column: 19, scope: !97, inlinedAt: !104, atomGroup: 3, atomRank: 1)
!115 = !DILocation(line: 275, column: 21, scope: !97, inlinedAt: !104)
!116 = !DILocation(line: 275, column: 35, scope: !97, inlinedAt: !104, atomGroup: 4, atomRank: 2)
!117 = !DILocation(line: 275, column: 5, scope: !97, inlinedAt: !104)
!118 = !DILocation(line: 275, column: 19, scope: !97, inlinedAt: !104, atomGroup: 4, atomRank: 1)
!119 = !DILocation(line: 276, column: 16, scope: !97, inlinedAt: !104)
!120 = !DILocation(line: 276, column: 16, scope: !97, inlinedAt: !104, atomGroup: 5, atomRank: 2)
!121 = !DILocation(line: 276, column: 14, scope: !97, inlinedAt: !104, atomGroup: 5, atomRank: 1)
!122 = !DILocation(line: 277, column: 12, scope: !97, inlinedAt: !104)
!123 = !DILocation(line: 277, column: 12, scope: !97, inlinedAt: !104, atomGroup: 6, atomRank: 2)
!124 = !DILocation(line: 277, column: 10, scope: !97, inlinedAt: !104, atomGroup: 6, atomRank: 1)
!125 = !DILocation(line: 278, column: 15, scope: !97, inlinedAt: !104)
!126 = !DILocation(line: 278, column: 15, scope: !97, inlinedAt: !104, atomGroup: 7, atomRank: 2)
!127 = !DILocation(line: 278, column: 13, scope: !97, inlinedAt: !104, atomGroup: 7, atomRank: 1)
!128 = !DILocation(line: 88, column: 19, scope: !129, inlinedAt: !130)
!129 = distinct !DISubprogram(name: "Ot_ResetCursor", scope: !47, file: !47, line: 87, type: !48, scopeLine: 87, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!130 = distinct !DILocation(line: 65, column: 5, scope: !46)
!131 = !DILocation(line: 88, column: 19, scope: !129, inlinedAt: !130, atomGroup: 1, atomRank: 2)
!132 = !DILocation(line: 88, column: 12, scope: !129, inlinedAt: !130, atomGroup: 1, atomRank: 1)
!133 = !DILocation(line: 66, column: 5, scope: !46)
!134 = !DILocation(line: 67, column: 21, scope: !46)
!135 = !DILocalVariable(name: "count", arg: 2, scope: !136, file: !47, line: 118, type: !55)
!136 = distinct !DISubprogram(name: "Ot_ResetEntries", scope: !47, file: !47, line: 118, type: !137, scopeLine: 118, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !140, keyInstructions: true)
!137 = !DISubroutineType(types: !138)
!138 = !{!55, !139, !55}
!139 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !17, size: 64)
!140 = !{!141, !135, !142, !144}
!141 = !DILocalVariable(name: "entry", arg: 1, scope: !136, file: !47, line: 118, type: !139)
!142 = !DILocalVariable(name: "tail", scope: !136, file: !47, line: 119, type: !143)
!143 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !21, size: 32)
!144 = !DILocalVariable(name: "i", scope: !136, file: !47, line: 120, type: !55)
!145 = !DILocation(line: 0, scope: !136, inlinedAt: !146)
!146 = distinct !DILocation(line: 67, column: 5, scope: !46)
!147 = !DILocation(line: 119, column: 61, scope: !136, inlinedAt: !146, atomGroup: 1, atomRank: 3)
!148 = !DILocation(line: 119, column: 53, scope: !136, inlinedAt: !146, atomGroup: 1, atomRank: 2)
!149 = !DILocation(line: 122, column: 5, scope: !136, inlinedAt: !146)
!150 = !DILocation(line: 123, column: 24, scope: !151, inlinedAt: !146, atomGroup: 5, atomRank: 2)
!151 = distinct !DILexicalBlock(scope: !152, file: !47, line: 122, column: 44)
!152 = distinct !DILexicalBlock(scope: !136, file: !47, line: 122, column: 5)
!153 = !DILocation(line: 123, column: 15, scope: !151, inlinedAt: !146, atomGroup: 5, atomRank: 1)
!154 = !DILocation(line: 124, column: 14, scope: !151, inlinedAt: !146, atomGroup: 6, atomRank: 2)
!155 = !DILocation(line: 122, column: 38, scope: !152, inlinedAt: !146, atomGroup: 8, atomRank: 2)
!156 = !DILocation(line: 123, column: 24, scope: !151, inlinedAt: !146, atomGroup: 66, atomRank: 2)
!157 = !DILocation(line: 123, column: 15, scope: !151, inlinedAt: !146, atomGroup: 66, atomRank: 1)
!158 = !DILocation(line: 124, column: 14, scope: !151, inlinedAt: !146, atomGroup: 67, atomRank: 2)
!159 = !DILocation(line: 122, column: 38, scope: !152, inlinedAt: !146, atomGroup: 69, atomRank: 2)
!160 = !DILocation(line: 123, column: 24, scope: !151, inlinedAt: !146, atomGroup: 72, atomRank: 2)
!161 = !DILocation(line: 123, column: 15, scope: !151, inlinedAt: !146, atomGroup: 72, atomRank: 1)
!162 = !DILocation(line: 124, column: 14, scope: !151, inlinedAt: !146, atomGroup: 73, atomRank: 2)
!163 = !DILocation(line: 122, column: 38, scope: !152, inlinedAt: !146, atomGroup: 75, atomRank: 2)
!164 = !DILocation(line: 123, column: 24, scope: !151, inlinedAt: !146, atomGroup: 78, atomRank: 2)
!165 = !DILocation(line: 123, column: 15, scope: !151, inlinedAt: !146, atomGroup: 78, atomRank: 1)
!166 = !DILocation(line: 124, column: 14, scope: !151, inlinedAt: !146, atomGroup: 79, atomRank: 2)
!167 = !DILocation(line: 122, column: 38, scope: !152, inlinedAt: !146, atomGroup: 81, atomRank: 2)
!168 = !DILocation(line: 123, column: 24, scope: !151, inlinedAt: !146, atomGroup: 84, atomRank: 2)
!169 = !DILocation(line: 123, column: 15, scope: !151, inlinedAt: !146, atomGroup: 84, atomRank: 1)
!170 = !DILocation(line: 124, column: 14, scope: !151, inlinedAt: !146, atomGroup: 85, atomRank: 2)
!171 = !DILocation(line: 122, column: 38, scope: !152, inlinedAt: !146, atomGroup: 87, atomRank: 2)
!172 = !DILocation(line: 123, column: 24, scope: !151, inlinedAt: !146, atomGroup: 90, atomRank: 2)
!173 = !DILocation(line: 123, column: 15, scope: !151, inlinedAt: !146, atomGroup: 90, atomRank: 1)
!174 = !DILocation(line: 124, column: 14, scope: !151, inlinedAt: !146, atomGroup: 91, atomRank: 2)
!175 = !DILocation(line: 122, column: 29, scope: !152, inlinedAt: !146, atomGroup: 92, atomRank: 2)
!176 = !DILocation(line: 122, column: 38, scope: !152, inlinedAt: !146, atomGroup: 93, atomRank: 2)
!177 = !DILocation(line: 122, column: 19, scope: !152, inlinedAt: !146, atomGroup: 94, atomRank: 1)
!178 = !DILocation(line: 122, column: 5, scope: !136, inlinedAt: !146, atomGroup: 95, atomRank: 1)
!179 = distinct !{!179, !149, !180}
!180 = !DILocation(line: 125, column: 5, scope: !136, inlinedAt: !146)
!181 = !DILocation(line: 68, column: 1, scope: !46, atomGroup: 6, atomRank: 1)
!182 = !DISubprogram(name: "Heap_Alloc", scope: !183, file: !183, line: 23, type: !184, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!183 = !DIFile(filename: "include/sys/heap.h", directory: "/src")
!184 = !DISubroutineType(types: !185)
!185 = !{!100, !55, !33, !55, !55}
!186 = !DISubprogram(name: "memset", scope: !47, file: !47, line: 38, type: !187, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!187 = !DISubroutineType(types: !188)
!188 = !{!100, !100, !55, !33}
!189 = !DILocation(line: 0, scope: !62)
!190 = !DILocation(line: 340, column: 14, scope: !82)
!191 = !DILocation(line: 340, column: 14, scope: !82, atomGroup: 1, atomRank: 2)
!192 = !DILocation(line: 340, column: 14, scope: !82, atomGroup: 1, atomRank: 1)
!193 = !DILocation(line: 341, column: 21, scope: !86)
!194 = !DILocation(line: 341, column: 26, scope: !86)
!195 = !DILocation(line: 341, column: 31, scope: !86, atomGroup: 2, atomRank: 2)
!196 = !DILocation(line: 342, column: 5, scope: !86)
!197 = !DILocation(line: 343, column: 5, scope: !62, atomGroup: 3, atomRank: 1)
!198 = !DILocation(line: 0, scope: !97)
!199 = !DILocation(line: 272, column: 16, scope: !97, atomGroup: 1, atomRank: 2)
!200 = !DILocation(line: 272, column: 5, scope: !97)
!201 = !DILocation(line: 272, column: 10, scope: !97)
!202 = !DILocation(line: 272, column: 14, scope: !97, atomGroup: 1, atomRank: 1)
!203 = !DILocation(line: 273, column: 74, scope: !97, atomGroup: 2, atomRank: 2)
!204 = !DILocation(line: 273, column: 5, scope: !97)
!205 = !DILocation(line: 273, column: 19, scope: !97, atomGroup: 2, atomRank: 1)
!206 = !DILocation(line: 274, column: 21, scope: !97)
!207 = !DILocation(line: 274, column: 35, scope: !97, atomGroup: 3, atomRank: 2)
!208 = !DILocation(line: 274, column: 5, scope: !97)
!209 = !DILocation(line: 274, column: 19, scope: !97, atomGroup: 3, atomRank: 1)
!210 = !DILocation(line: 275, column: 21, scope: !97)
!211 = !DILocation(line: 275, column: 35, scope: !97, atomGroup: 4, atomRank: 2)
!212 = !DILocation(line: 275, column: 5, scope: !97)
!213 = !DILocation(line: 275, column: 19, scope: !97, atomGroup: 4, atomRank: 1)
!214 = !DILocation(line: 276, column: 16, scope: !97)
!215 = !DILocation(line: 276, column: 16, scope: !97, atomGroup: 5, atomRank: 2)
!216 = !DILocation(line: 276, column: 14, scope: !97, atomGroup: 5, atomRank: 1)
!217 = !DILocation(line: 277, column: 12, scope: !97)
!218 = !DILocation(line: 277, column: 12, scope: !97, atomGroup: 6, atomRank: 2)
!219 = !DILocation(line: 277, column: 10, scope: !97, atomGroup: 6, atomRank: 1)
!220 = !DILocation(line: 278, column: 15, scope: !97)
!221 = !DILocation(line: 278, column: 15, scope: !97, atomGroup: 7, atomRank: 2)
!222 = !DILocation(line: 278, column: 13, scope: !97, atomGroup: 7, atomRank: 1)
!223 = !DILocation(line: 279, column: 1, scope: !97, atomGroup: 8, atomRank: 1)
!224 = !DILocation(line: 88, column: 14, scope: !129)
!225 = !DILocation(line: 88, column: 19, scope: !129)
!226 = !DILocation(line: 88, column: 19, scope: !129, atomGroup: 1, atomRank: 2)
!227 = !DILocation(line: 88, column: 12, scope: !129, atomGroup: 1, atomRank: 1)
!228 = !DILocation(line: 89, column: 1, scope: !129, atomGroup: 2, atomRank: 1)
!229 = distinct !DISubprogram(name: "Ot_InitLayers", scope: !47, file: !47, line: 282, type: !48, scopeLine: 282, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !230, keyInstructions: true)
!230 = !{!231}
!231 = !DILocalVariable(name: "i", scope: !229, file: !47, line: 283, type: !55)
!232 = !DILocation(line: 80, column: 5, scope: !233, inlinedAt: !234)
!233 = distinct !DISubprogram(name: "Ot_SetDefaultAlpha", scope: !47, file: !47, line: 79, type: !48, scopeLine: 79, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!234 = distinct !DILocation(line: 285, column: 5, scope: !229)
!235 = !DILocation(line: 80, column: 10, scope: !233, inlinedAt: !234)
!236 = !DILocation(line: 80, column: 20, scope: !233, inlinedAt: !234, atomGroup: 1, atomRank: 1)
!237 = !DILocation(line: 81, column: 5, scope: !233, inlinedAt: !234)
!238 = !DILocation(line: 81, column: 20, scope: !233, inlinedAt: !234, atomGroup: 2, atomRank: 1)
!239 = !DILocation(line: 82, column: 5, scope: !233, inlinedAt: !234)
!240 = !DILocation(line: 82, column: 10, scope: !233, inlinedAt: !234)
!241 = !DILocation(line: 82, column: 20, scope: !233, inlinedAt: !234, atomGroup: 3, atomRank: 1)
!242 = !DILocation(line: 83, column: 5, scope: !233, inlinedAt: !234)
!243 = !DILocation(line: 83, column: 20, scope: !233, inlinedAt: !234, atomGroup: 4, atomRank: 1)
!244 = !DILocation(line: 0, scope: !229)
!245 = !DILocation(line: 287, column: 27, scope: !246, atomGroup: 4, atomRank: 3)
!246 = distinct !DILexicalBlock(scope: !247, file: !47, line: 286, column: 29)
!247 = distinct !DILexicalBlock(scope: !229, file: !47, line: 286, column: 5)
!248 = !DILocation(line: 287, column: 27, scope: !246, atomGroup: 4, atomRank: 2)
!249 = !DILocation(line: 287, column: 9, scope: !246)
!250 = !DILocation(line: 287, column: 14, scope: !246)
!251 = !DILocation(line: 287, column: 25, scope: !246, atomGroup: 4, atomRank: 1)
!252 = !DILocation(line: 288, column: 16, scope: !246)
!253 = !DILocation(line: 288, column: 21, scope: !246)
!254 = !DILocation(line: 288, column: 9, scope: !246)
!255 = !DILocalVariable(name: "layer", arg: 1, scope: !256, file: !47, line: 324, type: !55)
!256 = distinct !DISubprogram(name: "Ot_BuildHeads", scope: !47, file: !47, line: 324, type: !257, scopeLine: 324, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !259, keyInstructions: true)
!257 = !DISubroutineType(types: !258)
!258 = !{null, !55}
!259 = !{!255, !260, !262, !263}
!260 = !DILocalVariable(name: "saved", scope: !256, file: !47, line: 325, type: !261)
!261 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !33, size: 32)
!262 = !DILocalVariable(name: "slot", scope: !256, file: !47, line: 326, type: !10)
!263 = !DILocalVariable(name: "i", scope: !256, file: !47, line: 327, type: !55)
!264 = !DILocation(line: 0, scope: !256, inlinedAt: !265)
!265 = distinct !DILocation(line: 289, column: 9, scope: !246)
!266 = !DILocation(line: 325, column: 34, scope: !256, inlinedAt: !265, atomGroup: 1, atomRank: 2)
!267 = !DILocation(line: 329, column: 14, scope: !256, inlinedAt: !265)
!268 = !DILocation(line: 329, column: 19, scope: !256, inlinedAt: !265)
!269 = !DILocation(line: 329, column: 14, scope: !256, inlinedAt: !265, atomGroup: 2, atomRank: 2)
!270 = !DILocation(line: 329, column: 12, scope: !256, inlinedAt: !265, atomGroup: 2, atomRank: 1)
!271 = !DILocation(line: 330, column: 12, scope: !256, inlinedAt: !265, atomGroup: 3, atomRank: 2)
!272 = !DILocation(line: 331, column: 5, scope: !256, inlinedAt: !265, atomGroup: 22, atomRank: 1)
!273 = !DILocalVariable(name: "layer", arg: 1, scope: !274, file: !47, line: 306, type: !55)
!274 = distinct !DISubprogram(name: "Ot_NewHead", scope: !47, file: !47, line: 306, type: !275, scopeLine: 306, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !278, keyInstructions: true)
!275 = !DISubroutineType(types: !276)
!276 = !{!277, !55}
!277 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !22, size: 64)
!278 = !{!273, !279}
!279 = !DILocalVariable(name: "p", scope: !274, file: !47, line: 307, type: !261)
!280 = !DILocation(line: 0, scope: !274, inlinedAt: !281)
!281 = distinct !DILocation(line: 332, column: 35, scope: !282, inlinedAt: !265)
!282 = distinct !DILexicalBlock(scope: !283, file: !47, line: 331, column: 40)
!283 = distinct !DILexicalBlock(scope: !256, file: !47, line: 331, column: 5)
!284 = !DILocation(line: 307, column: 30, scope: !274, inlinedAt: !281, atomGroup: 1, atomRank: 2)
!285 = !DILocation(line: 309, column: 16, scope: !274, inlinedAt: !281, atomGroup: 2, atomRank: 2)
!286 = !DILocation(line: 309, column: 12, scope: !274, inlinedAt: !281, atomGroup: 2, atomRank: 1)
!287 = !DILocation(line: 310, column: 10, scope: !274, inlinedAt: !281, atomGroup: 3, atomRank: 1)
!288 = !DILocation(line: 311, column: 5, scope: !274, inlinedAt: !281)
!289 = !DILocation(line: 311, column: 10, scope: !274, inlinedAt: !281, atomGroup: 4, atomRank: 1)
!290 = !DILocation(line: 312, column: 5, scope: !274, inlinedAt: !281)
!291 = !DILocation(line: 312, column: 10, scope: !274, inlinedAt: !281, atomGroup: 5, atomRank: 1)
!292 = !DILocation(line: 313, column: 5, scope: !274, inlinedAt: !281)
!293 = !DILocation(line: 313, column: 35, scope: !274, inlinedAt: !281, atomGroup: 6, atomRank: 1)
!294 = !DILocation(line: 314, column: 5, scope: !274, inlinedAt: !281)
!295 = !DILocation(line: 314, column: 35, scope: !274, inlinedAt: !281, atomGroup: 7, atomRank: 1)
!296 = !DILocation(line: 315, column: 5, scope: !274, inlinedAt: !281)
!297 = !DILocation(line: 315, column: 35, scope: !274, inlinedAt: !281, atomGroup: 8, atomRank: 1)
!298 = !DILocation(line: 316, column: 5, scope: !274, inlinedAt: !281)
!299 = !DILocation(line: 316, column: 35, scope: !274, inlinedAt: !281, atomGroup: 9, atomRank: 1)
!300 = !DILocation(line: 317, column: 5, scope: !274, inlinedAt: !281)
!301 = !DILocation(line: 317, column: 10, scope: !274, inlinedAt: !281, atomGroup: 10, atomRank: 1)
!302 = !DILocation(line: 318, column: 37, scope: !274, inlinedAt: !281)
!303 = !DILocation(line: 318, column: 42, scope: !274, inlinedAt: !281)
!304 = !DILocation(line: 318, column: 37, scope: !274, inlinedAt: !281, atomGroup: 11, atomRank: 2)
!305 = !DILocation(line: 318, column: 5, scope: !274, inlinedAt: !281)
!306 = !DILocation(line: 318, column: 35, scope: !274, inlinedAt: !281, atomGroup: 11, atomRank: 1)
!307 = !DILocation(line: 319, column: 37, scope: !274, inlinedAt: !281)
!308 = !DILocation(line: 319, column: 42, scope: !274, inlinedAt: !281)
!309 = !DILocation(line: 319, column: 37, scope: !274, inlinedAt: !281, atomGroup: 12, atomRank: 2)
!310 = !DILocation(line: 319, column: 5, scope: !274, inlinedAt: !281)
!311 = !DILocation(line: 319, column: 35, scope: !274, inlinedAt: !281, atomGroup: 12, atomRank: 1)
!312 = !DILocation(line: 332, column: 33, scope: !282, inlinedAt: !265, atomGroup: 7, atomRank: 1)
!313 = !DILocation(line: 333, column: 13, scope: !282, inlinedAt: !265, atomGroup: 8, atomRank: 2)
!314 = !DILocation(line: 331, column: 36, scope: !283, inlinedAt: !265, atomGroup: 9, atomRank: 2)
!315 = !DILocation(line: 331, column: 19, scope: !283, inlinedAt: !265, atomGroup: 5, atomRank: 1)
!316 = !DILocation(line: 331, column: 5, scope: !256, inlinedAt: !265, atomGroup: 6, atomRank: 1)
!317 = distinct !{!317, !318, !319}
!318 = !DILocation(line: 331, column: 5, scope: !256, inlinedAt: !265)
!319 = !DILocation(line: 334, column: 5, scope: !256, inlinedAt: !265)
!320 = !DILocation(line: 335, column: 12, scope: !256, inlinedAt: !265, atomGroup: 11, atomRank: 1)
!321 = !DILocation(line: 287, column: 27, scope: !246, atomGroup: 25, atomRank: 3)
!322 = !DILocation(line: 287, column: 27, scope: !246, atomGroup: 25, atomRank: 2)
!323 = !DILocation(line: 287, column: 25, scope: !246, atomGroup: 25, atomRank: 1)
!324 = !DILocation(line: 325, column: 34, scope: !256, inlinedAt: !265, atomGroup: 26, atomRank: 2)
!325 = !DILocation(line: 329, column: 14, scope: !256, inlinedAt: !265, atomGroup: 27, atomRank: 2)
!326 = !DILocation(line: 329, column: 12, scope: !256, inlinedAt: !265, atomGroup: 27, atomRank: 1)
!327 = !DILocation(line: 330, column: 12, scope: !256, inlinedAt: !265, atomGroup: 28, atomRank: 2)
!328 = !DILocation(line: 331, column: 5, scope: !256, inlinedAt: !265, atomGroup: 29, atomRank: 1)
!329 = !DILocation(line: 307, column: 30, scope: !274, inlinedAt: !281, atomGroup: 30, atomRank: 2)
!330 = !DILocation(line: 309, column: 16, scope: !274, inlinedAt: !281, atomGroup: 31, atomRank: 2)
!331 = !DILocation(line: 309, column: 12, scope: !274, inlinedAt: !281, atomGroup: 31, atomRank: 1)
!332 = !DILocation(line: 310, column: 10, scope: !274, inlinedAt: !281, atomGroup: 32, atomRank: 1)
!333 = !DILocation(line: 311, column: 10, scope: !274, inlinedAt: !281, atomGroup: 33, atomRank: 1)
!334 = !DILocation(line: 312, column: 10, scope: !274, inlinedAt: !281, atomGroup: 34, atomRank: 1)
!335 = !DILocation(line: 313, column: 35, scope: !274, inlinedAt: !281, atomGroup: 35, atomRank: 1)
!336 = !DILocation(line: 314, column: 35, scope: !274, inlinedAt: !281, atomGroup: 36, atomRank: 1)
!337 = !DILocation(line: 315, column: 35, scope: !274, inlinedAt: !281, atomGroup: 37, atomRank: 1)
!338 = !DILocation(line: 316, column: 35, scope: !274, inlinedAt: !281, atomGroup: 38, atomRank: 1)
!339 = !DILocation(line: 317, column: 10, scope: !274, inlinedAt: !281, atomGroup: 39, atomRank: 1)
!340 = !DILocation(line: 318, column: 37, scope: !274, inlinedAt: !281, atomGroup: 40, atomRank: 2)
!341 = !DILocation(line: 318, column: 35, scope: !274, inlinedAt: !281, atomGroup: 40, atomRank: 1)
!342 = !DILocation(line: 319, column: 37, scope: !274, inlinedAt: !281, atomGroup: 41, atomRank: 2)
!343 = !DILocation(line: 319, column: 35, scope: !274, inlinedAt: !281, atomGroup: 41, atomRank: 1)
!344 = !DILocation(line: 332, column: 9, scope: !282, inlinedAt: !265)
!345 = !DILocation(line: 332, column: 33, scope: !282, inlinedAt: !265, atomGroup: 42, atomRank: 1)
!346 = !DILocation(line: 333, column: 13, scope: !282, inlinedAt: !265, atomGroup: 43, atomRank: 2)
!347 = !DILocation(line: 331, column: 36, scope: !283, inlinedAt: !265, atomGroup: 44, atomRank: 2)
!348 = !DILocation(line: 331, column: 19, scope: !283, inlinedAt: !265, atomGroup: 45, atomRank: 1)
!349 = !DILocation(line: 331, column: 5, scope: !256, inlinedAt: !265, atomGroup: 46, atomRank: 1)
!350 = !DILocation(line: 335, column: 12, scope: !256, inlinedAt: !265, atomGroup: 47, atomRank: 1)
!351 = !DILocation(line: 291, column: 1, scope: !229, atomGroup: 7, atomRank: 1)
!352 = !DILocation(line: 0, scope: !136)
!353 = !DILocation(line: 122, column: 19, scope: !152, atomGroup: 51, atomRank: 1)
!354 = !DILocation(line: 122, column: 5, scope: !136, atomGroup: 52, atomRank: 1)
!355 = !DILocation(line: 119, column: 61, scope: !136, atomGroup: 1, atomRank: 3)
!356 = !DILocation(line: 119, column: 53, scope: !136, atomGroup: 1, atomRank: 2)
!357 = !DILocation(line: 122, column: 5, scope: !136)
!358 = !DILocation(line: 123, column: 24, scope: !151, atomGroup: 5, atomRank: 2)
!359 = !DILocation(line: 123, column: 15, scope: !151, atomGroup: 5, atomRank: 1)
!360 = !DILocation(line: 124, column: 14, scope: !151, atomGroup: 6, atomRank: 2)
!361 = !DILocation(line: 122, column: 38, scope: !152, atomGroup: 8, atomRank: 2)
!362 = !DILocation(line: 123, column: 24, scope: !151, atomGroup: 102, atomRank: 2)
!363 = !DILocation(line: 123, column: 15, scope: !151, atomGroup: 102, atomRank: 1)
!364 = !DILocation(line: 124, column: 14, scope: !151, atomGroup: 103, atomRank: 2)
!365 = !DILocation(line: 122, column: 38, scope: !152, atomGroup: 105, atomRank: 2)
!366 = !DILocation(line: 123, column: 24, scope: !151, atomGroup: 108, atomRank: 2)
!367 = !DILocation(line: 123, column: 15, scope: !151, atomGroup: 108, atomRank: 1)
!368 = !DILocation(line: 124, column: 14, scope: !151, atomGroup: 109, atomRank: 2)
!369 = !DILocation(line: 122, column: 38, scope: !152, atomGroup: 111, atomRank: 2)
!370 = !DILocation(line: 123, column: 24, scope: !151, atomGroup: 114, atomRank: 2)
!371 = !DILocation(line: 123, column: 15, scope: !151, atomGroup: 114, atomRank: 1)
!372 = !DILocation(line: 124, column: 14, scope: !151, atomGroup: 115, atomRank: 2)
!373 = !DILocation(line: 122, column: 38, scope: !152, atomGroup: 117, atomRank: 2)
!374 = !DILocation(line: 123, column: 24, scope: !151, atomGroup: 120, atomRank: 2)
!375 = !DILocation(line: 123, column: 15, scope: !151, atomGroup: 120, atomRank: 1)
!376 = !DILocation(line: 124, column: 14, scope: !151, atomGroup: 121, atomRank: 2)
!377 = !DILocation(line: 122, column: 38, scope: !152, atomGroup: 123, atomRank: 2)
!378 = !DILocation(line: 123, column: 24, scope: !151, atomGroup: 126, atomRank: 2)
!379 = !DILocation(line: 123, column: 15, scope: !151, atomGroup: 126, atomRank: 1)
!380 = !DILocation(line: 124, column: 14, scope: !151, atomGroup: 127, atomRank: 2)
!381 = !DILocation(line: 122, column: 38, scope: !152, atomGroup: 129, atomRank: 2)
!382 = !DILocation(line: 123, column: 24, scope: !151, atomGroup: 132, atomRank: 2)
!383 = !DILocation(line: 123, column: 15, scope: !151, atomGroup: 132, atomRank: 1)
!384 = !DILocation(line: 124, column: 14, scope: !151, atomGroup: 133, atomRank: 2)
!385 = !DILocation(line: 122, column: 38, scope: !152, atomGroup: 135, atomRank: 2)
!386 = !DILocation(line: 123, column: 24, scope: !151, atomGroup: 138, atomRank: 2)
!387 = !DILocation(line: 123, column: 15, scope: !151, atomGroup: 138, atomRank: 1)
!388 = !DILocation(line: 124, column: 14, scope: !151, atomGroup: 139, atomRank: 2)
!389 = !DILocation(line: 122, column: 38, scope: !152, atomGroup: 141, atomRank: 2)
!390 = !DILocation(line: 122, column: 5, scope: !136, atomGroup: 143, atomRank: 1)
!391 = distinct !{!391, !357, !392}
!392 = !DILocation(line: 125, column: 5, scope: !136)
!393 = !DILocation(line: 122, column: 5, scope: !136, atomGroup: 4, atomRank: 1)
!394 = !DILocation(line: 123, column: 24, scope: !151, atomGroup: 96, atomRank: 2)
!395 = !DILocation(line: 123, column: 15, scope: !151, atomGroup: 96, atomRank: 1)
!396 = !DILocation(line: 124, column: 14, scope: !151, atomGroup: 97, atomRank: 2)
!397 = !DILocation(line: 122, column: 38, scope: !152, atomGroup: 99, atomRank: 2)
!398 = !DILocation(line: 122, column: 5, scope: !136, atomGroup: 101, atomRank: 1)
!399 = distinct !{!399, !400}
!400 = !{!"llvm.loop.unroll.disable"}
!401 = !DILocation(line: 126, column: 5, scope: !136, atomGroup: 11, atomRank: 1)
!402 = distinct !DISubprogram(name: "Ot_Term", scope: !47, file: !47, line: 71, type: !48, scopeLine: 71, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!403 = !DILocalVariable(name: "i", scope: !404, file: !47, line: 295, type: !55)
!404 = distinct !DISubprogram(name: "Ot_FreeLayers", scope: !47, file: !47, line: 294, type: !48, scopeLine: 294, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !405, keyInstructions: true)
!405 = !{!403}
!406 = !DILocation(line: 0, scope: !404, inlinedAt: !407)
!407 = distinct !DILocation(line: 72, column: 5, scope: !402)
!408 = !DILocation(line: 298, column: 13, scope: !409, inlinedAt: !407)
!409 = distinct !DILexicalBlock(scope: !410, file: !47, line: 298, column: 13)
!410 = distinct !DILexicalBlock(scope: !411, file: !47, line: 297, column: 29)
!411 = distinct !DILexicalBlock(scope: !404, file: !47, line: 297, column: 5)
!412 = !DILocation(line: 298, column: 18, scope: !409, inlinedAt: !407)
!413 = !DILocation(line: 298, column: 29, scope: !409, inlinedAt: !407, atomGroup: 4, atomRank: 2)
!414 = !DILocation(line: 298, column: 29, scope: !409, inlinedAt: !407, atomGroup: 4, atomRank: 1)
!415 = !DILocation(line: 299, column: 23, scope: !416, inlinedAt: !407)
!416 = distinct !DILexicalBlock(scope: !409, file: !47, line: 298, column: 35)
!417 = !DILocation(line: 299, column: 13, scope: !416, inlinedAt: !407)
!418 = !DILocation(line: 300, column: 13, scope: !416, inlinedAt: !407)
!419 = !DILocation(line: 300, column: 18, scope: !416, inlinedAt: !407)
!420 = !DILocation(line: 300, column: 29, scope: !416, inlinedAt: !407, atomGroup: 5, atomRank: 1)
!421 = !DILocation(line: 301, column: 9, scope: !416, inlinedAt: !407)
!422 = !DILocation(line: 298, column: 29, scope: !409, inlinedAt: !407, atomGroup: 55, atomRank: 2)
!423 = !DILocation(line: 298, column: 29, scope: !409, inlinedAt: !407, atomGroup: 55, atomRank: 1)
!424 = !DILocation(line: 300, column: 29, scope: !416, inlinedAt: !407, atomGroup: 56, atomRank: 1)
!425 = !DILocation(line: 73, column: 15, scope: !402)
!426 = !DILocation(line: 73, column: 20, scope: !402)
!427 = !DILocation(line: 73, column: 5, scope: !402)
!428 = !DILocation(line: 74, column: 15, scope: !402)
!429 = !DILocation(line: 74, column: 5, scope: !402)
!430 = !DILocation(line: 75, column: 9, scope: !402, atomGroup: 1, atomRank: 1)
!431 = !DILocation(line: 76, column: 1, scope: !402, atomGroup: 2, atomRank: 1)
!432 = !DILocation(line: 0, scope: !404)
!433 = !DILocation(line: 298, column: 13, scope: !409)
!434 = !DILocation(line: 298, column: 18, scope: !409)
!435 = !DILocation(line: 298, column: 29, scope: !409, atomGroup: 4, atomRank: 2)
!436 = !DILocation(line: 298, column: 29, scope: !409, atomGroup: 4, atomRank: 1)
!437 = !DILocation(line: 299, column: 23, scope: !416)
!438 = !DILocation(line: 299, column: 13, scope: !416)
!439 = !DILocation(line: 300, column: 13, scope: !416)
!440 = !DILocation(line: 300, column: 18, scope: !416)
!441 = !DILocation(line: 300, column: 29, scope: !416, atomGroup: 5, atomRank: 1)
!442 = !DILocation(line: 301, column: 9, scope: !416)
!443 = !DILocation(line: 298, column: 29, scope: !409, atomGroup: 55, atomRank: 2)
!444 = !DILocation(line: 298, column: 29, scope: !409, atomGroup: 55, atomRank: 1)
!445 = !DILocation(line: 300, column: 29, scope: !416, atomGroup: 56, atomRank: 1)
!446 = !DILocation(line: 303, column: 1, scope: !404, atomGroup: 8, atomRank: 1)
!447 = !DISubprogram(name: "Heap_Free", scope: !183, file: !183, line: 24, type: !448, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!448 = !DISubroutineType(types: !449)
!449 = !{null, !100}
!450 = !DILocation(line: 80, column: 5, scope: !233)
!451 = !DILocation(line: 80, column: 10, scope: !233)
!452 = !DILocation(line: 80, column: 20, scope: !233, atomGroup: 1, atomRank: 1)
!453 = !DILocation(line: 81, column: 5, scope: !233)
!454 = !DILocation(line: 81, column: 20, scope: !233, atomGroup: 2, atomRank: 1)
!455 = !DILocation(line: 82, column: 5, scope: !233)
!456 = !DILocation(line: 82, column: 10, scope: !233)
!457 = !DILocation(line: 82, column: 20, scope: !233, atomGroup: 3, atomRank: 1)
!458 = !DILocation(line: 83, column: 5, scope: !233)
!459 = !DILocation(line: 83, column: 20, scope: !233, atomGroup: 4, atomRank: 1)
!460 = !DILocation(line: 84, column: 1, scope: !233, atomGroup: 5, atomRank: 1)
!461 = distinct !DISubprogram(name: "Ot_Reset", scope: !47, file: !47, line: 102, type: !462, scopeLine: 102, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !464, keyInstructions: true)
!462 = !DISubroutineType(types: !463)
!463 = !{!55}
!464 = !{!465}
!465 = !DILocalVariable(name: "slots", scope: !461, file: !47, line: 103, type: !466)
!466 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !10, size: 32)
!467 = !DILocation(line: 105, column: 5, scope: !461)
!468 = !DILocation(line: 105, column: 10, scope: !461)
!469 = !DILocation(line: 105, column: 14, scope: !461, atomGroup: 1, atomRank: 1)
!470 = !DILocation(line: 106, column: 14, scope: !461)
!471 = !DILocation(line: 106, column: 30, scope: !461)
!472 = !DILocation(line: 106, column: 14, scope: !461, atomGroup: 2, atomRank: 2)
!473 = !DILocation(line: 0, scope: !461)
!474 = !DILocation(line: 107, column: 16, scope: !461, atomGroup: 3, atomRank: 2)
!475 = !DILocation(line: 107, column: 14, scope: !461, atomGroup: 3, atomRank: 1)
!476 = !DILocation(line: 108, column: 12, scope: !461)
!477 = !DILocation(line: 108, column: 12, scope: !461, atomGroup: 4, atomRank: 2)
!478 = !DILocation(line: 108, column: 10, scope: !461, atomGroup: 4, atomRank: 1)
!479 = !DILocation(line: 109, column: 15, scope: !461)
!480 = !DILocation(line: 109, column: 15, scope: !461, atomGroup: 5, atomRank: 2)
!481 = !DILocation(line: 109, column: 13, scope: !461, atomGroup: 5, atomRank: 1)
!482 = !DILocation(line: 110, column: 21, scope: !461)
!483 = !DILocation(line: 0, scope: !136, inlinedAt: !484)
!484 = distinct !DILocation(line: 110, column: 5, scope: !461)
!485 = !DILocation(line: 119, column: 61, scope: !136, inlinedAt: !484, atomGroup: 1, atomRank: 3)
!486 = !DILocation(line: 119, column: 53, scope: !136, inlinedAt: !484, atomGroup: 1, atomRank: 2)
!487 = !DILocation(line: 122, column: 5, scope: !136, inlinedAt: !484)
!488 = !DILocation(line: 123, column: 24, scope: !151, inlinedAt: !484, atomGroup: 5, atomRank: 2)
!489 = !DILocation(line: 123, column: 15, scope: !151, inlinedAt: !484, atomGroup: 5, atomRank: 1)
!490 = !DILocation(line: 124, column: 14, scope: !151, inlinedAt: !484, atomGroup: 6, atomRank: 2)
!491 = !DILocation(line: 122, column: 38, scope: !152, inlinedAt: !484, atomGroup: 8, atomRank: 2)
!492 = !DILocation(line: 123, column: 24, scope: !151, inlinedAt: !484, atomGroup: 144, atomRank: 2)
!493 = !DILocation(line: 123, column: 15, scope: !151, inlinedAt: !484, atomGroup: 144, atomRank: 1)
!494 = !DILocation(line: 124, column: 14, scope: !151, inlinedAt: !484, atomGroup: 145, atomRank: 2)
!495 = !DILocation(line: 122, column: 38, scope: !152, inlinedAt: !484, atomGroup: 147, atomRank: 2)
!496 = !DILocation(line: 123, column: 24, scope: !151, inlinedAt: !484, atomGroup: 150, atomRank: 2)
!497 = !DILocation(line: 123, column: 15, scope: !151, inlinedAt: !484, atomGroup: 150, atomRank: 1)
!498 = !DILocation(line: 124, column: 14, scope: !151, inlinedAt: !484, atomGroup: 151, atomRank: 2)
!499 = !DILocation(line: 122, column: 38, scope: !152, inlinedAt: !484, atomGroup: 153, atomRank: 2)
!500 = !DILocation(line: 123, column: 24, scope: !151, inlinedAt: !484, atomGroup: 156, atomRank: 2)
!501 = !DILocation(line: 123, column: 15, scope: !151, inlinedAt: !484, atomGroup: 156, atomRank: 1)
!502 = !DILocation(line: 124, column: 14, scope: !151, inlinedAt: !484, atomGroup: 157, atomRank: 2)
!503 = !DILocation(line: 122, column: 38, scope: !152, inlinedAt: !484, atomGroup: 159, atomRank: 2)
!504 = !DILocation(line: 123, column: 24, scope: !151, inlinedAt: !484, atomGroup: 162, atomRank: 2)
!505 = !DILocation(line: 123, column: 15, scope: !151, inlinedAt: !484, atomGroup: 162, atomRank: 1)
!506 = !DILocation(line: 124, column: 14, scope: !151, inlinedAt: !484, atomGroup: 163, atomRank: 2)
!507 = !DILocation(line: 122, column: 38, scope: !152, inlinedAt: !484, atomGroup: 165, atomRank: 2)
!508 = !DILocation(line: 123, column: 24, scope: !151, inlinedAt: !484, atomGroup: 168, atomRank: 2)
!509 = !DILocation(line: 123, column: 15, scope: !151, inlinedAt: !484, atomGroup: 168, atomRank: 1)
!510 = !DILocation(line: 124, column: 14, scope: !151, inlinedAt: !484, atomGroup: 169, atomRank: 2)
!511 = !DILocation(line: 122, column: 29, scope: !152, inlinedAt: !484, atomGroup: 170, atomRank: 2)
!512 = !DILocation(line: 122, column: 38, scope: !152, inlinedAt: !484, atomGroup: 171, atomRank: 2)
!513 = !DILocation(line: 122, column: 19, scope: !152, inlinedAt: !484, atomGroup: 172, atomRank: 1)
!514 = !DILocation(line: 122, column: 5, scope: !136, inlinedAt: !484, atomGroup: 173, atomRank: 1)
!515 = distinct !{!515, !487, !516}
!516 = !DILocation(line: 125, column: 5, scope: !136, inlinedAt: !484)
!517 = !DILocation(line: 88, column: 14, scope: !129, inlinedAt: !518)
!518 = distinct !DILocation(line: 111, column: 5, scope: !461)
!519 = !DILocation(line: 88, column: 19, scope: !129, inlinedAt: !518)
!520 = !DILocation(line: 88, column: 19, scope: !129, inlinedAt: !518, atomGroup: 1, atomRank: 2)
!521 = !DILocation(line: 88, column: 12, scope: !129, inlinedAt: !518, atomGroup: 1, atomRank: 1)
!522 = !DILocation(line: 112, column: 5, scope: !461, atomGroup: 7, atomRank: 1)
!523 = distinct !DISubprogram(name: "Ot_SetLayerAlpha", scope: !47, file: !47, line: 130, type: !524, scopeLine: 130, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !527, keyInstructions: true)
!524 = !DISubroutineType(types: !525)
!525 = !{null, !55, !526}
!526 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !8, size: 64)
!527 = !{!528, !529}
!528 = !DILocalVariable(name: "layer", arg: 1, scope: !523, file: !47, line: 130, type: !55)
!529 = !DILocalVariable(name: "alpha", arg: 2, scope: !523, file: !47, line: 130, type: !526)
!530 = !DILocation(line: 0, scope: !523)
!531 = !DILocation(line: 131, column: 26, scope: !523, atomGroup: 1, atomRank: 2)
!532 = !DILocation(line: 131, column: 5, scope: !523)
!533 = !DILocation(line: 131, column: 10, scope: !523)
!534 = !DILocation(line: 131, column: 24, scope: !523, atomGroup: 1, atomRank: 1)
!535 = !DILocation(line: 0, scope: !256, inlinedAt: !536)
!536 = distinct !DILocation(line: 132, column: 5, scope: !523)
!537 = !DILocation(line: 325, column: 34, scope: !256, inlinedAt: !536, atomGroup: 1, atomRank: 2)
!538 = !DILocation(line: 329, column: 14, scope: !256, inlinedAt: !536)
!539 = !DILocation(line: 329, column: 19, scope: !256, inlinedAt: !536)
!540 = !DILocation(line: 329, column: 14, scope: !256, inlinedAt: !536, atomGroup: 2, atomRank: 2)
!541 = !DILocation(line: 329, column: 12, scope: !256, inlinedAt: !536, atomGroup: 2, atomRank: 1)
!542 = !DILocation(line: 330, column: 12, scope: !256, inlinedAt: !536, atomGroup: 3, atomRank: 2)
!543 = !DILocation(line: 331, column: 5, scope: !256, inlinedAt: !536, atomGroup: 22, atomRank: 1)
!544 = !DILocation(line: 0, scope: !274, inlinedAt: !545)
!545 = distinct !DILocation(line: 332, column: 35, scope: !282, inlinedAt: !536)
!546 = !DILocation(line: 307, column: 30, scope: !274, inlinedAt: !545, atomGroup: 1, atomRank: 2)
!547 = !DILocation(line: 309, column: 16, scope: !274, inlinedAt: !545, atomGroup: 2, atomRank: 2)
!548 = !DILocation(line: 309, column: 12, scope: !274, inlinedAt: !545, atomGroup: 2, atomRank: 1)
!549 = !DILocation(line: 310, column: 10, scope: !274, inlinedAt: !545, atomGroup: 3, atomRank: 1)
!550 = !DILocation(line: 311, column: 5, scope: !274, inlinedAt: !545)
!551 = !DILocation(line: 311, column: 10, scope: !274, inlinedAt: !545, atomGroup: 4, atomRank: 1)
!552 = !DILocation(line: 312, column: 5, scope: !274, inlinedAt: !545)
!553 = !DILocation(line: 312, column: 10, scope: !274, inlinedAt: !545, atomGroup: 5, atomRank: 1)
!554 = !DILocation(line: 313, column: 5, scope: !274, inlinedAt: !545)
!555 = !DILocation(line: 313, column: 35, scope: !274, inlinedAt: !545, atomGroup: 6, atomRank: 1)
!556 = !DILocation(line: 314, column: 5, scope: !274, inlinedAt: !545)
!557 = !DILocation(line: 314, column: 35, scope: !274, inlinedAt: !545, atomGroup: 7, atomRank: 1)
!558 = !DILocation(line: 315, column: 5, scope: !274, inlinedAt: !545)
!559 = !DILocation(line: 315, column: 35, scope: !274, inlinedAt: !545, atomGroup: 8, atomRank: 1)
!560 = !DILocation(line: 316, column: 5, scope: !274, inlinedAt: !545)
!561 = !DILocation(line: 316, column: 35, scope: !274, inlinedAt: !545, atomGroup: 9, atomRank: 1)
!562 = !DILocation(line: 317, column: 5, scope: !274, inlinedAt: !545)
!563 = !DILocation(line: 317, column: 10, scope: !274, inlinedAt: !545, atomGroup: 10, atomRank: 1)
!564 = !DILocation(line: 318, column: 37, scope: !274, inlinedAt: !545)
!565 = !DILocation(line: 318, column: 42, scope: !274, inlinedAt: !545)
!566 = !DILocation(line: 318, column: 37, scope: !274, inlinedAt: !545, atomGroup: 11, atomRank: 2)
!567 = !DILocation(line: 318, column: 5, scope: !274, inlinedAt: !545)
!568 = !DILocation(line: 318, column: 35, scope: !274, inlinedAt: !545, atomGroup: 11, atomRank: 1)
!569 = !DILocation(line: 319, column: 37, scope: !274, inlinedAt: !545)
!570 = !DILocation(line: 319, column: 42, scope: !274, inlinedAt: !545)
!571 = !DILocation(line: 319, column: 37, scope: !274, inlinedAt: !545, atomGroup: 12, atomRank: 2)
!572 = !DILocation(line: 319, column: 5, scope: !274, inlinedAt: !545)
!573 = !DILocation(line: 319, column: 35, scope: !274, inlinedAt: !545, atomGroup: 12, atomRank: 1)
!574 = !DILocation(line: 332, column: 9, scope: !282, inlinedAt: !536)
!575 = !DILocation(line: 332, column: 33, scope: !282, inlinedAt: !536, atomGroup: 7, atomRank: 1)
!576 = !DILocation(line: 333, column: 13, scope: !282, inlinedAt: !536, atomGroup: 8, atomRank: 2)
!577 = !DILocation(line: 331, column: 36, scope: !283, inlinedAt: !536, atomGroup: 9, atomRank: 2)
!578 = !DILocation(line: 331, column: 19, scope: !283, inlinedAt: !536, atomGroup: 5, atomRank: 1)
!579 = !DILocation(line: 331, column: 5, scope: !256, inlinedAt: !536, atomGroup: 6, atomRank: 1)
!580 = distinct !{!580, !581, !582}
!581 = !DILocation(line: 331, column: 5, scope: !256, inlinedAt: !536)
!582 = !DILocation(line: 334, column: 5, scope: !256, inlinedAt: !536)
!583 = !DILocation(line: 335, column: 12, scope: !256, inlinedAt: !536, atomGroup: 11, atomRank: 1)
!584 = !DILocation(line: 133, column: 1, scope: !523, atomGroup: 2, atomRank: 1)
!585 = !DILocation(line: 0, scope: !256)
!586 = !DILocation(line: 325, column: 34, scope: !256, atomGroup: 1, atomRank: 2)
!587 = !DILocation(line: 329, column: 14, scope: !256)
!588 = !DILocation(line: 329, column: 19, scope: !256)
!589 = !DILocation(line: 329, column: 14, scope: !256, atomGroup: 2, atomRank: 2)
!590 = !DILocation(line: 329, column: 12, scope: !256, atomGroup: 2, atomRank: 1)
!591 = !DILocation(line: 330, column: 12, scope: !256, atomGroup: 3, atomRank: 2)
!592 = !DILocation(line: 331, column: 5, scope: !256, atomGroup: 22, atomRank: 1)
!593 = !DILocation(line: 0, scope: !274, inlinedAt: !594)
!594 = distinct !DILocation(line: 332, column: 35, scope: !282)
!595 = !DILocation(line: 307, column: 30, scope: !274, inlinedAt: !594, atomGroup: 1, atomRank: 2)
!596 = !DILocation(line: 309, column: 16, scope: !274, inlinedAt: !594, atomGroup: 2, atomRank: 2)
!597 = !DILocation(line: 309, column: 12, scope: !274, inlinedAt: !594, atomGroup: 2, atomRank: 1)
!598 = !DILocation(line: 310, column: 10, scope: !274, inlinedAt: !594, atomGroup: 3, atomRank: 1)
!599 = !DILocation(line: 311, column: 5, scope: !274, inlinedAt: !594)
!600 = !DILocation(line: 311, column: 10, scope: !274, inlinedAt: !594, atomGroup: 4, atomRank: 1)
!601 = !DILocation(line: 312, column: 5, scope: !274, inlinedAt: !594)
!602 = !DILocation(line: 312, column: 10, scope: !274, inlinedAt: !594, atomGroup: 5, atomRank: 1)
!603 = !DILocation(line: 313, column: 5, scope: !274, inlinedAt: !594)
!604 = !DILocation(line: 313, column: 35, scope: !274, inlinedAt: !594, atomGroup: 6, atomRank: 1)
!605 = !DILocation(line: 314, column: 5, scope: !274, inlinedAt: !594)
!606 = !DILocation(line: 314, column: 35, scope: !274, inlinedAt: !594, atomGroup: 7, atomRank: 1)
!607 = !DILocation(line: 315, column: 5, scope: !274, inlinedAt: !594)
!608 = !DILocation(line: 315, column: 35, scope: !274, inlinedAt: !594, atomGroup: 8, atomRank: 1)
!609 = !DILocation(line: 316, column: 5, scope: !274, inlinedAt: !594)
!610 = !DILocation(line: 316, column: 35, scope: !274, inlinedAt: !594, atomGroup: 9, atomRank: 1)
!611 = !DILocation(line: 317, column: 5, scope: !274, inlinedAt: !594)
!612 = !DILocation(line: 317, column: 10, scope: !274, inlinedAt: !594, atomGroup: 10, atomRank: 1)
!613 = !DILocation(line: 318, column: 37, scope: !274, inlinedAt: !594)
!614 = !DILocation(line: 318, column: 42, scope: !274, inlinedAt: !594)
!615 = !DILocation(line: 318, column: 37, scope: !274, inlinedAt: !594, atomGroup: 11, atomRank: 2)
!616 = !DILocation(line: 318, column: 5, scope: !274, inlinedAt: !594)
!617 = !DILocation(line: 318, column: 35, scope: !274, inlinedAt: !594, atomGroup: 11, atomRank: 1)
!618 = !DILocation(line: 319, column: 37, scope: !274, inlinedAt: !594)
!619 = !DILocation(line: 319, column: 42, scope: !274, inlinedAt: !594)
!620 = !DILocation(line: 319, column: 37, scope: !274, inlinedAt: !594, atomGroup: 12, atomRank: 2)
!621 = !DILocation(line: 319, column: 5, scope: !274, inlinedAt: !594)
!622 = !DILocation(line: 319, column: 35, scope: !274, inlinedAt: !594, atomGroup: 12, atomRank: 1)
!623 = !DILocation(line: 332, column: 9, scope: !282)
!624 = !DILocation(line: 332, column: 33, scope: !282, atomGroup: 7, atomRank: 1)
!625 = !DILocation(line: 333, column: 13, scope: !282, atomGroup: 8, atomRank: 2)
!626 = !DILocation(line: 331, column: 36, scope: !283, atomGroup: 9, atomRank: 2)
!627 = !DILocation(line: 331, column: 19, scope: !283, atomGroup: 5, atomRank: 1)
!628 = !DILocation(line: 331, column: 5, scope: !256, atomGroup: 6, atomRank: 1)
!629 = distinct !{!629, !630, !631}
!630 = !DILocation(line: 331, column: 5, scope: !256)
!631 = !DILocation(line: 334, column: 5, scope: !256)
!632 = !DILocation(line: 335, column: 12, scope: !256, atomGroup: 11, atomRank: 1)
!633 = !DILocation(line: 336, column: 1, scope: !256, atomGroup: 12, atomRank: 1)
!634 = distinct !DISubprogram(name: "Ot_Add", scope: !47, file: !47, line: 136, type: !635, scopeLine: 136, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !637, keyInstructions: true)
!635 = !DISubroutineType(types: !636)
!636 = !{null, !277, !139}
!637 = !{!638, !639}
!638 = !DILocalVariable(name: "prim", arg: 1, scope: !634, file: !47, line: 136, type: !277)
!639 = !DILocalVariable(name: "entry", arg: 2, scope: !634, file: !47, line: 136, type: !139)
!640 = !DILocation(line: 0, scope: !634)
!641 = !DILocation(line: 137, column: 25, scope: !634, atomGroup: 1, atomRank: 2)
!642 = !DILocation(line: 137, column: 12, scope: !634)
!643 = !DILocation(line: 137, column: 18, scope: !634)
!644 = !DILocation(line: 137, column: 23, scope: !634, atomGroup: 1, atomRank: 1)
!645 = !DILocation(line: 138, column: 17, scope: !634, atomGroup: 2, atomRank: 1)
!646 = !DILocation(line: 139, column: 1, scope: !634, atomGroup: 3, atomRank: 1)
!647 = distinct !DISubprogram(name: "Ot_AddChain", scope: !47, file: !47, line: 142, type: !648, scopeLine: 142, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !650, keyInstructions: true)
!648 = !DISubroutineType(types: !649)
!649 = !{null, !277, !277, !139}
!650 = !{!651, !652, !653}
!651 = !DILocalVariable(name: "first", arg: 1, scope: !647, file: !47, line: 142, type: !277)
!652 = !DILocalVariable(name: "last", arg: 2, scope: !647, file: !47, line: 142, type: !277)
!653 = !DILocalVariable(name: "entry", arg: 3, scope: !647, file: !47, line: 142, type: !139)
!654 = !DILocation(line: 0, scope: !647)
!655 = !DILocation(line: 143, column: 25, scope: !647, atomGroup: 1, atomRank: 2)
!656 = !DILocation(line: 143, column: 12, scope: !647)
!657 = !DILocation(line: 143, column: 18, scope: !647)
!658 = !DILocation(line: 143, column: 23, scope: !647, atomGroup: 1, atomRank: 1)
!659 = !DILocation(line: 144, column: 19, scope: !647, atomGroup: 2, atomRank: 2)
!660 = !DILocation(line: 144, column: 17, scope: !647, atomGroup: 2, atomRank: 1)
!661 = !DILocation(line: 145, column: 1, scope: !647, atomGroup: 3, atomRank: 1)
!662 = distinct !DISubprogram(name: "Ot_Link", scope: !47, file: !47, line: 148, type: !663, scopeLine: 148, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !665, keyInstructions: true)
!663 = !DISubroutineType(types: !664)
!664 = !{null, !139, !55}
!665 = !{!666, !667, !668}
!666 = !DILocalVariable(name: "entry", arg: 1, scope: !662, file: !47, line: 148, type: !139)
!667 = !DILocalVariable(name: "count", arg: 2, scope: !662, file: !47, line: 148, type: !55)
!668 = !DILocalVariable(name: "i", scope: !662, file: !47, line: 149, type: !55)
!669 = !DILocation(line: 0, scope: !662)
!670 = !DILocation(line: 151, column: 13, scope: !662, atomGroup: 1, atomRank: 1)
!671 = !DILocation(line: 152, column: 13, scope: !662, atomGroup: 2, atomRank: 1)
!672 = !DILocation(line: 153, column: 19, scope: !673, atomGroup: 60, atomRank: 2)
!673 = distinct !DILexicalBlock(scope: !662, file: !47, line: 153, column: 5)
!674 = !DILocation(line: 153, column: 5, scope: !662, atomGroup: 61, atomRank: 1)
!675 = !DILocation(line: 153, scope: !662, atomGroup: 3, atomRank: 1)
!676 = !DILocation(line: 159, column: 14, scope: !677, atomGroup: 62, atomRank: 1)
!677 = distinct !DILexicalBlock(scope: !662, file: !47, line: 159, column: 5)
!678 = !DILocation(line: 159, column: 5, scope: !662, atomGroup: 63, atomRank: 1)
!679 = !DILocation(line: 159, column: 5, scope: !662)
!680 = !DILocation(line: 160, column: 20, scope: !681)
!681 = distinct !DILexicalBlock(scope: !682, file: !47, line: 160, column: 13)
!682 = distinct !DILexicalBlock(scope: !677, file: !47, line: 159, column: 37)
!683 = !DILocation(line: 160, column: 35, scope: !681)
!684 = !DILocation(line: 160, column: 25, scope: !681, atomGroup: 174, atomRank: 2)
!685 = !DILocation(line: 160, column: 25, scope: !681, atomGroup: 174, atomRank: 1)
!686 = !DILocation(line: 161, column: 22, scope: !687)
!687 = distinct !DILexicalBlock(scope: !681, file: !47, line: 160, column: 41)
!688 = !DILocation(line: 161, column: 27, scope: !687, atomGroup: 175, atomRank: 1)
!689 = !DILocation(line: 162, column: 30, scope: !687, atomGroup: 176, atomRank: 2)
!690 = !DILocation(line: 162, column: 21, scope: !687, atomGroup: 176, atomRank: 1)
!691 = !DILocation(line: 163, column: 9, scope: !687)
!692 = !DILocation(line: 159, column: 24, scope: !677, atomGroup: 177, atomRank: 2)
!693 = !DILocation(line: 159, column: 33, scope: !677, atomGroup: 178, atomRank: 2)
!694 = !DILocation(line: 154, column: 20, scope: !695)
!695 = distinct !DILexicalBlock(scope: !696, file: !47, line: 154, column: 13)
!696 = distinct !DILexicalBlock(scope: !673, file: !47, line: 153, column: 58)
!697 = !DILocation(line: 154, column: 35, scope: !695)
!698 = !DILocation(line: 154, column: 25, scope: !695, atomGroup: 6, atomRank: 2)
!699 = !DILocation(line: 154, column: 25, scope: !695, atomGroup: 6, atomRank: 1)
!700 = !DILocation(line: 155, column: 21, scope: !701, atomGroup: 7, atomRank: 1)
!701 = distinct !DILexicalBlock(scope: !695, file: !47, line: 154, column: 41)
!702 = !DILocation(line: 156, column: 30, scope: !701, atomGroup: 8, atomRank: 2)
!703 = !DILocation(line: 156, column: 21, scope: !701, atomGroup: 8, atomRank: 1)
!704 = !DILocation(line: 153, column: 27, scope: !673, atomGroup: 4, atomRank: 1)
!705 = !DILocation(line: 157, column: 9, scope: !701)
!706 = !DILocation(line: 153, column: 45, scope: !673, atomGroup: 9, atomRank: 2)
!707 = !DILocation(line: 153, column: 54, scope: !673, atomGroup: 10, atomRank: 2)
!708 = !DILocation(line: 153, column: 19, scope: !673, atomGroup: 4, atomRank: 2)
!709 = !DILocation(line: 153, column: 5, scope: !662, atomGroup: 5, atomRank: 1)
!710 = distinct !{!710, !711, !712}
!711 = !DILocation(line: 153, column: 5, scope: !662)
!712 = !DILocation(line: 158, column: 5, scope: !662)
!713 = !DILocation(line: 160, column: 25, scope: !681, atomGroup: 14, atomRank: 2)
!714 = !DILocation(line: 160, column: 25, scope: !681, atomGroup: 14, atomRank: 1)
!715 = !DILocation(line: 161, column: 27, scope: !687, atomGroup: 15, atomRank: 1)
!716 = !DILocation(line: 162, column: 30, scope: !687, atomGroup: 16, atomRank: 2)
!717 = !DILocation(line: 162, column: 21, scope: !687, atomGroup: 16, atomRank: 1)
!718 = !DILocation(line: 159, column: 33, scope: !677, atomGroup: 18, atomRank: 2)
!719 = !DILocation(line: 160, column: 25, scope: !681, atomGroup: 181, atomRank: 2)
!720 = !DILocation(line: 160, column: 25, scope: !681, atomGroup: 181, atomRank: 1)
!721 = !DILocation(line: 161, column: 27, scope: !687, atomGroup: 182, atomRank: 1)
!722 = !DILocation(line: 162, column: 30, scope: !687, atomGroup: 183, atomRank: 2)
!723 = !DILocation(line: 162, column: 21, scope: !687, atomGroup: 183, atomRank: 1)
!724 = !DILocation(line: 159, column: 24, scope: !677, atomGroup: 184, atomRank: 2)
!725 = !DILocation(line: 159, column: 33, scope: !677, atomGroup: 185, atomRank: 2)
!726 = !DILocation(line: 159, column: 14, scope: !677, atomGroup: 186, atomRank: 1)
!727 = !DILocation(line: 159, column: 5, scope: !662, atomGroup: 187, atomRank: 1)
!728 = distinct !{!728, !679, !729}
!729 = !DILocation(line: 164, column: 5, scope: !662)
!730 = !DILocation(line: 165, column: 1, scope: !662, atomGroup: 20, atomRank: 1)
!731 = distinct !DISubprogram(name: "Ot_Draw", scope: !47, file: !47, line: 168, type: !462, scopeLine: 168, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!732 = !DILocation(line: 169, column: 13, scope: !731)
!733 = !DILocation(line: 0, scope: !662, inlinedAt: !734)
!734 = distinct !DILocation(line: 169, column: 5, scope: !731)
!735 = !DILocation(line: 151, column: 13, scope: !662, inlinedAt: !734, atomGroup: 1, atomRank: 1)
!736 = !DILocation(line: 152, column: 13, scope: !662, inlinedAt: !734, atomGroup: 2, atomRank: 1)
!737 = !DILocation(line: 153, column: 5, scope: !662, inlinedAt: !734, atomGroup: 61, atomRank: 1)
!738 = !DILocation(line: 159, column: 5, scope: !662, inlinedAt: !734, atomGroup: 63, atomRank: 1)
!739 = !DILocation(line: 159, column: 5, scope: !662, inlinedAt: !734)
!740 = !DILocation(line: 160, column: 20, scope: !681, inlinedAt: !734)
!741 = !DILocation(line: 160, column: 35, scope: !681, inlinedAt: !734)
!742 = !DILocation(line: 160, column: 25, scope: !681, inlinedAt: !734, atomGroup: 188, atomRank: 2)
!743 = !DILocation(line: 160, column: 25, scope: !681, inlinedAt: !734, atomGroup: 188, atomRank: 1)
!744 = !DILocation(line: 161, column: 22, scope: !687, inlinedAt: !734)
!745 = !DILocation(line: 161, column: 27, scope: !687, inlinedAt: !734, atomGroup: 189, atomRank: 1)
!746 = !DILocation(line: 162, column: 30, scope: !687, inlinedAt: !734, atomGroup: 190, atomRank: 2)
!747 = !DILocation(line: 162, column: 21, scope: !687, inlinedAt: !734, atomGroup: 190, atomRank: 1)
!748 = !DILocation(line: 163, column: 9, scope: !687, inlinedAt: !734)
!749 = !DILocation(line: 159, column: 24, scope: !677, inlinedAt: !734, atomGroup: 191, atomRank: 2)
!750 = !DILocation(line: 159, column: 33, scope: !677, inlinedAt: !734, atomGroup: 192, atomRank: 2)
!751 = !DILocation(line: 154, column: 20, scope: !695, inlinedAt: !734)
!752 = !DILocation(line: 154, column: 35, scope: !695, inlinedAt: !734)
!753 = !DILocation(line: 154, column: 25, scope: !695, inlinedAt: !734, atomGroup: 6, atomRank: 2)
!754 = !DILocation(line: 154, column: 25, scope: !695, inlinedAt: !734, atomGroup: 6, atomRank: 1)
!755 = !DILocation(line: 155, column: 21, scope: !701, inlinedAt: !734, atomGroup: 7, atomRank: 1)
!756 = !DILocation(line: 156, column: 30, scope: !701, inlinedAt: !734, atomGroup: 8, atomRank: 2)
!757 = !DILocation(line: 156, column: 21, scope: !701, inlinedAt: !734, atomGroup: 8, atomRank: 1)
!758 = !DILocation(line: 153, column: 27, scope: !673, inlinedAt: !734, atomGroup: 4, atomRank: 1)
!759 = !DILocation(line: 157, column: 9, scope: !701, inlinedAt: !734)
!760 = !DILocation(line: 153, column: 45, scope: !673, inlinedAt: !734, atomGroup: 9, atomRank: 2)
!761 = !DILocation(line: 153, column: 54, scope: !673, inlinedAt: !734, atomGroup: 10, atomRank: 2)
!762 = !DILocation(line: 153, column: 19, scope: !673, inlinedAt: !734, atomGroup: 4, atomRank: 2)
!763 = !DILocation(line: 153, column: 5, scope: !662, inlinedAt: !734, atomGroup: 5, atomRank: 1)
!764 = distinct !{!764, !765, !766}
!765 = !DILocation(line: 153, column: 5, scope: !662, inlinedAt: !734)
!766 = !DILocation(line: 158, column: 5, scope: !662, inlinedAt: !734)
!767 = !DILocation(line: 160, column: 25, scope: !681, inlinedAt: !734, atomGroup: 14, atomRank: 2)
!768 = !DILocation(line: 160, column: 25, scope: !681, inlinedAt: !734, atomGroup: 14, atomRank: 1)
!769 = !DILocation(line: 161, column: 27, scope: !687, inlinedAt: !734, atomGroup: 15, atomRank: 1)
!770 = !DILocation(line: 162, column: 30, scope: !687, inlinedAt: !734, atomGroup: 16, atomRank: 2)
!771 = !DILocation(line: 162, column: 21, scope: !687, inlinedAt: !734, atomGroup: 16, atomRank: 1)
!772 = !DILocation(line: 159, column: 33, scope: !677, inlinedAt: !734, atomGroup: 18, atomRank: 2)
!773 = !DILocation(line: 160, column: 25, scope: !681, inlinedAt: !734, atomGroup: 195, atomRank: 2)
!774 = !DILocation(line: 160, column: 25, scope: !681, inlinedAt: !734, atomGroup: 195, atomRank: 1)
!775 = !DILocation(line: 161, column: 27, scope: !687, inlinedAt: !734, atomGroup: 196, atomRank: 1)
!776 = !DILocation(line: 162, column: 30, scope: !687, inlinedAt: !734, atomGroup: 197, atomRank: 2)
!777 = !DILocation(line: 162, column: 21, scope: !687, inlinedAt: !734, atomGroup: 197, atomRank: 1)
!778 = !DILocation(line: 159, column: 24, scope: !677, inlinedAt: !734, atomGroup: 198, atomRank: 2)
!779 = !DILocation(line: 159, column: 33, scope: !677, inlinedAt: !734, atomGroup: 199, atomRank: 2)
!780 = !DILocation(line: 159, column: 14, scope: !677, inlinedAt: !734, atomGroup: 200, atomRank: 1)
!781 = !DILocation(line: 159, column: 5, scope: !662, inlinedAt: !734, atomGroup: 201, atomRank: 1)
!782 = distinct !{!782, !739, !783}
!783 = !DILocation(line: 164, column: 5, scope: !662, inlinedAt: !734)
!784 = !DILocation(line: 170, column: 9, scope: !785)
!785 = distinct !DILexicalBlock(scope: !731, file: !47, line: 170, column: 9)
!786 = !DILocation(line: 170, column: 9, scope: !785, atomGroup: 1, atomRank: 2)
!787 = !DILocation(line: 170, column: 9, scope: !785, atomGroup: 1, atomRank: 1)
!788 = !DILocation(line: 171, column: 9, scope: !789)
!789 = distinct !DILexicalBlock(scope: !785, file: !47, line: 170, column: 29)
!790 = !DILocation(line: 172, column: 5, scope: !789)
!791 = !DILocation(line: 105, column: 5, scope: !461, inlinedAt: !792)
!792 = distinct !DILocation(line: 173, column: 12, scope: !731)
!793 = !DILocation(line: 105, column: 10, scope: !461, inlinedAt: !792)
!794 = !DILocation(line: 105, column: 14, scope: !461, inlinedAt: !792, atomGroup: 1, atomRank: 1)
!795 = !DILocation(line: 106, column: 14, scope: !461, inlinedAt: !792)
!796 = !DILocation(line: 106, column: 30, scope: !461, inlinedAt: !792)
!797 = !DILocation(line: 106, column: 14, scope: !461, inlinedAt: !792, atomGroup: 2, atomRank: 2)
!798 = !DILocation(line: 0, scope: !461, inlinedAt: !792)
!799 = !DILocation(line: 107, column: 16, scope: !461, inlinedAt: !792, atomGroup: 3, atomRank: 2)
!800 = !DILocation(line: 107, column: 14, scope: !461, inlinedAt: !792, atomGroup: 3, atomRank: 1)
!801 = !DILocation(line: 108, column: 12, scope: !461, inlinedAt: !792)
!802 = !DILocation(line: 108, column: 12, scope: !461, inlinedAt: !792, atomGroup: 4, atomRank: 2)
!803 = !DILocation(line: 108, column: 10, scope: !461, inlinedAt: !792, atomGroup: 4, atomRank: 1)
!804 = !DILocation(line: 109, column: 15, scope: !461, inlinedAt: !792)
!805 = !DILocation(line: 109, column: 15, scope: !461, inlinedAt: !792, atomGroup: 5, atomRank: 2)
!806 = !DILocation(line: 109, column: 13, scope: !461, inlinedAt: !792, atomGroup: 5, atomRank: 1)
!807 = !DILocation(line: 110, column: 21, scope: !461, inlinedAt: !792)
!808 = !DILocation(line: 0, scope: !136, inlinedAt: !809)
!809 = distinct !DILocation(line: 110, column: 5, scope: !461, inlinedAt: !792)
!810 = !DILocation(line: 119, column: 61, scope: !136, inlinedAt: !809, atomGroup: 1, atomRank: 3)
!811 = !DILocation(line: 119, column: 53, scope: !136, inlinedAt: !809, atomGroup: 1, atomRank: 2)
!812 = !DILocation(line: 122, column: 5, scope: !136, inlinedAt: !809)
!813 = !DILocation(line: 123, column: 24, scope: !151, inlinedAt: !809, atomGroup: 5, atomRank: 2)
!814 = !DILocation(line: 123, column: 15, scope: !151, inlinedAt: !809, atomGroup: 5, atomRank: 1)
!815 = !DILocation(line: 124, column: 14, scope: !151, inlinedAt: !809, atomGroup: 6, atomRank: 2)
!816 = !DILocation(line: 122, column: 38, scope: !152, inlinedAt: !809, atomGroup: 8, atomRank: 2)
!817 = !DILocation(line: 123, column: 24, scope: !151, inlinedAt: !809, atomGroup: 202, atomRank: 2)
!818 = !DILocation(line: 123, column: 15, scope: !151, inlinedAt: !809, atomGroup: 202, atomRank: 1)
!819 = !DILocation(line: 124, column: 14, scope: !151, inlinedAt: !809, atomGroup: 203, atomRank: 2)
!820 = !DILocation(line: 122, column: 38, scope: !152, inlinedAt: !809, atomGroup: 205, atomRank: 2)
!821 = !DILocation(line: 123, column: 24, scope: !151, inlinedAt: !809, atomGroup: 208, atomRank: 2)
!822 = !DILocation(line: 123, column: 15, scope: !151, inlinedAt: !809, atomGroup: 208, atomRank: 1)
!823 = !DILocation(line: 124, column: 14, scope: !151, inlinedAt: !809, atomGroup: 209, atomRank: 2)
!824 = !DILocation(line: 122, column: 38, scope: !152, inlinedAt: !809, atomGroup: 211, atomRank: 2)
!825 = !DILocation(line: 123, column: 24, scope: !151, inlinedAt: !809, atomGroup: 214, atomRank: 2)
!826 = !DILocation(line: 123, column: 15, scope: !151, inlinedAt: !809, atomGroup: 214, atomRank: 1)
!827 = !DILocation(line: 124, column: 14, scope: !151, inlinedAt: !809, atomGroup: 215, atomRank: 2)
!828 = !DILocation(line: 122, column: 38, scope: !152, inlinedAt: !809, atomGroup: 217, atomRank: 2)
!829 = !DILocation(line: 123, column: 24, scope: !151, inlinedAt: !809, atomGroup: 220, atomRank: 2)
!830 = !DILocation(line: 123, column: 15, scope: !151, inlinedAt: !809, atomGroup: 220, atomRank: 1)
!831 = !DILocation(line: 124, column: 14, scope: !151, inlinedAt: !809, atomGroup: 221, atomRank: 2)
!832 = !DILocation(line: 122, column: 38, scope: !152, inlinedAt: !809, atomGroup: 223, atomRank: 2)
!833 = !DILocation(line: 123, column: 24, scope: !151, inlinedAt: !809, atomGroup: 226, atomRank: 2)
!834 = !DILocation(line: 123, column: 15, scope: !151, inlinedAt: !809, atomGroup: 226, atomRank: 1)
!835 = !DILocation(line: 124, column: 14, scope: !151, inlinedAt: !809, atomGroup: 227, atomRank: 2)
!836 = !DILocation(line: 122, column: 29, scope: !152, inlinedAt: !809, atomGroup: 228, atomRank: 2)
!837 = !DILocation(line: 122, column: 38, scope: !152, inlinedAt: !809, atomGroup: 229, atomRank: 2)
!838 = !DILocation(line: 122, column: 19, scope: !152, inlinedAt: !809, atomGroup: 230, atomRank: 1)
!839 = !DILocation(line: 122, column: 5, scope: !136, inlinedAt: !809, atomGroup: 231, atomRank: 1)
!840 = distinct !{!840, !812, !841}
!841 = !DILocation(line: 125, column: 5, scope: !136, inlinedAt: !809)
!842 = !DILocation(line: 88, column: 14, scope: !129, inlinedAt: !843)
!843 = distinct !DILocation(line: 111, column: 5, scope: !461, inlinedAt: !792)
!844 = !DILocation(line: 88, column: 19, scope: !129, inlinedAt: !843)
!845 = !DILocation(line: 88, column: 19, scope: !129, inlinedAt: !843, atomGroup: 1, atomRank: 2)
!846 = !DILocation(line: 88, column: 12, scope: !129, inlinedAt: !843, atomGroup: 1, atomRank: 1)
!847 = !DILocation(line: 173, column: 5, scope: !731, atomGroup: 2, atomRank: 1)
!848 = !DISubprogram(name: "BtlStage_IsReady", scope: !47, file: !47, line: 42, type: !462, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!849 = distinct !DISubprogram(name: "Ot_Send", scope: !47, file: !47, line: 177, type: !462, scopeLine: 177, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !850, keyInstructions: true)
!850 = !{!851, !852}
!851 = !DILocalVariable(name: "prim", scope: !849, file: !47, line: 178, type: !21)
!852 = !DILocalVariable(name: "dst", scope: !849, file: !47, line: 179, type: !3)
!853 = distinct !DIAssignID()
!854 = !DILocation(line: 181, column: 9, scope: !855)
!855 = distinct !DILexicalBlock(scope: !849, file: !47, line: 181, column: 9)
!856 = !DILocation(line: 181, column: 17, scope: !855, atomGroup: 1, atomRank: 2)
!857 = !DILocation(line: 181, column: 17, scope: !855, atomGroup: 1, atomRank: 1)
!858 = !DILocation(line: 184, column: 5, scope: !849)
!859 = !DILocation(line: 185, column: 33, scope: !849, atomGroup: 3, atomRank: 3)
!860 = !DILocation(line: 0, scope: !849)
!861 = !DILocation(line: 186, column: 17, scope: !849, atomGroup: 4, atomRank: 2)
!862 = !DILocation(line: 186, column: 31, scope: !863, atomGroup: 64, atomRank: 1)
!863 = distinct !DILexicalBlock(scope: !849, file: !47, line: 186, column: 5)
!864 = !DILocation(line: 186, column: 5, scope: !849, atomGroup: 65, atomRank: 1)
!865 = !DILocation(line: 185, column: 11, scope: !849, atomGroup: 3, atomRank: 2)
!866 = !DILocation(line: 186, column: 5, scope: !849)
!867 = !DILocation(line: 187, column: 16, scope: !868)
!868 = distinct !DILexicalBlock(scope: !863, file: !47, line: 186, column: 56)
!869 = !DILocation(line: 187, column: 26, scope: !868)
!870 = !DILocation(line: 187, column: 21, scope: !868)
!871 = !DILocation(line: 187, column: 37, scope: !868)
!872 = !DILocation(line: 187, column: 31, scope: !868)
!873 = !DILocation(line: 187, column: 41, scope: !868)
!874 = !DILocation(line: 187, column: 9, scope: !868)
!875 = !DILocation(line: 188, column: 22, scope: !868)
!876 = !DILocation(line: 188, column: 16, scope: !868)
!877 = !DILocation(line: 188, column: 26, scope: !868)
!878 = !DILocation(line: 188, column: 13, scope: !868, atomGroup: 7, atomRank: 2)
!879 = !DILocation(line: 186, column: 50, scope: !863)
!880 = !DILocation(line: 186, column: 50, scope: !863, atomGroup: 8, atomRank: 2)
!881 = !DILocation(line: 186, column: 31, scope: !863, atomGroup: 5, atomRank: 1)
!882 = !DILocation(line: 186, column: 5, scope: !849, atomGroup: 6, atomRank: 1)
!883 = distinct !{!883, !866, !884}
!884 = !DILocation(line: 189, column: 5, scope: !849)
!885 = !DILocation(line: 190, column: 19, scope: !849)
!886 = !DILocation(line: 190, column: 5, scope: !849)
!887 = !DILocalVariable(name: "pkt", scope: !888, file: !47, line: 231, type: !890)
!888 = distinct !DISubprogram(name: "Ot_AddRestoreEnv", scope: !47, file: !47, line: 230, type: !48, scopeLine: 230, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !889, keyInstructions: true)
!889 = !{!887}
!890 = !DICompositeType(tag: DW_TAG_array_type, baseType: !33, size: 1152, elements: !891)
!891 = !{!892}
!892 = !DISubrange(count: 36)
!893 = !DILocation(line: 0, scope: !888, inlinedAt: !894)
!894 = distinct !DILocation(line: 191, column: 5, scope: !849)
!895 = !DILocation(line: 231, column: 5, scope: !888, inlinedAt: !894)
!896 = !DILocation(line: 231, column: 9, scope: !888, inlinedAt: !894, atomGroup: 1, atomRank: 1)
!897 = distinct !DIAssignID()
!898 = !DILocation(line: 243, column: 5, scope: !888, inlinedAt: !894)
!899 = !DILocation(line: 244, column: 1, scope: !888, inlinedAt: !894)
!900 = !DILocation(line: 192, column: 5, scope: !849, atomGroup: 10, atomRank: 1)
!901 = !DILocation(line: 193, column: 1, scope: !849, atomGroup: 11, atomRank: 1)
!902 = distinct !DISubprogram(name: "Ot_AddEnv", scope: !47, file: !47, line: 196, type: !257, scopeLine: 196, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !903, keyInstructions: true)
!903 = !{!904, !905, !906}
!904 = !DILocalVariable(name: "test", arg: 1, scope: !902, file: !47, line: 196, type: !55)
!905 = !DILocalVariable(name: "tst", scope: !902, file: !47, line: 197, type: !55)
!906 = !DILocalVariable(name: "pkt", scope: !902, file: !47, line: 198, type: !907)
!907 = !DICompositeType(tag: DW_TAG_array_type, baseType: !33, size: 2944, elements: !908)
!908 = !{!909}
!909 = !DISubrange(count: 92)
!910 = distinct !DIAssignID()
!911 = !DILocation(line: 0, scope: !902)
!912 = !DILocation(line: 197, column: 20, scope: !902, atomGroup: 1, atomRank: 2)
!913 = !DILocation(line: 198, column: 5, scope: !902)
!914 = !DILocation(line: 198, column: 19, scope: !902, atomGroup: 2, atomRank: 1)
!915 = distinct !DIAssignID()
!916 = !DILocation(line: 198, column: 19, scope: !902)
!917 = distinct !DIAssignID()
!918 = distinct !DIAssignID()
!919 = distinct !DIAssignID()
!920 = distinct !DIAssignID()
!921 = distinct !DIAssignID()
!922 = distinct !DIAssignID()
!923 = distinct !DIAssignID()
!924 = !DILocation(line: 201, column: 17, scope: !902)
!925 = !DILocation(line: 201, column: 23, scope: !902)
!926 = !DILocation(line: 201, column: 10, scope: !902)
!927 = !DILocation(line: 201, column: 10, scope: !902, atomGroup: 2, atomRank: 3)
!928 = distinct !DIAssignID()
!929 = distinct !DIAssignID()
!930 = distinct !DIAssignID()
!931 = distinct !DIAssignID()
!932 = distinct !DIAssignID()
!933 = distinct !DIAssignID()
!934 = distinct !DIAssignID()
!935 = distinct !DIAssignID()
!936 = distinct !DIAssignID()
!937 = distinct !DIAssignID()
!938 = distinct !DIAssignID()
!939 = distinct !DIAssignID()
!940 = distinct !DIAssignID()
!941 = distinct !DIAssignID()
!942 = distinct !DIAssignID()
!943 = distinct !DIAssignID()
!944 = distinct !DIAssignID()
!945 = distinct !DIAssignID()
!946 = distinct !DIAssignID()
!947 = distinct !DIAssignID()
!948 = distinct !DIAssignID()
!949 = distinct !DIAssignID()
!950 = distinct !DIAssignID()
!951 = distinct !DIAssignID()
!952 = !DILocation(line: 207, column: 16, scope: !902)
!953 = !DILocation(line: 207, column: 29, scope: !902)
!954 = !DILocation(line: 207, column: 62, scope: !902)
!955 = !DILocation(line: 207, column: 73, scope: !902)
!956 = !DILocation(line: 207, column: 40, scope: !902)
!957 = distinct !DIAssignID()
!958 = !DILocation(line: 208, column: 29, scope: !902)
!959 = !DILocation(line: 208, column: 10, scope: !902)
!960 = !DILocation(line: 208, column: 62, scope: !902)
!961 = !DILocation(line: 208, column: 43, scope: !902)
!962 = !DILocation(line: 208, column: 73, scope: !902)
!963 = !DILocation(line: 208, column: 40, scope: !902)
!964 = !DILocation(line: 208, column: 102, scope: !902)
!965 = !DILocation(line: 208, column: 83, scope: !902)
!966 = !DILocation(line: 208, column: 113, scope: !902)
!967 = !DILocation(line: 208, column: 80, scope: !902)
!968 = !DILocation(line: 208, column: 142, scope: !902)
!969 = !DILocation(line: 208, column: 123, scope: !902)
!970 = !DILocation(line: 208, column: 153, scope: !902)
!971 = !DILocation(line: 208, column: 120, scope: !902)
!972 = !DILocation(line: 208, column: 161, scope: !902, atomGroup: 2, atomRank: 3)
!973 = !DILocation(line: 208, column: 9, scope: !902, atomGroup: 2, atomRank: 2)
!974 = distinct !DIAssignID()
!975 = distinct !DIAssignID()
!976 = distinct !DIAssignID()
!977 = !DILocation(line: 209, column: 29, scope: !902)
!978 = !DILocation(line: 209, column: 62, scope: !902)
!979 = !DILocation(line: 209, column: 73, scope: !902)
!980 = !DILocation(line: 209, column: 40, scope: !902)
!981 = distinct !DIAssignID()
!982 = !DILocation(line: 210, column: 29, scope: !902)
!983 = !DILocation(line: 210, column: 10, scope: !902)
!984 = !DILocation(line: 210, column: 62, scope: !902)
!985 = !DILocation(line: 210, column: 43, scope: !902)
!986 = !DILocation(line: 210, column: 73, scope: !902)
!987 = !DILocation(line: 210, column: 40, scope: !902)
!988 = !DILocation(line: 210, column: 102, scope: !902)
!989 = !DILocation(line: 210, column: 83, scope: !902)
!990 = !DILocation(line: 210, column: 113, scope: !902)
!991 = !DILocation(line: 210, column: 80, scope: !902)
!992 = !DILocation(line: 210, column: 142, scope: !902)
!993 = !DILocation(line: 210, column: 123, scope: !902)
!994 = !DILocation(line: 210, column: 153, scope: !902)
!995 = !DILocation(line: 210, column: 120, scope: !902)
!996 = !DILocation(line: 210, column: 161, scope: !902, atomGroup: 2, atomRank: 3)
!997 = !DILocation(line: 210, column: 9, scope: !902, atomGroup: 2, atomRank: 2)
!998 = distinct !DIAssignID()
!999 = distinct !DIAssignID()
!1000 = distinct !DIAssignID()
!1001 = distinct !DIAssignID()
!1002 = distinct !DIAssignID()
!1003 = distinct !DIAssignID()
!1004 = distinct !DIAssignID()
!1005 = distinct !DIAssignID()
!1006 = distinct !DIAssignID()
!1007 = distinct !DIAssignID()
!1008 = distinct !DIAssignID()
!1009 = distinct !DIAssignID()
!1010 = distinct !DIAssignID()
!1011 = distinct !DIAssignID()
!1012 = distinct !DIAssignID()
!1013 = distinct !DIAssignID()
!1014 = distinct !DIAssignID()
!1015 = distinct !DIAssignID()
!1016 = distinct !DIAssignID()
!1017 = distinct !DIAssignID()
!1018 = !DILocation(line: 215, column: 23, scope: !902, atomGroup: 2, atomRank: 3)
!1019 = distinct !DIAssignID()
!1020 = distinct !DIAssignID()
!1021 = distinct !DIAssignID()
!1022 = distinct !DIAssignID()
!1023 = distinct !DIAssignID()
!1024 = distinct !DIAssignID()
!1025 = distinct !DIAssignID()
!1026 = distinct !DIAssignID()
!1027 = distinct !DIAssignID()
!1028 = distinct !DIAssignID()
!1029 = distinct !DIAssignID()
!1030 = distinct !DIAssignID()
!1031 = distinct !DIAssignID()
!1032 = distinct !DIAssignID()
!1033 = distinct !DIAssignID()
!1034 = distinct !DIAssignID()
!1035 = distinct !DIAssignID()
!1036 = distinct !DIAssignID()
!1037 = distinct !DIAssignID()
!1038 = distinct !DIAssignID()
!1039 = distinct !DIAssignID()
!1040 = distinct !DIAssignID()
!1041 = distinct !DIAssignID()
!1042 = distinct !DIAssignID()
!1043 = distinct !DIAssignID()
!1044 = distinct !DIAssignID()
!1045 = distinct !DIAssignID()
!1046 = distinct !DIAssignID()
!1047 = distinct !DIAssignID()
!1048 = distinct !DIAssignID()
!1049 = distinct !DIAssignID()
!1050 = distinct !DIAssignID()
!1051 = distinct !DIAssignID()
!1052 = distinct !DIAssignID()
!1053 = distinct !DIAssignID()
!1054 = !DILocation(line: 226, column: 5, scope: !902)
!1055 = !DILocation(line: 227, column: 1, scope: !902)
!1056 = !DILocation(line: 227, column: 1, scope: !902, atomGroup: 3, atomRank: 1)
!1057 = !DISubprogram(name: "Dma_BeginDirect", scope: !1058, file: !1058, line: 125, type: !1059, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1058 = !DIFile(filename: "include/sys/dma.h", directory: "/src")
!1059 = !DISubroutineType(types: !1060)
!1060 = !{!526}
!1061 = !DISubprogram(name: "memcpy", scope: !47, file: !47, line: 39, type: !1062, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1062 = !DISubroutineType(types: !1063)
!1063 = !{!100, !100, !1064, !33}
!1064 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1065, size: 64)
!1065 = !DIDerivedType(tag: DW_TAG_const_type, baseType: null)
!1066 = !DISubprogram(name: "Dma_EndDirect", scope: !1058, file: !1058, line: 126, type: !1067, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1067 = !DISubroutineType(types: !1068)
!1068 = !{null, !526}
!1069 = distinct !DIAssignID()
!1070 = !DILocation(line: 0, scope: !888)
!1071 = !DILocation(line: 231, column: 5, scope: !888)
!1072 = !DILocation(line: 231, column: 9, scope: !888, atomGroup: 1, atomRank: 1)
!1073 = distinct !DIAssignID()
!1074 = !DILocation(line: 243, column: 5, scope: !888)
!1075 = !DILocation(line: 244, column: 1, scope: !888)
!1076 = !DILocation(line: 244, column: 1, scope: !888, atomGroup: 2, atomRank: 1)
!1077 = !DISubprogram(name: "Dma_AddData", scope: !1058, file: !1058, line: 120, type: !98, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1078 = distinct !DISubprogram(name: "Ot_Stub102C60", scope: !47, file: !47, line: 247, type: !462, scopeLine: 247, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!1079 = !DILocation(line: 248, column: 5, scope: !1078, atomGroup: 1, atomRank: 1)
!1080 = distinct !DISubprogram(name: "Ot_Stub102C68", scope: !47, file: !47, line: 252, type: !462, scopeLine: 252, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!1081 = !DILocation(line: 253, column: 5, scope: !1080, atomGroup: 1, atomRank: 1)
!1082 = distinct !DISubprogram(name: "Ot_GetCapacity", scope: !47, file: !47, line: 257, type: !462, scopeLine: 257, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!1083 = !DILocation(line: 258, column: 9, scope: !1084)
!1084 = distinct !DILexicalBlock(scope: !1082, file: !47, line: 258, column: 9)
!1085 = !DILocation(line: 258, column: 16, scope: !1084, atomGroup: 1, atomRank: 2)
!1086 = !DILocation(line: 258, column: 16, scope: !1084, atomGroup: 1, atomRank: 1)
!1087 = !DILocation(line: 261, column: 9, scope: !1088)
!1088 = distinct !DILexicalBlock(scope: !1082, file: !47, line: 261, column: 9)
!1089 = !DILocation(line: 261, column: 13, scope: !1088, atomGroup: 3, atomRank: 2)
!1090 = !DILocation(line: 261, column: 13, scope: !1088, atomGroup: 3, atomRank: 1)
!1091 = !DILocation(line: 264, column: 14, scope: !1092)
!1092 = distinct !DILexicalBlock(scope: !1082, file: !47, line: 264, column: 9)
!1093 = !DILocation(line: 264, column: 18, scope: !1092, atomGroup: 5, atomRank: 2)
!1094 = !DILocation(line: 264, column: 18, scope: !1092, atomGroup: 5, atomRank: 1)
!1095 = !DILocation(line: 267, column: 17, scope: !1082)
!1096 = !DILocation(line: 267, column: 25, scope: !1082, atomGroup: 7, atomRank: 2)
!1097 = !DILocation(line: 267, column: 5, scope: !1082, atomGroup: 7, atomRank: 1)
!1098 = !DILocation(line: 0, scope: !1082)
!1099 = !DILocation(line: 268, column: 1, scope: !1082, atomGroup: 8, atomRank: 1)
!1100 = !DILocation(line: 0, scope: !274)
!1101 = !DILocation(line: 307, column: 30, scope: !274, atomGroup: 1, atomRank: 2)
!1102 = !DILocation(line: 309, column: 16, scope: !274, atomGroup: 2, atomRank: 2)
!1103 = !DILocation(line: 309, column: 12, scope: !274, atomGroup: 2, atomRank: 1)
!1104 = !DILocation(line: 310, column: 10, scope: !274, atomGroup: 3, atomRank: 1)
!1105 = !DILocation(line: 311, column: 5, scope: !274)
!1106 = !DILocation(line: 311, column: 10, scope: !274, atomGroup: 4, atomRank: 1)
!1107 = !DILocation(line: 312, column: 5, scope: !274)
!1108 = !DILocation(line: 312, column: 10, scope: !274, atomGroup: 5, atomRank: 1)
!1109 = !DILocation(line: 313, column: 5, scope: !274)
!1110 = !DILocation(line: 313, column: 35, scope: !274, atomGroup: 6, atomRank: 1)
!1111 = !DILocation(line: 314, column: 5, scope: !274)
!1112 = !DILocation(line: 314, column: 35, scope: !274, atomGroup: 7, atomRank: 1)
!1113 = !DILocation(line: 315, column: 5, scope: !274)
!1114 = !DILocation(line: 315, column: 35, scope: !274, atomGroup: 8, atomRank: 1)
!1115 = !DILocation(line: 316, column: 5, scope: !274)
!1116 = !DILocation(line: 316, column: 35, scope: !274, atomGroup: 9, atomRank: 1)
!1117 = !DILocation(line: 317, column: 5, scope: !274)
!1118 = !DILocation(line: 317, column: 10, scope: !274, atomGroup: 10, atomRank: 1)
!1119 = !DILocation(line: 318, column: 37, scope: !274)
!1120 = !DILocation(line: 318, column: 42, scope: !274)
!1121 = !DILocation(line: 318, column: 37, scope: !274, atomGroup: 11, atomRank: 2)
!1122 = !DILocation(line: 318, column: 5, scope: !274)
!1123 = !DILocation(line: 318, column: 35, scope: !274, atomGroup: 11, atomRank: 1)
!1124 = !DILocation(line: 319, column: 37, scope: !274)
!1125 = !DILocation(line: 319, column: 42, scope: !274)
!1126 = !DILocation(line: 319, column: 37, scope: !274, atomGroup: 12, atomRank: 2)
!1127 = !DILocation(line: 319, column: 5, scope: !274)
!1128 = !DILocation(line: 319, column: 35, scope: !274, atomGroup: 12, atomRank: 1)
!1129 = !DILocation(line: 320, column: 12, scope: !274, atomGroup: 14, atomRank: 2)
!1130 = !DILocation(line: 320, column: 5, scope: !274, atomGroup: 14, atomRank: 1)
