; ModuleID = '/src/src/sys/dma.c'
source_filename = "/src/src/sys/dma.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.SifDmaData = type { i32, i32, i32, i32 }

@gDmaBuf = external local_unnamed_addr global [2 x i32], align 4
@sPortDmaSize = internal unnamed_addr global i1 false, align 4, !dbg !0
@gDmaBufEnd = external local_unnamed_addr global [2 x i32], align 4
@gDmaBufSize = external local_unnamed_addr global i32, align 4
@gDmaCur = external local_unnamed_addr global i32, align 4
@gDmaBufIdx = external local_unnamed_addr global i32, align 4
@gDmaVif1Started = external local_unnamed_addr global i32, align 4
@__const.Dma_AddTexFlush.pkt = private unnamed_addr constant [12 x i32] [i32 268435458, i32 0, i32 268435456, i32 1342177282, i32 32769, i32 268435456, i32 14, i32 0, i32 0, i32 0, i32 63, i32 0], align 16

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Dma_InitBuffers() local_unnamed_addr #0 !dbg !40 {
  %1 = tail call i32 @Port_GameBigAlloc(i32 noundef 4194304) #12, !dbg !43
  store i32 %1, ptr @gDmaBuf, align 4, !dbg !44
  %2 = icmp eq i32 %1, 0, !dbg !45
  br i1 %2, label %3, label %4, !dbg !46

3:                                                ; preds = %0
  store i32 0, ptr getelementptr inbounds nuw (i8, ptr @gDmaBuf, i64 4), align 4, !dbg !47
  br label %11, !dbg !48

4:                                                ; preds = %0
  %5 = tail call i32 @Port_GameBigAlloc(i32 noundef 4194304) #12, !dbg !50
  store i32 %5, ptr getelementptr inbounds nuw (i8, ptr @gDmaBuf, i64 4), align 4, !dbg !51
  %6 = load i32, ptr @gDmaBuf, align 4, !dbg !52
  %7 = icmp ne i32 %6, 0, !dbg !53
  %8 = icmp ne i32 %5, 0
  %9 = select i1 %7, i1 %8, i1 false, !dbg !54
  br i1 %9, label %10, label %11, !dbg !54

10:                                               ; preds = %4
  store i1 true, ptr @sPortDmaSize, align 4, !dbg !55
  br label %25, !dbg !57

11:                                               ; preds = %3, %4
  %12 = load i1, ptr @sPortDmaSize, align 4, !dbg !58
  %13 = select i1 %12, i32 4194304, i32 1048576, !dbg !58
  %14 = tail call ptr @Heap_Alloc(i32 noundef %13, i32 noundef 32, i32 noundef 0, i32 noundef 2) #12, !dbg !60
  %15 = ptrtoint ptr %14 to i64, !dbg !61
  %16 = trunc i64 %15 to i32, !dbg !61
  store i32 %16, ptr @gDmaBuf, align 4, !dbg !62
  %17 = load i1, ptr @sPortDmaSize, align 4, !dbg !63
  %18 = select i1 %17, i32 4194304, i32 1048576, !dbg !63
  %19 = tail call ptr @Heap_Alloc(i32 noundef %18, i32 noundef 32, i32 noundef 0, i32 noundef 2) #12, !dbg !64
  %20 = ptrtoint ptr %19 to i64, !dbg !65
  %21 = trunc i64 %20 to i32, !dbg !65
  store i32 %21, ptr getelementptr inbounds nuw (i8, ptr @gDmaBuf, i64 4), align 4, !dbg !66
  %22 = load i32, ptr @gDmaBuf, align 4, !dbg !67
  %23 = load i1, ptr @sPortDmaSize, align 4, !dbg !68
  %24 = select i1 %23, i32 4194304, i32 1048576, !dbg !68
  br label %25

25:                                               ; preds = %11, %10
  %26 = phi i32 [ %21, %11 ], [ %5, %10 ], !dbg !69
  %27 = phi i32 [ %24, %11 ], [ 4194304, %10 ], !dbg !68
  %28 = phi i32 [ %22, %11 ], [ %6, %10 ], !dbg !67
  %29 = add i32 %27, %28, !dbg !70
  store i32 %29, ptr @gDmaBufEnd, align 4, !dbg !71
  %30 = add i32 %26, %27, !dbg !72
  store i32 %30, ptr getelementptr inbounds nuw (i8, ptr @gDmaBufEnd, i64 4), align 4, !dbg !73
  store i32 %27, ptr @gDmaBufSize, align 4, !dbg !74
  %31 = inttoptr i32 %28 to ptr addrspace(271), !dbg !75
  store ptr addrspace(271) %31, ptr @gDmaCur, align 4, !dbg !76
  store i32 0, ptr @gDmaBufIdx, align 4, !dbg !77
  ret void, !dbg !78
}

; Function Attrs: noimplicitfloat
declare !dbg !79 dso_local i32 @Port_GameBigAlloc(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !82 dso_local ptr @Heap_Alloc(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Dma_AddData(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !87 {
    #dbg_value(ptr %0, !91, !DIExpression(), !93)
    #dbg_value(i32 %1, !92, !DIExpression(), !93)
  %3 = load ptr addrspace(271), ptr @gDmaCur, align 4, !dbg !94
  %4 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !94
  %5 = tail call ptr @memcpy(ptr noundef %4, ptr noundef %0, i32 noundef %1) #12, !dbg !95
  %6 = load ptr addrspace(271), ptr @gDmaCur, align 4, !dbg !96
  %7 = sdiv i32 %1, 16, !dbg !97
  %8 = shl nsw i32 %7, 4, !dbg !98
  %9 = getelementptr inbounds i8, ptr addrspace(271) %6, i32 %8, !dbg !99
  store ptr addrspace(271) %9, ptr @gDmaCur, align 4, !dbg !100
  ret void, !dbg !101
}

; Function Attrs: noimplicitfloat
declare !dbg !102 dso_local ptr @memcpy(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Dma_AddRef(ptr noundef %0, i32 noundef %1) local_unnamed_addr #2 !dbg !107 {
    #dbg_value(ptr %0, !109, !DIExpression(), !112)
    #dbg_value(i32 %1, !110, !DIExpression(), !112)
  %3 = load ptr addrspace(271), ptr @gDmaCur, align 4, !dbg !113
    #dbg_value(ptr addrspace(271) %3, !111, !DIExpression(), !112)
  %4 = sdiv i32 %1, 16, !dbg !114
  %5 = add nsw i32 %4, 805306368, !dbg !115
  store i32 %5, ptr addrspace(271) %3, align 4, !dbg !116
  %6 = ptrtoint ptr %0 to i64, !dbg !117
  %7 = trunc i64 %6 to i32, !dbg !117
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4, !dbg !118
  store i32 %7, ptr addrspace(271) %8, align 4, !dbg !119
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 8, !dbg !120
  store i32 0, ptr addrspace(271) %9, align 4, !dbg !121
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 12, !dbg !122
  store i32 0, ptr addrspace(271) %10, align 4, !dbg !123
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 16, !dbg !124
    #dbg_value(ptr addrspace(271) %11, !111, !DIExpression(), !112)
  store ptr addrspace(271) %11, ptr @gDmaCur, align 4, !dbg !125
  ret void, !dbg !126
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #3

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Dma_AddNext(ptr noundef %0, ptr noundef writeonly captures(none) initializes((4, 8)) %1) local_unnamed_addr #2 !dbg !127 {
    #dbg_value(ptr %0, !132, !DIExpression(), !135)
    #dbg_value(ptr %1, !133, !DIExpression(), !135)
  %3 = load ptr addrspace(271), ptr @gDmaCur, align 4, !dbg !136
    #dbg_value(ptr addrspace(271) %3, !134, !DIExpression(), !135)
  store i32 536870912, ptr addrspace(271) %3, align 4, !dbg !137
  %4 = ptrtoint ptr %0 to i64, !dbg !138
  %5 = trunc i64 %4 to i32, !dbg !138
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4, !dbg !139
  store i32 %5, ptr addrspace(271) %6, align 4, !dbg !140
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 8, !dbg !141
  store i32 0, ptr addrspace(271) %7, align 4, !dbg !142
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 12, !dbg !143
  store i32 0, ptr addrspace(271) %8, align 4, !dbg !144
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 16, !dbg !145
    #dbg_value(ptr addrspace(271) %9, !134, !DIExpression(), !135)
  %10 = ptrtoint ptr addrspace(271) %9 to i32, !dbg !146
  %11 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !147
  store i32 %10, ptr %11, align 4, !dbg !148
  store ptr addrspace(271) %9, ptr @gDmaCur, align 4, !dbg !149
  ret void, !dbg !150
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Dma_Flush() local_unnamed_addr #0 !dbg !151 {
  %1 = load ptr addrspace(271), ptr @gDmaCur, align 4, !dbg !154
    #dbg_value(ptr addrspace(271) %1, !153, !DIExpression(), !155)
  store i32 268435458, ptr addrspace(271) %1, align 4, !dbg !156
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 4, !dbg !157
  store i32 0, ptr addrspace(271) %2, align 4, !dbg !158
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 8, !dbg !159
  store i32 268435456, ptr addrspace(271) %3, align 4, !dbg !160
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 12, !dbg !161
  store i32 1342177282, ptr addrspace(271) %4, align 4, !dbg !162
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 16, !dbg !163
    #dbg_value(ptr addrspace(271) %5, !153, !DIExpression(), !155)
  store i64 1152921504606879745, ptr addrspace(271) %5, align 8, !dbg !164
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 24, !dbg !165
  store i64 14, ptr addrspace(271) %6, align 8, !dbg !166
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 32, !dbg !167
    #dbg_value(ptr addrspace(271) %7, !153, !DIExpression(), !155)
  store i64 0, ptr addrspace(271) %7, align 8, !dbg !168
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 40, !dbg !169
  store i64 97, ptr addrspace(271) %8, align 8, !dbg !170
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 48, !dbg !171
    #dbg_value(ptr addrspace(271) %9, !153, !DIExpression(), !155)
  store i32 1879048192, ptr addrspace(271) %9, align 8, !dbg !172
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 52, !dbg !173
  store i32 0, ptr addrspace(271) %10, align 4, !dbg !174
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 56, !dbg !175
  store i32 0, ptr addrspace(271) %11, align 8, !dbg !176
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 60, !dbg !177
  store i32 0, ptr addrspace(271) %12, align 4, !dbg !178
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 64, !dbg !179
  %14 = ptrtoint ptr addrspace(271) %13 to i32, !dbg !182
  %15 = load i32, ptr @gDmaBufIdx, align 4, !dbg !183
  %16 = sext i32 %15 to i64, !dbg !184
  %17 = getelementptr inbounds i32, ptr @gDmaBufEnd, i64 %16, !dbg !184
  %18 = load i32, ptr %17, align 4, !dbg !184
  %19 = icmp ult i32 %18, %14, !dbg !185
  br i1 %19, label %20, label %27, !dbg !186

20:                                               ; preds = %0
  %21 = getelementptr inbounds i32, ptr @gDmaBuf, i64 %16, !dbg !187
  %22 = load i32, ptr %21, align 4, !dbg !187
  %23 = sub i32 %14, %22, !dbg !189
  %24 = sub i32 %18, %22, !dbg !190
  tail call void @Port_DmaOverflow(i32 noundef %23, i32 noundef %24) #12, !dbg !191
  %25 = load i32, ptr @gDmaBufIdx, align 4, !dbg !192
  %26 = sext i32 %25 to i64, !dbg !193
  br label %27, !dbg !194

27:                                               ; preds = %20, %0
  %28 = phi i64 [ %26, %20 ], [ %16, %0 ], !dbg !193
  %29 = getelementptr inbounds i32, ptr @gDmaBuf, i64 %28, !dbg !193
  %30 = load i32, ptr %29, align 4, !dbg !193
    #dbg_value(i32 %30, !195, !DIExpression(), !200)
  %31 = load i32, ptr @gDmaVif1Started, align 4, !dbg !202
  %32 = icmp eq i32 %31, 0, !dbg !204
  br i1 %32, label %34, label %33, !dbg !205

33:                                               ; preds = %27
  store i32 1, ptr @gDmaVif1Started, align 4, !dbg !206
  br label %34, !dbg !208

34:                                               ; preds = %33, %27
  br label %35, !dbg !209

35:                                               ; preds = %34, %35
  %36 = load volatile i32, ptr addrspace(271) inttoptr (i32 268450816 to ptr addrspace(271)), align 1024, !dbg !210
  %37 = and i32 %36, 520093699, !dbg !211
  %38 = icmp eq i32 %37, 0, !dbg !212
  br i1 %38, label %39, label %35, !dbg !209

39:                                               ; preds = %35, %39
  %40 = load volatile i32, ptr addrspace(271) inttoptr (i32 268447776 to ptr addrspace(271)), align 32, !dbg !213
  %41 = and i32 %40, 3072, !dbg !214
  %42 = icmp eq i32 %41, 0, !dbg !215
  br i1 %42, label %43, label %39, !dbg !216

43:                                               ; preds = %39
  store volatile i32 0, ptr addrspace(271) inttoptr (i32 268472352 to ptr addrspace(271)), align 32, !dbg !217
  store volatile i32 %30, ptr addrspace(271) inttoptr (i32 268472368 to ptr addrspace(271)), align 16, !dbg !218
  store volatile i32 2, ptr addrspace(271) inttoptr (i32 268492816 to ptr addrspace(271)), align 16, !dbg !219
  tail call void @FlushCache(i32 noundef 0) #12, !dbg !220
  %44 = tail call ptr @Port_DmaChcr(i32 noundef 1) #12, !dbg !221
  store volatile i32 325, ptr %44, align 4, !dbg !222
  %45 = load i32, ptr @gDmaBufIdx, align 4, !dbg !223
  %46 = xor i32 %45, 1, !dbg !224
  store i32 %46, ptr @gDmaBufIdx, align 4, !dbg !225
  %47 = sext i32 %46 to i64, !dbg !226
  %48 = getelementptr inbounds i32, ptr @gDmaBuf, i64 %47, !dbg !226
  %49 = load i32, ptr %48, align 4, !dbg !227
  %50 = inttoptr i32 %49 to ptr addrspace(271), !dbg !228
  store ptr addrspace(271) %50, ptr @gDmaCur, align 4, !dbg !229
  ret void, !dbg !230
}

; Function Attrs: noimplicitfloat
declare !dbg !231 dso_local void @Port_DmaOverflow(i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Dma_SendVif1(i32 noundef %0) local_unnamed_addr #0 !dbg !196 {
    #dbg_value(i32 %0, !195, !DIExpression(), !234)
  %2 = load i32, ptr @gDmaVif1Started, align 4, !dbg !235
  %3 = icmp eq i32 %2, 0, !dbg !236
  br i1 %3, label %5, label %4, !dbg !237

4:                                                ; preds = %1
  store i32 1, ptr @gDmaVif1Started, align 4, !dbg !238
  br label %5, !dbg !239

5:                                                ; preds = %4, %1
  br label %6, !dbg !240

6:                                                ; preds = %5, %6
  %7 = load volatile i32, ptr addrspace(271) inttoptr (i32 268450816 to ptr addrspace(271)), align 1024, !dbg !241
  %8 = and i32 %7, 520093699, !dbg !242
  %9 = icmp eq i32 %8, 0, !dbg !243
  br i1 %9, label %10, label %6, !dbg !240

10:                                               ; preds = %6, %10
  %11 = load volatile i32, ptr addrspace(271) inttoptr (i32 268447776 to ptr addrspace(271)), align 32, !dbg !244
  %12 = and i32 %11, 3072, !dbg !245
  %13 = icmp eq i32 %12, 0, !dbg !246
  br i1 %13, label %14, label %10, !dbg !247

14:                                               ; preds = %10
  store volatile i32 0, ptr addrspace(271) inttoptr (i32 268472352 to ptr addrspace(271)), align 32, !dbg !248
  store volatile i32 %0, ptr addrspace(271) inttoptr (i32 268472368 to ptr addrspace(271)), align 16, !dbg !249
  store volatile i32 2, ptr addrspace(271) inttoptr (i32 268492816 to ptr addrspace(271)), align 16, !dbg !250
  tail call void @FlushCache(i32 noundef 0) #12, !dbg !251
  %15 = tail call ptr @Port_DmaChcr(i32 noundef 1) #12, !dbg !252
  store volatile i32 325, ptr %15, align 4, !dbg !253
  ret void, !dbg !254
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @Dma_Alloc(i32 noundef %0) local_unnamed_addr #4 !dbg !255 {
    #dbg_value(i32 %0, !259, !DIExpression(), !261)
  %2 = load ptr addrspace(271), ptr @gDmaCur, align 4, !dbg !262
    #dbg_value(ptr addrspace(271) %2, !260, !DIExpression(), !261)
  %3 = sdiv i32 %0, 16, !dbg !263
  %4 = shl nsw i32 %3, 4, !dbg !264
  %5 = getelementptr inbounds i8, ptr addrspace(271) %2, i32 %4, !dbg !265
  store ptr addrspace(271) %5, ptr @gDmaCur, align 4, !dbg !266
  %6 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !267
  ret ptr %6, !dbg !268
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local nonnull ptr @Dma_BeginDirect() local_unnamed_addr #2 !dbg !269 {
  %1 = load ptr addrspace(271), ptr @gDmaCur, align 4, !dbg !275
    #dbg_value(ptr addrspace(271) %1, !274, !DIExpression(), !276)
  store i64 0, ptr addrspace(271) %1, align 16, !dbg !277
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 8, !dbg !278
  store i64 0, ptr addrspace(271) %2, align 8, !dbg !279
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 16, !dbg !280
  %4 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !281
  ret ptr %4, !dbg !282
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Dma_EndDirect(ptr noundef %0) local_unnamed_addr #0 !dbg !283 {
    #dbg_value(ptr %0, !287, !DIExpression(), !290)
  %2 = load ptr addrspace(271), ptr @gDmaCur, align 4, !dbg !291
    #dbg_value(ptr addrspace(271) %2, !288, !DIExpression(), !290)
  %3 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !292
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 16, !dbg !294
  %5 = icmp eq ptr addrspace(271) %4, %3, !dbg !295
  br i1 %5, label %20, label %6, !dbg !296

6:                                                ; preds = %1
  %7 = ptrtoint ptr addrspace(271) %3 to i32, !dbg !297
  %8 = zext i32 %7 to i64, !dbg !297
  %9 = ptrtoint ptr addrspace(271) %2 to i32, !dbg !297
  %10 = zext i32 %9 to i64, !dbg !297
  %11 = sub nsw i64 %8, %10, !dbg !297
  %12 = lshr i64 %11, 4, !dbg !299
  %13 = trunc i64 %12 to i32, !dbg !300
  %14 = add i32 %13, -1, !dbg !300
    #dbg_value(i32 %14, !289, !DIExpression(), !290)
  %15 = or i32 %14, 268435456, !dbg !301
  store i32 %15, ptr addrspace(271) %2, align 4, !dbg !302
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 4, !dbg !303
  store i32 0, ptr addrspace(271) %16, align 4, !dbg !304
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 8, !dbg !305
  store i32 268435456, ptr addrspace(271) %17, align 4, !dbg !306
  %18 = or i32 %14, 1342177280, !dbg !307
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 12, !dbg !308
  store i32 %18, ptr addrspace(271) %19, align 4, !dbg !309
  tail call void @FlushCache(i32 noundef 0) #12, !dbg !310
  store ptr addrspace(271) %3, ptr @gDmaCur, align 4, !dbg !311
  br label %20, !dbg !312

20:                                               ; preds = %6, %1
  ret void, !dbg !313
}

; Function Attrs: noimplicitfloat
declare !dbg !314 dso_local void @FlushCache(i32 noundef) local_unnamed_addr #1

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Dma_ResetBuffers() local_unnamed_addr #2 !dbg !317 {
  %1 = load i32, ptr @gDmaBuf, align 4, !dbg !318
  %2 = inttoptr i32 %1 to ptr addrspace(271), !dbg !319
  store i32 1879048192, ptr addrspace(271) %2, align 4, !dbg !320
  %3 = load i32, ptr @gDmaBuf, align 4, !dbg !321
  %4 = inttoptr i32 %3 to ptr addrspace(271), !dbg !322
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4, !dbg !323
  store i32 0, ptr addrspace(271) %5, align 4, !dbg !324
  %6 = load i32, ptr @gDmaBuf, align 4, !dbg !325
  %7 = inttoptr i32 %6 to ptr addrspace(271), !dbg !326
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 8, !dbg !327
  store i32 0, ptr addrspace(271) %8, align 4, !dbg !328
  %9 = load i32, ptr @gDmaBuf, align 4, !dbg !329
  %10 = inttoptr i32 %9 to ptr addrspace(271), !dbg !330
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 12, !dbg !331
  store i32 0, ptr addrspace(271) %11, align 4, !dbg !332
  %12 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gDmaBuf, i64 4), align 4, !dbg !333
  %13 = inttoptr i32 %12 to ptr addrspace(271), !dbg !334
  store i32 1879048192, ptr addrspace(271) %13, align 4, !dbg !335
  %14 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gDmaBuf, i64 4), align 4, !dbg !336
  %15 = inttoptr i32 %14 to ptr addrspace(271), !dbg !337
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 4, !dbg !338
  store i32 0, ptr addrspace(271) %16, align 4, !dbg !339
  %17 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gDmaBuf, i64 4), align 4, !dbg !340
  %18 = inttoptr i32 %17 to ptr addrspace(271), !dbg !341
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 8, !dbg !342
  store i32 0, ptr addrspace(271) %19, align 4, !dbg !343
  %20 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gDmaBuf, i64 4), align 4, !dbg !344
  %21 = inttoptr i32 %20 to ptr addrspace(271), !dbg !345
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 12, !dbg !346
  store i32 0, ptr addrspace(271) %22, align 4, !dbg !347
  %23 = load i32, ptr @gDmaBufIdx, align 4, !dbg !348
  %24 = sext i32 %23 to i64, !dbg !349
  %25 = getelementptr inbounds i32, ptr @gDmaBuf, i64 %24, !dbg !349
  %26 = load i32, ptr %25, align 4, !dbg !350
  %27 = inttoptr i32 %26 to ptr addrspace(271), !dbg !351
  store ptr addrspace(271) %27, ptr @gDmaCur, align 4, !dbg !352
  ret void, !dbg !353
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @Dma_GetBufSize() local_unnamed_addr #5 !dbg !354 {
  %1 = load i32, ptr @gDmaBufSize, align 4, !dbg !357
  ret i32 %1, !dbg !358
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @Dma_GetUsedSize() local_unnamed_addr #5 !dbg !359 {
  %1 = load ptr addrspace(271), ptr @gDmaCur, align 4, !dbg !360
  %2 = ptrtoint ptr addrspace(271) %1 to i32, !dbg !361
  %3 = load i32, ptr @gDmaBufIdx, align 4, !dbg !362
  %4 = sext i32 %3 to i64, !dbg !363
  %5 = getelementptr inbounds i32, ptr @gDmaBuf, i64 %4, !dbg !363
  %6 = load i32, ptr %5, align 4, !dbg !363
  %7 = sub i32 %2, %6, !dbg !364
  ret i32 %7, !dbg !365
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @Dma_GetFreeSize() local_unnamed_addr #5 !dbg !366 {
  %1 = load i32, ptr @gDmaBufSize, align 4, !dbg !367
  %2 = load ptr addrspace(271), ptr @gDmaCur, align 4, !dbg !369
  %3 = ptrtoint ptr addrspace(271) %2 to i32, !dbg !371
  %4 = load i32, ptr @gDmaBufIdx, align 4, !dbg !372
  %5 = sext i32 %4 to i64, !dbg !373
  %6 = getelementptr inbounds i32, ptr @gDmaBuf, i64 %5, !dbg !373
  %7 = load i32, ptr %6, align 4, !dbg !373
  %8 = sub i32 %1, %3, !dbg !374
  %9 = add i32 %8, %7, !dbg !375
  ret i32 %9, !dbg !376
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Dma_LendBufferTails(ptr noundef writeonly captures(none) initializes((0, 4)) %0, ptr noundef writeonly captures(none) initializes((0, 4)) %1, ptr noundef writeonly captures(none) initializes((0, 4)) %2) local_unnamed_addr #2 !dbg !377 {
    #dbg_value(ptr %0, !382, !DIExpression(), !385)
    #dbg_value(ptr %1, !383, !DIExpression(), !385)
    #dbg_value(ptr %2, !384, !DIExpression(), !385)
  store i32 331776, ptr @gDmaBufSize, align 4, !dbg !386
  %4 = load i32, ptr @gDmaBuf, align 4, !dbg !387
  %5 = add i32 %4, 331776, !dbg !388
  store i32 %5, ptr @gDmaBufEnd, align 4, !dbg !389
  %6 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gDmaBuf, i64 4), align 4, !dbg !390
  %7 = add i32 %6, 331776, !dbg !391
  store i32 %7, ptr getelementptr inbounds nuw (i8, ptr @gDmaBufEnd, i64 4), align 4, !dbg !392
  store i32 %5, ptr %0, align 4, !dbg !393
  %8 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gDmaBufEnd, i64 4), align 4, !dbg !394
  store i32 %8, ptr %1, align 4, !dbg !395
  store i32 716800, ptr %2, align 4, !dbg !396
  ret void, !dbg !397
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Dma_ReclaimBufferTails() local_unnamed_addr #4 !dbg !398 {
  %1 = load i1, ptr @sPortDmaSize, align 4, !dbg !399
  %2 = select i1 %1, i32 4194304, i32 1048576, !dbg !399
  store i32 %2, ptr @gDmaBufSize, align 4, !dbg !400
  %3 = load i32, ptr @gDmaBuf, align 4, !dbg !401
  %4 = add i32 %3, %2, !dbg !402
  store i32 %4, ptr @gDmaBufEnd, align 4, !dbg !403
  %5 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gDmaBuf, i64 4), align 4, !dbg !404
  %6 = add i32 %5, %2, !dbg !405
  store i32 %6, ptr getelementptr inbounds nuw (i8, ptr @gDmaBufEnd, i64 4), align 4, !dbg !406
  ret void, !dbg !407
}

; Function Attrs: nofree noimplicitfloat norecurse nounwind memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Dma_InitController() local_unnamed_addr #6 !dbg !408 {
  store volatile i32 1, ptr addrspace(271) inttoptr (i32 268492800 to ptr addrspace(271)), align 8192, !dbg !409
  store volatile i32 -2080440318, ptr addrspace(271) inttoptr (i32 268492832 to ptr addrspace(271)), align 32, !dbg !410
  store volatile i32 0, ptr addrspace(271) inttoptr (i32 268492816 to ptr addrspace(271)), align 16, !dbg !411
  ret void, !dbg !412
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @Dma_WaitCond() local_unnamed_addr #7 !dbg !413 {
  ret void, !dbg !414
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @Dma_WaitVu1() local_unnamed_addr #7 !dbg !415 {
  ret void, !dbg !416
}

; Function Attrs: noimplicitfloat
declare !dbg !417 dso_local ptr @Port_DmaChcr(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Dma_SendVif1Sync(i32 noundef %0) local_unnamed_addr #0 !dbg !421 {
    #dbg_value(i32 %0, !423, !DIExpression(), !424)
  br label %2, !dbg !425

2:                                                ; preds = %2, %1
  %3 = load volatile i32, ptr addrspace(271) inttoptr (i32 268450816 to ptr addrspace(271)), align 1024, !dbg !426
  %4 = and i32 %3, 520093699, !dbg !427
  %5 = icmp eq i32 %4, 0, !dbg !428
  br i1 %5, label %6, label %2, !dbg !429

6:                                                ; preds = %2, %6
  %7 = load volatile i32, ptr addrspace(271) inttoptr (i32 268447776 to ptr addrspace(271)), align 32, !dbg !430
  %8 = and i32 %7, 3072, !dbg !431
  %9 = icmp eq i32 %8, 0, !dbg !432
  br i1 %9, label %10, label %6, !dbg !433

10:                                               ; preds = %6
  store volatile i32 0, ptr addrspace(271) inttoptr (i32 268472352 to ptr addrspace(271)), align 32, !dbg !434
  store volatile i32 %0, ptr addrspace(271) inttoptr (i32 268472368 to ptr addrspace(271)), align 16, !dbg !435
  store volatile i32 2, ptr addrspace(271) inttoptr (i32 268492816 to ptr addrspace(271)), align 16, !dbg !436
  tail call void @FlushCache(i32 noundef 0) #12, !dbg !437
  %11 = tail call ptr @Port_DmaChcr(i32 noundef 1) #12, !dbg !438
  store volatile i32 325, ptr %11, align 4, !dbg !439
  br label %12, !dbg !440

12:                                               ; preds = %12, %10
  %13 = load volatile i32, ptr addrspace(271) inttoptr (i32 268450816 to ptr addrspace(271)), align 1024, !dbg !441
  %14 = and i32 %13, 520093699, !dbg !442
  %15 = icmp eq i32 %14, 0, !dbg !443
  br i1 %15, label %16, label %12, !dbg !444

16:                                               ; preds = %12, %16
  %17 = load volatile i32, ptr addrspace(271) inttoptr (i32 268447776 to ptr addrspace(271)), align 32, !dbg !445
  %18 = and i32 %17, 3072, !dbg !446
  %19 = icmp eq i32 %18, 0, !dbg !447
  br i1 %19, label %20, label %16, !dbg !448

20:                                               ; preds = %16
  ret void, !dbg !449
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Dma_SendVif1Spr(i32 noundef %0) local_unnamed_addr #0 !dbg !450 {
    #dbg_value(i32 %0, !452, !DIExpression(), !453)
  br label %2, !dbg !454

2:                                                ; preds = %2, %1
  %3 = load volatile i32, ptr addrspace(271) inttoptr (i32 268450816 to ptr addrspace(271)), align 1024, !dbg !455
  %4 = and i32 %3, 520093699, !dbg !456
  %5 = icmp eq i32 %4, 0, !dbg !457
  br i1 %5, label %6, label %2, !dbg !458

6:                                                ; preds = %2, %6
  %7 = load volatile i32, ptr addrspace(271) inttoptr (i32 268447776 to ptr addrspace(271)), align 32, !dbg !459
  %8 = and i32 %7, 3072, !dbg !460
  %9 = icmp eq i32 %8, 0, !dbg !461
  br i1 %9, label %10, label %6, !dbg !462

10:                                               ; preds = %6
  store volatile i32 0, ptr addrspace(271) inttoptr (i32 268472352 to ptr addrspace(271)), align 32, !dbg !463
  %11 = or i32 %0, -2147483648, !dbg !464
  store volatile i32 %11, ptr addrspace(271) inttoptr (i32 268472368 to ptr addrspace(271)), align 16, !dbg !465
  store volatile i32 2, ptr addrspace(271) inttoptr (i32 268492816 to ptr addrspace(271)), align 16, !dbg !466
  tail call void @FlushCache(i32 noundef 0) #12, !dbg !467
  %12 = tail call ptr @Port_DmaChcr(i32 noundef 1) #12, !dbg !468
  store volatile i32 325, ptr %12, align 4, !dbg !469
  ret void, !dbg !470
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Dma_SendVif1SprSync(i32 noundef %0) local_unnamed_addr #0 !dbg !471 {
    #dbg_value(i32 %0, !473, !DIExpression(), !474)
  br label %2, !dbg !475

2:                                                ; preds = %2, %1
  %3 = load volatile i32, ptr addrspace(271) inttoptr (i32 268450816 to ptr addrspace(271)), align 1024, !dbg !476
  %4 = and i32 %3, 520093699, !dbg !477
  %5 = icmp eq i32 %4, 0, !dbg !478
  br i1 %5, label %6, label %2, !dbg !479

6:                                                ; preds = %2, %6
  %7 = load volatile i32, ptr addrspace(271) inttoptr (i32 268447776 to ptr addrspace(271)), align 32, !dbg !480
  %8 = and i32 %7, 3072, !dbg !481
  %9 = icmp eq i32 %8, 0, !dbg !482
  br i1 %9, label %10, label %6, !dbg !483

10:                                               ; preds = %6
  store volatile i32 0, ptr addrspace(271) inttoptr (i32 268472352 to ptr addrspace(271)), align 32, !dbg !484
  %11 = or i32 %0, -2147483648, !dbg !485
  store volatile i32 %11, ptr addrspace(271) inttoptr (i32 268472368 to ptr addrspace(271)), align 16, !dbg !486
  store volatile i32 2, ptr addrspace(271) inttoptr (i32 268492816 to ptr addrspace(271)), align 16, !dbg !487
  tail call void @FlushCache(i32 noundef 0) #12, !dbg !488
  %12 = tail call ptr @Port_DmaChcr(i32 noundef 1) #12, !dbg !489
  store volatile i32 325, ptr %12, align 4, !dbg !490
  br label %13, !dbg !491

13:                                               ; preds = %13, %10
  %14 = load volatile i32, ptr addrspace(271) inttoptr (i32 268450816 to ptr addrspace(271)), align 1024, !dbg !492
  %15 = and i32 %14, 520093699, !dbg !493
  %16 = icmp eq i32 %15, 0, !dbg !494
  br i1 %16, label %17, label %13, !dbg !495

17:                                               ; preds = %13, %17
  %18 = load volatile i32, ptr addrspace(271) inttoptr (i32 268447776 to ptr addrspace(271)), align 32, !dbg !496
  %19 = and i32 %18, 3072, !dbg !497
  %20 = icmp eq i32 %19, 0, !dbg !498
  br i1 %20, label %21, label %17, !dbg !499

21:                                               ; preds = %17
  ret void, !dbg !500
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Dma_SendGifChain(i32 noundef %0) local_unnamed_addr #0 !dbg !501 {
    #dbg_value(i32 %0, !503, !DIExpression(), !504)
  br label %2, !dbg !505

2:                                                ; preds = %7, %1
  %3 = tail call ptr @Port_DmaChcr(i32 noundef 2) #12, !dbg !506
  %4 = load volatile i32, ptr %3, align 4, !dbg !508
  %5 = and i32 %4, 256, !dbg !509
  %6 = icmp eq i32 %5, 0, !dbg !510
  br i1 %6, label %8, label %7, !dbg !511

7:                                                ; preds = %2, %8
  br label %2, !dbg !506, !llvm.loop !512

8:                                                ; preds = %2
  %9 = load volatile i32, ptr addrspace(271) inttoptr (i32 268447776 to ptr addrspace(271)), align 32, !dbg !514
  %10 = and i32 %9, 3072, !dbg !515
  %11 = icmp eq i32 %10, 0, !dbg !516
  br i1 %11, label %12, label %7, !dbg !517

12:                                               ; preds = %8
  store volatile i32 0, ptr addrspace(271) inttoptr (i32 268476448 to ptr addrspace(271)), align 32, !dbg !518
  store volatile i32 %0, ptr addrspace(271) inttoptr (i32 268476464 to ptr addrspace(271)), align 16, !dbg !519
  store volatile i32 4, ptr addrspace(271) inttoptr (i32 268492816 to ptr addrspace(271)), align 16, !dbg !520
  tail call void @FlushCache(i32 noundef 0) #12, !dbg !521
  %13 = tail call ptr @Port_DmaChcr(i32 noundef 2) #12, !dbg !522
  store volatile i32 325, ptr %13, align 4, !dbg !523
  ret void, !dbg !524
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Dma_SendGifChainSync(i32 noundef %0) local_unnamed_addr #0 !dbg !525 {
    #dbg_value(i32 %0, !527, !DIExpression(), !528)
  br label %2, !dbg !529

2:                                                ; preds = %7, %1
  %3 = tail call ptr @Port_DmaChcr(i32 noundef 2) #12, !dbg !530
  %4 = load volatile i32, ptr %3, align 4, !dbg !532
  %5 = and i32 %4, 256, !dbg !533
  %6 = icmp eq i32 %5, 0, !dbg !534
  br i1 %6, label %8, label %7, !dbg !535

7:                                                ; preds = %2, %8
  br label %2, !dbg !530, !llvm.loop !536

8:                                                ; preds = %2
  %9 = load volatile i32, ptr addrspace(271) inttoptr (i32 268447776 to ptr addrspace(271)), align 32, !dbg !538
  %10 = and i32 %9, 3072, !dbg !539
  %11 = icmp eq i32 %10, 0, !dbg !540
  br i1 %11, label %12, label %7, !dbg !541

12:                                               ; preds = %8
  store volatile i32 0, ptr addrspace(271) inttoptr (i32 268476448 to ptr addrspace(271)), align 32, !dbg !542
  store volatile i32 %0, ptr addrspace(271) inttoptr (i32 268476464 to ptr addrspace(271)), align 16, !dbg !543
  store volatile i32 4, ptr addrspace(271) inttoptr (i32 268492816 to ptr addrspace(271)), align 16, !dbg !544
  tail call void @FlushCache(i32 noundef 0) #12, !dbg !545
  %13 = tail call ptr @Port_DmaChcr(i32 noundef 2) #12, !dbg !546
  store volatile i32 325, ptr %13, align 4, !dbg !547
  br label %14, !dbg !548

14:                                               ; preds = %19, %12
  %15 = tail call ptr @Port_DmaChcr(i32 noundef 2) #12, !dbg !549
  %16 = load volatile i32, ptr %15, align 4, !dbg !551
  %17 = and i32 %16, 256, !dbg !552
  %18 = icmp eq i32 %17, 0, !dbg !553
  br i1 %18, label %20, label %19, !dbg !554

19:                                               ; preds = %14, %20
  br label %14, !dbg !549, !llvm.loop !555

20:                                               ; preds = %14
  %21 = load volatile i32, ptr addrspace(271) inttoptr (i32 268447776 to ptr addrspace(271)), align 32, !dbg !557
  %22 = and i32 %21, 3072, !dbg !558
  %23 = icmp eq i32 %22, 0, !dbg !559
  br i1 %23, label %24, label %19, !dbg !560

24:                                               ; preds = %20
  ret void, !dbg !561
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Dma_SendGifNoWait(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !562 {
    #dbg_value(i32 %0, !566, !DIExpression(), !568)
    #dbg_value(i32 %1, !567, !DIExpression(), !568)
  br label %3, !dbg !569

3:                                                ; preds = %8, %2
  %4 = tail call ptr @Port_DmaChcr(i32 noundef 2) #12, !dbg !570
  %5 = load volatile i32, ptr %4, align 4, !dbg !572
  %6 = and i32 %5, 256, !dbg !573
  %7 = icmp eq i32 %6, 0, !dbg !574
  br i1 %7, label %9, label %8, !dbg !575

8:                                                ; preds = %3, %9
  br label %3, !dbg !570, !llvm.loop !576

9:                                                ; preds = %3
  %10 = load volatile i32, ptr addrspace(271) inttoptr (i32 268447776 to ptr addrspace(271)), align 32, !dbg !578
  %11 = and i32 %10, 3072, !dbg !579
  %12 = icmp eq i32 %11, 0, !dbg !580
  br i1 %12, label %13, label %8, !dbg !581

13:                                               ; preds = %9
  store volatile i32 %1, ptr addrspace(271) inttoptr (i32 268476448 to ptr addrspace(271)), align 32, !dbg !582
  store volatile i32 %0, ptr addrspace(271) inttoptr (i32 268476432 to ptr addrspace(271)), align 16, !dbg !583
  tail call void @FlushCache(i32 noundef 0) #12, !dbg !584
  %14 = tail call ptr @Port_DmaChcr(i32 noundef 2) #12, !dbg !585
  store volatile i32 257, ptr %14, align 4, !dbg !586
  ret void, !dbg !587
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Dma_SendGif(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !588 {
    #dbg_value(i32 %0, !590, !DIExpression(), !592)
    #dbg_value(i32 %1, !591, !DIExpression(), !592)
  br label %3, !dbg !593

3:                                                ; preds = %8, %2
  %4 = tail call ptr @Port_DmaChcr(i32 noundef 2) #12, !dbg !594
  %5 = load volatile i32, ptr %4, align 4, !dbg !596
  %6 = and i32 %5, 256, !dbg !597
  %7 = icmp eq i32 %6, 0, !dbg !598
  br i1 %7, label %9, label %8, !dbg !599

8:                                                ; preds = %3, %9
  br label %3, !dbg !594, !llvm.loop !600

9:                                                ; preds = %3
  %10 = load volatile i32, ptr addrspace(271) inttoptr (i32 268447776 to ptr addrspace(271)), align 32, !dbg !602
  %11 = and i32 %10, 3072, !dbg !603
  %12 = icmp eq i32 %11, 0, !dbg !604
  br i1 %12, label %13, label %8, !dbg !605

13:                                               ; preds = %9
  store volatile i32 %1, ptr addrspace(271) inttoptr (i32 268476448 to ptr addrspace(271)), align 32, !dbg !606
  store volatile i32 %0, ptr addrspace(271) inttoptr (i32 268476432 to ptr addrspace(271)), align 16, !dbg !607
  tail call void @FlushCache(i32 noundef 0) #12, !dbg !608
  %14 = tail call ptr @Port_DmaChcr(i32 noundef 2) #12, !dbg !609
  store volatile i32 257, ptr %14, align 4, !dbg !610
  br label %15, !dbg !611

15:                                               ; preds = %20, %13
  %16 = tail call ptr @Port_DmaChcr(i32 noundef 2) #12, !dbg !612
  %17 = load volatile i32, ptr %16, align 4, !dbg !614
  %18 = and i32 %17, 256, !dbg !615
  %19 = icmp eq i32 %18, 0, !dbg !616
  br i1 %19, label %21, label %20, !dbg !617

20:                                               ; preds = %15, %21
  br label %15, !dbg !612, !llvm.loop !618

21:                                               ; preds = %15
  %22 = load volatile i32, ptr addrspace(271) inttoptr (i32 268447776 to ptr addrspace(271)), align 32, !dbg !620
  %23 = and i32 %22, 3072, !dbg !621
  %24 = icmp eq i32 %23, 0, !dbg !622
  br i1 %24, label %25, label %20, !dbg !623

25:                                               ; preds = %21
  ret void, !dbg !624
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Dma_WaitGif() local_unnamed_addr #0 !dbg !625 {
  br label %1, !dbg !626

1:                                                ; preds = %6, %0
  %2 = tail call ptr @Port_DmaChcr(i32 noundef 2) #12, !dbg !627
  %3 = load volatile i32, ptr %2, align 4, !dbg !629
  %4 = and i32 %3, 256, !dbg !630
  %5 = icmp eq i32 %4, 0, !dbg !631
  br i1 %5, label %7, label %6, !dbg !632

6:                                                ; preds = %1, %7
  br label %1, !dbg !627, !llvm.loop !633

7:                                                ; preds = %1
  %8 = load volatile i32, ptr addrspace(271) inttoptr (i32 268447776 to ptr addrspace(271)), align 32, !dbg !635
  %9 = and i32 %8, 3072, !dbg !636
  %10 = icmp eq i32 %9, 0, !dbg !637
  br i1 %10, label %11, label %6, !dbg !638

11:                                               ; preds = %7
  ret void, !dbg !639
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Dma_SendToIop(ptr noundef %0, ptr noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !640 {
  %4 = alloca %struct.SifDmaData, align 4, !DIAssignID !657
    #dbg_assign(i1 poison, !647, !DIExpression(), !657, ptr %4, !DIExpression(), !658)
    #dbg_value(ptr %0, !644, !DIExpression(), !658)
    #dbg_value(ptr %1, !645, !DIExpression(), !658)
    #dbg_value(i32 %2, !646, !DIExpression(), !658)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #13, !dbg !659
  %5 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !660
  %6 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !661
  store ptr addrspace(271) %5, ptr %6, align 4, !dbg !662, !DIAssignID !663
    #dbg_assign(ptr addrspace(271) %5, !647, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !663, ptr %6, !DIExpression(), !658)
  %7 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !664
  store ptr addrspace(271) %7, ptr %4, align 4, !dbg !665, !DIAssignID !666
    #dbg_assign(ptr addrspace(271) %7, !647, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !666, ptr %4, !DIExpression(), !658)
  %8 = getelementptr inbounds nuw i8, ptr %4, i64 8, !dbg !667
  store i32 %2, ptr %8, align 4, !dbg !668, !DIAssignID !669
    #dbg_assign(i32 %2, !647, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !669, ptr %8, !DIExpression(), !658)
  %9 = getelementptr inbounds nuw i8, ptr %4, i64 12, !dbg !670
  store i32 0, ptr %9, align 4, !dbg !671, !DIAssignID !672
    #dbg_assign(i32 0, !647, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !672, ptr %9, !DIExpression(), !658)
  tail call void @FlushCache(i32 noundef 0) #12, !dbg !673
  %10 = call i32 @sceSifSetDma(ptr noundef nonnull %4, i32 noundef 1) #12, !dbg !674
    #dbg_value(i32 %10, !656, !DIExpression(), !658)
  br label %11, !dbg !675

11:                                               ; preds = %11, %3
  %12 = call i32 @sceSifDmaStat(i32 noundef %10) #12, !dbg !676
  %13 = icmp sgt i32 %12, -1, !dbg !677
  br i1 %13, label %11, label %14, !dbg !678

14:                                               ; preds = %11
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #13, !dbg !679
  ret void, !dbg !680
}

; Function Attrs: noimplicitfloat
declare !dbg !681 dso_local i32 @sceSifSetDma(ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !685 dso_local i32 @sceSifDmaStat(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Dma_AddTexFlush() local_unnamed_addr #0 !dbg !688 {
  %1 = alloca [12 x i32], align 16, !DIAssignID !694
    #dbg_assign(i1 poison, !690, !DIExpression(), !694, ptr %1, !DIExpression(), !695)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #13, !dbg !696
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(48) %1, ptr noundef nonnull align 16 dereferenceable(48) @__const.Dma_AddTexFlush.pkt, i64 48, i1 false), !dbg !697, !DIAssignID !698
    #dbg_assign(i1 poison, !690, !DIExpression(), !698, ptr %1, !DIExpression(), !695)
    #dbg_value(ptr %1, !91, !DIExpression(), !699)
    #dbg_value(i32 48, !92, !DIExpression(), !699)
  %2 = load ptr addrspace(271), ptr @gDmaCur, align 4, !dbg !701
  %3 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !701
  %4 = call ptr @memcpy(ptr noundef %3, ptr noundef nonnull %1, i32 noundef 48) #12, !dbg !702
  %5 = load ptr addrspace(271), ptr @gDmaCur, align 4, !dbg !703
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 48, !dbg !704
  store ptr addrspace(271) %6, ptr @gDmaCur, align 4, !dbg !705
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #13, !dbg !706
  ret void, !dbg !707
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #8

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Dma_AddFrame(i32 noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !708 {
  %4 = alloca [16 x i32], align 16, !DIAssignID !720
    #dbg_assign(i1 poison, !716, !DIExpression(), !720, ptr %4, !DIExpression(), !721)
    #dbg_value(i32 %0, !712, !DIExpression(), !721)
    #dbg_value(i32 %1, !713, !DIExpression(), !721)
    #dbg_value(i32 %2, !714, !DIExpression(), !721)
  %5 = sext i32 %0 to i64, !dbg !722
  %6 = sext i32 %1 to i64, !dbg !723
  %7 = shl nsw i64 %6, 16, !dbg !724
  %8 = or i64 %7, %5, !dbg !725
  %9 = sext i32 %2 to i64, !dbg !726
  %10 = shl nsw i64 %9, 32, !dbg !727
  %11 = or i64 %8, %10, !dbg !728
    #dbg_value(!DIArgList(i64 %8, i64 %10), !715, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_or, DW_OP_stack_value), !721)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #13, !dbg !729
  store i32 268435459, ptr %4, align 16, !dbg !730, !DIAssignID !731
    #dbg_assign(i32 268435459, !716, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !731, ptr %4, !DIExpression(), !721)
  %12 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !732
  store i32 0, ptr %12, align 4, !dbg !730, !DIAssignID !733
    #dbg_assign(i32 0, !716, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !733, ptr %12, !DIExpression(), !721)
  %13 = getelementptr inbounds nuw i8, ptr %4, i64 8, !dbg !732
  store i32 268435456, ptr %13, align 8, !dbg !730, !DIAssignID !734
    #dbg_assign(i32 268435456, !716, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !734, ptr %13, !DIExpression(), !721)
  %14 = getelementptr inbounds nuw i8, ptr %4, i64 12, !dbg !732
  store i32 1342177283, ptr %14, align 4, !dbg !730, !DIAssignID !735
    #dbg_assign(i32 1342177283, !716, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !735, ptr %14, !DIExpression(), !721)
  %15 = getelementptr inbounds nuw i8, ptr %4, i64 16, !dbg !732
  store i32 32770, ptr %15, align 16, !dbg !730, !DIAssignID !736
    #dbg_assign(i32 32770, !716, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !736, ptr %15, !DIExpression(), !721)
  %16 = getelementptr inbounds nuw i8, ptr %4, i64 20, !dbg !732
  store i32 268435456, ptr %16, align 4, !dbg !730, !DIAssignID !737
    #dbg_assign(i32 268435456, !716, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !737, ptr %16, !DIExpression(), !721)
  %17 = getelementptr inbounds nuw i8, ptr %4, i64 24, !dbg !732
  store i32 14, ptr %17, align 8, !dbg !730, !DIAssignID !738
    #dbg_assign(i32 14, !716, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !738, ptr %17, !DIExpression(), !721)
  %18 = getelementptr inbounds nuw i8, ptr %4, i64 28, !dbg !732
  store i32 0, ptr %18, align 4, !dbg !730, !DIAssignID !739
    #dbg_assign(i32 0, !716, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !739, ptr %18, !DIExpression(), !721)
  %19 = getelementptr inbounds nuw i8, ptr %4, i64 32, !dbg !732
  %20 = trunc i64 %8 to i32, !dbg !740
  store i32 %20, ptr %19, align 16, !dbg !730, !DIAssignID !741
    #dbg_assign(i32 %20, !716, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !741, ptr %19, !DIExpression(), !721)
  %21 = getelementptr inbounds nuw i8, ptr %4, i64 36, !dbg !732
  %22 = lshr i64 %11, 32, !dbg !742
  %23 = trunc nuw i64 %22 to i32, !dbg !743
  store i32 %23, ptr %21, align 4, !dbg !730, !DIAssignID !744
    #dbg_assign(i32 %23, !716, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !744, ptr %21, !DIExpression(), !721)
  %24 = getelementptr inbounds nuw i8, ptr %4, i64 40, !dbg !732
  store i32 76, ptr %24, align 8, !dbg !730, !DIAssignID !745
    #dbg_assign(i32 76, !716, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !745, ptr %24, !DIExpression(), !721)
  %25 = getelementptr inbounds nuw i8, ptr %4, i64 44, !dbg !732
  store i32 0, ptr %25, align 4, !dbg !730, !DIAssignID !746
    #dbg_assign(i32 0, !716, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !746, ptr %25, !DIExpression(), !721)
  %26 = getelementptr inbounds nuw i8, ptr %4, i64 48, !dbg !732
  store i32 %20, ptr %26, align 16, !dbg !730, !DIAssignID !747
    #dbg_assign(i32 %20, !716, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !747, ptr %26, !DIExpression(), !721)
  %27 = getelementptr inbounds nuw i8, ptr %4, i64 52, !dbg !732
  store i32 %23, ptr %27, align 4, !dbg !730, !DIAssignID !748
    #dbg_assign(i32 %23, !716, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !748, ptr %27, !DIExpression(), !721)
  %28 = getelementptr inbounds nuw i8, ptr %4, i64 56, !dbg !732
  store i32 77, ptr %28, align 8, !dbg !730, !DIAssignID !749
    #dbg_assign(i32 77, !716, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !749, ptr %28, !DIExpression(), !721)
  %29 = getelementptr inbounds nuw i8, ptr %4, i64 60, !dbg !732
  store i32 0, ptr %29, align 4, !dbg !730, !DIAssignID !750
    #dbg_assign(i32 0, !716, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !750, ptr %29, !DIExpression(), !721)
    #dbg_value(ptr %4, !91, !DIExpression(), !751)
    #dbg_value(i32 64, !92, !DIExpression(), !751)
  %30 = load ptr addrspace(271), ptr @gDmaCur, align 4, !dbg !753
  %31 = addrspacecast ptr addrspace(271) %30 to ptr, !dbg !753
  %32 = call ptr @memcpy(ptr noundef %31, ptr noundef nonnull %4, i32 noundef 64) #12, !dbg !754
  %33 = load ptr addrspace(271), ptr @gDmaCur, align 4, !dbg !755
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 64, !dbg !756
  store ptr addrspace(271) %34, ptr @gDmaCur, align 4, !dbg !757
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #13, !dbg !758
  ret void, !dbg !759
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Dma_AddClamp(i32 noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, i32 noundef %5) local_unnamed_addr #0 !dbg !760 {
  %7 = alloca [16 x i32], align 16, !DIAssignID !772
    #dbg_assign(i1 poison, !771, !DIExpression(), !772, ptr %7, !DIExpression(), !773)
    #dbg_value(i32 %0, !764, !DIExpression(), !773)
    #dbg_value(i32 %1, !765, !DIExpression(), !773)
    #dbg_value(i32 %2, !766, !DIExpression(), !773)
    #dbg_value(i32 %3, !767, !DIExpression(), !773)
    #dbg_value(i32 %4, !768, !DIExpression(), !773)
    #dbg_value(i32 %5, !769, !DIExpression(), !773)
  %8 = sext i32 %0 to i64, !dbg !774
  %9 = sext i32 %1 to i64, !dbg !775
  %10 = shl nsw i64 %9, 2, !dbg !776
  %11 = or i64 %10, %8, !dbg !777
  %12 = sext i32 %2 to i64, !dbg !778
  %13 = shl nsw i64 %12, 4, !dbg !779
  %14 = or i64 %11, %13, !dbg !780
  %15 = sext i32 %3 to i64, !dbg !781
  %16 = shl nsw i64 %15, 14, !dbg !782
  %17 = or i64 %14, %16, !dbg !783
  %18 = sext i32 %4 to i64, !dbg !784
  %19 = shl nsw i64 %18, 24, !dbg !785
  %20 = or i64 %17, %19, !dbg !786
  %21 = zext i32 %5 to i64, !dbg !787
  %22 = shl i64 %21, 34, !dbg !788
  %23 = or i64 %20, %22, !dbg !789
    #dbg_value(!DIArgList(i64 %20, i64 %22), !770, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_or, DW_OP_stack_value), !773)
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #13, !dbg !790
  store i32 268435459, ptr %7, align 16, !dbg !791, !DIAssignID !792
    #dbg_assign(i32 268435459, !771, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !792, ptr %7, !DIExpression(), !773)
  %24 = getelementptr inbounds nuw i8, ptr %7, i64 4, !dbg !793
  store i32 0, ptr %24, align 4, !dbg !791, !DIAssignID !794
    #dbg_assign(i32 0, !771, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !794, ptr %24, !DIExpression(), !773)
  %25 = getelementptr inbounds nuw i8, ptr %7, i64 8, !dbg !793
  store i32 268435456, ptr %25, align 8, !dbg !791, !DIAssignID !795
    #dbg_assign(i32 268435456, !771, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !795, ptr %25, !DIExpression(), !773)
  %26 = getelementptr inbounds nuw i8, ptr %7, i64 12, !dbg !793
  store i32 1342177283, ptr %26, align 4, !dbg !791, !DIAssignID !796
    #dbg_assign(i32 1342177283, !771, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !796, ptr %26, !DIExpression(), !773)
  %27 = getelementptr inbounds nuw i8, ptr %7, i64 16, !dbg !793
  store i32 32770, ptr %27, align 16, !dbg !791, !DIAssignID !797
    #dbg_assign(i32 32770, !771, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !797, ptr %27, !DIExpression(), !773)
  %28 = getelementptr inbounds nuw i8, ptr %7, i64 20, !dbg !793
  store i32 268435456, ptr %28, align 4, !dbg !791, !DIAssignID !798
    #dbg_assign(i32 268435456, !771, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !798, ptr %28, !DIExpression(), !773)
  %29 = getelementptr inbounds nuw i8, ptr %7, i64 24, !dbg !793
  store i32 14, ptr %29, align 8, !dbg !791, !DIAssignID !799
    #dbg_assign(i32 14, !771, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !799, ptr %29, !DIExpression(), !773)
  %30 = getelementptr inbounds nuw i8, ptr %7, i64 28, !dbg !793
  store i32 0, ptr %30, align 4, !dbg !791, !DIAssignID !800
    #dbg_assign(i32 0, !771, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !800, ptr %30, !DIExpression(), !773)
  %31 = getelementptr inbounds nuw i8, ptr %7, i64 32, !dbg !793
  %32 = trunc i64 %20 to i32, !dbg !801
  store i32 %32, ptr %31, align 16, !dbg !791, !DIAssignID !802
    #dbg_assign(i32 %32, !771, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !802, ptr %31, !DIExpression(), !773)
  %33 = getelementptr inbounds nuw i8, ptr %7, i64 36, !dbg !793
  %34 = lshr i64 %23, 32, !dbg !803
  %35 = trunc nuw i64 %34 to i32, !dbg !804
  store i32 %35, ptr %33, align 4, !dbg !791, !DIAssignID !805
    #dbg_assign(i32 %35, !771, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !805, ptr %33, !DIExpression(), !773)
  %36 = getelementptr inbounds nuw i8, ptr %7, i64 40, !dbg !793
  store i32 8, ptr %36, align 8, !dbg !791, !DIAssignID !806
    #dbg_assign(i32 8, !771, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !806, ptr %36, !DIExpression(), !773)
  %37 = getelementptr inbounds nuw i8, ptr %7, i64 44, !dbg !793
  store i32 0, ptr %37, align 4, !dbg !791, !DIAssignID !807
    #dbg_assign(i32 0, !771, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !807, ptr %37, !DIExpression(), !773)
  %38 = getelementptr inbounds nuw i8, ptr %7, i64 48, !dbg !793
  store i32 %32, ptr %38, align 16, !dbg !791, !DIAssignID !808
    #dbg_assign(i32 %32, !771, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !808, ptr %38, !DIExpression(), !773)
  %39 = getelementptr inbounds nuw i8, ptr %7, i64 52, !dbg !793
  store i32 %35, ptr %39, align 4, !dbg !791, !DIAssignID !809
    #dbg_assign(i32 %35, !771, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !809, ptr %39, !DIExpression(), !773)
  %40 = getelementptr inbounds nuw i8, ptr %7, i64 56, !dbg !793
  store i32 9, ptr %40, align 8, !dbg !791, !DIAssignID !810
    #dbg_assign(i32 9, !771, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !810, ptr %40, !DIExpression(), !773)
  %41 = getelementptr inbounds nuw i8, ptr %7, i64 60, !dbg !793
  store i32 0, ptr %41, align 4, !dbg !791, !DIAssignID !811
    #dbg_assign(i32 0, !771, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !811, ptr %41, !DIExpression(), !773)
    #dbg_value(ptr %7, !91, !DIExpression(), !812)
    #dbg_value(i32 64, !92, !DIExpression(), !812)
  %42 = load ptr addrspace(271), ptr @gDmaCur, align 4, !dbg !814
  %43 = addrspacecast ptr addrspace(271) %42 to ptr, !dbg !814
  %44 = call ptr @memcpy(ptr noundef %43, ptr noundef nonnull %7, i32 noundef 64) #12, !dbg !815
  %45 = load ptr addrspace(271), ptr @gDmaCur, align 4, !dbg !816
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %45, i32 64, !dbg !817
  store ptr addrspace(271) %46, ptr @gDmaCur, align 4, !dbg !818
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #13, !dbg !819
  ret void, !dbg !820
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Dma_AddScissor(i32 noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #0 !dbg !821 {
  %5 = alloca [16 x i32], align 16, !DIAssignID !831
    #dbg_assign(i1 poison, !830, !DIExpression(), !831, ptr %5, !DIExpression(), !832)
    #dbg_value(i32 %0, !825, !DIExpression(), !832)
    #dbg_value(i32 %1, !826, !DIExpression(), !832)
    #dbg_value(i32 %2, !827, !DIExpression(), !832)
    #dbg_value(i32 %3, !828, !DIExpression(), !832)
  %6 = sext i32 %0 to i64, !dbg !833
  %7 = sext i32 %1 to i64, !dbg !834
  %8 = shl nsw i64 %7, 16, !dbg !835
  %9 = or i64 %8, %6, !dbg !836
  %10 = sext i32 %2 to i64, !dbg !837
  %11 = shl nsw i64 %10, 32, !dbg !838
  %12 = zext i32 %3 to i64, !dbg !839
  %13 = shl i64 %12, 48, !dbg !840
  %14 = or i64 %11, %13, !dbg !841
  %15 = or i64 %14, %9, !dbg !841
    #dbg_value(!DIArgList(i64 %9, i64 %13, i64 %11), !829, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 2, DW_OP_or, DW_OP_LLVM_arg, 1, DW_OP_or, DW_OP_stack_value), !832)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #13, !dbg !842
  store i32 268435459, ptr %5, align 16, !dbg !843, !DIAssignID !844
    #dbg_assign(i32 268435459, !830, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !844, ptr %5, !DIExpression(), !832)
  %16 = getelementptr inbounds nuw i8, ptr %5, i64 4, !dbg !845
  store i32 0, ptr %16, align 4, !dbg !843, !DIAssignID !846
    #dbg_assign(i32 0, !830, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !846, ptr %16, !DIExpression(), !832)
  %17 = getelementptr inbounds nuw i8, ptr %5, i64 8, !dbg !845
  store i32 268435456, ptr %17, align 8, !dbg !843, !DIAssignID !847
    #dbg_assign(i32 268435456, !830, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !847, ptr %17, !DIExpression(), !832)
  %18 = getelementptr inbounds nuw i8, ptr %5, i64 12, !dbg !845
  store i32 1342177283, ptr %18, align 4, !dbg !843, !DIAssignID !848
    #dbg_assign(i32 1342177283, !830, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !848, ptr %18, !DIExpression(), !832)
  %19 = getelementptr inbounds nuw i8, ptr %5, i64 16, !dbg !845
  store i32 32770, ptr %19, align 16, !dbg !843, !DIAssignID !849
    #dbg_assign(i32 32770, !830, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !849, ptr %19, !DIExpression(), !832)
  %20 = getelementptr inbounds nuw i8, ptr %5, i64 20, !dbg !845
  store i32 268435456, ptr %20, align 4, !dbg !843, !DIAssignID !850
    #dbg_assign(i32 268435456, !830, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !850, ptr %20, !DIExpression(), !832)
  %21 = getelementptr inbounds nuw i8, ptr %5, i64 24, !dbg !845
  store i32 14, ptr %21, align 8, !dbg !843, !DIAssignID !851
    #dbg_assign(i32 14, !830, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !851, ptr %21, !DIExpression(), !832)
  %22 = getelementptr inbounds nuw i8, ptr %5, i64 28, !dbg !845
  store i32 0, ptr %22, align 4, !dbg !843, !DIAssignID !852
    #dbg_assign(i32 0, !830, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !852, ptr %22, !DIExpression(), !832)
  %23 = getelementptr inbounds nuw i8, ptr %5, i64 32, !dbg !845
  %24 = trunc i64 %9 to i32, !dbg !853
  store i32 %24, ptr %23, align 16, !dbg !843, !DIAssignID !854
    #dbg_assign(i32 %24, !830, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !854, ptr %23, !DIExpression(), !832)
  %25 = getelementptr inbounds nuw i8, ptr %5, i64 36, !dbg !845
  %26 = lshr i64 %15, 32, !dbg !855
  %27 = trunc nuw i64 %26 to i32, !dbg !856
  store i32 %27, ptr %25, align 4, !dbg !843, !DIAssignID !857
    #dbg_assign(i32 %27, !830, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !857, ptr %25, !DIExpression(), !832)
  %28 = getelementptr inbounds nuw i8, ptr %5, i64 40, !dbg !845
  store i32 64, ptr %28, align 8, !dbg !843, !DIAssignID !858
    #dbg_assign(i32 64, !830, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !858, ptr %28, !DIExpression(), !832)
  %29 = getelementptr inbounds nuw i8, ptr %5, i64 44, !dbg !845
  store i32 0, ptr %29, align 4, !dbg !843, !DIAssignID !859
    #dbg_assign(i32 0, !830, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !859, ptr %29, !DIExpression(), !832)
  %30 = getelementptr inbounds nuw i8, ptr %5, i64 48, !dbg !845
  store i32 %24, ptr %30, align 16, !dbg !843, !DIAssignID !860
    #dbg_assign(i32 %24, !830, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !860, ptr %30, !DIExpression(), !832)
  %31 = getelementptr inbounds nuw i8, ptr %5, i64 52, !dbg !845
  store i32 %27, ptr %31, align 4, !dbg !843, !DIAssignID !861
    #dbg_assign(i32 %27, !830, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !861, ptr %31, !DIExpression(), !832)
  %32 = getelementptr inbounds nuw i8, ptr %5, i64 56, !dbg !845
  store i32 65, ptr %32, align 8, !dbg !843, !DIAssignID !862
    #dbg_assign(i32 65, !830, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !862, ptr %32, !DIExpression(), !832)
  %33 = getelementptr inbounds nuw i8, ptr %5, i64 60, !dbg !845
  store i32 0, ptr %33, align 4, !dbg !843, !DIAssignID !863
    #dbg_assign(i32 0, !830, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !863, ptr %33, !DIExpression(), !832)
    #dbg_value(ptr %5, !91, !DIExpression(), !864)
    #dbg_value(i32 64, !92, !DIExpression(), !864)
  %34 = load ptr addrspace(271), ptr @gDmaCur, align 4, !dbg !866
  %35 = addrspacecast ptr addrspace(271) %34 to ptr, !dbg !866
  %36 = call ptr @memcpy(ptr noundef %35, ptr noundef nonnull %5, i32 noundef 64) #12, !dbg !867
  %37 = load ptr addrspace(271), ptr @gDmaCur, align 4, !dbg !868
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 64, !dbg !869
  store ptr addrspace(271) %38, ptr @gDmaCur, align 4, !dbg !870
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #13, !dbg !871
  ret void, !dbg !872
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Dma_AddXyOffset(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !873 {
  %3 = alloca [16 x i32], align 16, !DIAssignID !880
    #dbg_assign(i1 poison, !879, !DIExpression(), !880, ptr %3, !DIExpression(), !881)
    #dbg_value(i32 %0, !877, !DIExpression(), !881)
    #dbg_value(i32 %1, !878, !DIExpression(), !881)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #13, !dbg !882
  store i32 268435459, ptr %3, align 16, !dbg !883, !DIAssignID !884
    #dbg_assign(i32 268435459, !879, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !884, ptr %3, !DIExpression(), !881)
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !885
  store i32 0, ptr %4, align 4, !dbg !883, !DIAssignID !886
    #dbg_assign(i32 0, !879, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !886, ptr %4, !DIExpression(), !881)
  %5 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !885
  store i32 268435456, ptr %5, align 8, !dbg !883, !DIAssignID !887
    #dbg_assign(i32 268435456, !879, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !887, ptr %5, !DIExpression(), !881)
  %6 = getelementptr inbounds nuw i8, ptr %3, i64 12, !dbg !885
  store i32 1342177283, ptr %6, align 4, !dbg !883, !DIAssignID !888
    #dbg_assign(i32 1342177283, !879, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !888, ptr %6, !DIExpression(), !881)
  %7 = getelementptr inbounds nuw i8, ptr %3, i64 16, !dbg !885
  store i32 32770, ptr %7, align 16, !dbg !883, !DIAssignID !889
    #dbg_assign(i32 32770, !879, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !889, ptr %7, !DIExpression(), !881)
  %8 = getelementptr inbounds nuw i8, ptr %3, i64 20, !dbg !885
  store i32 268435456, ptr %8, align 4, !dbg !883, !DIAssignID !890
    #dbg_assign(i32 268435456, !879, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !890, ptr %8, !DIExpression(), !881)
  %9 = getelementptr inbounds nuw i8, ptr %3, i64 24, !dbg !885
  store i32 14, ptr %9, align 8, !dbg !883, !DIAssignID !891
    #dbg_assign(i32 14, !879, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !891, ptr %9, !DIExpression(), !881)
  %10 = getelementptr inbounds nuw i8, ptr %3, i64 28, !dbg !885
  store i32 0, ptr %10, align 4, !dbg !883, !DIAssignID !892
    #dbg_assign(i32 0, !879, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !892, ptr %10, !DIExpression(), !881)
  %11 = getelementptr inbounds nuw i8, ptr %3, i64 32, !dbg !885
  %12 = shl i32 %0, 4, !dbg !893
  %13 = sext i32 %12 to i64, !dbg !894
  %14 = shl i32 %1, 4, !dbg !895
  %15 = sext i32 %14 to i64, !dbg !896
  %16 = shl nsw i64 %15, 32, !dbg !897
  %17 = or i64 %16, %13, !dbg !898
  store i32 %12, ptr %11, align 16, !dbg !883, !DIAssignID !899
    #dbg_assign(i32 %12, !879, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !899, ptr %11, !DIExpression(), !881)
  %18 = getelementptr inbounds nuw i8, ptr %3, i64 36, !dbg !885
  %19 = lshr i64 %17, 32, !dbg !900
  %20 = trunc nuw i64 %19 to i32, !dbg !901
  store i32 %20, ptr %18, align 4, !dbg !883, !DIAssignID !902
    #dbg_assign(i32 %20, !879, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !902, ptr %18, !DIExpression(), !881)
  %21 = getelementptr inbounds nuw i8, ptr %3, i64 40, !dbg !885
  store i32 24, ptr %21, align 8, !dbg !883, !DIAssignID !903
    #dbg_assign(i32 24, !879, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !903, ptr %21, !DIExpression(), !881)
  %22 = getelementptr inbounds nuw i8, ptr %3, i64 44, !dbg !885
  store i32 0, ptr %22, align 4, !dbg !883, !DIAssignID !904
    #dbg_assign(i32 0, !879, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !904, ptr %22, !DIExpression(), !881)
  %23 = getelementptr inbounds nuw i8, ptr %3, i64 48, !dbg !885
  store i32 %12, ptr %23, align 16, !dbg !883, !DIAssignID !905
    #dbg_assign(i32 %12, !879, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !905, ptr %23, !DIExpression(), !881)
  %24 = getelementptr inbounds nuw i8, ptr %3, i64 52, !dbg !885
  store i32 %20, ptr %24, align 4, !dbg !883, !DIAssignID !906
    #dbg_assign(i32 %20, !879, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !906, ptr %24, !DIExpression(), !881)
  %25 = getelementptr inbounds nuw i8, ptr %3, i64 56, !dbg !885
  store i32 25, ptr %25, align 8, !dbg !883, !DIAssignID !907
    #dbg_assign(i32 25, !879, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !907, ptr %25, !DIExpression(), !881)
  %26 = getelementptr inbounds nuw i8, ptr %3, i64 60, !dbg !885
  store i32 0, ptr %26, align 4, !dbg !883, !DIAssignID !908
    #dbg_assign(i32 0, !879, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !908, ptr %26, !DIExpression(), !881)
    #dbg_value(ptr %3, !91, !DIExpression(), !909)
    #dbg_value(i32 64, !92, !DIExpression(), !909)
  %27 = load ptr addrspace(271), ptr @gDmaCur, align 4, !dbg !911
  %28 = addrspacecast ptr addrspace(271) %27 to ptr, !dbg !911
  %29 = call ptr @memcpy(ptr noundef %28, ptr noundef nonnull %3, i32 noundef 64) #12, !dbg !912
  %30 = load ptr addrspace(271), ptr @gDmaCur, align 4, !dbg !913
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 64, !dbg !914
  store ptr addrspace(271) %31, ptr @gDmaCur, align 4, !dbg !915
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #13, !dbg !916
  ret void, !dbg !917
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Dma_AddZbuf(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !918 {
  %3 = alloca [12 x i32], align 16, !DIAssignID !923
    #dbg_assign(i1 poison, !922, !DIExpression(), !923, ptr %3, !DIExpression(), !924)
    #dbg_value(i32 %0, !920, !DIExpression(), !924)
    #dbg_value(i32 %1, !921, !DIExpression(), !924)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #13, !dbg !925
  store i32 268435458, ptr %3, align 16, !dbg !926, !DIAssignID !927
    #dbg_assign(i32 268435458, !922, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !927, ptr %3, !DIExpression(), !924)
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !928
  store i32 0, ptr %4, align 4, !dbg !926, !DIAssignID !929
    #dbg_assign(i32 0, !922, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !929, ptr %4, !DIExpression(), !924)
  %5 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !928
  store i32 268435456, ptr %5, align 8, !dbg !926, !DIAssignID !930
    #dbg_assign(i32 268435456, !922, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !930, ptr %5, !DIExpression(), !924)
  %6 = getelementptr inbounds nuw i8, ptr %3, i64 12, !dbg !928
  store i32 1342177282, ptr %6, align 4, !dbg !926, !DIAssignID !931
    #dbg_assign(i32 1342177282, !922, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !931, ptr %6, !DIExpression(), !924)
  %7 = getelementptr inbounds nuw i8, ptr %3, i64 16, !dbg !928
  store i32 32769, ptr %7, align 16, !dbg !926, !DIAssignID !932
    #dbg_assign(i32 32769, !922, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !932, ptr %7, !DIExpression(), !924)
  %8 = getelementptr inbounds nuw i8, ptr %3, i64 20, !dbg !928
  store i32 268435456, ptr %8, align 4, !dbg !926, !DIAssignID !933
    #dbg_assign(i32 268435456, !922, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !933, ptr %8, !DIExpression(), !924)
  %9 = getelementptr inbounds nuw i8, ptr %3, i64 24, !dbg !928
  store i32 14, ptr %9, align 8, !dbg !926, !DIAssignID !934
    #dbg_assign(i32 14, !922, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !934, ptr %9, !DIExpression(), !924)
  %10 = getelementptr inbounds nuw i8, ptr %3, i64 28, !dbg !928
  store i32 0, ptr %10, align 4, !dbg !926, !DIAssignID !935
    #dbg_assign(i32 0, !922, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !935, ptr %10, !DIExpression(), !924)
  %11 = getelementptr inbounds nuw i8, ptr %3, i64 32, !dbg !928
  %12 = or i32 %0, 822083584, !dbg !936
  %13 = sext i32 %0 to i64, !dbg !936
  %14 = sext i32 %1 to i64, !dbg !937
  %15 = shl nsw i64 %14, 32, !dbg !938
  %16 = or i64 %15, %13, !dbg !939
  store i32 %12, ptr %11, align 16, !dbg !926, !DIAssignID !940
    #dbg_assign(i32 %0, !922, !DIExpression(DW_OP_constu, 822083584, DW_OP_or, DW_OP_stack_value, DW_OP_LLVM_fragment, 256, 32), !940, ptr %11, !DIExpression(), !924)
  %17 = getelementptr inbounds nuw i8, ptr %3, i64 36, !dbg !928
  %18 = lshr i64 %16, 32, !dbg !941
  %19 = trunc nuw i64 %18 to i32, !dbg !942
  store i32 %19, ptr %17, align 4, !dbg !926, !DIAssignID !943
    #dbg_assign(i32 %19, !922, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !943, ptr %17, !DIExpression(), !924)
  %20 = getelementptr inbounds nuw i8, ptr %3, i64 40, !dbg !928
  store i32 78, ptr %20, align 8, !dbg !926, !DIAssignID !944
    #dbg_assign(i32 78, !922, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !944, ptr %20, !DIExpression(), !924)
  %21 = getelementptr inbounds nuw i8, ptr %3, i64 44, !dbg !928
  store i32 0, ptr %21, align 4, !dbg !926, !DIAssignID !945
    #dbg_assign(i32 0, !922, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !945, ptr %21, !DIExpression(), !924)
    #dbg_value(ptr %3, !91, !DIExpression(), !946)
    #dbg_value(i32 48, !92, !DIExpression(), !946)
  %22 = load ptr addrspace(271), ptr @gDmaCur, align 4, !dbg !948
  %23 = addrspacecast ptr addrspace(271) %22 to ptr, !dbg !948
  %24 = call ptr @memcpy(ptr noundef %23, ptr noundef nonnull %3, i32 noundef 48) #12, !dbg !949
  %25 = load ptr addrspace(271), ptr @gDmaCur, align 4, !dbg !950
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 48, !dbg !951
  store ptr addrspace(271) %26, ptr @gDmaCur, align 4, !dbg !952
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #13, !dbg !953
  ret void, !dbg !954
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Dma_AddTex0(i64 noundef %0) local_unnamed_addr #0 !dbg !955 {
  %2 = alloca [12 x i32], align 16, !DIAssignID !961
    #dbg_assign(i1 poison, !960, !DIExpression(), !961, ptr %2, !DIExpression(), !962)
    #dbg_value(i64 %0, !959, !DIExpression(), !962)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #13, !dbg !963
  store i32 268435458, ptr %2, align 16, !dbg !964, !DIAssignID !965
    #dbg_assign(i32 268435458, !960, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !965, ptr %2, !DIExpression(), !962)
  %3 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !966
  store i32 0, ptr %3, align 4, !dbg !964, !DIAssignID !967
    #dbg_assign(i32 0, !960, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !967, ptr %3, !DIExpression(), !962)
  %4 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !966
  store i32 268435456, ptr %4, align 8, !dbg !964, !DIAssignID !968
    #dbg_assign(i32 268435456, !960, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !968, ptr %4, !DIExpression(), !962)
  %5 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !966
  store i32 1342177282, ptr %5, align 4, !dbg !964, !DIAssignID !969
    #dbg_assign(i32 1342177282, !960, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !969, ptr %5, !DIExpression(), !962)
  %6 = getelementptr inbounds nuw i8, ptr %2, i64 16, !dbg !966
  store i32 32769, ptr %6, align 16, !dbg !964, !DIAssignID !970
    #dbg_assign(i32 32769, !960, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !970, ptr %6, !DIExpression(), !962)
  %7 = getelementptr inbounds nuw i8, ptr %2, i64 20, !dbg !966
  store i32 268435456, ptr %7, align 4, !dbg !964, !DIAssignID !971
    #dbg_assign(i32 268435456, !960, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !971, ptr %7, !DIExpression(), !962)
  %8 = getelementptr inbounds nuw i8, ptr %2, i64 24, !dbg !966
  store i32 14, ptr %8, align 8, !dbg !964, !DIAssignID !972
    #dbg_assign(i32 14, !960, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !972, ptr %8, !DIExpression(), !962)
  %9 = getelementptr inbounds nuw i8, ptr %2, i64 28, !dbg !966
  store i32 0, ptr %9, align 4, !dbg !964, !DIAssignID !973
    #dbg_assign(i32 0, !960, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !973, ptr %9, !DIExpression(), !962)
  %10 = getelementptr inbounds nuw i8, ptr %2, i64 32, !dbg !966
  store i64 %0, ptr %10, align 16, !dbg !964, !DIAssignID !974
    #dbg_assign(i64 %0, !960, !DIExpression(DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value, DW_OP_LLVM_fragment, 256, 32), !974, ptr %10, !DIExpression(), !962)
    #dbg_assign(i64 %0, !960, !DIExpression(DW_OP_constu, 32, DW_OP_shr, DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value, DW_OP_LLVM_fragment, 288, 32), !974, ptr %2, !DIExpression(DW_OP_plus_uconst, 36), !962)
  %11 = getelementptr inbounds nuw i8, ptr %2, i64 40, !dbg !966
  store i32 6, ptr %11, align 8, !dbg !964, !DIAssignID !975
    #dbg_assign(i32 6, !960, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !975, ptr %11, !DIExpression(), !962)
  %12 = getelementptr inbounds nuw i8, ptr %2, i64 44, !dbg !966
  store i32 0, ptr %12, align 4, !dbg !964, !DIAssignID !976
    #dbg_assign(i32 0, !960, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !976, ptr %12, !DIExpression(), !962)
    #dbg_value(ptr %2, !91, !DIExpression(), !977)
    #dbg_value(i32 48, !92, !DIExpression(), !977)
  %13 = load ptr addrspace(271), ptr @gDmaCur, align 4, !dbg !979
  %14 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !979
  %15 = call ptr @memcpy(ptr noundef %14, ptr noundef nonnull %2, i32 noundef 48) #12, !dbg !980
  %16 = load ptr addrspace(271), ptr @gDmaCur, align 4, !dbg !981
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 48, !dbg !982
  store ptr addrspace(271) %17, ptr @gDmaCur, align 4, !dbg !983
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #13, !dbg !984
  ret void, !dbg !985
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Dma_AddTex1(i64 noundef %0) local_unnamed_addr #0 !dbg !986 {
  %2 = alloca [12 x i32], align 16, !DIAssignID !990
    #dbg_assign(i1 poison, !989, !DIExpression(), !990, ptr %2, !DIExpression(), !991)
    #dbg_value(i64 %0, !988, !DIExpression(), !991)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #13, !dbg !992
  store i32 268435458, ptr %2, align 16, !dbg !993, !DIAssignID !994
    #dbg_assign(i32 268435458, !989, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !994, ptr %2, !DIExpression(), !991)
  %3 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !995
  store i32 0, ptr %3, align 4, !dbg !993, !DIAssignID !996
    #dbg_assign(i32 0, !989, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !996, ptr %3, !DIExpression(), !991)
  %4 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !995
  store i32 268435456, ptr %4, align 8, !dbg !993, !DIAssignID !997
    #dbg_assign(i32 268435456, !989, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !997, ptr %4, !DIExpression(), !991)
  %5 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !995
  store i32 1342177282, ptr %5, align 4, !dbg !993, !DIAssignID !998
    #dbg_assign(i32 1342177282, !989, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !998, ptr %5, !DIExpression(), !991)
  %6 = getelementptr inbounds nuw i8, ptr %2, i64 16, !dbg !995
  store i32 32769, ptr %6, align 16, !dbg !993, !DIAssignID !999
    #dbg_assign(i32 32769, !989, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !999, ptr %6, !DIExpression(), !991)
  %7 = getelementptr inbounds nuw i8, ptr %2, i64 20, !dbg !995
  store i32 268435456, ptr %7, align 4, !dbg !993, !DIAssignID !1000
    #dbg_assign(i32 268435456, !989, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !1000, ptr %7, !DIExpression(), !991)
  %8 = getelementptr inbounds nuw i8, ptr %2, i64 24, !dbg !995
  store i32 14, ptr %8, align 8, !dbg !993, !DIAssignID !1001
    #dbg_assign(i32 14, !989, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !1001, ptr %8, !DIExpression(), !991)
  %9 = getelementptr inbounds nuw i8, ptr %2, i64 28, !dbg !995
  store i32 0, ptr %9, align 4, !dbg !993, !DIAssignID !1002
    #dbg_assign(i32 0, !989, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !1002, ptr %9, !DIExpression(), !991)
  %10 = getelementptr inbounds nuw i8, ptr %2, i64 32, !dbg !995
  store i64 %0, ptr %10, align 16, !dbg !993, !DIAssignID !1003
    #dbg_assign(i64 %0, !989, !DIExpression(DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value, DW_OP_LLVM_fragment, 256, 32), !1003, ptr %10, !DIExpression(), !991)
    #dbg_assign(i64 %0, !989, !DIExpression(DW_OP_constu, 32, DW_OP_shr, DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value, DW_OP_LLVM_fragment, 288, 32), !1003, ptr %2, !DIExpression(DW_OP_plus_uconst, 36), !991)
  %11 = getelementptr inbounds nuw i8, ptr %2, i64 40, !dbg !995
  store i32 20, ptr %11, align 8, !dbg !993, !DIAssignID !1004
    #dbg_assign(i32 20, !989, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !1004, ptr %11, !DIExpression(), !991)
  %12 = getelementptr inbounds nuw i8, ptr %2, i64 44, !dbg !995
  store i32 0, ptr %12, align 4, !dbg !993, !DIAssignID !1005
    #dbg_assign(i32 0, !989, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !1005, ptr %12, !DIExpression(), !991)
    #dbg_value(ptr %2, !91, !DIExpression(), !1006)
    #dbg_value(i32 48, !92, !DIExpression(), !1006)
  %13 = load ptr addrspace(271), ptr @gDmaCur, align 4, !dbg !1008
  %14 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !1008
  %15 = call ptr @memcpy(ptr noundef %14, ptr noundef nonnull %2, i32 noundef 48) #12, !dbg !1009
  %16 = load ptr addrspace(271), ptr @gDmaCur, align 4, !dbg !1010
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 48, !dbg !1011
  store ptr addrspace(271) %17, ptr @gDmaCur, align 4, !dbg !1012
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #13, !dbg !1013
  ret void, !dbg !1014
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Dma_AddFba(i32 noundef %0) local_unnamed_addr #0 !dbg !1015 {
  %2 = alloca [12 x i32], align 16, !DIAssignID !1019
    #dbg_assign(i1 poison, !1018, !DIExpression(), !1019, ptr %2, !DIExpression(), !1020)
    #dbg_value(i32 %0, !1017, !DIExpression(), !1020)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #13, !dbg !1021
  store i32 268435458, ptr %2, align 16, !dbg !1022, !DIAssignID !1023
    #dbg_assign(i32 268435458, !1018, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1023, ptr %2, !DIExpression(), !1020)
  %3 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !1024
  store i32 0, ptr %3, align 4, !dbg !1022, !DIAssignID !1025
    #dbg_assign(i32 0, !1018, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1025, ptr %3, !DIExpression(), !1020)
  %4 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !1024
  store i32 268435456, ptr %4, align 8, !dbg !1022, !DIAssignID !1026
    #dbg_assign(i32 268435456, !1018, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1026, ptr %4, !DIExpression(), !1020)
  %5 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !1024
  store i32 1342177282, ptr %5, align 4, !dbg !1022, !DIAssignID !1027
    #dbg_assign(i32 1342177282, !1018, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1027, ptr %5, !DIExpression(), !1020)
  %6 = getelementptr inbounds nuw i8, ptr %2, i64 16, !dbg !1024
  store i32 32769, ptr %6, align 16, !dbg !1022, !DIAssignID !1028
    #dbg_assign(i32 32769, !1018, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !1028, ptr %6, !DIExpression(), !1020)
  %7 = getelementptr inbounds nuw i8, ptr %2, i64 20, !dbg !1024
  store i32 268435456, ptr %7, align 4, !dbg !1022, !DIAssignID !1029
    #dbg_assign(i32 268435456, !1018, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !1029, ptr %7, !DIExpression(), !1020)
  %8 = getelementptr inbounds nuw i8, ptr %2, i64 24, !dbg !1024
  store i32 14, ptr %8, align 8, !dbg !1022, !DIAssignID !1030
    #dbg_assign(i32 14, !1018, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !1030, ptr %8, !DIExpression(), !1020)
  %9 = getelementptr inbounds nuw i8, ptr %2, i64 28, !dbg !1024
  store i32 0, ptr %9, align 4, !dbg !1022, !DIAssignID !1031
    #dbg_assign(i32 0, !1018, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !1031, ptr %9, !DIExpression(), !1020)
  %10 = getelementptr inbounds nuw i8, ptr %2, i64 32, !dbg !1024
  store i32 %0, ptr %10, align 16, !dbg !1022, !DIAssignID !1032
    #dbg_assign(i32 %0, !1018, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !1032, ptr %10, !DIExpression(), !1020)
  %11 = getelementptr inbounds nuw i8, ptr %2, i64 36, !dbg !1024
  %12 = ashr i32 %0, 31, !dbg !1033
  store i32 %12, ptr %11, align 4, !dbg !1022, !DIAssignID !1034
    #dbg_assign(i32 %12, !1018, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !1034, ptr %11, !DIExpression(), !1020)
  %13 = getelementptr inbounds nuw i8, ptr %2, i64 40, !dbg !1024
  store i32 74, ptr %13, align 8, !dbg !1022, !DIAssignID !1035
    #dbg_assign(i32 74, !1018, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !1035, ptr %13, !DIExpression(), !1020)
  %14 = getelementptr inbounds nuw i8, ptr %2, i64 44, !dbg !1024
  store i32 0, ptr %14, align 4, !dbg !1022, !DIAssignID !1036
    #dbg_assign(i32 0, !1018, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !1036, ptr %14, !DIExpression(), !1020)
    #dbg_value(ptr %2, !91, !DIExpression(), !1037)
    #dbg_value(i32 48, !92, !DIExpression(), !1037)
  %15 = load ptr addrspace(271), ptr @gDmaCur, align 4, !dbg !1039
  %16 = addrspacecast ptr addrspace(271) %15 to ptr, !dbg !1039
  %17 = call ptr @memcpy(ptr noundef %16, ptr noundef nonnull %2, i32 noundef 48) #12, !dbg !1040
  %18 = load ptr addrspace(271), ptr @gDmaCur, align 4, !dbg !1041
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 48, !dbg !1042
  store ptr addrspace(271) %19, ptr @gDmaCur, align 4, !dbg !1043
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #13, !dbg !1044
  ret void, !dbg !1045
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Dma_AddColClamp(i64 noundef %0) local_unnamed_addr #0 !dbg !1046 {
  %2 = alloca [12 x i32], align 16, !DIAssignID !1050
    #dbg_assign(i1 poison, !1049, !DIExpression(), !1050, ptr %2, !DIExpression(), !1051)
    #dbg_value(i64 %0, !1048, !DIExpression(), !1051)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #13, !dbg !1052
  store i32 268435458, ptr %2, align 16, !dbg !1053, !DIAssignID !1054
    #dbg_assign(i32 268435458, !1049, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1054, ptr %2, !DIExpression(), !1051)
  %3 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !1055
  store i32 0, ptr %3, align 4, !dbg !1053, !DIAssignID !1056
    #dbg_assign(i32 0, !1049, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1056, ptr %3, !DIExpression(), !1051)
  %4 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !1055
  store i32 268435456, ptr %4, align 8, !dbg !1053, !DIAssignID !1057
    #dbg_assign(i32 268435456, !1049, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1057, ptr %4, !DIExpression(), !1051)
  %5 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !1055
  store i32 1342177282, ptr %5, align 4, !dbg !1053, !DIAssignID !1058
    #dbg_assign(i32 1342177282, !1049, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1058, ptr %5, !DIExpression(), !1051)
  %6 = getelementptr inbounds nuw i8, ptr %2, i64 16, !dbg !1055
  store i32 32769, ptr %6, align 16, !dbg !1053, !DIAssignID !1059
    #dbg_assign(i32 32769, !1049, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !1059, ptr %6, !DIExpression(), !1051)
  %7 = getelementptr inbounds nuw i8, ptr %2, i64 20, !dbg !1055
  store i32 268435456, ptr %7, align 4, !dbg !1053, !DIAssignID !1060
    #dbg_assign(i32 268435456, !1049, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !1060, ptr %7, !DIExpression(), !1051)
  %8 = getelementptr inbounds nuw i8, ptr %2, i64 24, !dbg !1055
  store i32 14, ptr %8, align 8, !dbg !1053, !DIAssignID !1061
    #dbg_assign(i32 14, !1049, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !1061, ptr %8, !DIExpression(), !1051)
  %9 = getelementptr inbounds nuw i8, ptr %2, i64 28, !dbg !1055
  store i32 0, ptr %9, align 4, !dbg !1053, !DIAssignID !1062
    #dbg_assign(i32 0, !1049, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !1062, ptr %9, !DIExpression(), !1051)
  %10 = getelementptr inbounds nuw i8, ptr %2, i64 32, !dbg !1055
  store i64 %0, ptr %10, align 16, !dbg !1053, !DIAssignID !1063
    #dbg_assign(i64 %0, !1049, !DIExpression(DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value, DW_OP_LLVM_fragment, 256, 32), !1063, ptr %10, !DIExpression(), !1051)
    #dbg_assign(i64 %0, !1049, !DIExpression(DW_OP_constu, 32, DW_OP_shr, DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value, DW_OP_LLVM_fragment, 288, 32), !1063, ptr %2, !DIExpression(DW_OP_plus_uconst, 36), !1051)
  %11 = getelementptr inbounds nuw i8, ptr %2, i64 40, !dbg !1055
  store i32 70, ptr %11, align 8, !dbg !1053, !DIAssignID !1064
    #dbg_assign(i32 70, !1049, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !1064, ptr %11, !DIExpression(), !1051)
  %12 = getelementptr inbounds nuw i8, ptr %2, i64 44, !dbg !1055
  store i32 0, ptr %12, align 4, !dbg !1053, !DIAssignID !1065
    #dbg_assign(i32 0, !1049, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !1065, ptr %12, !DIExpression(), !1051)
    #dbg_value(ptr %2, !91, !DIExpression(), !1066)
    #dbg_value(i32 48, !92, !DIExpression(), !1066)
  %13 = load ptr addrspace(271), ptr @gDmaCur, align 4, !dbg !1068
  %14 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !1068
  %15 = call ptr @memcpy(ptr noundef %14, ptr noundef nonnull %2, i32 noundef 48) #12, !dbg !1069
  %16 = load ptr addrspace(271), ptr @gDmaCur, align 4, !dbg !1070
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 48, !dbg !1071
  store ptr addrspace(271) %17, ptr @gDmaCur, align 4, !dbg !1072
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #13, !dbg !1073
  ret void, !dbg !1074
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Dma_AddAlpha(i64 noundef %0) local_unnamed_addr #0 !dbg !1075 {
  %2 = alloca [12 x i32], align 16, !DIAssignID !1079
    #dbg_assign(i1 poison, !1078, !DIExpression(), !1079, ptr %2, !DIExpression(), !1080)
    #dbg_value(i64 %0, !1077, !DIExpression(), !1080)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #13, !dbg !1081
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(48) %2, i8 0, i64 48, i1 false), !dbg !1082, !DIAssignID !1083
    #dbg_assign(i8 0, !1078, !DIExpression(), !1083, ptr %2, !DIExpression(), !1080)
  store i32 268435458, ptr %2, align 16, !dbg !1082, !DIAssignID !1084
    #dbg_assign(i32 268435458, !1078, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1084, ptr %2, !DIExpression(), !1080)
  %3 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !1085
  store i32 1342177282, ptr %3, align 4, !dbg !1082, !DIAssignID !1086
    #dbg_assign(i32 1342177282, !1078, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1086, ptr %3, !DIExpression(), !1080)
  %4 = getelementptr inbounds nuw i8, ptr %2, i64 16, !dbg !1085
  store i32 32769, ptr %4, align 16, !dbg !1082, !DIAssignID !1087
    #dbg_assign(i32 32769, !1078, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !1087, ptr %4, !DIExpression(), !1080)
  %5 = getelementptr inbounds nuw i8, ptr %2, i64 20, !dbg !1085
  store i32 268435456, ptr %5, align 4, !dbg !1082, !DIAssignID !1088
    #dbg_assign(i32 268435456, !1078, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !1088, ptr %5, !DIExpression(), !1080)
  %6 = getelementptr inbounds nuw i8, ptr %2, i64 24, !dbg !1085
  store i32 14, ptr %6, align 8, !dbg !1082, !DIAssignID !1089
    #dbg_assign(i32 14, !1078, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !1089, ptr %6, !DIExpression(), !1080)
  %7 = getelementptr inbounds nuw i8, ptr %2, i64 40, !dbg !1085
  store i32 66, ptr %7, align 8, !dbg !1082, !DIAssignID !1090
    #dbg_assign(i32 66, !1078, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !1090, ptr %7, !DIExpression(), !1080)
  %8 = getelementptr inbounds nuw i8, ptr %2, i64 32, !dbg !1091
  store i64 %0, ptr %8, align 16, !dbg !1080, !DIAssignID !1092
    #dbg_assign(i64 %0, !1078, !DIExpression(DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value, DW_OP_LLVM_fragment, 256, 32), !1092, ptr %8, !DIExpression(), !1080)
    #dbg_assign(i64 %0, !1078, !DIExpression(DW_OP_constu, 32, DW_OP_shr, DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value, DW_OP_LLVM_fragment, 288, 32), !1092, ptr %2, !DIExpression(DW_OP_plus_uconst, 36), !1080)
    #dbg_value(ptr %2, !91, !DIExpression(), !1093)
    #dbg_value(i32 48, !92, !DIExpression(), !1093)
  %9 = load ptr addrspace(271), ptr @gDmaCur, align 4, !dbg !1095
  %10 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !1095
  %11 = call ptr @memcpy(ptr noundef %10, ptr noundef nonnull %2, i32 noundef 48) #12, !dbg !1096
  %12 = load ptr addrspace(271), ptr @gDmaCur, align 4, !dbg !1097
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 48, !dbg !1098
  store ptr addrspace(271) %13, ptr @gDmaCur, align 4, !dbg !1099
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #13, !dbg !1100
  ret void, !dbg !1101
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #9

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @Dma_Stub101870() local_unnamed_addr #7 !dbg !1102 {
  ret i32 0, !dbg !1103
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Dma_AddFillRect(i32 noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4) local_unnamed_addr #0 !dbg !1104 {
    #dbg_value(i32 %0, !1108, !DIExpression(), !1117)
    #dbg_value(i32 %1, !1109, !DIExpression(), !1117)
    #dbg_value(i32 %2, !1110, !DIExpression(), !1117)
    #dbg_value(i32 %3, !1111, !DIExpression(), !1117)
    #dbg_value(i32 %4, !1112, !DIExpression(), !1117)
  %6 = sdiv i32 %2, 32, !dbg !1118
    #dbg_value(i32 %6, !1113, !DIExpression(), !1117)
  %7 = load ptr addrspace(271), ptr @gDmaCur, align 4, !dbg !1119
    #dbg_value(ptr addrspace(271) %7, !274, !DIExpression(), !1121)
  store i64 0, ptr addrspace(271) %7, align 16, !dbg !1122
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 8, !dbg !1123
  store i64 0, ptr addrspace(271) %8, align 8, !dbg !1124
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 16, !dbg !1125
    #dbg_value(ptr addrspace(271) %9, !1114, !DIExpression(), !1117)
  store i64 1152921504606846981, ptr addrspace(271) %9, align 16, !dbg !1126
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 24, !dbg !1127
  store i64 14, ptr addrspace(271) %10, align 8, !dbg !1128
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 32, !dbg !1129
    #dbg_value(ptr addrspace(271) %11, !1114, !DIExpression(), !1117)
  store i64 68, ptr addrspace(271) %11, align 16, !dbg !1130
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 40, !dbg !1131
  store i64 66, ptr addrspace(271) %12, align 8, !dbg !1132
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 48, !dbg !1133
    #dbg_value(ptr addrspace(271) %13, !1114, !DIExpression(), !1117)
  store i64 196608, ptr addrspace(271) %13, align 16, !dbg !1134
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 56, !dbg !1135
  store i64 71, ptr addrspace(271) %14, align 8, !dbg !1136
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 64, !dbg !1137
    #dbg_value(ptr addrspace(271) %15, !1114, !DIExpression(), !1117)
  store i64 0, ptr addrspace(271) %15, align 16, !dbg !1138
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 72, !dbg !1139
  store i64 74, ptr addrspace(271) %16, align 8, !dbg !1140
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 80, !dbg !1141
    #dbg_value(ptr addrspace(271) %17, !1114, !DIExpression(), !1117)
  store i64 70, ptr addrspace(271) %17, align 16, !dbg !1142
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 88, !dbg !1143
  store i64 0, ptr addrspace(271) %18, align 8, !dbg !1144
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 96, !dbg !1145
    #dbg_value(ptr addrspace(271) %19, !1114, !DIExpression(), !1117)
  %20 = zext i32 %4 to i64, !dbg !1146
  %21 = or disjoint i64 %20, 4575657221408423936, !dbg !1147
  store i64 %21, ptr addrspace(271) %19, align 16, !dbg !1148
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 104, !dbg !1149
  store i64 1, ptr addrspace(271) %22, align 8, !dbg !1150
    #dbg_value(ptr addrspace(271) %9, !1114, !DIExpression(DW_OP_plus_uconst, 96, DW_OP_stack_value), !1117)
    #dbg_value(ptr addrspace(271) %9, !1115, !DIExpression(DW_OP_plus_uconst, 96, DW_OP_stack_value), !1117)
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 128, !dbg !1151
    #dbg_value(ptr addrspace(271) %23, !1114, !DIExpression(), !1117)
    #dbg_value(i32 0, !1116, !DIExpression(), !1117)
  %24 = icmp sgt i32 %2, 31, !dbg !1152
  br i1 %24, label %25, label %85, !dbg !1154

25:                                               ; preds = %5
  %26 = shl i32 %0, 4
  %27 = shl i32 %1, 4
  %28 = sext i32 %27 to i64
  %29 = shl nsw i64 %28, 16
  %30 = add i32 %26, 512, !dbg !1154
  %31 = add nsw i32 %3, %1
  %32 = shl i32 %31, 4
  %33 = sext i32 %32 to i64
  %34 = shl nsw i64 %33, 16
  %35 = zext nneg i32 %6 to i64, !dbg !1155
  %36 = and i64 %35, 1, !dbg !1156
  %37 = and i32 %2, 2147483616, !dbg !1156
  %38 = icmp eq i32 %37, 32, !dbg !1156
  br i1 %38, label %71, label %39, !dbg !1156

39:                                               ; preds = %25
  %40 = and i64 %35, 67108862, !dbg !1154
  br label %41, !dbg !1154

41:                                               ; preds = %41, %39
  %42 = phi i64 [ 0, %39 ], [ %66, %41 ]
  %43 = phi ptr addrspace(271) [ %23, %39 ], [ %65, %41 ]
  %44 = phi i64 [ 0, %39 ], [ %67, %41 ]
    #dbg_value(i64 %42, !1116, !DIExpression(), !1117)
    #dbg_value(ptr addrspace(271) %43, !1114, !DIExpression(), !1117)
  %45 = trunc nuw nsw i64 %42 to i32, !dbg !1157
  %46 = shl i32 %45, 9, !dbg !1157
  %47 = add nsw i32 %46, %26, !dbg !1159
  %48 = sext i32 %47 to i64, !dbg !1160
  %49 = or i64 %29, %48, !dbg !1161
  store i64 %49, ptr addrspace(271) %43, align 8, !dbg !1162
  %50 = add i32 %46, %30
  %51 = sext i32 %50 to i64, !dbg !1163
  %52 = or i64 %34, %51, !dbg !1164
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 8, !dbg !1165
  store i64 %52, ptr addrspace(271) %53, align 8, !dbg !1166
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 16, !dbg !1167
    #dbg_value(ptr addrspace(271) %54, !1114, !DIExpression(), !1117)
    #dbg_value(i64 %42, !1116, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !1117)
  %55 = trunc i64 %42 to i32, !dbg !1157
  %56 = shl i32 %55, 9, !dbg !1157
  %57 = or disjoint i32 %56, 512, !dbg !1157
  %58 = add nsw i32 %57, %26, !dbg !1159
  %59 = sext i32 %58 to i64, !dbg !1160
  %60 = or i64 %29, %59, !dbg !1161
  store i64 %60, ptr addrspace(271) %54, align 8, !dbg !1168
  %61 = add i32 %57, %30
  %62 = sext i32 %61 to i64, !dbg !1163
  %63 = or i64 %34, %62, !dbg !1164
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 24, !dbg !1165
  store i64 %63, ptr addrspace(271) %64, align 8, !dbg !1169
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 32, !dbg !1170
    #dbg_value(ptr addrspace(271) %65, !1114, !DIExpression(), !1117)
  %66 = add nuw nsw i64 %42, 2, !dbg !1171
    #dbg_value(i64 %66, !1116, !DIExpression(), !1117)
  %67 = add i64 %44, 2, !dbg !1172
  %68 = icmp eq i64 %67, %40, !dbg !1172
  br i1 %68, label %69, label %41, !dbg !1172, !llvm.loop !1173

69:                                               ; preds = %41
  %70 = icmp eq i64 %36, 0, !dbg !1156
  br i1 %70, label %85, label %71, !dbg !1156

71:                                               ; preds = %69, %25
  %72 = phi i64 [ 0, %25 ], [ %66, %69 ]
  %73 = phi ptr addrspace(271) [ %23, %25 ], [ %65, %69 ]
  %74 = icmp ne i64 %36, 0, !dbg !1175
  tail call void @llvm.assume(i1 %74), !dbg !1175
    #dbg_value(i64 %72, !1116, !DIExpression(), !1117)
    #dbg_value(ptr addrspace(271) %73, !1114, !DIExpression(), !1117)
  %75 = trunc nuw nsw i64 %72 to i32, !dbg !1157
  %76 = shl i32 %75, 9, !dbg !1157
  %77 = add nsw i32 %76, %26, !dbg !1159
  %78 = sext i32 %77 to i64, !dbg !1160
  %79 = or i64 %29, %78, !dbg !1161
  store i64 %79, ptr addrspace(271) %73, align 8, !dbg !1176
  %80 = add i32 %76, %30
  %81 = sext i32 %80 to i64, !dbg !1163
  %82 = or i64 %34, %81, !dbg !1164
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 8, !dbg !1165
  store i64 %82, ptr addrspace(271) %83, align 8, !dbg !1177
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 16, !dbg !1178
    #dbg_value(ptr addrspace(271) %84, !1114, !DIExpression(), !1117)
    #dbg_value(i64 %72, !1116, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1117)
  br label %85, !dbg !1179

85:                                               ; preds = %71, %69, %5
  %86 = phi ptr addrspace(271) [ %23, %5 ], [ %65, %69 ], [ %84, %71 ], !dbg !1117
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 112, !dbg !1179
    #dbg_value(ptr addrspace(271) %87, !1114, !DIExpression(), !1117)
    #dbg_value(ptr addrspace(271) %87, !1115, !DIExpression(), !1117)
  %88 = or i32 %6, 32768, !dbg !1180
  %89 = sext i32 %88 to i64, !dbg !1180
  %90 = or i64 %89, 2594073385365405696, !dbg !1181
  store i64 %90, ptr addrspace(271) %87, align 8, !dbg !1182
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 120, !dbg !1183
  store i64 85, ptr addrspace(271) %91, align 8, !dbg !1184
    #dbg_value(ptr poison, !287, !DIExpression(), !1185)
  %92 = load ptr addrspace(271), ptr @gDmaCur, align 4, !dbg !1187
    #dbg_value(ptr addrspace(271) %92, !288, !DIExpression(), !1185)
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %92, i32 16, !dbg !1188
  %94 = icmp eq ptr addrspace(271) %93, %86, !dbg !1189
  br i1 %94, label %109, label %95, !dbg !1190

95:                                               ; preds = %85
  %96 = ptrtoint ptr addrspace(271) %86 to i32, !dbg !1191
  %97 = zext i32 %96 to i64, !dbg !1191
  %98 = ptrtoint ptr addrspace(271) %92 to i32, !dbg !1191
  %99 = zext i32 %98 to i64, !dbg !1191
  %100 = sub nsw i64 %97, %99, !dbg !1191
  %101 = lshr i64 %100, 4, !dbg !1192
  %102 = trunc i64 %101 to i32, !dbg !1193
  %103 = add i32 %102, -1, !dbg !1193
    #dbg_value(i32 %103, !289, !DIExpression(), !1185)
  %104 = or i32 %103, 268435456, !dbg !1194
  store i32 %104, ptr addrspace(271) %92, align 4, !dbg !1195
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %92, i32 4, !dbg !1196
  store i32 0, ptr addrspace(271) %105, align 4, !dbg !1197
  %106 = getelementptr inbounds nuw i8, ptr addrspace(271) %92, i32 8, !dbg !1198
  store i32 268435456, ptr addrspace(271) %106, align 4, !dbg !1199
  %107 = or i32 %103, 1342177280, !dbg !1200
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %92, i32 12, !dbg !1201
  store i32 %107, ptr addrspace(271) %108, align 4, !dbg !1202
  tail call void @FlushCache(i32 noundef 0) #12, !dbg !1203
  store ptr addrspace(271) %86, ptr @gDmaCur, align 4, !dbg !1204
  br label %109, !dbg !1205

109:                                              ; preds = %85, %95
  ret void, !dbg !1206
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(write, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Dma_PutTexStrips(ptr noundef captures(none) %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, i32 noundef %5, i32 noundef %6, i32 noundef %7, i32 noundef %8, i32 noundef %9, i32 noundef %10, i32 noundef %11, i32 noundef %12, i32 noundef %13, i32 noundef %14) local_unnamed_addr #10 !dbg !1207 {
    #dbg_value(ptr %0, !1225, !DIExpression(), !1249)
    #dbg_value(i32 %1, !1226, !DIExpression(), !1249)
    #dbg_value(i32 %2, !1227, !DIExpression(), !1249)
    #dbg_value(i32 %3, !1228, !DIExpression(), !1249)
    #dbg_value(i32 %4, !1229, !DIExpression(), !1249)
    #dbg_value(i32 %5, !1230, !DIExpression(), !1249)
    #dbg_value(i32 %6, !1231, !DIExpression(), !1249)
    #dbg_value(i32 %7, !1232, !DIExpression(), !1249)
    #dbg_value(i32 %8, !1233, !DIExpression(), !1249)
    #dbg_value(i32 %9, !1234, !DIExpression(), !1249)
    #dbg_value(i32 %10, !1235, !DIExpression(), !1249)
    #dbg_value(i32 %11, !1236, !DIExpression(), !1249)
    #dbg_value(i32 %12, !1237, !DIExpression(), !1249)
    #dbg_value(i32 %13, !1238, !DIExpression(), !1249)
    #dbg_value(i32 %14, !1239, !DIExpression(), !1249)
    #dbg_value(i32 32, !1240, !DIExpression(), !1249)
  %16 = sub nsw i32 %9, %7, !dbg !1250
  %17 = sdiv i32 %16, 32, !dbg !1251
    #dbg_value(i32 %17, !1241, !DIExpression(), !1249)
  %18 = sub nsw i32 %3, %1, !dbg !1252
    #dbg_value(i32 %18, !1242, !DIExpression(), !1249)
  %19 = load ptr addrspace(271), ptr %0, align 4, !dbg !1253
  store i64 1152921504606846978, ptr addrspace(271) %19, align 16, !dbg !1254
  %20 = load ptr addrspace(271), ptr %0, align 4, !dbg !1255
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 8, !dbg !1256
  store i64 14, ptr addrspace(271) %21, align 8, !dbg !1257
  %22 = load ptr addrspace(271), ptr %0, align 4, !dbg !1258
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 16, !dbg !1259
  store ptr addrspace(271) %23, ptr %0, align 4, !dbg !1260
  %24 = icmp eq i32 %14, 0, !dbg !1261
  %25 = select i1 %24, i64 278, i64 342, !dbg !1262
  store i64 %25, ptr addrspace(271) %23, align 16, !dbg !1263
  %26 = load ptr addrspace(271), ptr %0, align 4, !dbg !1264
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 8, !dbg !1265
  store i64 0, ptr addrspace(271) %27, align 8, !dbg !1266
  %28 = load ptr addrspace(271), ptr %0, align 4, !dbg !1267
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 16, !dbg !1268
  store ptr addrspace(271) %29, ptr %0, align 4, !dbg !1269
  %30 = zext i32 %13 to i64, !dbg !1270
  %31 = or disjoint i64 %30, 4575657221408423936, !dbg !1271
  store i64 %31, ptr addrspace(271) %29, align 16, !dbg !1272
  %32 = load ptr addrspace(271), ptr %0, align 4, !dbg !1273
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 8, !dbg !1274
  store i64 1, ptr addrspace(271) %33, align 8, !dbg !1275
  %34 = load ptr addrspace(271), ptr %0, align 4, !dbg !1276
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 16, !dbg !1277
  store ptr addrspace(271) %35, ptr %0, align 4, !dbg !1278
  %36 = or i32 %17, 32768, !dbg !1279
  %37 = sext i32 %36 to i64, !dbg !1279
  %38 = or i64 %37, 4899916394579099648, !dbg !1280
  store i64 %38, ptr addrspace(271) %35, align 16, !dbg !1281
  %39 = load ptr addrspace(271), ptr %0, align 4, !dbg !1282
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 8, !dbg !1283
  store i64 21331, ptr addrspace(271) %40, align 8, !dbg !1284
  %41 = load ptr addrspace(271), ptr %0, align 4, !dbg !1285
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 16, !dbg !1286
  store ptr addrspace(271) %42, ptr %0, align 4, !dbg !1287
  %43 = srem i32 %18, %17, !dbg !1288
  %44 = sdiv i32 %18, %17, !dbg !1289
  %45 = icmp eq i32 %43, 0, !dbg !1290
  br i1 %45, label %46, label %107, !dbg !1291

46:                                               ; preds = %15
    #dbg_value(!DIArgList(i32 %18, i32 %17), !1244, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_div, DW_OP_stack_value), !1292)
    #dbg_value(i32 0, !1243, !DIExpression(), !1249)
  %47 = icmp sgt i32 %16, 31, !dbg !1293
  br i1 %47, label %48, label %171, !dbg !1295

48:                                               ; preds = %46
    #dbg_value(i32 %44, !1244, !DIExpression(), !1292)
  %49 = add i32 %6, 29184, !dbg !1296
  %50 = shl i32 %7, 4
  %51 = add i32 %11, %50
  %52 = shl i32 %8, 4
  %53 = add nsw i32 %12, %52
  %54 = sext i32 %53 to i64
  %55 = shl nsw i64 %54, 16
  %56 = add i32 %5, 28672
  %57 = shl i32 %2, 4
  %58 = add i32 %57, %49
  %59 = sext i32 %58 to i64
  %60 = shl nsw i64 %59, 16
  %61 = shl i32 %10, 4
  %62 = add nsw i32 %12, %61
  %63 = sext i32 %62 to i64
  %64 = shl nsw i64 %63, 16
  %65 = shl i32 %4, 4
  %66 = add i32 %65, %49
  %67 = sext i32 %66 to i64
  %68 = shl nsw i64 %67, 16
  %69 = zext nneg i32 %17 to i64, !dbg !1297
  br label %70, !dbg !1295

70:                                               ; preds = %48, %70
  %71 = phi ptr addrspace(271) [ %42, %48 ], [ %105, %70 ], !dbg !1298
  %72 = phi i64 [ 0, %48 ], [ %89, %70 ]
    #dbg_value(i64 %72, !1243, !DIExpression(), !1249)
  %73 = trunc nuw nsw i64 %72 to i32, !dbg !1300
  %74 = shl i32 %73, 9, !dbg !1300
  %75 = add i32 %51, %74, !dbg !1301
  %76 = sext i32 %75 to i64, !dbg !1302
  %77 = or i64 %55, %76, !dbg !1303
  store i64 %77, ptr addrspace(271) %71, align 16, !dbg !1304
  %78 = trunc i64 %72 to i32, !dbg !1305
  %79 = mul i32 %44, %78, !dbg !1305
  %80 = add i32 %79, %1, !dbg !1305
  %81 = shl i32 %80, 4, !dbg !1305
  %82 = add i32 %56, %81, !dbg !1306
  %83 = sext i32 %82 to i64, !dbg !1307
  %84 = or i64 %60, %83, !dbg !1308
  %85 = load ptr addrspace(271), ptr %0, align 4, !dbg !1309
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %85, i32 8, !dbg !1310
  store i64 %84, ptr addrspace(271) %86, align 8, !dbg !1311
  %87 = load ptr addrspace(271), ptr %0, align 4, !dbg !1312
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %87, i32 16, !dbg !1313
  store ptr addrspace(271) %88, ptr %0, align 4, !dbg !1314
  %89 = add nuw nsw i64 %72, 1, !dbg !1315
  %90 = trunc nuw nsw i64 %89 to i32, !dbg !1316
  %91 = shl i32 %90, 9, !dbg !1316
  %92 = add i32 %51, %91, !dbg !1317
  %93 = sext i32 %92 to i64, !dbg !1318
  %94 = or i64 %64, %93, !dbg !1319
  store i64 %94, ptr addrspace(271) %88, align 16, !dbg !1320
  %95 = trunc i64 %89 to i32, !dbg !1321
  %96 = mul i32 %44, %95, !dbg !1321
  %97 = add i32 %96, %1, !dbg !1321
  %98 = shl i32 %97, 4, !dbg !1321
  %99 = add i32 %56, %98, !dbg !1322
  %100 = sext i32 %99 to i64, !dbg !1323
  %101 = or i64 %68, %100, !dbg !1324
  %102 = load ptr addrspace(271), ptr %0, align 4, !dbg !1325
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %102, i32 8, !dbg !1326
  store i64 %101, ptr addrspace(271) %103, align 8, !dbg !1327
  %104 = load ptr addrspace(271), ptr %0, align 4, !dbg !1328
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %104, i32 16, !dbg !1329
  store ptr addrspace(271) %105, ptr %0, align 4, !dbg !1330
    #dbg_value(i64 %89, !1243, !DIExpression(), !1249)
  %106 = icmp eq i64 %89, %69, !dbg !1297
  br i1 %106, label %171, label %70, !dbg !1331, !llvm.loop !1332

107:                                              ; preds = %15
  %108 = shl i32 %18, 4, !dbg !1335
  %109 = sitofp i32 %108 to float, !dbg !1336
  %110 = sitofp i32 %17 to float, !dbg !1337
  %111 = fdiv float %109, %110, !dbg !1338
    #dbg_value(float %111, !1247, !DIExpression(), !1339)
    #dbg_value(i32 0, !1243, !DIExpression(), !1249)
  %112 = icmp sgt i32 %16, 31, !dbg !1340
  br i1 %112, label %113, label %171, !dbg !1342

113:                                              ; preds = %107
  %114 = add i32 %6, 29184, !dbg !1343
  %115 = shl i32 %7, 4
  %116 = add i32 %11, %115
  %117 = shl i32 %8, 4
  %118 = add nsw i32 %12, %117
  %119 = sext i32 %118 to i64
  %120 = shl nsw i64 %119, 16
  %121 = add i32 %5, 28672
  %122 = add i32 %121, %1
  %123 = shl i32 %2, 4
  %124 = add i32 %123, %114
  %125 = sext i32 %124 to i64
  %126 = shl nsw i64 %125, 16
  %127 = shl i32 %10, 4
  %128 = add nsw i32 %12, %127
  %129 = sext i32 %128 to i64
  %130 = shl nsw i64 %129, 16
  %131 = shl i32 %4, 4
  %132 = add i32 %131, %114
  %133 = sext i32 %132 to i64
  %134 = shl nsw i64 %133, 16
  %135 = zext nneg i32 %17 to i64, !dbg !1344
  br label %136, !dbg !1342

136:                                              ; preds = %113, %136
  %137 = phi ptr addrspace(271) [ %42, %113 ], [ %169, %136 ], !dbg !1345
  %138 = phi i64 [ 0, %113 ], [ %154, %136 ]
    #dbg_value(i64 %138, !1243, !DIExpression(), !1249)
  %139 = trunc nuw nsw i64 %138 to i32, !dbg !1347
  %140 = shl i32 %139, 9, !dbg !1347
  %141 = add i32 %116, %140, !dbg !1348
  %142 = sext i32 %141 to i64, !dbg !1349
  %143 = or i64 %120, %142, !dbg !1350
  store i64 %143, ptr addrspace(271) %137, align 16, !dbg !1351
  %144 = uitofp nneg i32 %139 to float, !dbg !1352
  %145 = fmul float %111, %144, !dbg !1353
  %146 = fptosi float %145 to i32, !dbg !1354
  %147 = add i32 %122, %146, !dbg !1355
  %148 = sext i32 %147 to i64, !dbg !1356
  %149 = or i64 %126, %148, !dbg !1357
  %150 = load ptr addrspace(271), ptr %0, align 4, !dbg !1358
  %151 = getelementptr inbounds nuw i8, ptr addrspace(271) %150, i32 8, !dbg !1359
  store i64 %149, ptr addrspace(271) %151, align 8, !dbg !1360
  %152 = load ptr addrspace(271), ptr %0, align 4, !dbg !1361
  %153 = getelementptr inbounds nuw i8, ptr addrspace(271) %152, i32 16, !dbg !1362
  store ptr addrspace(271) %153, ptr %0, align 4, !dbg !1363
  %154 = add nuw nsw i64 %138, 1, !dbg !1364
  %155 = trunc nuw nsw i64 %154 to i32, !dbg !1365
  %156 = shl i32 %155, 9, !dbg !1365
  %157 = add i32 %116, %156, !dbg !1366
  %158 = sext i32 %157 to i64, !dbg !1367
  %159 = or i64 %130, %158, !dbg !1368
  store i64 %159, ptr addrspace(271) %153, align 16, !dbg !1369
  %160 = uitofp nneg i32 %155 to float, !dbg !1370
  %161 = fmul float %111, %160, !dbg !1371
  %162 = fptosi float %161 to i32, !dbg !1372
  %163 = add i32 %122, %162, !dbg !1373
  %164 = sext i32 %163 to i64, !dbg !1374
  %165 = or i64 %134, %164, !dbg !1375
  %166 = load ptr addrspace(271), ptr %0, align 4, !dbg !1376
  %167 = getelementptr inbounds nuw i8, ptr addrspace(271) %166, i32 8, !dbg !1377
  store i64 %165, ptr addrspace(271) %167, align 8, !dbg !1378
  %168 = load ptr addrspace(271), ptr %0, align 4, !dbg !1379
  %169 = getelementptr inbounds nuw i8, ptr addrspace(271) %168, i32 16, !dbg !1380
  store ptr addrspace(271) %169, ptr %0, align 4, !dbg !1381
    #dbg_value(i64 %154, !1243, !DIExpression(), !1249)
  %170 = icmp eq i64 %154, %135, !dbg !1344
  br i1 %170, label %171, label %136, !dbg !1382, !llvm.loop !1383

171:                                              ; preds = %136, %70, %107, %46
  ret void, !dbg !1386
}

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write)
declare void @llvm.assume(i1 noundef) #11

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #4 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #6 = { nofree noimplicitfloat norecurse nounwind memory(readwrite, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #7 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #8 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #9 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #10 = { nofree noimplicitfloat norecurse nosync nounwind memory(write, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #11 = { nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write) }
attributes #12 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #13 = { nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!32, !33, !34, !35, !36, !37, !38}
!llvm.ident = !{!39}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression(DW_OP_deref_size, 1, DW_OP_constu, 3145728, DW_OP_mul, DW_OP_constu, 1048576, DW_OP_plus, DW_OP_stack_value))
!1 = distinct !DIGlobalVariable(name: "sPortDmaSize", scope: !2, file: !31, line: 26, type: !27, isLocal: true, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C89, file: !3, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !29, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/src/src/sys/dma.c", directory: "/src")
!4 = !{!5, !8, !9, !12, !14, !15, !16, !23, !25, !27}
!5 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !6, line: 18, baseType: !7)
!6 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!7 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!8 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !5, size: 32)
!9 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !10, size: 32)
!10 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !6, line: 14, baseType: !11)
!11 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!12 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !6, line: 20, baseType: !13)
!13 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!14 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !12, size: 32)
!15 = !DIBasicType(name: "long", size: 32, encoding: DW_ATE_signed)
!16 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !17, size: 32)
!17 = !DIDerivedType(tag: DW_TAG_typedef, name: "u128", file: !18, line: 9, baseType: !19)
!18 = !DIFile(filename: "include/sys/dma.h", directory: "/src")
!19 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !18, line: 9, size: 128, align: 128, elements: !20)
!20 = !{!21, !22}
!21 = !DIDerivedType(tag: DW_TAG_member, name: "lo", scope: !19, file: !18, line: 9, baseType: !12, size: 64)
!22 = !DIDerivedType(tag: DW_TAG_member, name: "hi", scope: !19, file: !18, line: 9, baseType: !12, size: 64, offset: 64)
!23 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !24, size: 32)
!24 = !DIDerivedType(tag: DW_TAG_volatile_type, baseType: !5)
!25 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !6, line: 21, baseType: !26)
!26 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!27 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !6, line: 17, baseType: !28)
!28 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!29 = !{!30}
!30 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!31 = !DIFile(filename: "src/sys/dma.c", directory: "/src")
!32 = !{i32 7, !"Dwarf Version", i32 4}
!33 = !{i32 2, !"Debug Info Version", i32 3}
!34 = !{i32 1, !"wchar_size", i32 2}
!35 = !{i32 8, !"PIC Level", i32 2}
!36 = !{i32 7, !"uwtable", i32 2}
!37 = !{i32 1, !"MaxTLSAlign", i32 65536}
!38 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!39 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!40 = distinct !DISubprogram(name: "Dma_InitBuffers", scope: !31, file: !31, line: 32, type: !41, scopeLine: 32, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!41 = !DISubroutineType(types: !42)
!42 = !{null}
!43 = !DILocation(line: 35, column: 18, scope: !40, atomGroup: 1, atomRank: 2)
!44 = !DILocation(line: 35, column: 16, scope: !40, atomGroup: 1, atomRank: 1)
!45 = !DILocation(line: 36, column: 29, scope: !40, atomGroup: 3, atomRank: 2)
!46 = !DILocation(line: 36, column: 18, scope: !40, atomGroup: 3, atomRank: 1)
!47 = !DILocation(line: 36, column: 16, scope: !40, atomGroup: 42, atomRank: 1)
!48 = !DILocation(line: 37, column: 25, scope: !49, atomGroup: 43, atomRank: 1)
!49 = distinct !DILexicalBlock(scope: !40, file: !31, line: 37, column: 9)
!50 = !DILocation(line: 36, column: 36, scope: !40)
!51 = !DILocation(line: 36, column: 16, scope: !40, atomGroup: 2, atomRank: 1)
!52 = !DILocation(line: 37, column: 9, scope: !49)
!53 = !DILocation(line: 37, column: 20, scope: !49, atomGroup: 4, atomRank: 2)
!54 = !DILocation(line: 37, column: 25, scope: !49, atomGroup: 4, atomRank: 1)
!55 = !DILocation(line: 38, column: 22, scope: !56, atomGroup: 6, atomRank: 1)
!56 = distinct !DILexicalBlock(scope: !49, file: !31, line: 37, column: 45)
!57 = !DILocation(line: 39, column: 5, scope: !56)
!58 = !DILocation(line: 40, column: 38, scope: !59)
!59 = distinct !DILexicalBlock(scope: !49, file: !31, line: 39, column: 12)
!60 = !DILocation(line: 40, column: 27, scope: !59, atomGroup: 7, atomRank: 3)
!61 = !DILocation(line: 40, column: 22, scope: !59, atomGroup: 7, atomRank: 2)
!62 = !DILocation(line: 40, column: 20, scope: !59, atomGroup: 7, atomRank: 1)
!63 = !DILocation(line: 41, column: 38, scope: !59)
!64 = !DILocation(line: 41, column: 27, scope: !59, atomGroup: 8, atomRank: 3)
!65 = !DILocation(line: 41, column: 22, scope: !59, atomGroup: 8, atomRank: 2)
!66 = !DILocation(line: 41, column: 20, scope: !59, atomGroup: 8, atomRank: 1)
!67 = !DILocation(line: 47, column: 21, scope: !40)
!68 = !DILocation(line: 47, column: 34, scope: !40)
!69 = !DILocation(line: 48, column: 21, scope: !40)
!70 = !DILocation(line: 47, column: 32, scope: !40, atomGroup: 9, atomRank: 2)
!71 = !DILocation(line: 47, column: 19, scope: !40, atomGroup: 9, atomRank: 1)
!72 = !DILocation(line: 48, column: 32, scope: !40, atomGroup: 10, atomRank: 2)
!73 = !DILocation(line: 48, column: 19, scope: !40, atomGroup: 10, atomRank: 1)
!74 = !DILocation(line: 49, column: 17, scope: !40, atomGroup: 11, atomRank: 1)
!75 = !DILocation(line: 50, column: 15, scope: !40, atomGroup: 12, atomRank: 2)
!76 = !DILocation(line: 50, column: 13, scope: !40, atomGroup: 12, atomRank: 1)
!77 = !DILocation(line: 51, column: 16, scope: !40, atomGroup: 13, atomRank: 1)
!78 = !DILocation(line: 52, column: 1, scope: !40, atomGroup: 14, atomRank: 1)
!79 = !DISubprogram(name: "Port_GameBigAlloc", scope: !31, file: !31, line: 34, type: !80, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!80 = !DISubroutineType(types: !81)
!81 = !{!7, !28}
!82 = !DISubprogram(name: "Heap_Alloc", scope: !83, file: !83, line: 23, type: !84, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!83 = !DIFile(filename: "include/sys/heap.h", directory: "/src")
!84 = !DISubroutineType(types: !85)
!85 = !{!86, !27, !5, !27, !27}
!86 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!87 = distinct !DISubprogram(name: "Dma_AddData", scope: !31, file: !31, line: 55, type: !88, scopeLine: 55, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !90, keyInstructions: true)
!88 = !DISubroutineType(types: !89)
!89 = !{null, !86, !27}
!90 = !{!91, !92}
!91 = !DILocalVariable(name: "src", arg: 1, scope: !87, file: !31, line: 55, type: !86)
!92 = !DILocalVariable(name: "size", arg: 2, scope: !87, file: !31, line: 55, type: !27)
!93 = !DILocation(line: 0, scope: !87)
!94 = !DILocation(line: 56, column: 12, scope: !87)
!95 = !DILocation(line: 56, column: 5, scope: !87)
!96 = !DILocation(line: 57, column: 61, scope: !87)
!97 = !DILocation(line: 57, column: 76, scope: !87)
!98 = !DILocation(line: 57, column: 81, scope: !87)
!99 = !DILocation(line: 57, column: 69, scope: !87, atomGroup: 1, atomRank: 2)
!100 = !DILocation(line: 57, column: 13, scope: !87, atomGroup: 1, atomRank: 1)
!101 = !DILocation(line: 58, column: 1, scope: !87, atomGroup: 2, atomRank: 1)
!102 = !DISubprogram(name: "memcpy", scope: !31, file: !31, line: 6, type: !103, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!103 = !DISubroutineType(types: !104)
!104 = !{!86, !86, !105, !5}
!105 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !106, size: 64)
!106 = !DIDerivedType(tag: DW_TAG_const_type, baseType: null)
!107 = distinct !DISubprogram(name: "Dma_AddRef", scope: !31, file: !31, line: 61, type: !88, scopeLine: 61, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !108, keyInstructions: true)
!108 = !{!109, !110, !111}
!109 = !DILocalVariable(name: "addr", arg: 1, scope: !107, file: !31, line: 61, type: !86)
!110 = !DILocalVariable(name: "size", arg: 2, scope: !107, file: !31, line: 61, type: !27)
!111 = !DILocalVariable(name: "tag", scope: !107, file: !31, line: 62, type: !8)
!112 = !DILocation(line: 0, scope: !107)
!113 = !DILocation(line: 62, column: 32, scope: !107, atomGroup: 1, atomRank: 2)
!114 = !DILocation(line: 64, column: 32, scope: !107)
!115 = !DILocation(line: 64, column: 25, scope: !107, atomGroup: 2, atomRank: 2)
!116 = !DILocation(line: 64, column: 12, scope: !107, atomGroup: 2, atomRank: 1)
!117 = !DILocation(line: 65, column: 14, scope: !107, atomGroup: 3, atomRank: 2)
!118 = !DILocation(line: 65, column: 5, scope: !107)
!119 = !DILocation(line: 65, column: 12, scope: !107, atomGroup: 3, atomRank: 1)
!120 = !DILocation(line: 66, column: 5, scope: !107)
!121 = !DILocation(line: 66, column: 12, scope: !107, atomGroup: 4, atomRank: 1)
!122 = !DILocation(line: 67, column: 5, scope: !107)
!123 = !DILocation(line: 67, column: 12, scope: !107, atomGroup: 5, atomRank: 1)
!124 = !DILocation(line: 68, column: 9, scope: !107, atomGroup: 6, atomRank: 2)
!125 = !DILocation(line: 69, column: 13, scope: !107, atomGroup: 7, atomRank: 1)
!126 = !DILocation(line: 70, column: 1, scope: !107, atomGroup: 8, atomRank: 1)
!127 = distinct !DISubprogram(name: "Dma_AddNext", scope: !31, file: !31, line: 73, type: !128, scopeLine: 73, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !131, keyInstructions: true)
!128 = !DISubroutineType(types: !129)
!129 = !{null, !86, !130}
!130 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !5, size: 64)
!131 = !{!132, !133, !134}
!132 = !DILocalVariable(name: "addr", arg: 1, scope: !127, file: !31, line: 73, type: !86)
!133 = !DILocalVariable(name: "retTag", arg: 2, scope: !127, file: !31, line: 73, type: !130)
!134 = !DILocalVariable(name: "tag", scope: !127, file: !31, line: 74, type: !8)
!135 = !DILocation(line: 0, scope: !127)
!136 = !DILocation(line: 74, column: 32, scope: !127, atomGroup: 1, atomRank: 2)
!137 = !DILocation(line: 76, column: 12, scope: !127, atomGroup: 2, atomRank: 1)
!138 = !DILocation(line: 77, column: 14, scope: !127, atomGroup: 3, atomRank: 2)
!139 = !DILocation(line: 77, column: 5, scope: !127)
!140 = !DILocation(line: 77, column: 12, scope: !127, atomGroup: 3, atomRank: 1)
!141 = !DILocation(line: 78, column: 5, scope: !127)
!142 = !DILocation(line: 78, column: 12, scope: !127, atomGroup: 4, atomRank: 1)
!143 = !DILocation(line: 79, column: 5, scope: !127)
!144 = !DILocation(line: 79, column: 12, scope: !127, atomGroup: 5, atomRank: 1)
!145 = !DILocation(line: 80, column: 9, scope: !127, atomGroup: 6, atomRank: 2)
!146 = !DILocation(line: 81, column: 17, scope: !127, atomGroup: 7, atomRank: 2)
!147 = !DILocation(line: 81, column: 5, scope: !127)
!148 = !DILocation(line: 81, column: 15, scope: !127, atomGroup: 7, atomRank: 1)
!149 = !DILocation(line: 82, column: 13, scope: !127, atomGroup: 8, atomRank: 1)
!150 = !DILocation(line: 83, column: 1, scope: !127, atomGroup: 9, atomRank: 1)
!151 = distinct !DISubprogram(name: "Dma_Flush", scope: !31, file: !31, line: 86, type: !41, scopeLine: 86, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !152, keyInstructions: true)
!152 = !{!153}
!153 = !DILocalVariable(name: "p", scope: !151, file: !31, line: 87, type: !8)
!154 = !DILocation(line: 87, column: 30, scope: !151, atomGroup: 1, atomRank: 2)
!155 = !DILocation(line: 0, scope: !151)
!156 = !DILocation(line: 89, column: 10, scope: !151, atomGroup: 2, atomRank: 1)
!157 = !DILocation(line: 90, column: 5, scope: !151)
!158 = !DILocation(line: 90, column: 10, scope: !151, atomGroup: 3, atomRank: 1)
!159 = !DILocation(line: 91, column: 5, scope: !151)
!160 = !DILocation(line: 91, column: 10, scope: !151, atomGroup: 4, atomRank: 1)
!161 = !DILocation(line: 92, column: 5, scope: !151)
!162 = !DILocation(line: 92, column: 10, scope: !151, atomGroup: 5, atomRank: 1)
!163 = !DILocation(line: 93, column: 7, scope: !151, atomGroup: 6, atomRank: 2)
!164 = !DILocation(line: 94, column: 35, scope: !151, atomGroup: 7, atomRank: 1)
!165 = !DILocation(line: 95, column: 5, scope: !151)
!166 = !DILocation(line: 95, column: 35, scope: !151, atomGroup: 8, atomRank: 1)
!167 = !DILocation(line: 96, column: 7, scope: !151, atomGroup: 9, atomRank: 2)
!168 = !DILocation(line: 97, column: 35, scope: !151, atomGroup: 10, atomRank: 1)
!169 = !DILocation(line: 98, column: 5, scope: !151)
!170 = !DILocation(line: 98, column: 35, scope: !151, atomGroup: 11, atomRank: 1)
!171 = !DILocation(line: 99, column: 7, scope: !151, atomGroup: 12, atomRank: 2)
!172 = !DILocation(line: 100, column: 10, scope: !151, atomGroup: 13, atomRank: 1)
!173 = !DILocation(line: 101, column: 5, scope: !151)
!174 = !DILocation(line: 101, column: 10, scope: !151, atomGroup: 14, atomRank: 1)
!175 = !DILocation(line: 102, column: 5, scope: !151)
!176 = !DILocation(line: 102, column: 10, scope: !151, atomGroup: 15, atomRank: 1)
!177 = !DILocation(line: 103, column: 5, scope: !151)
!178 = !DILocation(line: 103, column: 10, scope: !151, atomGroup: 16, atomRank: 1)
!179 = !DILocation(line: 108, column: 21, scope: !180)
!180 = distinct !DILexicalBlock(scope: !181, file: !31, line: 108, column: 13)
!181 = distinct !DILexicalBlock(scope: !151, file: !31, line: 105, column: 5)
!182 = !DILocation(line: 108, column: 13, scope: !180)
!183 = !DILocation(line: 108, column: 39, scope: !180)
!184 = !DILocation(line: 108, column: 28, scope: !180)
!185 = !DILocation(line: 108, column: 26, scope: !180, atomGroup: 17, atomRank: 2)
!186 = !DILocation(line: 108, column: 26, scope: !180, atomGroup: 17, atomRank: 1)
!187 = !DILocation(line: 109, column: 91, scope: !188)
!188 = distinct !DILexicalBlock(scope: !180, file: !31, line: 108, column: 52)
!189 = !DILocation(line: 109, column: 67, scope: !188)
!190 = !DILocation(line: 109, column: 136, scope: !188)
!191 = !DILocation(line: 109, column: 13, scope: !188)
!192 = !DILocation(line: 113, column: 26, scope: !151)
!193 = !DILocation(line: 113, column: 18, scope: !151)
!194 = !DILocation(line: 110, column: 9, scope: !188)
!195 = !DILocalVariable(name: "chain", arg: 1, scope: !196, file: !31, line: 238, type: !5)
!196 = distinct !DISubprogram(name: "Dma_SendVif1", scope: !31, file: !31, line: 238, type: !197, scopeLine: 238, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !199, keyInstructions: true)
!197 = !DISubroutineType(types: !198)
!198 = !{null, !5}
!199 = !{!195}
!200 = !DILocation(line: 0, scope: !196, inlinedAt: !201)
!201 = distinct !DILocation(line: 113, column: 5, scope: !151)
!202 = !DILocation(line: 239, column: 9, scope: !203, inlinedAt: !201)
!203 = distinct !DILexicalBlock(scope: !196, file: !31, line: 239, column: 9)
!204 = !DILocation(line: 239, column: 9, scope: !203, inlinedAt: !201, atomGroup: 1, atomRank: 2)
!205 = !DILocation(line: 239, column: 9, scope: !203, inlinedAt: !201, atomGroup: 1, atomRank: 1)
!206 = !DILocation(line: 241, column: 25, scope: !207, inlinedAt: !201, atomGroup: 2, atomRank: 1)
!207 = distinct !DILexicalBlock(scope: !203, file: !31, line: 239, column: 26)
!208 = !DILocation(line: 242, column: 5, scope: !207, inlinedAt: !201)
!209 = !DILocation(line: 243, column: 5, scope: !196, inlinedAt: !201, atomGroup: 4, atomRank: 1)
!210 = !DILocation(line: 243, column: 12, scope: !196, inlinedAt: !201)
!211 = !DILocation(line: 243, column: 58, scope: !196, inlinedAt: !201)
!212 = !DILocation(line: 243, column: 5, scope: !196, inlinedAt: !201, atomGroup: 3, atomRank: 1)
!213 = !DILocation(line: 246, column: 12, scope: !196, inlinedAt: !201)
!214 = !DILocation(line: 246, column: 58, scope: !196, inlinedAt: !201)
!215 = !DILocation(line: 246, column: 5, scope: !196, inlinedAt: !201, atomGroup: 5, atomRank: 1)
!216 = !DILocation(line: 246, column: 5, scope: !196, inlinedAt: !201, atomGroup: 6, atomRank: 1)
!217 = !DILocation(line: 248, column: 51, scope: !196, inlinedAt: !201, atomGroup: 7, atomRank: 1)
!218 = !DILocation(line: 249, column: 51, scope: !196, inlinedAt: !201, atomGroup: 8, atomRank: 1)
!219 = !DILocation(line: 250, column: 51, scope: !196, inlinedAt: !201, atomGroup: 9, atomRank: 1)
!220 = !DILocation(line: 251, column: 5, scope: !196, inlinedAt: !201)
!221 = !DILocation(line: 252, column: 6, scope: !196, inlinedAt: !201)
!222 = !DILocation(line: 252, column: 22, scope: !196, inlinedAt: !201, atomGroup: 10, atomRank: 1)
!223 = !DILocation(line: 114, column: 16, scope: !151)
!224 = !DILocation(line: 114, column: 16, scope: !151, atomGroup: 18, atomRank: 2)
!225 = !DILocation(line: 114, column: 16, scope: !151, atomGroup: 18, atomRank: 1)
!226 = !DILocation(line: 115, column: 38, scope: !151)
!227 = !DILocation(line: 115, column: 38, scope: !151, atomGroup: 19, atomRank: 3)
!228 = !DILocation(line: 115, column: 15, scope: !151, atomGroup: 19, atomRank: 2)
!229 = !DILocation(line: 115, column: 13, scope: !151, atomGroup: 19, atomRank: 1)
!230 = !DILocation(line: 116, column: 1, scope: !151, atomGroup: 20, atomRank: 1)
!231 = !DISubprogram(name: "Port_DmaOverflow", scope: !31, file: !31, line: 107, type: !232, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!232 = !DISubroutineType(types: !233)
!233 = !{null, !15, !15}
!234 = !DILocation(line: 0, scope: !196)
!235 = !DILocation(line: 239, column: 9, scope: !203)
!236 = !DILocation(line: 239, column: 9, scope: !203, atomGroup: 1, atomRank: 2)
!237 = !DILocation(line: 239, column: 9, scope: !203, atomGroup: 1, atomRank: 1)
!238 = !DILocation(line: 241, column: 25, scope: !207, atomGroup: 2, atomRank: 1)
!239 = !DILocation(line: 242, column: 5, scope: !207)
!240 = !DILocation(line: 243, column: 5, scope: !196, atomGroup: 4, atomRank: 1)
!241 = !DILocation(line: 243, column: 12, scope: !196)
!242 = !DILocation(line: 243, column: 58, scope: !196)
!243 = !DILocation(line: 243, column: 5, scope: !196, atomGroup: 3, atomRank: 1)
!244 = !DILocation(line: 246, column: 12, scope: !196)
!245 = !DILocation(line: 246, column: 58, scope: !196)
!246 = !DILocation(line: 246, column: 5, scope: !196, atomGroup: 5, atomRank: 1)
!247 = !DILocation(line: 246, column: 5, scope: !196, atomGroup: 6, atomRank: 1)
!248 = !DILocation(line: 248, column: 51, scope: !196, atomGroup: 7, atomRank: 1)
!249 = !DILocation(line: 249, column: 51, scope: !196, atomGroup: 8, atomRank: 1)
!250 = !DILocation(line: 250, column: 51, scope: !196, atomGroup: 9, atomRank: 1)
!251 = !DILocation(line: 251, column: 5, scope: !196)
!252 = !DILocation(line: 252, column: 6, scope: !196)
!253 = !DILocation(line: 252, column: 22, scope: !196, atomGroup: 10, atomRank: 1)
!254 = !DILocation(line: 253, column: 1, scope: !196, atomGroup: 11, atomRank: 1)
!255 = distinct !DISubprogram(name: "Dma_Alloc", scope: !31, file: !31, line: 119, type: !256, scopeLine: 119, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !258, keyInstructions: true)
!256 = !DISubroutineType(types: !257)
!257 = !{!86, !27}
!258 = !{!259, !260}
!259 = !DILocalVariable(name: "size", arg: 1, scope: !255, file: !31, line: 119, type: !27)
!260 = !DILocalVariable(name: "p", scope: !255, file: !31, line: 120, type: !8)
!261 = !DILocation(line: 0, scope: !255)
!262 = !DILocation(line: 120, column: 30, scope: !255, atomGroup: 1, atomRank: 2)
!263 = !DILocation(line: 122, column: 76, scope: !255)
!264 = !DILocation(line: 122, column: 81, scope: !255)
!265 = !DILocation(line: 122, column: 69, scope: !255, atomGroup: 2, atomRank: 2)
!266 = !DILocation(line: 122, column: 13, scope: !255, atomGroup: 2, atomRank: 1)
!267 = !DILocation(line: 123, column: 12, scope: !255, atomGroup: 4, atomRank: 2)
!268 = !DILocation(line: 123, column: 5, scope: !255, atomGroup: 4, atomRank: 1)
!269 = distinct !DISubprogram(name: "Dma_BeginDirect", scope: !31, file: !31, line: 127, type: !270, scopeLine: 127, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !273, keyInstructions: true)
!270 = !DISubroutineType(types: !271)
!271 = !{!272}
!272 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !12, size: 64)
!273 = !{!274}
!274 = !DILocalVariable(name: "tag", scope: !269, file: !31, line: 128, type: !16)
!275 = !DILocation(line: 128, column: 57, scope: !269, atomGroup: 1, atomRank: 2)
!276 = !DILocation(line: 0, scope: !269)
!277 = !DILocation(line: 131, column: 13, scope: !269, atomGroup: 2, atomRank: 1)
!278 = !DILocation(line: 132, column: 10, scope: !269)
!279 = !DILocation(line: 132, column: 13, scope: !269, atomGroup: 3, atomRank: 1)
!280 = !DILocation(line: 136, column: 40, scope: !269, atomGroup: 5, atomRank: 3)
!281 = !DILocation(line: 136, column: 12, scope: !269, atomGroup: 5, atomRank: 2)
!282 = !DILocation(line: 136, column: 5, scope: !269, atomGroup: 5, atomRank: 1)
!283 = distinct !DISubprogram(name: "Dma_EndDirect", scope: !31, file: !31, line: 140, type: !284, scopeLine: 140, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !286, keyInstructions: true)
!284 = !DISubroutineType(types: !285)
!285 = !{null, !272}
!286 = !{!287, !288, !289}
!287 = !DILocalVariable(name: "end", arg: 1, scope: !283, file: !31, line: 140, type: !272)
!288 = !DILocalVariable(name: "tag", scope: !283, file: !31, line: 141, type: !8)
!289 = !DILocalVariable(name: "qwc", scope: !283, file: !31, line: 142, type: !27)
!290 = !DILocation(line: 0, scope: !283)
!291 = !DILocation(line: 141, column: 32, scope: !283, atomGroup: 1, atomRank: 2)
!292 = !DILocation(line: 144, column: 9, scope: !293)
!293 = distinct !DILexicalBlock(scope: !283, file: !31, line: 144, column: 9)
!294 = !DILocation(line: 144, column: 43, scope: !293)
!295 = !DILocation(line: 144, column: 36, scope: !293, atomGroup: 2, atomRank: 2)
!296 = !DILocation(line: 144, column: 36, scope: !293, atomGroup: 2, atomRank: 1)
!297 = !DILocation(line: 145, column: 43, scope: !298)
!298 = distinct !DILexicalBlock(scope: !293, file: !31, line: 144, column: 48)
!299 = !DILocation(line: 145, column: 72, scope: !298)
!300 = !DILocation(line: 145, column: 15, scope: !298, atomGroup: 3, atomRank: 2)
!301 = !DILocation(line: 146, column: 29, scope: !298, atomGroup: 4, atomRank: 2)
!302 = !DILocation(line: 146, column: 16, scope: !298, atomGroup: 4, atomRank: 1)
!303 = !DILocation(line: 147, column: 9, scope: !298)
!304 = !DILocation(line: 147, column: 16, scope: !298, atomGroup: 5, atomRank: 1)
!305 = !DILocation(line: 148, column: 9, scope: !298)
!306 = !DILocation(line: 148, column: 16, scope: !298, atomGroup: 6, atomRank: 1)
!307 = !DILocation(line: 149, column: 29, scope: !298, atomGroup: 7, atomRank: 2)
!308 = !DILocation(line: 149, column: 9, scope: !298)
!309 = !DILocation(line: 149, column: 16, scope: !298, atomGroup: 7, atomRank: 1)
!310 = !DILocation(line: 150, column: 9, scope: !298)
!311 = !DILocation(line: 151, column: 17, scope: !298, atomGroup: 8, atomRank: 1)
!312 = !DILocation(line: 152, column: 5, scope: !298)
!313 = !DILocation(line: 153, column: 1, scope: !283, atomGroup: 9, atomRank: 1)
!314 = !DISubprogram(name: "FlushCache", scope: !31, file: !31, line: 9, type: !315, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!315 = !DISubroutineType(types: !316)
!316 = !{null, !27}
!317 = distinct !DISubprogram(name: "Dma_ResetBuffers", scope: !31, file: !31, line: 156, type: !41, scopeLine: 156, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!318 = !DILocation(line: 157, column: 29, scope: !317)
!319 = !DILocation(line: 157, column: 6, scope: !317)
!320 = !DILocation(line: 157, column: 44, scope: !317, atomGroup: 1, atomRank: 1)
!321 = !DILocation(line: 158, column: 29, scope: !317)
!322 = !DILocation(line: 158, column: 6, scope: !317)
!323 = !DILocation(line: 158, column: 5, scope: !317)
!324 = !DILocation(line: 158, column: 44, scope: !317, atomGroup: 2, atomRank: 1)
!325 = !DILocation(line: 159, column: 29, scope: !317)
!326 = !DILocation(line: 159, column: 6, scope: !317)
!327 = !DILocation(line: 159, column: 5, scope: !317)
!328 = !DILocation(line: 159, column: 44, scope: !317, atomGroup: 3, atomRank: 1)
!329 = !DILocation(line: 160, column: 29, scope: !317)
!330 = !DILocation(line: 160, column: 6, scope: !317)
!331 = !DILocation(line: 160, column: 5, scope: !317)
!332 = !DILocation(line: 160, column: 44, scope: !317, atomGroup: 4, atomRank: 1)
!333 = !DILocation(line: 161, column: 29, scope: !317)
!334 = !DILocation(line: 161, column: 6, scope: !317)
!335 = !DILocation(line: 161, column: 44, scope: !317, atomGroup: 5, atomRank: 1)
!336 = !DILocation(line: 162, column: 29, scope: !317)
!337 = !DILocation(line: 162, column: 6, scope: !317)
!338 = !DILocation(line: 162, column: 5, scope: !317)
!339 = !DILocation(line: 162, column: 44, scope: !317, atomGroup: 6, atomRank: 1)
!340 = !DILocation(line: 163, column: 29, scope: !317)
!341 = !DILocation(line: 163, column: 6, scope: !317)
!342 = !DILocation(line: 163, column: 5, scope: !317)
!343 = !DILocation(line: 163, column: 44, scope: !317, atomGroup: 7, atomRank: 1)
!344 = !DILocation(line: 164, column: 29, scope: !317)
!345 = !DILocation(line: 164, column: 6, scope: !317)
!346 = !DILocation(line: 164, column: 5, scope: !317)
!347 = !DILocation(line: 164, column: 44, scope: !317, atomGroup: 8, atomRank: 1)
!348 = !DILocation(line: 165, column: 46, scope: !317)
!349 = !DILocation(line: 165, column: 38, scope: !317)
!350 = !DILocation(line: 165, column: 38, scope: !317, atomGroup: 9, atomRank: 3)
!351 = !DILocation(line: 165, column: 15, scope: !317, atomGroup: 9, atomRank: 2)
!352 = !DILocation(line: 165, column: 13, scope: !317, atomGroup: 9, atomRank: 1)
!353 = !DILocation(line: 166, column: 1, scope: !317, atomGroup: 10, atomRank: 1)
!354 = distinct !DISubprogram(name: "Dma_GetBufSize", scope: !31, file: !31, line: 169, type: !355, scopeLine: 169, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!355 = !DISubroutineType(types: !356)
!356 = !{!27}
!357 = !DILocation(line: 170, column: 12, scope: !354, atomGroup: 1, atomRank: 2)
!358 = !DILocation(line: 170, column: 5, scope: !354, atomGroup: 1, atomRank: 1)
!359 = distinct !DISubprogram(name: "Dma_GetUsedSize", scope: !31, file: !31, line: 174, type: !355, scopeLine: 174, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!360 = !DILocation(line: 175, column: 17, scope: !359)
!361 = !DILocation(line: 175, column: 12, scope: !359)
!362 = !DILocation(line: 175, column: 35, scope: !359)
!363 = !DILocation(line: 175, column: 27, scope: !359)
!364 = !DILocation(line: 175, column: 25, scope: !359, atomGroup: 1, atomRank: 2)
!365 = !DILocation(line: 175, column: 5, scope: !359, atomGroup: 1, atomRank: 1)
!366 = distinct !DISubprogram(name: "Dma_GetFreeSize", scope: !31, file: !31, line: 179, type: !355, scopeLine: 179, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!367 = !DILocation(line: 170, column: 12, scope: !354, inlinedAt: !368, atomGroup: 1, atomRank: 2)
!368 = distinct !DILocation(line: 180, column: 12, scope: !366)
!369 = !DILocation(line: 175, column: 17, scope: !359, inlinedAt: !370)
!370 = distinct !DILocation(line: 180, column: 31, scope: !366)
!371 = !DILocation(line: 175, column: 12, scope: !359, inlinedAt: !370)
!372 = !DILocation(line: 175, column: 35, scope: !359, inlinedAt: !370)
!373 = !DILocation(line: 175, column: 27, scope: !359, inlinedAt: !370)
!374 = !DILocation(line: 175, column: 25, scope: !359, inlinedAt: !370, atomGroup: 1, atomRank: 2)
!375 = !DILocation(line: 180, column: 29, scope: !366, atomGroup: 1, atomRank: 2)
!376 = !DILocation(line: 180, column: 5, scope: !366, atomGroup: 1, atomRank: 1)
!377 = distinct !DISubprogram(name: "Dma_LendBufferTails", scope: !31, file: !31, line: 184, type: !378, scopeLine: 184, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !381, keyInstructions: true)
!378 = !DISubroutineType(types: !379)
!379 = !{null, !130, !130, !380}
!380 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !27, size: 64)
!381 = !{!382, !383, !384}
!382 = !DILocalVariable(name: "tail0", arg: 1, scope: !377, file: !31, line: 184, type: !130)
!383 = !DILocalVariable(name: "tail1", arg: 2, scope: !377, file: !31, line: 184, type: !130)
!384 = !DILocalVariable(name: "size", arg: 3, scope: !377, file: !31, line: 184, type: !380)
!385 = !DILocation(line: 0, scope: !377)
!386 = !DILocation(line: 185, column: 17, scope: !377, atomGroup: 1, atomRank: 1)
!387 = !DILocation(line: 186, column: 21, scope: !377)
!388 = !DILocation(line: 186, column: 32, scope: !377, atomGroup: 2, atomRank: 2)
!389 = !DILocation(line: 186, column: 19, scope: !377, atomGroup: 2, atomRank: 1)
!390 = !DILocation(line: 187, column: 21, scope: !377)
!391 = !DILocation(line: 187, column: 32, scope: !377, atomGroup: 3, atomRank: 2)
!392 = !DILocation(line: 187, column: 19, scope: !377, atomGroup: 3, atomRank: 1)
!393 = !DILocation(line: 188, column: 12, scope: !377, atomGroup: 4, atomRank: 1)
!394 = !DILocation(line: 189, column: 14, scope: !377, atomGroup: 5, atomRank: 2)
!395 = !DILocation(line: 189, column: 12, scope: !377, atomGroup: 5, atomRank: 1)
!396 = !DILocation(line: 191, column: 11, scope: !377, atomGroup: 6, atomRank: 1)
!397 = !DILocation(line: 195, column: 1, scope: !377, atomGroup: 7, atomRank: 1)
!398 = distinct !DISubprogram(name: "Dma_ReclaimBufferTails", scope: !31, file: !31, line: 198, type: !41, scopeLine: 198, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!399 = !DILocation(line: 199, column: 19, scope: !398, atomGroup: 1, atomRank: 2)
!400 = !DILocation(line: 199, column: 17, scope: !398, atomGroup: 1, atomRank: 1)
!401 = !DILocation(line: 200, column: 21, scope: !398)
!402 = !DILocation(line: 200, column: 32, scope: !398, atomGroup: 2, atomRank: 2)
!403 = !DILocation(line: 200, column: 19, scope: !398, atomGroup: 2, atomRank: 1)
!404 = !DILocation(line: 201, column: 21, scope: !398)
!405 = !DILocation(line: 201, column: 32, scope: !398, atomGroup: 3, atomRank: 2)
!406 = !DILocation(line: 201, column: 19, scope: !398, atomGroup: 3, atomRank: 1)
!407 = !DILocation(line: 202, column: 1, scope: !398, atomGroup: 4, atomRank: 1)
!408 = distinct !DISubprogram(name: "Dma_InitController", scope: !31, file: !31, line: 205, type: !41, scopeLine: 205, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!409 = !DILocation(line: 206, column: 51, scope: !408, atomGroup: 1, atomRank: 1)
!410 = !DILocation(line: 207, column: 51, scope: !408, atomGroup: 2, atomRank: 1)
!411 = !DILocation(line: 208, column: 51, scope: !408, atomGroup: 3, atomRank: 1)
!412 = !DILocation(line: 209, column: 1, scope: !408, atomGroup: 4, atomRank: 1)
!413 = distinct !DISubprogram(name: "Dma_WaitCond", scope: !31, file: !31, line: 212, type: !41, scopeLine: 212, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!414 = !DILocation(line: 222, column: 1, scope: !413, atomGroup: 1, atomRank: 1)
!415 = distinct !DISubprogram(name: "Dma_WaitVu1", scope: !31, file: !31, line: 225, type: !41, scopeLine: 225, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!416 = !DILocation(line: 235, column: 1, scope: !415, atomGroup: 1, atomRank: 1)
!417 = !DISubprogram(name: "Port_DmaChcr", scope: !18, file: !18, line: 74, type: !418, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!418 = !DISubroutineType(types: !419)
!419 = !{!420, !27}
!420 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !24, size: 64)
!421 = distinct !DISubprogram(name: "Dma_SendVif1Sync", scope: !31, file: !31, line: 256, type: !197, scopeLine: 256, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !422, keyInstructions: true)
!422 = !{!423}
!423 = !DILocalVariable(name: "chain", arg: 1, scope: !421, file: !31, line: 256, type: !5)
!424 = !DILocation(line: 0, scope: !421)
!425 = !DILocation(line: 258, column: 5, scope: !421)
!426 = !DILocation(line: 258, column: 12, scope: !421)
!427 = !DILocation(line: 258, column: 58, scope: !421)
!428 = !DILocation(line: 258, column: 5, scope: !421, atomGroup: 1, atomRank: 1)
!429 = !DILocation(line: 258, column: 5, scope: !421, atomGroup: 2, atomRank: 1)
!430 = !DILocation(line: 261, column: 12, scope: !421)
!431 = !DILocation(line: 261, column: 58, scope: !421)
!432 = !DILocation(line: 261, column: 5, scope: !421, atomGroup: 3, atomRank: 1)
!433 = !DILocation(line: 261, column: 5, scope: !421, atomGroup: 4, atomRank: 1)
!434 = !DILocation(line: 263, column: 51, scope: !421, atomGroup: 5, atomRank: 1)
!435 = !DILocation(line: 264, column: 51, scope: !421, atomGroup: 6, atomRank: 1)
!436 = !DILocation(line: 265, column: 51, scope: !421, atomGroup: 7, atomRank: 1)
!437 = !DILocation(line: 266, column: 5, scope: !421)
!438 = !DILocation(line: 267, column: 6, scope: !421)
!439 = !DILocation(line: 267, column: 22, scope: !421, atomGroup: 8, atomRank: 1)
!440 = !DILocation(line: 269, column: 5, scope: !421)
!441 = !DILocation(line: 269, column: 12, scope: !421)
!442 = !DILocation(line: 269, column: 58, scope: !421)
!443 = !DILocation(line: 269, column: 5, scope: !421, atomGroup: 9, atomRank: 1)
!444 = !DILocation(line: 269, column: 5, scope: !421, atomGroup: 10, atomRank: 1)
!445 = !DILocation(line: 272, column: 12, scope: !421)
!446 = !DILocation(line: 272, column: 58, scope: !421)
!447 = !DILocation(line: 272, column: 5, scope: !421, atomGroup: 11, atomRank: 1)
!448 = !DILocation(line: 272, column: 5, scope: !421, atomGroup: 12, atomRank: 1)
!449 = !DILocation(line: 274, column: 1, scope: !421, atomGroup: 13, atomRank: 1)
!450 = distinct !DISubprogram(name: "Dma_SendVif1Spr", scope: !31, file: !31, line: 277, type: !197, scopeLine: 277, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !451, keyInstructions: true)
!451 = !{!452}
!452 = !DILocalVariable(name: "chain", arg: 1, scope: !450, file: !31, line: 277, type: !5)
!453 = !DILocation(line: 0, scope: !450)
!454 = !DILocation(line: 279, column: 5, scope: !450)
!455 = !DILocation(line: 279, column: 12, scope: !450)
!456 = !DILocation(line: 279, column: 58, scope: !450)
!457 = !DILocation(line: 279, column: 5, scope: !450, atomGroup: 1, atomRank: 1)
!458 = !DILocation(line: 279, column: 5, scope: !450, atomGroup: 2, atomRank: 1)
!459 = !DILocation(line: 282, column: 12, scope: !450)
!460 = !DILocation(line: 282, column: 58, scope: !450)
!461 = !DILocation(line: 282, column: 5, scope: !450, atomGroup: 3, atomRank: 1)
!462 = !DILocation(line: 282, column: 5, scope: !450, atomGroup: 4, atomRank: 1)
!463 = !DILocation(line: 284, column: 51, scope: !450, atomGroup: 5, atomRank: 1)
!464 = !DILocation(line: 285, column: 59, scope: !450, atomGroup: 6, atomRank: 2)
!465 = !DILocation(line: 285, column: 51, scope: !450, atomGroup: 6, atomRank: 1)
!466 = !DILocation(line: 286, column: 51, scope: !450, atomGroup: 7, atomRank: 1)
!467 = !DILocation(line: 287, column: 5, scope: !450)
!468 = !DILocation(line: 288, column: 6, scope: !450)
!469 = !DILocation(line: 288, column: 22, scope: !450, atomGroup: 8, atomRank: 1)
!470 = !DILocation(line: 289, column: 1, scope: !450, atomGroup: 9, atomRank: 1)
!471 = distinct !DISubprogram(name: "Dma_SendVif1SprSync", scope: !31, file: !31, line: 292, type: !197, scopeLine: 292, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !472, keyInstructions: true)
!472 = !{!473}
!473 = !DILocalVariable(name: "chain", arg: 1, scope: !471, file: !31, line: 292, type: !5)
!474 = !DILocation(line: 0, scope: !471)
!475 = !DILocation(line: 294, column: 5, scope: !471)
!476 = !DILocation(line: 294, column: 12, scope: !471)
!477 = !DILocation(line: 294, column: 58, scope: !471)
!478 = !DILocation(line: 294, column: 5, scope: !471, atomGroup: 1, atomRank: 1)
!479 = !DILocation(line: 294, column: 5, scope: !471, atomGroup: 2, atomRank: 1)
!480 = !DILocation(line: 297, column: 12, scope: !471)
!481 = !DILocation(line: 297, column: 58, scope: !471)
!482 = !DILocation(line: 297, column: 5, scope: !471, atomGroup: 3, atomRank: 1)
!483 = !DILocation(line: 297, column: 5, scope: !471, atomGroup: 4, atomRank: 1)
!484 = !DILocation(line: 299, column: 51, scope: !471, atomGroup: 5, atomRank: 1)
!485 = !DILocation(line: 300, column: 59, scope: !471, atomGroup: 6, atomRank: 2)
!486 = !DILocation(line: 300, column: 51, scope: !471, atomGroup: 6, atomRank: 1)
!487 = !DILocation(line: 301, column: 51, scope: !471, atomGroup: 7, atomRank: 1)
!488 = !DILocation(line: 302, column: 5, scope: !471)
!489 = !DILocation(line: 303, column: 6, scope: !471)
!490 = !DILocation(line: 303, column: 22, scope: !471, atomGroup: 8, atomRank: 1)
!491 = !DILocation(line: 305, column: 5, scope: !471)
!492 = !DILocation(line: 305, column: 12, scope: !471)
!493 = !DILocation(line: 305, column: 58, scope: !471)
!494 = !DILocation(line: 305, column: 5, scope: !471, atomGroup: 9, atomRank: 1)
!495 = !DILocation(line: 305, column: 5, scope: !471, atomGroup: 10, atomRank: 1)
!496 = !DILocation(line: 308, column: 12, scope: !471)
!497 = !DILocation(line: 308, column: 58, scope: !471)
!498 = !DILocation(line: 308, column: 5, scope: !471, atomGroup: 11, atomRank: 1)
!499 = !DILocation(line: 308, column: 5, scope: !471, atomGroup: 12, atomRank: 1)
!500 = !DILocation(line: 310, column: 1, scope: !471, atomGroup: 13, atomRank: 1)
!501 = distinct !DISubprogram(name: "Dma_SendGifChain", scope: !31, file: !31, line: 313, type: !197, scopeLine: 313, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !502, keyInstructions: true)
!502 = !{!503}
!503 = !DILocalVariable(name: "chain", arg: 1, scope: !501, file: !31, line: 313, type: !5)
!504 = !DILocation(line: 0, scope: !501)
!505 = !DILocation(line: 314, column: 5, scope: !501)
!506 = !DILocation(line: 315, column: 17, scope: !507)
!507 = distinct !DILexicalBlock(scope: !501, file: !31, line: 314, column: 8)
!508 = !DILocation(line: 315, column: 16, scope: !507)
!509 = !DILocation(line: 315, column: 33, scope: !507)
!510 = !DILocation(line: 315, column: 9, scope: !507, atomGroup: 1, atomRank: 1)
!511 = !DILocation(line: 315, column: 9, scope: !507, atomGroup: 2, atomRank: 1)
!512 = distinct !{!512, !505, !513}
!513 = !DILocation(line: 317, column: 67, scope: !501)
!514 = !DILocation(line: 317, column: 14, scope: !501)
!515 = !DILocation(line: 317, column: 60, scope: !501)
!516 = !DILocation(line: 317, column: 5, scope: !507, atomGroup: 3, atomRank: 1)
!517 = !DILocation(line: 317, column: 5, scope: !507, atomGroup: 4, atomRank: 1)
!518 = !DILocation(line: 318, column: 51, scope: !501, atomGroup: 5, atomRank: 1)
!519 = !DILocation(line: 319, column: 51, scope: !501, atomGroup: 6, atomRank: 1)
!520 = !DILocation(line: 320, column: 51, scope: !501, atomGroup: 7, atomRank: 1)
!521 = !DILocation(line: 321, column: 5, scope: !501)
!522 = !DILocation(line: 322, column: 6, scope: !501)
!523 = !DILocation(line: 322, column: 22, scope: !501, atomGroup: 8, atomRank: 1)
!524 = !DILocation(line: 323, column: 1, scope: !501, atomGroup: 9, atomRank: 1)
!525 = distinct !DISubprogram(name: "Dma_SendGifChainSync", scope: !31, file: !31, line: 326, type: !197, scopeLine: 326, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !526, keyInstructions: true)
!526 = !{!527}
!527 = !DILocalVariable(name: "chain", arg: 1, scope: !525, file: !31, line: 326, type: !5)
!528 = !DILocation(line: 0, scope: !525)
!529 = !DILocation(line: 327, column: 5, scope: !525)
!530 = !DILocation(line: 328, column: 17, scope: !531)
!531 = distinct !DILexicalBlock(scope: !525, file: !31, line: 327, column: 8)
!532 = !DILocation(line: 328, column: 16, scope: !531)
!533 = !DILocation(line: 328, column: 33, scope: !531)
!534 = !DILocation(line: 328, column: 9, scope: !531, atomGroup: 1, atomRank: 1)
!535 = !DILocation(line: 328, column: 9, scope: !531, atomGroup: 2, atomRank: 1)
!536 = distinct !{!536, !529, !537}
!537 = !DILocation(line: 330, column: 67, scope: !525)
!538 = !DILocation(line: 330, column: 14, scope: !525)
!539 = !DILocation(line: 330, column: 60, scope: !525)
!540 = !DILocation(line: 330, column: 5, scope: !531, atomGroup: 3, atomRank: 1)
!541 = !DILocation(line: 330, column: 5, scope: !531, atomGroup: 4, atomRank: 1)
!542 = !DILocation(line: 331, column: 51, scope: !525, atomGroup: 5, atomRank: 1)
!543 = !DILocation(line: 332, column: 51, scope: !525, atomGroup: 6, atomRank: 1)
!544 = !DILocation(line: 333, column: 51, scope: !525, atomGroup: 7, atomRank: 1)
!545 = !DILocation(line: 334, column: 5, scope: !525)
!546 = !DILocation(line: 335, column: 6, scope: !525)
!547 = !DILocation(line: 335, column: 22, scope: !525, atomGroup: 8, atomRank: 1)
!548 = !DILocation(line: 336, column: 5, scope: !525)
!549 = !DILocation(line: 337, column: 17, scope: !550)
!550 = distinct !DILexicalBlock(scope: !525, file: !31, line: 336, column: 8)
!551 = !DILocation(line: 337, column: 16, scope: !550)
!552 = !DILocation(line: 337, column: 33, scope: !550)
!553 = !DILocation(line: 337, column: 9, scope: !550, atomGroup: 9, atomRank: 1)
!554 = !DILocation(line: 337, column: 9, scope: !550, atomGroup: 10, atomRank: 1)
!555 = distinct !{!555, !548, !556}
!556 = !DILocation(line: 339, column: 67, scope: !525)
!557 = !DILocation(line: 339, column: 14, scope: !525)
!558 = !DILocation(line: 339, column: 60, scope: !525)
!559 = !DILocation(line: 339, column: 5, scope: !550, atomGroup: 11, atomRank: 1)
!560 = !DILocation(line: 339, column: 5, scope: !550, atomGroup: 12, atomRank: 1)
!561 = !DILocation(line: 340, column: 1, scope: !525, atomGroup: 13, atomRank: 1)
!562 = distinct !DISubprogram(name: "Dma_SendGifNoWait", scope: !31, file: !31, line: 343, type: !563, scopeLine: 343, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !565, keyInstructions: true)
!563 = !DISubroutineType(types: !564)
!564 = !{null, !5, !5}
!565 = !{!566, !567}
!566 = !DILocalVariable(name: "addr", arg: 1, scope: !562, file: !31, line: 343, type: !5)
!567 = !DILocalVariable(name: "qwc", arg: 2, scope: !562, file: !31, line: 343, type: !5)
!568 = !DILocation(line: 0, scope: !562)
!569 = !DILocation(line: 344, column: 5, scope: !562)
!570 = !DILocation(line: 345, column: 17, scope: !571)
!571 = distinct !DILexicalBlock(scope: !562, file: !31, line: 344, column: 8)
!572 = !DILocation(line: 345, column: 16, scope: !571)
!573 = !DILocation(line: 345, column: 33, scope: !571)
!574 = !DILocation(line: 345, column: 9, scope: !571, atomGroup: 1, atomRank: 1)
!575 = !DILocation(line: 345, column: 9, scope: !571, atomGroup: 2, atomRank: 1)
!576 = distinct !{!576, !569, !577}
!577 = !DILocation(line: 347, column: 67, scope: !562)
!578 = !DILocation(line: 347, column: 14, scope: !562)
!579 = !DILocation(line: 347, column: 60, scope: !562)
!580 = !DILocation(line: 347, column: 5, scope: !571, atomGroup: 3, atomRank: 1)
!581 = !DILocation(line: 347, column: 5, scope: !571, atomGroup: 4, atomRank: 1)
!582 = !DILocation(line: 348, column: 51, scope: !562, atomGroup: 5, atomRank: 1)
!583 = !DILocation(line: 349, column: 51, scope: !562, atomGroup: 6, atomRank: 1)
!584 = !DILocation(line: 350, column: 5, scope: !562)
!585 = !DILocation(line: 351, column: 6, scope: !562)
!586 = !DILocation(line: 351, column: 22, scope: !562, atomGroup: 7, atomRank: 1)
!587 = !DILocation(line: 352, column: 1, scope: !562, atomGroup: 8, atomRank: 1)
!588 = distinct !DISubprogram(name: "Dma_SendGif", scope: !31, file: !31, line: 355, type: !563, scopeLine: 355, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !589, keyInstructions: true)
!589 = !{!590, !591}
!590 = !DILocalVariable(name: "addr", arg: 1, scope: !588, file: !31, line: 355, type: !5)
!591 = !DILocalVariable(name: "qwc", arg: 2, scope: !588, file: !31, line: 355, type: !5)
!592 = !DILocation(line: 0, scope: !588)
!593 = !DILocation(line: 356, column: 5, scope: !588)
!594 = !DILocation(line: 357, column: 17, scope: !595)
!595 = distinct !DILexicalBlock(scope: !588, file: !31, line: 356, column: 8)
!596 = !DILocation(line: 357, column: 16, scope: !595)
!597 = !DILocation(line: 357, column: 33, scope: !595)
!598 = !DILocation(line: 357, column: 9, scope: !595, atomGroup: 1, atomRank: 1)
!599 = !DILocation(line: 357, column: 9, scope: !595, atomGroup: 2, atomRank: 1)
!600 = distinct !{!600, !593, !601}
!601 = !DILocation(line: 359, column: 67, scope: !588)
!602 = !DILocation(line: 359, column: 14, scope: !588)
!603 = !DILocation(line: 359, column: 60, scope: !588)
!604 = !DILocation(line: 359, column: 5, scope: !595, atomGroup: 3, atomRank: 1)
!605 = !DILocation(line: 359, column: 5, scope: !595, atomGroup: 4, atomRank: 1)
!606 = !DILocation(line: 360, column: 51, scope: !588, atomGroup: 5, atomRank: 1)
!607 = !DILocation(line: 361, column: 51, scope: !588, atomGroup: 6, atomRank: 1)
!608 = !DILocation(line: 362, column: 5, scope: !588)
!609 = !DILocation(line: 363, column: 6, scope: !588)
!610 = !DILocation(line: 363, column: 22, scope: !588, atomGroup: 7, atomRank: 1)
!611 = !DILocation(line: 364, column: 5, scope: !588)
!612 = !DILocation(line: 365, column: 17, scope: !613)
!613 = distinct !DILexicalBlock(scope: !588, file: !31, line: 364, column: 8)
!614 = !DILocation(line: 365, column: 16, scope: !613)
!615 = !DILocation(line: 365, column: 33, scope: !613)
!616 = !DILocation(line: 365, column: 9, scope: !613, atomGroup: 8, atomRank: 1)
!617 = !DILocation(line: 365, column: 9, scope: !613, atomGroup: 9, atomRank: 1)
!618 = distinct !{!618, !611, !619}
!619 = !DILocation(line: 367, column: 67, scope: !588)
!620 = !DILocation(line: 367, column: 14, scope: !588)
!621 = !DILocation(line: 367, column: 60, scope: !588)
!622 = !DILocation(line: 367, column: 5, scope: !613, atomGroup: 10, atomRank: 1)
!623 = !DILocation(line: 367, column: 5, scope: !613, atomGroup: 11, atomRank: 1)
!624 = !DILocation(line: 368, column: 1, scope: !588, atomGroup: 12, atomRank: 1)
!625 = distinct !DISubprogram(name: "Dma_WaitGif", scope: !31, file: !31, line: 371, type: !41, scopeLine: 371, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!626 = !DILocation(line: 372, column: 5, scope: !625)
!627 = !DILocation(line: 373, column: 17, scope: !628)
!628 = distinct !DILexicalBlock(scope: !625, file: !31, line: 372, column: 8)
!629 = !DILocation(line: 373, column: 16, scope: !628)
!630 = !DILocation(line: 373, column: 33, scope: !628)
!631 = !DILocation(line: 373, column: 9, scope: !628, atomGroup: 1, atomRank: 1)
!632 = !DILocation(line: 373, column: 9, scope: !628, atomGroup: 2, atomRank: 1)
!633 = distinct !{!633, !626, !634}
!634 = !DILocation(line: 375, column: 67, scope: !625)
!635 = !DILocation(line: 375, column: 14, scope: !625)
!636 = !DILocation(line: 375, column: 60, scope: !625)
!637 = !DILocation(line: 375, column: 5, scope: !628, atomGroup: 3, atomRank: 1)
!638 = !DILocation(line: 375, column: 5, scope: !628, atomGroup: 4, atomRank: 1)
!639 = !DILocation(line: 376, column: 1, scope: !625, atomGroup: 5, atomRank: 1)
!640 = distinct !DISubprogram(name: "Dma_SendToIop", scope: !31, file: !31, line: 379, type: !641, scopeLine: 379, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !643, keyInstructions: true)
!641 = !DISubroutineType(types: !642)
!642 = !{null, !86, !86, !27}
!643 = !{!644, !645, !646, !647, !656}
!644 = !DILocalVariable(name: "iopAddr", arg: 1, scope: !640, file: !31, line: 379, type: !86)
!645 = !DILocalVariable(name: "data", arg: 2, scope: !640, file: !31, line: 379, type: !86)
!646 = !DILocalVariable(name: "size", arg: 3, scope: !640, file: !31, line: 379, type: !27)
!647 = !DILocalVariable(name: "dma", scope: !640, file: !31, line: 380, type: !648)
!648 = !DIDerivedType(tag: DW_TAG_typedef, name: "SifDmaData", file: !18, line: 117, baseType: !649)
!649 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "SifDmaData", file: !18, line: 112, size: 128, elements: !650)
!650 = !{!651, !653, !654, !655}
!651 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !649, file: !18, line: 113, baseType: !652, size: 32)
!652 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!653 = !DIDerivedType(tag: DW_TAG_member, name: "addr", scope: !649, file: !18, line: 114, baseType: !652, size: 32, offset: 32)
!654 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !649, file: !18, line: 115, baseType: !27, size: 32, offset: 64)
!655 = !DIDerivedType(tag: DW_TAG_member, name: "mode", scope: !649, file: !18, line: 116, baseType: !27, size: 32, offset: 96)
!656 = !DILocalVariable(name: "id", scope: !640, file: !31, line: 381, type: !5)
!657 = distinct !DIAssignID()
!658 = !DILocation(line: 0, scope: !640)
!659 = !DILocation(line: 380, column: 5, scope: !640)
!660 = !DILocation(line: 383, column: 16, scope: !640, atomGroup: 1, atomRank: 2)
!661 = !DILocation(line: 383, column: 9, scope: !640)
!662 = !DILocation(line: 383, column: 14, scope: !640, atomGroup: 1, atomRank: 1)
!663 = distinct !DIAssignID()
!664 = !DILocation(line: 384, column: 16, scope: !640, atomGroup: 2, atomRank: 2)
!665 = !DILocation(line: 384, column: 14, scope: !640, atomGroup: 2, atomRank: 1)
!666 = distinct !DIAssignID()
!667 = !DILocation(line: 385, column: 9, scope: !640)
!668 = !DILocation(line: 385, column: 14, scope: !640, atomGroup: 3, atomRank: 1)
!669 = distinct !DIAssignID()
!670 = !DILocation(line: 386, column: 9, scope: !640)
!671 = !DILocation(line: 386, column: 14, scope: !640, atomGroup: 4, atomRank: 1)
!672 = distinct !DIAssignID()
!673 = !DILocation(line: 387, column: 5, scope: !640)
!674 = !DILocation(line: 388, column: 10, scope: !640, atomGroup: 5, atomRank: 2)
!675 = !DILocation(line: 389, column: 5, scope: !640)
!676 = !DILocation(line: 389, column: 12, scope: !640)
!677 = !DILocation(line: 389, column: 30, scope: !640, atomGroup: 6, atomRank: 1)
!678 = !DILocation(line: 389, column: 5, scope: !640, atomGroup: 7, atomRank: 1)
!679 = !DILocation(line: 391, column: 1, scope: !640)
!680 = !DILocation(line: 391, column: 1, scope: !640, atomGroup: 8, atomRank: 1)
!681 = !DISubprogram(name: "sceSifSetDma", scope: !31, file: !31, line: 10, type: !682, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!682 = !DISubroutineType(types: !683)
!683 = !{!5, !684, !27}
!684 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !648, size: 64)
!685 = !DISubprogram(name: "sceSifDmaStat", scope: !31, file: !31, line: 11, type: !686, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!686 = !DISubroutineType(types: !687)
!687 = !{!27, !5}
!688 = distinct !DISubprogram(name: "Dma_AddTexFlush", scope: !31, file: !31, line: 394, type: !41, scopeLine: 394, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !689, keyInstructions: true)
!689 = !{!690}
!690 = !DILocalVariable(name: "pkt", scope: !688, file: !31, line: 395, type: !691)
!691 = !DICompositeType(tag: DW_TAG_array_type, baseType: !5, size: 384, elements: !692)
!692 = !{!693}
!693 = !DISubrange(count: 12)
!694 = distinct !DIAssignID()
!695 = !DILocation(line: 0, scope: !688)
!696 = !DILocation(line: 395, column: 5, scope: !688)
!697 = !DILocation(line: 395, column: 9, scope: !688, atomGroup: 1, atomRank: 1)
!698 = distinct !DIAssignID()
!699 = !DILocation(line: 0, scope: !87, inlinedAt: !700)
!700 = distinct !DILocation(line: 401, column: 5, scope: !688)
!701 = !DILocation(line: 56, column: 12, scope: !87, inlinedAt: !700)
!702 = !DILocation(line: 56, column: 5, scope: !87, inlinedAt: !700)
!703 = !DILocation(line: 57, column: 61, scope: !87, inlinedAt: !700)
!704 = !DILocation(line: 57, column: 69, scope: !87, inlinedAt: !700, atomGroup: 1, atomRank: 2)
!705 = !DILocation(line: 57, column: 13, scope: !87, inlinedAt: !700, atomGroup: 1, atomRank: 1)
!706 = !DILocation(line: 402, column: 1, scope: !688)
!707 = !DILocation(line: 402, column: 1, scope: !688, atomGroup: 2, atomRank: 1)
!708 = distinct !DISubprogram(name: "Dma_AddFrame", scope: !31, file: !31, line: 405, type: !709, scopeLine: 405, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !711, keyInstructions: true)
!709 = !DISubroutineType(types: !710)
!710 = !{null, !27, !27, !27}
!711 = !{!712, !713, !714, !715, !716}
!712 = !DILocalVariable(name: "fbp", arg: 1, scope: !708, file: !31, line: 405, type: !27)
!713 = !DILocalVariable(name: "fbw", arg: 2, scope: !708, file: !31, line: 405, type: !27)
!714 = !DILocalVariable(name: "fbmsk", arg: 3, scope: !708, file: !31, line: 405, type: !27)
!715 = !DILocalVariable(name: "frame", scope: !708, file: !31, line: 406, type: !12)
!716 = !DILocalVariable(name: "pkt", scope: !708, file: !31, line: 407, type: !717)
!717 = !DICompositeType(tag: DW_TAG_array_type, baseType: !5, size: 512, elements: !718)
!718 = !{!719}
!719 = !DISubrange(count: 16)
!720 = distinct !DIAssignID()
!721 = !DILocation(line: 0, scope: !708)
!722 = !DILocation(line: 406, column: 18, scope: !708)
!723 = !DILocation(line: 406, column: 32, scope: !708)
!724 = !DILocation(line: 406, column: 43, scope: !708)
!725 = !DILocation(line: 406, column: 29, scope: !708)
!726 = !DILocation(line: 406, column: 72, scope: !708)
!727 = !DILocation(line: 406, column: 85, scope: !708)
!728 = !DILocation(line: 406, column: 69, scope: !708, atomGroup: 1, atomRank: 2)
!729 = !DILocation(line: 407, column: 5, scope: !708)
!730 = !DILocation(line: 407, column: 19, scope: !708, atomGroup: 2, atomRank: 1)
!731 = distinct !DIAssignID()
!732 = !DILocation(line: 407, column: 19, scope: !708)
!733 = distinct !DIAssignID()
!734 = distinct !DIAssignID()
!735 = distinct !DIAssignID()
!736 = distinct !DIAssignID()
!737 = distinct !DIAssignID()
!738 = distinct !DIAssignID()
!739 = distinct !DIAssignID()
!740 = !DILocation(line: 410, column: 9, scope: !708, atomGroup: 2, atomRank: 2)
!741 = distinct !DIAssignID()
!742 = !DILocation(line: 410, column: 22, scope: !708, atomGroup: 2, atomRank: 3)
!743 = !DILocation(line: 410, column: 16, scope: !708, atomGroup: 2, atomRank: 2)
!744 = distinct !DIAssignID()
!745 = distinct !DIAssignID()
!746 = distinct !DIAssignID()
!747 = distinct !DIAssignID()
!748 = distinct !DIAssignID()
!749 = distinct !DIAssignID()
!750 = distinct !DIAssignID()
!751 = !DILocation(line: 0, scope: !87, inlinedAt: !752)
!752 = distinct !DILocation(line: 414, column: 5, scope: !708)
!753 = !DILocation(line: 56, column: 12, scope: !87, inlinedAt: !752)
!754 = !DILocation(line: 56, column: 5, scope: !87, inlinedAt: !752)
!755 = !DILocation(line: 57, column: 61, scope: !87, inlinedAt: !752)
!756 = !DILocation(line: 57, column: 69, scope: !87, inlinedAt: !752, atomGroup: 1, atomRank: 2)
!757 = !DILocation(line: 57, column: 13, scope: !87, inlinedAt: !752, atomGroup: 1, atomRank: 1)
!758 = !DILocation(line: 415, column: 1, scope: !708)
!759 = !DILocation(line: 415, column: 1, scope: !708, atomGroup: 3, atomRank: 1)
!760 = distinct !DISubprogram(name: "Dma_AddClamp", scope: !31, file: !31, line: 418, type: !761, scopeLine: 418, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !763, keyInstructions: true)
!761 = !DISubroutineType(types: !762)
!762 = !{null, !27, !27, !27, !27, !27, !27}
!763 = !{!764, !765, !766, !767, !768, !769, !770, !771}
!764 = !DILocalVariable(name: "wms", arg: 1, scope: !760, file: !31, line: 418, type: !27)
!765 = !DILocalVariable(name: "wmt", arg: 2, scope: !760, file: !31, line: 418, type: !27)
!766 = !DILocalVariable(name: "minu", arg: 3, scope: !760, file: !31, line: 418, type: !27)
!767 = !DILocalVariable(name: "maxu", arg: 4, scope: !760, file: !31, line: 418, type: !27)
!768 = !DILocalVariable(name: "minv", arg: 5, scope: !760, file: !31, line: 418, type: !27)
!769 = !DILocalVariable(name: "maxv", arg: 6, scope: !760, file: !31, line: 418, type: !27)
!770 = !DILocalVariable(name: "clamp", scope: !760, file: !31, line: 419, type: !12)
!771 = !DILocalVariable(name: "pkt", scope: !760, file: !31, line: 420, type: !717)
!772 = distinct !DIAssignID()
!773 = !DILocation(line: 0, scope: !760)
!774 = !DILocation(line: 419, column: 18, scope: !760)
!775 = !DILocation(line: 419, column: 32, scope: !760)
!776 = !DILocation(line: 419, column: 43, scope: !760)
!777 = !DILocation(line: 419, column: 29, scope: !760)
!778 = !DILocation(line: 419, column: 52, scope: !760)
!779 = !DILocation(line: 419, column: 64, scope: !760)
!780 = !DILocation(line: 419, column: 49, scope: !760)
!781 = !DILocation(line: 419, column: 73, scope: !760)
!782 = !DILocation(line: 419, column: 85, scope: !760)
!783 = !DILocation(line: 419, column: 70, scope: !760)
!784 = !DILocation(line: 419, column: 95, scope: !760)
!785 = !DILocation(line: 419, column: 107, scope: !760)
!786 = !DILocation(line: 419, column: 92, scope: !760)
!787 = !DILocation(line: 419, column: 117, scope: !760)
!788 = !DILocation(line: 419, column: 129, scope: !760)
!789 = !DILocation(line: 419, column: 114, scope: !760, atomGroup: 1, atomRank: 2)
!790 = !DILocation(line: 420, column: 5, scope: !760)
!791 = !DILocation(line: 420, column: 19, scope: !760, atomGroup: 2, atomRank: 1)
!792 = distinct !DIAssignID()
!793 = !DILocation(line: 420, column: 19, scope: !760)
!794 = distinct !DIAssignID()
!795 = distinct !DIAssignID()
!796 = distinct !DIAssignID()
!797 = distinct !DIAssignID()
!798 = distinct !DIAssignID()
!799 = distinct !DIAssignID()
!800 = distinct !DIAssignID()
!801 = !DILocation(line: 423, column: 9, scope: !760, atomGroup: 2, atomRank: 2)
!802 = distinct !DIAssignID()
!803 = !DILocation(line: 423, column: 22, scope: !760, atomGroup: 2, atomRank: 3)
!804 = !DILocation(line: 423, column: 16, scope: !760, atomGroup: 2, atomRank: 2)
!805 = distinct !DIAssignID()
!806 = distinct !DIAssignID()
!807 = distinct !DIAssignID()
!808 = distinct !DIAssignID()
!809 = distinct !DIAssignID()
!810 = distinct !DIAssignID()
!811 = distinct !DIAssignID()
!812 = !DILocation(line: 0, scope: !87, inlinedAt: !813)
!813 = distinct !DILocation(line: 427, column: 5, scope: !760)
!814 = !DILocation(line: 56, column: 12, scope: !87, inlinedAt: !813)
!815 = !DILocation(line: 56, column: 5, scope: !87, inlinedAt: !813)
!816 = !DILocation(line: 57, column: 61, scope: !87, inlinedAt: !813)
!817 = !DILocation(line: 57, column: 69, scope: !87, inlinedAt: !813, atomGroup: 1, atomRank: 2)
!818 = !DILocation(line: 57, column: 13, scope: !87, inlinedAt: !813, atomGroup: 1, atomRank: 1)
!819 = !DILocation(line: 428, column: 1, scope: !760)
!820 = !DILocation(line: 428, column: 1, scope: !760, atomGroup: 3, atomRank: 1)
!821 = distinct !DISubprogram(name: "Dma_AddScissor", scope: !31, file: !31, line: 431, type: !822, scopeLine: 431, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !824, keyInstructions: true)
!822 = !DISubroutineType(types: !823)
!823 = !{null, !27, !27, !27, !27}
!824 = !{!825, !826, !827, !828, !829, !830}
!825 = !DILocalVariable(name: "x0", arg: 1, scope: !821, file: !31, line: 431, type: !27)
!826 = !DILocalVariable(name: "x1", arg: 2, scope: !821, file: !31, line: 431, type: !27)
!827 = !DILocalVariable(name: "y0", arg: 3, scope: !821, file: !31, line: 431, type: !27)
!828 = !DILocalVariable(name: "y1", arg: 4, scope: !821, file: !31, line: 431, type: !27)
!829 = !DILocalVariable(name: "scissor", scope: !821, file: !31, line: 432, type: !12)
!830 = !DILocalVariable(name: "pkt", scope: !821, file: !31, line: 433, type: !717)
!831 = distinct !DIAssignID()
!832 = !DILocation(line: 0, scope: !821)
!833 = !DILocation(line: 432, column: 20, scope: !821)
!834 = !DILocation(line: 432, column: 33, scope: !821)
!835 = !DILocation(line: 432, column: 43, scope: !821)
!836 = !DILocation(line: 432, column: 30, scope: !821)
!837 = !DILocation(line: 432, column: 53, scope: !821)
!838 = !DILocation(line: 432, column: 63, scope: !821)
!839 = !DILocation(line: 432, column: 73, scope: !821)
!840 = !DILocation(line: 432, column: 83, scope: !821)
!841 = !DILocation(line: 432, column: 70, scope: !821, atomGroup: 1, atomRank: 2)
!842 = !DILocation(line: 433, column: 5, scope: !821)
!843 = !DILocation(line: 433, column: 19, scope: !821, atomGroup: 2, atomRank: 1)
!844 = distinct !DIAssignID()
!845 = !DILocation(line: 433, column: 19, scope: !821)
!846 = distinct !DIAssignID()
!847 = distinct !DIAssignID()
!848 = distinct !DIAssignID()
!849 = distinct !DIAssignID()
!850 = distinct !DIAssignID()
!851 = distinct !DIAssignID()
!852 = distinct !DIAssignID()
!853 = !DILocation(line: 436, column: 9, scope: !821, atomGroup: 2, atomRank: 2)
!854 = distinct !DIAssignID()
!855 = !DILocation(line: 436, column: 26, scope: !821, atomGroup: 2, atomRank: 3)
!856 = !DILocation(line: 436, column: 18, scope: !821, atomGroup: 2, atomRank: 2)
!857 = distinct !DIAssignID()
!858 = distinct !DIAssignID()
!859 = distinct !DIAssignID()
!860 = distinct !DIAssignID()
!861 = distinct !DIAssignID()
!862 = distinct !DIAssignID()
!863 = distinct !DIAssignID()
!864 = !DILocation(line: 0, scope: !87, inlinedAt: !865)
!865 = distinct !DILocation(line: 440, column: 5, scope: !821)
!866 = !DILocation(line: 56, column: 12, scope: !87, inlinedAt: !865)
!867 = !DILocation(line: 56, column: 5, scope: !87, inlinedAt: !865)
!868 = !DILocation(line: 57, column: 61, scope: !87, inlinedAt: !865)
!869 = !DILocation(line: 57, column: 69, scope: !87, inlinedAt: !865, atomGroup: 1, atomRank: 2)
!870 = !DILocation(line: 57, column: 13, scope: !87, inlinedAt: !865, atomGroup: 1, atomRank: 1)
!871 = !DILocation(line: 441, column: 1, scope: !821)
!872 = !DILocation(line: 441, column: 1, scope: !821, atomGroup: 3, atomRank: 1)
!873 = distinct !DISubprogram(name: "Dma_AddXyOffset", scope: !31, file: !31, line: 444, type: !874, scopeLine: 444, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !876, keyInstructions: true)
!874 = !DISubroutineType(types: !875)
!875 = !{null, !27, !27}
!876 = !{!877, !878, !879}
!877 = !DILocalVariable(name: "x", arg: 1, scope: !873, file: !31, line: 444, type: !27)
!878 = !DILocalVariable(name: "y", arg: 2, scope: !873, file: !31, line: 444, type: !27)
!879 = !DILocalVariable(name: "pkt", scope: !873, file: !31, line: 445, type: !717)
!880 = distinct !DIAssignID()
!881 = !DILocation(line: 0, scope: !873)
!882 = !DILocation(line: 445, column: 5, scope: !873)
!883 = !DILocation(line: 445, column: 19, scope: !873, atomGroup: 1, atomRank: 1)
!884 = distinct !DIAssignID()
!885 = !DILocation(line: 445, column: 19, scope: !873)
!886 = distinct !DIAssignID()
!887 = distinct !DIAssignID()
!888 = distinct !DIAssignID()
!889 = distinct !DIAssignID()
!890 = distinct !DIAssignID()
!891 = distinct !DIAssignID()
!892 = distinct !DIAssignID()
!893 = !DILocation(line: 448, column: 18, scope: !873)
!894 = !DILocation(line: 448, column: 10, scope: !873)
!895 = !DILocation(line: 448, column: 35, scope: !873)
!896 = !DILocation(line: 448, column: 27, scope: !873)
!897 = !DILocation(line: 448, column: 41, scope: !873)
!898 = !DILocation(line: 448, column: 24, scope: !873, atomGroup: 1, atomRank: 3)
!899 = distinct !DIAssignID()
!900 = !DILocation(line: 448, column: 90, scope: !873, atomGroup: 1, atomRank: 3)
!901 = !DILocation(line: 448, column: 50, scope: !873, atomGroup: 1, atomRank: 2)
!902 = distinct !DIAssignID()
!903 = distinct !DIAssignID()
!904 = distinct !DIAssignID()
!905 = distinct !DIAssignID()
!906 = distinct !DIAssignID()
!907 = distinct !DIAssignID()
!908 = distinct !DIAssignID()
!909 = !DILocation(line: 0, scope: !87, inlinedAt: !910)
!910 = distinct !DILocation(line: 452, column: 5, scope: !873)
!911 = !DILocation(line: 56, column: 12, scope: !87, inlinedAt: !910)
!912 = !DILocation(line: 56, column: 5, scope: !87, inlinedAt: !910)
!913 = !DILocation(line: 57, column: 61, scope: !87, inlinedAt: !910)
!914 = !DILocation(line: 57, column: 69, scope: !87, inlinedAt: !910, atomGroup: 1, atomRank: 2)
!915 = !DILocation(line: 57, column: 13, scope: !87, inlinedAt: !910, atomGroup: 1, atomRank: 1)
!916 = !DILocation(line: 453, column: 1, scope: !873)
!917 = !DILocation(line: 453, column: 1, scope: !873, atomGroup: 2, atomRank: 1)
!918 = distinct !DISubprogram(name: "Dma_AddZbuf", scope: !31, file: !31, line: 456, type: !874, scopeLine: 456, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !919, keyInstructions: true)
!919 = !{!920, !921, !922}
!920 = !DILocalVariable(name: "zbp", arg: 1, scope: !918, file: !31, line: 456, type: !27)
!921 = !DILocalVariable(name: "zmsk", arg: 2, scope: !918, file: !31, line: 456, type: !27)
!922 = !DILocalVariable(name: "pkt", scope: !918, file: !31, line: 457, type: !691)
!923 = distinct !DIAssignID()
!924 = !DILocation(line: 0, scope: !918)
!925 = !DILocation(line: 457, column: 5, scope: !918)
!926 = !DILocation(line: 457, column: 19, scope: !918, atomGroup: 1, atomRank: 1)
!927 = distinct !DIAssignID()
!928 = !DILocation(line: 457, column: 19, scope: !918)
!929 = distinct !DIAssignID()
!930 = distinct !DIAssignID()
!931 = distinct !DIAssignID()
!932 = distinct !DIAssignID()
!933 = distinct !DIAssignID()
!934 = distinct !DIAssignID()
!935 = distinct !DIAssignID()
!936 = !DILocation(line: 460, column: 21, scope: !918)
!937 = !DILocation(line: 460, column: 46, scope: !918)
!938 = !DILocation(line: 460, column: 58, scope: !918)
!939 = !DILocation(line: 460, column: 43, scope: !918, atomGroup: 1, atomRank: 3)
!940 = distinct !DIAssignID()
!941 = !DILocation(line: 460, column: 124, scope: !918, atomGroup: 1, atomRank: 3)
!942 = !DILocation(line: 460, column: 67, scope: !918, atomGroup: 1, atomRank: 2)
!943 = distinct !DIAssignID()
!944 = distinct !DIAssignID()
!945 = distinct !DIAssignID()
!946 = !DILocation(line: 0, scope: !87, inlinedAt: !947)
!947 = distinct !DILocation(line: 463, column: 5, scope: !918)
!948 = !DILocation(line: 56, column: 12, scope: !87, inlinedAt: !947)
!949 = !DILocation(line: 56, column: 5, scope: !87, inlinedAt: !947)
!950 = !DILocation(line: 57, column: 61, scope: !87, inlinedAt: !947)
!951 = !DILocation(line: 57, column: 69, scope: !87, inlinedAt: !947, atomGroup: 1, atomRank: 2)
!952 = !DILocation(line: 57, column: 13, scope: !87, inlinedAt: !947, atomGroup: 1, atomRank: 1)
!953 = !DILocation(line: 464, column: 1, scope: !918)
!954 = !DILocation(line: 464, column: 1, scope: !918, atomGroup: 2, atomRank: 1)
!955 = distinct !DISubprogram(name: "Dma_AddTex0", scope: !31, file: !31, line: 467, type: !956, scopeLine: 467, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !958, keyInstructions: true)
!956 = !DISubroutineType(types: !957)
!957 = !{null, !12}
!958 = !{!959, !960}
!959 = !DILocalVariable(name: "tex0", arg: 1, scope: !955, file: !31, line: 467, type: !12)
!960 = !DILocalVariable(name: "pkt", scope: !955, file: !31, line: 468, type: !691)
!961 = distinct !DIAssignID()
!962 = !DILocation(line: 0, scope: !955)
!963 = !DILocation(line: 468, column: 5, scope: !955)
!964 = !DILocation(line: 468, column: 19, scope: !955, atomGroup: 1, atomRank: 1)
!965 = distinct !DIAssignID()
!966 = !DILocation(line: 468, column: 19, scope: !955)
!967 = distinct !DIAssignID()
!968 = distinct !DIAssignID()
!969 = distinct !DIAssignID()
!970 = distinct !DIAssignID()
!971 = distinct !DIAssignID()
!972 = distinct !DIAssignID()
!973 = distinct !DIAssignID()
!974 = distinct !DIAssignID()
!975 = distinct !DIAssignID()
!976 = distinct !DIAssignID()
!977 = !DILocation(line: 0, scope: !87, inlinedAt: !978)
!978 = distinct !DILocation(line: 474, column: 5, scope: !955)
!979 = !DILocation(line: 56, column: 12, scope: !87, inlinedAt: !978)
!980 = !DILocation(line: 56, column: 5, scope: !87, inlinedAt: !978)
!981 = !DILocation(line: 57, column: 61, scope: !87, inlinedAt: !978)
!982 = !DILocation(line: 57, column: 69, scope: !87, inlinedAt: !978, atomGroup: 1, atomRank: 2)
!983 = !DILocation(line: 57, column: 13, scope: !87, inlinedAt: !978, atomGroup: 1, atomRank: 1)
!984 = !DILocation(line: 475, column: 1, scope: !955)
!985 = !DILocation(line: 475, column: 1, scope: !955, atomGroup: 2, atomRank: 1)
!986 = distinct !DISubprogram(name: "Dma_AddTex1", scope: !31, file: !31, line: 478, type: !956, scopeLine: 478, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !987, keyInstructions: true)
!987 = !{!988, !989}
!988 = !DILocalVariable(name: "tex1", arg: 1, scope: !986, file: !31, line: 478, type: !12)
!989 = !DILocalVariable(name: "pkt", scope: !986, file: !31, line: 479, type: !691)
!990 = distinct !DIAssignID()
!991 = !DILocation(line: 0, scope: !986)
!992 = !DILocation(line: 479, column: 5, scope: !986)
!993 = !DILocation(line: 479, column: 19, scope: !986, atomGroup: 1, atomRank: 1)
!994 = distinct !DIAssignID()
!995 = !DILocation(line: 479, column: 19, scope: !986)
!996 = distinct !DIAssignID()
!997 = distinct !DIAssignID()
!998 = distinct !DIAssignID()
!999 = distinct !DIAssignID()
!1000 = distinct !DIAssignID()
!1001 = distinct !DIAssignID()
!1002 = distinct !DIAssignID()
!1003 = distinct !DIAssignID()
!1004 = distinct !DIAssignID()
!1005 = distinct !DIAssignID()
!1006 = !DILocation(line: 0, scope: !87, inlinedAt: !1007)
!1007 = distinct !DILocation(line: 485, column: 5, scope: !986)
!1008 = !DILocation(line: 56, column: 12, scope: !87, inlinedAt: !1007)
!1009 = !DILocation(line: 56, column: 5, scope: !87, inlinedAt: !1007)
!1010 = !DILocation(line: 57, column: 61, scope: !87, inlinedAt: !1007)
!1011 = !DILocation(line: 57, column: 69, scope: !87, inlinedAt: !1007, atomGroup: 1, atomRank: 2)
!1012 = !DILocation(line: 57, column: 13, scope: !87, inlinedAt: !1007, atomGroup: 1, atomRank: 1)
!1013 = !DILocation(line: 486, column: 1, scope: !986)
!1014 = !DILocation(line: 486, column: 1, scope: !986, atomGroup: 2, atomRank: 1)
!1015 = distinct !DISubprogram(name: "Dma_AddFba", scope: !31, file: !31, line: 489, type: !315, scopeLine: 489, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1016, keyInstructions: true)
!1016 = !{!1017, !1018}
!1017 = !DILocalVariable(name: "fba", arg: 1, scope: !1015, file: !31, line: 489, type: !27)
!1018 = !DILocalVariable(name: "pkt", scope: !1015, file: !31, line: 490, type: !691)
!1019 = distinct !DIAssignID()
!1020 = !DILocation(line: 0, scope: !1015)
!1021 = !DILocation(line: 490, column: 5, scope: !1015)
!1022 = !DILocation(line: 490, column: 19, scope: !1015, atomGroup: 1, atomRank: 1)
!1023 = distinct !DIAssignID()
!1024 = !DILocation(line: 490, column: 19, scope: !1015)
!1025 = distinct !DIAssignID()
!1026 = distinct !DIAssignID()
!1027 = distinct !DIAssignID()
!1028 = distinct !DIAssignID()
!1029 = distinct !DIAssignID()
!1030 = distinct !DIAssignID()
!1031 = distinct !DIAssignID()
!1032 = distinct !DIAssignID()
!1033 = !DILocation(line: 493, column: 28, scope: !1015, atomGroup: 1, atomRank: 3)
!1034 = distinct !DIAssignID()
!1035 = distinct !DIAssignID()
!1036 = distinct !DIAssignID()
!1037 = !DILocation(line: 0, scope: !87, inlinedAt: !1038)
!1038 = distinct !DILocation(line: 496, column: 5, scope: !1015)
!1039 = !DILocation(line: 56, column: 12, scope: !87, inlinedAt: !1038)
!1040 = !DILocation(line: 56, column: 5, scope: !87, inlinedAt: !1038)
!1041 = !DILocation(line: 57, column: 61, scope: !87, inlinedAt: !1038)
!1042 = !DILocation(line: 57, column: 69, scope: !87, inlinedAt: !1038, atomGroup: 1, atomRank: 2)
!1043 = !DILocation(line: 57, column: 13, scope: !87, inlinedAt: !1038, atomGroup: 1, atomRank: 1)
!1044 = !DILocation(line: 497, column: 1, scope: !1015)
!1045 = !DILocation(line: 497, column: 1, scope: !1015, atomGroup: 2, atomRank: 1)
!1046 = distinct !DISubprogram(name: "Dma_AddColClamp", scope: !31, file: !31, line: 500, type: !956, scopeLine: 500, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1047, keyInstructions: true)
!1047 = !{!1048, !1049}
!1048 = !DILocalVariable(name: "clamp", arg: 1, scope: !1046, file: !31, line: 500, type: !12)
!1049 = !DILocalVariable(name: "pkt", scope: !1046, file: !31, line: 501, type: !691)
!1050 = distinct !DIAssignID()
!1051 = !DILocation(line: 0, scope: !1046)
!1052 = !DILocation(line: 501, column: 5, scope: !1046)
!1053 = !DILocation(line: 501, column: 19, scope: !1046, atomGroup: 1, atomRank: 1)
!1054 = distinct !DIAssignID()
!1055 = !DILocation(line: 501, column: 19, scope: !1046)
!1056 = distinct !DIAssignID()
!1057 = distinct !DIAssignID()
!1058 = distinct !DIAssignID()
!1059 = distinct !DIAssignID()
!1060 = distinct !DIAssignID()
!1061 = distinct !DIAssignID()
!1062 = distinct !DIAssignID()
!1063 = distinct !DIAssignID()
!1064 = distinct !DIAssignID()
!1065 = distinct !DIAssignID()
!1066 = !DILocation(line: 0, scope: !87, inlinedAt: !1067)
!1067 = distinct !DILocation(line: 507, column: 5, scope: !1046)
!1068 = !DILocation(line: 56, column: 12, scope: !87, inlinedAt: !1067)
!1069 = !DILocation(line: 56, column: 5, scope: !87, inlinedAt: !1067)
!1070 = !DILocation(line: 57, column: 61, scope: !87, inlinedAt: !1067)
!1071 = !DILocation(line: 57, column: 69, scope: !87, inlinedAt: !1067, atomGroup: 1, atomRank: 2)
!1072 = !DILocation(line: 57, column: 13, scope: !87, inlinedAt: !1067, atomGroup: 1, atomRank: 1)
!1073 = !DILocation(line: 508, column: 1, scope: !1046)
!1074 = !DILocation(line: 508, column: 1, scope: !1046, atomGroup: 2, atomRank: 1)
!1075 = distinct !DISubprogram(name: "Dma_AddAlpha", scope: !31, file: !31, line: 511, type: !956, scopeLine: 511, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1076, keyInstructions: true)
!1076 = !{!1077, !1078}
!1077 = !DILocalVariable(name: "alpha", arg: 1, scope: !1075, file: !31, line: 511, type: !12)
!1078 = !DILocalVariable(name: "pkt", scope: !1075, file: !31, line: 512, type: !691)
!1079 = distinct !DIAssignID()
!1080 = !DILocation(line: 0, scope: !1075)
!1081 = !DILocation(line: 512, column: 5, scope: !1075)
!1082 = !DILocation(line: 512, column: 9, scope: !1075, atomGroup: 1, atomRank: 1)
!1083 = distinct !DIAssignID()
!1084 = distinct !DIAssignID()
!1085 = !DILocation(line: 512, column: 9, scope: !1075)
!1086 = distinct !DIAssignID()
!1087 = distinct !DIAssignID()
!1088 = distinct !DIAssignID()
!1089 = distinct !DIAssignID()
!1090 = distinct !DIAssignID()
!1091 = !DILocation(line: 518, column: 5, scope: !1075)
!1092 = distinct !DIAssignID()
!1093 = !DILocation(line: 0, scope: !87, inlinedAt: !1094)
!1094 = distinct !DILocation(line: 520, column: 5, scope: !1075)
!1095 = !DILocation(line: 56, column: 12, scope: !87, inlinedAt: !1094)
!1096 = !DILocation(line: 56, column: 5, scope: !87, inlinedAt: !1094)
!1097 = !DILocation(line: 57, column: 61, scope: !87, inlinedAt: !1094)
!1098 = !DILocation(line: 57, column: 69, scope: !87, inlinedAt: !1094, atomGroup: 1, atomRank: 2)
!1099 = !DILocation(line: 57, column: 13, scope: !87, inlinedAt: !1094, atomGroup: 1, atomRank: 1)
!1100 = !DILocation(line: 521, column: 1, scope: !1075)
!1101 = !DILocation(line: 521, column: 1, scope: !1075, atomGroup: 4, atomRank: 1)
!1102 = distinct !DISubprogram(name: "Dma_Stub101870", scope: !31, file: !31, line: 524, type: !355, scopeLine: 524, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!1103 = !DILocation(line: 525, column: 5, scope: !1102, atomGroup: 1, atomRank: 1)
!1104 = distinct !DISubprogram(name: "Dma_AddFillRect", scope: !31, file: !31, line: 529, type: !1105, scopeLine: 529, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1107, keyInstructions: true)
!1105 = !DISubroutineType(types: !1106)
!1106 = !{null, !27, !27, !27, !27, !5}
!1107 = !{!1108, !1109, !1110, !1111, !1112, !1113, !1114, !1115, !1116}
!1108 = !DILocalVariable(name: "x", arg: 1, scope: !1104, file: !31, line: 529, type: !27)
!1109 = !DILocalVariable(name: "y", arg: 2, scope: !1104, file: !31, line: 529, type: !27)
!1110 = !DILocalVariable(name: "w", arg: 3, scope: !1104, file: !31, line: 529, type: !27)
!1111 = !DILocalVariable(name: "h", arg: 4, scope: !1104, file: !31, line: 529, type: !27)
!1112 = !DILocalVariable(name: "rgba", arg: 5, scope: !1104, file: !31, line: 529, type: !5)
!1113 = !DILocalVariable(name: "n", scope: !1104, file: !31, line: 530, type: !27)
!1114 = !DILocalVariable(name: "p", scope: !1104, file: !31, line: 531, type: !14)
!1115 = !DILocalVariable(name: "tag", scope: !1104, file: !31, line: 532, type: !14)
!1116 = !DILocalVariable(name: "i", scope: !1104, file: !31, line: 533, type: !27)
!1117 = !DILocation(line: 0, scope: !1104)
!1118 = !DILocation(line: 530, column: 15, scope: !1104, atomGroup: 1, atomRank: 2)
!1119 = !DILocation(line: 128, column: 57, scope: !269, inlinedAt: !1120, atomGroup: 1, atomRank: 2)
!1120 = distinct !DILocation(line: 531, column: 30, scope: !1104)
!1121 = !DILocation(line: 0, scope: !269, inlinedAt: !1120)
!1122 = !DILocation(line: 131, column: 13, scope: !269, inlinedAt: !1120, atomGroup: 2, atomRank: 1)
!1123 = !DILocation(line: 132, column: 10, scope: !269, inlinedAt: !1120)
!1124 = !DILocation(line: 132, column: 13, scope: !269, inlinedAt: !1120, atomGroup: 3, atomRank: 1)
!1125 = !DILocation(line: 136, column: 40, scope: !269, inlinedAt: !1120, atomGroup: 5, atomRank: 3)
!1126 = !DILocation(line: 535, column: 10, scope: !1104, atomGroup: 3, atomRank: 1)
!1127 = !DILocation(line: 536, column: 5, scope: !1104)
!1128 = !DILocation(line: 536, column: 10, scope: !1104, atomGroup: 4, atomRank: 1)
!1129 = !DILocation(line: 537, column: 7, scope: !1104, atomGroup: 5, atomRank: 2)
!1130 = !DILocation(line: 538, column: 10, scope: !1104, atomGroup: 6, atomRank: 1)
!1131 = !DILocation(line: 539, column: 5, scope: !1104)
!1132 = !DILocation(line: 539, column: 10, scope: !1104, atomGroup: 7, atomRank: 1)
!1133 = !DILocation(line: 540, column: 7, scope: !1104, atomGroup: 8, atomRank: 2)
!1134 = !DILocation(line: 541, column: 10, scope: !1104, atomGroup: 9, atomRank: 1)
!1135 = !DILocation(line: 542, column: 5, scope: !1104)
!1136 = !DILocation(line: 542, column: 10, scope: !1104, atomGroup: 10, atomRank: 1)
!1137 = !DILocation(line: 543, column: 7, scope: !1104, atomGroup: 11, atomRank: 2)
!1138 = !DILocation(line: 544, column: 10, scope: !1104, atomGroup: 12, atomRank: 1)
!1139 = !DILocation(line: 545, column: 5, scope: !1104)
!1140 = !DILocation(line: 545, column: 10, scope: !1104, atomGroup: 13, atomRank: 1)
!1141 = !DILocation(line: 546, column: 7, scope: !1104, atomGroup: 14, atomRank: 2)
!1142 = !DILocation(line: 547, column: 10, scope: !1104, atomGroup: 15, atomRank: 1)
!1143 = !DILocation(line: 548, column: 5, scope: !1104)
!1144 = !DILocation(line: 548, column: 10, scope: !1104, atomGroup: 16, atomRank: 1)
!1145 = !DILocation(line: 549, column: 7, scope: !1104, atomGroup: 17, atomRank: 2)
!1146 = !DILocation(line: 550, column: 12, scope: !1104)
!1147 = !DILocation(line: 550, column: 22, scope: !1104, atomGroup: 18, atomRank: 2)
!1148 = !DILocation(line: 550, column: 10, scope: !1104, atomGroup: 18, atomRank: 1)
!1149 = !DILocation(line: 551, column: 5, scope: !1104)
!1150 = !DILocation(line: 551, column: 10, scope: !1104, atomGroup: 19, atomRank: 1)
!1151 = !DILocation(line: 554, column: 7, scope: !1104, atomGroup: 22, atomRank: 2)
!1152 = !DILocation(line: 555, column: 19, scope: !1153, atomGroup: 44, atomRank: 1)
!1153 = distinct !DILexicalBlock(scope: !1104, file: !31, line: 555, column: 5)
!1154 = !DILocation(line: 555, column: 5, scope: !1104, atomGroup: 45, atomRank: 1)
!1155 = !DILocation(line: 555, column: 19, scope: !1153, atomGroup: 24, atomRank: 1)
!1156 = !DILocation(line: 555, column: 5, scope: !1104)
!1157 = !DILocation(line: 556, column: 37, scope: !1158)
!1158 = distinct !DILexicalBlock(scope: !1153, file: !31, line: 555, column: 29)
!1159 = !DILocation(line: 556, column: 32, scope: !1158)
!1160 = !DILocation(line: 556, column: 17, scope: !1158)
!1161 = !DILocation(line: 556, column: 49, scope: !1158)
!1162 = !DILocation(line: 556, column: 14, scope: !1158, atomGroup: 26, atomRank: 1)
!1163 = !DILocation(line: 557, column: 17, scope: !1158)
!1164 = !DILocation(line: 557, column: 56, scope: !1158)
!1165 = !DILocation(line: 557, column: 9, scope: !1158)
!1166 = !DILocation(line: 557, column: 14, scope: !1158, atomGroup: 27, atomRank: 1)
!1167 = !DILocation(line: 558, column: 11, scope: !1158, atomGroup: 28, atomRank: 2)
!1168 = !DILocation(line: 556, column: 14, scope: !1158, atomGroup: 56, atomRank: 1)
!1169 = !DILocation(line: 557, column: 14, scope: !1158, atomGroup: 57, atomRank: 1)
!1170 = !DILocation(line: 558, column: 11, scope: !1158, atomGroup: 58, atomRank: 2)
!1171 = !DILocation(line: 555, column: 25, scope: !1153, atomGroup: 59, atomRank: 2)
!1172 = !DILocation(line: 555, column: 5, scope: !1104, atomGroup: 61, atomRank: 1)
!1173 = distinct !{!1173, !1156, !1174}
!1174 = !DILocation(line: 559, column: 5, scope: !1104)
!1175 = !DILocation(line: 555, column: 5, scope: !1104, atomGroup: 25, atomRank: 1)
!1176 = !DILocation(line: 556, column: 14, scope: !1158, atomGroup: 50, atomRank: 1)
!1177 = !DILocation(line: 557, column: 14, scope: !1158, atomGroup: 51, atomRank: 1)
!1178 = !DILocation(line: 558, column: 11, scope: !1158, atomGroup: 52, atomRank: 2)
!1179 = !DILocation(line: 552, column: 7, scope: !1104, atomGroup: 20, atomRank: 2)
!1180 = !DILocation(line: 560, column: 24, scope: !1104)
!1181 = !DILocation(line: 560, column: 62, scope: !1104, atomGroup: 31, atomRank: 2)
!1182 = !DILocation(line: 560, column: 12, scope: !1104, atomGroup: 31, atomRank: 1)
!1183 = !DILocation(line: 561, column: 5, scope: !1104)
!1184 = !DILocation(line: 561, column: 12, scope: !1104, atomGroup: 32, atomRank: 1)
!1185 = !DILocation(line: 0, scope: !283, inlinedAt: !1186)
!1186 = distinct !DILocation(line: 562, column: 5, scope: !1104)
!1187 = !DILocation(line: 141, column: 32, scope: !283, inlinedAt: !1186, atomGroup: 1, atomRank: 2)
!1188 = !DILocation(line: 144, column: 43, scope: !293, inlinedAt: !1186)
!1189 = !DILocation(line: 144, column: 36, scope: !293, inlinedAt: !1186, atomGroup: 2, atomRank: 2)
!1190 = !DILocation(line: 144, column: 36, scope: !293, inlinedAt: !1186, atomGroup: 2, atomRank: 1)
!1191 = !DILocation(line: 145, column: 43, scope: !298, inlinedAt: !1186)
!1192 = !DILocation(line: 145, column: 72, scope: !298, inlinedAt: !1186)
!1193 = !DILocation(line: 145, column: 15, scope: !298, inlinedAt: !1186, atomGroup: 3, atomRank: 2)
!1194 = !DILocation(line: 146, column: 29, scope: !298, inlinedAt: !1186, atomGroup: 4, atomRank: 2)
!1195 = !DILocation(line: 146, column: 16, scope: !298, inlinedAt: !1186, atomGroup: 4, atomRank: 1)
!1196 = !DILocation(line: 147, column: 9, scope: !298, inlinedAt: !1186)
!1197 = !DILocation(line: 147, column: 16, scope: !298, inlinedAt: !1186, atomGroup: 5, atomRank: 1)
!1198 = !DILocation(line: 148, column: 9, scope: !298, inlinedAt: !1186)
!1199 = !DILocation(line: 148, column: 16, scope: !298, inlinedAt: !1186, atomGroup: 6, atomRank: 1)
!1200 = !DILocation(line: 149, column: 29, scope: !298, inlinedAt: !1186, atomGroup: 7, atomRank: 2)
!1201 = !DILocation(line: 149, column: 9, scope: !298, inlinedAt: !1186)
!1202 = !DILocation(line: 149, column: 16, scope: !298, inlinedAt: !1186, atomGroup: 7, atomRank: 1)
!1203 = !DILocation(line: 150, column: 9, scope: !298, inlinedAt: !1186)
!1204 = !DILocation(line: 151, column: 17, scope: !298, inlinedAt: !1186, atomGroup: 8, atomRank: 1)
!1205 = !DILocation(line: 152, column: 5, scope: !298, inlinedAt: !1186)
!1206 = !DILocation(line: 563, column: 1, scope: !1104, atomGroup: 33, atomRank: 1)
!1207 = distinct !DISubprogram(name: "Dma_PutTexStrips", scope: !31, file: !31, line: 567, type: !1208, scopeLine: 568, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1224, keyInstructions: true)
!1208 = !DISubroutineType(types: !1209)
!1209 = !{null, !1210, !27, !27, !27, !27, !27, !27, !27, !27, !27, !27, !27, !27, !5, !27}
!1210 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1211, size: 64)
!1211 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1212, size: 32)
!1212 = !DIDerivedType(tag: DW_TAG_typedef, name: "GsQword", file: !18, line: 109, baseType: !1213)
!1213 = distinct !DICompositeType(tag: DW_TAG_union_type, name: "GsQword", file: !18, line: 105, size: 128, elements: !1214)
!1214 = !{!1215, !1216, !1220}
!1215 = !DIDerivedType(tag: DW_TAG_member, name: "q", scope: !1213, file: !18, line: 106, baseType: !17, size: 128, align: 128)
!1216 = !DIDerivedType(tag: DW_TAG_member, name: "d", scope: !1213, file: !18, line: 107, baseType: !1217, size: 128)
!1217 = !DICompositeType(tag: DW_TAG_array_type, baseType: !12, size: 128, elements: !1218)
!1218 = !{!1219}
!1219 = !DISubrange(count: 2)
!1220 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !1213, file: !18, line: 108, baseType: !1221, size: 128)
!1221 = !DICompositeType(tag: DW_TAG_array_type, baseType: !5, size: 128, elements: !1222)
!1222 = !{!1223}
!1223 = !DISubrange(count: 4)
!1224 = !{!1225, !1226, !1227, !1228, !1229, !1230, !1231, !1232, !1233, !1234, !1235, !1236, !1237, !1238, !1239, !1240, !1241, !1242, !1243, !1244, !1247}
!1225 = !DILocalVariable(name: "pp", arg: 1, scope: !1207, file: !31, line: 567, type: !1210)
!1226 = !DILocalVariable(name: "x0", arg: 2, scope: !1207, file: !31, line: 567, type: !27)
!1227 = !DILocalVariable(name: "y0", arg: 3, scope: !1207, file: !31, line: 567, type: !27)
!1228 = !DILocalVariable(name: "x1", arg: 4, scope: !1207, file: !31, line: 567, type: !27)
!1229 = !DILocalVariable(name: "y1", arg: 5, scope: !1207, file: !31, line: 567, type: !27)
!1230 = !DILocalVariable(name: "xFrac", arg: 6, scope: !1207, file: !31, line: 567, type: !27)
!1231 = !DILocalVariable(name: "yFrac", arg: 7, scope: !1207, file: !31, line: 567, type: !27)
!1232 = !DILocalVariable(name: "u0", arg: 8, scope: !1207, file: !31, line: 567, type: !27)
!1233 = !DILocalVariable(name: "v0", arg: 9, scope: !1207, file: !31, line: 567, type: !27)
!1234 = !DILocalVariable(name: "u1", arg: 10, scope: !1207, file: !31, line: 567, type: !27)
!1235 = !DILocalVariable(name: "v1", arg: 11, scope: !1207, file: !31, line: 567, type: !27)
!1236 = !DILocalVariable(name: "uFrac", arg: 12, scope: !1207, file: !31, line: 568, type: !27)
!1237 = !DILocalVariable(name: "vFrac", arg: 13, scope: !1207, file: !31, line: 568, type: !27)
!1238 = !DILocalVariable(name: "rgba", arg: 14, scope: !1207, file: !31, line: 568, type: !5)
!1239 = !DILocalVariable(name: "blend", arg: 15, scope: !1207, file: !31, line: 568, type: !27)
!1240 = !DILocalVariable(name: "step", scope: !1207, file: !31, line: 569, type: !27)
!1241 = !DILocalVariable(name: "n", scope: !1207, file: !31, line: 570, type: !27)
!1242 = !DILocalVariable(name: "w", scope: !1207, file: !31, line: 571, type: !27)
!1243 = !DILocalVariable(name: "i", scope: !1207, file: !31, line: 572, type: !27)
!1244 = !DILocalVariable(name: "dx", scope: !1245, file: !31, line: 587, type: !27)
!1245 = distinct !DILexicalBlock(scope: !1246, file: !31, line: 586, column: 21)
!1246 = distinct !DILexicalBlock(scope: !1207, file: !31, line: 586, column: 9)
!1247 = !DILocalVariable(name: "dx", scope: !1248, file: !31, line: 598, type: !25)
!1248 = distinct !DILexicalBlock(scope: !1246, file: !31, line: 597, column: 12)
!1249 = !DILocation(line: 0, scope: !1207)
!1250 = !DILocation(line: 570, column: 17, scope: !1207)
!1251 = !DILocation(line: 570, column: 23, scope: !1207, atomGroup: 2, atomRank: 2)
!1252 = !DILocation(line: 571, column: 16, scope: !1207, atomGroup: 3, atomRank: 2)
!1253 = !DILocation(line: 574, column: 6, scope: !1207)
!1254 = !DILocation(line: 574, column: 17, scope: !1207, atomGroup: 4, atomRank: 1)
!1255 = !DILocation(line: 575, column: 6, scope: !1207)
!1256 = !DILocation(line: 575, column: 5, scope: !1207)
!1257 = !DILocation(line: 575, column: 17, scope: !1207, atomGroup: 5, atomRank: 1)
!1258 = !DILocation(line: 576, column: 10, scope: !1207)
!1259 = !DILocation(line: 576, column: 10, scope: !1207, atomGroup: 6, atomRank: 2)
!1260 = !DILocation(line: 576, column: 10, scope: !1207, atomGroup: 6, atomRank: 1)
!1261 = !DILocation(line: 577, column: 19, scope: !1207)
!1262 = !DILocation(line: 577, column: 19, scope: !1207, atomGroup: 7, atomRank: 3)
!1263 = !DILocation(line: 577, column: 17, scope: !1207, atomGroup: 7, atomRank: 1)
!1264 = !DILocation(line: 578, column: 6, scope: !1207)
!1265 = !DILocation(line: 578, column: 5, scope: !1207)
!1266 = !DILocation(line: 578, column: 17, scope: !1207, atomGroup: 8, atomRank: 1)
!1267 = !DILocation(line: 579, column: 10, scope: !1207)
!1268 = !DILocation(line: 579, column: 10, scope: !1207, atomGroup: 9, atomRank: 2)
!1269 = !DILocation(line: 579, column: 10, scope: !1207, atomGroup: 9, atomRank: 1)
!1270 = !DILocation(line: 580, column: 19, scope: !1207)
!1271 = !DILocation(line: 580, column: 29, scope: !1207, atomGroup: 10, atomRank: 2)
!1272 = !DILocation(line: 580, column: 17, scope: !1207, atomGroup: 10, atomRank: 1)
!1273 = !DILocation(line: 581, column: 6, scope: !1207)
!1274 = !DILocation(line: 581, column: 5, scope: !1207)
!1275 = !DILocation(line: 581, column: 17, scope: !1207, atomGroup: 11, atomRank: 1)
!1276 = !DILocation(line: 582, column: 10, scope: !1207)
!1277 = !DILocation(line: 582, column: 10, scope: !1207, atomGroup: 12, atomRank: 2)
!1278 = !DILocation(line: 582, column: 10, scope: !1207, atomGroup: 12, atomRank: 1)
!1279 = !DILocation(line: 583, column: 29, scope: !1207)
!1280 = !DILocation(line: 583, column: 67, scope: !1207, atomGroup: 13, atomRank: 2)
!1281 = !DILocation(line: 583, column: 17, scope: !1207, atomGroup: 13, atomRank: 1)
!1282 = !DILocation(line: 584, column: 6, scope: !1207)
!1283 = !DILocation(line: 584, column: 5, scope: !1207)
!1284 = !DILocation(line: 584, column: 17, scope: !1207, atomGroup: 14, atomRank: 1)
!1285 = !DILocation(line: 585, column: 10, scope: !1207)
!1286 = !DILocation(line: 585, column: 10, scope: !1207, atomGroup: 15, atomRank: 2)
!1287 = !DILocation(line: 585, column: 10, scope: !1207, atomGroup: 15, atomRank: 1)
!1288 = !DILocation(line: 586, column: 11, scope: !1246)
!1289 = !DILocation(line: 587, column: 20, scope: !1245, atomGroup: 17, atomRank: 2)
!1290 = !DILocation(line: 586, column: 15, scope: !1246, atomGroup: 16, atomRank: 2)
!1291 = !DILocation(line: 586, column: 15, scope: !1246, atomGroup: 16, atomRank: 1)
!1292 = !DILocation(line: 0, scope: !1245)
!1293 = !DILocation(line: 589, column: 23, scope: !1294, atomGroup: 48, atomRank: 1)
!1294 = distinct !DILexicalBlock(scope: !1245, file: !31, line: 589, column: 9)
!1295 = !DILocation(line: 589, column: 9, scope: !1245, atomGroup: 49, atomRank: 1)
!1296 = !DILocation(line: 589, column: 14, scope: !1245)
!1297 = !DILocation(line: 589, column: 23, scope: !1294, atomGroup: 19, atomRank: 1)
!1298 = !DILocation(line: 590, column: 14, scope: !1299)
!1299 = distinct !DILexicalBlock(scope: !1294, file: !31, line: 589, column: 33)
!1300 = !DILocation(line: 590, column: 51, scope: !1299)
!1301 = !DILocation(line: 590, column: 57, scope: !1299)
!1302 = !DILocation(line: 590, column: 28, scope: !1299)
!1303 = !DILocation(line: 590, column: 66, scope: !1299, atomGroup: 21, atomRank: 2)
!1304 = !DILocation(line: 590, column: 25, scope: !1299, atomGroup: 21, atomRank: 1)
!1305 = !DILocation(line: 591, column: 49, scope: !1299)
!1306 = !DILocation(line: 591, column: 63, scope: !1299)
!1307 = !DILocation(line: 591, column: 28, scope: !1299)
!1308 = !DILocation(line: 591, column: 73, scope: !1299)
!1309 = !DILocation(line: 591, column: 14, scope: !1299)
!1310 = !DILocation(line: 591, column: 13, scope: !1299)
!1311 = !DILocation(line: 591, column: 25, scope: !1299, atomGroup: 22, atomRank: 1)
!1312 = !DILocation(line: 592, column: 18, scope: !1299)
!1313 = !DILocation(line: 592, column: 18, scope: !1299, atomGroup: 23, atomRank: 2)
!1314 = !DILocation(line: 592, column: 18, scope: !1299, atomGroup: 23, atomRank: 1)
!1315 = !DILocation(line: 593, column: 44, scope: !1299)
!1316 = !DILocation(line: 593, column: 57, scope: !1299)
!1317 = !DILocation(line: 593, column: 63, scope: !1299)
!1318 = !DILocation(line: 593, column: 28, scope: !1299)
!1319 = !DILocation(line: 593, column: 72, scope: !1299, atomGroup: 24, atomRank: 2)
!1320 = !DILocation(line: 593, column: 25, scope: !1299, atomGroup: 24, atomRank: 1)
!1321 = !DILocation(line: 594, column: 55, scope: !1299)
!1322 = !DILocation(line: 594, column: 69, scope: !1299)
!1323 = !DILocation(line: 594, column: 28, scope: !1299)
!1324 = !DILocation(line: 594, column: 79, scope: !1299)
!1325 = !DILocation(line: 594, column: 14, scope: !1299)
!1326 = !DILocation(line: 594, column: 13, scope: !1299)
!1327 = !DILocation(line: 594, column: 25, scope: !1299, atomGroup: 25, atomRank: 1)
!1328 = !DILocation(line: 595, column: 18, scope: !1299)
!1329 = !DILocation(line: 595, column: 18, scope: !1299, atomGroup: 26, atomRank: 2)
!1330 = !DILocation(line: 595, column: 18, scope: !1299, atomGroup: 26, atomRank: 1)
!1331 = !DILocation(line: 589, column: 9, scope: !1245, atomGroup: 20, atomRank: 1)
!1332 = distinct !{!1332, !1333, !1334}
!1333 = !DILocation(line: 589, column: 9, scope: !1245)
!1334 = !DILocation(line: 596, column: 9, scope: !1245)
!1335 = !DILocation(line: 598, column: 26, scope: !1248)
!1336 = !DILocation(line: 598, column: 18, scope: !1248)
!1337 = !DILocation(line: 598, column: 34, scope: !1248)
!1338 = !DILocation(line: 598, column: 32, scope: !1248, atomGroup: 29, atomRank: 2)
!1339 = !DILocation(line: 0, scope: !1248)
!1340 = !DILocation(line: 600, column: 23, scope: !1341, atomGroup: 46, atomRank: 1)
!1341 = distinct !DILexicalBlock(scope: !1248, file: !31, line: 600, column: 9)
!1342 = !DILocation(line: 600, column: 9, scope: !1248, atomGroup: 47, atomRank: 1)
!1343 = !DILocation(line: 600, column: 14, scope: !1248)
!1344 = !DILocation(line: 600, column: 23, scope: !1341, atomGroup: 31, atomRank: 1)
!1345 = !DILocation(line: 601, column: 14, scope: !1346)
!1346 = distinct !DILexicalBlock(scope: !1341, file: !31, line: 600, column: 33)
!1347 = !DILocation(line: 601, column: 51, scope: !1346)
!1348 = !DILocation(line: 601, column: 57, scope: !1346)
!1349 = !DILocation(line: 601, column: 28, scope: !1346)
!1350 = !DILocation(line: 601, column: 66, scope: !1346, atomGroup: 33, atomRank: 2)
!1351 = !DILocation(line: 601, column: 25, scope: !1346, atomGroup: 33, atomRank: 1)
!1352 = !DILocation(line: 602, column: 59, scope: !1346)
!1353 = !DILocation(line: 602, column: 57, scope: !1346)
!1354 = !DILocation(line: 602, column: 48, scope: !1346)
!1355 = !DILocation(line: 602, column: 68, scope: !1346)
!1356 = !DILocation(line: 602, column: 28, scope: !1346)
!1357 = !DILocation(line: 602, column: 78, scope: !1346)
!1358 = !DILocation(line: 602, column: 14, scope: !1346)
!1359 = !DILocation(line: 602, column: 13, scope: !1346)
!1360 = !DILocation(line: 602, column: 25, scope: !1346, atomGroup: 34, atomRank: 1)
!1361 = !DILocation(line: 603, column: 18, scope: !1346)
!1362 = !DILocation(line: 603, column: 18, scope: !1346, atomGroup: 35, atomRank: 2)
!1363 = !DILocation(line: 603, column: 18, scope: !1346, atomGroup: 35, atomRank: 1)
!1364 = !DILocation(line: 604, column: 44, scope: !1346)
!1365 = !DILocation(line: 604, column: 57, scope: !1346)
!1366 = !DILocation(line: 604, column: 63, scope: !1346)
!1367 = !DILocation(line: 604, column: 28, scope: !1346)
!1368 = !DILocation(line: 604, column: 72, scope: !1346, atomGroup: 36, atomRank: 2)
!1369 = !DILocation(line: 604, column: 25, scope: !1346, atomGroup: 36, atomRank: 1)
!1370 = !DILocation(line: 605, column: 59, scope: !1346)
!1371 = !DILocation(line: 605, column: 57, scope: !1346)
!1372 = !DILocation(line: 605, column: 48, scope: !1346)
!1373 = !DILocation(line: 605, column: 74, scope: !1346)
!1374 = !DILocation(line: 605, column: 28, scope: !1346)
!1375 = !DILocation(line: 605, column: 84, scope: !1346)
!1376 = !DILocation(line: 605, column: 14, scope: !1346)
!1377 = !DILocation(line: 605, column: 13, scope: !1346)
!1378 = !DILocation(line: 605, column: 25, scope: !1346, atomGroup: 37, atomRank: 1)
!1379 = !DILocation(line: 606, column: 18, scope: !1346)
!1380 = !DILocation(line: 606, column: 18, scope: !1346, atomGroup: 38, atomRank: 2)
!1381 = !DILocation(line: 606, column: 18, scope: !1346, atomGroup: 38, atomRank: 1)
!1382 = !DILocation(line: 600, column: 9, scope: !1248, atomGroup: 32, atomRank: 1)
!1383 = distinct !{!1383, !1384, !1385}
!1384 = !DILocation(line: 600, column: 9, scope: !1248)
!1385 = !DILocation(line: 607, column: 9, scope: !1248)
!1386 = !DILocation(line: 609, column: 1, scope: !1207, atomGroup: 41, atomRank: 1)
