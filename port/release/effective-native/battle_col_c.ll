; ModuleID = '/src/src/battle/col_c.c'
source_filename = "/src/src/battle/col_c.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.FontCursor = type { i32, i32, i32, i32 }
%struct.FontStyle = type { float, float, float, i32, i32, i32, i32, i32, i32, i32, i32, i16, i16, i16, i16, i16, i16, i32, i32, i32, i32 }
%struct.FontSlot = type { i32, i32, i32, i32, i32 }
%struct.FontCmd = type { i32, i32, i16, i16, i16, i16, float, float, i16, i16, i32, i32, i32, i32, i16, i16, i16, i16, i16, i16, i32, i32, i32, i32, i32, i32, i32 }

@gFontReady = external local_unnamed_addr global i32, align 4
@gFontEnabled = external local_unnamed_addr global i32, align 4
@gFontCursor = external local_unnamed_addr global %struct.FontCursor, align 4
@gFontStyle = external global %struct.FontStyle, align 4
@gFontSlots = external local_unnamed_addr global i32, align 4
@gFontCursorStack = external local_unnamed_addr global i32, align 4
@gFontStyleStack = external local_unnamed_addr global i32, align 4
@gFontCmds = external local_unnamed_addr global i32, align 4
@gFontCursorDepth = external local_unnamed_addr global i32, align 4
@gFontCmdMax = external local_unnamed_addr global i32, align 4
@gFontStyleDepth = external local_unnamed_addr global i32, align 4
@gFontCmdCount = external local_unnamed_addr global i32, align 4
@gCommonRes = external local_unnamed_addr global i32, align 4
@gFontLineHeight = external local_unnamed_addr global i32, align 4
@gFontGlyphGap = external local_unnamed_addr global i32, align 4

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local range(i32 0, 2) i32 @Font_IsInGsRange(i32 noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #0 !dbg !127 {
    #dbg_value(i32 %0, !132, !DIExpression(), !136)
    #dbg_value(i32 %1, !133, !DIExpression(), !136)
    #dbg_value(i32 %2, !134, !DIExpression(), !136)
    #dbg_value(i32 %3, !135, !DIExpression(), !136)
  %5 = icmp sgt i32 %0, 0, !dbg !137
  %6 = icmp slt i32 %2, 4096
  %7 = and i1 %5, %6, !dbg !138
  %8 = icmp sgt i32 %1, 0
  %9 = and i1 %8, %7, !dbg !138
  %10 = icmp slt i32 %3, 4096, !dbg !138
  %11 = and i1 %10, %9, !dbg !138
  %12 = zext i1 %11 to i32, !dbg !138
  ret i32 %12, !dbg !139
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i32 0, 2) i32 @Font_IsInClip(ptr noundef readonly captures(none) %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4) local_unnamed_addr #1 !dbg !140 {
    #dbg_value(ptr %0, !157, !DIExpression(), !162)
    #dbg_value(i32 %1, !158, !DIExpression(), !162)
    #dbg_value(i32 %2, !159, !DIExpression(), !162)
    #dbg_value(i32 %3, !160, !DIExpression(), !162)
    #dbg_value(i32 %4, !161, !DIExpression(), !162)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !163
  %7 = load i16, ptr %6, align 2, !dbg !163
  %8 = zext i16 %7 to i32, !dbg !164
  %9 = icmp sgt i32 %3, %8, !dbg !165
  br i1 %9, label %10, label %26, !dbg !166

10:                                               ; preds = %5
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 52, !dbg !167
  %12 = load i16, ptr %11, align 2, !dbg !167
  %13 = zext i16 %12 to i32, !dbg !168
  %14 = icmp slt i32 %1, %13, !dbg !169
  br i1 %14, label %15, label %26, !dbg !170

15:                                               ; preds = %10
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 50, !dbg !171
  %17 = load i16, ptr %16, align 2, !dbg !171
  %18 = zext i16 %17 to i32, !dbg !172
  %19 = icmp sgt i32 %4, %18, !dbg !173
  br i1 %19, label %20, label %26, !dbg !174

20:                                               ; preds = %15
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 54, !dbg !175
  %22 = load i16, ptr %21, align 2, !dbg !175
  %23 = zext i16 %22 to i32, !dbg !176
  %24 = icmp slt i32 %2, %23, !dbg !177
  %25 = zext i1 %24 to i32, !dbg !178
  br label %26

26:                                               ; preds = %20, %15, %10, %5
  %27 = phi i32 [ 0, %15 ], [ 0, %10 ], [ 0, %5 ], [ %25, %20 ], !dbg !162
  ret i32 %27, !dbg !179
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Font_BeginPacket(ptr noundef initializes((0, 4)) %0) local_unnamed_addr #2 !dbg !180 {
    #dbg_value(ptr %0, !189, !DIExpression(), !190)
  %2 = tail call ptr @Dma_BeginDirect() #20, !dbg !191
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !192
  store ptr addrspace(271) %3, ptr %0, align 4, !dbg !193
  tail call void @Gfx_PutDefaultEnv(ptr noundef nonnull %0) #20, !dbg !194
  %4 = load ptr addrspace(271), ptr %0, align 4, !dbg !195
  store i64 1152921504606879749, ptr addrspace(271) %4, align 8, !dbg !196
  %5 = load ptr addrspace(271), ptr %0, align 4, !dbg !197
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 8, !dbg !198
  store i64 14, ptr addrspace(271) %6, align 8, !dbg !199
  %7 = load ptr addrspace(271), ptr %0, align 4, !dbg !200
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 16, !dbg !201
  store ptr addrspace(271) %8, ptr %0, align 4, !dbg !202
  store i64 0, ptr addrspace(271) %8, align 8, !dbg !203
  %9 = load ptr addrspace(271), ptr %0, align 4, !dbg !204
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 8, !dbg !205
  store i64 8, ptr addrspace(271) %10, align 8, !dbg !206
  %11 = load ptr addrspace(271), ptr %0, align 4, !dbg !207
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 16, !dbg !208
  store ptr addrspace(271) %12, ptr %0, align 4, !dbg !209
  store i64 0, ptr addrspace(271) %12, align 8, !dbg !210
  %13 = load ptr addrspace(271), ptr %0, align 4, !dbg !211
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 8, !dbg !212
  store i64 71, ptr addrspace(271) %14, align 8, !dbg !213
  %15 = load ptr addrspace(271), ptr %0, align 4, !dbg !214
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 16, !dbg !215
  store ptr addrspace(271) %16, ptr %0, align 4, !dbg !216
  store i64 549755846784, ptr addrspace(271) %16, align 8, !dbg !217
  %17 = load ptr addrspace(271), ptr %0, align 4, !dbg !218
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 8, !dbg !219
  store i64 59, ptr addrspace(271) %18, align 8, !dbg !220
  %19 = load ptr addrspace(271), ptr %0, align 4, !dbg !221
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 16, !dbg !222
  store ptr addrspace(271) %20, ptr %0, align 4, !dbg !223
  store i64 5117051104, ptr addrspace(271) %20, align 8, !dbg !224
  %21 = load ptr addrspace(271), ptr %0, align 4, !dbg !225
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 8, !dbg !226
  store i64 78, ptr addrspace(271) %22, align 8, !dbg !227
  %23 = load ptr addrspace(271), ptr %0, align 4, !dbg !228
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 16, !dbg !229
  store ptr addrspace(271) %24, ptr %0, align 4, !dbg !230
  store i64 342, ptr addrspace(271) %24, align 8, !dbg !231
  %25 = load ptr addrspace(271), ptr %0, align 4, !dbg !232
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 8, !dbg !233
  store i64 0, ptr addrspace(271) %26, align 8, !dbg !234
  %27 = load ptr addrspace(271), ptr %0, align 4, !dbg !235
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 16, !dbg !236
  store ptr addrspace(271) %28, ptr %0, align 4, !dbg !237
  ret void, !dbg !238
}

; Function Attrs: noimplicitfloat
declare !dbg !239 dso_local ptr @Dma_BeginDirect() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !243 dso_local void @Gfx_PutDefaultEnv(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Font_EndPacket(ptr noundef readonly captures(none) %0) local_unnamed_addr #2 !dbg !244 {
    #dbg_value(ptr %0, !246, !DIExpression(), !247)
  %2 = load ptr addrspace(271), ptr %0, align 4, !dbg !248
  %3 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !249
  tail call void @Dma_EndDirect(ptr noundef %3) #20, !dbg !250
  ret void, !dbg !251
}

; Function Attrs: noimplicitfloat
declare !dbg !252 dso_local void @Dma_EndDirect(ptr noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Font_PutSprite(ptr noundef captures(none) %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, i32 noundef %5, i32 noundef %6, i32 noundef %7, i32 noundef %8, i32 noundef %9, i64 noundef %10) local_unnamed_addr #4 !dbg !255 {
    #dbg_value(ptr %0, !259, !DIExpression(), !270)
    #dbg_value(i32 %1, !260, !DIExpression(), !270)
    #dbg_value(i32 %2, !261, !DIExpression(), !270)
    #dbg_value(i32 %3, !262, !DIExpression(), !270)
    #dbg_value(i32 %4, !263, !DIExpression(), !270)
    #dbg_value(i32 %5, !264, !DIExpression(), !270)
    #dbg_value(i32 %6, !265, !DIExpression(), !270)
    #dbg_value(i32 %7, !266, !DIExpression(), !270)
    #dbg_value(i32 %8, !267, !DIExpression(), !270)
    #dbg_value(i32 %9, !268, !DIExpression(), !270)
    #dbg_value(i64 %10, !269, !DIExpression(), !270)
    #dbg_value(i32 %1, !260, !DIExpression(DW_OP_plus_uconst, 1792, DW_OP_stack_value), !270)
    #dbg_value(i32 %3, !262, !DIExpression(DW_OP_plus_uconst, 1792, DW_OP_stack_value), !270)
    #dbg_value(i32 %2, !261, !DIExpression(DW_OP_plus_uconst, 1824, DW_OP_stack_value), !270)
    #dbg_value(i32 %4, !263, !DIExpression(DW_OP_plus_uconst, 1824, DW_OP_stack_value), !270)
    #dbg_value(i32 %1, !132, !DIExpression(DW_OP_plus_uconst, 1792, DW_OP_stack_value), !271)
    #dbg_value(i32 %2, !133, !DIExpression(DW_OP_plus_uconst, 1824, DW_OP_stack_value), !271)
    #dbg_value(i32 %3, !134, !DIExpression(DW_OP_plus_uconst, 1792, DW_OP_stack_value), !271)
    #dbg_value(i32 %4, !135, !DIExpression(DW_OP_plus_uconst, 1824, DW_OP_stack_value), !271)
  %12 = icmp slt i32 %1, -1791, !dbg !274
  %13 = icmp sgt i32 %3, 2303
  %14 = or i1 %12, %13
  %15 = icmp slt i32 %2, -1823
  %16 = or i1 %15, %14, !dbg !275
  %17 = icmp sgt i32 %4, 2271, !dbg !275
  %18 = or i1 %17, %16, !dbg !276
  br i1 %18, label %67, label %19, !dbg !277

19:                                               ; preds = %11
  %20 = add nsw i32 %4, 1824, !dbg !278
    #dbg_value(i32 %20, !263, !DIExpression(), !270)
    #dbg_value(i32 %20, !135, !DIExpression(), !271)
  %21 = add nsw i32 %2, 1824, !dbg !279
    #dbg_value(i32 %21, !261, !DIExpression(), !270)
    #dbg_value(i32 %21, !133, !DIExpression(), !271)
  %22 = add nsw i32 %3, 1792, !dbg !280
    #dbg_value(i32 %22, !262, !DIExpression(), !270)
    #dbg_value(i32 %22, !134, !DIExpression(), !271)
  %23 = add nsw i32 %1, 1792, !dbg !281
    #dbg_value(i32 %23, !260, !DIExpression(), !270)
    #dbg_value(i32 %23, !132, !DIExpression(), !271)
  %24 = load ptr addrspace(271), ptr %0, align 4, !dbg !282
  store i64 %10, ptr addrspace(271) %24, align 8, !dbg !284
  %25 = zext i32 %9 to i64, !dbg !285
  %26 = or disjoint i64 %25, 4575657221408423936, !dbg !286
  %27 = load ptr addrspace(271), ptr %0, align 4, !dbg !287
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 8, !dbg !288
  store i64 %26, ptr addrspace(271) %28, align 8, !dbg !289
  %29 = load ptr addrspace(271), ptr %0, align 4, !dbg !290
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 16, !dbg !291
  store ptr addrspace(271) %30, ptr %0, align 4, !dbg !292
  %31 = shl nsw i32 %5, 4, !dbg !293
  %32 = or disjoint i32 %31, 8, !dbg !294
  %33 = sext i32 %32 to i64, !dbg !295
  %34 = shl nsw i32 %6, 4, !dbg !296
  %35 = or disjoint i32 %34, 8, !dbg !297
  %36 = sext i32 %35 to i64, !dbg !298
  %37 = shl nsw i64 %36, 16, !dbg !299
  %38 = or i64 %37, %33, !dbg !300
  store i64 %38, ptr addrspace(271) %30, align 8, !dbg !301
  %39 = zext nneg i32 %23 to i64, !dbg !302
  %40 = shl nuw nsw i64 %39, 4, !dbg !303
  %41 = zext nneg i32 %21 to i64, !dbg !304
  %42 = shl nuw nsw i64 %41, 20, !dbg !305
  %43 = or i64 %40, %42, !dbg !306
  %44 = or i64 %43, 1152921435887370240, !dbg !306
  %45 = load ptr addrspace(271), ptr %0, align 4, !dbg !307
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %45, i32 8, !dbg !308
  store i64 %44, ptr addrspace(271) %46, align 8, !dbg !309
  %47 = load ptr addrspace(271), ptr %0, align 4, !dbg !310
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 16, !dbg !311
  store ptr addrspace(271) %48, ptr %0, align 4, !dbg !312
  %49 = shl nsw i32 %7, 4, !dbg !313
  %50 = or disjoint i32 %49, 8, !dbg !314
  %51 = sext i32 %50 to i64, !dbg !315
  %52 = shl nsw i32 %8, 4, !dbg !316
  %53 = or disjoint i32 %52, 8, !dbg !317
  %54 = sext i32 %53 to i64, !dbg !318
  %55 = shl nsw i64 %54, 16, !dbg !319
  %56 = or i64 %55, %51, !dbg !320
  store i64 %56, ptr addrspace(271) %48, align 8, !dbg !321
  %57 = sext i32 %22 to i64, !dbg !322
  %58 = shl nsw i64 %57, 4, !dbg !323
  %59 = sext i32 %20 to i64, !dbg !324
  %60 = shl nsw i64 %59, 20, !dbg !325
  %61 = or i64 %58, %60, !dbg !326
  %62 = or i64 %61, 1152921435887370240, !dbg !326
  %63 = load ptr addrspace(271), ptr %0, align 4, !dbg !327
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 8, !dbg !328
  store i64 %62, ptr addrspace(271) %64, align 8, !dbg !329
  %65 = load ptr addrspace(271), ptr %0, align 4, !dbg !330
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 16, !dbg !331
  store ptr addrspace(271) %66, ptr %0, align 4, !dbg !332
  br label %67, !dbg !333

67:                                               ; preds = %19, %11
  ret void, !dbg !334
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Font_PutScissor(ptr noundef captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #4 !dbg !335 {
    #dbg_value(ptr %0, !339, !DIExpression(), !345)
    #dbg_value(ptr %1, !340, !DIExpression(), !345)
  %3 = getelementptr inbounds nuw i8, ptr %1, i64 48, !dbg !346
  %4 = load i16, ptr %3, align 4, !dbg !347
    #dbg_value(i16 %4, !341, !DIExpression(DW_OP_LLVM_convert, 16, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !345)
  %5 = getelementptr inbounds nuw i8, ptr %1, i64 50, !dbg !348
  %6 = load i16, ptr %5, align 2, !dbg !349
    #dbg_value(i16 %6, !342, !DIExpression(DW_OP_LLVM_convert, 16, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !345)
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 52, !dbg !350
  %8 = load i16, ptr %7, align 4, !dbg !350
  %9 = zext i16 %8 to i64, !dbg !351
    #dbg_value(i16 %8, !343, !DIExpression(DW_OP_LLVM_convert, 16, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !345)
  %10 = getelementptr inbounds nuw i8, ptr %1, i64 54, !dbg !352
  %11 = load i16, ptr %10, align 2, !dbg !352
  %12 = zext i16 %11 to i64, !dbg !353
    #dbg_value(i16 %11, !344, !DIExpression(DW_OP_LLVM_convert, 16, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !345)
  %13 = load ptr addrspace(271), ptr %0, align 4, !dbg !354
  store i64 1152921504606879745, ptr addrspace(271) %13, align 8, !dbg !355
  %14 = load ptr addrspace(271), ptr %0, align 4, !dbg !356
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 8, !dbg !357
  store i64 14, ptr addrspace(271) %15, align 8, !dbg !358
  %16 = load ptr addrspace(271), ptr %0, align 4, !dbg !359
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 16, !dbg !360
  store ptr addrspace(271) %17, ptr %0, align 4, !dbg !361
  %18 = zext i16 %4 to i64, !dbg !362
  %19 = shl nuw nsw i64 %9, 16, !dbg !363
  %20 = add nsw i64 %19, -65536, !dbg !363
  %21 = or disjoint i64 %20, %18, !dbg !364
  %22 = zext i16 %6 to i64, !dbg !365
  %23 = shl nuw nsw i64 %22, 32, !dbg !366
  %24 = or i64 %21, %23, !dbg !367
  %25 = shl nuw i64 %12, 48, !dbg !368
  %26 = add i64 %25, -281474976710656, !dbg !368
  %27 = or i64 %24, %26, !dbg !369
  store i64 %27, ptr addrspace(271) %17, align 8, !dbg !370
  %28 = load ptr addrspace(271), ptr %0, align 4, !dbg !371
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 8, !dbg !372
  store i64 64, ptr addrspace(271) %29, align 8, !dbg !373
  %30 = load ptr addrspace(271), ptr %0, align 4, !dbg !374
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 16, !dbg !375
  store ptr addrspace(271) %31, ptr %0, align 4, !dbg !376
  ret void, !dbg !377
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #5

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #5

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Font_OpenSpriteTag(ptr noundef captures(none) %0, ptr noundef writeonly captures(none) initializes((0, 4)) %1) local_unnamed_addr #4 !dbg !378 {
    #dbg_value(ptr %0, !382, !DIExpression(), !384)
    #dbg_value(ptr %1, !383, !DIExpression(), !384)
  %3 = load ptr addrspace(271), ptr %0, align 4, !dbg !385
  store ptr addrspace(271) %3, ptr %1, align 4, !dbg !386
  store i64 7205759403792826368, ptr addrspace(271) %3, align 8, !dbg !387
  %4 = load ptr addrspace(271), ptr %0, align 4, !dbg !388
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 8, !dbg !389
  store i64 5460758, ptr addrspace(271) %5, align 8, !dbg !390
  %6 = load ptr addrspace(271), ptr %0, align 4, !dbg !391
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 16, !dbg !392
  store ptr addrspace(271) %7, ptr %0, align 4, !dbg !393
  ret void, !dbg !394
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Font_CloseSpriteTag(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #4 !dbg !395 {
    #dbg_value(ptr %0, !397, !DIExpression(), !399)
    #dbg_value(ptr %1, !398, !DIExpression(), !399)
  %3 = load ptr addrspace(271), ptr %0, align 4, !dbg !400
  %4 = load ptr addrspace(271), ptr %1, align 4, !dbg !401
  %5 = ptrtoint ptr addrspace(271) %3 to i32, !dbg !402
  %6 = zext i32 %5 to i64, !dbg !402
  %7 = ptrtoint ptr addrspace(271) %4 to i32, !dbg !402
  %8 = zext i32 %7 to i64, !dbg !402
  %9 = sub nsw i64 %6, %8, !dbg !402
  %10 = lshr exact i64 %9, 3, !dbg !402
  %11 = trunc i64 %10 to i32, !dbg !403
  %12 = add i32 %11, -2, !dbg !403
  %13 = sdiv i32 %12, 6, !dbg !403
  %14 = trunc i32 %13 to i16, !dbg !404
  store i16 %14, ptr addrspace(271) %4, align 2, !dbg !405
  ret void, !dbg !406
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i64 17179869184, 0) i64 @Font_MakeTex0(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #6 !dbg !407 {
    #dbg_value(ptr %0, !420, !DIExpression(), !423)
    #dbg_value(i32 %1, !421, !DIExpression(), !423)
  %3 = load ptr addrspace(271), ptr %0, align 4, !dbg !424
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 12, !dbg !425
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !425
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 48, !dbg !426
  %7 = load i64, ptr addrspace(271) %6, align 8, !dbg !427
    #dbg_value(i64 %7, !422, !DIExpression(), !423)
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !428
  %9 = load i32, ptr %8, align 4, !dbg !428
  %10 = add nsw i32 %9, %1, !dbg !429
  %11 = zext i32 %10 to i64, !dbg !430
  %12 = shl i64 %11, 37, !dbg !431
    #dbg_value(i64 poison, !422, !DIExpression(), !423)
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !432
  %14 = load i32, ptr %13, align 4, !dbg !432
  %15 = zext i32 %14 to i64, !dbg !433
    #dbg_value(i64 poison, !422, !DIExpression(), !423)
  %16 = or i64 %7, %15, !dbg !434
  %17 = or i64 %16, %12, !dbg !435
  %18 = or i64 %17, 17179869184, !dbg !435
  ret i64 %18, !dbg !436
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Font_UploadTexture(ptr noundef readonly captures(none) %0) local_unnamed_addr #2 !dbg !437 {
    #dbg_value(ptr %0, !441, !DIExpression(), !442)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !443
  %3 = load i32, ptr %2, align 4, !dbg !443
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !445
  %5 = load i32, ptr %4, align 4, !dbg !445
  %6 = load ptr addrspace(271), ptr %0, align 4, !dbg !446
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 20, !dbg !447
  %8 = load ptr addrspace(271), ptr addrspace(271) %7, align 4, !dbg !447
  %9 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !448
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 24, !dbg !449
  %11 = load i32, ptr addrspace(271) %10, align 4, !dbg !449
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !450
  %13 = load i32, ptr %12, align 4, !dbg !450
  tail call void @MenuText_RegisterGlyphs(i32 noundef %3, i32 noundef %5, ptr noundef %9, i32 noundef %11, i32 noundef %13) #20, !dbg !451
  %14 = load ptr addrspace(271), ptr %0, align 4, !dbg !452
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 12, !dbg !453
  %16 = load ptr addrspace(271), ptr addrspace(271) %15, align 4, !dbg !453
  %17 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !454
  %18 = load i32, ptr %2, align 4, !dbg !455
  %19 = load i32, ptr %4, align 4, !dbg !456
  tail call void @Tex_Upload(ptr noundef %17, i32 noundef %18, i32 noundef %19) #20, !dbg !457
  ret void, !dbg !458
}

; Function Attrs: noimplicitfloat
declare !dbg !459 dso_local void @MenuText_RegisterGlyphs(i32 noundef, i32 noundef, ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !464 dso_local void @Tex_Upload(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Font_Init(i32 noundef %0) local_unnamed_addr #2 !dbg !468 {
    #dbg_value(i32 %0, !472, !DIExpression(), !473)
  tail call void @Font_InitEx(i32 poison, i32 noundef 120) #21, !dbg !474
  ret void, !dbg !475
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Font_InitEx(i32 %0, i32 noundef %1) local_unnamed_addr #2 !dbg !476 {
    #dbg_value(i32 poison, !480, !DIExpression(), !484)
    #dbg_value(i32 %1, !481, !DIExpression(), !484)
  store i32 1, ptr @gFontReady, align 4, !dbg !485
  store i32 1, ptr @gFontEnabled, align 4, !dbg !486
  store i32 16, ptr @gFontCursor, align 4, !dbg !487
  store i32 16, ptr getelementptr inbounds nuw (i8, ptr @gFontCursor, i64 4), align 4, !dbg !488
  store i32 16, ptr getelementptr inbounds nuw (i8, ptr @gFontCursor, i64 8), align 4, !dbg !489
  store i32 16, ptr getelementptr inbounds nuw (i8, ptr @gFontCursor, i64 12), align 4, !dbg !490
  store float 1.000000e+00, ptr @gFontStyle, align 4, !dbg !491
  store float 1.000000e+00, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 4), align 4, !dbg !492
  store float 1.000000e+00, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 8), align 4, !dbg !493
  store i32 -2130706433, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 12), align 4, !dbg !494
  store i32 -2139062144, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 16), align 4, !dbg !495
  store i32 0, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 20), align 4, !dbg !496
  store i32 0, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 24), align 4, !dbg !497
  store i32 0, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 28), align 4, !dbg !498
  store i32 0, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 32), align 4, !dbg !499
  store i32 0, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 36), align 4, !dbg !500
  store i32 -2139062144, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 40), align 4, !dbg !501
  store i16 1, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 44), align 4, !dbg !502
  store i16 2, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 46), align 2, !dbg !503
  store i16 0, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 48), align 4, !dbg !504
  store i16 0, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 50), align 2, !dbg !505
  store i16 511, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 52), align 4, !dbg !506
  store i16 447, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 54), align 2, !dbg !507
  store i32 0, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 56), align 4, !dbg !508
  store ptr addrspace(271) null, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 60), align 4, !dbg !509
  store ptr addrspace(271) null, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 64), align 4, !dbg !510
  store ptr addrspace(271) null, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 68), align 4, !dbg !511
  %3 = tail call ptr @Heap_Alloc(i32 noundef 140, i32 noundef 32, i32 noundef 0, i32 noundef 2) #20, !dbg !512
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !513
  store ptr addrspace(271) %4, ptr @gFontSlots, align 4, !dbg !514
  %5 = tail call ptr @Heap_Alloc(i32 noundef 80, i32 noundef 32, i32 noundef 0, i32 noundef 2) #20, !dbg !515
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !516
  store ptr addrspace(271) %6, ptr @gFontCursorStack, align 4, !dbg !517
  %7 = tail call ptr @Heap_Alloc(i32 noundef 360, i32 noundef 32, i32 noundef 0, i32 noundef 2) #20, !dbg !518
  %8 = addrspacecast ptr %7 to ptr addrspace(271), !dbg !519
  store ptr addrspace(271) %8, ptr @gFontStyleStack, align 4, !dbg !520
  %9 = mul i32 %1, 84, !dbg !521
  %10 = tail call ptr @Heap_Alloc(i32 noundef %9, i32 noundef 32, i32 noundef 0, i32 noundef 2) #20, !dbg !522
  %11 = addrspacecast ptr %10 to ptr addrspace(271), !dbg !523
  store ptr addrspace(271) %11, ptr @gFontCmds, align 4, !dbg !524
  store i32 0, ptr @gFontCursorDepth, align 4, !dbg !525
  store i32 %1, ptr @gFontCmdMax, align 4, !dbg !526
  store i32 0, ptr @gFontStyleDepth, align 4, !dbg !527
  store i32 0, ptr @gFontCmdCount, align 4, !dbg !528
  %12 = load ptr addrspace(271), ptr @gFontSlots, align 4, !dbg !529
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !529
  %14 = tail call ptr @memset(ptr noundef %13, i32 noundef 0, i32 noundef 140) #20, !dbg !530
  %15 = load ptr addrspace(271), ptr @gCommonRes, align 4, !dbg !531
  %16 = load ptr addrspace(271), ptr addrspace(271) %15, align 4, !dbg !532
    #dbg_value(ptr addrspace(271) %16, !482, !DIExpression(), !484)
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 4, !dbg !533
  %18 = load i32, ptr addrspace(271) %17, align 4, !dbg !533
  %19 = lshr i32 %18, 2, !dbg !534
  %20 = getelementptr inbounds nuw i32, ptr addrspace(271) %16, i32 %19, !dbg !535
  %21 = addrspacecast ptr addrspace(271) %20 to ptr, !dbg !536
    #dbg_value(i32 0, !537, !DIExpression(), !547)
    #dbg_value(ptr %21, !543, !DIExpression(), !547)
  %22 = getelementptr inbounds nuw i8, ptr %21, i64 12, !dbg !549
  %23 = load ptr addrspace(271), ptr %22, align 4, !dbg !549
  %24 = ptrtoint ptr addrspace(271) %23 to i32, !dbg !551
  %25 = ptrtoint ptr %21 to i64, !dbg !552
  %26 = trunc i64 %25 to i32, !dbg !552
  %27 = icmp ult i32 %24, %26, !dbg !553
  br i1 %27, label %28, label %43, !dbg !554

28:                                               ; preds = %2
  %29 = add i32 %26, %24, !dbg !555
  %30 = inttoptr i32 %29 to ptr addrspace(271), !dbg !557
    #dbg_value(ptr addrspace(271) %30, !544, !DIExpression(), !547)
  store ptr addrspace(271) %30, ptr %22, align 4, !dbg !558
  %31 = getelementptr inbounds nuw i8, ptr %21, i64 20, !dbg !559
  %32 = load ptr addrspace(271), ptr %31, align 4, !dbg !559
  %33 = ptrtoint ptr addrspace(271) %32 to i32, !dbg !560
  %34 = add i32 %33, %26, !dbg !561
  %35 = inttoptr i32 %34 to ptr addrspace(271), !dbg !562
  store ptr addrspace(271) %35, ptr %31, align 4, !dbg !563
  %36 = load i32, ptr addrspace(271) %30, align 8, !dbg !564
  %37 = add nsw i32 %36, %26, !dbg !565
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 56, !dbg !566
  store i32 %37, ptr addrspace(271) %38, align 8, !dbg !567
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 4, !dbg !568
  %40 = load i32, ptr addrspace(271) %39, align 4, !dbg !568
  %41 = add nsw i32 %40, %26, !dbg !569
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 60, !dbg !570
  store i32 %41, ptr addrspace(271) %42, align 4, !dbg !571
  br label %43, !dbg !572

43:                                               ; preds = %2, %28
  %44 = load ptr addrspace(271), ptr @gFontSlots, align 4, !dbg !573
    #dbg_value(ptr addrspace(271) %44, !545, !DIExpression(), !547)
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 8, !dbg !574
  store i32 10752, ptr addrspace(271) %45, align 4, !dbg !575
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 4, !dbg !576
  store i32 10760, ptr addrspace(271) %46, align 4, !dbg !577
  store ptr addrspace(271) %20, ptr addrspace(271) %44, align 4, !dbg !578
  %47 = getelementptr inbounds nuw i8, ptr %21, i64 28, !dbg !579
  %48 = load i32, ptr %47, align 4, !dbg !580
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 12, !dbg !581
  store i32 %48, ptr addrspace(271) %49, align 4, !dbg !582
  %50 = getelementptr inbounds nuw i8, ptr %21, i64 32, !dbg !583
  %51 = load i32, ptr %50, align 4, !dbg !584
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 16, !dbg !585
  store i32 %51, ptr addrspace(271) %52, align 4, !dbg !586
  store i32 0, ptr @gFontGlyphGap, align 4, !dbg !587
  store i32 %51, ptr @gFontLineHeight, align 4, !dbg !588
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 8, !dbg !589
  %54 = load i32, ptr addrspace(271) %53, align 4, !dbg !589
  %55 = lshr i32 %54, 2, !dbg !590
  %56 = getelementptr inbounds nuw i32, ptr addrspace(271) %16, i32 %55, !dbg !591
  %57 = addrspacecast ptr addrspace(271) %56 to ptr, !dbg !592
    #dbg_value(i32 1, !537, !DIExpression(), !593)
    #dbg_value(ptr %57, !543, !DIExpression(), !593)
  %58 = getelementptr inbounds nuw i8, ptr %57, i64 12, !dbg !595
  %59 = load ptr addrspace(271), ptr %58, align 4, !dbg !595
  %60 = ptrtoint ptr addrspace(271) %59 to i32, !dbg !596
  %61 = ptrtoint ptr %57 to i64, !dbg !597
  %62 = trunc i64 %61 to i32, !dbg !597
  %63 = icmp ult i32 %60, %62, !dbg !598
  br i1 %63, label %64, label %79, !dbg !599

64:                                               ; preds = %43
  %65 = add i32 %62, %60, !dbg !600
  %66 = inttoptr i32 %65 to ptr addrspace(271), !dbg !601
    #dbg_value(ptr addrspace(271) %66, !544, !DIExpression(), !593)
  store ptr addrspace(271) %66, ptr %58, align 4, !dbg !602
  %67 = getelementptr inbounds nuw i8, ptr %57, i64 20, !dbg !603
  %68 = load ptr addrspace(271), ptr %67, align 4, !dbg !603
  %69 = ptrtoint ptr addrspace(271) %68 to i32, !dbg !604
  %70 = add i32 %69, %62, !dbg !605
  %71 = inttoptr i32 %70 to ptr addrspace(271), !dbg !606
  store ptr addrspace(271) %71, ptr %67, align 4, !dbg !607
  %72 = load i32, ptr addrspace(271) %66, align 8, !dbg !608
  %73 = add nsw i32 %72, %62, !dbg !609
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %66, i32 56, !dbg !610
  store i32 %73, ptr addrspace(271) %74, align 8, !dbg !611
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %66, i32 4, !dbg !612
  %76 = load i32, ptr addrspace(271) %75, align 4, !dbg !612
  %77 = add nsw i32 %76, %62, !dbg !613
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %66, i32 60, !dbg !614
  store i32 %77, ptr addrspace(271) %78, align 4, !dbg !615
  br label %79, !dbg !616

79:                                               ; preds = %43, %64
  %80 = load ptr addrspace(271), ptr @gFontSlots, align 4, !dbg !617
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %80, i32 20, !dbg !618
    #dbg_value(ptr addrspace(271) %81, !545, !DIExpression(), !593)
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %80, i32 28, !dbg !619
  store i32 11272, ptr addrspace(271) %82, align 4, !dbg !620
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %80, i32 24, !dbg !621
  store i32 11280, ptr addrspace(271) %83, align 4, !dbg !622
  store ptr addrspace(271) %56, ptr addrspace(271) %81, align 4, !dbg !623
  %84 = getelementptr inbounds nuw i8, ptr %57, i64 28, !dbg !624
  %85 = load i32, ptr %84, align 4, !dbg !625
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %80, i32 32, !dbg !626
  store i32 %85, ptr addrspace(271) %86, align 4, !dbg !627
  %87 = getelementptr inbounds nuw i8, ptr %57, i64 32, !dbg !628
  %88 = load i32, ptr %87, align 4, !dbg !629
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %80, i32 36, !dbg !630
  store i32 %88, ptr addrspace(271) %89, align 4, !dbg !631
  store i32 0, ptr @gFontGlyphGap, align 4, !dbg !632
  store i32 %88, ptr @gFontLineHeight, align 4, !dbg !633
  ret void, !dbg !634
}

; Function Attrs: noimplicitfloat
declare !dbg !635 dso_local ptr @Heap_Alloc(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !639 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Font_SetFont(i32 noundef %0, ptr noundef %1) local_unnamed_addr #7 !dbg !538 {
    #dbg_value(i32 %0, !537, !DIExpression(), !642)
    #dbg_value(ptr %1, !543, !DIExpression(), !642)
  %3 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !643
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !643
  %5 = ptrtoint ptr addrspace(271) %4 to i32, !dbg !644
  %6 = ptrtoint ptr %1 to i64, !dbg !645
  %7 = trunc i64 %6 to i32, !dbg !645
  %8 = icmp ult i32 %5, %7, !dbg !646
  br i1 %8, label %9, label %24, !dbg !647

9:                                                ; preds = %2
  %10 = add i32 %5, %7, !dbg !648
  %11 = inttoptr i32 %10 to ptr addrspace(271), !dbg !649
    #dbg_value(ptr addrspace(271) %11, !544, !DIExpression(), !642)
  store ptr addrspace(271) %11, ptr %3, align 4, !dbg !650
  %12 = getelementptr inbounds nuw i8, ptr %1, i64 20, !dbg !651
  %13 = load ptr addrspace(271), ptr %12, align 4, !dbg !651
  %14 = ptrtoint ptr addrspace(271) %13 to i32, !dbg !652
  %15 = add i32 %14, %7, !dbg !653
  %16 = inttoptr i32 %15 to ptr addrspace(271), !dbg !654
  store ptr addrspace(271) %16, ptr %12, align 4, !dbg !655
  %17 = load i32, ptr addrspace(271) %11, align 8, !dbg !656
  %18 = add nsw i32 %17, %7, !dbg !657
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 56, !dbg !658
  store i32 %18, ptr addrspace(271) %19, align 8, !dbg !659
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 4, !dbg !660
  %21 = load i32, ptr addrspace(271) %20, align 4, !dbg !660
  %22 = add nsw i32 %21, %7, !dbg !661
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 60, !dbg !662
  store i32 %22, ptr addrspace(271) %23, align 4, !dbg !663
  br label %24, !dbg !664

24:                                               ; preds = %9, %2
  %25 = load ptr addrspace(271), ptr @gFontSlots, align 4, !dbg !665
  %26 = getelementptr inbounds %struct.FontSlot, ptr addrspace(271) %25, i32 %0, !dbg !666
    #dbg_value(ptr addrspace(271) %26, !545, !DIExpression(), !642)
  %27 = mul nsw i32 %0, 520, !dbg !667
  %28 = add nsw i32 %27, 10752, !dbg !668
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 8, !dbg !669
  store i32 %28, ptr addrspace(271) %29, align 4, !dbg !670
  %30 = add nsw i32 %27, 10760, !dbg !671
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 4, !dbg !672
  store i32 %30, ptr addrspace(271) %31, align 4, !dbg !673
  %32 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !674
  store ptr addrspace(271) %32, ptr addrspace(271) %26, align 4, !dbg !675
  %33 = getelementptr inbounds nuw i8, ptr %1, i64 28, !dbg !676
  %34 = load i32, ptr %33, align 4, !dbg !677
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 12, !dbg !678
  store i32 %34, ptr addrspace(271) %35, align 4, !dbg !679
  %36 = getelementptr inbounds nuw i8, ptr %1, i64 32, !dbg !680
  %37 = load i32, ptr %36, align 4, !dbg !681
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 16, !dbg !682
  store i32 %37, ptr addrspace(271) %38, align 4, !dbg !683
  store i32 0, ptr @gFontGlyphGap, align 4, !dbg !684
  store i32 %37, ptr @gFontLineHeight, align 4, !dbg !685
  ret void, !dbg !686
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Font_Term() local_unnamed_addr #2 !dbg !687 {
  %1 = load ptr addrspace(271), ptr @gFontSlots, align 4, !dbg !690
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !692
  br i1 %2, label %5, label %3, !dbg !693

3:                                                ; preds = %0
  %4 = addrspacecast ptr addrspace(271) %1 to ptr, !dbg !694
  tail call void @Heap_Free(ptr noundef %4) #20, !dbg !696
  store ptr addrspace(271) null, ptr @gFontSlots, align 4, !dbg !697
  br label %5, !dbg !698

5:                                                ; preds = %3, %0
  %6 = load ptr addrspace(271), ptr @gFontCursorStack, align 4, !dbg !699
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !701
  br i1 %7, label %10, label %8, !dbg !702

8:                                                ; preds = %5
  %9 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !703
  tail call void @Heap_Free(ptr noundef %9) #20, !dbg !705
  store ptr addrspace(271) null, ptr @gFontCursorStack, align 4, !dbg !706
  br label %10, !dbg !707

10:                                               ; preds = %8, %5
  %11 = load ptr addrspace(271), ptr @gFontStyleStack, align 4, !dbg !708
  %12 = icmp eq ptr addrspace(271) %11, null, !dbg !710
  br i1 %12, label %15, label %13, !dbg !711

13:                                               ; preds = %10
  %14 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !712
  tail call void @Heap_Free(ptr noundef %14) #20, !dbg !714
  store ptr addrspace(271) null, ptr @gFontStyleStack, align 4, !dbg !715
  br label %15, !dbg !716

15:                                               ; preds = %13, %10
  %16 = load ptr addrspace(271), ptr @gFontCmds, align 4, !dbg !717
  %17 = icmp eq ptr addrspace(271) %16, null, !dbg !719
  br i1 %17, label %20, label %18, !dbg !720

18:                                               ; preds = %15
  %19 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !721
  tail call void @Heap_Free(ptr noundef %19) #20, !dbg !723
  store ptr addrspace(271) null, ptr @gFontCmds, align 4, !dbg !724
  br label %20, !dbg !725

20:                                               ; preds = %18, %15
  store i32 0, ptr @gFontReady, align 4, !dbg !726
  store i32 0, ptr @gFontEnabled, align 4, !dbg !727
  ret void, !dbg !728
}

; Function Attrs: noimplicitfloat
declare !dbg !729 dso_local void @Heap_Free(ptr noundef) local_unnamed_addr #3

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @Font_DrawCharNow(ptr noundef captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef captures(none) %2, ptr noundef captures(none) %3, i16 noundef %4) local_unnamed_addr #8 !dbg !732 {
    #dbg_value(ptr %0, !736, !DIExpression(), !741)
    #dbg_value(ptr %1, !737, !DIExpression(), !741)
    #dbg_value(ptr %2, !738, !DIExpression(), !741)
    #dbg_value(ptr %3, !739, !DIExpression(), !741)
    #dbg_value(i16 %4, !740, !DIExpression(), !741)
  switch i16 %4, label %6 [
    i16 0, label %8
    i16 13, label %8
    i16 10, label %8
  ], !dbg !742

6:                                                ; preds = %5
  %7 = tail call i32 @Font_DrawChar(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3, i16 noundef %4, ptr noundef null) #21, !dbg !744
  br label %8, !dbg !746

8:                                                ; preds = %5, %5, %5, %6
  %9 = phi i32 [ undef, %5 ], [ %7, %6 ], [ undef, %5 ], [ undef, %5 ]
  ret i32 %9, !dbg !747
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local range(i32 0, 2) i32 @Font_IsNewline(i16 noundef %0) local_unnamed_addr #0 !dbg !748 {
    #dbg_value(i16 %0, !752, !DIExpression(), !754)
    #dbg_value(i32 0, !753, !DIExpression(), !754)
  %2 = icmp eq i16 %0, 10, !dbg !755
  %3 = icmp eq i16 %0, 13
  %4 = or i1 %2, %3, !dbg !757
  %5 = zext i1 %4 to i32, !dbg !757
    #dbg_value(i32 %5, !753, !DIExpression(), !754)
  ret i32 %5, !dbg !758
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @Font_DrawChar(ptr noundef captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef captures(none) %2, ptr noundef captures(none) %3, i16 noundef %4, ptr noundef readonly captures(none) %5) local_unnamed_addr #8 !dbg !759 {
    #dbg_value(ptr %0, !763, !DIExpression(), !770)
    #dbg_value(ptr %1, !764, !DIExpression(), !770)
    #dbg_value(ptr %2, !765, !DIExpression(), !770)
    #dbg_value(ptr %3, !766, !DIExpression(), !770)
    #dbg_value(i16 %4, !767, !DIExpression(), !770)
    #dbg_value(ptr %5, !768, !DIExpression(), !770)
    #dbg_value(i32 0, !769, !DIExpression(), !770)
  switch i16 %4, label %37 [
    i16 0, label %43
    i16 13, label %7
    i16 10, label %7
  ], !dbg !771

7:                                                ; preds = %6, %6
  %8 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !773
  %9 = load i16, ptr %8, align 4, !dbg !773
  %10 = sext i16 %9 to i32, !dbg !776
    #dbg_value(ptr %1, !777, !DIExpression(), !784)
    #dbg_value(i32 %10, !782, !DIExpression(), !784)
    #dbg_value(ptr %5, !783, !DIExpression(), !784)
  %11 = getelementptr inbounds nuw i8, ptr %1, i64 60, !dbg !786
  %12 = load i32, ptr %11, align 4, !dbg !787
  switch i32 %12, label %20 [
    i32 1, label %13
    i32 2, label %17
  ], !dbg !788

13:                                               ; preds = %7
  %14 = tail call i32 @Font_MeasureLine(ptr noundef nonnull readonly %1, ptr noundef readonly %5) #21, !dbg !789
  %15 = sdiv i32 %14, -2, !dbg !791
  %16 = add nsw i32 %15, %10, !dbg !792
    #dbg_value(i32 %16, !782, !DIExpression(), !784)
  br label %20, !dbg !793

17:                                               ; preds = %7
  %18 = tail call i32 @Font_MeasureLine(ptr noundef nonnull readonly %1, ptr noundef readonly %5) #21, !dbg !794
  %19 = sub nsw i32 %10, %18, !dbg !795
    #dbg_value(i32 %19, !782, !DIExpression(), !784)
  br label %20, !dbg !796

20:                                               ; preds = %7, %13, %17
  %21 = phi i32 [ %10, %7 ], [ %16, %13 ], [ %19, %17 ]
    #dbg_value(i32 %21, !782, !DIExpression(), !784)
  store i32 %21, ptr %2, align 4, !dbg !797
  %22 = load i32, ptr @gFontLineHeight, align 4, !dbg !798
  %23 = getelementptr inbounds nuw i8, ptr %1, i64 26, !dbg !799
  %24 = load i16, ptr %23, align 2, !dbg !799
  %25 = zext i16 %24 to i32, !dbg !800
  %26 = add nsw i32 %22, %25, !dbg !801
  %27 = sitofp i32 %26 to float, !dbg !802
  %28 = getelementptr inbounds nuw i8, ptr %1, i64 20, !dbg !803
  %29 = load float, ptr %28, align 4, !dbg !803
  %30 = fmul float %29, %27, !dbg !804
  %31 = fptosi float %30 to i32, !dbg !805
  %32 = load i32, ptr %3, align 4, !dbg !806
  %33 = add nsw i32 %32, %31, !dbg !807
  store i32 %33, ptr %3, align 4, !dbg !808
  %34 = getelementptr inbounds nuw i8, ptr %1, i64 64, !dbg !809
  %35 = load i32, ptr %34, align 4, !dbg !809
  %36 = and i32 %35, 1, !dbg !811
  br label %43, !dbg !812

37:                                               ; preds = %6
  %38 = load i32, ptr %2, align 4, !dbg !813
  %39 = load i32, ptr %3, align 4, !dbg !815
  %40 = tail call i32 @Font_DrawGlyph(ptr noundef %0, ptr noundef %1, i32 noundef %38, i32 noundef %39, i16 noundef %4) #21, !dbg !816
  %41 = load i32, ptr %2, align 4, !dbg !817
  %42 = add nsw i32 %41, %40, !dbg !818
  store i32 %42, ptr %2, align 4, !dbg !819
  br label %43

43:                                               ; preds = %6, %20, %37
  %44 = phi i32 [ 0, %37 ], [ 1, %6 ], [ %36, %20 ], !dbg !770
    #dbg_value(i32 %44, !769, !DIExpression(), !770)
  ret i32 %44, !dbg !820
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Font_FlushAll() local_unnamed_addr #2 !dbg !821 {
  tail call void @Font_Flush(i32 noundef 0) #21, !dbg !822
  ret void, !dbg !823
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Font_Flush(i32 noundef %0) local_unnamed_addr #2 !dbg !824 {
  %2 = alloca ptr addrspace(271), align 4, !DIAssignID !834
    #dbg_assign(i1 poison, !827, !DIExpression(), !834, ptr %2, !DIExpression(), !835)
    #dbg_value(i32 %0, !826, !DIExpression(), !835)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #22, !dbg !836
    #dbg_value(i32 14392, !829, !DIExpression(), !835)
  %3 = load i32, ptr @gFontReady, align 4, !dbg !837
  %4 = icmp ne i32 %3, 0, !dbg !839
  %5 = load i32, ptr @gFontEnabled, align 4
  %6 = icmp ne i32 %5, 0
  %7 = select i1 %4, i1 %6, i1 false, !dbg !840
  %8 = load i32, ptr @gFontCmdCount, align 4
  %9 = icmp slt i32 %0, %8
  %10 = select i1 %7, i1 %9, i1 false, !dbg !840
  br i1 %10, label %11, label %140, !dbg !840

11:                                               ; preds = %1
  %12 = load ptr addrspace(271), ptr @gFontSlots, align 4, !dbg !841
    #dbg_value(ptr addrspace(271) %12, !830, !DIExpression(), !835)
    #dbg_value(i32 0, !833, !DIExpression(), !835)
  br label %13, !dbg !843

13:                                               ; preds = %11, %37
  %14 = phi i32 [ 0, %11 ], [ %38, %37 ]
  %15 = phi ptr addrspace(271) [ %12, %11 ], [ %39, %37 ]
    #dbg_value(i32 %14, !833, !DIExpression(), !835)
    #dbg_value(ptr addrspace(271) %15, !830, !DIExpression(), !835)
  %16 = load ptr addrspace(271), ptr addrspace(271) %15, align 4, !dbg !844
  %17 = icmp eq ptr addrspace(271) %16, null, !dbg !848
  br i1 %17, label %37, label %18, !dbg !849

18:                                               ; preds = %13
  %19 = addrspacecast ptr addrspace(271) %15 to ptr, !dbg !850
    #dbg_value(ptr %19, !441, !DIExpression(), !852)
  %20 = getelementptr inbounds nuw i8, ptr %19, i64 4, !dbg !854
  %21 = load i32, ptr %20, align 4, !dbg !854
  %22 = getelementptr inbounds nuw i8, ptr %19, i64 8, !dbg !855
  %23 = load i32, ptr %22, align 4, !dbg !855
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 20, !dbg !856
  %25 = load ptr addrspace(271), ptr addrspace(271) %24, align 4, !dbg !856
  %26 = addrspacecast ptr addrspace(271) %25 to ptr, !dbg !857
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 24, !dbg !858
  %28 = load i32, ptr addrspace(271) %27, align 4, !dbg !858
  %29 = getelementptr inbounds nuw i8, ptr %19, i64 16, !dbg !859
  %30 = load i32, ptr %29, align 4, !dbg !859
  tail call void @MenuText_RegisterGlyphs(i32 noundef %21, i32 noundef %23, ptr noundef %26, i32 noundef %28, i32 noundef %30) #20, !dbg !860
  %31 = load ptr addrspace(271), ptr %19, align 4, !dbg !861
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 12, !dbg !862
  %33 = load ptr addrspace(271), ptr addrspace(271) %32, align 4, !dbg !862
  %34 = addrspacecast ptr addrspace(271) %33 to ptr, !dbg !863
  %35 = load i32, ptr %20, align 4, !dbg !864
  %36 = load i32, ptr %22, align 4, !dbg !865
  tail call void @Tex_Upload(ptr noundef %34, i32 noundef %35, i32 noundef %36) #20, !dbg !866
  br label %37, !dbg !867

37:                                               ; preds = %13, %18
  %38 = add nuw nsw i32 %14, 1, !dbg !868
    #dbg_value(i32 %38, !833, !DIExpression(), !835)
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 20, !dbg !869
    #dbg_value(ptr addrspace(271) %39, !830, !DIExpression(), !835)
  %40 = icmp eq i32 %38, 7, !dbg !870
  br i1 %40, label %41, label %13, !dbg !871, !llvm.loop !872

41:                                               ; preds = %37
    #dbg_value(!DIArgList(ptr addrspace(271) poison, i32 poison), !831, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 84, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !835)
    #dbg_value(i32 %0, !833, !DIExpression(), !835)
    #dbg_value(i32 14392, !829, !DIExpression(), !835)
  %42 = load i32, ptr @gFontCmdCount, align 4, !dbg !875
  %43 = icmp slt i32 %0, %42, !dbg !877
  br i1 %43, label %44, label %66, !dbg !878

44:                                               ; preds = %41
  %45 = load ptr addrspace(271), ptr @gFontCmds, align 4, !dbg !879
    #dbg_value(!DIArgList(ptr addrspace(271) %45, i32 %0), !831, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 84, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !835)
  %46 = getelementptr inbounds %struct.FontCmd, ptr addrspace(271) %45, i32 %0, !dbg !880
    #dbg_value(ptr addrspace(271) %46, !831, !DIExpression(), !835)
  br label %47, !dbg !881

47:                                               ; preds = %44, %60
  %48 = phi i32 [ %61, %60 ], [ %42, %44 ]
  %49 = phi i32 [ %63, %60 ], [ %0, %44 ]
  %50 = phi ptr addrspace(271) [ %64, %60 ], [ %46, %44 ]
  %51 = phi i32 [ %62, %60 ], [ 14392, %44 ]
    #dbg_value(i32 %49, !833, !DIExpression(), !835)
    #dbg_value(ptr addrspace(271) %50, !831, !DIExpression(), !835)
    #dbg_value(i32 %51, !829, !DIExpression(), !835)
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 68, !dbg !882
  %53 = load ptr addrspace(271), ptr addrspace(271) %52, align 4, !dbg !882
  %54 = icmp eq ptr addrspace(271) %53, null, !dbg !885
  br i1 %54, label %60, label %55, !dbg !886

55:                                               ; preds = %47
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 76, !dbg !887
  store i32 %51, ptr addrspace(271) %56, align 4, !dbg !889
  %p32fix.1 = addrspacecast ptr addrspace(271) %53 to ptr
  %57 = tail call i32 %p32fix.1(i32 noundef %51) #20, !dbg !890
  %58 = add nsw i32 %57, %51, !dbg !891
    #dbg_value(i32 %58, !829, !DIExpression(), !835)
  %59 = load i32, ptr @gFontCmdCount, align 4, !dbg !875
  br label %60, !dbg !892

60:                                               ; preds = %47, %55
  %61 = phi i32 [ %59, %55 ], [ %48, %47 ], !dbg !875
  %62 = phi i32 [ %58, %55 ], [ %51, %47 ], !dbg !835
    #dbg_value(i32 %62, !829, !DIExpression(), !835)
  %63 = add nsw i32 %49, 1, !dbg !893
    #dbg_value(i32 %63, !833, !DIExpression(), !835)
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 84, !dbg !894
    #dbg_value(ptr addrspace(271) %64, !831, !DIExpression(), !835)
  %65 = icmp slt i32 %63, %61, !dbg !895
  br i1 %65, label %47, label %66, !dbg !896, !llvm.loop !897

66:                                               ; preds = %60, %41
    #dbg_value(ptr %2, !189, !DIExpression(), !899)
  %67 = tail call ptr @Dma_BeginDirect() #20, !dbg !901
  %68 = addrspacecast ptr %67 to ptr addrspace(271), !dbg !902
  store ptr addrspace(271) %68, ptr %2, align 4, !dbg !903, !DIAssignID !904
    #dbg_assign(ptr addrspace(271) %68, !827, !DIExpression(), !904, ptr %2, !DIExpression(), !835)
  call void @Gfx_PutDefaultEnv(ptr noundef nonnull %2) #20, !dbg !905
  %69 = load ptr addrspace(271), ptr %2, align 4, !dbg !906
  store i64 1152921504606879749, ptr addrspace(271) %69, align 8, !dbg !907
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 8, !dbg !908
  store i64 14, ptr addrspace(271) %70, align 8, !dbg !909
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 16, !dbg !910
    #dbg_assign(ptr addrspace(271) %71, !827, !DIExpression(), !911, ptr %2, !DIExpression(), !835)
  store i64 0, ptr addrspace(271) %71, align 8, !dbg !912
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 24, !dbg !913
  store i64 8, ptr addrspace(271) %72, align 8, !dbg !914
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 32, !dbg !915
    #dbg_assign(ptr addrspace(271) %73, !827, !DIExpression(), !916, ptr %2, !DIExpression(), !835)
  store i64 0, ptr addrspace(271) %73, align 8, !dbg !917
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 40, !dbg !918
  store i64 71, ptr addrspace(271) %74, align 8, !dbg !919
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 48, !dbg !920
    #dbg_assign(ptr addrspace(271) %75, !827, !DIExpression(), !921, ptr %2, !DIExpression(), !835)
  store i64 549755846784, ptr addrspace(271) %75, align 8, !dbg !922
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 56, !dbg !923
  store i64 59, ptr addrspace(271) %76, align 8, !dbg !924
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 64, !dbg !925
    #dbg_assign(ptr addrspace(271) %77, !827, !DIExpression(), !926, ptr %2, !DIExpression(), !835)
  store i64 5117051104, ptr addrspace(271) %77, align 8, !dbg !927
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 72, !dbg !928
  store i64 78, ptr addrspace(271) %78, align 8, !dbg !929
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 80, !dbg !930
    #dbg_assign(ptr addrspace(271) %79, !827, !DIExpression(), !931, ptr %2, !DIExpression(), !835)
  store i64 342, ptr addrspace(271) %79, align 8, !dbg !932
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 88, !dbg !933
  store i64 0, ptr addrspace(271) %80, align 8, !dbg !934
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 96, !dbg !935
  store ptr addrspace(271) %81, ptr %2, align 4, !dbg !936, !DIAssignID !937
    #dbg_assign(ptr addrspace(271) %81, !827, !DIExpression(), !937, ptr %2, !DIExpression(), !835)
    #dbg_value(!DIArgList(ptr addrspace(271) poison, i32 poison), !831, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 84, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !835)
    #dbg_value(i32 %0, !833, !DIExpression(), !835)
  %82 = load i32, ptr @gFontCmdCount, align 4, !dbg !938
  %83 = icmp slt i32 %0, %82, !dbg !940
  br i1 %83, label %84, label %135, !dbg !941

84:                                               ; preds = %66
  %85 = load ptr addrspace(271), ptr @gFontCmds, align 4, !dbg !942
    #dbg_value(!DIArgList(ptr addrspace(271) %85, i32 %0), !831, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 84, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !835)
  %86 = getelementptr inbounds %struct.FontCmd, ptr addrspace(271) %85, i32 %0, !dbg !943
    #dbg_value(ptr addrspace(271) %86, !831, !DIExpression(), !835)
  br label %87, !dbg !944

87:                                               ; preds = %84, %87
  %88 = phi i32 [ %129, %87 ], [ %0, %84 ]
  %89 = phi ptr addrspace(271) [ %130, %87 ], [ %86, %84 ]
    #dbg_value(i32 %88, !833, !DIExpression(), !835)
    #dbg_value(ptr addrspace(271) %89, !831, !DIExpression(), !835)
  %90 = addrspacecast ptr addrspace(271) %89 to ptr, !dbg !945
    #dbg_value(ptr %2, !339, !DIExpression(), !947)
    #dbg_value(ptr %90, !340, !DIExpression(), !947)
  %91 = getelementptr inbounds nuw i8, ptr %90, i64 48, !dbg !949
  %92 = load i16, ptr %91, align 4, !dbg !950
    #dbg_value(i16 %92, !341, !DIExpression(DW_OP_LLVM_convert, 16, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !947)
  %93 = getelementptr inbounds nuw i8, ptr %90, i64 50, !dbg !951
  %94 = load i16, ptr %93, align 2, !dbg !952
    #dbg_value(i16 %94, !342, !DIExpression(DW_OP_LLVM_convert, 16, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !947)
  %95 = getelementptr inbounds nuw i8, ptr %90, i64 52, !dbg !953
  %96 = load i16, ptr %95, align 4, !dbg !953
  %97 = zext i16 %96 to i64, !dbg !954
    #dbg_value(i16 %96, !343, !DIExpression(DW_OP_LLVM_convert, 16, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !947)
  %98 = getelementptr inbounds nuw i8, ptr %90, i64 54, !dbg !955
  %99 = load i16, ptr %98, align 2, !dbg !955
  %100 = zext i16 %99 to i64, !dbg !956
    #dbg_value(i16 %99, !344, !DIExpression(DW_OP_LLVM_convert, 16, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !947)
  %101 = load ptr addrspace(271), ptr %2, align 4, !dbg !957
  store i64 1152921504606879745, ptr addrspace(271) %101, align 8, !dbg !958
  %102 = getelementptr inbounds nuw i8, ptr addrspace(271) %101, i32 8, !dbg !959
  store i64 14, ptr addrspace(271) %102, align 8, !dbg !960
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %101, i32 16, !dbg !961
    #dbg_assign(ptr addrspace(271) %103, !827, !DIExpression(), !962, ptr %2, !DIExpression(), !835)
  %104 = zext i16 %92 to i64, !dbg !963
  %105 = shl nuw nsw i64 %97, 16, !dbg !964
  %106 = add nsw i64 %105, -65536, !dbg !964
  %107 = or disjoint i64 %106, %104, !dbg !965
  %108 = zext i16 %94 to i64, !dbg !966
  %109 = shl nuw nsw i64 %108, 32, !dbg !967
  %110 = or i64 %107, %109, !dbg !968
  %111 = shl nuw i64 %100, 48, !dbg !969
  %112 = add i64 %111, -281474976710656, !dbg !969
  %113 = or i64 %110, %112, !dbg !970
  store i64 %113, ptr addrspace(271) %103, align 8, !dbg !971
  %114 = getelementptr inbounds nuw i8, ptr addrspace(271) %101, i32 24, !dbg !972
  store i64 64, ptr addrspace(271) %114, align 8, !dbg !973
  %115 = getelementptr inbounds nuw i8, ptr addrspace(271) %101, i32 32, !dbg !974
    #dbg_assign(ptr addrspace(271) %115, !827, !DIExpression(), !975, ptr %2, !DIExpression(), !835)
    #dbg_value(ptr %2, !382, !DIExpression(), !976)
    #dbg_value(ptr poison, !383, !DIExpression(), !976)
    #dbg_value(ptr addrspace(271) %115, !828, !DIExpression(), !835)
  store i64 7205759403792826368, ptr addrspace(271) %115, align 8, !dbg !978
  %116 = getelementptr inbounds nuw i8, ptr addrspace(271) %101, i32 40, !dbg !979
  store i64 5460758, ptr addrspace(271) %116, align 8, !dbg !980
  %117 = getelementptr inbounds nuw i8, ptr addrspace(271) %101, i32 48, !dbg !981
  store ptr addrspace(271) %117, ptr %2, align 4, !dbg !982, !DIAssignID !983
    #dbg_assign(ptr addrspace(271) %117, !827, !DIExpression(), !983, ptr %2, !DIExpression(), !835)
  call void @Font_DrawCmd(ptr noundef nonnull %2, ptr noundef %90) #21, !dbg !984
    #dbg_value(ptr %2, !397, !DIExpression(), !985)
    #dbg_value(ptr poison, !398, !DIExpression(), !985)
  %118 = load ptr addrspace(271), ptr %2, align 4, !dbg !987
  %119 = ptrtoint ptr addrspace(271) %118 to i32, !dbg !988
  %120 = zext i32 %119 to i64, !dbg !988
  %121 = ptrtoint ptr addrspace(271) %115 to i32, !dbg !988
  %122 = zext i32 %121 to i64, !dbg !988
  %123 = sub nsw i64 %120, %122, !dbg !988
  %124 = lshr exact i64 %123, 3, !dbg !988
  %125 = trunc i64 %124 to i32, !dbg !989
  %126 = add i32 %125, -2, !dbg !989
  %127 = sdiv i32 %126, 6, !dbg !989
  %128 = trunc i32 %127 to i16, !dbg !990
  store i16 %128, ptr addrspace(271) %115, align 8, !dbg !991
  %129 = add nsw i32 %88, 1, !dbg !992
    #dbg_value(i32 %129, !833, !DIExpression(), !835)
  %130 = getelementptr inbounds nuw i8, ptr addrspace(271) %89, i32 84, !dbg !993
    #dbg_value(ptr addrspace(271) %130, !831, !DIExpression(), !835)
  %131 = load i32, ptr @gFontCmdCount, align 4, !dbg !938
  %132 = icmp slt i32 %129, %131, !dbg !994
  br i1 %132, label %87, label %133, !dbg !995, !llvm.loop !996

133:                                              ; preds = %87
  %134 = load ptr addrspace(271), ptr %2, align 4, !dbg !998
  br label %135, !dbg !998

135:                                              ; preds = %133, %66
  %136 = phi ptr addrspace(271) [ %134, %133 ], [ %81, %66 ], !dbg !998
    #dbg_value(ptr %2, !246, !DIExpression(), !1000)
  %137 = addrspacecast ptr addrspace(271) %136 to ptr, !dbg !1001
  call void @Dma_EndDirect(ptr noundef %137) #20, !dbg !1002
  %138 = load i32, ptr @gFontCursor, align 4, !dbg !1003
  store i32 %138, ptr getelementptr inbounds nuw (i8, ptr @gFontCursor, i64 8), align 4, !dbg !1006
  %139 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gFontCursor, i64 4), align 4, !dbg !1007
  store i32 %139, ptr getelementptr inbounds nuw (i8, ptr @gFontCursor, i64 12), align 4, !dbg !1008
    #dbg_value(i32 %0, !1009, !DIExpression(), !1012)
  store i32 %0, ptr @gFontCmdCount, align 4, !dbg !1014
  br label %140, !dbg !1015

140:                                              ; preds = %135, %1
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #22, !dbg !1016
  ret void, !dbg !1017
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Font_DrawCmd(ptr noundef %0, ptr noundef %1) local_unnamed_addr #2 !dbg !1018 {
  %3 = alloca %struct.FontCmd, align 4, !DIAssignID !1031
    #dbg_assign(i1 poison, !1022, !DIExpression(), !1031, ptr %3, !DIExpression(), !1032)
  %4 = alloca i32, align 4, !DIAssignID !1033
    #dbg_assign(i1 poison, !1023, !DIExpression(), !1033, ptr %4, !DIExpression(), !1032)
  %5 = alloca i32, align 4, !DIAssignID !1034
    #dbg_assign(i1 poison, !1024, !DIExpression(), !1034, ptr %5, !DIExpression(), !1032)
  %6 = alloca ptr addrspace(271), align 4, !DIAssignID !1035
    #dbg_assign(i1 poison, !1025, !DIExpression(), !1035, ptr %6, !DIExpression(), !1032)
    #dbg_value(ptr %0, !1020, !DIExpression(), !1032)
    #dbg_value(ptr %1, !1021, !DIExpression(), !1032)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #22, !dbg !1036
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #22, !dbg !1037
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #22, !dbg !1038
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #22, !dbg !1039
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !1040
  %8 = load i16, ptr %7, align 4, !dbg !1041
  %9 = sext i16 %8 to i32, !dbg !1042
    #dbg_assign(i32 %9, !1023, !DIExpression(), !1043, ptr %4, !DIExpression(), !1032)
  %10 = getelementptr inbounds nuw i8, ptr %1, i64 10, !dbg !1044
  %11 = load i16, ptr %10, align 2, !dbg !1045
  %12 = sext i16 %11 to i32, !dbg !1046
  store i32 %12, ptr %5, align 4, !dbg !1047, !DIAssignID !1048
    #dbg_assign(i32 %12, !1024, !DIExpression(), !1048, ptr %5, !DIExpression(), !1032)
  %13 = load i32, ptr %1, align 4, !dbg !1049
    #dbg_value(i32 %13, !1026, !DIExpression(), !1032)
  %14 = getelementptr inbounds nuw i8, ptr %1, i64 76, !dbg !1050
  %15 = load i32, ptr %14, align 4, !dbg !1051
    #dbg_value(i32 %15, !1027, !DIExpression(), !1032)
  %16 = icmp eq ptr %0, null, !dbg !1052
  br i1 %16, label %135, label %17, !dbg !1054

17:                                               ; preds = %2
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(84) %3, ptr noundef nonnull align 4 dereferenceable(84) %1, i64 84, i1 false), !dbg !1055, !DIAssignID !1057
    #dbg_assign(i1 poison, !1022, !DIExpression(), !1057, ptr %3, !DIExpression(), !1032)
  switch i32 %13, label %135 [
    i32 0, label %18
    i32 1, label %18
    i32 2, label %60
    i32 3, label %60
    i32 4, label %76
  ], !dbg !1058

18:                                               ; preds = %17, %17
  %19 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !1059
  %20 = load i32, ptr %19, align 4, !dbg !1061
  %21 = inttoptr i32 %20 to ptr addrspace(271), !dbg !1062
  store ptr addrspace(271) %21, ptr %6, align 4, !dbg !1063, !DIAssignID !1064
    #dbg_assign(ptr addrspace(271) %21, !1025, !DIExpression(), !1064, ptr %6, !DIExpression(), !1032)
  %22 = addrspacecast ptr addrspace(271) %21 to ptr, !dbg !1065
    #dbg_value(ptr %1, !777, !DIExpression(), !1066)
    #dbg_value(i32 %9, !782, !DIExpression(), !1066)
    #dbg_value(ptr %22, !783, !DIExpression(), !1066)
  %23 = getelementptr inbounds nuw i8, ptr %1, i64 60, !dbg !1068
  %24 = load i32, ptr %23, align 4, !dbg !1069
  switch i32 %24, label %32 [
    i32 1, label %25
    i32 2, label %29
  ], !dbg !1070

25:                                               ; preds = %18
  %26 = tail call i32 @Font_MeasureLine(ptr noundef nonnull readonly %1, ptr noundef readonly %22) #21, !dbg !1071
  %27 = sdiv i32 %26, -2, !dbg !1072
  %28 = add nsw i32 %27, %9, !dbg !1073
    #dbg_value(i32 %28, !782, !DIExpression(), !1066)
  br label %32, !dbg !1074

29:                                               ; preds = %18
  %30 = tail call i32 @Font_MeasureLine(ptr noundef nonnull readonly %1, ptr noundef readonly %22) #21, !dbg !1075
  %31 = sub nsw i32 %9, %30, !dbg !1076
    #dbg_value(i32 %31, !782, !DIExpression(), !1066)
  br label %32, !dbg !1077

32:                                               ; preds = %18, %25, %29
  %33 = phi i32 [ %9, %18 ], [ %28, %25 ], [ %31, %29 ]
    #dbg_value(i32 %33, !782, !DIExpression(), !1066)
  store i32 %33, ptr %4, align 4, !dbg !1078, !DIAssignID !1079
    #dbg_assign(i32 %33, !1023, !DIExpression(), !1079, ptr %4, !DIExpression(), !1032)
  %34 = icmp eq i32 %13, 0
  %35 = icmp eq i32 %13, 1
  %36 = getelementptr inbounds nuw i8, ptr %1, i64 72
  %37 = select i1 %35, i32 1, i32 2
  br label %38, !dbg !1080

38:                                               ; preds = %53, %32
  br i1 %34, label %39, label %46, !dbg !1081

39:                                               ; preds = %38
  %40 = load ptr addrspace(271), ptr %36, align 4, !dbg !1084
  %41 = icmp eq ptr addrspace(271) %40, null, !dbg !1085
  br i1 %41, label %43, label %42, !dbg !1086

42:                                               ; preds = %39
  %p32fix.2 = addrspacecast ptr addrspace(271) %40 to ptr
  call void %p32fix.2(ptr noundef nonnull %0, ptr noundef nonnull %1, ptr noundef nonnull %3, ptr noundef nonnull %4, ptr noundef nonnull %5, ptr noundef nonnull %6, i32 noundef %15, i32 noundef 1) #20, !dbg !1087
  br label %43, !dbg !1089

43:                                               ; preds = %42, %39
  %44 = load ptr addrspace(271), ptr %6, align 4, !dbg !1090
    #dbg_value(i32 %13, !1091, !DIExpression(), !1097)
    #dbg_value(ptr poison, !1096, !DIExpression(), !1097)
  %45 = load i16, ptr addrspace(271) %44, align 2, !dbg !1099
  br label %53, !dbg !1101

46:                                               ; preds = %38
  %47 = load ptr addrspace(271), ptr %6, align 4, !dbg !1090
    #dbg_value(i32 %13, !1091, !DIExpression(), !1097)
    #dbg_value(ptr poison, !1096, !DIExpression(), !1097)
  br i1 %35, label %48, label %51, !dbg !1102

48:                                               ; preds = %46
  %49 = load i8, ptr addrspace(271) %47, align 1, !dbg !1103
  %50 = sext i8 %49 to i16, !dbg !1104
  br label %53, !dbg !1105

51:                                               ; preds = %46
  %52 = load i16, ptr addrspace(271) %47, align 2, !dbg !1106
  br label %53, !dbg !1107

53:                                               ; preds = %43, %48, %51
  %54 = phi ptr addrspace(271) [ %47, %51 ], [ %44, %43 ], [ %47, %48 ]
  %55 = phi i16 [ %52, %51 ], [ %45, %43 ], [ %50, %48 ], !dbg !1108
    #dbg_value(i16 %55, !1028, !DIExpression(), !1032)
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %54, i32 %37, !dbg !1109
  store ptr addrspace(271) %56, ptr %6, align 4, !dbg !1110, !DIAssignID !1111
    #dbg_assign(ptr addrspace(271) %56, !1025, !DIExpression(), !1111, ptr %6, !DIExpression(), !1032)
  %57 = addrspacecast ptr addrspace(271) %56 to ptr, !dbg !1112
  %58 = call i32 @Font_DrawChar(ptr noundef nonnull %0, ptr noundef nonnull %1, ptr noundef nonnull %4, ptr noundef nonnull %5, i16 noundef %55, ptr noundef %57) #21, !dbg !1113
  %59 = icmp eq i32 %58, 0, !dbg !1114
  br i1 %59, label %38, label %135, !dbg !1115, !llvm.loop !1116

60:                                               ; preds = %17, %17
  %61 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !1118
  %62 = load i32, ptr %61, align 4, !dbg !1119
  %63 = trunc i32 %62 to i16, !dbg !1120
    #dbg_value(i16 %63, !1028, !DIExpression(), !1032)
    #dbg_value(ptr %1, !777, !DIExpression(), !1121)
    #dbg_value(i32 %9, !782, !DIExpression(), !1121)
    #dbg_value(ptr null, !783, !DIExpression(), !1121)
  %64 = getelementptr inbounds nuw i8, ptr %1, i64 60, !dbg !1123
  %65 = load i32, ptr %64, align 4, !dbg !1124
  switch i32 %65, label %73 [
    i32 1, label %66
    i32 2, label %70
  ], !dbg !1125

66:                                               ; preds = %60
  %67 = tail call i32 @Font_MeasureLine(ptr noundef nonnull readonly %1, ptr noundef null) #21, !dbg !1126
  %68 = sdiv i32 %67, -2, !dbg !1127
  %69 = add nsw i32 %68, %9, !dbg !1128
    #dbg_value(i32 %69, !782, !DIExpression(), !1121)
  br label %73, !dbg !1129

70:                                               ; preds = %60
  %71 = tail call i32 @Font_MeasureLine(ptr noundef nonnull readonly %1, ptr noundef null) #21, !dbg !1130
  %72 = sub nsw i32 %9, %71, !dbg !1131
    #dbg_value(i32 %72, !782, !DIExpression(), !1121)
  br label %73, !dbg !1132

73:                                               ; preds = %60, %66, %70
  %74 = phi i32 [ %9, %60 ], [ %69, %66 ], [ %72, %70 ]
    #dbg_value(i32 %74, !782, !DIExpression(), !1121)
  store i32 %74, ptr %4, align 4, !dbg !1133, !DIAssignID !1134
    #dbg_assign(i32 %74, !1023, !DIExpression(), !1134, ptr %4, !DIExpression(), !1032)
  %75 = call i32 @Font_DrawChar(ptr noundef nonnull %0, ptr noundef nonnull %1, ptr noundef nonnull %4, ptr noundef nonnull %5, i16 noundef %63, ptr noundef null) #21, !dbg !1135
  br label %135, !dbg !1136

76:                                               ; preds = %17
    #dbg_value(ptr %1, !777, !DIExpression(), !1137)
    #dbg_value(i32 %9, !782, !DIExpression(), !1137)
    #dbg_value(ptr null, !783, !DIExpression(), !1137)
  %77 = getelementptr inbounds nuw i8, ptr %1, i64 60, !dbg !1139
  %78 = load i32, ptr %77, align 4, !dbg !1140
  switch i32 %78, label %86 [
    i32 1, label %79
    i32 2, label %83
  ], !dbg !1141

79:                                               ; preds = %76
  %80 = tail call i32 @Font_MeasureLine(ptr noundef nonnull readonly %1, ptr noundef null) #21, !dbg !1142
  %81 = sdiv i32 %80, -2, !dbg !1143
  %82 = add nsw i32 %81, %9, !dbg !1144
    #dbg_value(i32 %82, !782, !DIExpression(), !1137)
  br label %86, !dbg !1145

83:                                               ; preds = %76
  %84 = tail call i32 @Font_MeasureLine(ptr noundef nonnull readonly %1, ptr noundef null) #21, !dbg !1146
  %85 = sub nsw i32 %9, %84, !dbg !1147
    #dbg_value(i32 %85, !782, !DIExpression(), !1137)
  br label %86, !dbg !1148

86:                                               ; preds = %76, %79, %83
  %87 = phi i32 [ %9, %76 ], [ %82, %79 ], [ %85, %83 ]
    #dbg_value(i32 %87, !782, !DIExpression(), !1137)
  store i32 %87, ptr %4, align 4, !dbg !1149, !DIAssignID !1150
    #dbg_assign(i32 %87, !1023, !DIExpression(), !1150, ptr %4, !DIExpression(), !1032)
  %88 = getelementptr inbounds nuw i8, ptr %1, i64 14, !dbg !1151
  %89 = load i16, ptr %88, align 2, !dbg !1151
    #dbg_value(i16 %89, !1152, !DIExpression(DW_OP_LLVM_convert, 16, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !1157)
    #dbg_value(i32 1, !1155, !DIExpression(), !1157)
    #dbg_value(i32 1, !1156, !DIExpression(), !1157)
  %90 = icmp sgt i16 %89, 1, !dbg !1159
  br i1 %90, label %91, label %105, !dbg !1161

91:                                               ; preds = %86
  %92 = sext i16 %89 to i32, !dbg !1162
    #dbg_value(i32 %92, !1152, !DIExpression(), !1157)
  %93 = add nsw i32 %92, -1, !dbg !1163
  %94 = add nsw i32 %92, -2, !dbg !1163
  %95 = and i32 %93, 7, !dbg !1163
  %96 = icmp ult i32 %94, 7, !dbg !1163
  br i1 %96, label %109, label %97, !dbg !1163

97:                                               ; preds = %91
  %98 = and i32 %93, -8, !dbg !1163
  br label %99, !dbg !1163

99:                                               ; preds = %99, %97
  %100 = phi i32 [ 1, %97 ], [ %102, %99 ]
  %101 = phi i32 [ 0, %97 ], [ %103, %99 ]
    #dbg_value(i32 poison, !1156, !DIExpression(), !1157)
    #dbg_value(i32 %100, !1155, !DIExpression(), !1157)
    #dbg_value(i32 %100, !1155, !DIExpression(DW_OP_constu, 10, DW_OP_mul, DW_OP_stack_value), !1157)
    #dbg_value(i32 poison, !1156, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1157)
    #dbg_value(i32 %100, !1155, !DIExpression(DW_OP_constu, 100, DW_OP_mul, DW_OP_stack_value), !1157)
    #dbg_value(i32 poison, !1156, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !1157)
    #dbg_value(i32 %100, !1155, !DIExpression(DW_OP_constu, 1000, DW_OP_mul, DW_OP_stack_value), !1157)
    #dbg_value(i32 poison, !1156, !DIExpression(DW_OP_plus_uconst, 3, DW_OP_stack_value), !1157)
    #dbg_value(i32 %100, !1155, !DIExpression(DW_OP_constu, 10000, DW_OP_mul, DW_OP_stack_value), !1157)
    #dbg_value(i32 poison, !1156, !DIExpression(DW_OP_plus_uconst, 4, DW_OP_stack_value), !1157)
    #dbg_value(i32 %100, !1155, !DIExpression(DW_OP_constu, 100000, DW_OP_mul, DW_OP_stack_value), !1157)
    #dbg_value(i32 poison, !1156, !DIExpression(DW_OP_plus_uconst, 5, DW_OP_stack_value), !1157)
    #dbg_value(i32 %100, !1155, !DIExpression(DW_OP_constu, 1000000, DW_OP_mul, DW_OP_stack_value), !1157)
    #dbg_value(i32 poison, !1156, !DIExpression(DW_OP_plus_uconst, 6, DW_OP_stack_value), !1157)
    #dbg_value(i32 %100, !1155, !DIExpression(DW_OP_constu, 10000000, DW_OP_mul, DW_OP_stack_value), !1157)
    #dbg_value(i32 poison, !1156, !DIExpression(DW_OP_plus_uconst, 7, DW_OP_stack_value), !1157)
  %102 = mul nuw nsw i32 %100, 100000000, !dbg !1164
    #dbg_value(i32 %102, !1155, !DIExpression(), !1157)
    #dbg_value(i32 poison, !1156, !DIExpression(DW_OP_plus_uconst, 8, DW_OP_stack_value), !1157)
  %103 = add i32 %101, 8, !dbg !1166
  %104 = icmp eq i32 %103, %98, !dbg !1166
  br i1 %104, label %107, label %99, !dbg !1166, !llvm.loop !1167

105:                                              ; preds = %86
    #dbg_value(i32 1, !1029, !DIExpression(), !1032)
    #dbg_value(i32 0, !1030, !DIExpression(), !1032)
  %106 = icmp eq i16 %89, 1, !dbg !1169
  br i1 %106, label %118, label %135, !dbg !1171

107:                                              ; preds = %99
  %108 = icmp eq i32 %95, 0, !dbg !1163
  br i1 %108, label %118, label %109, !dbg !1163

109:                                              ; preds = %107, %91
  %110 = phi i32 [ 1, %91 ], [ %102, %107 ]
  %111 = icmp ne i32 %95, 0, !dbg !1172
  tail call void @llvm.assume(i1 %111), !dbg !1172
  br label %112, !dbg !1172

112:                                              ; preds = %112, %109
  %113 = phi i32 [ %115, %112 ], [ %110, %109 ]
  %114 = phi i32 [ %116, %112 ], [ 0, %109 ]
    #dbg_value(i32 poison, !1156, !DIExpression(), !1157)
    #dbg_value(i32 %113, !1155, !DIExpression(), !1157)
  %115 = mul nuw nsw i32 %113, 10, !dbg !1173
    #dbg_value(i32 %115, !1155, !DIExpression(), !1157)
    #dbg_value(i32 poison, !1156, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1157)
  %116 = add i32 %114, 1, !dbg !1174
  %117 = icmp eq i32 %116, %95, !dbg !1174
  br i1 %117, label %118, label %112, !dbg !1174, !llvm.loop !1175

118:                                              ; preds = %107, %112, %105
  %119 = phi i32 [ 1, %105 ], [ %102, %107 ], [ %115, %112 ]
  %120 = getelementptr inbounds nuw i8, ptr %1, i64 4
  br label %121, !dbg !1171

121:                                              ; preds = %118, %121
  %122 = phi i32 [ 0, %118 ], [ %131, %121 ]
  %123 = phi i32 [ %119, %118 ], [ %130, %121 ]
    #dbg_value(i32 %122, !1030, !DIExpression(), !1032)
    #dbg_value(i32 %123, !1029, !DIExpression(), !1032)
  %124 = load i32, ptr %120, align 4, !dbg !1177
  %125 = sdiv i32 %124, %123, !dbg !1179
  %126 = srem i32 %125, 10, !dbg !1180
  %127 = trunc nsw i32 %126 to i16, !dbg !1181
  %128 = add nsw i16 %127, 48, !dbg !1181
  %129 = call i32 @Font_DrawChar(ptr noundef nonnull %0, ptr noundef nonnull %1, ptr noundef nonnull %4, ptr noundef nonnull %5, i16 noundef %128, ptr noundef null) #21, !dbg !1182
  %130 = udiv i32 %123, 10, !dbg !1183
    #dbg_value(i32 %130, !1029, !DIExpression(), !1032)
  %131 = add nuw nsw i32 %122, 1, !dbg !1184
    #dbg_value(i32 %131, !1030, !DIExpression(), !1032)
  %132 = load i16, ptr %88, align 2, !dbg !1185
  %133 = sext i16 %132 to i32, !dbg !1186
  %134 = icmp slt i32 %131, %133, !dbg !1187
  br i1 %134, label %121, label %135, !dbg !1188, !llvm.loop !1189

135:                                              ; preds = %121, %53, %105, %73, %17, %2
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #22, !dbg !1192
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #22, !dbg !1192
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #22, !dbg !1192
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #22, !dbg !1192
  ret void, !dbg !1193
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Font_Home() local_unnamed_addr #9 !dbg !1004 {
  %1 = load i32, ptr @gFontCursor, align 4, !dbg !1194
  store i32 %1, ptr getelementptr inbounds nuw (i8, ptr @gFontCursor, i64 8), align 4, !dbg !1195
  %2 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gFontCursor, i64 4), align 4, !dbg !1196
  store i32 %2, ptr getelementptr inbounds nuw (i8, ptr @gFontCursor, i64 12), align 4, !dbg !1197
  ret void, !dbg !1198
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Font_SetCmdCount(i32 noundef %0) local_unnamed_addr #10 !dbg !1010 {
    #dbg_value(i32 %0, !1009, !DIExpression(), !1199)
  store i32 %0, ptr @gFontCmdCount, align 4, !dbg !1200
  ret void, !dbg !1201
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @Font_GetCmdCount() local_unnamed_addr #11 !dbg !1202 {
  %1 = load i32, ptr @gFontCmdCount, align 4, !dbg !1205
  ret i32 %1, !dbg !1206
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Font_SetEnabled(i32 noundef %0) local_unnamed_addr #9 !dbg !1207 {
    #dbg_value(i32 %0, !1209, !DIExpression(), !1210)
  %2 = load i32, ptr @gFontReady, align 4, !dbg !1211
  %3 = icmp eq i32 %2, 0, !dbg !1213
  br i1 %3, label %5, label %4, !dbg !1214

4:                                                ; preds = %1
  store i32 %0, ptr @gFontEnabled, align 4, !dbg !1215
  br label %5, !dbg !1217

5:                                                ; preds = %4, %1
  ret void, !dbg !1218
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @Font_IsEnabled() local_unnamed_addr #11 !dbg !1219 {
  %1 = load i32, ptr @gFontEnabled, align 4, !dbg !1220
  ret i32 %1, !dbg !1221
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @Font_GetLineHeight() local_unnamed_addr #11 !dbg !1222 {
  %1 = load i32, ptr @gFontLineHeight, align 4, !dbg !1223
  ret i32 %1, !dbg !1224
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @Font_GetGlyphHeight() local_unnamed_addr #11 !dbg !1225 {
  %1 = load i32, ptr @gFontLineHeight, align 4, !dbg !1226
  ret i32 %1, !dbg !1227
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 -2147483647, -2147483648) i32 @Font_MeasureWidthEx(ptr noundef readonly captures(none) %0, i32 noundef %1, float noundef %2) local_unnamed_addr #8 !dbg !1228 {
    #dbg_value(ptr %0, !1232, !DIExpression(), !1266)
    #dbg_value(i32 %1, !1233, !DIExpression(), !1266)
    #dbg_value(float %2, !1234, !DIExpression(), !1266)
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @gFontStyle to ptr addrspace(271)), !1235, !DIExpression(), !1266)
    #dbg_value(i32 0, !1261, !DIExpression(), !1266)
    #dbg_value(i32 0, !1262, !DIExpression(), !1266)
  %4 = load i32, ptr @gFontGlyphGap, align 4, !dbg !1267
  %5 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFontStyle to ptr addrspace(271)), i32 20), align 4, !dbg !1268
  %6 = add nsw i32 %5, %4, !dbg !1269
    #dbg_value(i32 %6, !1263, !DIExpression(), !1266)
  %7 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !1270
  %8 = icmp eq i32 %1, 1
  %9 = select i1 %8, i32 1, i32 2
  %10 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFontStyle to ptr addrspace(271)), i32 32), align 4
  %11 = and i32 %10, 1
  %12 = icmp eq i32 %11, 0
  %13 = load float, ptr addrspace(271) addrspacecast (ptr @gFontStyle to ptr addrspace(271)), align 4
  %14 = load float, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFontStyle to ptr addrspace(271)), i32 8), align 4
  br label %15, !dbg !1273

15:                                               ; preds = %3, %39
  %16 = phi i32 [ 0, %3 ], [ %50, %39 ]
  %17 = phi i32 [ 0, %3 ], [ %51, %39 ]
  %18 = phi ptr addrspace(271) [ %7, %3 ], [ %33, %39 ]
  br label %19, !dbg !1274

19:                                               ; preds = %15, %34
  %20 = phi i32 [ 0, %34 ], [ %16, %15 ]
  %21 = phi ptr addrspace(271) [ %33, %34 ], [ %18, %15 ]
  br label %22, !dbg !1274

22:                                               ; preds = %19, %35
  %23 = phi ptr addrspace(271) [ %33, %35 ], [ %21, %19 ]
    #dbg_value(ptr poison, !1232, !DIExpression(), !1266)
    #dbg_value(i32 %17, !1261, !DIExpression(), !1266)
    #dbg_value(i32 %20, !1262, !DIExpression(), !1266)
    #dbg_value(i32 %1, !1091, !DIExpression(), !1275)
    #dbg_value(ptr poison, !1096, !DIExpression(), !1275)
  switch i32 %1, label %29 [
    i32 0, label %24
    i32 1, label %26
  ], !dbg !1274

24:                                               ; preds = %22
  %25 = load i16, ptr addrspace(271) %23, align 2, !dbg !1276
  br label %31, !dbg !1277

26:                                               ; preds = %22
  %27 = load i8, ptr addrspace(271) %23, align 1, !dbg !1278
  %28 = sext i8 %27 to i16, !dbg !1279
  br label %31, !dbg !1280

29:                                               ; preds = %22
  %30 = load i16, ptr addrspace(271) %23, align 2, !dbg !1281
  br label %31, !dbg !1282

31:                                               ; preds = %24, %26, %29
  %32 = phi i16 [ %30, %29 ], [ %25, %24 ], [ %28, %26 ], !dbg !1270
    #dbg_value(i16 %32, !1264, !DIExpression(), !1266)
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 %9, !dbg !1283
    #dbg_value(ptr poison, !1232, !DIExpression(), !1266)
  switch i16 %32, label %35 [
    i16 0, label %52
    i16 13, label %34
    i16 10, label %34
  ], !dbg !1284

34:                                               ; preds = %31, %31
  br i1 %12, label %19, label %52, !dbg !1286

35:                                               ; preds = %31
  %36 = tail call ptr @Font_FindGlyph(i16 noundef %32, ptr noundef null) #21, !dbg !1290
  %37 = addrspacecast ptr %36 to ptr addrspace(271), !dbg !1292
    #dbg_value(ptr addrspace(271) %37, !1265, !DIExpression(), !1266)
  %38 = icmp eq ptr addrspace(271) %37, null, !dbg !1293
  br i1 %38, label %22, label %39, !dbg !1295

39:                                               ; preds = %35
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 2, !dbg !1296
  %41 = load i16, ptr addrspace(271) %40, align 2, !dbg !1296
  %42 = lshr i16 %41, 10, !dbg !1298
  %43 = and i16 %42, 31, !dbg !1299
  %44 = uitofp nneg i16 %43 to float, !dbg !1300
  %45 = fmul float %13, %44, !dbg !1301
  %46 = fmul float %2, %45, !dbg !1302
  %47 = fmul float %14, %46, !dbg !1303
  %48 = fptosi float %47 to i32, !dbg !1304
  %49 = add i32 %20, %6, !dbg !1305
  %50 = add i32 %49, %48, !dbg !1306
    #dbg_value(i32 %50, !1262, !DIExpression(), !1266)
  %51 = tail call i32 @llvm.smax.i32(i32 %17, i32 %50), !dbg !1307
  br label %15, !dbg !1307

52:                                               ; preds = %34, %31
  %53 = sub nsw i32 %17, %6, !dbg !1309
  ret i32 %53, !dbg !1310
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i16 @Font_ReadChar(i32 noundef %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #1 !dbg !1092 {
    #dbg_value(i32 %0, !1091, !DIExpression(), !1311)
    #dbg_value(ptr %1, !1096, !DIExpression(), !1311)
  %3 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !1312
  switch i32 %0, label %9 [
    i32 0, label %4
    i32 1, label %6
  ], !dbg !1313

4:                                                ; preds = %2
  %5 = load i16, ptr addrspace(271) %3, align 2, !dbg !1314
  br label %11, !dbg !1315

6:                                                ; preds = %2
  %7 = load i8, ptr addrspace(271) %3, align 1, !dbg !1316
  %8 = sext i8 %7 to i16, !dbg !1317
  br label %11, !dbg !1318

9:                                                ; preds = %2
  %10 = load i16, ptr addrspace(271) %3, align 2, !dbg !1319
  br label %11, !dbg !1320

11:                                               ; preds = %9, %6, %4
  %12 = phi i16 [ %10, %9 ], [ %5, %4 ], [ %8, %6 ], !dbg !1312
  ret i16 %12, !dbg !1321
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef range(i32 1, 3) i32 @Font_CharSize(i32 noundef %0) local_unnamed_addr #0 !dbg !1322 {
    #dbg_value(i32 %0, !1324, !DIExpression(), !1326)
  %2 = icmp eq i32 %0, 1, !dbg !1327
  %3 = select i1 %2, i32 1, i32 2, !dbg !1327
    #dbg_value(i32 %3, !1325, !DIExpression(), !1326)
  ret i32 %3, !dbg !1328
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @Font_FindGlyph(i16 noundef %0, ptr noundef writeonly captures(address_is_null) %1) local_unnamed_addr #12 !dbg !1329 {
    #dbg_value(i16 %0, !1335, !DIExpression(), !1340)
    #dbg_value(ptr %1, !1336, !DIExpression(), !1340)
    #dbg_value(ptr addrspace(271) null, !1337, !DIExpression(), !1340)
  %3 = load ptr addrspace(271), ptr @gFontSlots, align 4, !dbg !1341
    #dbg_value(ptr addrspace(271) %3, !1338, !DIExpression(), !1340)
    #dbg_value(i32 0, !1339, !DIExpression(), !1340)
  br label %4, !dbg !1342

4:                                                ; preds = %2, %47
  %5 = phi i32 [ 0, %2 ], [ %48, %47 ]
  %6 = phi ptr addrspace(271) [ %3, %2 ], [ %49, %47 ]
    #dbg_value(i32 %5, !1339, !DIExpression(), !1340)
    #dbg_value(ptr addrspace(271) %6, !1338, !DIExpression(), !1340)
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !1343
  %8 = icmp eq ptr addrspace(271) %7, null, !dbg !1347
  br i1 %8, label %47, label %9, !dbg !1348

9:                                                ; preds = %4
    #dbg_value(ptr poison, !1349, !DIExpression(), !1360)
    #dbg_value(i16 %0, !1354, !DIExpression(), !1360)
    #dbg_value(i32 0, !1355, !DIExpression(), !1360)
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 24, !dbg !1363
  %11 = load i32, ptr addrspace(271) %10, align 4, !dbg !1363
    #dbg_value(ptr addrspace(271) poison, !1357, !DIExpression(), !1360)
    #dbg_value(i32 %11, !1356, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !1360)
  %12 = icmp slt i32 %11, 1, !dbg !1364
  br i1 %12, label %41, label %13, !dbg !1365

13:                                               ; preds = %9
  %14 = add nsw i32 %11, -1, !dbg !1366
    #dbg_value(i32 %14, !1356, !DIExpression(), !1360)
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 20, !dbg !1367
  %16 = load ptr addrspace(271), ptr addrspace(271) %15, align 4, !dbg !1368
    #dbg_value(ptr addrspace(271) %16, !1357, !DIExpression(), !1360)
  %17 = ptrtoint ptr addrspace(271) %16 to i32
  br label %18, !dbg !1365

18:                                               ; preds = %37, %13
  %19 = phi i32 [ 0, %13 ], [ %39, %37 ]
  %20 = phi i32 [ %14, %13 ], [ %38, %37 ]
    #dbg_value(i32 %19, !1355, !DIExpression(), !1360)
    #dbg_value(i32 %20, !1356, !DIExpression(), !1360)
  %21 = sub nsw i32 %20, %19, !dbg !1369
  %22 = lshr i32 %21, 1, !dbg !1371
  %23 = add nuw nsw i32 %22, %19, !dbg !1372
    #dbg_value(i32 %23, !1359, !DIExpression(), !1360)
  %24 = mul i32 %23, 6, !dbg !1373
  %25 = add i32 %24, %17, !dbg !1374
  %26 = inttoptr i32 %25 to ptr addrspace(271), !dbg !1375
    #dbg_value(ptr addrspace(271) %26, !1358, !DIExpression(), !1360)
  %27 = load i16, ptr addrspace(271) %26, align 2, !dbg !1376
  %28 = icmp ult i16 %27, %0, !dbg !1378
  br i1 %28, label %29, label %31, !dbg !1379

29:                                               ; preds = %18
  %30 = add nuw nsw i32 %23, 1, !dbg !1380
    #dbg_value(i32 %30, !1355, !DIExpression(), !1360)
  br label %37, !dbg !1382

31:                                               ; preds = %18
  %32 = icmp ult i16 %0, %27, !dbg !1383
  br i1 %32, label %33, label %35, !dbg !1385

33:                                               ; preds = %31
  %34 = add nsw i32 %23, -1, !dbg !1386
    #dbg_value(i32 %34, !1356, !DIExpression(), !1360)
  br label %37, !dbg !1388

35:                                               ; preds = %31
  %36 = addrspacecast ptr addrspace(271) %26 to ptr, !dbg !1389
  br label %41, !dbg !1392

37:                                               ; preds = %33, %29
  %38 = phi i32 [ %20, %29 ], [ %34, %33 ], !dbg !1360
  %39 = phi i32 [ %30, %29 ], [ %19, %33 ], !dbg !1360
    #dbg_value(i32 %39, !1355, !DIExpression(), !1360)
    #dbg_value(i32 %38, !1356, !DIExpression(), !1360)
  %40 = icmp sgt i32 %39, %38, !dbg !1393
  br i1 %40, label %41, label %18, !dbg !1394, !llvm.loop !1395

41:                                               ; preds = %37, %9, %35
  %42 = phi ptr [ %36, %35 ], [ null, %9 ], [ null, %37 ], !dbg !1360
  %43 = addrspacecast ptr %42 to ptr addrspace(271), !dbg !1398
    #dbg_value(ptr addrspace(271) %43, !1337, !DIExpression(), !1340)
  %44 = icmp eq ptr addrspace(271) %43, null, !dbg !1399
  br i1 %44, label %47, label %45, !dbg !1401

45:                                               ; preds = %41
  %46 = icmp eq ptr %1, null, !dbg !1402
  br i1 %46, label %103, label %100, !dbg !1405

47:                                               ; preds = %4, %41
    #dbg_value(ptr addrspace(271) null, !1337, !DIExpression(), !1340)
  %48 = add nuw nsw i32 %5, 1, !dbg !1406
    #dbg_value(i32 %48, !1339, !DIExpression(), !1340)
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 20, !dbg !1407
    #dbg_value(ptr addrspace(271) %49, !1338, !DIExpression(), !1340)
  %50 = icmp eq i32 %48, 7, !dbg !1408
  br i1 %50, label %51, label %4, !dbg !1409, !llvm.loop !1410

51:                                               ; preds = %47
    #dbg_value(ptr addrspace(271) null, !1337, !DIExpression(), !1340)
  %52 = icmp eq i16 %0, 160
  br i1 %52, label %53, label %103, !dbg !1413

53:                                               ; preds = %51, %96
  %54 = phi i32 [ %97, %96 ], [ 0, %51 ]
  %55 = phi ptr addrspace(271) [ %98, %96 ], [ %3, %51 ]
    #dbg_value(i32 %54, !1339, !DIExpression(), !1415)
    #dbg_value(ptr addrspace(271) %55, !1338, !DIExpression(), !1415)
  %56 = load ptr addrspace(271), ptr addrspace(271) %55, align 4, !dbg !1418
  %57 = icmp eq ptr addrspace(271) %56, null, !dbg !1419
  br i1 %57, label %96, label %58, !dbg !1420

58:                                               ; preds = %53
    #dbg_value(ptr poison, !1349, !DIExpression(), !1421)
    #dbg_value(i16 32, !1354, !DIExpression(), !1421)
    #dbg_value(i32 0, !1355, !DIExpression(), !1421)
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 24, !dbg !1423
  %60 = load i32, ptr addrspace(271) %59, align 4, !dbg !1423
    #dbg_value(ptr addrspace(271) poison, !1357, !DIExpression(), !1421)
    #dbg_value(i32 %60, !1356, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !1421)
  %61 = icmp slt i32 %60, 1, !dbg !1424
  br i1 %61, label %90, label %62, !dbg !1425

62:                                               ; preds = %58
  %63 = add nsw i32 %60, -1, !dbg !1426
    #dbg_value(i32 %63, !1356, !DIExpression(), !1421)
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 20, !dbg !1427
  %65 = load ptr addrspace(271), ptr addrspace(271) %64, align 4, !dbg !1428
    #dbg_value(ptr addrspace(271) %65, !1357, !DIExpression(), !1421)
  %66 = ptrtoint ptr addrspace(271) %65 to i32
  br label %67, !dbg !1425

67:                                               ; preds = %86, %62
  %68 = phi i32 [ 0, %62 ], [ %88, %86 ]
  %69 = phi i32 [ %63, %62 ], [ %87, %86 ]
    #dbg_value(i32 %68, !1355, !DIExpression(), !1421)
    #dbg_value(i32 %69, !1356, !DIExpression(), !1421)
  %70 = sub nsw i32 %69, %68, !dbg !1429
  %71 = lshr i32 %70, 1, !dbg !1430
  %72 = add nuw nsw i32 %71, %68, !dbg !1431
    #dbg_value(i32 %72, !1359, !DIExpression(), !1421)
  %73 = mul i32 %72, 6, !dbg !1432
  %74 = add i32 %73, %66, !dbg !1433
  %75 = inttoptr i32 %74 to ptr addrspace(271), !dbg !1434
    #dbg_value(ptr addrspace(271) %75, !1358, !DIExpression(), !1421)
  %76 = load i16, ptr addrspace(271) %75, align 2, !dbg !1435
  %77 = icmp ult i16 %76, 32, !dbg !1436
  br i1 %77, label %78, label %80, !dbg !1437

78:                                               ; preds = %67
  %79 = add nuw nsw i32 %72, 1, !dbg !1438
    #dbg_value(i32 %79, !1355, !DIExpression(), !1421)
  br label %86, !dbg !1439

80:                                               ; preds = %67
  %81 = icmp eq i16 %76, 32, !dbg !1440
  br i1 %81, label %84, label %82, !dbg !1441

82:                                               ; preds = %80
  %83 = add nsw i32 %72, -1, !dbg !1442
    #dbg_value(i32 %83, !1356, !DIExpression(), !1421)
  br label %86, !dbg !1443

84:                                               ; preds = %80
  %85 = addrspacecast ptr addrspace(271) %75 to ptr, !dbg !1444
  br label %90, !dbg !1445

86:                                               ; preds = %82, %78
  %87 = phi i32 [ %69, %78 ], [ %83, %82 ], !dbg !1421
  %88 = phi i32 [ %79, %78 ], [ %68, %82 ], !dbg !1421
    #dbg_value(i32 %88, !1355, !DIExpression(), !1421)
    #dbg_value(i32 %87, !1356, !DIExpression(), !1421)
  %89 = icmp sgt i32 %88, %87, !dbg !1446
  br i1 %89, label %90, label %67, !dbg !1447, !llvm.loop !1448

90:                                               ; preds = %86, %84, %58
  %91 = phi ptr [ %85, %84 ], [ null, %58 ], [ null, %86 ], !dbg !1421
  %92 = addrspacecast ptr %91 to ptr addrspace(271), !dbg !1451
    #dbg_value(ptr addrspace(271) %92, !1337, !DIExpression(), !1415)
  %93 = icmp eq ptr addrspace(271) %92, null, !dbg !1452
  br i1 %93, label %96, label %94, !dbg !1453

94:                                               ; preds = %90
  %95 = icmp eq ptr %1, null, !dbg !1454
  br i1 %95, label %103, label %100, !dbg !1455

96:                                               ; preds = %90, %53
    #dbg_value(ptr addrspace(271) null, !1337, !DIExpression(), !1415)
  %97 = add nuw nsw i32 %54, 1, !dbg !1456
    #dbg_value(i32 %97, !1339, !DIExpression(), !1415)
  %98 = getelementptr inbounds nuw i8, ptr addrspace(271) %55, i32 20, !dbg !1457
    #dbg_value(ptr addrspace(271) %98, !1338, !DIExpression(), !1415)
  %99 = icmp eq i32 %97, 7, !dbg !1458
  br i1 %99, label %103, label %53, !dbg !1459, !llvm.loop !1460

100:                                              ; preds = %94, %45
  %101 = phi ptr addrspace(271) [ %6, %45 ], [ %55, %94 ]
  %102 = phi ptr addrspace(271) [ %43, %45 ], [ %92, %94 ]
  store ptr addrspace(271) %101, ptr %1, align 4, !dbg !1340
  br label %103, !dbg !1463

103:                                              ; preds = %96, %100, %94, %45, %51
  %104 = phi ptr addrspace(271) [ %43, %45 ], [ null, %51 ], [ %92, %94 ], [ %102, %100 ], [ null, %96 ], !dbg !1340
    #dbg_value(ptr addrspace(271) %104, !1337, !DIExpression(), !1340)
  %105 = addrspacecast ptr addrspace(271) %104 to ptr, !dbg !1463
  ret ptr %105, !dbg !1464
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 -2147483647, -2147483648) i32 @Font_GetWidth(ptr noundef readonly captures(none) %0) local_unnamed_addr #8 !dbg !1465 {
    #dbg_value(ptr %0, !1470, !DIExpression(), !1471)
  %2 = tail call i32 @Font_MeasureWidthEx(ptr noundef %0, i32 noundef 0, float noundef 1.000000e+00) #21, !dbg !1472
  ret i32 %2, !dbg !1473
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 -2147483647, -2147483648) i32 @Font_GetWidthAscii(ptr noundef readonly captures(none) %0) local_unnamed_addr #8 !dbg !1474 {
    #dbg_value(ptr %0, !1480, !DIExpression(), !1481)
  %2 = tail call i32 @Font_MeasureWidthEx(ptr noundef %0, i32 noundef 1, float noundef 1.000000e+00) #21, !dbg !1482
  ret i32 %2, !dbg !1483
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local noundef float @Font_FitScale(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #8 !dbg !1484 {
    #dbg_value(ptr %0, !1488, !DIExpression(), !1492)
    #dbg_value(i32 %1, !1489, !DIExpression(), !1492)
    #dbg_value(float 0x3F847AE140000000, !1490, !DIExpression(), !1492)
    #dbg_value(float 1.000000e+00, !1491, !DIExpression(), !1492)
  br label %3, !dbg !1493

3:                                                ; preds = %2, %7
  %4 = phi float [ 1.000000e+00, %2 ], [ %8, %7 ]
    #dbg_value(float %4, !1491, !DIExpression(), !1492)
  %5 = tail call i32 @Font_MeasureWidthEx(ptr noundef %0, i32 noundef 0, float noundef %4) #21, !dbg !1494
  %6 = icmp slt i32 %5, %1, !dbg !1497
  br i1 %6, label %10, label %7, !dbg !1498

7:                                                ; preds = %3
  %8 = fadd float %4, 0xBF847AE140000000, !dbg !1499
    #dbg_value(float %8, !1491, !DIExpression(), !1492)
  %9 = fcmp ogt float %8, 0x3F847AE140000000, !dbg !1500
  br i1 %9, label %3, label %10, !dbg !1501, !llvm.loop !1502

10:                                               ; preds = %3, %7
  %11 = phi float [ %4, %3 ], [ %8, %7 ], !dbg !1492
  ret float %11, !dbg !1505
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(argmem: read) uwtable
define dso_local i32 @Font_CountLinesEx(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #13 !dbg !1506 {
    #dbg_value(ptr %0, !1510, !DIExpression(), !1514)
    #dbg_value(i32 %1, !1511, !DIExpression(), !1514)
    #dbg_value(i32 1, !1512, !DIExpression(), !1514)
  %3 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !1515
  %4 = icmp eq i32 %1, 1
  %5 = select i1 %4, i32 1, i32 2
  br label %6, !dbg !1519

6:                                                ; preds = %19, %2
  %7 = phi i32 [ 1, %2 ], [ %25, %19 ], !dbg !1514
  %8 = phi ptr addrspace(271) [ %3, %2 ], [ %20, %19 ]
    #dbg_value(ptr poison, !1510, !DIExpression(), !1514)
    #dbg_value(i32 %7, !1512, !DIExpression(), !1514)
    #dbg_value(i32 %1, !1091, !DIExpression(), !1520)
    #dbg_value(ptr poison, !1096, !DIExpression(), !1520)
  switch i32 %1, label %14 [
    i32 0, label %9
    i32 1, label %11
  ], !dbg !1521

9:                                                ; preds = %6
  %10 = load i16, ptr addrspace(271) %8, align 2, !dbg !1522
  br label %16, !dbg !1523

11:                                               ; preds = %6
  %12 = load i8, ptr addrspace(271) %8, align 1, !dbg !1524
  %13 = sext i8 %12 to i16, !dbg !1525
  br label %16, !dbg !1526

14:                                               ; preds = %6
  %15 = load i16, ptr addrspace(271) %8, align 2, !dbg !1527
  br label %16, !dbg !1528

16:                                               ; preds = %9, %11, %14
  %17 = phi i16 [ %15, %14 ], [ %10, %9 ], [ %13, %11 ], !dbg !1515
    #dbg_value(i16 %17, !1513, !DIExpression(), !1514)
    #dbg_value(ptr poison, !1510, !DIExpression(), !1514)
  %18 = icmp eq i16 %17, 0, !dbg !1529
  br i1 %18, label %26, label %19, !dbg !1531

19:                                               ; preds = %16
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 %5, !dbg !1532
    #dbg_value(i16 %17, !752, !DIExpression(), !1533)
    #dbg_value(i32 0, !753, !DIExpression(), !1533)
  %21 = icmp eq i16 %17, 10, !dbg !1536
  %22 = icmp eq i16 %17, 13
  %23 = or i1 %21, %22, !dbg !1537
    #dbg_value(i1 %23, !753, !DIExpression(DW_OP_not, DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1533)
  %24 = zext i1 %23 to i32, !dbg !1537
  %25 = add nuw nsw i32 %7, %24, !dbg !1537
    #dbg_value(i32 %25, !1512, !DIExpression(), !1514)
  br label %6, !dbg !1538, !llvm.loop !1539

26:                                               ; preds = %16
  ret i32 %7, !dbg !1541
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @Font_GetHeight(ptr noundef readonly captures(none) %0) local_unnamed_addr #14 !dbg !1542 {
    #dbg_value(ptr %0, !1544, !DIExpression(), !1547)
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @gFontStyle to ptr addrspace(271)), !1545, !DIExpression(), !1547)
    #dbg_value(ptr %0, !1510, !DIExpression(), !1548)
    #dbg_value(i32 0, !1511, !DIExpression(), !1548)
    #dbg_value(i32 1, !1512, !DIExpression(), !1548)
  %2 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !1550
    #dbg_value(ptr poison, !1510, !DIExpression(), !1548)
    #dbg_value(i32 0, !1091, !DIExpression(), !1552)
    #dbg_value(ptr poison, !1096, !DIExpression(), !1552)
  %3 = load i16, ptr addrspace(271) %2, align 2, !dbg !1553
  %4 = icmp eq i16 %3, 0, !dbg !1554
  br i1 %4, label %17, label %5, !dbg !1555

5:                                                ; preds = %1, %5
  %6 = phi i16 [ %15, %5 ], [ %3, %1 ]
  %7 = phi ptr addrspace(271) [ %9, %5 ], [ %2, %1 ]
  %8 = phi i32 [ %14, %5 ], [ 1, %1 ]
    #dbg_value(i32 %8, !1512, !DIExpression(), !1548)
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 2, !dbg !1556
    #dbg_value(i16 %6, !752, !DIExpression(), !1557)
    #dbg_value(i32 0, !753, !DIExpression(), !1557)
  %10 = icmp eq i16 %6, 10, !dbg !1559
  %11 = icmp eq i16 %6, 13
  %12 = or i1 %10, %11, !dbg !1560
    #dbg_value(i1 %12, !753, !DIExpression(DW_OP_not, DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1557)
  %13 = zext i1 %12 to i32, !dbg !1560
  %14 = add nuw nsw i32 %8, %13, !dbg !1560
    #dbg_value(ptr poison, !1510, !DIExpression(), !1548)
    #dbg_value(i32 %14, !1512, !DIExpression(), !1548)
    #dbg_value(i32 0, !1091, !DIExpression(), !1552)
    #dbg_value(ptr poison, !1096, !DIExpression(), !1552)
  %15 = load i16, ptr addrspace(271) %9, align 2, !dbg !1561
    #dbg_value(i16 %15, !1513, !DIExpression(), !1548)
  %16 = icmp eq i16 %15, 0, !dbg !1562
  br i1 %16, label %17, label %5, !dbg !1563, !llvm.loop !1564

17:                                               ; preds = %5, %1
  %18 = phi i32 [ 1, %1 ], [ %14, %5 ], !dbg !1548
    #dbg_value(i32 %18, !1546, !DIExpression(), !1547)
  %19 = load i32, ptr @gFontLineHeight, align 4, !dbg !1567
  %20 = sitofp i32 %19 to float, !dbg !1569
  %21 = load float, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFontStyle to ptr addrspace(271)), i32 4), align 4, !dbg !1570
  %22 = fmul float %21, %20, !dbg !1571
  %23 = load float, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFontStyle to ptr addrspace(271)), i32 8), align 4, !dbg !1572
  %24 = fmul float %22, %23, !dbg !1573
  %25 = fptosi float %24 to i32, !dbg !1574
  %26 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFontStyle to ptr addrspace(271)), i32 24), align 4, !dbg !1575
  %27 = add nsw i32 %26, %25, !dbg !1576
  %28 = mul nsw i32 %27, %18, !dbg !1577
  %29 = sub nsw i32 %28, %26, !dbg !1578
  ret i32 %29, !dbg !1579
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @Font_GetHeightAscii(ptr noundef readonly captures(none) %0) local_unnamed_addr #14 !dbg !1580 {
    #dbg_value(ptr %0, !1582, !DIExpression(), !1584)
    #dbg_value(ptr %0, !1510, !DIExpression(), !1585)
    #dbg_value(i32 1, !1511, !DIExpression(), !1585)
    #dbg_value(i32 1, !1512, !DIExpression(), !1585)
  %2 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !1587
    #dbg_value(ptr poison, !1510, !DIExpression(), !1585)
    #dbg_value(i32 1, !1091, !DIExpression(), !1589)
    #dbg_value(ptr poison, !1096, !DIExpression(), !1589)
  %3 = load i8, ptr addrspace(271) %2, align 1, !dbg !1590
  %4 = icmp eq i8 %3, 0, !dbg !1591
  br i1 %4, label %17, label %5, !dbg !1592

5:                                                ; preds = %1, %5
  %6 = phi i8 [ %15, %5 ], [ %3, %1 ]
  %7 = phi ptr addrspace(271) [ %9, %5 ], [ %2, %1 ]
  %8 = phi i32 [ %14, %5 ], [ 1, %1 ]
    #dbg_value(i32 %8, !1512, !DIExpression(), !1585)
    #dbg_value(i8 %6, !1513, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_signed, DW_OP_LLVM_convert, 16, DW_ATE_signed, DW_OP_stack_value), !1585)
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1, !dbg !1593
    #dbg_value(i8 %6, !752, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_signed, DW_OP_LLVM_convert, 16, DW_ATE_signed, DW_OP_stack_value), !1594)
    #dbg_value(i32 0, !753, !DIExpression(), !1594)
  %10 = icmp eq i8 %6, 10, !dbg !1596
  %11 = icmp eq i8 %6, 13
  %12 = or i1 %10, %11, !dbg !1597
    #dbg_value(i1 %12, !753, !DIExpression(DW_OP_not, DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1594)
  %13 = zext i1 %12 to i32, !dbg !1597
  %14 = add nuw nsw i32 %8, %13, !dbg !1597
    #dbg_value(ptr poison, !1510, !DIExpression(), !1585)
    #dbg_value(i32 %14, !1512, !DIExpression(), !1585)
    #dbg_value(i32 1, !1091, !DIExpression(), !1589)
    #dbg_value(ptr poison, !1096, !DIExpression(), !1589)
  %15 = load i8, ptr addrspace(271) %9, align 1, !dbg !1598
    #dbg_value(i8 %15, !1513, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_signed, DW_OP_LLVM_convert, 16, DW_ATE_signed, DW_OP_stack_value), !1585)
  %16 = icmp eq i8 %15, 0, !dbg !1599
  br i1 %16, label %17, label %5, !dbg !1600, !llvm.loop !1601

17:                                               ; preds = %5, %1
  %18 = phi i32 [ 1, %1 ], [ %14, %5 ], !dbg !1585
    #dbg_value(i32 %18, !1583, !DIExpression(), !1584)
  %19 = load i32, ptr @gFontLineHeight, align 4, !dbg !1604
  %20 = mul nsw i32 %19, %18, !dbg !1606
  ret i32 %20, !dbg !1607
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(argmem: read) uwtable
define dso_local i32 @Font_CountLines(ptr noundef readonly captures(none) %0) local_unnamed_addr #13 !dbg !1608 {
    #dbg_value(ptr %0, !1610, !DIExpression(), !1611)
    #dbg_value(ptr %0, !1510, !DIExpression(), !1612)
    #dbg_value(i32 0, !1511, !DIExpression(), !1612)
    #dbg_value(i32 1, !1512, !DIExpression(), !1612)
  %2 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !1614
    #dbg_value(ptr poison, !1510, !DIExpression(), !1612)
    #dbg_value(i32 0, !1091, !DIExpression(), !1616)
    #dbg_value(ptr poison, !1096, !DIExpression(), !1616)
  %3 = load i16, ptr addrspace(271) %2, align 2, !dbg !1617
  %4 = icmp eq i16 %3, 0, !dbg !1618
  br i1 %4, label %17, label %5, !dbg !1619

5:                                                ; preds = %1, %5
  %6 = phi i16 [ %15, %5 ], [ %3, %1 ]
  %7 = phi ptr addrspace(271) [ %9, %5 ], [ %2, %1 ]
  %8 = phi i32 [ %14, %5 ], [ 1, %1 ]
    #dbg_value(i32 %8, !1512, !DIExpression(), !1612)
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 2, !dbg !1620
    #dbg_value(i16 %6, !752, !DIExpression(), !1621)
    #dbg_value(i32 0, !753, !DIExpression(), !1621)
  %10 = icmp eq i16 %6, 10, !dbg !1623
  %11 = icmp eq i16 %6, 13
  %12 = or i1 %10, %11, !dbg !1624
    #dbg_value(i1 %12, !753, !DIExpression(DW_OP_not, DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1621)
  %13 = zext i1 %12 to i32, !dbg !1624
  %14 = add nuw nsw i32 %8, %13, !dbg !1624
    #dbg_value(ptr poison, !1510, !DIExpression(), !1612)
    #dbg_value(i32 %14, !1512, !DIExpression(), !1612)
    #dbg_value(i32 0, !1091, !DIExpression(), !1616)
    #dbg_value(ptr poison, !1096, !DIExpression(), !1616)
  %15 = load i16, ptr addrspace(271) %9, align 2, !dbg !1625
    #dbg_value(i16 %15, !1513, !DIExpression(), !1612)
  %16 = icmp eq i16 %15, 0, !dbg !1626
  br i1 %16, label %17, label %5, !dbg !1627, !llvm.loop !1628

17:                                               ; preds = %5, %1
  %18 = phi i32 [ 1, %1 ], [ %14, %5 ], !dbg !1612
  ret i32 %18, !dbg !1631
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(argmem: read) uwtable
define dso_local i32 @Font_CountLinesAscii(ptr noundef readonly captures(none) %0) local_unnamed_addr #13 !dbg !1632 {
    #dbg_value(ptr %0, !1634, !DIExpression(), !1635)
    #dbg_value(ptr %0, !1510, !DIExpression(), !1636)
    #dbg_value(i32 1, !1511, !DIExpression(), !1636)
    #dbg_value(i32 1, !1512, !DIExpression(), !1636)
  %2 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !1638
    #dbg_value(ptr poison, !1510, !DIExpression(), !1636)
    #dbg_value(i32 1, !1091, !DIExpression(), !1640)
    #dbg_value(ptr poison, !1096, !DIExpression(), !1640)
  %3 = load i8, ptr addrspace(271) %2, align 1, !dbg !1641
  %4 = icmp eq i8 %3, 0, !dbg !1642
  br i1 %4, label %17, label %5, !dbg !1643

5:                                                ; preds = %1, %5
  %6 = phi i8 [ %15, %5 ], [ %3, %1 ]
  %7 = phi ptr addrspace(271) [ %9, %5 ], [ %2, %1 ]
  %8 = phi i32 [ %14, %5 ], [ 1, %1 ]
    #dbg_value(i32 %8, !1512, !DIExpression(), !1636)
    #dbg_value(i8 %6, !1513, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_signed, DW_OP_LLVM_convert, 16, DW_ATE_signed, DW_OP_stack_value), !1636)
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1, !dbg !1644
    #dbg_value(i8 %6, !752, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_signed, DW_OP_LLVM_convert, 16, DW_ATE_signed, DW_OP_stack_value), !1645)
    #dbg_value(i32 0, !753, !DIExpression(), !1645)
  %10 = icmp eq i8 %6, 10, !dbg !1647
  %11 = icmp eq i8 %6, 13
  %12 = or i1 %10, %11, !dbg !1648
    #dbg_value(i1 %12, !753, !DIExpression(DW_OP_not, DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1645)
  %13 = zext i1 %12 to i32, !dbg !1648
  %14 = add nuw nsw i32 %8, %13, !dbg !1648
    #dbg_value(ptr poison, !1510, !DIExpression(), !1636)
    #dbg_value(i32 %14, !1512, !DIExpression(), !1636)
    #dbg_value(i32 1, !1091, !DIExpression(), !1640)
    #dbg_value(ptr poison, !1096, !DIExpression(), !1640)
  %15 = load i8, ptr addrspace(271) %9, align 1, !dbg !1649
    #dbg_value(i8 %15, !1513, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_signed, DW_OP_LLVM_convert, 16, DW_ATE_signed, DW_OP_stack_value), !1636)
  %16 = icmp eq i8 %15, 0, !dbg !1650
  br i1 %16, label %17, label %5, !dbg !1651, !llvm.loop !1652

17:                                               ; preds = %5, %1
  %18 = phi i32 [ 1, %1 ], [ %14, %5 ], !dbg !1636
  ret i32 %18, !dbg !1655
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Font_AddCmd(i32 noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #2 !dbg !1656 {
    #dbg_value(i32 %0, !1660, !DIExpression(), !1663)
    #dbg_value(i32 %1, !1661, !DIExpression(), !1663)
    #dbg_value(i32 %2, !1662, !DIExpression(), !1663)
  %4 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gFontCursor, i64 8), align 4, !dbg !1664
  %5 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gFontCursor, i64 12), align 4, !dbg !1665
  %6 = load i32, ptr @gFontCursor, align 4, !dbg !1666
    #dbg_value(i32 %0, !1667, !DIExpression(), !1678)
    #dbg_value(i32 %1, !1672, !DIExpression(), !1678)
    #dbg_value(i32 %4, !1673, !DIExpression(), !1678)
    #dbg_value(i32 %5, !1674, !DIExpression(), !1678)
    #dbg_value(i32 %6, !1675, !DIExpression(), !1678)
    #dbg_value(i32 %2, !1676, !DIExpression(), !1678)
  %7 = load ptr addrspace(271), ptr @gFontCmds, align 4, !dbg !1680
  %8 = load i32, ptr @gFontCmdCount, align 4, !dbg !1685
  %9 = add nsw i32 %8, 1, !dbg !1686
  store i32 %9, ptr @gFontCmdCount, align 4, !dbg !1687
  %10 = getelementptr inbounds %struct.FontCmd, ptr addrspace(271) %7, i32 %8, !dbg !1688
  %11 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !1689
    #dbg_value(ptr addrspace(271) %10, !1677, !DIExpression(), !1678)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 4, !dbg !1690
  store i32 %0, ptr addrspace(271) %12, align 4, !dbg !1691
  %13 = trunc i32 %4 to i16, !dbg !1692
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 8, !dbg !1693
  store i16 %13, ptr addrspace(271) %14, align 4, !dbg !1694
  %15 = trunc i32 %5 to i16, !dbg !1695
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 10, !dbg !1696
  store i16 %15, ptr addrspace(271) %16, align 2, !dbg !1697
  %17 = trunc i32 %1 to i16, !dbg !1698
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 14, !dbg !1699
  store i16 %17, ptr addrspace(271) %18, align 2, !dbg !1700
  %19 = trunc i32 %6 to i16, !dbg !1701
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 12, !dbg !1702
  store i16 %19, ptr addrspace(271) %20, align 4, !dbg !1703
  store i32 %2, ptr addrspace(271) %10, align 4, !dbg !1704
  %21 = load float, ptr @gFontStyle, align 4, !dbg !1705
  %22 = load float, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 8), align 4, !dbg !1706
  %23 = fmul float %21, %22, !dbg !1707
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 16, !dbg !1708
  store float %23, ptr addrspace(271) %24, align 4, !dbg !1709
  %25 = load float, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 4), align 4, !dbg !1710
  %26 = load float, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 8), align 4, !dbg !1711
  %27 = fmul float %25, %26, !dbg !1712
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 20, !dbg !1713
  store float %27, ptr addrspace(271) %28, align 4, !dbg !1714
  %29 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 20), align 4, !dbg !1715
  %30 = trunc i32 %29 to i16, !dbg !1716
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 24, !dbg !1717
  store i16 %30, ptr addrspace(271) %31, align 4, !dbg !1718
  %32 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 24), align 4, !dbg !1719
  %33 = trunc i32 %32 to i16, !dbg !1720
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 26, !dbg !1721
  store i16 %33, ptr addrspace(271) %34, align 2, !dbg !1722
  %35 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 12), align 4, !dbg !1723
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 28, !dbg !1724
  store i32 %35, ptr addrspace(271) %36, align 4, !dbg !1725
  %37 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 16), align 4, !dbg !1726
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 32, !dbg !1727
  store i32 %37, ptr addrspace(271) %38, align 4, !dbg !1728
  %39 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 28), align 4, !dbg !1729
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 60, !dbg !1730
  store i32 %39, ptr addrspace(271) %40, align 4, !dbg !1731
  %41 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 32), align 4, !dbg !1732
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 64, !dbg !1733
  store i32 %41, ptr addrspace(271) %42, align 4, !dbg !1734
  %43 = load i16, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 48), align 4, !dbg !1735
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 48, !dbg !1736
  store i16 %43, ptr addrspace(271) %44, align 4, !dbg !1737
  %45 = load i16, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 50), align 2, !dbg !1738
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 50, !dbg !1739
  store i16 %45, ptr addrspace(271) %46, align 2, !dbg !1740
  %47 = load i16, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 52), align 4, !dbg !1741
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 52, !dbg !1742
  store i16 %47, ptr addrspace(271) %48, align 4, !dbg !1743
  %49 = load i16, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 54), align 2, !dbg !1744
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 54, !dbg !1745
  store i16 %49, ptr addrspace(271) %50, align 2, !dbg !1746
  %51 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 56), align 4, !dbg !1747
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 56, !dbg !1748
  store i32 %51, ptr addrspace(271) %52, align 4, !dbg !1749
  %53 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 36), align 4, !dbg !1750
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 36, !dbg !1751
  store i32 %53, ptr addrspace(271) %54, align 4, !dbg !1752
  %55 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 40), align 4, !dbg !1753
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 40, !dbg !1754
  store i32 %55, ptr addrspace(271) %56, align 4, !dbg !1755
  %57 = load i16, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 44), align 4, !dbg !1756
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 44, !dbg !1757
  store i16 %57, ptr addrspace(271) %58, align 4, !dbg !1758
  %59 = load i16, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 46), align 2, !dbg !1759
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 46, !dbg !1760
  store i16 %59, ptr addrspace(271) %60, align 2, !dbg !1761
  %61 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 60), align 4, !dbg !1762
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 68, !dbg !1763
  store ptr addrspace(271) %61, ptr addrspace(271) %62, align 4, !dbg !1764
  %63 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 64), align 4, !dbg !1765
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 72, !dbg !1766
  store ptr addrspace(271) %63, ptr addrspace(271) %64, align 4, !dbg !1767
  %65 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 68), align 4, !dbg !1768
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 80, !dbg !1769
  store ptr addrspace(271) %65, ptr addrspace(271) %66, align 4, !dbg !1770
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 76, !dbg !1771
  store i32 -1, ptr addrspace(271) %67, align 4, !dbg !1772
  tail call void @PortA11y_FontText(i32 noundef %2, i32 noundef %0, i32 noundef %41) #20, !dbg !1773
  tail call void @Font_AdvanceCursor(ptr noundef %11) #21, !dbg !1775
  ret void, !dbg !1776
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Font_AdvanceCursor(ptr noundef readonly captures(none) %0) local_unnamed_addr #8 !dbg !1777 {
  %2 = alloca i32, align 4, !DIAssignID !1789
    #dbg_assign(i1 poison, !1782, !DIExpression(), !1789, ptr %2, !DIExpression(), !1790)
  %3 = alloca i32, align 4, !DIAssignID !1791
    #dbg_assign(i1 poison, !1783, !DIExpression(), !1791, ptr %3, !DIExpression(), !1790)
    #dbg_value(ptr %0, !1781, !DIExpression(), !1790)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #22, !dbg !1792
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #22, !dbg !1793
  %4 = load i32, ptr %0, align 4, !dbg !1794
    #dbg_value(i32 %4, !1784, !DIExpression(), !1790)
  %5 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gFontCursor, i64 8), align 4, !dbg !1795
  store i32 %5, ptr %2, align 4, !dbg !1796, !DIAssignID !1797
    #dbg_assign(i32 %5, !1782, !DIExpression(), !1797, ptr %2, !DIExpression(), !1790)
  %6 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gFontCursor, i64 12), align 4, !dbg !1798
  store i32 %6, ptr %3, align 4, !dbg !1799, !DIAssignID !1800
    #dbg_assign(i32 %6, !1783, !DIExpression(), !1800, ptr %3, !DIExpression(), !1790)
  switch i32 %4, label %80 [
    i32 0, label %7
    i32 1, label %7
    i32 2, label %27
    i32 3, label %27
    i32 4, label %32
  ], !dbg !1801

7:                                                ; preds = %1, %1
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !1802
  %9 = load i32, ptr %8, align 4, !dbg !1804
  %10 = inttoptr i32 %9 to ptr addrspace(271), !dbg !1805
    #dbg_value(ptr addrspace(271) %10, !1785, !DIExpression(), !1790)
  %11 = icmp eq i32 %4, 1
  %12 = select i1 %11, i32 1, i32 2
  br label %13, !dbg !1806

13:                                               ; preds = %22, %7
  %14 = phi ptr addrspace(271) [ %10, %7 ], [ %24, %22 ], !dbg !1807
    #dbg_value(ptr addrspace(271) %14, !1785, !DIExpression(), !1790)
    #dbg_value(i32 %4, !1091, !DIExpression(), !1808)
    #dbg_value(ptr poison, !1096, !DIExpression(), !1808)
  switch i32 %4, label %20 [
    i32 0, label %15
    i32 1, label %17
  ], !dbg !1811

15:                                               ; preds = %13
  %16 = load i16, ptr addrspace(271) %14, align 2, !dbg !1812
  br label %22, !dbg !1813

17:                                               ; preds = %13
  %18 = load i8, ptr addrspace(271) %14, align 1, !dbg !1814
  %19 = sext i8 %18 to i16, !dbg !1815
  br label %22, !dbg !1816

20:                                               ; preds = %13
  %21 = load i16, ptr addrspace(271) %14, align 2, !dbg !1817
  br label %22, !dbg !1818

22:                                               ; preds = %15, %17, %20
  %23 = phi i16 [ %21, %20 ], [ %16, %15 ], [ %19, %17 ], !dbg !1819
    #dbg_value(i16 %23, !1786, !DIExpression(), !1790)
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 %12, !dbg !1820
    #dbg_value(ptr addrspace(271) %24, !1785, !DIExpression(), !1790)
  %25 = call i32 @Font_AdvanceChar(ptr noundef nonnull %0, ptr noundef nonnull %2, ptr noundef nonnull %3, i16 noundef %23) #21, !dbg !1821
  %26 = icmp eq i32 %25, 0, !dbg !1822
  br i1 %26, label %13, label %80, !dbg !1823, !llvm.loop !1824

27:                                               ; preds = %1, %1
  %28 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !1826
  %29 = load i32, ptr %28, align 4, !dbg !1826
  %30 = trunc i32 %29 to i16, !dbg !1827
  %31 = call i32 @Font_AdvanceChar(ptr noundef nonnull %0, ptr noundef nonnull %2, ptr noundef nonnull %3, i16 noundef %30) #21, !dbg !1828
  br label %80, !dbg !1829

32:                                               ; preds = %1
  %33 = getelementptr inbounds nuw i8, ptr %0, i64 14, !dbg !1830
  %34 = load i16, ptr %33, align 2, !dbg !1830
    #dbg_value(i16 %34, !1152, !DIExpression(DW_OP_LLVM_convert, 16, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !1831)
    #dbg_value(i32 1, !1155, !DIExpression(), !1831)
    #dbg_value(i32 1, !1156, !DIExpression(), !1831)
  %35 = icmp sgt i16 %34, 1, !dbg !1833
  br i1 %35, label %36, label %50, !dbg !1834

36:                                               ; preds = %32
  %37 = sext i16 %34 to i32, !dbg !1835
    #dbg_value(i32 %37, !1152, !DIExpression(), !1831)
  %38 = add nsw i32 %37, -1, !dbg !1836
  %39 = add nsw i32 %37, -2, !dbg !1836
  %40 = and i32 %38, 7, !dbg !1836
  %41 = icmp ult i32 %39, 7, !dbg !1836
  br i1 %41, label %54, label %42, !dbg !1836

42:                                               ; preds = %36
  %43 = and i32 %38, -8, !dbg !1836
  br label %44, !dbg !1836

44:                                               ; preds = %44, %42
  %45 = phi i32 [ 1, %42 ], [ %47, %44 ]
  %46 = phi i32 [ 0, %42 ], [ %48, %44 ]
    #dbg_value(i32 poison, !1156, !DIExpression(), !1831)
    #dbg_value(i32 %45, !1155, !DIExpression(), !1831)
    #dbg_value(i32 %45, !1155, !DIExpression(DW_OP_constu, 10, DW_OP_mul, DW_OP_stack_value), !1831)
    #dbg_value(i32 poison, !1156, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1831)
    #dbg_value(i32 %45, !1155, !DIExpression(DW_OP_constu, 100, DW_OP_mul, DW_OP_stack_value), !1831)
    #dbg_value(i32 poison, !1156, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !1831)
    #dbg_value(i32 %45, !1155, !DIExpression(DW_OP_constu, 1000, DW_OP_mul, DW_OP_stack_value), !1831)
    #dbg_value(i32 poison, !1156, !DIExpression(DW_OP_plus_uconst, 3, DW_OP_stack_value), !1831)
    #dbg_value(i32 %45, !1155, !DIExpression(DW_OP_constu, 10000, DW_OP_mul, DW_OP_stack_value), !1831)
    #dbg_value(i32 poison, !1156, !DIExpression(DW_OP_plus_uconst, 4, DW_OP_stack_value), !1831)
    #dbg_value(i32 %45, !1155, !DIExpression(DW_OP_constu, 100000, DW_OP_mul, DW_OP_stack_value), !1831)
    #dbg_value(i32 poison, !1156, !DIExpression(DW_OP_plus_uconst, 5, DW_OP_stack_value), !1831)
    #dbg_value(i32 %45, !1155, !DIExpression(DW_OP_constu, 1000000, DW_OP_mul, DW_OP_stack_value), !1831)
    #dbg_value(i32 poison, !1156, !DIExpression(DW_OP_plus_uconst, 6, DW_OP_stack_value), !1831)
    #dbg_value(i32 %45, !1155, !DIExpression(DW_OP_constu, 10000000, DW_OP_mul, DW_OP_stack_value), !1831)
    #dbg_value(i32 poison, !1156, !DIExpression(DW_OP_plus_uconst, 7, DW_OP_stack_value), !1831)
  %47 = mul nuw nsw i32 %45, 100000000, !dbg !1837
    #dbg_value(i32 %47, !1155, !DIExpression(), !1831)
    #dbg_value(i32 poison, !1156, !DIExpression(DW_OP_plus_uconst, 8, DW_OP_stack_value), !1831)
  %48 = add i32 %46, 8, !dbg !1838
  %49 = icmp eq i32 %48, %43, !dbg !1838
  br i1 %49, label %52, label %44, !dbg !1838, !llvm.loop !1839

50:                                               ; preds = %32
    #dbg_value(i32 1, !1787, !DIExpression(), !1790)
    #dbg_value(i32 0, !1788, !DIExpression(), !1790)
  %51 = icmp eq i16 %34, 1, !dbg !1841
  br i1 %51, label %63, label %80, !dbg !1843

52:                                               ; preds = %44
  %53 = icmp eq i32 %40, 0, !dbg !1836
  br i1 %53, label %63, label %54, !dbg !1836

54:                                               ; preds = %52, %36
  %55 = phi i32 [ 1, %36 ], [ %47, %52 ]
  %56 = icmp ne i32 %40, 0, !dbg !1844
  tail call void @llvm.assume(i1 %56), !dbg !1844
  br label %57, !dbg !1844

57:                                               ; preds = %57, %54
  %58 = phi i32 [ %60, %57 ], [ %55, %54 ]
  %59 = phi i32 [ %61, %57 ], [ 0, %54 ]
    #dbg_value(i32 poison, !1156, !DIExpression(), !1831)
    #dbg_value(i32 %58, !1155, !DIExpression(), !1831)
  %60 = mul nuw nsw i32 %58, 10, !dbg !1845
    #dbg_value(i32 %60, !1155, !DIExpression(), !1831)
    #dbg_value(i32 poison, !1156, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1831)
  %61 = add i32 %59, 1, !dbg !1846
  %62 = icmp eq i32 %61, %40, !dbg !1846
  br i1 %62, label %63, label %57, !dbg !1846, !llvm.loop !1847

63:                                               ; preds = %52, %57, %50
  %64 = phi i32 [ 1, %50 ], [ %47, %52 ], [ %60, %57 ]
  %65 = getelementptr inbounds nuw i8, ptr %0, i64 4
  br label %66, !dbg !1843

66:                                               ; preds = %63, %66
  %67 = phi i32 [ 0, %63 ], [ %76, %66 ]
  %68 = phi i32 [ %64, %63 ], [ %75, %66 ]
    #dbg_value(i32 %67, !1788, !DIExpression(), !1790)
    #dbg_value(i32 %68, !1787, !DIExpression(), !1790)
  %69 = load i32, ptr %65, align 4, !dbg !1848
  %70 = sdiv i32 %69, %68, !dbg !1850
  %71 = srem i32 %70, 10, !dbg !1851
  %72 = trunc nsw i32 %71 to i16, !dbg !1852
  %73 = add nsw i16 %72, 48, !dbg !1852
  %74 = call i32 @Font_AdvanceChar(ptr noundef nonnull %0, ptr noundef nonnull %2, ptr noundef nonnull %3, i16 noundef %73) #21, !dbg !1853
  %75 = udiv i32 %68, 10, !dbg !1854
    #dbg_value(i32 %75, !1787, !DIExpression(), !1790)
  %76 = add nuw nsw i32 %67, 1, !dbg !1855
    #dbg_value(i32 %76, !1788, !DIExpression(), !1790)
  %77 = load i16, ptr %33, align 2, !dbg !1856
  %78 = sext i16 %77 to i32, !dbg !1857
  %79 = icmp slt i32 %76, %78, !dbg !1858
  br i1 %79, label %66, label %80, !dbg !1859, !llvm.loop !1860

80:                                               ; preds = %66, %22, %50, %1, %27
  %81 = load i32, ptr %2, align 4, !dbg !1863
  store i32 %81, ptr getelementptr inbounds nuw (i8, ptr @gFontCursor, i64 8), align 4, !dbg !1864
  %82 = load i32, ptr %3, align 4, !dbg !1865
  store i32 %82, ptr getelementptr inbounds nuw (i8, ptr @gFontCursor, i64 12), align 4, !dbg !1866
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #22, !dbg !1867
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #22, !dbg !1867
  ret void, !dbg !1868
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local ptr @Font_NewCmd(i32 noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, i32 noundef %5) local_unnamed_addr #2 !dbg !1668 {
    #dbg_value(i32 %0, !1667, !DIExpression(), !1869)
    #dbg_value(i32 %1, !1672, !DIExpression(), !1869)
    #dbg_value(i32 %2, !1673, !DIExpression(), !1869)
    #dbg_value(i32 %3, !1674, !DIExpression(), !1869)
    #dbg_value(i32 %4, !1675, !DIExpression(), !1869)
    #dbg_value(i32 %5, !1676, !DIExpression(), !1869)
  %7 = load ptr addrspace(271), ptr @gFontCmds, align 4, !dbg !1870
  %8 = load i32, ptr @gFontCmdCount, align 4, !dbg !1872
  %9 = add nsw i32 %8, 1, !dbg !1873
  store i32 %9, ptr @gFontCmdCount, align 4, !dbg !1874
  %10 = getelementptr inbounds %struct.FontCmd, ptr addrspace(271) %7, i32 %8, !dbg !1875
  %11 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !1876
    #dbg_value(ptr addrspace(271) %10, !1677, !DIExpression(), !1869)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 4, !dbg !1877
  store i32 %0, ptr addrspace(271) %12, align 4, !dbg !1878
  %13 = trunc i32 %2 to i16, !dbg !1879
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 8, !dbg !1880
  store i16 %13, ptr addrspace(271) %14, align 4, !dbg !1881
  %15 = trunc i32 %3 to i16, !dbg !1882
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 10, !dbg !1883
  store i16 %15, ptr addrspace(271) %16, align 2, !dbg !1884
  %17 = trunc i32 %1 to i16, !dbg !1885
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 14, !dbg !1886
  store i16 %17, ptr addrspace(271) %18, align 2, !dbg !1887
  %19 = trunc i32 %4 to i16, !dbg !1888
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 12, !dbg !1889
  store i16 %19, ptr addrspace(271) %20, align 4, !dbg !1890
  store i32 %5, ptr addrspace(271) %10, align 4, !dbg !1891
  %21 = load float, ptr @gFontStyle, align 4, !dbg !1892
  %22 = load float, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 8), align 4, !dbg !1893
  %23 = fmul float %21, %22, !dbg !1894
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 16, !dbg !1895
  store float %23, ptr addrspace(271) %24, align 4, !dbg !1896
  %25 = load float, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 4), align 4, !dbg !1897
  %26 = load float, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 8), align 4, !dbg !1898
  %27 = fmul float %25, %26, !dbg !1899
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 20, !dbg !1900
  store float %27, ptr addrspace(271) %28, align 4, !dbg !1901
  %29 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 20), align 4, !dbg !1902
  %30 = trunc i32 %29 to i16, !dbg !1903
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 24, !dbg !1904
  store i16 %30, ptr addrspace(271) %31, align 4, !dbg !1905
  %32 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 24), align 4, !dbg !1906
  %33 = trunc i32 %32 to i16, !dbg !1907
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 26, !dbg !1908
  store i16 %33, ptr addrspace(271) %34, align 2, !dbg !1909
  %35 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 12), align 4, !dbg !1910
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 28, !dbg !1911
  store i32 %35, ptr addrspace(271) %36, align 4, !dbg !1912
  %37 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 16), align 4, !dbg !1913
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 32, !dbg !1914
  store i32 %37, ptr addrspace(271) %38, align 4, !dbg !1915
  %39 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 28), align 4, !dbg !1916
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 60, !dbg !1917
  store i32 %39, ptr addrspace(271) %40, align 4, !dbg !1918
  %41 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 32), align 4, !dbg !1919
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 64, !dbg !1920
  store i32 %41, ptr addrspace(271) %42, align 4, !dbg !1921
  %43 = load i16, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 48), align 4, !dbg !1922
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 48, !dbg !1923
  store i16 %43, ptr addrspace(271) %44, align 4, !dbg !1924
  %45 = load i16, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 50), align 2, !dbg !1925
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 50, !dbg !1926
  store i16 %45, ptr addrspace(271) %46, align 2, !dbg !1927
  %47 = load i16, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 52), align 4, !dbg !1928
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 52, !dbg !1929
  store i16 %47, ptr addrspace(271) %48, align 4, !dbg !1930
  %49 = load i16, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 54), align 2, !dbg !1931
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 54, !dbg !1932
  store i16 %49, ptr addrspace(271) %50, align 2, !dbg !1933
  %51 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 56), align 4, !dbg !1934
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 56, !dbg !1935
  store i32 %51, ptr addrspace(271) %52, align 4, !dbg !1936
  %53 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 36), align 4, !dbg !1937
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 36, !dbg !1938
  store i32 %53, ptr addrspace(271) %54, align 4, !dbg !1939
  %55 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 40), align 4, !dbg !1940
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 40, !dbg !1941
  store i32 %55, ptr addrspace(271) %56, align 4, !dbg !1942
  %57 = load i16, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 44), align 4, !dbg !1943
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 44, !dbg !1944
  store i16 %57, ptr addrspace(271) %58, align 4, !dbg !1945
  %59 = load i16, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 46), align 2, !dbg !1946
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 46, !dbg !1947
  store i16 %59, ptr addrspace(271) %60, align 2, !dbg !1948
  %61 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 60), align 4, !dbg !1949
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 68, !dbg !1950
  store ptr addrspace(271) %61, ptr addrspace(271) %62, align 4, !dbg !1951
  %63 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 64), align 4, !dbg !1952
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 72, !dbg !1953
  store ptr addrspace(271) %63, ptr addrspace(271) %64, align 4, !dbg !1954
  %65 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 68), align 4, !dbg !1955
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 80, !dbg !1956
  store ptr addrspace(271) %65, ptr addrspace(271) %66, align 4, !dbg !1957
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 76, !dbg !1958
  store i32 -1, ptr addrspace(271) %67, align 4, !dbg !1959
  tail call void @PortA11y_FontText(i32 noundef %5, i32 noundef %0, i32 noundef %41) #20, !dbg !1960
  ret ptr %11, !dbg !1961
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local ptr @Font_AddCmdAt(i32 noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4) local_unnamed_addr #2 !dbg !1962 {
    #dbg_value(i32 %0, !1966, !DIExpression(), !1971)
    #dbg_value(i32 %1, !1967, !DIExpression(), !1971)
    #dbg_value(i32 %2, !1968, !DIExpression(), !1971)
    #dbg_value(i32 %3, !1969, !DIExpression(), !1971)
    #dbg_value(i32 %4, !1970, !DIExpression(), !1971)
    #dbg_value(i32 %2, !1667, !DIExpression(), !1972)
    #dbg_value(i32 %3, !1672, !DIExpression(), !1972)
    #dbg_value(i32 %0, !1673, !DIExpression(), !1972)
    #dbg_value(i32 %1, !1674, !DIExpression(), !1972)
    #dbg_value(i32 %0, !1675, !DIExpression(), !1972)
    #dbg_value(i32 %4, !1676, !DIExpression(), !1972)
  %6 = load ptr addrspace(271), ptr @gFontCmds, align 4, !dbg !1974
  %7 = load i32, ptr @gFontCmdCount, align 4, !dbg !1976
  %8 = add nsw i32 %7, 1, !dbg !1977
  store i32 %8, ptr @gFontCmdCount, align 4, !dbg !1978
  %9 = getelementptr inbounds %struct.FontCmd, ptr addrspace(271) %6, i32 %7, !dbg !1979
  %10 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !1980
    #dbg_value(ptr addrspace(271) %9, !1677, !DIExpression(), !1972)
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 4, !dbg !1981
  store i32 %2, ptr addrspace(271) %11, align 4, !dbg !1982
  %12 = trunc i32 %0 to i16, !dbg !1983
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 8, !dbg !1984
  store i16 %12, ptr addrspace(271) %13, align 4, !dbg !1985
  %14 = trunc i32 %1 to i16, !dbg !1986
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 10, !dbg !1987
  store i16 %14, ptr addrspace(271) %15, align 2, !dbg !1988
  %16 = trunc i32 %3 to i16, !dbg !1989
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 14, !dbg !1990
  store i16 %16, ptr addrspace(271) %17, align 2, !dbg !1991
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 12, !dbg !1992
  store i16 %12, ptr addrspace(271) %18, align 4, !dbg !1993
  store i32 %4, ptr addrspace(271) %9, align 4, !dbg !1994
  %19 = load float, ptr @gFontStyle, align 4, !dbg !1995
  %20 = load float, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 8), align 4, !dbg !1996
  %21 = fmul float %19, %20, !dbg !1997
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 16, !dbg !1998
  store float %21, ptr addrspace(271) %22, align 4, !dbg !1999
  %23 = load float, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 4), align 4, !dbg !2000
  %24 = load float, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 8), align 4, !dbg !2001
  %25 = fmul float %23, %24, !dbg !2002
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 20, !dbg !2003
  store float %25, ptr addrspace(271) %26, align 4, !dbg !2004
  %27 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 20), align 4, !dbg !2005
  %28 = trunc i32 %27 to i16, !dbg !2006
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 24, !dbg !2007
  store i16 %28, ptr addrspace(271) %29, align 4, !dbg !2008
  %30 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 24), align 4, !dbg !2009
  %31 = trunc i32 %30 to i16, !dbg !2010
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 26, !dbg !2011
  store i16 %31, ptr addrspace(271) %32, align 2, !dbg !2012
  %33 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 12), align 4, !dbg !2013
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 28, !dbg !2014
  store i32 %33, ptr addrspace(271) %34, align 4, !dbg !2015
  %35 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 16), align 4, !dbg !2016
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 32, !dbg !2017
  store i32 %35, ptr addrspace(271) %36, align 4, !dbg !2018
  %37 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 28), align 4, !dbg !2019
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 60, !dbg !2020
  store i32 %37, ptr addrspace(271) %38, align 4, !dbg !2021
  %39 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 32), align 4, !dbg !2022
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 64, !dbg !2023
  store i32 %39, ptr addrspace(271) %40, align 4, !dbg !2024
  %41 = load i16, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 48), align 4, !dbg !2025
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 48, !dbg !2026
  store i16 %41, ptr addrspace(271) %42, align 4, !dbg !2027
  %43 = load i16, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 50), align 2, !dbg !2028
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 50, !dbg !2029
  store i16 %43, ptr addrspace(271) %44, align 2, !dbg !2030
  %45 = load i16, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 52), align 4, !dbg !2031
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 52, !dbg !2032
  store i16 %45, ptr addrspace(271) %46, align 4, !dbg !2033
  %47 = load i16, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 54), align 2, !dbg !2034
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 54, !dbg !2035
  store i16 %47, ptr addrspace(271) %48, align 2, !dbg !2036
  %49 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 56), align 4, !dbg !2037
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 56, !dbg !2038
  store i32 %49, ptr addrspace(271) %50, align 4, !dbg !2039
  %51 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 36), align 4, !dbg !2040
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 36, !dbg !2041
  store i32 %51, ptr addrspace(271) %52, align 4, !dbg !2042
  %53 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 40), align 4, !dbg !2043
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 40, !dbg !2044
  store i32 %53, ptr addrspace(271) %54, align 4, !dbg !2045
  %55 = load i16, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 44), align 4, !dbg !2046
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 44, !dbg !2047
  store i16 %55, ptr addrspace(271) %56, align 4, !dbg !2048
  %57 = load i16, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 46), align 2, !dbg !2049
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 46, !dbg !2050
  store i16 %57, ptr addrspace(271) %58, align 2, !dbg !2051
  %59 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 60), align 4, !dbg !2052
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 68, !dbg !2053
  store ptr addrspace(271) %59, ptr addrspace(271) %60, align 4, !dbg !2054
  %61 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 64), align 4, !dbg !2055
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 72, !dbg !2056
  store ptr addrspace(271) %61, ptr addrspace(271) %62, align 4, !dbg !2057
  %63 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 68), align 4, !dbg !2058
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 80, !dbg !2059
  store ptr addrspace(271) %63, ptr addrspace(271) %64, align 4, !dbg !2060
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 76, !dbg !2061
  store i32 -1, ptr addrspace(271) %65, align 4, !dbg !2062
  tail call void @PortA11y_FontText(i32 noundef %4, i32 noundef %2, i32 noundef %39) #20, !dbg !2063
  ret ptr %10, !dbg !2064
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Font_Print(ptr noundef %0) local_unnamed_addr #2 !dbg !2065 {
    #dbg_value(ptr %0, !2069, !DIExpression(), !2070)
  %2 = ptrtoint ptr %0 to i64, !dbg !2071
  %3 = trunc i64 %2 to i32, !dbg !2071
  tail call void @Font_AddCmd(i32 noundef %3, i32 noundef 0, i32 noundef 0) #21, !dbg !2072
  ret void, !dbg !2073
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Font_PrintAt(i32 noundef %0, i32 noundef %1, ptr noundef %2) local_unnamed_addr #2 !dbg !2074 {
    #dbg_value(i32 %0, !2078, !DIExpression(), !2081)
    #dbg_value(i32 %1, !2079, !DIExpression(), !2081)
    #dbg_value(ptr %2, !2080, !DIExpression(), !2081)
  %4 = ptrtoint ptr %2 to i64, !dbg !2082
  %5 = trunc i64 %4 to i32, !dbg !2082
    #dbg_value(i32 %0, !1966, !DIExpression(), !2083)
    #dbg_value(i32 %1, !1967, !DIExpression(), !2083)
    #dbg_value(i32 %5, !1968, !DIExpression(), !2083)
    #dbg_value(i32 0, !1969, !DIExpression(), !2083)
    #dbg_value(i32 0, !1970, !DIExpression(), !2083)
    #dbg_value(i32 %5, !1667, !DIExpression(), !2085)
    #dbg_value(i32 0, !1672, !DIExpression(), !2085)
    #dbg_value(i32 %0, !1673, !DIExpression(), !2085)
    #dbg_value(i32 %1, !1674, !DIExpression(), !2085)
    #dbg_value(i32 %0, !1675, !DIExpression(), !2085)
    #dbg_value(i32 0, !1676, !DIExpression(), !2085)
  %6 = load ptr addrspace(271), ptr @gFontCmds, align 4, !dbg !2087
  %7 = load i32, ptr @gFontCmdCount, align 4, !dbg !2089
  %8 = add nsw i32 %7, 1, !dbg !2090
  store i32 %8, ptr @gFontCmdCount, align 4, !dbg !2091
  %9 = getelementptr inbounds %struct.FontCmd, ptr addrspace(271) %6, i32 %7, !dbg !2092
    #dbg_value(ptr addrspace(271) %9, !1677, !DIExpression(), !2085)
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 4, !dbg !2093
  store i32 %5, ptr addrspace(271) %10, align 4, !dbg !2094
  %11 = trunc i32 %0 to i16, !dbg !2095
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 8, !dbg !2096
  store i16 %11, ptr addrspace(271) %12, align 4, !dbg !2097
  %13 = trunc i32 %1 to i16, !dbg !2098
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 10, !dbg !2099
  store i16 %13, ptr addrspace(271) %14, align 2, !dbg !2100
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 14, !dbg !2101
  store i16 0, ptr addrspace(271) %15, align 2, !dbg !2102
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 12, !dbg !2103
  store i16 %11, ptr addrspace(271) %16, align 4, !dbg !2104
  store i32 0, ptr addrspace(271) %9, align 4, !dbg !2105
  %17 = load float, ptr @gFontStyle, align 4, !dbg !2106
  %18 = load float, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 8), align 4, !dbg !2107
  %19 = fmul float %17, %18, !dbg !2108
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 16, !dbg !2109
  store float %19, ptr addrspace(271) %20, align 4, !dbg !2110
  %21 = load float, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 4), align 4, !dbg !2111
  %22 = load float, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 8), align 4, !dbg !2112
  %23 = fmul float %21, %22, !dbg !2113
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 20, !dbg !2114
  store float %23, ptr addrspace(271) %24, align 4, !dbg !2115
  %25 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 20), align 4, !dbg !2116
  %26 = trunc i32 %25 to i16, !dbg !2117
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 24, !dbg !2118
  store i16 %26, ptr addrspace(271) %27, align 4, !dbg !2119
  %28 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 24), align 4, !dbg !2120
  %29 = trunc i32 %28 to i16, !dbg !2121
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 26, !dbg !2122
  store i16 %29, ptr addrspace(271) %30, align 2, !dbg !2123
  %31 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 12), align 4, !dbg !2124
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 28, !dbg !2125
  store i32 %31, ptr addrspace(271) %32, align 4, !dbg !2126
  %33 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 16), align 4, !dbg !2127
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 32, !dbg !2128
  store i32 %33, ptr addrspace(271) %34, align 4, !dbg !2129
  %35 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 28), align 4, !dbg !2130
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 60, !dbg !2131
  store i32 %35, ptr addrspace(271) %36, align 4, !dbg !2132
  %37 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 32), align 4, !dbg !2133
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 64, !dbg !2134
  store i32 %37, ptr addrspace(271) %38, align 4, !dbg !2135
  %39 = load i16, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 48), align 4, !dbg !2136
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 48, !dbg !2137
  store i16 %39, ptr addrspace(271) %40, align 4, !dbg !2138
  %41 = load i16, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 50), align 2, !dbg !2139
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 50, !dbg !2140
  store i16 %41, ptr addrspace(271) %42, align 2, !dbg !2141
  %43 = load i16, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 52), align 4, !dbg !2142
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 52, !dbg !2143
  store i16 %43, ptr addrspace(271) %44, align 4, !dbg !2144
  %45 = load i16, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 54), align 2, !dbg !2145
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 54, !dbg !2146
  store i16 %45, ptr addrspace(271) %46, align 2, !dbg !2147
  %47 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 56), align 4, !dbg !2148
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 56, !dbg !2149
  store i32 %47, ptr addrspace(271) %48, align 4, !dbg !2150
  %49 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 36), align 4, !dbg !2151
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 36, !dbg !2152
  store i32 %49, ptr addrspace(271) %50, align 4, !dbg !2153
  %51 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 40), align 4, !dbg !2154
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 40, !dbg !2155
  store i32 %51, ptr addrspace(271) %52, align 4, !dbg !2156
  %53 = load i16, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 44), align 4, !dbg !2157
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 44, !dbg !2158
  store i16 %53, ptr addrspace(271) %54, align 4, !dbg !2159
  %55 = load i16, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 46), align 2, !dbg !2160
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 46, !dbg !2161
  store i16 %55, ptr addrspace(271) %56, align 2, !dbg !2162
  %57 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 60), align 4, !dbg !2163
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 68, !dbg !2164
  store ptr addrspace(271) %57, ptr addrspace(271) %58, align 4, !dbg !2165
  %59 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 64), align 4, !dbg !2166
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 72, !dbg !2167
  store ptr addrspace(271) %59, ptr addrspace(271) %60, align 4, !dbg !2168
  %61 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 68), align 4, !dbg !2169
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 80, !dbg !2170
  store ptr addrspace(271) %61, ptr addrspace(271) %62, align 4, !dbg !2171
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 76, !dbg !2172
  store i32 -1, ptr addrspace(271) %63, align 4, !dbg !2173
  tail call void @PortA11y_FontText(i32 noundef 0, i32 noundef %5, i32 noundef %37) #20, !dbg !2174
  ret void, !dbg !2175
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Font_PutChar(i16 noundef %0) local_unnamed_addr #2 !dbg !2176 {
    #dbg_value(i16 %0, !2180, !DIExpression(), !2181)
  %2 = zext i16 %0 to i32, !dbg !2182
  tail call void @Font_AddCmd(i32 noundef %2, i32 noundef 0, i32 noundef 2) #21, !dbg !2183
  ret void, !dbg !2184
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Font_PutCharAt(i32 noundef %0, i32 noundef %1, i16 noundef %2) local_unnamed_addr #2 !dbg !2185 {
    #dbg_value(i32 %0, !2189, !DIExpression(), !2192)
    #dbg_value(i32 %1, !2190, !DIExpression(), !2192)
    #dbg_value(i16 %2, !2191, !DIExpression(), !2192)
  %4 = zext i16 %2 to i32, !dbg !2193
    #dbg_value(i32 %0, !1966, !DIExpression(), !2194)
    #dbg_value(i32 %1, !1967, !DIExpression(), !2194)
    #dbg_value(i32 %4, !1968, !DIExpression(), !2194)
    #dbg_value(i32 0, !1969, !DIExpression(), !2194)
    #dbg_value(i32 2, !1970, !DIExpression(), !2194)
    #dbg_value(i32 %4, !1667, !DIExpression(), !2196)
    #dbg_value(i32 0, !1672, !DIExpression(), !2196)
    #dbg_value(i32 %0, !1673, !DIExpression(), !2196)
    #dbg_value(i32 %1, !1674, !DIExpression(), !2196)
    #dbg_value(i32 %0, !1675, !DIExpression(), !2196)
    #dbg_value(i32 2, !1676, !DIExpression(), !2196)
  %5 = load ptr addrspace(271), ptr @gFontCmds, align 4, !dbg !2198
  %6 = load i32, ptr @gFontCmdCount, align 4, !dbg !2200
  %7 = add nsw i32 %6, 1, !dbg !2201
  store i32 %7, ptr @gFontCmdCount, align 4, !dbg !2202
  %8 = getelementptr inbounds %struct.FontCmd, ptr addrspace(271) %5, i32 %6, !dbg !2203
    #dbg_value(ptr addrspace(271) %8, !1677, !DIExpression(), !2196)
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 4, !dbg !2204
  store i32 %4, ptr addrspace(271) %9, align 4, !dbg !2205
  %10 = trunc i32 %0 to i16, !dbg !2206
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 8, !dbg !2207
  store i16 %10, ptr addrspace(271) %11, align 4, !dbg !2208
  %12 = trunc i32 %1 to i16, !dbg !2209
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 10, !dbg !2210
  store i16 %12, ptr addrspace(271) %13, align 2, !dbg !2211
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 14, !dbg !2212
  store i16 0, ptr addrspace(271) %14, align 2, !dbg !2213
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 12, !dbg !2214
  store i16 %10, ptr addrspace(271) %15, align 4, !dbg !2215
  store i32 2, ptr addrspace(271) %8, align 4, !dbg !2216
  %16 = load float, ptr @gFontStyle, align 4, !dbg !2217
  %17 = load float, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 8), align 4, !dbg !2218
  %18 = fmul float %16, %17, !dbg !2219
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 16, !dbg !2220
  store float %18, ptr addrspace(271) %19, align 4, !dbg !2221
  %20 = load float, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 4), align 4, !dbg !2222
  %21 = load float, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 8), align 4, !dbg !2223
  %22 = fmul float %20, %21, !dbg !2224
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 20, !dbg !2225
  store float %22, ptr addrspace(271) %23, align 4, !dbg !2226
  %24 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 20), align 4, !dbg !2227
  %25 = trunc i32 %24 to i16, !dbg !2228
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 24, !dbg !2229
  store i16 %25, ptr addrspace(271) %26, align 4, !dbg !2230
  %27 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 24), align 4, !dbg !2231
  %28 = trunc i32 %27 to i16, !dbg !2232
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 26, !dbg !2233
  store i16 %28, ptr addrspace(271) %29, align 2, !dbg !2234
  %30 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 12), align 4, !dbg !2235
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 28, !dbg !2236
  store i32 %30, ptr addrspace(271) %31, align 4, !dbg !2237
  %32 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 16), align 4, !dbg !2238
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 32, !dbg !2239
  store i32 %32, ptr addrspace(271) %33, align 4, !dbg !2240
  %34 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 28), align 4, !dbg !2241
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 60, !dbg !2242
  store i32 %34, ptr addrspace(271) %35, align 4, !dbg !2243
  %36 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 32), align 4, !dbg !2244
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 64, !dbg !2245
  store i32 %36, ptr addrspace(271) %37, align 4, !dbg !2246
  %38 = load i16, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 48), align 4, !dbg !2247
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 48, !dbg !2248
  store i16 %38, ptr addrspace(271) %39, align 4, !dbg !2249
  %40 = load i16, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 50), align 2, !dbg !2250
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 50, !dbg !2251
  store i16 %40, ptr addrspace(271) %41, align 2, !dbg !2252
  %42 = load i16, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 52), align 4, !dbg !2253
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 52, !dbg !2254
  store i16 %42, ptr addrspace(271) %43, align 4, !dbg !2255
  %44 = load i16, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 54), align 2, !dbg !2256
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 54, !dbg !2257
  store i16 %44, ptr addrspace(271) %45, align 2, !dbg !2258
  %46 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 56), align 4, !dbg !2259
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 56, !dbg !2260
  store i32 %46, ptr addrspace(271) %47, align 4, !dbg !2261
  %48 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 36), align 4, !dbg !2262
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 36, !dbg !2263
  store i32 %48, ptr addrspace(271) %49, align 4, !dbg !2264
  %50 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 40), align 4, !dbg !2265
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 40, !dbg !2266
  store i32 %50, ptr addrspace(271) %51, align 4, !dbg !2267
  %52 = load i16, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 44), align 4, !dbg !2268
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 44, !dbg !2269
  store i16 %52, ptr addrspace(271) %53, align 4, !dbg !2270
  %54 = load i16, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 46), align 2, !dbg !2271
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 46, !dbg !2272
  store i16 %54, ptr addrspace(271) %55, align 2, !dbg !2273
  %56 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 60), align 4, !dbg !2274
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 68, !dbg !2275
  store ptr addrspace(271) %56, ptr addrspace(271) %57, align 4, !dbg !2276
  %58 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 64), align 4, !dbg !2277
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 72, !dbg !2278
  store ptr addrspace(271) %58, ptr addrspace(271) %59, align 4, !dbg !2279
  %60 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 68), align 4, !dbg !2280
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 80, !dbg !2281
  store ptr addrspace(271) %60, ptr addrspace(271) %61, align 4, !dbg !2282
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 76, !dbg !2283
  store i32 -1, ptr addrspace(271) %62, align 4, !dbg !2284
  tail call void @PortA11y_FontText(i32 noundef 2, i32 noundef %4, i32 noundef %36) #20, !dbg !2285
  ret void, !dbg !2286
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Font_PrintAscii(ptr noundef %0) local_unnamed_addr #2 !dbg !2287 {
    #dbg_value(ptr %0, !2291, !DIExpression(), !2292)
  %2 = ptrtoint ptr %0 to i64, !dbg !2293
  %3 = trunc i64 %2 to i32, !dbg !2293
  tail call void @Font_AddCmd(i32 noundef %3, i32 noundef 0, i32 noundef 1) #21, !dbg !2294
  ret void, !dbg !2295
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Font_PrintAsciiAt(i32 noundef %0, i32 noundef %1, ptr noundef %2) local_unnamed_addr #2 !dbg !2296 {
    #dbg_value(i32 %0, !2300, !DIExpression(), !2303)
    #dbg_value(i32 %1, !2301, !DIExpression(), !2303)
    #dbg_value(ptr %2, !2302, !DIExpression(), !2303)
  %4 = ptrtoint ptr %2 to i64, !dbg !2304
  %5 = trunc i64 %4 to i32, !dbg !2304
    #dbg_value(i32 %0, !1966, !DIExpression(), !2305)
    #dbg_value(i32 %1, !1967, !DIExpression(), !2305)
    #dbg_value(i32 %5, !1968, !DIExpression(), !2305)
    #dbg_value(i32 0, !1969, !DIExpression(), !2305)
    #dbg_value(i32 1, !1970, !DIExpression(), !2305)
    #dbg_value(i32 %5, !1667, !DIExpression(), !2307)
    #dbg_value(i32 0, !1672, !DIExpression(), !2307)
    #dbg_value(i32 %0, !1673, !DIExpression(), !2307)
    #dbg_value(i32 %1, !1674, !DIExpression(), !2307)
    #dbg_value(i32 %0, !1675, !DIExpression(), !2307)
    #dbg_value(i32 1, !1676, !DIExpression(), !2307)
  %6 = load ptr addrspace(271), ptr @gFontCmds, align 4, !dbg !2309
  %7 = load i32, ptr @gFontCmdCount, align 4, !dbg !2311
  %8 = add nsw i32 %7, 1, !dbg !2312
  store i32 %8, ptr @gFontCmdCount, align 4, !dbg !2313
  %9 = getelementptr inbounds %struct.FontCmd, ptr addrspace(271) %6, i32 %7, !dbg !2314
    #dbg_value(ptr addrspace(271) %9, !1677, !DIExpression(), !2307)
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 4, !dbg !2315
  store i32 %5, ptr addrspace(271) %10, align 4, !dbg !2316
  %11 = trunc i32 %0 to i16, !dbg !2317
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 8, !dbg !2318
  store i16 %11, ptr addrspace(271) %12, align 4, !dbg !2319
  %13 = trunc i32 %1 to i16, !dbg !2320
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 10, !dbg !2321
  store i16 %13, ptr addrspace(271) %14, align 2, !dbg !2322
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 14, !dbg !2323
  store i16 0, ptr addrspace(271) %15, align 2, !dbg !2324
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 12, !dbg !2325
  store i16 %11, ptr addrspace(271) %16, align 4, !dbg !2326
  store i32 1, ptr addrspace(271) %9, align 4, !dbg !2327
  %17 = load float, ptr @gFontStyle, align 4, !dbg !2328
  %18 = load float, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 8), align 4, !dbg !2329
  %19 = fmul float %17, %18, !dbg !2330
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 16, !dbg !2331
  store float %19, ptr addrspace(271) %20, align 4, !dbg !2332
  %21 = load float, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 4), align 4, !dbg !2333
  %22 = load float, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 8), align 4, !dbg !2334
  %23 = fmul float %21, %22, !dbg !2335
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 20, !dbg !2336
  store float %23, ptr addrspace(271) %24, align 4, !dbg !2337
  %25 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 20), align 4, !dbg !2338
  %26 = trunc i32 %25 to i16, !dbg !2339
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 24, !dbg !2340
  store i16 %26, ptr addrspace(271) %27, align 4, !dbg !2341
  %28 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 24), align 4, !dbg !2342
  %29 = trunc i32 %28 to i16, !dbg !2343
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 26, !dbg !2344
  store i16 %29, ptr addrspace(271) %30, align 2, !dbg !2345
  %31 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 12), align 4, !dbg !2346
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 28, !dbg !2347
  store i32 %31, ptr addrspace(271) %32, align 4, !dbg !2348
  %33 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 16), align 4, !dbg !2349
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 32, !dbg !2350
  store i32 %33, ptr addrspace(271) %34, align 4, !dbg !2351
  %35 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 28), align 4, !dbg !2352
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 60, !dbg !2353
  store i32 %35, ptr addrspace(271) %36, align 4, !dbg !2354
  %37 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 32), align 4, !dbg !2355
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 64, !dbg !2356
  store i32 %37, ptr addrspace(271) %38, align 4, !dbg !2357
  %39 = load i16, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 48), align 4, !dbg !2358
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 48, !dbg !2359
  store i16 %39, ptr addrspace(271) %40, align 4, !dbg !2360
  %41 = load i16, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 50), align 2, !dbg !2361
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 50, !dbg !2362
  store i16 %41, ptr addrspace(271) %42, align 2, !dbg !2363
  %43 = load i16, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 52), align 4, !dbg !2364
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 52, !dbg !2365
  store i16 %43, ptr addrspace(271) %44, align 4, !dbg !2366
  %45 = load i16, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 54), align 2, !dbg !2367
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 54, !dbg !2368
  store i16 %45, ptr addrspace(271) %46, align 2, !dbg !2369
  %47 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 56), align 4, !dbg !2370
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 56, !dbg !2371
  store i32 %47, ptr addrspace(271) %48, align 4, !dbg !2372
  %49 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 36), align 4, !dbg !2373
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 36, !dbg !2374
  store i32 %49, ptr addrspace(271) %50, align 4, !dbg !2375
  %51 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 40), align 4, !dbg !2376
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 40, !dbg !2377
  store i32 %51, ptr addrspace(271) %52, align 4, !dbg !2378
  %53 = load i16, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 44), align 4, !dbg !2379
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 44, !dbg !2380
  store i16 %53, ptr addrspace(271) %54, align 4, !dbg !2381
  %55 = load i16, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 46), align 2, !dbg !2382
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 46, !dbg !2383
  store i16 %55, ptr addrspace(271) %56, align 2, !dbg !2384
  %57 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 60), align 4, !dbg !2385
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 68, !dbg !2386
  store ptr addrspace(271) %57, ptr addrspace(271) %58, align 4, !dbg !2387
  %59 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 64), align 4, !dbg !2388
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 72, !dbg !2389
  store ptr addrspace(271) %59, ptr addrspace(271) %60, align 4, !dbg !2390
  %61 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 68), align 4, !dbg !2391
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 80, !dbg !2392
  store ptr addrspace(271) %61, ptr addrspace(271) %62, align 4, !dbg !2393
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 76, !dbg !2394
  store i32 -1, ptr addrspace(271) %63, align 4, !dbg !2395
  tail call void @PortA11y_FontText(i32 noundef 1, i32 noundef %5, i32 noundef %37) #20, !dbg !2396
  ret void, !dbg !2397
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Font_PutAsciiChar(i8 noundef %0) local_unnamed_addr #2 !dbg !2398 {
    #dbg_value(i8 %0, !2402, !DIExpression(), !2403)
  %2 = sext i8 %0 to i32, !dbg !2404
  tail call void @Font_AddCmd(i32 noundef %2, i32 noundef 0, i32 noundef 3) #21, !dbg !2405
  ret void, !dbg !2406
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Font_PutAsciiCharAt(i32 noundef %0, i32 noundef %1, i8 noundef %2) local_unnamed_addr #2 !dbg !2407 {
    #dbg_value(i32 %0, !2411, !DIExpression(), !2414)
    #dbg_value(i32 %1, !2412, !DIExpression(), !2414)
    #dbg_value(i8 %2, !2413, !DIExpression(), !2414)
  %4 = sext i8 %2 to i32, !dbg !2415
    #dbg_value(i32 %0, !1966, !DIExpression(), !2416)
    #dbg_value(i32 %1, !1967, !DIExpression(), !2416)
    #dbg_value(i32 %4, !1968, !DIExpression(), !2416)
    #dbg_value(i32 0, !1969, !DIExpression(), !2416)
    #dbg_value(i32 3, !1970, !DIExpression(), !2416)
    #dbg_value(i32 %4, !1667, !DIExpression(), !2418)
    #dbg_value(i32 0, !1672, !DIExpression(), !2418)
    #dbg_value(i32 %0, !1673, !DIExpression(), !2418)
    #dbg_value(i32 %1, !1674, !DIExpression(), !2418)
    #dbg_value(i32 %0, !1675, !DIExpression(), !2418)
    #dbg_value(i32 3, !1676, !DIExpression(), !2418)
  %5 = load ptr addrspace(271), ptr @gFontCmds, align 4, !dbg !2420
  %6 = load i32, ptr @gFontCmdCount, align 4, !dbg !2422
  %7 = add nsw i32 %6, 1, !dbg !2423
  store i32 %7, ptr @gFontCmdCount, align 4, !dbg !2424
  %8 = getelementptr inbounds %struct.FontCmd, ptr addrspace(271) %5, i32 %6, !dbg !2425
    #dbg_value(ptr addrspace(271) %8, !1677, !DIExpression(), !2418)
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 4, !dbg !2426
  store i32 %4, ptr addrspace(271) %9, align 4, !dbg !2427
  %10 = trunc i32 %0 to i16, !dbg !2428
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 8, !dbg !2429
  store i16 %10, ptr addrspace(271) %11, align 4, !dbg !2430
  %12 = trunc i32 %1 to i16, !dbg !2431
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 10, !dbg !2432
  store i16 %12, ptr addrspace(271) %13, align 2, !dbg !2433
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 14, !dbg !2434
  store i16 0, ptr addrspace(271) %14, align 2, !dbg !2435
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 12, !dbg !2436
  store i16 %10, ptr addrspace(271) %15, align 4, !dbg !2437
  store i32 3, ptr addrspace(271) %8, align 4, !dbg !2438
  %16 = load float, ptr @gFontStyle, align 4, !dbg !2439
  %17 = load float, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 8), align 4, !dbg !2440
  %18 = fmul float %16, %17, !dbg !2441
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 16, !dbg !2442
  store float %18, ptr addrspace(271) %19, align 4, !dbg !2443
  %20 = load float, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 4), align 4, !dbg !2444
  %21 = load float, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 8), align 4, !dbg !2445
  %22 = fmul float %20, %21, !dbg !2446
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 20, !dbg !2447
  store float %22, ptr addrspace(271) %23, align 4, !dbg !2448
  %24 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 20), align 4, !dbg !2449
  %25 = trunc i32 %24 to i16, !dbg !2450
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 24, !dbg !2451
  store i16 %25, ptr addrspace(271) %26, align 4, !dbg !2452
  %27 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 24), align 4, !dbg !2453
  %28 = trunc i32 %27 to i16, !dbg !2454
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 26, !dbg !2455
  store i16 %28, ptr addrspace(271) %29, align 2, !dbg !2456
  %30 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 12), align 4, !dbg !2457
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 28, !dbg !2458
  store i32 %30, ptr addrspace(271) %31, align 4, !dbg !2459
  %32 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 16), align 4, !dbg !2460
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 32, !dbg !2461
  store i32 %32, ptr addrspace(271) %33, align 4, !dbg !2462
  %34 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 28), align 4, !dbg !2463
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 60, !dbg !2464
  store i32 %34, ptr addrspace(271) %35, align 4, !dbg !2465
  %36 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 32), align 4, !dbg !2466
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 64, !dbg !2467
  store i32 %36, ptr addrspace(271) %37, align 4, !dbg !2468
  %38 = load i16, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 48), align 4, !dbg !2469
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 48, !dbg !2470
  store i16 %38, ptr addrspace(271) %39, align 4, !dbg !2471
  %40 = load i16, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 50), align 2, !dbg !2472
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 50, !dbg !2473
  store i16 %40, ptr addrspace(271) %41, align 2, !dbg !2474
  %42 = load i16, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 52), align 4, !dbg !2475
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 52, !dbg !2476
  store i16 %42, ptr addrspace(271) %43, align 4, !dbg !2477
  %44 = load i16, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 54), align 2, !dbg !2478
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 54, !dbg !2479
  store i16 %44, ptr addrspace(271) %45, align 2, !dbg !2480
  %46 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 56), align 4, !dbg !2481
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 56, !dbg !2482
  store i32 %46, ptr addrspace(271) %47, align 4, !dbg !2483
  %48 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 36), align 4, !dbg !2484
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 36, !dbg !2485
  store i32 %48, ptr addrspace(271) %49, align 4, !dbg !2486
  %50 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 40), align 4, !dbg !2487
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 40, !dbg !2488
  store i32 %50, ptr addrspace(271) %51, align 4, !dbg !2489
  %52 = load i16, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 44), align 4, !dbg !2490
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 44, !dbg !2491
  store i16 %52, ptr addrspace(271) %53, align 4, !dbg !2492
  %54 = load i16, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 46), align 2, !dbg !2493
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 46, !dbg !2494
  store i16 %54, ptr addrspace(271) %55, align 2, !dbg !2495
  %56 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 60), align 4, !dbg !2496
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 68, !dbg !2497
  store ptr addrspace(271) %56, ptr addrspace(271) %57, align 4, !dbg !2498
  %58 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 64), align 4, !dbg !2499
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 72, !dbg !2500
  store ptr addrspace(271) %58, ptr addrspace(271) %59, align 4, !dbg !2501
  %60 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 68), align 4, !dbg !2502
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 80, !dbg !2503
  store ptr addrspace(271) %60, ptr addrspace(271) %61, align 4, !dbg !2504
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 76, !dbg !2505
  store i32 -1, ptr addrspace(271) %62, align 4, !dbg !2506
  tail call void @PortA11y_FontText(i32 noundef 3, i32 noundef %4, i32 noundef %36) #20, !dbg !2507
  ret void, !dbg !2508
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Font_PrintNum(i32 noundef %0, i32 noundef %1) local_unnamed_addr #2 !dbg !2509 {
    #dbg_value(i32 %0, !2511, !DIExpression(), !2513)
    #dbg_value(i32 %1, !2512, !DIExpression(), !2513)
  %3 = icmp eq i32 %1, 0, !dbg !2514
  br i1 %3, label %4, label %14, !dbg !2516

4:                                                ; preds = %2
    #dbg_value(i32 %0, !2517, !DIExpression(), !2522)
    #dbg_value(i32 10, !2520, !DIExpression(), !2522)
    #dbg_value(i32 1, !2521, !DIExpression(), !2522)
  %5 = icmp slt i32 %0, 10
  br i1 %5, label %14, label %6, !dbg !2525

6:                                                ; preds = %4, %6
  %7 = phi i32 [ %10, %6 ], [ 1, %4 ]
  %8 = phi i32 [ %9, %6 ], [ 10, %4 ]
    #dbg_value(i32 %7, !2521, !DIExpression(), !2522)
    #dbg_value(i32 %8, !2520, !DIExpression(), !2522)
  %9 = mul nuw nsw i32 %8, 10, !dbg !2526
    #dbg_value(i32 %9, !2520, !DIExpression(), !2522)
  %10 = add nuw nsw i32 %7, 1, !dbg !2529
    #dbg_value(i32 %10, !2521, !DIExpression(), !2522)
  %11 = icmp samesign ugt i32 %7, 8, !dbg !2530
  %12 = icmp samesign ult i32 %0, %9
  %13 = select i1 %11, i1 true, i1 %12, !dbg !2531
  br i1 %13, label %14, label %6, !dbg !2531, !llvm.loop !2532

14:                                               ; preds = %6, %4, %2
  %15 = phi i32 [ %1, %2 ], [ 1, %4 ], [ %10, %6 ]
    #dbg_value(i32 %15, !2512, !DIExpression(), !2513)
  tail call void @Font_AddCmd(i32 noundef %0, i32 noundef %15, i32 noundef 4) #21, !dbg !2535
  ret void, !dbg !2536
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(none) uwtable
define dso_local range(i32 1, 11) i32 @Font_CountDigits(i32 noundef %0) local_unnamed_addr #15 !dbg !2518 {
    #dbg_value(i32 %0, !2517, !DIExpression(), !2537)
    #dbg_value(i32 10, !2520, !DIExpression(), !2537)
    #dbg_value(i32 1, !2521, !DIExpression(), !2537)
  %2 = icmp slt i32 %0, 10
  br i1 %2, label %11, label %3, !dbg !2538

3:                                                ; preds = %1, %3
  %4 = phi i32 [ %7, %3 ], [ 1, %1 ]
  %5 = phi i32 [ %6, %3 ], [ 10, %1 ]
    #dbg_value(i32 %4, !2521, !DIExpression(), !2537)
    #dbg_value(i32 %5, !2520, !DIExpression(), !2537)
  %6 = mul nuw nsw i32 %5, 10, !dbg !2539
    #dbg_value(i32 %6, !2520, !DIExpression(), !2537)
  %7 = add nuw nsw i32 %4, 1, !dbg !2540
    #dbg_value(i32 %7, !2521, !DIExpression(), !2537)
  %8 = icmp samesign ugt i32 %4, 8, !dbg !2541
  %9 = icmp samesign ult i32 %0, %6
  %10 = select i1 %8, i1 true, i1 %9, !dbg !2542
  br i1 %10, label %11, label %3, !dbg !2542, !llvm.loop !2543

11:                                               ; preds = %3, %1
  %12 = phi i32 [ 1, %1 ], [ %7, %3 ], !dbg !2546
  ret i32 %12, !dbg !2547
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Font_PrintNumAt(i32 noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #2 !dbg !2548 {
    #dbg_value(i32 %0, !2552, !DIExpression(), !2556)
    #dbg_value(i32 %1, !2553, !DIExpression(), !2556)
    #dbg_value(i32 %2, !2554, !DIExpression(), !2556)
    #dbg_value(i32 %3, !2555, !DIExpression(), !2556)
  %5 = icmp eq i32 %3, 0, !dbg !2557
  br i1 %5, label %6, label %16, !dbg !2559

6:                                                ; preds = %4
    #dbg_value(i32 %2, !2517, !DIExpression(), !2560)
    #dbg_value(i32 10, !2520, !DIExpression(), !2560)
    #dbg_value(i32 1, !2521, !DIExpression(), !2560)
  %7 = icmp slt i32 %2, 10
  br i1 %7, label %16, label %8, !dbg !2563

8:                                                ; preds = %6, %8
  %9 = phi i32 [ %12, %8 ], [ 1, %6 ]
  %10 = phi i32 [ %11, %8 ], [ 10, %6 ]
    #dbg_value(i32 %9, !2521, !DIExpression(), !2560)
    #dbg_value(i32 %10, !2520, !DIExpression(), !2560)
  %11 = mul nuw nsw i32 %10, 10, !dbg !2564
    #dbg_value(i32 %11, !2520, !DIExpression(), !2560)
  %12 = add nuw nsw i32 %9, 1, !dbg !2565
    #dbg_value(i32 %12, !2521, !DIExpression(), !2560)
  %13 = icmp samesign ugt i32 %9, 8, !dbg !2566
  %14 = icmp samesign ult i32 %2, %11
  %15 = select i1 %13, i1 true, i1 %14, !dbg !2567
  br i1 %15, label %16, label %8, !dbg !2567, !llvm.loop !2568

16:                                               ; preds = %8, %6, %4
  %17 = phi i32 [ %3, %4 ], [ 1, %6 ], [ %12, %8 ]
    #dbg_value(i32 %17, !2555, !DIExpression(), !2556)
    #dbg_value(i32 %0, !1966, !DIExpression(), !2571)
    #dbg_value(i32 %1, !1967, !DIExpression(), !2571)
    #dbg_value(i32 %2, !1968, !DIExpression(), !2571)
    #dbg_value(i32 %17, !1969, !DIExpression(), !2571)
    #dbg_value(i32 4, !1970, !DIExpression(), !2571)
    #dbg_value(i32 %2, !1667, !DIExpression(), !2573)
    #dbg_value(i32 %17, !1672, !DIExpression(), !2573)
    #dbg_value(i32 %0, !1673, !DIExpression(), !2573)
    #dbg_value(i32 %1, !1674, !DIExpression(), !2573)
    #dbg_value(i32 %0, !1675, !DIExpression(), !2573)
    #dbg_value(i32 4, !1676, !DIExpression(), !2573)
  %18 = load ptr addrspace(271), ptr @gFontCmds, align 4, !dbg !2575
  %19 = load i32, ptr @gFontCmdCount, align 4, !dbg !2577
  %20 = add nsw i32 %19, 1, !dbg !2578
  store i32 %20, ptr @gFontCmdCount, align 4, !dbg !2579
  %21 = getelementptr inbounds %struct.FontCmd, ptr addrspace(271) %18, i32 %19, !dbg !2580
    #dbg_value(ptr addrspace(271) %21, !1677, !DIExpression(), !2573)
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 4, !dbg !2581
  store i32 %2, ptr addrspace(271) %22, align 4, !dbg !2582
  %23 = trunc i32 %0 to i16, !dbg !2583
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 8, !dbg !2584
  store i16 %23, ptr addrspace(271) %24, align 4, !dbg !2585
  %25 = trunc i32 %1 to i16, !dbg !2586
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 10, !dbg !2587
  store i16 %25, ptr addrspace(271) %26, align 2, !dbg !2588
  %27 = trunc i32 %17 to i16, !dbg !2589
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 14, !dbg !2590
  store i16 %27, ptr addrspace(271) %28, align 2, !dbg !2591
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 12, !dbg !2592
  store i16 %23, ptr addrspace(271) %29, align 4, !dbg !2593
  store i32 4, ptr addrspace(271) %21, align 4, !dbg !2594
  %30 = load float, ptr @gFontStyle, align 4, !dbg !2595
  %31 = load float, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 8), align 4, !dbg !2596
  %32 = fmul float %30, %31, !dbg !2597
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 16, !dbg !2598
  store float %32, ptr addrspace(271) %33, align 4, !dbg !2599
  %34 = load float, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 4), align 4, !dbg !2600
  %35 = load float, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 8), align 4, !dbg !2601
  %36 = fmul float %34, %35, !dbg !2602
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 20, !dbg !2603
  store float %36, ptr addrspace(271) %37, align 4, !dbg !2604
  %38 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 20), align 4, !dbg !2605
  %39 = trunc i32 %38 to i16, !dbg !2606
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 24, !dbg !2607
  store i16 %39, ptr addrspace(271) %40, align 4, !dbg !2608
  %41 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 24), align 4, !dbg !2609
  %42 = trunc i32 %41 to i16, !dbg !2610
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 26, !dbg !2611
  store i16 %42, ptr addrspace(271) %43, align 2, !dbg !2612
  %44 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 12), align 4, !dbg !2613
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 28, !dbg !2614
  store i32 %44, ptr addrspace(271) %45, align 4, !dbg !2615
  %46 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 16), align 4, !dbg !2616
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 32, !dbg !2617
  store i32 %46, ptr addrspace(271) %47, align 4, !dbg !2618
  %48 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 28), align 4, !dbg !2619
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 60, !dbg !2620
  store i32 %48, ptr addrspace(271) %49, align 4, !dbg !2621
  %50 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 32), align 4, !dbg !2622
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 64, !dbg !2623
  store i32 %50, ptr addrspace(271) %51, align 4, !dbg !2624
  %52 = load i16, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 48), align 4, !dbg !2625
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 48, !dbg !2626
  store i16 %52, ptr addrspace(271) %53, align 4, !dbg !2627
  %54 = load i16, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 50), align 2, !dbg !2628
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 50, !dbg !2629
  store i16 %54, ptr addrspace(271) %55, align 2, !dbg !2630
  %56 = load i16, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 52), align 4, !dbg !2631
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 52, !dbg !2632
  store i16 %56, ptr addrspace(271) %57, align 4, !dbg !2633
  %58 = load i16, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 54), align 2, !dbg !2634
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 54, !dbg !2635
  store i16 %58, ptr addrspace(271) %59, align 2, !dbg !2636
  %60 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 56), align 4, !dbg !2637
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 56, !dbg !2638
  store i32 %60, ptr addrspace(271) %61, align 4, !dbg !2639
  %62 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 36), align 4, !dbg !2640
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 36, !dbg !2641
  store i32 %62, ptr addrspace(271) %63, align 4, !dbg !2642
  %64 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 40), align 4, !dbg !2643
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 40, !dbg !2644
  store i32 %64, ptr addrspace(271) %65, align 4, !dbg !2645
  %66 = load i16, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 44), align 4, !dbg !2646
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 44, !dbg !2647
  store i16 %66, ptr addrspace(271) %67, align 4, !dbg !2648
  %68 = load i16, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 46), align 2, !dbg !2649
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 46, !dbg !2650
  store i16 %68, ptr addrspace(271) %69, align 2, !dbg !2651
  %70 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 60), align 4, !dbg !2652
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 68, !dbg !2653
  store ptr addrspace(271) %70, ptr addrspace(271) %71, align 4, !dbg !2654
  %72 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 64), align 4, !dbg !2655
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 72, !dbg !2656
  store ptr addrspace(271) %72, ptr addrspace(271) %73, align 4, !dbg !2657
  %74 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 68), align 4, !dbg !2658
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 80, !dbg !2659
  store ptr addrspace(271) %74, ptr addrspace(271) %75, align 4, !dbg !2660
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 76, !dbg !2661
  store i32 -1, ptr addrspace(271) %76, align 4, !dbg !2662
  tail call void @PortA11y_FontText(i32 noundef 4, i32 noundef %2, i32 noundef %50) #20, !dbg !2663
  ret void, !dbg !2664
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Font_SetCursorState(ptr noundef readonly captures(none) %0) local_unnamed_addr #7 !dbg !2665 {
    #dbg_value(ptr %0, !2677, !DIExpression(), !2678)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(16) @gFontCursor, ptr noundef nonnull align 4 dereferenceable(16) %0, i64 16, i1 false), !dbg !2679
  ret void, !dbg !2680
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #16

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Font_PushCursor() local_unnamed_addr #7 !dbg !2681 {
  %1 = load ptr addrspace(271), ptr @gFontCursorStack, align 4, !dbg !2682
  %2 = load i32, ptr @gFontCursorDepth, align 4, !dbg !2683
  %3 = getelementptr inbounds %struct.FontCursor, ptr addrspace(271) %1, i32 %2, !dbg !2682
  %p32fix.3 = addrspacecast ptr addrspace(271) %3 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 4 dereferenceable(16) %p32fix.3, ptr noundef nonnull align 4 dereferenceable(16) @gFontCursor, i64 16, i1 false), !dbg !2684
  %4 = load i32, ptr @gFontCursorDepth, align 4, !dbg !2685
  %5 = add nsw i32 %4, 1, !dbg !2686
  store i32 %5, ptr @gFontCursorDepth, align 4, !dbg !2687
  ret void, !dbg !2688
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p271.p0.i64(ptr addrspace(271) noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #16

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Font_PopCursor() local_unnamed_addr #7 !dbg !2689 {
  %1 = load i32, ptr @gFontCursorDepth, align 4, !dbg !2690
  %2 = add nsw i32 %1, -1, !dbg !2691
  store i32 %2, ptr @gFontCursorDepth, align 4, !dbg !2692
  %3 = load ptr addrspace(271), ptr @gFontCursorStack, align 4, !dbg !2693
  %4 = getelementptr inbounds %struct.FontCursor, ptr addrspace(271) %3, i32 %2, !dbg !2693
  %p32fix.4 = addrspacecast ptr addrspace(271) %4 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(16) @gFontCursor, ptr noundef align 4 dereferenceable(16) %p32fix.4, i64 16, i1 false), !dbg !2694
  ret void, !dbg !2695
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p271.i64(ptr noalias writeonly captures(none), ptr addrspace(271) noalias readonly captures(none), i64, i1 immarg) #16

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Font_SetHome(i32 noundef %0, i32 noundef %1) local_unnamed_addr #10 !dbg !2696 {
    #dbg_value(i32 %0, !2698, !DIExpression(), !2700)
    #dbg_value(i32 %1, !2699, !DIExpression(), !2700)
  store i32 %0, ptr @gFontCursor, align 4, !dbg !2701
  store i32 %1, ptr getelementptr inbounds nuw (i8, ptr @gFontCursor, i64 4), align 4, !dbg !2702
  store i32 %0, ptr getelementptr inbounds nuw (i8, ptr @gFontCursor, i64 8), align 4, !dbg !2703
  store i32 %1, ptr getelementptr inbounds nuw (i8, ptr @gFontCursor, i64 12), align 4, !dbg !2705
  ret void, !dbg !2706
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Font_GetHome(ptr noundef writeonly captures(none) initializes((0, 4)) %0, ptr noundef writeonly captures(none) initializes((0, 4)) %1) local_unnamed_addr #17 !dbg !2707 {
    #dbg_value(ptr %0, !2711, !DIExpression(), !2713)
    #dbg_value(ptr %1, !2712, !DIExpression(), !2713)
  %3 = load i32, ptr @gFontCursor, align 4, !dbg !2714
  store i32 %3, ptr %0, align 4, !dbg !2715
  %4 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gFontCursor, i64 4), align 4, !dbg !2716
  store i32 %4, ptr %1, align 4, !dbg !2717
  ret void, !dbg !2718
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Font_SetCursor(i32 noundef %0, i32 noundef %1) local_unnamed_addr #10 !dbg !2719 {
    #dbg_value(i32 %0, !2721, !DIExpression(), !2723)
    #dbg_value(i32 %1, !2722, !DIExpression(), !2723)
  store i32 %0, ptr getelementptr inbounds nuw (i8, ptr @gFontCursor, i64 8), align 4, !dbg !2724
  store i32 %1, ptr getelementptr inbounds nuw (i8, ptr @gFontCursor, i64 12), align 4, !dbg !2725
  ret void, !dbg !2726
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Font_GetCursor(ptr noundef writeonly captures(none) initializes((0, 4)) %0, ptr noundef writeonly captures(none) initializes((0, 4)) %1) local_unnamed_addr #17 !dbg !2727 {
    #dbg_value(ptr %0, !2729, !DIExpression(), !2731)
    #dbg_value(ptr %1, !2730, !DIExpression(), !2731)
  %3 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gFontCursor, i64 8), align 4, !dbg !2732
  store i32 %3, ptr %0, align 4, !dbg !2733
  %4 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gFontCursor, i64 12), align 4, !dbg !2734
  store i32 %4, ptr %1, align 4, !dbg !2735
  ret void, !dbg !2736
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Font_NewLine() local_unnamed_addr #9 !dbg !2737 {
  %1 = load i32, ptr @gFontCursor, align 4, !dbg !2738
  store i32 %1, ptr getelementptr inbounds nuw (i8, ptr @gFontCursor, i64 8), align 4, !dbg !2739
  %2 = load i32, ptr @gFontLineHeight, align 4, !dbg !2740
  %3 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 24), align 4, !dbg !2741
  %4 = add nsw i32 %3, %2, !dbg !2742
  %5 = sitofp i32 %4 to float, !dbg !2743
  %6 = load float, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 4), align 4, !dbg !2744
  %7 = load float, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 8), align 4, !dbg !2745
  %8 = fmul float %6, %7, !dbg !2746
  %9 = fmul float %8, %5, !dbg !2747
  %10 = fptosi float %9 to i32, !dbg !2748
  %11 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gFontCursor, i64 12), align 4, !dbg !2749
  %12 = add nsw i32 %11, %10, !dbg !2750
  store i32 %12, ptr getelementptr inbounds nuw (i8, ptr @gFontCursor, i64 12), align 4, !dbg !2751
  ret void, !dbg !2752
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Font_SetStyle(ptr noundef readonly captures(none) %0) local_unnamed_addr #7 !dbg !2753 {
    #dbg_value(ptr %0, !2758, !DIExpression(), !2759)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(72) @gFontStyle, ptr noundef nonnull align 4 dereferenceable(72) %0, i64 72, i1 false), !dbg !2760
  ret void, !dbg !2761
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef nonnull ptr @Font_GetStyle() local_unnamed_addr #0 !dbg !2762 {
  ret ptr @gFontStyle, !dbg !2765
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Font_PushStyle() local_unnamed_addr #7 !dbg !2766 {
  %1 = load ptr addrspace(271), ptr @gFontStyleStack, align 4, !dbg !2767
  %2 = load i32, ptr @gFontStyleDepth, align 4, !dbg !2768
  %3 = getelementptr inbounds %struct.FontStyle, ptr addrspace(271) %1, i32 %2, !dbg !2767
  %p32fix.5 = addrspacecast ptr addrspace(271) %3 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 4 dereferenceable(72) %p32fix.5, ptr noundef nonnull align 4 dereferenceable(72) @gFontStyle, i64 72, i1 false), !dbg !2769
  %4 = load i32, ptr @gFontStyleDepth, align 4, !dbg !2770
  %5 = add nsw i32 %4, 1, !dbg !2771
  store i32 %5, ptr @gFontStyleDepth, align 4, !dbg !2772
  ret void, !dbg !2773
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Font_PopStyle() local_unnamed_addr #7 !dbg !2774 {
  %1 = load i32, ptr @gFontStyleDepth, align 4, !dbg !2775
  %2 = add nsw i32 %1, -1, !dbg !2776
  store i32 %2, ptr @gFontStyleDepth, align 4, !dbg !2777
  %3 = load ptr addrspace(271), ptr @gFontStyleStack, align 4, !dbg !2778
  %4 = getelementptr inbounds %struct.FontStyle, ptr addrspace(271) %3, i32 %2, !dbg !2778
  %p32fix.6 = addrspacecast ptr addrspace(271) %4 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(72) @gFontStyle, ptr noundef align 4 dereferenceable(72) %p32fix.6, i64 72, i1 false), !dbg !2779
  ret void, !dbg !2780
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Font_SetColor(i32 noundef %0) local_unnamed_addr #10 !dbg !2781 {
    #dbg_value(i32 %0, !2785, !DIExpression(), !2786)
  store i32 %0, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 12), align 4, !dbg !2787
  ret void, !dbg !2788
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @Font_GetColor() local_unnamed_addr #11 !dbg !2789 {
  %1 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 12), align 4, !dbg !2792
  ret i32 %1, !dbg !2793
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Font_SetScale(float noundef %0) local_unnamed_addr #10 !dbg !2794 {
    #dbg_value(float %0, !2798, !DIExpression(), !2799)
  store float %0, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 8), align 4, !dbg !2800
  ret void, !dbg !2801
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local float @Font_GetScale() local_unnamed_addr #11 !dbg !2802 {
  %1 = load float, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 8), align 4, !dbg !2805
  ret float %1, !dbg !2806
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Font_SetScaleXY(float noundef %0, float noundef %1) local_unnamed_addr #10 !dbg !2807 {
    #dbg_value(float %0, !2811, !DIExpression(), !2813)
    #dbg_value(float %1, !2812, !DIExpression(), !2813)
  store float %0, ptr @gFontStyle, align 4, !dbg !2814
  store float %1, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 4), align 4, !dbg !2815
  ret void, !dbg !2816
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Font_GetScaleXY(ptr noundef writeonly captures(none) initializes((0, 4)) %0, ptr noundef writeonly captures(none) initializes((0, 4)) %1) local_unnamed_addr #17 !dbg !2817 {
    #dbg_value(ptr %0, !2822, !DIExpression(), !2824)
    #dbg_value(ptr %1, !2823, !DIExpression(), !2824)
  %3 = load float, ptr @gFontStyle, align 4, !dbg !2825
  store float %3, ptr %0, align 4, !dbg !2826
  %4 = load float, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 4), align 4, !dbg !2827
  store float %4, ptr %1, align 4, !dbg !2828
  ret void, !dbg !2829
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Font_SetSpacing(i32 noundef %0, i32 noundef %1) local_unnamed_addr #10 !dbg !2830 {
    #dbg_value(i32 %0, !2832, !DIExpression(), !2834)
    #dbg_value(i32 %1, !2833, !DIExpression(), !2834)
  store i32 %0, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 20), align 4, !dbg !2835
  store i32 %1, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 24), align 4, !dbg !2836
  ret void, !dbg !2837
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Font_GetSpacing(ptr noundef writeonly captures(none) initializes((0, 4)) %0, ptr noundef writeonly captures(none) initializes((0, 4)) %1) local_unnamed_addr #17 !dbg !2838 {
    #dbg_value(ptr %0, !2840, !DIExpression(), !2842)
    #dbg_value(ptr %1, !2841, !DIExpression(), !2842)
  %3 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 20), align 4, !dbg !2843
  store i32 %3, ptr %0, align 4, !dbg !2844
  %4 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 24), align 4, !dbg !2845
  store i32 %4, ptr %1, align 4, !dbg !2846
  ret void, !dbg !2847
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Font_SetClip(i32 noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #10 !dbg !2848 {
    #dbg_value(i32 %0, !2850, !DIExpression(), !2854)
    #dbg_value(i32 %1, !2851, !DIExpression(), !2854)
    #dbg_value(i32 %2, !2852, !DIExpression(), !2854)
    #dbg_value(i32 %3, !2853, !DIExpression(), !2854)
  %5 = trunc i32 %0 to i16, !dbg !2855
  store i16 %5, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 48), align 4, !dbg !2856
  %6 = trunc i32 %1 to i16, !dbg !2857
  store i16 %6, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 50), align 2, !dbg !2858
  %7 = trunc i32 %2 to i16, !dbg !2859
  store i16 %7, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 52), align 4, !dbg !2860
  %8 = trunc i32 %3 to i16, !dbg !2861
  store i16 %8, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 54), align 2, !dbg !2862
  ret void, !dbg !2863
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Font_GetClip(ptr noundef writeonly captures(none) initializes((0, 4)) %0, ptr noundef writeonly captures(none) initializes((0, 4)) %1, ptr noundef writeonly captures(none) initializes((0, 4)) %2, ptr noundef writeonly captures(none) initializes((0, 4)) %3) local_unnamed_addr #17 !dbg !2864 {
    #dbg_value(ptr %0, !2868, !DIExpression(), !2872)
    #dbg_value(ptr %1, !2869, !DIExpression(), !2872)
    #dbg_value(ptr %2, !2870, !DIExpression(), !2872)
    #dbg_value(ptr %3, !2871, !DIExpression(), !2872)
  %5 = load i16, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 48), align 4, !dbg !2873
  %6 = zext i16 %5 to i32, !dbg !2874
  store i32 %6, ptr %0, align 4, !dbg !2875
  %7 = load i16, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 50), align 2, !dbg !2876
  %8 = zext i16 %7 to i32, !dbg !2877
  store i32 %8, ptr %1, align 4, !dbg !2878
  %9 = load i16, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 52), align 4, !dbg !2879
  %10 = zext i16 %9 to i32, !dbg !2880
  store i32 %10, ptr %2, align 4, !dbg !2881
  %11 = load i16, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 54), align 2, !dbg !2882
  %12 = zext i16 %11 to i32, !dbg !2883
  store i32 %12, ptr %3, align 4, !dbg !2884
  ret void, !dbg !2885
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Font_SetAlign(i32 noundef %0) local_unnamed_addr #10 !dbg !2886 {
    #dbg_value(i32 %0, !2888, !DIExpression(), !2889)
  store i32 %0, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 28), align 4, !dbg !2890
  ret void, !dbg !2891
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @Font_GetAlign() local_unnamed_addr #11 !dbg !2892 {
  %1 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 28), align 4, !dbg !2893
  ret i32 %1, !dbg !2894
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Font_SetFlags(i32 noundef %0) local_unnamed_addr #10 !dbg !2895 {
    #dbg_value(i32 %0, !2897, !DIExpression(), !2898)
  store i32 %0, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 32), align 4, !dbg !2899
  ret void, !dbg !2900
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @Font_GetFlags() local_unnamed_addr #11 !dbg !2901 {
  %1 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 32), align 4, !dbg !2902
  ret i32 %1, !dbg !2903
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Font_SetShadowMode(i32 noundef %0) local_unnamed_addr #10 !dbg !2904 {
    #dbg_value(i32 %0, !2906, !DIExpression(), !2907)
  store i32 %0, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 36), align 4, !dbg !2908
  ret void, !dbg !2909
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @Font_GetShadowMode() local_unnamed_addr #11 !dbg !2910 {
  %1 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 36), align 4, !dbg !2911
  ret i32 %1, !dbg !2912
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Font_SetShadowColor(i32 noundef %0) local_unnamed_addr #10 !dbg !2913 {
    #dbg_value(i32 %0, !2915, !DIExpression(), !2916)
  store i32 %0, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 40), align 4, !dbg !2917
  ret void, !dbg !2918
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @Font_GetShadowColor() local_unnamed_addr #11 !dbg !2919 {
  %1 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 40), align 4, !dbg !2920
  ret i32 %1, !dbg !2921
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Font_SetShadowOffset(i32 noundef %0, i32 noundef %1) local_unnamed_addr #10 !dbg !2922 {
    #dbg_value(i32 %0, !2924, !DIExpression(), !2926)
    #dbg_value(i32 %1, !2925, !DIExpression(), !2926)
  %3 = trunc i32 %0 to i16, !dbg !2927
  store i16 %3, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 44), align 4, !dbg !2928
  %4 = trunc i32 %1 to i16, !dbg !2929
  store i16 %4, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 46), align 2, !dbg !2930
  ret void, !dbg !2931
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Font_GetShadowOffset(ptr noundef writeonly captures(none) initializes((0, 4)) %0, ptr noundef writeonly captures(none) initializes((0, 4)) %1) local_unnamed_addr #17 !dbg !2932 {
    #dbg_value(ptr %0, !2934, !DIExpression(), !2936)
    #dbg_value(ptr %1, !2935, !DIExpression(), !2936)
  %3 = load i16, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 44), align 4, !dbg !2937
  %4 = zext i16 %3 to i32, !dbg !2938
  store i32 %4, ptr %0, align 4, !dbg !2939
  %5 = load i16, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 46), align 2, !dbg !2940
  %6 = zext i16 %5 to i32, !dbg !2941
  store i32 %6, ptr %1, align 4, !dbg !2942
  ret void, !dbg !2943
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Font_SetColorRGBA(i8 noundef %0, i8 noundef %1, i8 noundef %2, i32 noundef %3) local_unnamed_addr #10 !dbg !2944 {
    #dbg_value(i8 %0, !2948, !DIExpression(), !2952)
    #dbg_value(i8 %1, !2949, !DIExpression(), !2952)
    #dbg_value(i8 %2, !2950, !DIExpression(), !2952)
    #dbg_value(i32 %3, !2951, !DIExpression(), !2952)
  %5 = zext i8 %0 to i32, !dbg !2953
  %6 = shl i32 %3, 24, !dbg !2954
  %7 = or disjoint i32 %6, %5, !dbg !2955
  %8 = zext i8 %2 to i32, !dbg !2956
  %9 = shl nuw nsw i32 %8, 16, !dbg !2957
  %10 = zext i8 %1 to i32, !dbg !2958
  %11 = shl nuw nsw i32 %10, 8, !dbg !2959
  %12 = or disjoint i32 %9, %11, !dbg !2960
  %13 = or disjoint i32 %7, %12, !dbg !2961
  store i32 %13, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 12), align 4, !dbg !2962
  ret void, !dbg !2963
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Font_SetColor2RGBA(i8 noundef %0, i8 noundef %1, i8 noundef %2, i32 noundef %3) local_unnamed_addr #10 !dbg !2964 {
    #dbg_value(i8 %0, !2966, !DIExpression(), !2970)
    #dbg_value(i8 %1, !2967, !DIExpression(), !2970)
    #dbg_value(i8 %2, !2968, !DIExpression(), !2970)
    #dbg_value(i32 %3, !2969, !DIExpression(), !2970)
  %5 = zext i8 %0 to i32, !dbg !2971
  %6 = shl i32 %3, 24, !dbg !2972
  %7 = or disjoint i32 %6, %5, !dbg !2973
  %8 = zext i8 %2 to i32, !dbg !2974
  %9 = shl nuw nsw i32 %8, 16, !dbg !2975
  %10 = zext i8 %1 to i32, !dbg !2976
  %11 = shl nuw nsw i32 %10, 8, !dbg !2977
  %12 = or disjoint i32 %9, %11, !dbg !2978
  %13 = or disjoint i32 %7, %12, !dbg !2979
  store i32 %13, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 16), align 4, !dbg !2980
  ret void, !dbg !2981
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Font_SetShadowColorRGBA(i8 noundef %0, i8 noundef %1, i8 noundef %2, i32 noundef %3) local_unnamed_addr #10 !dbg !2982 {
    #dbg_value(i8 %0, !2984, !DIExpression(), !2988)
    #dbg_value(i8 %1, !2985, !DIExpression(), !2988)
    #dbg_value(i8 %2, !2986, !DIExpression(), !2988)
    #dbg_value(i32 %3, !2987, !DIExpression(), !2988)
  %5 = zext i8 %0 to i32, !dbg !2989
  %6 = shl i32 %3, 24, !dbg !2990
  %7 = or disjoint i32 %6, %5, !dbg !2991
  %8 = zext i8 %2 to i32, !dbg !2992
  %9 = shl nuw nsw i32 %8, 16, !dbg !2993
  %10 = zext i8 %1 to i32, !dbg !2994
  %11 = shl nuw nsw i32 %10, 8, !dbg !2995
  %12 = or disjoint i32 %9, %11, !dbg !2996
  %13 = or disjoint i32 %7, %12, !dbg !2997
  store i32 %13, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 40), align 4, !dbg !2998
  ret void, !dbg !2999
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Font_SetBeginCallback(ptr addrspace(271) noundef %0) local_unnamed_addr #10 !dbg !3000 {
    #dbg_value(ptr addrspace(271) %0, !3004, !DIExpression(), !3005)
  store ptr addrspace(271) %0, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 60), align 4, !dbg !3006
  ret void, !dbg !3007
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Font_SetTagCallback(ptr addrspace(271) noundef %0, ptr noundef %1) local_unnamed_addr #10 !dbg !3008 {
    #dbg_value(ptr addrspace(271) %0, !3012, !DIExpression(), !3014)
    #dbg_value(ptr %1, !3013, !DIExpression(), !3014)
  store ptr addrspace(271) %0, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 64), align 4, !dbg !3015
  %3 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !3016
  store ptr addrspace(271) %3, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 68), align 4, !dbg !3017
  ret void, !dbg !3018
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Font_ChangeUserFlags(i32 noundef %0, i32 noundef %1) local_unnamed_addr #9 !dbg !3019 {
    #dbg_value(i32 %0, !3021, !DIExpression(), !3023)
    #dbg_value(i32 %1, !3022, !DIExpression(), !3023)
  %3 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 56), align 4, !dbg !3024
  %4 = and i32 %3, %0, !dbg !3025
  %5 = or i32 %4, %1, !dbg !3026
  store i32 %5, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 56), align 4, !dbg !3027
  ret void, !dbg !3028
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @Font_GetUserFlags() local_unnamed_addr #11 !dbg !3029 {
  %1 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gFontStyle, i64 56), align 4, !dbg !3030
  ret i32 %1, !dbg !3031
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @Font_AlignLine(ptr noundef readonly captures(none) %0, i32 noundef %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #8 !dbg !778 {
    #dbg_value(ptr %0, !777, !DIExpression(), !3032)
    #dbg_value(i32 %1, !782, !DIExpression(), !3032)
    #dbg_value(ptr %2, !783, !DIExpression(), !3032)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 60, !dbg !3033
  %5 = load i32, ptr %4, align 4, !dbg !3034
  switch i32 %5, label %13 [
    i32 1, label %6
    i32 2, label %10
  ], !dbg !3035

6:                                                ; preds = %3
  %7 = tail call i32 @Font_MeasureLine(ptr noundef nonnull %0, ptr noundef %2) #21, !dbg !3036
  %8 = sdiv i32 %7, -2, !dbg !3037
  %9 = add i32 %8, %1, !dbg !3038
    #dbg_value(i32 %9, !782, !DIExpression(), !3032)
  br label %13, !dbg !3039

10:                                               ; preds = %3
  %11 = tail call i32 @Font_MeasureLine(ptr noundef nonnull %0, ptr noundef %2) #21, !dbg !3040
  %12 = sub nsw i32 %1, %11, !dbg !3041
    #dbg_value(i32 %12, !782, !DIExpression(), !3032)
  br label %13, !dbg !3042

13:                                               ; preds = %3, %10, %6
  %14 = phi i32 [ %1, %3 ], [ %9, %6 ], [ %12, %10 ]
    #dbg_value(i32 %14, !782, !DIExpression(), !3032)
  ret i32 %14, !dbg !3043
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(none) uwtable
define dso_local range(i32 0, -2147483648) i32 @Font_Pow10(i32 noundef %0) local_unnamed_addr #15 !dbg !1153 {
    #dbg_value(i32 %0, !1152, !DIExpression(), !3044)
    #dbg_value(i32 1, !1155, !DIExpression(), !3044)
    #dbg_value(i32 1, !1156, !DIExpression(), !3044)
  %2 = icmp sgt i32 %0, 1, !dbg !3045
  br i1 %2, label %3, label %27, !dbg !3046

3:                                                ; preds = %1
  %4 = add nsw i32 %0, -1, !dbg !3047
  %5 = add nsw i32 %0, -2, !dbg !3047
  %6 = and i32 %4, 7, !dbg !3047
  %7 = icmp ult i32 %5, 7, !dbg !3047
  br i1 %7, label %18, label %8, !dbg !3047

8:                                                ; preds = %3
  %9 = and i32 %4, -8, !dbg !3047
  br label %10, !dbg !3047

10:                                               ; preds = %10, %8
  %11 = phi i32 [ 1, %8 ], [ %13, %10 ]
  %12 = phi i32 [ 0, %8 ], [ %14, %10 ]
    #dbg_value(i32 poison, !1156, !DIExpression(), !3044)
    #dbg_value(i32 %11, !1155, !DIExpression(), !3044)
    #dbg_value(i32 %11, !1155, !DIExpression(DW_OP_constu, 10, DW_OP_mul, DW_OP_stack_value), !3044)
    #dbg_value(i32 poison, !1156, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3044)
    #dbg_value(i32 %11, !1155, !DIExpression(DW_OP_constu, 100, DW_OP_mul, DW_OP_stack_value), !3044)
    #dbg_value(i32 poison, !1156, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !3044)
    #dbg_value(i32 %11, !1155, !DIExpression(DW_OP_constu, 1000, DW_OP_mul, DW_OP_stack_value), !3044)
    #dbg_value(i32 poison, !1156, !DIExpression(DW_OP_plus_uconst, 3, DW_OP_stack_value), !3044)
    #dbg_value(i32 %11, !1155, !DIExpression(DW_OP_constu, 10000, DW_OP_mul, DW_OP_stack_value), !3044)
    #dbg_value(i32 poison, !1156, !DIExpression(DW_OP_plus_uconst, 4, DW_OP_stack_value), !3044)
    #dbg_value(i32 %11, !1155, !DIExpression(DW_OP_constu, 100000, DW_OP_mul, DW_OP_stack_value), !3044)
    #dbg_value(i32 poison, !1156, !DIExpression(DW_OP_plus_uconst, 5, DW_OP_stack_value), !3044)
    #dbg_value(i32 %11, !1155, !DIExpression(DW_OP_constu, 1000000, DW_OP_mul, DW_OP_stack_value), !3044)
    #dbg_value(i32 poison, !1156, !DIExpression(DW_OP_plus_uconst, 6, DW_OP_stack_value), !3044)
    #dbg_value(i32 %11, !1155, !DIExpression(DW_OP_constu, 10000000, DW_OP_mul, DW_OP_stack_value), !3044)
    #dbg_value(i32 poison, !1156, !DIExpression(DW_OP_plus_uconst, 7, DW_OP_stack_value), !3044)
  %13 = mul nuw nsw i32 %11, 100000000, !dbg !3048
    #dbg_value(i32 %13, !1155, !DIExpression(), !3044)
    #dbg_value(i32 poison, !1156, !DIExpression(DW_OP_plus_uconst, 8, DW_OP_stack_value), !3044)
  %14 = add i32 %12, 8, !dbg !3049
  %15 = icmp eq i32 %14, %9, !dbg !3049
  br i1 %15, label %16, label %10, !dbg !3049, !llvm.loop !3050

16:                                               ; preds = %10
  %17 = icmp eq i32 %6, 0, !dbg !3047
  br i1 %17, label %27, label %18, !dbg !3047

18:                                               ; preds = %16, %3
  %19 = phi i32 [ 1, %3 ], [ %13, %16 ]
  %20 = icmp ne i32 %6, 0, !dbg !3052
  tail call void @llvm.assume(i1 %20), !dbg !3052
  br label %21, !dbg !3052

21:                                               ; preds = %21, %18
  %22 = phi i32 [ %24, %21 ], [ %19, %18 ]
  %23 = phi i32 [ %25, %21 ], [ 0, %18 ]
    #dbg_value(i32 poison, !1156, !DIExpression(), !3044)
    #dbg_value(i32 %22, !1155, !DIExpression(), !3044)
  %24 = mul nuw nsw i32 %22, 10, !dbg !3053
    #dbg_value(i32 %24, !1155, !DIExpression(), !3044)
    #dbg_value(i32 poison, !1156, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3044)
  %25 = add i32 %23, 1, !dbg !3054
  %26 = icmp eq i32 %25, %6, !dbg !3054
  br i1 %26, label %27, label %21, !dbg !3054, !llvm.loop !3055

27:                                               ; preds = %16, %21, %1
  %28 = phi i32 [ 1, %1 ], [ %13, %16 ], [ %24, %21 ], !dbg !3044
  ret i32 %28, !dbg !3056
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @Font_DrawGlyph(ptr noundef captures(none) %0, ptr noundef readonly captures(none) %1, i32 noundef %2, i32 noundef %3, i16 noundef %4) local_unnamed_addr #8 !dbg !3057 {
  %6 = alloca ptr addrspace(271), align 4, !DIAssignID !3086
    #dbg_assign(i1 poison, !3066, !DIExpression(), !3086, ptr %6, !DIExpression(), !3087)
    #dbg_value(ptr %0, !3061, !DIExpression(), !3087)
    #dbg_value(ptr %1, !3062, !DIExpression(), !3087)
    #dbg_value(i32 %2, !3063, !DIExpression(), !3087)
    #dbg_value(i32 %3, !3064, !DIExpression(), !3087)
    #dbg_value(i16 %4, !3065, !DIExpression(), !3087)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #22, !dbg !3088
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 28, !dbg !3089
  %8 = load i32, ptr %7, align 4, !dbg !3090
    #dbg_value(i32 %8, !3067, !DIExpression(), !3087)
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 40, !dbg !3091
  %10 = load i32, ptr %9, align 4, !dbg !3092
    #dbg_value(i32 %10, !3068, !DIExpression(), !3087)
  %11 = call ptr @Font_FindGlyph(i16 noundef %4, ptr noundef nonnull %6) #21, !dbg !3093
  %12 = addrspacecast ptr %11 to ptr addrspace(271), !dbg !3094
    #dbg_value(ptr addrspace(271) %12, !3069, !DIExpression(), !3087)
  %13 = icmp eq ptr addrspace(271) %12, null, !dbg !3095
  br i1 %13, label %417, label %14, !dbg !3097

14:                                               ; preds = %5
    #dbg_value(i32 0, !3079, !DIExpression(), !3087)
    #dbg_value(i32 0, !3080, !DIExpression(), !3087)
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 2, !dbg !3098
  %16 = load i16, ptr addrspace(271) %15, align 2, !dbg !3098
  %17 = zext i16 %16 to i32, !dbg !3099
  %18 = lshr i32 %17, 10, !dbg !3100
  %19 = and i32 %18, 31, !dbg !3101
    #dbg_value(i32 %19, !3075, !DIExpression(), !3087)
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 4, !dbg !3102
  %21 = load i16, ptr addrspace(271) %20, align 2, !dbg !3102
  %22 = zext i16 %21 to i32, !dbg !3103
  %23 = lshr i32 %22, 10, !dbg !3104
  %24 = and i32 %23, 31, !dbg !3105
    #dbg_value(i32 %24, !3076, !DIExpression(), !3087)
  %25 = and i32 %17, 1023, !dbg !3106
    #dbg_value(i32 %25, !3071, !DIExpression(), !3087)
  %26 = and i32 %22, 1023, !dbg !3107
    #dbg_value(i32 %26, !3072, !DIExpression(), !3087)
  %27 = uitofp nneg i32 %19 to float, !dbg !3108
  %28 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !3109
  %29 = load float, ptr %28, align 4, !dbg !3109
  %30 = fmul float %29, %27, !dbg !3110
  %31 = fptosi float %30 to i32, !dbg !3111
  %32 = add nsw i32 %2, %31, !dbg !3112
    #dbg_value(i32 %32, !3077, !DIExpression(), !3087)
  %33 = uitofp nneg i32 %24 to float, !dbg !3113
  %34 = getelementptr inbounds nuw i8, ptr %1, i64 20, !dbg !3114
  %35 = load float, ptr %34, align 4, !dbg !3114
  %36 = fmul float %35, %33, !dbg !3115
  %37 = fptosi float %36 to i32, !dbg !3116
  %38 = add nsw i32 %3, %37, !dbg !3117
    #dbg_value(i32 %38, !3078, !DIExpression(), !3087)
  %39 = add nuw nsw i32 %19, %25, !dbg !3118
    #dbg_value(i32 %39, !3073, !DIExpression(), !3087)
  %40 = add nuw nsw i32 %24, %26, !dbg !3119
    #dbg_value(i32 %40, !3074, !DIExpression(), !3087)
    #dbg_value(i32 0, !3081, !DIExpression(), !3087)
    #dbg_value(i32 0, !3082, !DIExpression(), !3087)
  %41 = load ptr addrspace(271), ptr %6, align 4, !dbg !3120
  %42 = addrspacecast ptr addrspace(271) %41 to ptr, !dbg !3120
  %43 = lshr i32 %22, 14, !dbg !3121
  %44 = and i32 %43, 2, !dbg !3121
  %45 = lshr i32 %17, 15, !dbg !3122
  %46 = or disjoint i32 %44, %45, !dbg !3123
    #dbg_value(ptr %42, !420, !DIExpression(), !3124)
    #dbg_value(i32 %46, !421, !DIExpression(), !3124)
  %47 = load ptr addrspace(271), ptr %42, align 4, !dbg !3126
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 12, !dbg !3127
  %49 = load ptr addrspace(271), ptr addrspace(271) %48, align 4, !dbg !3127
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 48, !dbg !3128
  %51 = load i64, ptr addrspace(271) %50, align 8, !dbg !3129
    #dbg_value(i64 %51, !422, !DIExpression(), !3124)
  %52 = getelementptr inbounds nuw i8, ptr %42, i64 8, !dbg !3130
  %53 = load i32, ptr %52, align 4, !dbg !3130
  %54 = add nsw i32 %46, %53, !dbg !3131
  %55 = zext i32 %54 to i64, !dbg !3132
  %56 = shl i64 %55, 37, !dbg !3133
    #dbg_value(i64 poison, !422, !DIExpression(), !3124)
  %57 = getelementptr inbounds nuw i8, ptr %42, i64 4, !dbg !3134
  %58 = load i32, ptr %57, align 4, !dbg !3134
  %59 = zext i32 %58 to i64, !dbg !3135
  %60 = or i64 %51, %59, !dbg !3136
  %61 = or i64 %60, %56, !dbg !3136
  %62 = or i64 %61, 17179869184, !dbg !3136
    #dbg_value(i64 %62, !3070, !DIExpression(), !3087)
  %63 = getelementptr inbounds nuw i8, ptr %1, i64 44, !dbg !3137
  %64 = load i16, ptr %63, align 4, !dbg !3138
  %65 = zext i16 %64 to i32, !dbg !3139
    #dbg_value(i32 %65, !3083, !DIExpression(), !3087)
  %66 = getelementptr inbounds nuw i8, ptr %1, i64 46, !dbg !3140
  %67 = load i16, ptr %66, align 2, !dbg !3141
  %68 = zext i16 %67 to i32, !dbg !3142
    #dbg_value(i32 %68, !3084, !DIExpression(), !3087)
  %69 = getelementptr inbounds nuw i8, ptr %1, i64 36, !dbg !3143
  %70 = load i32, ptr %69, align 4, !dbg !3144
  switch i32 %70, label %333 [
    i32 1, label %121
    i32 2, label %96
    i32 3, label %71
  ], !dbg !3145

71:                                               ; preds = %14
    #dbg_value(i32 0, !3085, !DIExpression(), !3087)
    #dbg_value(i32 poison, !3079, !DIExpression(), !3087)
    #dbg_value(i32 poison, !3082, !DIExpression(), !3087)
    #dbg_value(i32 poison, !3081, !DIExpression(), !3087)
    #dbg_value(i32 poison, !3080, !DIExpression(), !3087)
  %72 = sub nsw i32 %2, %65
  %73 = add nsw i32 %3, %68
  %74 = add nsw i32 %32, %65
  %75 = add nsw i32 %38, %68
  %76 = sub nsw i32 %3, %68
  %77 = sub nsw i32 %38, %68
  %78 = add nsw i32 %2, %65
  %79 = sub nsw i32 %32, %65
  %80 = getelementptr inbounds nuw i8, ptr %1, i64 48
  %81 = getelementptr inbounds nuw i8, ptr %1, i64 52
  %82 = getelementptr inbounds nuw i8, ptr %1, i64 50
  %83 = getelementptr inbounds nuw i8, ptr %1, i64 54
  %84 = zext i32 %10 to i64
  %85 = or disjoint i64 %84, 4575657221408423936
  %86 = shl nuw nsw i32 %25, 4
  %87 = shl nuw nsw i32 %26, 20
  %88 = or disjoint i32 %87, %86
  %89 = or disjoint i32 %88, 524296
  %90 = zext nneg i32 %89 to i64
  %91 = shl nuw nsw i32 %39, 4
  %92 = shl nuw nsw i32 %40, 20
  %93 = or disjoint i32 %92, %91
  %94 = or disjoint i32 %93, 524296
  %95 = zext nneg i32 %94 to i64
  br label %266, !dbg !3146

96:                                               ; preds = %14
    #dbg_value(i32 0, !3085, !DIExpression(), !3087)
    #dbg_value(i32 poison, !3079, !DIExpression(), !3087)
    #dbg_value(i32 poison, !3082, !DIExpression(), !3087)
    #dbg_value(i32 poison, !3081, !DIExpression(), !3087)
    #dbg_value(i32 poison, !3080, !DIExpression(), !3087)
  %97 = sub nsw i32 %3, %68
  %98 = sub nsw i32 %38, %68
  %99 = add nsw i32 %3, %68
  %100 = add nsw i32 %38, %68
  %101 = sub nsw i32 %2, %65
  %102 = sub nsw i32 %32, %65
  %103 = add nsw i32 %2, %65
  %104 = add nsw i32 %32, %65
  %105 = getelementptr inbounds nuw i8, ptr %1, i64 48
  %106 = getelementptr inbounds nuw i8, ptr %1, i64 52
  %107 = getelementptr inbounds nuw i8, ptr %1, i64 50
  %108 = getelementptr inbounds nuw i8, ptr %1, i64 54
  %109 = zext i32 %10 to i64
  %110 = or disjoint i64 %109, 4575657221408423936
  %111 = shl nuw nsw i32 %25, 4
  %112 = shl nuw nsw i32 %26, 20
  %113 = or disjoint i32 %112, %111
  %114 = or disjoint i32 %113, 524296
  %115 = zext nneg i32 %114 to i64
  %116 = shl nuw nsw i32 %39, 4
  %117 = shl nuw nsw i32 %40, 20
  %118 = or disjoint i32 %117, %116
  %119 = or disjoint i32 %118, 524296
  %120 = zext nneg i32 %119 to i64
  br label %195, !dbg !3148

121:                                              ; preds = %14
  %122 = add nsw i32 %2, %65, !dbg !3149
    #dbg_value(i32 %122, !3079, !DIExpression(), !3087)
  %123 = add nsw i32 %3, %68, !dbg !3150
    #dbg_value(i32 %123, !3080, !DIExpression(), !3087)
  %124 = add nsw i32 %32, %65, !dbg !3151
    #dbg_value(i32 %124, !3081, !DIExpression(), !3087)
  %125 = add nsw i32 %38, %68, !dbg !3152
    #dbg_value(i32 %125, !3082, !DIExpression(), !3087)
    #dbg_value(ptr %1, !157, !DIExpression(), !3153)
    #dbg_value(i32 %122, !158, !DIExpression(), !3153)
    #dbg_value(i32 %123, !159, !DIExpression(), !3153)
    #dbg_value(i32 %124, !160, !DIExpression(), !3153)
    #dbg_value(i32 %125, !161, !DIExpression(), !3153)
  %126 = getelementptr inbounds nuw i8, ptr %1, i64 48, !dbg !3156
  %127 = load i16, ptr %126, align 2, !dbg !3156
  %128 = zext i16 %127 to i32, !dbg !3157
  %129 = icmp sgt i32 %124, %128, !dbg !3158
  br i1 %129, label %130, label %333, !dbg !3159

130:                                              ; preds = %121
  %131 = getelementptr inbounds nuw i8, ptr %1, i64 52, !dbg !3160
  %132 = load i16, ptr %131, align 2, !dbg !3160
  %133 = zext i16 %132 to i32, !dbg !3161
  %134 = icmp slt i32 %122, %133, !dbg !3162
  br i1 %134, label %135, label %333, !dbg !3163

135:                                              ; preds = %130
  %136 = getelementptr inbounds nuw i8, ptr %1, i64 50, !dbg !3164
  %137 = load i16, ptr %136, align 2, !dbg !3164
  %138 = zext i16 %137 to i32, !dbg !3165
  %139 = icmp sgt i32 %125, %138, !dbg !3166
  br i1 %139, label %140, label %333, !dbg !3167

140:                                              ; preds = %135
  %141 = getelementptr inbounds nuw i8, ptr %1, i64 54, !dbg !3168
  %142 = load i16, ptr %141, align 2, !dbg !3168
  %143 = zext i16 %142 to i32, !dbg !3169
  %144 = icmp slt i32 %123, %143, !dbg !3170
  br i1 %144, label %145, label %333, !dbg !3171

145:                                              ; preds = %140
    #dbg_value(ptr %0, !259, !DIExpression(), !3172)
    #dbg_value(i32 %25, !264, !DIExpression(), !3172)
    #dbg_value(i32 %26, !265, !DIExpression(), !3172)
    #dbg_value(i32 %39, !266, !DIExpression(), !3172)
    #dbg_value(i32 %40, !267, !DIExpression(), !3172)
    #dbg_value(i32 %10, !268, !DIExpression(), !3172)
    #dbg_value(i64 %62, !269, !DIExpression(), !3172)
    #dbg_value(i32 %122, !260, !DIExpression(DW_OP_plus_uconst, 1792, DW_OP_stack_value), !3172)
    #dbg_value(i32 %124, !262, !DIExpression(DW_OP_plus_uconst, 1792, DW_OP_stack_value), !3172)
    #dbg_value(i32 %123, !261, !DIExpression(DW_OP_plus_uconst, 1824, DW_OP_stack_value), !3172)
    #dbg_value(i32 %125, !263, !DIExpression(DW_OP_plus_uconst, 1824, DW_OP_stack_value), !3172)
    #dbg_value(i32 %122, !132, !DIExpression(DW_OP_plus_uconst, 1792, DW_OP_stack_value), !3175)
    #dbg_value(i32 %123, !133, !DIExpression(DW_OP_plus_uconst, 1824, DW_OP_stack_value), !3175)
    #dbg_value(i32 %124, !134, !DIExpression(DW_OP_plus_uconst, 1792, DW_OP_stack_value), !3175)
    #dbg_value(i32 %125, !135, !DIExpression(DW_OP_plus_uconst, 1824, DW_OP_stack_value), !3175)
  %146 = icmp slt i32 %122, -1791, !dbg !3177
  %147 = icmp samesign ugt i32 %124, 2303
  %148 = or i1 %146, %147
  %149 = icmp slt i32 %123, -1823
  %150 = or i1 %149, %148, !dbg !3178
  %151 = icmp samesign ugt i32 %125, 2271, !dbg !3178
  %152 = or i1 %151, %150, !dbg !3179
  br i1 %152, label %333, label %153, !dbg !3180

153:                                              ; preds = %145
  %154 = add nuw nsw i32 %125, 1824, !dbg !3181
    #dbg_value(i32 %154, !263, !DIExpression(), !3172)
    #dbg_value(i32 %154, !135, !DIExpression(), !3175)
  %155 = add nsw i32 %123, 1824, !dbg !3182
    #dbg_value(i32 %155, !261, !DIExpression(), !3172)
    #dbg_value(i32 %155, !133, !DIExpression(), !3175)
    #dbg_value(i32 %124, !262, !DIExpression(DW_OP_plus_uconst, 1792, DW_OP_stack_value), !3172)
    #dbg_value(i32 %124, !134, !DIExpression(DW_OP_plus_uconst, 1792, DW_OP_stack_value), !3175)
  %156 = add nsw i32 %122, 1792, !dbg !3183
    #dbg_value(i32 %156, !260, !DIExpression(), !3172)
    #dbg_value(i32 %156, !132, !DIExpression(), !3175)
  %157 = load ptr addrspace(271), ptr %0, align 4, !dbg !3184
  store i64 %62, ptr addrspace(271) %157, align 8, !dbg !3185
  %158 = zext i32 %10 to i64, !dbg !3186
  %159 = or disjoint i64 %158, 4575657221408423936, !dbg !3187
  %160 = load ptr addrspace(271), ptr %0, align 4, !dbg !3188
  %161 = getelementptr inbounds nuw i8, ptr addrspace(271) %160, i32 8, !dbg !3189
  store i64 %159, ptr addrspace(271) %161, align 8, !dbg !3190
  %162 = load ptr addrspace(271), ptr %0, align 4, !dbg !3191
  %163 = getelementptr inbounds nuw i8, ptr addrspace(271) %162, i32 16, !dbg !3192
  store ptr addrspace(271) %163, ptr %0, align 4, !dbg !3193
  %164 = shl nuw nsw i32 %25, 4, !dbg !3194
  %165 = shl nuw nsw i32 %26, 20, !dbg !3195
  %166 = or disjoint i32 %165, %164, !dbg !3196
  %167 = or disjoint i32 %166, 524296, !dbg !3196
  %168 = zext nneg i32 %167 to i64, !dbg !3196
  store i64 %168, ptr addrspace(271) %163, align 8, !dbg !3197
  %169 = zext nneg i32 %156 to i64, !dbg !3198
  %170 = shl nuw nsw i64 %169, 4, !dbg !3199
  %171 = zext nneg i32 %155 to i64, !dbg !3200
  %172 = shl nuw nsw i64 %171, 20, !dbg !3201
  %173 = or i64 %170, %172, !dbg !3202
  %174 = or i64 %173, 1152921435887370240, !dbg !3202
  %175 = load ptr addrspace(271), ptr %0, align 4, !dbg !3203
  %176 = getelementptr inbounds nuw i8, ptr addrspace(271) %175, i32 8, !dbg !3204
  store i64 %174, ptr addrspace(271) %176, align 8, !dbg !3205
  %177 = load ptr addrspace(271), ptr %0, align 4, !dbg !3206
  %178 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 16, !dbg !3207
  store ptr addrspace(271) %178, ptr %0, align 4, !dbg !3208
  %179 = shl nuw nsw i32 %39, 4, !dbg !3209
  %180 = shl nuw nsw i32 %40, 20, !dbg !3210
  %181 = or disjoint i32 %180, %179, !dbg !3211
  %182 = or disjoint i32 %181, 524296, !dbg !3211
  %183 = zext nneg i32 %182 to i64, !dbg !3211
  store i64 %183, ptr addrspace(271) %178, align 8, !dbg !3212
  %184 = shl nuw nsw i32 %124, 4, !dbg !3213
  %185 = add nuw nsw i32 %184, 28672, !dbg !3213
  %186 = zext nneg i32 %185 to i64, !dbg !3213
  %187 = zext nneg i32 %154 to i64, !dbg !3214
  %188 = shl nuw nsw i64 %187, 20, !dbg !3215
  %189 = or i64 %188, %186, !dbg !3216
  %190 = or disjoint i64 %189, 1152921435887370240, !dbg !3216
  %191 = load ptr addrspace(271), ptr %0, align 4, !dbg !3217
  %192 = getelementptr inbounds nuw i8, ptr addrspace(271) %191, i32 8, !dbg !3218
  store i64 %190, ptr addrspace(271) %192, align 8, !dbg !3219
  %193 = load ptr addrspace(271), ptr %0, align 4, !dbg !3220
  %194 = getelementptr inbounds nuw i8, ptr addrspace(271) %193, i32 16, !dbg !3221
  store ptr addrspace(271) %194, ptr %0, align 4, !dbg !3222
  br label %333, !dbg !3223

195:                                              ; preds = %96, %263
  %196 = phi i32 [ 0, %96 ], [ %264, %263 ]
    #dbg_value(i32 %196, !3085, !DIExpression(), !3087)
  switch i32 %196, label %204 [
    i32 0, label %205
    i32 1, label %197
    i32 2, label %198
    i32 3, label %199
    i32 4, label %200
    i32 5, label %201
    i32 6, label %202
    i32 7, label %203
  ], !dbg !3224

197:                                              ; preds = %195
    #dbg_value(i32 %101, !3079, !DIExpression(), !3087)
    #dbg_value(i32 %99, !3080, !DIExpression(), !3087)
    #dbg_value(i32 %102, !3081, !DIExpression(), !3087)
    #dbg_value(i32 %100, !3082, !DIExpression(), !3087)
  br label %205, !dbg !3227

198:                                              ; preds = %195
    #dbg_value(i32 %103, !3079, !DIExpression(), !3087)
    #dbg_value(i32 %97, !3080, !DIExpression(), !3087)
    #dbg_value(i32 %104, !3081, !DIExpression(), !3087)
    #dbg_value(i32 %98, !3082, !DIExpression(), !3087)
  br label %205, !dbg !3229

199:                                              ; preds = %195
    #dbg_value(i32 %101, !3079, !DIExpression(), !3087)
    #dbg_value(i32 %97, !3080, !DIExpression(), !3087)
    #dbg_value(i32 %102, !3081, !DIExpression(), !3087)
    #dbg_value(i32 %98, !3082, !DIExpression(), !3087)
  br label %205, !dbg !3230

200:                                              ; preds = %195
    #dbg_value(i32 %103, !3079, !DIExpression(), !3087)
    #dbg_value(i32 %3, !3080, !DIExpression(), !3087)
    #dbg_value(i32 %104, !3081, !DIExpression(), !3087)
    #dbg_value(i32 %38, !3082, !DIExpression(), !3087)
  br label %205, !dbg !3231

201:                                              ; preds = %195
    #dbg_value(i32 %101, !3079, !DIExpression(), !3087)
    #dbg_value(i32 %3, !3080, !DIExpression(), !3087)
    #dbg_value(i32 %102, !3081, !DIExpression(), !3087)
    #dbg_value(i32 %38, !3082, !DIExpression(), !3087)
  br label %205, !dbg !3232

202:                                              ; preds = %195
    #dbg_value(i32 %2, !3079, !DIExpression(), !3087)
    #dbg_value(i32 %99, !3080, !DIExpression(), !3087)
    #dbg_value(i32 %32, !3081, !DIExpression(), !3087)
    #dbg_value(i32 %100, !3082, !DIExpression(), !3087)
  br label %205, !dbg !3233

203:                                              ; preds = %195
    #dbg_value(i32 %2, !3079, !DIExpression(), !3087)
    #dbg_value(i32 %97, !3080, !DIExpression(), !3087)
    #dbg_value(i32 %32, !3081, !DIExpression(), !3087)
    #dbg_value(i32 %98, !3082, !DIExpression(), !3087)
  br label %205, !dbg !3234

204:                                              ; preds = %195
  unreachable

205:                                              ; preds = %195, %203, %202, %201, %200, %199, %198, %197
  %206 = phi i32 [ %97, %203 ], [ %99, %202 ], [ %99, %197 ], [ %97, %198 ], [ %97, %199 ], [ %3, %200 ], [ %3, %201 ], [ %99, %195 ], !dbg !3087
  %207 = phi i32 [ %32, %203 ], [ %32, %202 ], [ %102, %197 ], [ %104, %198 ], [ %102, %199 ], [ %104, %200 ], [ %102, %201 ], [ %104, %195 ], !dbg !3087
  %208 = phi i32 [ %98, %203 ], [ %100, %202 ], [ %100, %197 ], [ %98, %198 ], [ %98, %199 ], [ %38, %200 ], [ %38, %201 ], [ %100, %195 ], !dbg !3087
  %209 = phi i32 [ %2, %203 ], [ %2, %202 ], [ %101, %197 ], [ %103, %198 ], [ %101, %199 ], [ %103, %200 ], [ %101, %201 ], [ %103, %195 ], !dbg !3087
    #dbg_value(i32 %209, !3079, !DIExpression(), !3087)
    #dbg_value(i32 %208, !3082, !DIExpression(), !3087)
    #dbg_value(i32 %207, !3081, !DIExpression(), !3087)
    #dbg_value(i32 %206, !3080, !DIExpression(), !3087)
    #dbg_value(ptr %1, !157, !DIExpression(), !3235)
    #dbg_value(i32 %209, !158, !DIExpression(), !3235)
    #dbg_value(i32 %206, !159, !DIExpression(), !3235)
    #dbg_value(i32 %207, !160, !DIExpression(), !3235)
    #dbg_value(i32 %208, !161, !DIExpression(), !3235)
  %210 = load i16, ptr %105, align 2, !dbg !3238
  %211 = zext i16 %210 to i32, !dbg !3239
  %212 = icmp sgt i32 %207, %211, !dbg !3240
  br i1 %212, label %213, label %263, !dbg !3241

213:                                              ; preds = %205
  %214 = load i16, ptr %106, align 2, !dbg !3242
  %215 = zext i16 %214 to i32, !dbg !3243
  %216 = icmp slt i32 %209, %215, !dbg !3244
  br i1 %216, label %217, label %263, !dbg !3245

217:                                              ; preds = %213
  %218 = load i16, ptr %107, align 2, !dbg !3246
  %219 = zext i16 %218 to i32, !dbg !3247
  %220 = icmp sgt i32 %208, %219, !dbg !3248
  br i1 %220, label %221, label %263, !dbg !3249

221:                                              ; preds = %217
  %222 = load i16, ptr %108, align 2, !dbg !3250
  %223 = zext i16 %222 to i32, !dbg !3251
  %224 = icmp slt i32 %206, %223, !dbg !3252
  br i1 %224, label %225, label %263, !dbg !3253

225:                                              ; preds = %221
    #dbg_value(ptr %0, !259, !DIExpression(), !3254)
    #dbg_value(i32 %25, !264, !DIExpression(), !3254)
    #dbg_value(i32 %26, !265, !DIExpression(), !3254)
    #dbg_value(i32 %39, !266, !DIExpression(), !3254)
    #dbg_value(i32 %40, !267, !DIExpression(), !3254)
    #dbg_value(i32 %10, !268, !DIExpression(), !3254)
    #dbg_value(i64 %62, !269, !DIExpression(), !3254)
    #dbg_value(i32 %209, !260, !DIExpression(DW_OP_plus_uconst, 1792, DW_OP_stack_value), !3254)
    #dbg_value(i32 %207, !262, !DIExpression(DW_OP_plus_uconst, 1792, DW_OP_stack_value), !3254)
    #dbg_value(i32 %206, !261, !DIExpression(DW_OP_plus_uconst, 1824, DW_OP_stack_value), !3254)
    #dbg_value(i32 %208, !263, !DIExpression(DW_OP_plus_uconst, 1824, DW_OP_stack_value), !3254)
    #dbg_value(i32 %209, !132, !DIExpression(DW_OP_plus_uconst, 1792, DW_OP_stack_value), !3257)
    #dbg_value(i32 %206, !133, !DIExpression(DW_OP_plus_uconst, 1824, DW_OP_stack_value), !3257)
    #dbg_value(i32 %207, !134, !DIExpression(DW_OP_plus_uconst, 1792, DW_OP_stack_value), !3257)
    #dbg_value(i32 %208, !135, !DIExpression(DW_OP_plus_uconst, 1824, DW_OP_stack_value), !3257)
  %226 = icmp slt i32 %209, -1791, !dbg !3259
  %227 = icmp samesign ugt i32 %207, 2303
  %228 = or i1 %227, %226
  %229 = icmp slt i32 %206, -1823
  %230 = or i1 %229, %228, !dbg !3260
  %231 = icmp samesign ugt i32 %208, 2271, !dbg !3260
  %232 = or i1 %231, %230, !dbg !3261
  br i1 %232, label %263, label %233, !dbg !3262

233:                                              ; preds = %225
  %234 = add nuw nsw i32 %208, 1824, !dbg !3263
    #dbg_value(i32 %234, !263, !DIExpression(), !3254)
    #dbg_value(i32 %234, !135, !DIExpression(), !3257)
  %235 = add nsw i32 %206, 1824, !dbg !3264
    #dbg_value(i32 %235, !261, !DIExpression(), !3254)
    #dbg_value(i32 %235, !133, !DIExpression(), !3257)
    #dbg_value(i32 %207, !262, !DIExpression(DW_OP_plus_uconst, 1792, DW_OP_stack_value), !3254)
    #dbg_value(i32 %207, !134, !DIExpression(DW_OP_plus_uconst, 1792, DW_OP_stack_value), !3257)
  %236 = add nsw i32 %209, 1792, !dbg !3265
    #dbg_value(i32 %236, !260, !DIExpression(), !3254)
    #dbg_value(i32 %236, !132, !DIExpression(), !3257)
  %237 = load ptr addrspace(271), ptr %0, align 4, !dbg !3266
  store i64 %62, ptr addrspace(271) %237, align 8, !dbg !3267
  %238 = load ptr addrspace(271), ptr %0, align 4, !dbg !3268
  %239 = getelementptr inbounds nuw i8, ptr addrspace(271) %238, i32 8, !dbg !3269
  store i64 %110, ptr addrspace(271) %239, align 8, !dbg !3270
  %240 = load ptr addrspace(271), ptr %0, align 4, !dbg !3271
  %241 = getelementptr inbounds nuw i8, ptr addrspace(271) %240, i32 16, !dbg !3272
  store ptr addrspace(271) %241, ptr %0, align 4, !dbg !3273
  store i64 %115, ptr addrspace(271) %241, align 8, !dbg !3274
  %242 = zext nneg i32 %236 to i64, !dbg !3275
  %243 = shl nuw nsw i64 %242, 4, !dbg !3276
  %244 = zext nneg i32 %235 to i64, !dbg !3277
  %245 = shl nuw nsw i64 %244, 20, !dbg !3278
  %246 = or i64 %245, %243, !dbg !3279
  %247 = or i64 %246, 1152921435887370240, !dbg !3279
  %248 = load ptr addrspace(271), ptr %0, align 4, !dbg !3280
  %249 = getelementptr inbounds nuw i8, ptr addrspace(271) %248, i32 8, !dbg !3281
  store i64 %247, ptr addrspace(271) %249, align 8, !dbg !3282
  %250 = load ptr addrspace(271), ptr %0, align 4, !dbg !3283
  %251 = getelementptr inbounds nuw i8, ptr addrspace(271) %250, i32 16, !dbg !3284
  store ptr addrspace(271) %251, ptr %0, align 4, !dbg !3285
  store i64 %120, ptr addrspace(271) %251, align 8, !dbg !3286
  %252 = shl nuw nsw i32 %207, 4, !dbg !3287
  %253 = add nuw nsw i32 %252, 28672, !dbg !3287
  %254 = zext nneg i32 %253 to i64, !dbg !3287
  %255 = zext nneg i32 %234 to i64, !dbg !3288
  %256 = shl nuw nsw i64 %255, 20, !dbg !3289
  %257 = or i64 %256, %254, !dbg !3290
  %258 = or disjoint i64 %257, 1152921435887370240, !dbg !3290
  %259 = load ptr addrspace(271), ptr %0, align 4, !dbg !3291
  %260 = getelementptr inbounds nuw i8, ptr addrspace(271) %259, i32 8, !dbg !3292
  store i64 %258, ptr addrspace(271) %260, align 8, !dbg !3293
  %261 = load ptr addrspace(271), ptr %0, align 4, !dbg !3294
  %262 = getelementptr inbounds nuw i8, ptr addrspace(271) %261, i32 16, !dbg !3295
  store ptr addrspace(271) %262, ptr %0, align 4, !dbg !3296
  br label %263, !dbg !3297

263:                                              ; preds = %205, %213, %217, %233, %225, %221
  %264 = add nuw nsw i32 %196, 1, !dbg !3298
    #dbg_value(i32 %264, !3085, !DIExpression(), !3087)
    #dbg_value(i32 poison, !3079, !DIExpression(), !3087)
    #dbg_value(i32 poison, !3082, !DIExpression(), !3087)
    #dbg_value(i32 poison, !3081, !DIExpression(), !3087)
    #dbg_value(i32 poison, !3080, !DIExpression(), !3087)
  %265 = icmp eq i32 %264, 8, !dbg !3299
  br i1 %265, label %333, label %195, !dbg !3300, !llvm.loop !3301

266:                                              ; preds = %71, %330
  %267 = phi i32 [ 0, %71 ], [ %331, %330 ]
    #dbg_value(i32 %267, !3085, !DIExpression(), !3087)
  switch i32 %267, label %271 [
    i32 0, label %272
    i32 1, label %268
    i32 2, label %269
    i32 3, label %270
  ], !dbg !3304

268:                                              ; preds = %266
    #dbg_value(i32 %78, !3079, !DIExpression(), !3087)
    #dbg_value(i32 %76, !3080, !DIExpression(), !3087)
    #dbg_value(i32 %74, !3081, !DIExpression(), !3087)
    #dbg_value(i32 %75, !3082, !DIExpression(), !3087)
  br label %272, !dbg !3307

269:                                              ; preds = %266
    #dbg_value(i32 %72, !3079, !DIExpression(), !3087)
    #dbg_value(i32 %76, !3080, !DIExpression(), !3087)
    #dbg_value(i32 %74, !3081, !DIExpression(), !3087)
    #dbg_value(i32 %77, !3082, !DIExpression(), !3087)
  br label %272, !dbg !3309

270:                                              ; preds = %266
    #dbg_value(i32 %72, !3079, !DIExpression(), !3087)
    #dbg_value(i32 %73, !3080, !DIExpression(), !3087)
    #dbg_value(i32 %74, !3081, !DIExpression(), !3087)
    #dbg_value(i32 %75, !3082, !DIExpression(), !3087)
  br label %272, !dbg !3310

271:                                              ; preds = %266
  unreachable

272:                                              ; preds = %266, %270, %269, %268
  %273 = phi i32 [ %73, %270 ], [ %76, %269 ], [ %76, %268 ], [ %76, %266 ], !dbg !3087
  %274 = phi i32 [ %74, %270 ], [ %74, %269 ], [ %74, %268 ], [ %79, %266 ], !dbg !3087
  %275 = phi i32 [ %75, %270 ], [ %77, %269 ], [ %75, %268 ], [ %75, %266 ], !dbg !3087
  %276 = phi i32 [ %72, %270 ], [ %72, %269 ], [ %78, %268 ], [ %72, %266 ], !dbg !3087
    #dbg_value(i32 %276, !3079, !DIExpression(), !3087)
    #dbg_value(i32 %275, !3082, !DIExpression(), !3087)
    #dbg_value(i32 %274, !3081, !DIExpression(), !3087)
    #dbg_value(i32 %273, !3080, !DIExpression(), !3087)
    #dbg_value(ptr %1, !157, !DIExpression(), !3311)
    #dbg_value(i32 %276, !158, !DIExpression(), !3311)
    #dbg_value(i32 %273, !159, !DIExpression(), !3311)
    #dbg_value(i32 %274, !160, !DIExpression(), !3311)
    #dbg_value(i32 %275, !161, !DIExpression(), !3311)
  %277 = load i16, ptr %80, align 2, !dbg !3314
  %278 = zext i16 %277 to i32, !dbg !3315
  %279 = icmp sgt i32 %274, %278, !dbg !3316
  br i1 %279, label %280, label %330, !dbg !3317

280:                                              ; preds = %272
  %281 = load i16, ptr %81, align 2, !dbg !3318
  %282 = zext i16 %281 to i32, !dbg !3319
  %283 = icmp slt i32 %276, %282, !dbg !3320
  br i1 %283, label %284, label %330, !dbg !3321

284:                                              ; preds = %280
  %285 = load i16, ptr %82, align 2, !dbg !3322
  %286 = zext i16 %285 to i32, !dbg !3323
  %287 = icmp sgt i32 %275, %286, !dbg !3324
  br i1 %287, label %288, label %330, !dbg !3325

288:                                              ; preds = %284
  %289 = load i16, ptr %83, align 2, !dbg !3326
  %290 = zext i16 %289 to i32, !dbg !3327
  %291 = icmp slt i32 %273, %290, !dbg !3328
  br i1 %291, label %292, label %330, !dbg !3329

292:                                              ; preds = %288
    #dbg_value(ptr %0, !259, !DIExpression(), !3330)
    #dbg_value(i32 %25, !264, !DIExpression(), !3330)
    #dbg_value(i32 %26, !265, !DIExpression(), !3330)
    #dbg_value(i32 %39, !266, !DIExpression(), !3330)
    #dbg_value(i32 %40, !267, !DIExpression(), !3330)
    #dbg_value(i32 %10, !268, !DIExpression(), !3330)
    #dbg_value(i64 %62, !269, !DIExpression(), !3330)
    #dbg_value(i32 %276, !260, !DIExpression(DW_OP_plus_uconst, 1792, DW_OP_stack_value), !3330)
    #dbg_value(i32 %274, !262, !DIExpression(DW_OP_plus_uconst, 1792, DW_OP_stack_value), !3330)
    #dbg_value(i32 %273, !261, !DIExpression(DW_OP_plus_uconst, 1824, DW_OP_stack_value), !3330)
    #dbg_value(i32 %275, !263, !DIExpression(DW_OP_plus_uconst, 1824, DW_OP_stack_value), !3330)
    #dbg_value(i32 %276, !132, !DIExpression(DW_OP_plus_uconst, 1792, DW_OP_stack_value), !3333)
    #dbg_value(i32 %273, !133, !DIExpression(DW_OP_plus_uconst, 1824, DW_OP_stack_value), !3333)
    #dbg_value(i32 %274, !134, !DIExpression(DW_OP_plus_uconst, 1792, DW_OP_stack_value), !3333)
    #dbg_value(i32 %275, !135, !DIExpression(DW_OP_plus_uconst, 1824, DW_OP_stack_value), !3333)
  %293 = icmp slt i32 %276, -1791, !dbg !3335
  %294 = icmp samesign ugt i32 %274, 2303
  %295 = or i1 %294, %293
  %296 = icmp slt i32 %273, -1823
  %297 = or i1 %296, %295, !dbg !3336
  %298 = icmp samesign ugt i32 %275, 2271, !dbg !3336
  %299 = or i1 %298, %297, !dbg !3337
  br i1 %299, label %330, label %300, !dbg !3338

300:                                              ; preds = %292
  %301 = add nuw nsw i32 %275, 1824, !dbg !3339
    #dbg_value(i32 %301, !263, !DIExpression(), !3330)
    #dbg_value(i32 %301, !135, !DIExpression(), !3333)
  %302 = add nsw i32 %273, 1824, !dbg !3340
    #dbg_value(i32 %302, !261, !DIExpression(), !3330)
    #dbg_value(i32 %302, !133, !DIExpression(), !3333)
    #dbg_value(i32 %274, !262, !DIExpression(DW_OP_plus_uconst, 1792, DW_OP_stack_value), !3330)
    #dbg_value(i32 %274, !134, !DIExpression(DW_OP_plus_uconst, 1792, DW_OP_stack_value), !3333)
  %303 = add nsw i32 %276, 1792, !dbg !3341
    #dbg_value(i32 %303, !260, !DIExpression(), !3330)
    #dbg_value(i32 %303, !132, !DIExpression(), !3333)
  %304 = load ptr addrspace(271), ptr %0, align 4, !dbg !3342
  store i64 %62, ptr addrspace(271) %304, align 8, !dbg !3343
  %305 = load ptr addrspace(271), ptr %0, align 4, !dbg !3344
  %306 = getelementptr inbounds nuw i8, ptr addrspace(271) %305, i32 8, !dbg !3345
  store i64 %85, ptr addrspace(271) %306, align 8, !dbg !3346
  %307 = load ptr addrspace(271), ptr %0, align 4, !dbg !3347
  %308 = getelementptr inbounds nuw i8, ptr addrspace(271) %307, i32 16, !dbg !3348
  store ptr addrspace(271) %308, ptr %0, align 4, !dbg !3349
  store i64 %90, ptr addrspace(271) %308, align 8, !dbg !3350
  %309 = zext nneg i32 %303 to i64, !dbg !3351
  %310 = shl nuw nsw i64 %309, 4, !dbg !3352
  %311 = zext nneg i32 %302 to i64, !dbg !3353
  %312 = shl nuw nsw i64 %311, 20, !dbg !3354
  %313 = or i64 %312, %310, !dbg !3355
  %314 = or i64 %313, 1152921435887370240, !dbg !3355
  %315 = load ptr addrspace(271), ptr %0, align 4, !dbg !3356
  %316 = getelementptr inbounds nuw i8, ptr addrspace(271) %315, i32 8, !dbg !3357
  store i64 %314, ptr addrspace(271) %316, align 8, !dbg !3358
  %317 = load ptr addrspace(271), ptr %0, align 4, !dbg !3359
  %318 = getelementptr inbounds nuw i8, ptr addrspace(271) %317, i32 16, !dbg !3360
  store ptr addrspace(271) %318, ptr %0, align 4, !dbg !3361
  store i64 %95, ptr addrspace(271) %318, align 8, !dbg !3362
  %319 = shl nuw nsw i32 %274, 4, !dbg !3363
  %320 = add nuw nsw i32 %319, 28672, !dbg !3363
  %321 = zext nneg i32 %320 to i64, !dbg !3363
  %322 = zext nneg i32 %301 to i64, !dbg !3364
  %323 = shl nuw nsw i64 %322, 20, !dbg !3365
  %324 = or i64 %323, %321, !dbg !3366
  %325 = or disjoint i64 %324, 1152921435887370240, !dbg !3366
  %326 = load ptr addrspace(271), ptr %0, align 4, !dbg !3367
  %327 = getelementptr inbounds nuw i8, ptr addrspace(271) %326, i32 8, !dbg !3368
  store i64 %325, ptr addrspace(271) %327, align 8, !dbg !3369
  %328 = load ptr addrspace(271), ptr %0, align 4, !dbg !3370
  %329 = getelementptr inbounds nuw i8, ptr addrspace(271) %328, i32 16, !dbg !3371
  store ptr addrspace(271) %329, ptr %0, align 4, !dbg !3372
  br label %330, !dbg !3373

330:                                              ; preds = %272, %280, %284, %300, %292, %288
  %331 = add nuw nsw i32 %267, 1, !dbg !3374
    #dbg_value(i32 %331, !3085, !DIExpression(), !3087)
    #dbg_value(i32 poison, !3079, !DIExpression(), !3087)
    #dbg_value(i32 poison, !3082, !DIExpression(), !3087)
    #dbg_value(i32 poison, !3081, !DIExpression(), !3087)
    #dbg_value(i32 poison, !3080, !DIExpression(), !3087)
  %332 = icmp eq i32 %331, 4, !dbg !3375
  br i1 %332, label %333, label %266, !dbg !3376, !llvm.loop !3377

333:                                              ; preds = %330, %263, %121, %130, %135, %153, %145, %140, %14
    #dbg_value(ptr %1, !157, !DIExpression(), !3380)
    #dbg_value(i32 %2, !158, !DIExpression(), !3380)
    #dbg_value(i32 %3, !159, !DIExpression(), !3380)
    #dbg_value(i32 %32, !160, !DIExpression(), !3380)
    #dbg_value(i32 %38, !161, !DIExpression(), !3380)
  %334 = getelementptr inbounds nuw i8, ptr %1, i64 48, !dbg !3383
  %335 = load i16, ptr %334, align 2, !dbg !3383
  %336 = zext i16 %335 to i32, !dbg !3384
  %337 = icmp sgt i32 %32, %336, !dbg !3385
  br i1 %337, label %338, label %403, !dbg !3386

338:                                              ; preds = %333
  %339 = getelementptr inbounds nuw i8, ptr %1, i64 52, !dbg !3387
  %340 = load i16, ptr %339, align 2, !dbg !3387
  %341 = zext i16 %340 to i32, !dbg !3388
  %342 = icmp slt i32 %2, %341, !dbg !3389
  br i1 %342, label %343, label %403, !dbg !3390

343:                                              ; preds = %338
  %344 = getelementptr inbounds nuw i8, ptr %1, i64 50, !dbg !3391
  %345 = load i16, ptr %344, align 2, !dbg !3391
  %346 = zext i16 %345 to i32, !dbg !3392
  %347 = icmp sgt i32 %38, %346, !dbg !3393
  br i1 %347, label %348, label %403, !dbg !3394

348:                                              ; preds = %343
  %349 = getelementptr inbounds nuw i8, ptr %1, i64 54, !dbg !3395
  %350 = load i16, ptr %349, align 2, !dbg !3395
  %351 = zext i16 %350 to i32, !dbg !3396
  %352 = icmp slt i32 %3, %351, !dbg !3397
  br i1 %352, label %353, label %403, !dbg !3398

353:                                              ; preds = %348
    #dbg_value(ptr %0, !259, !DIExpression(), !3399)
    #dbg_value(i32 %25, !264, !DIExpression(), !3399)
    #dbg_value(i32 %26, !265, !DIExpression(), !3399)
    #dbg_value(i32 %39, !266, !DIExpression(), !3399)
    #dbg_value(i32 %40, !267, !DIExpression(), !3399)
    #dbg_value(i32 %8, !268, !DIExpression(), !3399)
    #dbg_value(i64 %62, !269, !DIExpression(), !3399)
    #dbg_value(i32 %2, !260, !DIExpression(DW_OP_plus_uconst, 1792, DW_OP_stack_value), !3399)
    #dbg_value(i32 %32, !262, !DIExpression(DW_OP_plus_uconst, 1792, DW_OP_stack_value), !3399)
    #dbg_value(i32 %3, !261, !DIExpression(DW_OP_plus_uconst, 1824, DW_OP_stack_value), !3399)
    #dbg_value(i32 %38, !263, !DIExpression(DW_OP_plus_uconst, 1824, DW_OP_stack_value), !3399)
    #dbg_value(i32 %2, !132, !DIExpression(DW_OP_plus_uconst, 1792, DW_OP_stack_value), !3402)
    #dbg_value(i32 %3, !133, !DIExpression(DW_OP_plus_uconst, 1824, DW_OP_stack_value), !3402)
    #dbg_value(i32 %32, !134, !DIExpression(DW_OP_plus_uconst, 1792, DW_OP_stack_value), !3402)
    #dbg_value(i32 %38, !135, !DIExpression(DW_OP_plus_uconst, 1824, DW_OP_stack_value), !3402)
  %354 = icmp slt i32 %2, -1791, !dbg !3404
  %355 = icmp samesign ugt i32 %32, 2303
  %356 = or i1 %354, %355
  %357 = icmp slt i32 %3, -1823
  %358 = or i1 %357, %356, !dbg !3405
  %359 = icmp samesign ugt i32 %38, 2271, !dbg !3405
  %360 = or i1 %359, %358, !dbg !3406
  br i1 %360, label %403, label %361, !dbg !3407

361:                                              ; preds = %353
  %362 = add nuw nsw i32 %38, 1824, !dbg !3408
    #dbg_value(i32 %362, !263, !DIExpression(), !3399)
    #dbg_value(i32 %362, !135, !DIExpression(), !3402)
  %363 = add nsw i32 %3, 1824, !dbg !3409
    #dbg_value(i32 %363, !261, !DIExpression(), !3399)
    #dbg_value(i32 %363, !133, !DIExpression(), !3402)
    #dbg_value(i32 %32, !262, !DIExpression(DW_OP_plus_uconst, 1792, DW_OP_stack_value), !3399)
    #dbg_value(i32 %32, !134, !DIExpression(DW_OP_plus_uconst, 1792, DW_OP_stack_value), !3402)
  %364 = add nsw i32 %2, 1792, !dbg !3410
    #dbg_value(i32 %364, !260, !DIExpression(), !3399)
    #dbg_value(i32 %364, !132, !DIExpression(), !3402)
  %365 = load ptr addrspace(271), ptr %0, align 4, !dbg !3411
  store i64 %62, ptr addrspace(271) %365, align 8, !dbg !3412
  %366 = zext i32 %8 to i64, !dbg !3413
  %367 = or disjoint i64 %366, 4575657221408423936, !dbg !3414
  %368 = load ptr addrspace(271), ptr %0, align 4, !dbg !3415
  %369 = getelementptr inbounds nuw i8, ptr addrspace(271) %368, i32 8, !dbg !3416
  store i64 %367, ptr addrspace(271) %369, align 8, !dbg !3417
  %370 = load ptr addrspace(271), ptr %0, align 4, !dbg !3418
  %371 = getelementptr inbounds nuw i8, ptr addrspace(271) %370, i32 16, !dbg !3419
  store ptr addrspace(271) %371, ptr %0, align 4, !dbg !3420
  %372 = shl nuw nsw i32 %25, 4, !dbg !3421
  %373 = shl nuw nsw i32 %26, 20, !dbg !3422
  %374 = or disjoint i32 %373, %372, !dbg !3423
  %375 = or disjoint i32 %374, 524296, !dbg !3423
  %376 = zext nneg i32 %375 to i64, !dbg !3423
  store i64 %376, ptr addrspace(271) %371, align 8, !dbg !3424
  %377 = zext nneg i32 %364 to i64, !dbg !3425
  %378 = shl nuw nsw i64 %377, 4, !dbg !3426
  %379 = zext nneg i32 %363 to i64, !dbg !3427
  %380 = shl nuw nsw i64 %379, 20, !dbg !3428
  %381 = or i64 %378, %380, !dbg !3429
  %382 = or i64 %381, 1152921435887370240, !dbg !3429
  %383 = load ptr addrspace(271), ptr %0, align 4, !dbg !3430
  %384 = getelementptr inbounds nuw i8, ptr addrspace(271) %383, i32 8, !dbg !3431
  store i64 %382, ptr addrspace(271) %384, align 8, !dbg !3432
  %385 = load ptr addrspace(271), ptr %0, align 4, !dbg !3433
  %386 = getelementptr inbounds nuw i8, ptr addrspace(271) %385, i32 16, !dbg !3434
  store ptr addrspace(271) %386, ptr %0, align 4, !dbg !3435
  %387 = shl nuw nsw i32 %39, 4, !dbg !3436
  %388 = shl nuw nsw i32 %40, 20, !dbg !3437
  %389 = or disjoint i32 %388, %387, !dbg !3438
  %390 = or disjoint i32 %389, 524296, !dbg !3438
  %391 = zext nneg i32 %390 to i64, !dbg !3438
  store i64 %391, ptr addrspace(271) %386, align 8, !dbg !3439
  %392 = shl nuw nsw i32 %32, 4, !dbg !3440
  %393 = add nuw nsw i32 %392, 28672, !dbg !3440
  %394 = zext nneg i32 %393 to i64, !dbg !3440
  %395 = zext nneg i32 %362 to i64, !dbg !3441
  %396 = shl nuw nsw i64 %395, 20, !dbg !3442
  %397 = or i64 %396, %394, !dbg !3443
  %398 = or disjoint i64 %397, 1152921435887370240, !dbg !3443
  %399 = load ptr addrspace(271), ptr %0, align 4, !dbg !3444
  %400 = getelementptr inbounds nuw i8, ptr addrspace(271) %399, i32 8, !dbg !3445
  store i64 %398, ptr addrspace(271) %400, align 8, !dbg !3446
  %401 = load ptr addrspace(271), ptr %0, align 4, !dbg !3447
  %402 = getelementptr inbounds nuw i8, ptr addrspace(271) %401, i32 16, !dbg !3448
  store ptr addrspace(271) %402, ptr %0, align 4, !dbg !3449
  br label %403, !dbg !3450

403:                                              ; preds = %333, %338, %343, %361, %353, %348
  %404 = load i16, ptr addrspace(271) %15, align 2, !dbg !3451
  %405 = lshr i16 %404, 10, !dbg !3452
  %406 = and i16 %405, 31, !dbg !3453
  %407 = uitofp nneg i16 %406 to float, !dbg !3454
  %408 = load float, ptr %28, align 4, !dbg !3455
  %409 = fmul float %408, %407, !dbg !3456
  %410 = fptosi float %409 to i32, !dbg !3457
  %411 = load i32, ptr @gFontGlyphGap, align 4, !dbg !3458
  %412 = getelementptr inbounds nuw i8, ptr %1, i64 24, !dbg !3459
  %413 = load i16, ptr %412, align 4, !dbg !3459
  %414 = zext i16 %413 to i32, !dbg !3460
  %415 = add i32 %411, %414, !dbg !3461
  %416 = add i32 %415, %410, !dbg !3462
  br label %417, !dbg !3463

417:                                              ; preds = %5, %403
  %418 = phi i32 [ %416, %403 ], [ 0, %5 ], !dbg !3087
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #22, !dbg !3464
  ret i32 %418, !dbg !3465
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @Font_MeasureLine(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #8 !dbg !3466 {
    #dbg_value(ptr %0, !3470, !DIExpression(), !3477)
    #dbg_value(ptr %1, !3471, !DIExpression(), !3477)
  %3 = load i32, ptr %0, align 4, !dbg !3478
    #dbg_value(i32 %3, !3473, !DIExpression(), !3477)
    #dbg_value(i32 0, !3472, !DIExpression(), !3477)
  switch i32 %3, label %136 [
    i32 0, label %4
    i32 1, label %4
    i32 2, label %44
    i32 3, label %44
    i32 4, label %68
  ], !dbg !3479

4:                                                ; preds = %2, %2
  %5 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !3480
  %6 = icmp eq i32 %3, 1
  %7 = select i1 %6, i32 1, i32 2
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %10 = load i32, ptr @gFontGlyphGap, align 4
  br label %11, !dbg !3484

11:                                               ; preds = %30, %4
  %12 = phi i32 [ %43, %30 ], [ 0, %4 ]
  %13 = phi ptr addrspace(271) [ %26, %30 ], [ %5, %4 ]
  br label %14, !dbg !3485

14:                                               ; preds = %11, %25
  %15 = phi ptr addrspace(271) [ %26, %25 ], [ %13, %11 ]
    #dbg_value(i32 %12, !3472, !DIExpression(), !3477)
    #dbg_value(ptr poison, !3471, !DIExpression(), !3477)
    #dbg_value(i32 %3, !1091, !DIExpression(), !3486)
    #dbg_value(ptr poison, !1096, !DIExpression(), !3486)
  switch i32 %3, label %21 [
    i32 0, label %16
    i32 1, label %18
  ], !dbg !3485

16:                                               ; preds = %14
  %17 = load i16, ptr addrspace(271) %15, align 2, !dbg !3487
  br label %23, !dbg !3488

18:                                               ; preds = %14
  %19 = load i8, ptr addrspace(271) %15, align 1, !dbg !3489
  %20 = sext i8 %19 to i16, !dbg !3490
  br label %23, !dbg !3491

21:                                               ; preds = %14
  %22 = load i16, ptr addrspace(271) %15, align 2, !dbg !3492
  br label %23, !dbg !3493

23:                                               ; preds = %16, %18, %21
  %24 = phi i16 [ %22, %21 ], [ %17, %16 ], [ %20, %18 ], !dbg !3480
    #dbg_value(i16 %24, !3474, !DIExpression(), !3477)
    #dbg_value(ptr poison, !3471, !DIExpression(), !3477)
    #dbg_value(ptr %0, !3494, !DIExpression(), !3503)
    #dbg_value(ptr poison, !3499, !DIExpression(), !3503)
    #dbg_value(i16 %24, !3500, !DIExpression(), !3503)
    #dbg_value(i32 0, !3501, !DIExpression(), !3503)
  switch i16 %24, label %25 [
    i16 0, label %136
    i16 13, label %136
    i16 10, label %136
  ], !dbg !3505

25:                                               ; preds = %23
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 %7, !dbg !3507
  %27 = tail call ptr @Font_FindGlyph(i16 noundef %24, ptr noundef null) #21, !dbg !3508
  %28 = addrspacecast ptr %27 to ptr addrspace(271), !dbg !3511
    #dbg_value(ptr addrspace(271) %28, !3502, !DIExpression(), !3503)
  %29 = icmp eq ptr addrspace(271) %28, null, !dbg !3512
  br i1 %29, label %14, label %30, !dbg !3514

30:                                               ; preds = %25
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 2, !dbg !3515
  %32 = load i16, ptr addrspace(271) %31, align 2, !dbg !3515
  %33 = lshr i16 %32, 10, !dbg !3517
  %34 = and i16 %33, 31, !dbg !3518
  %35 = uitofp nneg i16 %34 to float, !dbg !3519
  %36 = load float, ptr %8, align 4, !dbg !3520
  %37 = fmul float %36, %35, !dbg !3521
  %38 = fptosi float %37 to i32, !dbg !3522
  %39 = load i16, ptr %9, align 4, !dbg !3523
  %40 = zext i16 %39 to i32, !dbg !3524
  %41 = add i32 %12, %40, !dbg !3525
  %42 = add i32 %41, %10, !dbg !3526
  %43 = add i32 %42, %38, !dbg !3527
    #dbg_value(i32 %43, !3472, !DIExpression(), !3477)
  br label %11, !dbg !3528

44:                                               ; preds = %2, %2
  %45 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !3529
  %46 = load i32, ptr %45, align 4, !dbg !3529
  %47 = trunc i32 %46 to i16, !dbg !3530
    #dbg_value(ptr %0, !3494, !DIExpression(), !3531)
    #dbg_value(ptr poison, !3499, !DIExpression(), !3531)
    #dbg_value(i16 %47, !3500, !DIExpression(), !3531)
    #dbg_value(i32 0, !3501, !DIExpression(), !3531)
  switch i16 %47, label %48 [
    i16 0, label %136
    i16 13, label %136
    i16 10, label %136
  ], !dbg !3533

48:                                               ; preds = %44
  %49 = tail call ptr @Font_FindGlyph(i16 noundef %47, ptr noundef null) #21, !dbg !3534
  %50 = addrspacecast ptr %49 to ptr addrspace(271), !dbg !3535
    #dbg_value(ptr addrspace(271) %50, !3502, !DIExpression(), !3531)
  %51 = icmp eq ptr addrspace(271) %50, null, !dbg !3536
  br i1 %51, label %136, label %52, !dbg !3537

52:                                               ; preds = %48
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 2, !dbg !3538
  %54 = load i16, ptr addrspace(271) %53, align 2, !dbg !3538
  %55 = lshr i16 %54, 10, !dbg !3539
  %56 = and i16 %55, 31, !dbg !3540
  %57 = uitofp nneg i16 %56 to float, !dbg !3541
  %58 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !3542
  %59 = load float, ptr %58, align 4, !dbg !3542
  %60 = fmul float %59, %57, !dbg !3543
  %61 = fptosi float %60 to i32, !dbg !3544
  %62 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !3545
  %63 = load i16, ptr %62, align 4, !dbg !3545
  %64 = zext i16 %63 to i32, !dbg !3546
  %65 = load i32, ptr @gFontGlyphGap, align 4, !dbg !3547
  %66 = add nsw i32 %65, %64, !dbg !3548
  %67 = add i32 %66, %61, !dbg !3549
    #dbg_value(i32 %67, !3472, !DIExpression(), !3477)
  br label %136, !dbg !3550

68:                                               ; preds = %2
  %69 = getelementptr inbounds nuw i8, ptr %0, i64 14, !dbg !3551
  %70 = load i16, ptr %69, align 2, !dbg !3551
  %71 = sext i16 %70 to i32, !dbg !3552
    #dbg_value(i32 %71, !1152, !DIExpression(), !3553)
    #dbg_value(i32 1, !1155, !DIExpression(), !3553)
    #dbg_value(i32 1, !1156, !DIExpression(), !3553)
  %72 = icmp sgt i16 %70, 1, !dbg !3555
  br i1 %72, label %73, label %86, !dbg !3556

73:                                               ; preds = %68
  %74 = add nsw i32 %71, -1, !dbg !3557
  %75 = add nsw i32 %71, -2, !dbg !3557
  %76 = and i32 %74, 7, !dbg !3557
  %77 = icmp ult i32 %75, 7, !dbg !3557
  br i1 %77, label %90, label %78, !dbg !3557

78:                                               ; preds = %73
  %79 = and i32 %74, -8, !dbg !3557
  br label %80, !dbg !3557

80:                                               ; preds = %80, %78
  %81 = phi i32 [ 1, %78 ], [ %83, %80 ]
  %82 = phi i32 [ 0, %78 ], [ %84, %80 ]
    #dbg_value(i32 poison, !1156, !DIExpression(), !3553)
    #dbg_value(i32 %81, !1155, !DIExpression(), !3553)
    #dbg_value(i32 %81, !1155, !DIExpression(DW_OP_constu, 10, DW_OP_mul, DW_OP_stack_value), !3553)
    #dbg_value(i32 poison, !1156, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3553)
    #dbg_value(i32 %81, !1155, !DIExpression(DW_OP_constu, 100, DW_OP_mul, DW_OP_stack_value), !3553)
    #dbg_value(i32 poison, !1156, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !3553)
    #dbg_value(i32 %81, !1155, !DIExpression(DW_OP_constu, 1000, DW_OP_mul, DW_OP_stack_value), !3553)
    #dbg_value(i32 poison, !1156, !DIExpression(DW_OP_plus_uconst, 3, DW_OP_stack_value), !3553)
    #dbg_value(i32 %81, !1155, !DIExpression(DW_OP_constu, 10000, DW_OP_mul, DW_OP_stack_value), !3553)
    #dbg_value(i32 poison, !1156, !DIExpression(DW_OP_plus_uconst, 4, DW_OP_stack_value), !3553)
    #dbg_value(i32 %81, !1155, !DIExpression(DW_OP_constu, 100000, DW_OP_mul, DW_OP_stack_value), !3553)
    #dbg_value(i32 poison, !1156, !DIExpression(DW_OP_plus_uconst, 5, DW_OP_stack_value), !3553)
    #dbg_value(i32 %81, !1155, !DIExpression(DW_OP_constu, 1000000, DW_OP_mul, DW_OP_stack_value), !3553)
    #dbg_value(i32 poison, !1156, !DIExpression(DW_OP_plus_uconst, 6, DW_OP_stack_value), !3553)
    #dbg_value(i32 %81, !1155, !DIExpression(DW_OP_constu, 10000000, DW_OP_mul, DW_OP_stack_value), !3553)
    #dbg_value(i32 poison, !1156, !DIExpression(DW_OP_plus_uconst, 7, DW_OP_stack_value), !3553)
  %83 = mul nuw nsw i32 %81, 100000000, !dbg !3558
    #dbg_value(i32 %83, !1155, !DIExpression(), !3553)
    #dbg_value(i32 poison, !1156, !DIExpression(DW_OP_plus_uconst, 8, DW_OP_stack_value), !3553)
  %84 = add i32 %82, 8, !dbg !3559
  %85 = icmp eq i32 %84, %79, !dbg !3559
  br i1 %85, label %88, label %80, !dbg !3559, !llvm.loop !3560

86:                                               ; preds = %68
    #dbg_value(i32 1, !3475, !DIExpression(), !3477)
    #dbg_value(i32 0, !3476, !DIExpression(), !3477)
    #dbg_value(i32 0, !3472, !DIExpression(), !3477)
  %87 = icmp eq i16 %70, 1, !dbg !3562
  br i1 %87, label %99, label %136, !dbg !3564

88:                                               ; preds = %80
  %89 = icmp eq i32 %76, 0, !dbg !3557
  br i1 %89, label %99, label %90, !dbg !3557

90:                                               ; preds = %88, %73
  %91 = phi i32 [ 1, %73 ], [ %83, %88 ]
  %92 = icmp ne i32 %76, 0, !dbg !3565
  tail call void @llvm.assume(i1 %92), !dbg !3565
  br label %93, !dbg !3565

93:                                               ; preds = %93, %90
  %94 = phi i32 [ %96, %93 ], [ %91, %90 ]
  %95 = phi i32 [ %97, %93 ], [ 0, %90 ]
    #dbg_value(i32 poison, !1156, !DIExpression(), !3553)
    #dbg_value(i32 %94, !1155, !DIExpression(), !3553)
  %96 = mul nuw nsw i32 %94, 10, !dbg !3566
    #dbg_value(i32 %96, !1155, !DIExpression(), !3553)
    #dbg_value(i32 poison, !1156, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3553)
  %97 = add i32 %95, 1, !dbg !3567
  %98 = icmp eq i32 %97, %76, !dbg !3567
  br i1 %98, label %99, label %93, !dbg !3567, !llvm.loop !3568

99:                                               ; preds = %88, %93, %86
  %100 = phi i32 [ 1, %86 ], [ %83, %88 ], [ %96, %93 ]
  %101 = getelementptr inbounds nuw i8, ptr %0, i64 4
  %102 = load i32, ptr %101, align 4
  %103 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %104 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %105 = load i32, ptr @gFontGlyphGap, align 4
  br label %106, !dbg !3564

106:                                              ; preds = %99, %131
  %107 = phi i32 [ 0, %99 ], [ %134, %131 ]
  %108 = phi i32 [ %100, %99 ], [ %133, %131 ]
  %109 = phi i32 [ 0, %99 ], [ %132, %131 ]
    #dbg_value(i32 %107, !3476, !DIExpression(), !3477)
    #dbg_value(i32 %108, !3475, !DIExpression(), !3477)
    #dbg_value(i32 %109, !3472, !DIExpression(), !3477)
  %110 = sdiv i32 %102, %108, !dbg !3569
  %111 = srem i32 %110, 10, !dbg !3571
  %112 = trunc nsw i32 %111 to i16, !dbg !3572
  %113 = add nsw i16 %112, 48, !dbg !3572
    #dbg_value(ptr %0, !3494, !DIExpression(), !3573)
    #dbg_value(ptr poison, !3499, !DIExpression(), !3573)
    #dbg_value(i16 %113, !3500, !DIExpression(), !3573)
    #dbg_value(i32 0, !3501, !DIExpression(), !3573)
  %114 = tail call ptr @Font_FindGlyph(i16 noundef %113, ptr noundef null) #21, !dbg !3575
  %115 = addrspacecast ptr %114 to ptr addrspace(271), !dbg !3576
    #dbg_value(ptr addrspace(271) %115, !3502, !DIExpression(), !3573)
  %116 = icmp eq ptr addrspace(271) %115, null, !dbg !3577
  br i1 %116, label %131, label %117, !dbg !3578

117:                                              ; preds = %106
  %118 = getelementptr inbounds nuw i8, ptr addrspace(271) %115, i32 2, !dbg !3579
  %119 = load i16, ptr addrspace(271) %118, align 2, !dbg !3579
  %120 = lshr i16 %119, 10, !dbg !3580
  %121 = and i16 %120, 31, !dbg !3581
  %122 = uitofp nneg i16 %121 to float, !dbg !3582
  %123 = load float, ptr %103, align 4, !dbg !3583
  %124 = fmul float %123, %122, !dbg !3584
  %125 = fptosi float %124 to i32, !dbg !3585
  %126 = load i16, ptr %104, align 4, !dbg !3586
  %127 = zext i16 %126 to i32, !dbg !3587
  %128 = add i32 %109, %127, !dbg !3588
  %129 = add i32 %128, %105, !dbg !3589
  %130 = add i32 %129, %125, !dbg !3590
    #dbg_value(i32 %130, !3472, !DIExpression(), !3477)
  br label %131, !dbg !3591

131:                                              ; preds = %106, %117
  %132 = phi i32 [ %109, %106 ], [ %130, %117 ], !dbg !3477
    #dbg_value(i32 %132, !3472, !DIExpression(), !3477)
    #dbg_value(i32 poison, !3501, !DIExpression(), !3573)
  %133 = udiv i32 %108, 10, !dbg !3592
    #dbg_value(i32 %133, !3475, !DIExpression(), !3477)
  %134 = add nuw nsw i32 %107, 1, !dbg !3593
    #dbg_value(i32 %134, !3476, !DIExpression(), !3477)
  %135 = icmp eq i32 %134, %71, !dbg !3594
  br i1 %135, label %136, label %106, !dbg !3595, !llvm.loop !3596

136:                                              ; preds = %131, %23, %23, %23, %86, %52, %48, %44, %44, %44, %2
  %137 = phi i32 [ 0, %2 ], [ 0, %44 ], [ %12, %23 ], [ 0, %48 ], [ %67, %52 ], [ 0, %44 ], [ 0, %44 ], [ 0, %86 ], [ %12, %23 ], [ %12, %23 ], [ %132, %131 ], !dbg !3599
    #dbg_value(i32 %137, !3472, !DIExpression(), !3477)
  ret i32 %137, !dbg !3600
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @Font_MeasureChar(ptr noundef readonly captures(none) %0, ptr noundef captures(none) %1, i16 noundef %2) local_unnamed_addr #8 !dbg !3495 {
    #dbg_value(ptr %0, !3494, !DIExpression(), !3601)
    #dbg_value(ptr %1, !3499, !DIExpression(), !3601)
    #dbg_value(i16 %2, !3500, !DIExpression(), !3601)
    #dbg_value(i32 0, !3501, !DIExpression(), !3601)
  switch i16 %2, label %4 [
    i16 0, label %26
    i16 13, label %26
    i16 10, label %26
  ], !dbg !3602

4:                                                ; preds = %3
  %5 = tail call ptr @Font_FindGlyph(i16 noundef %2, ptr noundef null) #21, !dbg !3603
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !3604
    #dbg_value(ptr addrspace(271) %6, !3502, !DIExpression(), !3601)
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !3605
  br i1 %7, label %26, label %8, !dbg !3606

8:                                                ; preds = %4
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 2, !dbg !3607
  %10 = load i16, ptr addrspace(271) %9, align 2, !dbg !3607
  %11 = lshr i16 %10, 10, !dbg !3608
  %12 = and i16 %11, 31, !dbg !3609
  %13 = uitofp nneg i16 %12 to float, !dbg !3610
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !3611
  %15 = load float, ptr %14, align 4, !dbg !3611
  %16 = fmul float %15, %13, !dbg !3612
  %17 = fptosi float %16 to i32, !dbg !3613
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !3614
  %19 = load i16, ptr %18, align 4, !dbg !3614
  %20 = zext i16 %19 to i32, !dbg !3615
  %21 = load i32, ptr @gFontGlyphGap, align 4, !dbg !3616
  %22 = add nsw i32 %21, %20, !dbg !3617
  %23 = load i32, ptr %1, align 4, !dbg !3618
  %24 = add i32 %22, %23, !dbg !3619
  %25 = add i32 %24, %17, !dbg !3620
  store i32 %25, ptr %1, align 4, !dbg !3621
  br label %26, !dbg !3622

26:                                               ; preds = %3, %3, %3, %8, %4
  %27 = phi i32 [ 0, %4 ], [ 1, %3 ], [ 0, %8 ], [ 1, %3 ], [ 1, %3 ], !dbg !3601
    #dbg_value(i32 %27, !3501, !DIExpression(), !3601)
  ret i32 %27, !dbg !3623
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @Font_AdvanceChar(ptr noundef readonly captures(none) %0, ptr noundef captures(none) %1, ptr noundef captures(none) %2, i16 noundef %3) local_unnamed_addr #8 !dbg !3624 {
    #dbg_value(ptr %0, !3628, !DIExpression(), !3634)
    #dbg_value(ptr %1, !3629, !DIExpression(), !3634)
    #dbg_value(ptr %2, !3630, !DIExpression(), !3634)
    #dbg_value(i16 %3, !3631, !DIExpression(), !3634)
    #dbg_value(i32 0, !3632, !DIExpression(), !3634)
  switch i16 %3, label %22 [
    i16 0, label %44
    i16 13, label %5
    i16 10, label %5
  ], !dbg !3635

5:                                                ; preds = %4, %4
  %6 = load i32, ptr @gFontCursor, align 4, !dbg !3637
  store i32 %6, ptr %1, align 4, !dbg !3640
  %7 = load i32, ptr @gFontLineHeight, align 4, !dbg !3641
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 26, !dbg !3642
  %9 = load i16, ptr %8, align 2, !dbg !3642
  %10 = zext i16 %9 to i32, !dbg !3643
  %11 = add nsw i32 %7, %10, !dbg !3644
  %12 = sitofp i32 %11 to float, !dbg !3645
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !3646
  %14 = load float, ptr %13, align 4, !dbg !3646
  %15 = fmul float %14, %12, !dbg !3647
  %16 = fptosi float %15 to i32, !dbg !3648
  %17 = load i32, ptr %2, align 4, !dbg !3649
  %18 = add nsw i32 %17, %16, !dbg !3650
  store i32 %18, ptr %2, align 4, !dbg !3651
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !3652
  %20 = load i32, ptr %19, align 4, !dbg !3652
  %21 = and i32 %20, 1, !dbg !3654
  br label %44, !dbg !3655

22:                                               ; preds = %4
  %23 = tail call ptr @Font_FindGlyph(i16 noundef %3, ptr noundef null) #21, !dbg !3656
  %24 = addrspacecast ptr %23 to ptr addrspace(271), !dbg !3658
    #dbg_value(ptr addrspace(271) %24, !3633, !DIExpression(), !3634)
  %25 = icmp eq ptr addrspace(271) %24, null, !dbg !3659
  br i1 %25, label %44, label %26, !dbg !3661

26:                                               ; preds = %22
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 2, !dbg !3662
  %28 = load i16, ptr addrspace(271) %27, align 2, !dbg !3662
  %29 = lshr i16 %28, 10, !dbg !3664
  %30 = and i16 %29, 31, !dbg !3665
  %31 = uitofp nneg i16 %30 to float, !dbg !3666
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !3667
  %33 = load float, ptr %32, align 4, !dbg !3667
  %34 = fmul float %33, %31, !dbg !3668
  %35 = fptosi float %34 to i32, !dbg !3669
  %36 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !3670
  %37 = load i16, ptr %36, align 4, !dbg !3670
  %38 = zext i16 %37 to i32, !dbg !3671
  %39 = load i32, ptr @gFontGlyphGap, align 4, !dbg !3672
  %40 = add nsw i32 %39, %38, !dbg !3673
  %41 = load i32, ptr %1, align 4, !dbg !3674
  %42 = add i32 %40, %41, !dbg !3675
  %43 = add i32 %42, %35, !dbg !3676
  store i32 %43, ptr %1, align 4, !dbg !3677
  br label %44, !dbg !3678

44:                                               ; preds = %4, %5, %26, %22
  %45 = phi i32 [ 0, %22 ], [ 1, %4 ], [ %21, %5 ], [ 0, %26 ], !dbg !3634
    #dbg_value(i32 %45, !3632, !DIExpression(), !3634)
  ret i32 %45, !dbg !3679
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @Font_SearchGlyph(ptr noundef readonly captures(none) %0, i16 noundef %1) local_unnamed_addr #14 !dbg !1350 {
    #dbg_value(ptr %0, !1349, !DIExpression(), !3680)
    #dbg_value(i16 %1, !1354, !DIExpression(), !3680)
    #dbg_value(i32 0, !1355, !DIExpression(), !3680)
  %3 = load ptr addrspace(271), ptr %0, align 4, !dbg !3681
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 24, !dbg !3682
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !3682
    #dbg_value(ptr addrspace(271) poison, !1357, !DIExpression(), !3680)
    #dbg_value(i32 %5, !1356, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !3680)
  %6 = icmp slt i32 %5, 1, !dbg !3683
  br i1 %6, label %35, label %7, !dbg !3684

7:                                                ; preds = %2
  %8 = add nsw i32 %5, -1, !dbg !3685
    #dbg_value(i32 %8, !1356, !DIExpression(), !3680)
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 20, !dbg !3686
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !3687
    #dbg_value(ptr addrspace(271) %10, !1357, !DIExpression(), !3680)
  %11 = ptrtoint ptr addrspace(271) %10 to i32
  br label %12, !dbg !3684

12:                                               ; preds = %7, %31
  %13 = phi i32 [ 0, %7 ], [ %33, %31 ]
  %14 = phi i32 [ %8, %7 ], [ %32, %31 ]
    #dbg_value(i32 %13, !1355, !DIExpression(), !3680)
    #dbg_value(i32 %14, !1356, !DIExpression(), !3680)
  %15 = sub nsw i32 %14, %13, !dbg !3688
  %16 = lshr i32 %15, 1, !dbg !3689
  %17 = add nuw nsw i32 %16, %13, !dbg !3690
    #dbg_value(i32 %17, !1359, !DIExpression(), !3680)
  %18 = mul i32 %17, 6, !dbg !3691
  %19 = add i32 %18, %11, !dbg !3692
  %20 = inttoptr i32 %19 to ptr addrspace(271), !dbg !3693
    #dbg_value(ptr addrspace(271) %20, !1358, !DIExpression(), !3680)
  %21 = load i16, ptr addrspace(271) %20, align 2, !dbg !3694
  %22 = icmp ult i16 %21, %1, !dbg !3695
  br i1 %22, label %23, label %25, !dbg !3696

23:                                               ; preds = %12
  %24 = add nuw nsw i32 %17, 1, !dbg !3697
    #dbg_value(i32 %24, !1355, !DIExpression(), !3680)
  br label %31, !dbg !3698

25:                                               ; preds = %12
  %26 = icmp ult i16 %1, %21, !dbg !3699
  br i1 %26, label %27, label %29, !dbg !3700

27:                                               ; preds = %25
  %28 = add nsw i32 %17, -1, !dbg !3701
    #dbg_value(i32 %28, !1356, !DIExpression(), !3680)
  br label %31, !dbg !3702

29:                                               ; preds = %25
  %30 = addrspacecast ptr addrspace(271) %20 to ptr, !dbg !3703
  br label %35, !dbg !3704

31:                                               ; preds = %27, %23
  %32 = phi i32 [ %14, %23 ], [ %28, %27 ], !dbg !3680
  %33 = phi i32 [ %24, %23 ], [ %13, %27 ], !dbg !3680
    #dbg_value(i32 %33, !1355, !DIExpression(), !3680)
    #dbg_value(i32 %32, !1356, !DIExpression(), !3680)
  %34 = icmp sgt i32 %33, %32, !dbg !3705
  br i1 %34, label %35, label %12, !dbg !3706, !llvm.loop !3707

35:                                               ; preds = %31, %2, %29
  %36 = phi ptr [ %30, %29 ], [ null, %2 ], [ null, %31 ], !dbg !3680
  ret ptr %36, !dbg !3710
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @Font_AllocCmd() local_unnamed_addr #9 !dbg !1681 {
  %1 = load ptr addrspace(271), ptr @gFontCmds, align 4, !dbg !3711
  %2 = load i32, ptr @gFontCmdCount, align 4, !dbg !3712
  %3 = add nsw i32 %2, 1, !dbg !3713
  store i32 %3, ptr @gFontCmdCount, align 4, !dbg !3714
  %4 = getelementptr inbounds %struct.FontCmd, ptr addrspace(271) %1, i32 %2, !dbg !3715
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !3716
  ret ptr %5, !dbg !3717
}

; Function Attrs: noimplicitfloat
declare !dbg !3718 dso_local void @PortA11y_FontText(i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #18

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write)
declare void @llvm.assume(i1 noundef) #19

attributes #0 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #6 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #7 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #8 = { nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #9 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #10 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #11 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #12 = { nofree noimplicitfloat norecurse nosync nounwind memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #13 = { nofree noimplicitfloat norecurse nosync nounwind memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #14 = { nofree noimplicitfloat norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #15 = { nofree noimplicitfloat norecurse nosync nounwind memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #16 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #17 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #18 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #19 = { nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write) }
attributes #20 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #21 = { nobuiltin noimplicitfloat "no-builtins" }
attributes #22 = { nounwind }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!119, !120, !121, !122, !123, !124, !125}
!llvm.ident = !{!126}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !2, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/src/battle/col_c.c", directory: "/src")
!2 = !{!3, !6, !9, !54, !57, !62, !26, !63, !65, !66, !107, !108, !44, !85, !21, !111, !116}
!3 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !4, line: 20, baseType: !5)
!4 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!5 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 32)
!7 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !4, line: 16, baseType: !8)
!8 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!9 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !10, size: 32)
!10 = !DIDerivedType(tag: DW_TAG_typedef, name: "FontData", file: !11, line: 62, baseType: !12)
!11 = !DIFile(filename: "include/battle/col_c.h", directory: "/src")
!12 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "FontData", file: !11, line: 54, size: 288, elements: !13)
!13 = !{!14, !20, !42, !43, !51, !52, !53}
!14 = !DIDerivedType(tag: DW_TAG_member, name: "unk00", scope: !12, file: !11, line: 55, baseType: !15, size: 96)
!15 = !DICompositeType(tag: DW_TAG_array_type, baseType: !16, size: 96, elements: !18)
!16 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !4, line: 14, baseType: !17)
!17 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!18 = !{!19}
!19 = !DISubrange(count: 12)
!20 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !12, file: !11, line: 56, baseType: !21, size: 32, offset: 96)
!21 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !22, size: 32)
!22 = !DIDerivedType(tag: DW_TAG_typedef, name: "FontTex", file: !11, line: 51, baseType: !23)
!23 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "FontTex", file: !11, line: 41, size: 512, elements: !24)
!24 = !{!25, !28, !29, !33, !34, !35, !39, !40, !41}
!25 = !DIDerivedType(tag: DW_TAG_member, name: "pixels", scope: !23, file: !11, line: 42, baseType: !26, size: 32)
!26 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !4, line: 17, baseType: !27)
!27 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!28 = !DIDerivedType(tag: DW_TAG_member, name: "clut", scope: !23, file: !11, line: 43, baseType: !26, size: 32, offset: 32)
!29 = !DIDerivedType(tag: DW_TAG_member, name: "unk08", scope: !23, file: !11, line: 44, baseType: !30, size: 192, offset: 64)
!30 = !DICompositeType(tag: DW_TAG_array_type, baseType: !16, size: 192, elements: !31)
!31 = !{!32}
!32 = !DISubrange(count: 24)
!33 = !DIDerivedType(tag: DW_TAG_member, name: "tbp", scope: !23, file: !11, line: 45, baseType: !26, size: 32, offset: 256)
!34 = !DIDerivedType(tag: DW_TAG_member, name: "cbp", scope: !23, file: !11, line: 46, baseType: !26, size: 32, offset: 288)
!35 = !DIDerivedType(tag: DW_TAG_member, name: "unk28", scope: !23, file: !11, line: 47, baseType: !36, size: 64, offset: 320)
!36 = !DICompositeType(tag: DW_TAG_array_type, baseType: !16, size: 64, elements: !37)
!37 = !{!38}
!38 = !DISubrange(count: 8)
!39 = !DIDerivedType(tag: DW_TAG_member, name: "tex0", scope: !23, file: !11, line: 48, baseType: !3, size: 64, offset: 384)
!40 = !DIDerivedType(tag: DW_TAG_member, name: "pixelsPtr", scope: !23, file: !11, line: 49, baseType: !26, size: 32, offset: 448)
!41 = !DIDerivedType(tag: DW_TAG_member, name: "clutPtr", scope: !23, file: !11, line: 50, baseType: !26, size: 32, offset: 480)
!42 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !12, file: !11, line: 57, baseType: !26, size: 32, offset: 128)
!43 = !DIDerivedType(tag: DW_TAG_member, name: "glyphs", scope: !12, file: !11, line: 58, baseType: !44, size: 32, offset: 160)
!44 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !45, size: 32)
!45 = !DIDerivedType(tag: DW_TAG_typedef, name: "FontGlyph", file: !11, line: 38, baseType: !46)
!46 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "FontGlyph", file: !11, line: 34, size: 48, elements: !47)
!47 = !{!48, !49, !50}
!48 = !DIDerivedType(tag: DW_TAG_member, name: "code", scope: !46, file: !11, line: 35, baseType: !7, size: 16)
!49 = !DIDerivedType(tag: DW_TAG_member, name: "u", scope: !46, file: !11, line: 36, baseType: !7, size: 16, offset: 16)
!50 = !DIDerivedType(tag: DW_TAG_member, name: "v", scope: !46, file: !11, line: 37, baseType: !7, size: 16, offset: 32)
!51 = !DIDerivedType(tag: DW_TAG_member, name: "glyphCount", scope: !12, file: !11, line: 59, baseType: !26, size: 32, offset: 192)
!52 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C", scope: !12, file: !11, line: 60, baseType: !26, size: 32, offset: 224)
!53 = !DIDerivedType(tag: DW_TAG_member, name: "lineHeight", scope: !12, file: !11, line: 61, baseType: !26, size: 32, offset: 256)
!54 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !55, size: 32)
!55 = !DISubroutineType(types: !56)
!56 = !{!26, !26}
!57 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !58, size: 32)
!58 = !DISubroutineType(types: !59)
!59 = !{null, !60}
!60 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !61, size: 64)
!61 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3, size: 32)
!62 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !16, size: 32)
!63 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !4, line: 21, baseType: !64)
!64 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!65 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!66 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !67, size: 32)
!67 = !DISubroutineType(types: !68)
!68 = !{null, !60, !69, !69, !105, !105, !106, !26, !26}
!69 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !70, size: 64)
!70 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "FontCmd", file: !11, line: 115, size: 672, elements: !71)
!71 = !{!72, !73, !74, !77, !78, !79, !80, !81, !82, !83, !84, !87, !88, !89, !90, !91, !92, !93, !94, !95, !96, !97, !98, !99, !101, !103, !104}
!72 = !DIDerivedType(tag: DW_TAG_member, name: "kind", scope: !70, file: !11, line: 116, baseType: !26, size: 32)
!73 = !DIDerivedType(tag: DW_TAG_member, name: "arg", scope: !70, file: !11, line: 117, baseType: !26, size: 32, offset: 32)
!74 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !70, file: !11, line: 118, baseType: !75, size: 16, offset: 64)
!75 = !DIDerivedType(tag: DW_TAG_typedef, name: "s16", file: !4, line: 15, baseType: !76)
!76 = !DIBasicType(name: "short", size: 16, encoding: DW_ATE_signed)
!77 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !70, file: !11, line: 119, baseType: !75, size: 16, offset: 80)
!78 = !DIDerivedType(tag: DW_TAG_member, name: "homeX", scope: !70, file: !11, line: 120, baseType: !75, size: 16, offset: 96)
!79 = !DIDerivedType(tag: DW_TAG_member, name: "digits", scope: !70, file: !11, line: 121, baseType: !75, size: 16, offset: 112)
!80 = !DIDerivedType(tag: DW_TAG_member, name: "scaleX", scope: !70, file: !11, line: 122, baseType: !63, size: 32, offset: 128)
!81 = !DIDerivedType(tag: DW_TAG_member, name: "scaleY", scope: !70, file: !11, line: 123, baseType: !63, size: 32, offset: 160)
!82 = !DIDerivedType(tag: DW_TAG_member, name: "spacingX", scope: !70, file: !11, line: 124, baseType: !7, size: 16, offset: 192)
!83 = !DIDerivedType(tag: DW_TAG_member, name: "spacingY", scope: !70, file: !11, line: 125, baseType: !7, size: 16, offset: 208)
!84 = !DIDerivedType(tag: DW_TAG_member, name: "color", scope: !70, file: !11, line: 126, baseType: !85, size: 32, offset: 224)
!85 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !4, line: 18, baseType: !86)
!86 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!87 = !DIDerivedType(tag: DW_TAG_member, name: "color2", scope: !70, file: !11, line: 127, baseType: !85, size: 32, offset: 256)
!88 = !DIDerivedType(tag: DW_TAG_member, name: "shadowMode", scope: !70, file: !11, line: 128, baseType: !85, size: 32, offset: 288)
!89 = !DIDerivedType(tag: DW_TAG_member, name: "shadowColor", scope: !70, file: !11, line: 129, baseType: !85, size: 32, offset: 320)
!90 = !DIDerivedType(tag: DW_TAG_member, name: "shadowDx", scope: !70, file: !11, line: 130, baseType: !7, size: 16, offset: 352)
!91 = !DIDerivedType(tag: DW_TAG_member, name: "shadowDy", scope: !70, file: !11, line: 131, baseType: !7, size: 16, offset: 368)
!92 = !DIDerivedType(tag: DW_TAG_member, name: "clipX0", scope: !70, file: !11, line: 132, baseType: !7, size: 16, offset: 384)
!93 = !DIDerivedType(tag: DW_TAG_member, name: "clipY0", scope: !70, file: !11, line: 133, baseType: !7, size: 16, offset: 400)
!94 = !DIDerivedType(tag: DW_TAG_member, name: "clipX1", scope: !70, file: !11, line: 134, baseType: !7, size: 16, offset: 416)
!95 = !DIDerivedType(tag: DW_TAG_member, name: "clipY1", scope: !70, file: !11, line: 135, baseType: !7, size: 16, offset: 432)
!96 = !DIDerivedType(tag: DW_TAG_member, name: "userFlags", scope: !70, file: !11, line: 136, baseType: !26, size: 32, offset: 448)
!97 = !DIDerivedType(tag: DW_TAG_member, name: "align", scope: !70, file: !11, line: 137, baseType: !85, size: 32, offset: 480)
!98 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !70, file: !11, line: 138, baseType: !26, size: 32, offset: 512)
!99 = !DIDerivedType(tag: DW_TAG_member, name: "begin", scope: !70, file: !11, line: 139, baseType: !100, size: 32, offset: 544)
!100 = !DIDerivedType(tag: DW_TAG_typedef, name: "FontBeginFn", file: !11, line: 84, baseType: !54)
!101 = !DIDerivedType(tag: DW_TAG_member, name: "tag", scope: !70, file: !11, line: 140, baseType: !102, size: 32, offset: 576)
!102 = !DIDerivedType(tag: DW_TAG_typedef, name: "FontTagFn", file: !11, line: 86, baseType: !66)
!103 = !DIDerivedType(tag: DW_TAG_member, name: "vramBase", scope: !70, file: !11, line: 141, baseType: !26, size: 32, offset: 608)
!104 = !DIDerivedType(tag: DW_TAG_member, name: "tagArg", scope: !70, file: !11, line: 142, baseType: !65, size: 32, offset: 640)
!105 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !26, size: 64)
!106 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !6, size: 64)
!107 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !6, size: 32)
!108 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !109, size: 32)
!109 = !DIDerivedType(tag: DW_TAG_typedef, name: "s8", file: !4, line: 13, baseType: !110)
!110 = !DIBasicType(name: "signed char", size: 8, encoding: DW_ATE_signed_char)
!111 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !112, size: 32)
!112 = !DISubroutineType(types: !113)
!113 = !{!26, !114, !26, !26, !26, !26}
!114 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !115, size: 64)
!115 = !DIDerivedType(tag: DW_TAG_typedef, name: "FontCmd", file: !11, line: 143, baseType: !70)
!116 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !117, size: 32)
!117 = !DISubroutineType(types: !118)
!118 = !{null, !60, !26, !26, !26, !26, !26, !26, !26, !26, !85, !3}
!119 = !{i32 7, !"Dwarf Version", i32 4}
!120 = !{i32 2, !"Debug Info Version", i32 3}
!121 = !{i32 1, !"wchar_size", i32 2}
!122 = !{i32 8, !"PIC Level", i32 2}
!123 = !{i32 7, !"uwtable", i32 2}
!124 = !{i32 1, !"MaxTLSAlign", i32 65536}
!125 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!126 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!127 = distinct !DISubprogram(name: "Font_IsInGsRange", scope: !128, file: !128, line: 18, type: !129, scopeLine: 18, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !131, keyInstructions: true)
!128 = !DIFile(filename: "src/battle/col_c.c", directory: "/src")
!129 = !DISubroutineType(types: !130)
!130 = !{!26, !26, !26, !26, !26}
!131 = !{!132, !133, !134, !135}
!132 = !DILocalVariable(name: "x0", arg: 1, scope: !127, file: !128, line: 18, type: !26)
!133 = !DILocalVariable(name: "y0", arg: 2, scope: !127, file: !128, line: 18, type: !26)
!134 = !DILocalVariable(name: "x1", arg: 3, scope: !127, file: !128, line: 18, type: !26)
!135 = !DILocalVariable(name: "y1", arg: 4, scope: !127, file: !128, line: 18, type: !26)
!136 = !DILocation(line: 0, scope: !127)
!137 = !DILocation(line: 19, column: 15, scope: !127, atomGroup: 2, atomRank: 2)
!138 = !DILocation(line: 19, column: 19, scope: !127, atomGroup: 2, atomRank: 1)
!139 = !DILocation(line: 19, column: 5, scope: !127, atomGroup: 1, atomRank: 1)
!140 = distinct !DISubprogram(name: "Font_IsInClip", scope: !128, file: !128, line: 23, type: !141, scopeLine: 23, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !156, keyInstructions: true)
!141 = !DISubroutineType(types: !142)
!142 = !{!26, !143, !26, !26, !26, !26}
!143 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !144, size: 64)
!144 = !DIDerivedType(tag: DW_TAG_typedef, name: "CbFontClip", file: !145, line: 116, baseType: !146)
!145 = !DIFile(filename: "include/battle/col_b.h", directory: "/src")
!146 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "CbFontClip", file: !145, line: 110, size: 448, elements: !147)
!147 = !{!148, !152, !153, !154, !155}
!148 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !146, file: !145, line: 111, baseType: !149, size: 384)
!149 = !DICompositeType(tag: DW_TAG_array_type, baseType: !16, size: 384, elements: !150)
!150 = !{!151}
!151 = !DISubrange(count: 48)
!152 = !DIDerivedType(tag: DW_TAG_member, name: "x0", scope: !146, file: !145, line: 112, baseType: !7, size: 16, offset: 384)
!153 = !DIDerivedType(tag: DW_TAG_member, name: "y0", scope: !146, file: !145, line: 113, baseType: !7, size: 16, offset: 400)
!154 = !DIDerivedType(tag: DW_TAG_member, name: "x1", scope: !146, file: !145, line: 114, baseType: !7, size: 16, offset: 416)
!155 = !DIDerivedType(tag: DW_TAG_member, name: "y1", scope: !146, file: !145, line: 115, baseType: !7, size: 16, offset: 432)
!156 = !{!157, !158, !159, !160, !161}
!157 = !DILocalVariable(name: "clip", arg: 1, scope: !140, file: !128, line: 23, type: !143)
!158 = !DILocalVariable(name: "x0", arg: 2, scope: !140, file: !128, line: 23, type: !26)
!159 = !DILocalVariable(name: "y0", arg: 3, scope: !140, file: !128, line: 23, type: !26)
!160 = !DILocalVariable(name: "x1", arg: 4, scope: !140, file: !128, line: 23, type: !26)
!161 = !DILocalVariable(name: "y1", arg: 5, scope: !140, file: !128, line: 23, type: !26)
!162 = !DILocation(line: 0, scope: !140)
!163 = !DILocation(line: 24, column: 18, scope: !140)
!164 = !DILocation(line: 24, column: 12, scope: !140)
!165 = !DILocation(line: 24, column: 21, scope: !140, atomGroup: 2, atomRank: 2)
!166 = !DILocation(line: 24, column: 26, scope: !140, atomGroup: 2, atomRank: 1)
!167 = !DILocation(line: 24, column: 40, scope: !140)
!168 = !DILocation(line: 24, column: 34, scope: !140)
!169 = !DILocation(line: 24, column: 32, scope: !140, atomGroup: 3, atomRank: 2)
!170 = !DILocation(line: 24, column: 43, scope: !140, atomGroup: 3, atomRank: 1)
!171 = !DILocation(line: 24, column: 52, scope: !140)
!172 = !DILocation(line: 24, column: 46, scope: !140)
!173 = !DILocation(line: 24, column: 55, scope: !140, atomGroup: 4, atomRank: 2)
!174 = !DILocation(line: 24, column: 60, scope: !140, atomGroup: 4, atomRank: 1)
!175 = !DILocation(line: 24, column: 74, scope: !140)
!176 = !DILocation(line: 24, column: 68, scope: !140)
!177 = !DILocation(line: 24, column: 66, scope: !140)
!178 = !DILocation(line: 24, column: 60, scope: !140, atomGroup: 1, atomRank: 2)
!179 = !DILocation(line: 24, column: 5, scope: !140, atomGroup: 1, atomRank: 1)
!180 = distinct !DISubprogram(name: "Font_BeginPacket", scope: !128, file: !128, line: 29, type: !181, scopeLine: 29, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !188, keyInstructions: true)
!181 = !DISubroutineType(types: !182)
!182 = !{null, !183}
!183 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !184, size: 64)
!184 = !DIDerivedType(tag: DW_TAG_typedef, name: "CbFontOut", file: !145, line: 107, baseType: !185)
!185 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "CbFontOut", file: !145, line: 105, size: 32, elements: !186)
!186 = !{!187}
!187 = !DIDerivedType(tag: DW_TAG_member, name: "p", scope: !185, file: !145, line: 106, baseType: !61, size: 32)
!188 = !{!189}
!189 = !DILocalVariable(name: "out", arg: 1, scope: !180, file: !128, line: 29, type: !183)
!190 = !DILocation(line: 0, scope: !180)
!191 = !DILocation(line: 30, column: 14, scope: !180, atomGroup: 1, atomRank: 3)
!192 = !DILocation(line: 30, column: 14, scope: !180, atomGroup: 1, atomRank: 2)
!193 = !DILocation(line: 30, column: 12, scope: !180, atomGroup: 1, atomRank: 1)
!194 = !DILocation(line: 31, column: 5, scope: !180)
!195 = !DILocation(line: 32, column: 10, scope: !180)
!196 = !DILocation(line: 32, column: 15, scope: !180, atomGroup: 2, atomRank: 1)
!197 = !DILocation(line: 33, column: 10, scope: !180)
!198 = !DILocation(line: 33, column: 5, scope: !180)
!199 = !DILocation(line: 33, column: 15, scope: !180, atomGroup: 3, atomRank: 1)
!200 = !DILocation(line: 34, column: 12, scope: !180)
!201 = !DILocation(line: 34, column: 12, scope: !180, atomGroup: 4, atomRank: 2)
!202 = !DILocation(line: 34, column: 12, scope: !180, atomGroup: 4, atomRank: 1)
!203 = !DILocation(line: 35, column: 15, scope: !180, atomGroup: 5, atomRank: 1)
!204 = !DILocation(line: 36, column: 10, scope: !180)
!205 = !DILocation(line: 36, column: 5, scope: !180)
!206 = !DILocation(line: 36, column: 15, scope: !180, atomGroup: 6, atomRank: 1)
!207 = !DILocation(line: 37, column: 12, scope: !180)
!208 = !DILocation(line: 37, column: 12, scope: !180, atomGroup: 7, atomRank: 2)
!209 = !DILocation(line: 37, column: 12, scope: !180, atomGroup: 7, atomRank: 1)
!210 = !DILocation(line: 38, column: 15, scope: !180, atomGroup: 8, atomRank: 1)
!211 = !DILocation(line: 39, column: 10, scope: !180)
!212 = !DILocation(line: 39, column: 5, scope: !180)
!213 = !DILocation(line: 39, column: 15, scope: !180, atomGroup: 9, atomRank: 1)
!214 = !DILocation(line: 40, column: 12, scope: !180)
!215 = !DILocation(line: 40, column: 12, scope: !180, atomGroup: 10, atomRank: 2)
!216 = !DILocation(line: 40, column: 12, scope: !180, atomGroup: 10, atomRank: 1)
!217 = !DILocation(line: 41, column: 15, scope: !180, atomGroup: 11, atomRank: 1)
!218 = !DILocation(line: 42, column: 10, scope: !180)
!219 = !DILocation(line: 42, column: 5, scope: !180)
!220 = !DILocation(line: 42, column: 15, scope: !180, atomGroup: 12, atomRank: 1)
!221 = !DILocation(line: 43, column: 12, scope: !180)
!222 = !DILocation(line: 43, column: 12, scope: !180, atomGroup: 13, atomRank: 2)
!223 = !DILocation(line: 43, column: 12, scope: !180, atomGroup: 13, atomRank: 1)
!224 = !DILocation(line: 44, column: 15, scope: !180, atomGroup: 14, atomRank: 1)
!225 = !DILocation(line: 45, column: 10, scope: !180)
!226 = !DILocation(line: 45, column: 5, scope: !180)
!227 = !DILocation(line: 45, column: 15, scope: !180, atomGroup: 15, atomRank: 1)
!228 = !DILocation(line: 46, column: 12, scope: !180)
!229 = !DILocation(line: 46, column: 12, scope: !180, atomGroup: 16, atomRank: 2)
!230 = !DILocation(line: 46, column: 12, scope: !180, atomGroup: 16, atomRank: 1)
!231 = !DILocation(line: 47, column: 15, scope: !180, atomGroup: 17, atomRank: 1)
!232 = !DILocation(line: 48, column: 10, scope: !180)
!233 = !DILocation(line: 48, column: 5, scope: !180)
!234 = !DILocation(line: 48, column: 15, scope: !180, atomGroup: 18, atomRank: 1)
!235 = !DILocation(line: 49, column: 12, scope: !180)
!236 = !DILocation(line: 49, column: 12, scope: !180, atomGroup: 19, atomRank: 2)
!237 = !DILocation(line: 49, column: 12, scope: !180, atomGroup: 19, atomRank: 1)
!238 = !DILocation(line: 50, column: 1, scope: !180, atomGroup: 20, atomRank: 1)
!239 = !DISubprogram(name: "Dma_BeginDirect", scope: !128, file: !128, line: 13, type: !240, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!240 = !DISubroutineType(types: !241)
!241 = !{!242}
!242 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3, size: 64)
!243 = !DISubprogram(name: "Gfx_PutDefaultEnv", scope: !128, file: !128, line: 15, type: !181, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!244 = distinct !DISubprogram(name: "Font_EndPacket", scope: !128, file: !128, line: 53, type: !181, scopeLine: 53, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !245, keyInstructions: true)
!245 = !{!246}
!246 = !DILocalVariable(name: "out", arg: 1, scope: !244, file: !128, line: 53, type: !183)
!247 = !DILocation(line: 0, scope: !244)
!248 = !DILocation(line: 54, column: 24, scope: !244)
!249 = !DILocation(line: 54, column: 19, scope: !244)
!250 = !DILocation(line: 54, column: 5, scope: !244)
!251 = !DILocation(line: 55, column: 1, scope: !244, atomGroup: 1, atomRank: 1)
!252 = !DISubprogram(name: "Dma_EndDirect", scope: !128, file: !128, line: 14, type: !253, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!253 = !DISubroutineType(types: !254)
!254 = !{null, !242}
!255 = distinct !DISubprogram(name: "Font_PutSprite", scope: !128, file: !128, line: 59, type: !256, scopeLine: 60, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !258, keyInstructions: true)
!256 = !DISubroutineType(types: !257)
!257 = !{null, !183, !26, !26, !26, !26, !26, !26, !26, !26, !85, !3}
!258 = !{!259, !260, !261, !262, !263, !264, !265, !266, !267, !268, !269}
!259 = !DILocalVariable(name: "out", arg: 1, scope: !255, file: !128, line: 59, type: !183)
!260 = !DILocalVariable(name: "x0", arg: 2, scope: !255, file: !128, line: 59, type: !26)
!261 = !DILocalVariable(name: "y0", arg: 3, scope: !255, file: !128, line: 59, type: !26)
!262 = !DILocalVariable(name: "x1", arg: 4, scope: !255, file: !128, line: 59, type: !26)
!263 = !DILocalVariable(name: "y1", arg: 5, scope: !255, file: !128, line: 59, type: !26)
!264 = !DILocalVariable(name: "u0", arg: 6, scope: !255, file: !128, line: 59, type: !26)
!265 = !DILocalVariable(name: "v0", arg: 7, scope: !255, file: !128, line: 59, type: !26)
!266 = !DILocalVariable(name: "u1", arg: 8, scope: !255, file: !128, line: 59, type: !26)
!267 = !DILocalVariable(name: "v1", arg: 9, scope: !255, file: !128, line: 59, type: !26)
!268 = !DILocalVariable(name: "rgba", arg: 10, scope: !255, file: !128, line: 59, type: !85)
!269 = !DILocalVariable(name: "tex0", arg: 11, scope: !255, file: !128, line: 60, type: !3)
!270 = !DILocation(line: 0, scope: !255)
!271 = !DILocation(line: 0, scope: !127, inlinedAt: !272)
!272 = distinct !DILocation(line: 65, column: 9, scope: !273)
!273 = distinct !DILexicalBlock(scope: !255, file: !128, line: 65, column: 9)
!274 = !DILocation(line: 19, column: 15, scope: !127, inlinedAt: !272, atomGroup: 2, atomRank: 2)
!275 = !DILocation(line: 19, column: 19, scope: !127, inlinedAt: !272, atomGroup: 2, atomRank: 1)
!276 = !DILocation(line: 65, column: 9, scope: !273, atomGroup: 5, atomRank: 2)
!277 = !DILocation(line: 65, column: 9, scope: !273, atomGroup: 5, atomRank: 1)
!278 = !DILocation(line: 64, column: 8, scope: !255, atomGroup: 4, atomRank: 2)
!279 = !DILocation(line: 63, column: 8, scope: !255, atomGroup: 3, atomRank: 2)
!280 = !DILocation(line: 62, column: 8, scope: !255, atomGroup: 2, atomRank: 2)
!281 = !DILocation(line: 61, column: 8, scope: !255, atomGroup: 1, atomRank: 2)
!282 = !DILocation(line: 66, column: 14, scope: !283)
!283 = distinct !DILexicalBlock(scope: !273, file: !128, line: 65, column: 43)
!284 = !DILocation(line: 66, column: 19, scope: !283, atomGroup: 6, atomRank: 1)
!285 = !DILocation(line: 67, column: 21, scope: !283)
!286 = !DILocation(line: 67, column: 31, scope: !283, atomGroup: 7, atomRank: 2)
!287 = !DILocation(line: 67, column: 14, scope: !283)
!288 = !DILocation(line: 67, column: 9, scope: !283)
!289 = !DILocation(line: 67, column: 19, scope: !283, atomGroup: 7, atomRank: 1)
!290 = !DILocation(line: 68, column: 16, scope: !283)
!291 = !DILocation(line: 68, column: 16, scope: !283, atomGroup: 8, atomRank: 2)
!292 = !DILocation(line: 68, column: 16, scope: !283, atomGroup: 8, atomRank: 1)
!293 = !DILocation(line: 69, column: 30, scope: !283)
!294 = !DILocation(line: 69, column: 35, scope: !283)
!295 = !DILocation(line: 69, column: 21, scope: !283)
!296 = !DILocation(line: 69, column: 52, scope: !283)
!297 = !DILocation(line: 69, column: 57, scope: !283)
!298 = !DILocation(line: 69, column: 43, scope: !283)
!299 = !DILocation(line: 69, column: 62, scope: !283)
!300 = !DILocation(line: 69, column: 40, scope: !283, atomGroup: 9, atomRank: 2)
!301 = !DILocation(line: 69, column: 19, scope: !283, atomGroup: 9, atomRank: 1)
!302 = !DILocation(line: 70, column: 22, scope: !283)
!303 = !DILocation(line: 70, column: 30, scope: !283)
!304 = !DILocation(line: 70, column: 39, scope: !283)
!305 = !DILocation(line: 70, column: 47, scope: !283)
!306 = !DILocation(line: 70, column: 54, scope: !283, atomGroup: 10, atomRank: 2)
!307 = !DILocation(line: 70, column: 14, scope: !283)
!308 = !DILocation(line: 70, column: 9, scope: !283)
!309 = !DILocation(line: 70, column: 19, scope: !283, atomGroup: 10, atomRank: 1)
!310 = !DILocation(line: 71, column: 16, scope: !283)
!311 = !DILocation(line: 71, column: 16, scope: !283, atomGroup: 11, atomRank: 2)
!312 = !DILocation(line: 71, column: 16, scope: !283, atomGroup: 11, atomRank: 1)
!313 = !DILocation(line: 72, column: 30, scope: !283)
!314 = !DILocation(line: 72, column: 35, scope: !283)
!315 = !DILocation(line: 72, column: 21, scope: !283)
!316 = !DILocation(line: 72, column: 52, scope: !283)
!317 = !DILocation(line: 72, column: 57, scope: !283)
!318 = !DILocation(line: 72, column: 43, scope: !283)
!319 = !DILocation(line: 72, column: 62, scope: !283)
!320 = !DILocation(line: 72, column: 40, scope: !283, atomGroup: 12, atomRank: 2)
!321 = !DILocation(line: 72, column: 19, scope: !283, atomGroup: 12, atomRank: 1)
!322 = !DILocation(line: 73, column: 22, scope: !283)
!323 = !DILocation(line: 73, column: 30, scope: !283)
!324 = !DILocation(line: 73, column: 39, scope: !283)
!325 = !DILocation(line: 73, column: 47, scope: !283)
!326 = !DILocation(line: 73, column: 54, scope: !283, atomGroup: 13, atomRank: 2)
!327 = !DILocation(line: 73, column: 14, scope: !283)
!328 = !DILocation(line: 73, column: 9, scope: !283)
!329 = !DILocation(line: 73, column: 19, scope: !283, atomGroup: 13, atomRank: 1)
!330 = !DILocation(line: 74, column: 16, scope: !283)
!331 = !DILocation(line: 74, column: 16, scope: !283, atomGroup: 14, atomRank: 2)
!332 = !DILocation(line: 74, column: 16, scope: !283, atomGroup: 14, atomRank: 1)
!333 = !DILocation(line: 75, column: 5, scope: !283)
!334 = !DILocation(line: 76, column: 1, scope: !255, atomGroup: 15, atomRank: 1)
!335 = distinct !DISubprogram(name: "Font_PutScissor", scope: !128, file: !128, line: 156, type: !336, scopeLine: 156, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !338, keyInstructions: true)
!336 = !DISubroutineType(types: !337)
!337 = !{null, !60, !114}
!338 = !{!339, !340, !341, !342, !343, !344}
!339 = !DILocalVariable(name: "pkt", arg: 1, scope: !335, file: !128, line: 156, type: !60)
!340 = !DILocalVariable(name: "cmd", arg: 2, scope: !335, file: !128, line: 156, type: !114)
!341 = !DILocalVariable(name: "x0", scope: !335, file: !128, line: 157, type: !26)
!342 = !DILocalVariable(name: "y0", scope: !335, file: !128, line: 158, type: !26)
!343 = !DILocalVariable(name: "x1", scope: !335, file: !128, line: 159, type: !26)
!344 = !DILocalVariable(name: "y1", scope: !335, file: !128, line: 160, type: !26)
!345 = !DILocation(line: 0, scope: !335)
!346 = !DILocation(line: 157, column: 19, scope: !335)
!347 = !DILocation(line: 157, column: 19, scope: !335, atomGroup: 1, atomRank: 3)
!348 = !DILocation(line: 158, column: 19, scope: !335)
!349 = !DILocation(line: 158, column: 19, scope: !335, atomGroup: 2, atomRank: 3)
!350 = !DILocation(line: 159, column: 19, scope: !335)
!351 = !DILocation(line: 159, column: 14, scope: !335)
!352 = !DILocation(line: 160, column: 19, scope: !335)
!353 = !DILocation(line: 160, column: 14, scope: !335)
!354 = !DILocation(line: 162, column: 6, scope: !335)
!355 = !DILocation(line: 162, column: 15, scope: !335, atomGroup: 5, atomRank: 1)
!356 = !DILocation(line: 163, column: 6, scope: !335)
!357 = !DILocation(line: 163, column: 5, scope: !335)
!358 = !DILocation(line: 163, column: 15, scope: !335, atomGroup: 6, atomRank: 1)
!359 = !DILocation(line: 164, column: 10, scope: !335)
!360 = !DILocation(line: 164, column: 10, scope: !335, atomGroup: 7, atomRank: 2)
!361 = !DILocation(line: 164, column: 10, scope: !335, atomGroup: 7, atomRank: 1)
!362 = !DILocation(line: 165, column: 17, scope: !335)
!363 = !DILocation(line: 165, column: 36, scope: !335)
!364 = !DILocation(line: 165, column: 25, scope: !335)
!365 = !DILocation(line: 165, column: 46, scope: !335)
!366 = !DILocation(line: 165, column: 54, scope: !335)
!367 = !DILocation(line: 165, column: 43, scope: !335)
!368 = !DILocation(line: 165, column: 72, scope: !335)
!369 = !DILocation(line: 165, column: 61, scope: !335, atomGroup: 8, atomRank: 2)
!370 = !DILocation(line: 165, column: 15, scope: !335, atomGroup: 8, atomRank: 1)
!371 = !DILocation(line: 166, column: 6, scope: !335)
!372 = !DILocation(line: 166, column: 5, scope: !335)
!373 = !DILocation(line: 166, column: 15, scope: !335, atomGroup: 9, atomRank: 1)
!374 = !DILocation(line: 167, column: 10, scope: !335)
!375 = !DILocation(line: 167, column: 10, scope: !335, atomGroup: 10, atomRank: 2)
!376 = !DILocation(line: 167, column: 10, scope: !335, atomGroup: 10, atomRank: 1)
!377 = !DILocation(line: 168, column: 1, scope: !335, atomGroup: 11, atomRank: 1)
!378 = distinct !DISubprogram(name: "Font_OpenSpriteTag", scope: !128, file: !128, line: 171, type: !379, scopeLine: 171, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !381, keyInstructions: true)
!379 = !DISubroutineType(types: !380)
!380 = !{null, !60, !60}
!381 = !{!382, !383}
!382 = !DILocalVariable(name: "pkt", arg: 1, scope: !378, file: !128, line: 171, type: !60)
!383 = !DILocalVariable(name: "tag", arg: 2, scope: !378, file: !128, line: 171, type: !60)
!384 = !DILocation(line: 0, scope: !378)
!385 = !DILocation(line: 172, column: 12, scope: !378, atomGroup: 1, atomRank: 2)
!386 = !DILocation(line: 172, column: 10, scope: !378, atomGroup: 1, atomRank: 1)
!387 = !DILocation(line: 173, column: 15, scope: !378, atomGroup: 2, atomRank: 1)
!388 = !DILocation(line: 174, column: 6, scope: !378)
!389 = !DILocation(line: 174, column: 5, scope: !378)
!390 = !DILocation(line: 174, column: 15, scope: !378, atomGroup: 3, atomRank: 1)
!391 = !DILocation(line: 175, column: 10, scope: !378)
!392 = !DILocation(line: 175, column: 10, scope: !378, atomGroup: 4, atomRank: 2)
!393 = !DILocation(line: 175, column: 10, scope: !378, atomGroup: 4, atomRank: 1)
!394 = !DILocation(line: 176, column: 1, scope: !378, atomGroup: 5, atomRank: 1)
!395 = distinct !DISubprogram(name: "Font_CloseSpriteTag", scope: !128, file: !128, line: 179, type: !379, scopeLine: 179, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !396, keyInstructions: true)
!396 = !{!397, !398}
!397 = !DILocalVariable(name: "pkt", arg: 1, scope: !395, file: !128, line: 179, type: !60)
!398 = !DILocalVariable(name: "tag", arg: 2, scope: !395, file: !128, line: 179, type: !60)
!399 = !DILocation(line: 0, scope: !395)
!400 = !DILocation(line: 180, column: 38, scope: !395)
!401 = !DILocation(line: 180, column: 45, scope: !395)
!402 = !DILocation(line: 180, column: 43, scope: !395)
!403 = !DILocation(line: 180, column: 56, scope: !395, atomGroup: 1, atomRank: 3)
!404 = !DILocation(line: 180, column: 36, scope: !395, atomGroup: 1, atomRank: 2)
!405 = !DILocation(line: 180, column: 34, scope: !395, atomGroup: 1, atomRank: 1)
!406 = !DILocation(line: 181, column: 1, scope: !395, atomGroup: 2, atomRank: 1)
!407 = distinct !DISubprogram(name: "Font_MakeTex0", scope: !128, file: !128, line: 184, type: !408, scopeLine: 184, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !419, keyInstructions: true)
!408 = !DISubroutineType(types: !409)
!409 = !{!3, !410, !26}
!410 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !411, size: 64)
!411 = !DIDerivedType(tag: DW_TAG_typedef, name: "FontSlot", file: !11, line: 71, baseType: !412)
!412 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "FontSlot", file: !11, line: 65, size: 160, elements: !413)
!413 = !{!414, !415, !416, !417, !418}
!414 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !412, file: !11, line: 66, baseType: !9, size: 32)
!415 = !DIDerivedType(tag: DW_TAG_member, name: "tbp", scope: !412, file: !11, line: 67, baseType: !85, size: 32, offset: 32)
!416 = !DIDerivedType(tag: DW_TAG_member, name: "cbp", scope: !412, file: !11, line: 68, baseType: !26, size: 32, offset: 64)
!417 = !DIDerivedType(tag: DW_TAG_member, name: "unk0C", scope: !412, file: !11, line: 69, baseType: !26, size: 32, offset: 96)
!418 = !DIDerivedType(tag: DW_TAG_member, name: "lineHeight", scope: !412, file: !11, line: 70, baseType: !26, size: 32, offset: 128)
!419 = !{!420, !421, !422}
!420 = !DILocalVariable(name: "slot", arg: 1, scope: !407, file: !128, line: 184, type: !410)
!421 = !DILocalVariable(name: "clut", arg: 2, scope: !407, file: !128, line: 184, type: !26)
!422 = !DILocalVariable(name: "tex0", scope: !407, file: !128, line: 185, type: !3)
!423 = !DILocation(line: 0, scope: !407)
!424 = !DILocation(line: 185, column: 22, scope: !407)
!425 = !DILocation(line: 185, column: 28, scope: !407)
!426 = !DILocation(line: 185, column: 33, scope: !407)
!427 = !DILocation(line: 185, column: 33, scope: !407, atomGroup: 1, atomRank: 2)
!428 = !DILocation(line: 187, column: 25, scope: !407)
!429 = !DILocation(line: 187, column: 29, scope: !407)
!430 = !DILocation(line: 187, column: 13, scope: !407)
!431 = !DILocation(line: 187, column: 37, scope: !407)
!432 = !DILocation(line: 188, column: 19, scope: !407)
!433 = !DILocation(line: 188, column: 13, scope: !407)
!434 = !DILocation(line: 188, column: 10, scope: !407, atomGroup: 3, atomRank: 2)
!435 = !DILocation(line: 189, column: 17, scope: !407, atomGroup: 5, atomRank: 2)
!436 = !DILocation(line: 189, column: 5, scope: !407, atomGroup: 5, atomRank: 1)
!437 = distinct !DISubprogram(name: "Font_UploadTexture", scope: !128, file: !128, line: 193, type: !438, scopeLine: 193, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !440, keyInstructions: true)
!438 = !DISubroutineType(types: !439)
!439 = !{null, !410}
!440 = !{!441}
!441 = !DILocalVariable(name: "slot", arg: 1, scope: !437, file: !128, line: 193, type: !410)
!442 = !DILocation(line: 0, scope: !437)
!443 = !DILocation(line: 199, column: 39, scope: !444)
!444 = distinct !DILexicalBlock(scope: !437, file: !128, line: 195, column: 5)
!445 = !DILocation(line: 199, column: 50, scope: !444)
!446 = !DILocation(line: 199, column: 61, scope: !444)
!447 = !DILocation(line: 199, column: 67, scope: !444)
!448 = !DILocation(line: 199, column: 55, scope: !444)
!449 = !DILocation(line: 199, column: 87, scope: !444)
!450 = !DILocation(line: 199, column: 105, scope: !444)
!451 = !DILocation(line: 199, column: 9, scope: !444)
!452 = !DILocation(line: 202, column: 22, scope: !437)
!453 = !DILocation(line: 202, column: 28, scope: !437)
!454 = !DILocation(line: 202, column: 16, scope: !437)
!455 = !DILocation(line: 202, column: 39, scope: !437)
!456 = !DILocation(line: 202, column: 50, scope: !437)
!457 = !DILocation(line: 202, column: 5, scope: !437)
!458 = !DILocation(line: 203, column: 1, scope: !437, atomGroup: 1, atomRank: 1)
!459 = !DISubprogram(name: "MenuText_RegisterGlyphs", scope: !128, file: !128, line: 198, type: !460, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!460 = !DISubroutineType(types: !461)
!461 = !{null, !27, !27, !462, !27, !27}
!462 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !463, size: 64)
!463 = !DIDerivedType(tag: DW_TAG_const_type, baseType: null)
!464 = !DISubprogram(name: "Tex_Upload", scope: !128, file: !128, line: 103, type: !465, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!465 = !DISubroutineType(types: !466)
!466 = !{null, !467, !85, !26}
!467 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !22, size: 64)
!468 = distinct !DISubprogram(name: "Font_Init", scope: !128, file: !128, line: 206, type: !469, scopeLine: 206, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !471, keyInstructions: true)
!469 = !DISubroutineType(types: !470)
!470 = !{null, !26}
!471 = !{!472}
!472 = !DILocalVariable(name: "unused", arg: 1, scope: !468, file: !128, line: 206, type: !26)
!473 = !DILocation(line: 0, scope: !468)
!474 = !DILocation(line: 207, column: 5, scope: !468)
!475 = !DILocation(line: 208, column: 1, scope: !468, atomGroup: 1, atomRank: 1)
!476 = distinct !DISubprogram(name: "Font_InitEx", scope: !128, file: !128, line: 211, type: !477, scopeLine: 211, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !479, keyInstructions: true)
!477 = !DISubroutineType(types: !478)
!478 = !{null, !26, !26}
!479 = !{!480, !481, !482}
!480 = !DILocalVariable(name: "unused", arg: 1, scope: !476, file: !128, line: 211, type: !26)
!481 = !DILocalVariable(name: "maxCmds", arg: 2, scope: !476, file: !128, line: 211, type: !26)
!482 = !DILocalVariable(name: "boot", scope: !476, file: !128, line: 212, type: !483)
!483 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !85, size: 32)
!484 = !DILocation(line: 0, scope: !476)
!485 = !DILocation(line: 214, column: 16, scope: !476, atomGroup: 1, atomRank: 1)
!486 = !DILocation(line: 215, column: 18, scope: !476, atomGroup: 2, atomRank: 1)
!487 = !DILocation(line: 216, column: 23, scope: !476, atomGroup: 3, atomRank: 1)
!488 = !DILocation(line: 217, column: 23, scope: !476, atomGroup: 4, atomRank: 1)
!489 = !DILocation(line: 218, column: 19, scope: !476, atomGroup: 5, atomRank: 1)
!490 = !DILocation(line: 219, column: 19, scope: !476, atomGroup: 6, atomRank: 1)
!491 = !DILocation(line: 220, column: 23, scope: !476, atomGroup: 7, atomRank: 1)
!492 = !DILocation(line: 221, column: 23, scope: !476, atomGroup: 8, atomRank: 1)
!493 = !DILocation(line: 222, column: 22, scope: !476, atomGroup: 9, atomRank: 1)
!494 = !DILocation(line: 223, column: 22, scope: !476, atomGroup: 10, atomRank: 1)
!495 = !DILocation(line: 224, column: 23, scope: !476, atomGroup: 11, atomRank: 1)
!496 = !DILocation(line: 225, column: 25, scope: !476, atomGroup: 12, atomRank: 1)
!497 = !DILocation(line: 226, column: 25, scope: !476, atomGroup: 13, atomRank: 1)
!498 = !DILocation(line: 227, column: 22, scope: !476, atomGroup: 14, atomRank: 1)
!499 = !DILocation(line: 228, column: 22, scope: !476, atomGroup: 15, atomRank: 1)
!500 = !DILocation(line: 229, column: 27, scope: !476, atomGroup: 16, atomRank: 1)
!501 = !DILocation(line: 230, column: 28, scope: !476, atomGroup: 17, atomRank: 1)
!502 = !DILocation(line: 231, column: 25, scope: !476, atomGroup: 18, atomRank: 1)
!503 = !DILocation(line: 232, column: 25, scope: !476, atomGroup: 19, atomRank: 1)
!504 = !DILocation(line: 233, column: 23, scope: !476, atomGroup: 20, atomRank: 1)
!505 = !DILocation(line: 234, column: 23, scope: !476, atomGroup: 21, atomRank: 1)
!506 = !DILocation(line: 235, column: 23, scope: !476, atomGroup: 22, atomRank: 1)
!507 = !DILocation(line: 236, column: 23, scope: !476, atomGroup: 23, atomRank: 1)
!508 = !DILocation(line: 237, column: 26, scope: !476, atomGroup: 24, atomRank: 1)
!509 = !DILocation(line: 238, column: 22, scope: !476, atomGroup: 25, atomRank: 1)
!510 = !DILocation(line: 239, column: 20, scope: !476, atomGroup: 26, atomRank: 1)
!511 = !DILocation(line: 240, column: 23, scope: !476, atomGroup: 27, atomRank: 1)
!512 = !DILocation(line: 241, column: 18, scope: !476, atomGroup: 28, atomRank: 3)
!513 = !DILocation(line: 241, column: 18, scope: !476, atomGroup: 28, atomRank: 2)
!514 = !DILocation(line: 241, column: 16, scope: !476, atomGroup: 28, atomRank: 1)
!515 = !DILocation(line: 242, column: 24, scope: !476, atomGroup: 29, atomRank: 3)
!516 = !DILocation(line: 242, column: 24, scope: !476, atomGroup: 29, atomRank: 2)
!517 = !DILocation(line: 242, column: 22, scope: !476, atomGroup: 29, atomRank: 1)
!518 = !DILocation(line: 243, column: 23, scope: !476, atomGroup: 30, atomRank: 3)
!519 = !DILocation(line: 243, column: 23, scope: !476, atomGroup: 30, atomRank: 2)
!520 = !DILocation(line: 243, column: 21, scope: !476, atomGroup: 30, atomRank: 1)
!521 = !DILocation(line: 244, column: 36, scope: !476)
!522 = !DILocation(line: 244, column: 17, scope: !476, atomGroup: 31, atomRank: 3)
!523 = !DILocation(line: 244, column: 17, scope: !476, atomGroup: 31, atomRank: 2)
!524 = !DILocation(line: 244, column: 15, scope: !476, atomGroup: 31, atomRank: 1)
!525 = !DILocation(line: 245, column: 22, scope: !476, atomGroup: 32, atomRank: 1)
!526 = !DILocation(line: 246, column: 17, scope: !476, atomGroup: 33, atomRank: 1)
!527 = !DILocation(line: 247, column: 21, scope: !476, atomGroup: 34, atomRank: 1)
!528 = !DILocation(line: 248, column: 19, scope: !476, atomGroup: 35, atomRank: 1)
!529 = !DILocation(line: 249, column: 12, scope: !476)
!530 = !DILocation(line: 249, column: 5, scope: !476)
!531 = !DILocation(line: 250, column: 12, scope: !476)
!532 = !DILocation(line: 250, column: 24, scope: !476, atomGroup: 36, atomRank: 2)
!533 = !DILocation(line: 251, column: 58, scope: !476)
!534 = !DILocation(line: 251, column: 66, scope: !476)
!535 = !DILocation(line: 251, column: 55, scope: !476)
!536 = !DILocation(line: 251, column: 21, scope: !476)
!537 = !DILocalVariable(name: "slot", arg: 1, scope: !538, file: !128, line: 1092, type: !26)
!538 = distinct !DISubprogram(name: "Font_SetFont", scope: !128, file: !128, line: 1092, type: !539, scopeLine: 1092, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !542, keyInstructions: true)
!539 = !DISubroutineType(types: !540)
!540 = !{null, !26, !541}
!541 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !10, size: 64)
!542 = !{!537, !543, !544, !545}
!543 = !DILocalVariable(name: "data", arg: 2, scope: !538, file: !128, line: 1092, type: !541)
!544 = !DILocalVariable(name: "tex", scope: !538, file: !128, line: 1093, type: !21)
!545 = !DILocalVariable(name: "s", scope: !538, file: !128, line: 1094, type: !546)
!546 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !411, size: 32)
!547 = !DILocation(line: 0, scope: !538, inlinedAt: !548)
!548 = distinct !DILocation(line: 251, column: 5, scope: !476)
!549 = !DILocation(line: 1096, column: 20, scope: !550, inlinedAt: !548)
!550 = distinct !DILexicalBlock(scope: !538, file: !128, line: 1096, column: 9)
!551 = !DILocation(line: 1096, column: 9, scope: !550, inlinedAt: !548)
!552 = !DILocation(line: 1096, column: 26, scope: !550, inlinedAt: !548)
!553 = !DILocation(line: 1096, column: 24, scope: !550, inlinedAt: !548, atomGroup: 1, atomRank: 2)
!554 = !DILocation(line: 1096, column: 24, scope: !550, inlinedAt: !548, atomGroup: 1, atomRank: 1)
!555 = !DILocation(line: 1097, column: 58, scope: !556, inlinedAt: !548, atomGroup: 2, atomRank: 3)
!556 = distinct !DILexicalBlock(scope: !550, file: !128, line: 1096, column: 37)
!557 = !DILocation(line: 1097, column: 15, scope: !556, inlinedAt: !548, atomGroup: 2, atomRank: 2)
!558 = !DILocation(line: 1098, column: 19, scope: !556, inlinedAt: !548, atomGroup: 3, atomRank: 1)
!559 = !DILocation(line: 1099, column: 65, scope: !556, inlinedAt: !548)
!560 = !DILocation(line: 1099, column: 54, scope: !556, inlinedAt: !548)
!561 = !DILocation(line: 1099, column: 72, scope: !556, inlinedAt: !548, atomGroup: 4, atomRank: 3)
!562 = !DILocation(line: 1099, column: 24, scope: !556, inlinedAt: !548, atomGroup: 4, atomRank: 2)
!563 = !DILocation(line: 1099, column: 22, scope: !556, inlinedAt: !548, atomGroup: 4, atomRank: 1)
!564 = !DILocation(line: 1100, column: 31, scope: !556, inlinedAt: !548)
!565 = !DILocation(line: 1100, column: 38, scope: !556, inlinedAt: !548, atomGroup: 5, atomRank: 2)
!566 = !DILocation(line: 1100, column: 14, scope: !556, inlinedAt: !548)
!567 = !DILocation(line: 1100, column: 24, scope: !556, inlinedAt: !548, atomGroup: 5, atomRank: 1)
!568 = !DILocation(line: 1101, column: 29, scope: !556, inlinedAt: !548)
!569 = !DILocation(line: 1101, column: 34, scope: !556, inlinedAt: !548, atomGroup: 6, atomRank: 2)
!570 = !DILocation(line: 1101, column: 14, scope: !556, inlinedAt: !548)
!571 = !DILocation(line: 1101, column: 22, scope: !556, inlinedAt: !548, atomGroup: 6, atomRank: 1)
!572 = !DILocation(line: 1102, column: 5, scope: !556, inlinedAt: !548)
!573 = !DILocation(line: 1103, column: 10, scope: !538, inlinedAt: !548)
!574 = !DILocation(line: 1104, column: 8, scope: !538, inlinedAt: !548)
!575 = !DILocation(line: 1104, column: 12, scope: !538, inlinedAt: !548, atomGroup: 8, atomRank: 1)
!576 = !DILocation(line: 1105, column: 8, scope: !538, inlinedAt: !548)
!577 = !DILocation(line: 1105, column: 12, scope: !538, inlinedAt: !548, atomGroup: 9, atomRank: 1)
!578 = !DILocation(line: 1106, column: 13, scope: !538, inlinedAt: !548, atomGroup: 10, atomRank: 1)
!579 = !DILocation(line: 1107, column: 22, scope: !538, inlinedAt: !548)
!580 = !DILocation(line: 1107, column: 22, scope: !538, inlinedAt: !548, atomGroup: 11, atomRank: 2)
!581 = !DILocation(line: 1107, column: 8, scope: !538, inlinedAt: !548)
!582 = !DILocation(line: 1107, column: 14, scope: !538, inlinedAt: !548, atomGroup: 11, atomRank: 1)
!583 = !DILocation(line: 1108, column: 27, scope: !538, inlinedAt: !548)
!584 = !DILocation(line: 1108, column: 27, scope: !538, inlinedAt: !548, atomGroup: 12, atomRank: 2)
!585 = !DILocation(line: 1108, column: 8, scope: !538, inlinedAt: !548)
!586 = !DILocation(line: 1108, column: 19, scope: !538, inlinedAt: !548, atomGroup: 12, atomRank: 1)
!587 = !DILocation(line: 1109, column: 19, scope: !538, inlinedAt: !548, atomGroup: 13, atomRank: 1)
!588 = !DILocation(line: 1110, column: 21, scope: !538, inlinedAt: !548, atomGroup: 14, atomRank: 1)
!589 = !DILocation(line: 252, column: 58, scope: !476)
!590 = !DILocation(line: 252, column: 66, scope: !476)
!591 = !DILocation(line: 252, column: 55, scope: !476)
!592 = !DILocation(line: 252, column: 21, scope: !476)
!593 = !DILocation(line: 0, scope: !538, inlinedAt: !594)
!594 = distinct !DILocation(line: 252, column: 5, scope: !476)
!595 = !DILocation(line: 1096, column: 20, scope: !550, inlinedAt: !594)
!596 = !DILocation(line: 1096, column: 9, scope: !550, inlinedAt: !594)
!597 = !DILocation(line: 1096, column: 26, scope: !550, inlinedAt: !594)
!598 = !DILocation(line: 1096, column: 24, scope: !550, inlinedAt: !594, atomGroup: 1, atomRank: 2)
!599 = !DILocation(line: 1096, column: 24, scope: !550, inlinedAt: !594, atomGroup: 1, atomRank: 1)
!600 = !DILocation(line: 1097, column: 58, scope: !556, inlinedAt: !594, atomGroup: 2, atomRank: 3)
!601 = !DILocation(line: 1097, column: 15, scope: !556, inlinedAt: !594, atomGroup: 2, atomRank: 2)
!602 = !DILocation(line: 1098, column: 19, scope: !556, inlinedAt: !594, atomGroup: 3, atomRank: 1)
!603 = !DILocation(line: 1099, column: 65, scope: !556, inlinedAt: !594)
!604 = !DILocation(line: 1099, column: 54, scope: !556, inlinedAt: !594)
!605 = !DILocation(line: 1099, column: 72, scope: !556, inlinedAt: !594, atomGroup: 4, atomRank: 3)
!606 = !DILocation(line: 1099, column: 24, scope: !556, inlinedAt: !594, atomGroup: 4, atomRank: 2)
!607 = !DILocation(line: 1099, column: 22, scope: !556, inlinedAt: !594, atomGroup: 4, atomRank: 1)
!608 = !DILocation(line: 1100, column: 31, scope: !556, inlinedAt: !594)
!609 = !DILocation(line: 1100, column: 38, scope: !556, inlinedAt: !594, atomGroup: 5, atomRank: 2)
!610 = !DILocation(line: 1100, column: 14, scope: !556, inlinedAt: !594)
!611 = !DILocation(line: 1100, column: 24, scope: !556, inlinedAt: !594, atomGroup: 5, atomRank: 1)
!612 = !DILocation(line: 1101, column: 29, scope: !556, inlinedAt: !594)
!613 = !DILocation(line: 1101, column: 34, scope: !556, inlinedAt: !594, atomGroup: 6, atomRank: 2)
!614 = !DILocation(line: 1101, column: 14, scope: !556, inlinedAt: !594)
!615 = !DILocation(line: 1101, column: 22, scope: !556, inlinedAt: !594, atomGroup: 6, atomRank: 1)
!616 = !DILocation(line: 1102, column: 5, scope: !556, inlinedAt: !594)
!617 = !DILocation(line: 1103, column: 10, scope: !538, inlinedAt: !594)
!618 = !DILocation(line: 1103, column: 10, scope: !538, inlinedAt: !594, atomGroup: 7, atomRank: 2)
!619 = !DILocation(line: 1104, column: 8, scope: !538, inlinedAt: !594)
!620 = !DILocation(line: 1104, column: 12, scope: !538, inlinedAt: !594, atomGroup: 8, atomRank: 1)
!621 = !DILocation(line: 1105, column: 8, scope: !538, inlinedAt: !594)
!622 = !DILocation(line: 1105, column: 12, scope: !538, inlinedAt: !594, atomGroup: 9, atomRank: 1)
!623 = !DILocation(line: 1106, column: 13, scope: !538, inlinedAt: !594, atomGroup: 10, atomRank: 1)
!624 = !DILocation(line: 1107, column: 22, scope: !538, inlinedAt: !594)
!625 = !DILocation(line: 1107, column: 22, scope: !538, inlinedAt: !594, atomGroup: 11, atomRank: 2)
!626 = !DILocation(line: 1107, column: 8, scope: !538, inlinedAt: !594)
!627 = !DILocation(line: 1107, column: 14, scope: !538, inlinedAt: !594, atomGroup: 11, atomRank: 1)
!628 = !DILocation(line: 1108, column: 27, scope: !538, inlinedAt: !594)
!629 = !DILocation(line: 1108, column: 27, scope: !538, inlinedAt: !594, atomGroup: 12, atomRank: 2)
!630 = !DILocation(line: 1108, column: 8, scope: !538, inlinedAt: !594)
!631 = !DILocation(line: 1108, column: 19, scope: !538, inlinedAt: !594, atomGroup: 12, atomRank: 1)
!632 = !DILocation(line: 1109, column: 19, scope: !538, inlinedAt: !594, atomGroup: 13, atomRank: 1)
!633 = !DILocation(line: 1110, column: 21, scope: !538, inlinedAt: !594, atomGroup: 14, atomRank: 1)
!634 = !DILocation(line: 253, column: 1, scope: !476, atomGroup: 37, atomRank: 1)
!635 = !DISubprogram(name: "Heap_Alloc", scope: !128, file: !128, line: 100, type: !636, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!636 = !DISubroutineType(types: !637)
!637 = !{!638, !26, !85, !26, !26}
!638 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!639 = !DISubprogram(name: "memset", scope: !128, file: !128, line: 102, type: !640, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!640 = !DISubroutineType(types: !641)
!641 = !{!638, !638, !26, !85}
!642 = !DILocation(line: 0, scope: !538)
!643 = !DILocation(line: 1096, column: 20, scope: !550)
!644 = !DILocation(line: 1096, column: 9, scope: !550)
!645 = !DILocation(line: 1096, column: 26, scope: !550)
!646 = !DILocation(line: 1096, column: 24, scope: !550, atomGroup: 1, atomRank: 2)
!647 = !DILocation(line: 1096, column: 24, scope: !550, atomGroup: 1, atomRank: 1)
!648 = !DILocation(line: 1097, column: 58, scope: !556, atomGroup: 2, atomRank: 3)
!649 = !DILocation(line: 1097, column: 15, scope: !556, atomGroup: 2, atomRank: 2)
!650 = !DILocation(line: 1098, column: 19, scope: !556, atomGroup: 3, atomRank: 1)
!651 = !DILocation(line: 1099, column: 65, scope: !556)
!652 = !DILocation(line: 1099, column: 54, scope: !556)
!653 = !DILocation(line: 1099, column: 72, scope: !556, atomGroup: 4, atomRank: 3)
!654 = !DILocation(line: 1099, column: 24, scope: !556, atomGroup: 4, atomRank: 2)
!655 = !DILocation(line: 1099, column: 22, scope: !556, atomGroup: 4, atomRank: 1)
!656 = !DILocation(line: 1100, column: 31, scope: !556)
!657 = !DILocation(line: 1100, column: 38, scope: !556, atomGroup: 5, atomRank: 2)
!658 = !DILocation(line: 1100, column: 14, scope: !556)
!659 = !DILocation(line: 1100, column: 24, scope: !556, atomGroup: 5, atomRank: 1)
!660 = !DILocation(line: 1101, column: 29, scope: !556)
!661 = !DILocation(line: 1101, column: 34, scope: !556, atomGroup: 6, atomRank: 2)
!662 = !DILocation(line: 1101, column: 14, scope: !556)
!663 = !DILocation(line: 1101, column: 22, scope: !556, atomGroup: 6, atomRank: 1)
!664 = !DILocation(line: 1102, column: 5, scope: !556)
!665 = !DILocation(line: 1103, column: 10, scope: !538)
!666 = !DILocation(line: 1103, column: 10, scope: !538, atomGroup: 7, atomRank: 2)
!667 = !DILocation(line: 1104, column: 19, scope: !538)
!668 = !DILocation(line: 1104, column: 27, scope: !538, atomGroup: 8, atomRank: 2)
!669 = !DILocation(line: 1104, column: 8, scope: !538)
!670 = !DILocation(line: 1104, column: 12, scope: !538, atomGroup: 8, atomRank: 1)
!671 = !DILocation(line: 1105, column: 27, scope: !538, atomGroup: 9, atomRank: 2)
!672 = !DILocation(line: 1105, column: 8, scope: !538)
!673 = !DILocation(line: 1105, column: 12, scope: !538, atomGroup: 9, atomRank: 1)
!674 = !DILocation(line: 1106, column: 15, scope: !538, atomGroup: 10, atomRank: 2)
!675 = !DILocation(line: 1106, column: 13, scope: !538, atomGroup: 10, atomRank: 1)
!676 = !DILocation(line: 1107, column: 22, scope: !538)
!677 = !DILocation(line: 1107, column: 22, scope: !538, atomGroup: 11, atomRank: 2)
!678 = !DILocation(line: 1107, column: 8, scope: !538)
!679 = !DILocation(line: 1107, column: 14, scope: !538, atomGroup: 11, atomRank: 1)
!680 = !DILocation(line: 1108, column: 27, scope: !538)
!681 = !DILocation(line: 1108, column: 27, scope: !538, atomGroup: 12, atomRank: 2)
!682 = !DILocation(line: 1108, column: 8, scope: !538)
!683 = !DILocation(line: 1108, column: 19, scope: !538, atomGroup: 12, atomRank: 1)
!684 = !DILocation(line: 1109, column: 19, scope: !538, atomGroup: 13, atomRank: 1)
!685 = !DILocation(line: 1110, column: 21, scope: !538, atomGroup: 14, atomRank: 1)
!686 = !DILocation(line: 1111, column: 1, scope: !538, atomGroup: 15, atomRank: 1)
!687 = distinct !DISubprogram(name: "Font_Term", scope: !128, file: !128, line: 256, type: !688, scopeLine: 256, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!688 = !DISubroutineType(types: !689)
!689 = !{null}
!690 = !DILocation(line: 257, column: 9, scope: !691)
!691 = distinct !DILexicalBlock(scope: !687, file: !128, line: 257, column: 9)
!692 = !DILocation(line: 257, column: 20, scope: !691, atomGroup: 1, atomRank: 2)
!693 = !DILocation(line: 257, column: 20, scope: !691, atomGroup: 1, atomRank: 1)
!694 = !DILocation(line: 258, column: 19, scope: !695)
!695 = distinct !DILexicalBlock(scope: !691, file: !128, line: 257, column: 26)
!696 = !DILocation(line: 258, column: 9, scope: !695)
!697 = !DILocation(line: 259, column: 20, scope: !695, atomGroup: 2, atomRank: 1)
!698 = !DILocation(line: 260, column: 5, scope: !695)
!699 = !DILocation(line: 261, column: 9, scope: !700)
!700 = distinct !DILexicalBlock(scope: !687, file: !128, line: 261, column: 9)
!701 = !DILocation(line: 261, column: 26, scope: !700, atomGroup: 3, atomRank: 2)
!702 = !DILocation(line: 261, column: 26, scope: !700, atomGroup: 3, atomRank: 1)
!703 = !DILocation(line: 262, column: 19, scope: !704)
!704 = distinct !DILexicalBlock(scope: !700, file: !128, line: 261, column: 32)
!705 = !DILocation(line: 262, column: 9, scope: !704)
!706 = !DILocation(line: 263, column: 26, scope: !704, atomGroup: 4, atomRank: 1)
!707 = !DILocation(line: 264, column: 5, scope: !704)
!708 = !DILocation(line: 265, column: 9, scope: !709)
!709 = distinct !DILexicalBlock(scope: !687, file: !128, line: 265, column: 9)
!710 = !DILocation(line: 265, column: 25, scope: !709, atomGroup: 5, atomRank: 2)
!711 = !DILocation(line: 265, column: 25, scope: !709, atomGroup: 5, atomRank: 1)
!712 = !DILocation(line: 266, column: 19, scope: !713)
!713 = distinct !DILexicalBlock(scope: !709, file: !128, line: 265, column: 31)
!714 = !DILocation(line: 266, column: 9, scope: !713)
!715 = !DILocation(line: 267, column: 25, scope: !713, atomGroup: 6, atomRank: 1)
!716 = !DILocation(line: 268, column: 5, scope: !713)
!717 = !DILocation(line: 269, column: 9, scope: !718)
!718 = distinct !DILexicalBlock(scope: !687, file: !128, line: 269, column: 9)
!719 = !DILocation(line: 269, column: 19, scope: !718, atomGroup: 7, atomRank: 2)
!720 = !DILocation(line: 269, column: 19, scope: !718, atomGroup: 7, atomRank: 1)
!721 = !DILocation(line: 270, column: 19, scope: !722)
!722 = distinct !DILexicalBlock(scope: !718, file: !128, line: 269, column: 25)
!723 = !DILocation(line: 270, column: 9, scope: !722)
!724 = !DILocation(line: 271, column: 19, scope: !722, atomGroup: 8, atomRank: 1)
!725 = !DILocation(line: 272, column: 5, scope: !722)
!726 = !DILocation(line: 273, column: 16, scope: !687, atomGroup: 9, atomRank: 1)
!727 = !DILocation(line: 274, column: 18, scope: !687, atomGroup: 10, atomRank: 1)
!728 = !DILocation(line: 275, column: 1, scope: !687, atomGroup: 11, atomRank: 1)
!729 = !DISubprogram(name: "Heap_Free", scope: !128, file: !128, line: 101, type: !730, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!730 = !DISubroutineType(types: !731)
!731 = !{null, !638}
!732 = distinct !DISubprogram(name: "Font_DrawCharNow", scope: !128, file: !128, line: 281, type: !733, scopeLine: 281, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !735, keyInstructions: true)
!733 = !DISubroutineType(types: !734)
!734 = !{!26, !60, !114, !105, !105, !7}
!735 = !{!736, !737, !738, !739, !740}
!736 = !DILocalVariable(name: "pkt", arg: 1, scope: !732, file: !128, line: 281, type: !60)
!737 = !DILocalVariable(name: "cmd", arg: 2, scope: !732, file: !128, line: 281, type: !114)
!738 = !DILocalVariable(name: "x", arg: 3, scope: !732, file: !128, line: 281, type: !105)
!739 = !DILocalVariable(name: "y", arg: 4, scope: !732, file: !128, line: 281, type: !105)
!740 = !DILocalVariable(name: "ch", arg: 5, scope: !732, file: !128, line: 281, type: !7)
!741 = !DILocation(line: 0, scope: !732)
!742 = !DILocation(line: 282, column: 17, scope: !743, atomGroup: 1, atomRank: 1)
!743 = distinct !DILexicalBlock(scope: !732, file: !128, line: 282, column: 9)
!744 = !DILocation(line: 283, column: 16, scope: !745, atomGroup: 3, atomRank: 2)
!745 = distinct !DILexicalBlock(scope: !743, file: !128, line: 282, column: 41)
!746 = !DILocation(line: 283, column: 9, scope: !745, atomGroup: 3, atomRank: 1)
!747 = !DILocation(line: 285, column: 1, scope: !732, atomGroup: 4, atomRank: 1)
!748 = distinct !DISubprogram(name: "Font_IsNewline", scope: !128, file: !128, line: 962, type: !749, scopeLine: 962, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !751, keyInstructions: true)
!749 = !DISubroutineType(types: !750)
!750 = !{!26, !7}
!751 = !{!752, !753}
!752 = !DILocalVariable(name: "ch", arg: 1, scope: !748, file: !128, line: 962, type: !7)
!753 = !DILocalVariable(name: "result", scope: !748, file: !128, line: 963, type: !26)
!754 = !DILocation(line: 0, scope: !748)
!755 = !DILocation(line: 965, column: 12, scope: !756, atomGroup: 2, atomRank: 2)
!756 = distinct !DILexicalBlock(scope: !748, file: !128, line: 965, column: 9)
!757 = !DILocation(line: 965, column: 20, scope: !756, atomGroup: 2, atomRank: 1)
!758 = !DILocation(line: 968, column: 5, scope: !748, atomGroup: 6, atomRank: 1)
!759 = distinct !DISubprogram(name: "Font_DrawChar", scope: !128, file: !128, line: 788, type: !760, scopeLine: 788, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !762, keyInstructions: true)
!760 = !DISubroutineType(types: !761)
!761 = !{!26, !60, !114, !105, !105, !7, !638}
!762 = !{!763, !764, !765, !766, !767, !768, !769}
!763 = !DILocalVariable(name: "pkt", arg: 1, scope: !759, file: !128, line: 788, type: !60)
!764 = !DILocalVariable(name: "cmd", arg: 2, scope: !759, file: !128, line: 788, type: !114)
!765 = !DILocalVariable(name: "x", arg: 3, scope: !759, file: !128, line: 788, type: !105)
!766 = !DILocalVariable(name: "y", arg: 4, scope: !759, file: !128, line: 788, type: !105)
!767 = !DILocalVariable(name: "ch", arg: 5, scope: !759, file: !128, line: 788, type: !7)
!768 = !DILocalVariable(name: "next", arg: 6, scope: !759, file: !128, line: 788, type: !638)
!769 = !DILocalVariable(name: "done", scope: !759, file: !128, line: 789, type: !26)
!770 = !DILocation(line: 0, scope: !759)
!771 = !DILocation(line: 791, column: 12, scope: !772, atomGroup: 2, atomRank: 1)
!772 = distinct !DILexicalBlock(scope: !759, file: !128, line: 791, column: 9)
!773 = !DILocation(line: 794, column: 39, scope: !774)
!774 = distinct !DILexicalBlock(scope: !775, file: !128, line: 793, column: 36)
!775 = distinct !DILexicalBlock(scope: !772, file: !128, line: 793, column: 16)
!776 = !DILocation(line: 794, column: 34, scope: !774)
!777 = !DILocalVariable(name: "cmd", arg: 1, scope: !778, file: !128, line: 806, type: !114)
!778 = distinct !DISubprogram(name: "Font_AlignLine", scope: !128, file: !128, line: 806, type: !779, scopeLine: 806, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !781, keyInstructions: true)
!779 = !DISubroutineType(types: !780)
!780 = !{!26, !114, !26, !638}
!781 = !{!777, !782, !783}
!782 = !DILocalVariable(name: "x", arg: 2, scope: !778, file: !128, line: 806, type: !26)
!783 = !DILocalVariable(name: "str", arg: 3, scope: !778, file: !128, line: 806, type: !638)
!784 = !DILocation(line: 0, scope: !778, inlinedAt: !785)
!785 = distinct !DILocation(line: 794, column: 14, scope: !774)
!786 = !DILocation(line: 807, column: 18, scope: !778, inlinedAt: !785)
!787 = !DILocation(line: 807, column: 18, scope: !778, inlinedAt: !785, atomGroup: 1, atomRank: 2)
!788 = !DILocation(line: 807, column: 5, scope: !778, inlinedAt: !785, atomGroup: 1, atomRank: 1)
!789 = !DILocation(line: 809, column: 14, scope: !790, inlinedAt: !785)
!790 = distinct !DILexicalBlock(scope: !778, file: !128, line: 807, column: 25)
!791 = !DILocation(line: 809, column: 41, scope: !790, inlinedAt: !785)
!792 = !DILocation(line: 809, column: 11, scope: !790, inlinedAt: !785, atomGroup: 2, atomRank: 2)
!793 = !DILocation(line: 810, column: 9, scope: !790, inlinedAt: !785, atomGroup: 3, atomRank: 1)
!794 = !DILocation(line: 814, column: 14, scope: !790, inlinedAt: !785)
!795 = !DILocation(line: 814, column: 11, scope: !790, inlinedAt: !785, atomGroup: 4, atomRank: 2)
!796 = !DILocation(line: 815, column: 9, scope: !790, inlinedAt: !785, atomGroup: 5, atomRank: 1)
!797 = !DILocation(line: 794, column: 12, scope: !774, atomGroup: 5, atomRank: 1)
!798 = !DILocation(line: 795, column: 27, scope: !774)
!799 = !DILocation(line: 795, column: 50, scope: !774)
!800 = !DILocation(line: 795, column: 45, scope: !774)
!801 = !DILocation(line: 795, column: 43, scope: !774)
!802 = !DILocation(line: 795, column: 21, scope: !774)
!803 = !DILocation(line: 795, column: 67, scope: !774)
!804 = !DILocation(line: 795, column: 60, scope: !774)
!805 = !DILocation(line: 795, column: 15, scope: !774)
!806 = !DILocation(line: 795, column: 12, scope: !774)
!807 = !DILocation(line: 795, column: 12, scope: !774, atomGroup: 6, atomRank: 2)
!808 = !DILocation(line: 795, column: 12, scope: !774, atomGroup: 6, atomRank: 1)
!809 = !DILocation(line: 796, column: 18, scope: !810)
!810 = distinct !DILexicalBlock(scope: !774, file: !128, line: 796, column: 13)
!811 = !DILocation(line: 796, column: 24, scope: !810)
!812 = !DILocation(line: 796, column: 24, scope: !810, atomGroup: 7, atomRank: 1)
!813 = !DILocation(line: 800, column: 40, scope: !814)
!814 = distinct !DILexicalBlock(scope: !775, file: !128, line: 799, column: 12)
!815 = !DILocation(line: 800, column: 44, scope: !814)
!816 = !DILocation(line: 800, column: 15, scope: !814)
!817 = !DILocation(line: 800, column: 12, scope: !814)
!818 = !DILocation(line: 800, column: 12, scope: !814, atomGroup: 9, atomRank: 2)
!819 = !DILocation(line: 800, column: 12, scope: !814, atomGroup: 9, atomRank: 1)
!820 = !DILocation(line: 802, column: 5, scope: !759, atomGroup: 11, atomRank: 1)
!821 = distinct !DISubprogram(name: "Font_FlushAll", scope: !128, file: !128, line: 288, type: !688, scopeLine: 288, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!822 = !DILocation(line: 289, column: 5, scope: !821)
!823 = !DILocation(line: 290, column: 1, scope: !821, atomGroup: 1, atomRank: 1)
!824 = distinct !DISubprogram(name: "Font_Flush", scope: !128, file: !128, line: 295, type: !469, scopeLine: 295, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !825, keyInstructions: true)
!825 = !{!826, !827, !828, !829, !830, !831, !833}
!826 = !DILocalVariable(name: "first", arg: 1, scope: !824, file: !128, line: 295, type: !26)
!827 = !DILocalVariable(name: "pkt", scope: !824, file: !128, line: 296, type: !61)
!828 = !DILocalVariable(name: "tag", scope: !824, file: !128, line: 297, type: !61)
!829 = !DILocalVariable(name: "vram", scope: !824, file: !128, line: 298, type: !26)
!830 = !DILocalVariable(name: "slot", scope: !824, file: !128, line: 299, type: !546)
!831 = !DILocalVariable(name: "cmd", scope: !824, file: !128, line: 300, type: !832)
!832 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !115, size: 32)
!833 = !DILocalVariable(name: "i", scope: !824, file: !128, line: 301, type: !26)
!834 = distinct !DIAssignID()
!835 = !DILocation(line: 0, scope: !824)
!836 = !DILocation(line: 296, column: 5, scope: !824)
!837 = !DILocation(line: 303, column: 9, scope: !838)
!838 = distinct !DILexicalBlock(scope: !824, file: !128, line: 303, column: 9)
!839 = !DILocation(line: 303, column: 9, scope: !838, atomGroup: 2, atomRank: 2)
!840 = !DILocation(line: 303, column: 20, scope: !838, atomGroup: 2, atomRank: 1)
!841 = !DILocation(line: 304, column: 16, scope: !842, atomGroup: 5, atomRank: 2)
!842 = distinct !DILexicalBlock(scope: !838, file: !128, line: 303, column: 62)
!843 = !DILocation(line: 305, column: 9, scope: !842, atomGroup: 131, atomRank: 1)
!844 = !DILocation(line: 306, column: 23, scope: !845)
!845 = distinct !DILexicalBlock(scope: !846, file: !128, line: 306, column: 17)
!846 = distinct !DILexicalBlock(scope: !847, file: !128, line: 305, column: 41)
!847 = distinct !DILexicalBlock(scope: !842, file: !128, line: 305, column: 9)
!848 = !DILocation(line: 306, column: 28, scope: !845, atomGroup: 9, atomRank: 2)
!849 = !DILocation(line: 306, column: 28, scope: !845, atomGroup: 9, atomRank: 1)
!850 = !DILocation(line: 307, column: 36, scope: !851)
!851 = distinct !DILexicalBlock(scope: !845, file: !128, line: 306, column: 34)
!852 = !DILocation(line: 0, scope: !437, inlinedAt: !853)
!853 = distinct !DILocation(line: 307, column: 17, scope: !851)
!854 = !DILocation(line: 199, column: 39, scope: !444, inlinedAt: !853)
!855 = !DILocation(line: 199, column: 50, scope: !444, inlinedAt: !853)
!856 = !DILocation(line: 199, column: 67, scope: !444, inlinedAt: !853)
!857 = !DILocation(line: 199, column: 55, scope: !444, inlinedAt: !853)
!858 = !DILocation(line: 199, column: 87, scope: !444, inlinedAt: !853)
!859 = !DILocation(line: 199, column: 105, scope: !444, inlinedAt: !853)
!860 = !DILocation(line: 199, column: 9, scope: !444, inlinedAt: !853)
!861 = !DILocation(line: 202, column: 22, scope: !437, inlinedAt: !853)
!862 = !DILocation(line: 202, column: 28, scope: !437, inlinedAt: !853)
!863 = !DILocation(line: 202, column: 16, scope: !437, inlinedAt: !853)
!864 = !DILocation(line: 202, column: 39, scope: !437, inlinedAt: !853)
!865 = !DILocation(line: 202, column: 50, scope: !437, inlinedAt: !853)
!866 = !DILocation(line: 202, column: 5, scope: !437, inlinedAt: !853)
!867 = !DILocation(line: 308, column: 13, scope: !851)
!868 = !DILocation(line: 305, column: 29, scope: !847, atomGroup: 10, atomRank: 2)
!869 = !DILocation(line: 305, column: 37, scope: !847, atomGroup: 11, atomRank: 2)
!870 = !DILocation(line: 305, column: 23, scope: !847, atomGroup: 7, atomRank: 1)
!871 = !DILocation(line: 305, column: 9, scope: !842, atomGroup: 8, atomRank: 1)
!872 = distinct !{!872, !873, !874}
!873 = !DILocation(line: 305, column: 9, scope: !842)
!874 = !DILocation(line: 309, column: 9, scope: !842)
!875 = !DILocation(line: 311, column: 29, scope: !876)
!876 = distinct !DILexicalBlock(scope: !842, file: !128, line: 311, column: 9)
!877 = !DILocation(line: 311, column: 27, scope: !876, atomGroup: 132, atomRank: 1)
!878 = !DILocation(line: 311, column: 9, scope: !842, atomGroup: 133, atomRank: 1)
!879 = !DILocation(line: 310, column: 16, scope: !842)
!880 = !DILocation(line: 310, column: 16, scope: !842, atomGroup: 13, atomRank: 2)
!881 = !DILocation(line: 311, column: 9, scope: !842)
!882 = !DILocation(line: 312, column: 22, scope: !883)
!883 = distinct !DILexicalBlock(scope: !884, file: !128, line: 312, column: 17)
!884 = distinct !DILexicalBlock(scope: !876, file: !128, line: 311, column: 56)
!885 = !DILocation(line: 312, column: 28, scope: !883, atomGroup: 17, atomRank: 2)
!886 = !DILocation(line: 312, column: 28, scope: !883, atomGroup: 17, atomRank: 1)
!887 = !DILocation(line: 313, column: 22, scope: !888)
!888 = distinct !DILexicalBlock(scope: !883, file: !128, line: 312, column: 34)
!889 = !DILocation(line: 313, column: 31, scope: !888, atomGroup: 18, atomRank: 1)
!890 = !DILocation(line: 314, column: 25, scope: !888)
!891 = !DILocation(line: 314, column: 22, scope: !888, atomGroup: 19, atomRank: 2)
!892 = !DILocation(line: 315, column: 13, scope: !888)
!893 = !DILocation(line: 311, column: 45, scope: !876, atomGroup: 20, atomRank: 2)
!894 = !DILocation(line: 311, column: 52, scope: !876, atomGroup: 21, atomRank: 2)
!895 = !DILocation(line: 311, column: 27, scope: !876, atomGroup: 15, atomRank: 1)
!896 = !DILocation(line: 311, column: 9, scope: !842, atomGroup: 16, atomRank: 1)
!897 = distinct !{!897, !881, !898}
!898 = !DILocation(line: 316, column: 9, scope: !842)
!899 = !DILocation(line: 0, scope: !180, inlinedAt: !900)
!900 = distinct !DILocation(line: 317, column: 9, scope: !842)
!901 = !DILocation(line: 30, column: 14, scope: !180, inlinedAt: !900, atomGroup: 1, atomRank: 3)
!902 = !DILocation(line: 30, column: 14, scope: !180, inlinedAt: !900, atomGroup: 1, atomRank: 2)
!903 = !DILocation(line: 30, column: 12, scope: !180, inlinedAt: !900, atomGroup: 1, atomRank: 1)
!904 = distinct !DIAssignID()
!905 = !DILocation(line: 31, column: 5, scope: !180, inlinedAt: !900)
!906 = !DILocation(line: 32, column: 10, scope: !180, inlinedAt: !900)
!907 = !DILocation(line: 32, column: 15, scope: !180, inlinedAt: !900, atomGroup: 2, atomRank: 1)
!908 = !DILocation(line: 33, column: 5, scope: !180, inlinedAt: !900)
!909 = !DILocation(line: 33, column: 15, scope: !180, inlinedAt: !900, atomGroup: 3, atomRank: 1)
!910 = !DILocation(line: 34, column: 12, scope: !180, inlinedAt: !900, atomGroup: 4, atomRank: 2)
!911 = distinct !DIAssignID()
!912 = !DILocation(line: 35, column: 15, scope: !180, inlinedAt: !900, atomGroup: 5, atomRank: 1)
!913 = !DILocation(line: 36, column: 5, scope: !180, inlinedAt: !900)
!914 = !DILocation(line: 36, column: 15, scope: !180, inlinedAt: !900, atomGroup: 6, atomRank: 1)
!915 = !DILocation(line: 37, column: 12, scope: !180, inlinedAt: !900, atomGroup: 7, atomRank: 2)
!916 = distinct !DIAssignID()
!917 = !DILocation(line: 38, column: 15, scope: !180, inlinedAt: !900, atomGroup: 8, atomRank: 1)
!918 = !DILocation(line: 39, column: 5, scope: !180, inlinedAt: !900)
!919 = !DILocation(line: 39, column: 15, scope: !180, inlinedAt: !900, atomGroup: 9, atomRank: 1)
!920 = !DILocation(line: 40, column: 12, scope: !180, inlinedAt: !900, atomGroup: 10, atomRank: 2)
!921 = distinct !DIAssignID()
!922 = !DILocation(line: 41, column: 15, scope: !180, inlinedAt: !900, atomGroup: 11, atomRank: 1)
!923 = !DILocation(line: 42, column: 5, scope: !180, inlinedAt: !900)
!924 = !DILocation(line: 42, column: 15, scope: !180, inlinedAt: !900, atomGroup: 12, atomRank: 1)
!925 = !DILocation(line: 43, column: 12, scope: !180, inlinedAt: !900, atomGroup: 13, atomRank: 2)
!926 = distinct !DIAssignID()
!927 = !DILocation(line: 44, column: 15, scope: !180, inlinedAt: !900, atomGroup: 14, atomRank: 1)
!928 = !DILocation(line: 45, column: 5, scope: !180, inlinedAt: !900)
!929 = !DILocation(line: 45, column: 15, scope: !180, inlinedAt: !900, atomGroup: 15, atomRank: 1)
!930 = !DILocation(line: 46, column: 12, scope: !180, inlinedAt: !900, atomGroup: 16, atomRank: 2)
!931 = distinct !DIAssignID()
!932 = !DILocation(line: 47, column: 15, scope: !180, inlinedAt: !900, atomGroup: 17, atomRank: 1)
!933 = !DILocation(line: 48, column: 5, scope: !180, inlinedAt: !900)
!934 = !DILocation(line: 48, column: 15, scope: !180, inlinedAt: !900, atomGroup: 18, atomRank: 1)
!935 = !DILocation(line: 49, column: 12, scope: !180, inlinedAt: !900, atomGroup: 19, atomRank: 2)
!936 = !DILocation(line: 49, column: 12, scope: !180, inlinedAt: !900, atomGroup: 19, atomRank: 1)
!937 = distinct !DIAssignID()
!938 = !DILocation(line: 319, column: 29, scope: !939)
!939 = distinct !DILexicalBlock(scope: !842, file: !128, line: 319, column: 9)
!940 = !DILocation(line: 319, column: 27, scope: !939, atomGroup: 134, atomRank: 1)
!941 = !DILocation(line: 319, column: 9, scope: !842, atomGroup: 135, atomRank: 1)
!942 = !DILocation(line: 318, column: 16, scope: !842)
!943 = !DILocation(line: 318, column: 16, scope: !842, atomGroup: 23, atomRank: 2)
!944 = !DILocation(line: 319, column: 9, scope: !842)
!945 = !DILocation(line: 320, column: 35, scope: !946)
!946 = distinct !DILexicalBlock(scope: !939, file: !128, line: 319, column: 56)
!947 = !DILocation(line: 0, scope: !335, inlinedAt: !948)
!948 = distinct !DILocation(line: 320, column: 13, scope: !946)
!949 = !DILocation(line: 157, column: 19, scope: !335, inlinedAt: !948)
!950 = !DILocation(line: 157, column: 19, scope: !335, inlinedAt: !948, atomGroup: 1, atomRank: 3)
!951 = !DILocation(line: 158, column: 19, scope: !335, inlinedAt: !948)
!952 = !DILocation(line: 158, column: 19, scope: !335, inlinedAt: !948, atomGroup: 2, atomRank: 3)
!953 = !DILocation(line: 159, column: 19, scope: !335, inlinedAt: !948)
!954 = !DILocation(line: 159, column: 14, scope: !335, inlinedAt: !948)
!955 = !DILocation(line: 160, column: 19, scope: !335, inlinedAt: !948)
!956 = !DILocation(line: 160, column: 14, scope: !335, inlinedAt: !948)
!957 = !DILocation(line: 162, column: 6, scope: !335, inlinedAt: !948)
!958 = !DILocation(line: 162, column: 15, scope: !335, inlinedAt: !948, atomGroup: 5, atomRank: 1)
!959 = !DILocation(line: 163, column: 5, scope: !335, inlinedAt: !948)
!960 = !DILocation(line: 163, column: 15, scope: !335, inlinedAt: !948, atomGroup: 6, atomRank: 1)
!961 = !DILocation(line: 164, column: 10, scope: !335, inlinedAt: !948, atomGroup: 7, atomRank: 2)
!962 = distinct !DIAssignID()
!963 = !DILocation(line: 165, column: 17, scope: !335, inlinedAt: !948)
!964 = !DILocation(line: 165, column: 36, scope: !335, inlinedAt: !948)
!965 = !DILocation(line: 165, column: 25, scope: !335, inlinedAt: !948)
!966 = !DILocation(line: 165, column: 46, scope: !335, inlinedAt: !948)
!967 = !DILocation(line: 165, column: 54, scope: !335, inlinedAt: !948)
!968 = !DILocation(line: 165, column: 43, scope: !335, inlinedAt: !948)
!969 = !DILocation(line: 165, column: 72, scope: !335, inlinedAt: !948)
!970 = !DILocation(line: 165, column: 61, scope: !335, inlinedAt: !948, atomGroup: 8, atomRank: 2)
!971 = !DILocation(line: 165, column: 15, scope: !335, inlinedAt: !948, atomGroup: 8, atomRank: 1)
!972 = !DILocation(line: 166, column: 5, scope: !335, inlinedAt: !948)
!973 = !DILocation(line: 166, column: 15, scope: !335, inlinedAt: !948, atomGroup: 9, atomRank: 1)
!974 = !DILocation(line: 167, column: 10, scope: !335, inlinedAt: !948, atomGroup: 10, atomRank: 2)
!975 = distinct !DIAssignID()
!976 = !DILocation(line: 0, scope: !378, inlinedAt: !977)
!977 = distinct !DILocation(line: 321, column: 13, scope: !946)
!978 = !DILocation(line: 173, column: 15, scope: !378, inlinedAt: !977, atomGroup: 2, atomRank: 1)
!979 = !DILocation(line: 174, column: 5, scope: !378, inlinedAt: !977)
!980 = !DILocation(line: 174, column: 15, scope: !378, inlinedAt: !977, atomGroup: 3, atomRank: 1)
!981 = !DILocation(line: 175, column: 10, scope: !378, inlinedAt: !977, atomGroup: 4, atomRank: 2)
!982 = !DILocation(line: 175, column: 10, scope: !378, inlinedAt: !977, atomGroup: 4, atomRank: 1)
!983 = distinct !DIAssignID()
!984 = !DILocation(line: 322, column: 13, scope: !946)
!985 = !DILocation(line: 0, scope: !395, inlinedAt: !986)
!986 = distinct !DILocation(line: 323, column: 13, scope: !946)
!987 = !DILocation(line: 180, column: 38, scope: !395, inlinedAt: !986)
!988 = !DILocation(line: 180, column: 43, scope: !395, inlinedAt: !986)
!989 = !DILocation(line: 180, column: 56, scope: !395, inlinedAt: !986, atomGroup: 1, atomRank: 3)
!990 = !DILocation(line: 180, column: 36, scope: !395, inlinedAt: !986, atomGroup: 1, atomRank: 2)
!991 = !DILocation(line: 180, column: 34, scope: !395, inlinedAt: !986, atomGroup: 1, atomRank: 1)
!992 = !DILocation(line: 319, column: 45, scope: !939, atomGroup: 27, atomRank: 2)
!993 = !DILocation(line: 319, column: 52, scope: !939, atomGroup: 28, atomRank: 2)
!994 = !DILocation(line: 319, column: 27, scope: !939, atomGroup: 25, atomRank: 1)
!995 = !DILocation(line: 319, column: 9, scope: !842, atomGroup: 26, atomRank: 1)
!996 = distinct !{!996, !944, !997}
!997 = !DILocation(line: 324, column: 9, scope: !842)
!998 = !DILocation(line: 54, column: 24, scope: !244, inlinedAt: !999)
!999 = distinct !DILocation(line: 325, column: 9, scope: !842)
!1000 = !DILocation(line: 0, scope: !244, inlinedAt: !999)
!1001 = !DILocation(line: 54, column: 19, scope: !244, inlinedAt: !999)
!1002 = !DILocation(line: 54, column: 5, scope: !244, inlinedAt: !999)
!1003 = !DILocation(line: 569, column: 33, scope: !1004, inlinedAt: !1005, atomGroup: 1, atomRank: 2)
!1004 = distinct !DISubprogram(name: "Font_Home", scope: !128, file: !128, line: 568, type: !688, scopeLine: 568, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!1005 = distinct !DILocation(line: 326, column: 9, scope: !842)
!1006 = !DILocation(line: 569, column: 19, scope: !1004, inlinedAt: !1005, atomGroup: 1, atomRank: 1)
!1007 = !DILocation(line: 570, column: 33, scope: !1004, inlinedAt: !1005, atomGroup: 2, atomRank: 2)
!1008 = !DILocation(line: 570, column: 19, scope: !1004, inlinedAt: !1005, atomGroup: 2, atomRank: 1)
!1009 = !DILocalVariable(name: "count", arg: 1, scope: !1010, file: !128, line: 1047, type: !26)
!1010 = distinct !DISubprogram(name: "Font_SetCmdCount", scope: !128, file: !128, line: 1047, type: !469, scopeLine: 1047, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1011, keyInstructions: true)
!1011 = !{!1009}
!1012 = !DILocation(line: 0, scope: !1010, inlinedAt: !1013)
!1013 = distinct !DILocation(line: 327, column: 9, scope: !842)
!1014 = !DILocation(line: 1048, column: 19, scope: !1010, inlinedAt: !1013, atomGroup: 1, atomRank: 1)
!1015 = !DILocation(line: 328, column: 5, scope: !842)
!1016 = !DILocation(line: 329, column: 1, scope: !824)
!1017 = !DILocation(line: 329, column: 1, scope: !824, atomGroup: 30, atomRank: 1)
!1018 = distinct !DISubprogram(name: "Font_DrawCmd", scope: !128, file: !128, line: 739, type: !336, scopeLine: 739, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1019, keyInstructions: true)
!1019 = !{!1020, !1021, !1022, !1023, !1024, !1025, !1026, !1027, !1028, !1029, !1030}
!1020 = !DILocalVariable(name: "pkt", arg: 1, scope: !1018, file: !128, line: 739, type: !60)
!1021 = !DILocalVariable(name: "cmd", arg: 2, scope: !1018, file: !128, line: 739, type: !114)
!1022 = !DILocalVariable(name: "saved", scope: !1018, file: !128, line: 740, type: !115)
!1023 = !DILocalVariable(name: "x", scope: !1018, file: !128, line: 741, type: !26)
!1024 = !DILocalVariable(name: "y", scope: !1018, file: !128, line: 742, type: !26)
!1025 = !DILocalVariable(name: "str", scope: !1018, file: !128, line: 743, type: !65)
!1026 = !DILocalVariable(name: "kind", scope: !1018, file: !128, line: 744, type: !26)
!1027 = !DILocalVariable(name: "vram", scope: !1018, file: !128, line: 745, type: !26)
!1028 = !DILocalVariable(name: "ch", scope: !1018, file: !128, line: 746, type: !7)
!1029 = !DILocalVariable(name: "div", scope: !1018, file: !128, line: 747, type: !26)
!1030 = !DILocalVariable(name: "i", scope: !1018, file: !128, line: 748, type: !26)
!1031 = distinct !DIAssignID()
!1032 = !DILocation(line: 0, scope: !1018)
!1033 = distinct !DIAssignID()
!1034 = distinct !DIAssignID()
!1035 = distinct !DIAssignID()
!1036 = !DILocation(line: 740, column: 5, scope: !1018)
!1037 = !DILocation(line: 741, column: 5, scope: !1018)
!1038 = !DILocation(line: 742, column: 5, scope: !1018)
!1039 = !DILocation(line: 743, column: 5, scope: !1018)
!1040 = !DILocation(line: 750, column: 14, scope: !1018)
!1041 = !DILocation(line: 750, column: 14, scope: !1018, atomGroup: 1, atomRank: 3)
!1042 = !DILocation(line: 750, column: 9, scope: !1018, atomGroup: 1, atomRank: 2)
!1043 = distinct !DIAssignID()
!1044 = !DILocation(line: 751, column: 14, scope: !1018)
!1045 = !DILocation(line: 751, column: 14, scope: !1018, atomGroup: 2, atomRank: 3)
!1046 = !DILocation(line: 751, column: 9, scope: !1018, atomGroup: 2, atomRank: 2)
!1047 = !DILocation(line: 751, column: 7, scope: !1018, atomGroup: 2, atomRank: 1)
!1048 = distinct !DIAssignID()
!1049 = !DILocation(line: 752, column: 17, scope: !1018, atomGroup: 3, atomRank: 2)
!1050 = !DILocation(line: 753, column: 17, scope: !1018)
!1051 = !DILocation(line: 753, column: 17, scope: !1018, atomGroup: 4, atomRank: 2)
!1052 = !DILocation(line: 754, column: 13, scope: !1053, atomGroup: 5, atomRank: 2)
!1053 = distinct !DILexicalBlock(scope: !1018, file: !128, line: 754, column: 9)
!1054 = !DILocation(line: 754, column: 13, scope: !1053, atomGroup: 5, atomRank: 1)
!1055 = !DILocation(line: 755, column: 17, scope: !1056, atomGroup: 6, atomRank: 1)
!1056 = distinct !DILexicalBlock(scope: !1053, file: !128, line: 754, column: 19)
!1057 = distinct !DIAssignID()
!1058 = !DILocation(line: 756, column: 9, scope: !1056, atomGroup: 7, atomRank: 1)
!1059 = !DILocation(line: 759, column: 48, scope: !1060)
!1060 = distinct !DILexicalBlock(scope: !1056, file: !128, line: 756, column: 23)
!1061 = !DILocation(line: 759, column: 48, scope: !1060, atomGroup: 8, atomRank: 3)
!1062 = !DILocation(line: 759, column: 19, scope: !1060, atomGroup: 8, atomRank: 2)
!1063 = !DILocation(line: 759, column: 17, scope: !1060, atomGroup: 8, atomRank: 1)
!1064 = distinct !DIAssignID()
!1065 = !DILocation(line: 760, column: 40, scope: !1060)
!1066 = !DILocation(line: 0, scope: !778, inlinedAt: !1067)
!1067 = distinct !DILocation(line: 760, column: 17, scope: !1060)
!1068 = !DILocation(line: 807, column: 18, scope: !778, inlinedAt: !1067)
!1069 = !DILocation(line: 807, column: 18, scope: !778, inlinedAt: !1067, atomGroup: 1, atomRank: 2)
!1070 = !DILocation(line: 807, column: 5, scope: !778, inlinedAt: !1067, atomGroup: 1, atomRank: 1)
!1071 = !DILocation(line: 809, column: 14, scope: !790, inlinedAt: !1067)
!1072 = !DILocation(line: 809, column: 41, scope: !790, inlinedAt: !1067)
!1073 = !DILocation(line: 809, column: 11, scope: !790, inlinedAt: !1067, atomGroup: 2, atomRank: 2)
!1074 = !DILocation(line: 810, column: 9, scope: !790, inlinedAt: !1067, atomGroup: 3, atomRank: 1)
!1075 = !DILocation(line: 814, column: 14, scope: !790, inlinedAt: !1067)
!1076 = !DILocation(line: 814, column: 11, scope: !790, inlinedAt: !1067, atomGroup: 4, atomRank: 2)
!1077 = !DILocation(line: 815, column: 9, scope: !790, inlinedAt: !1067, atomGroup: 5, atomRank: 1)
!1078 = !DILocation(line: 760, column: 15, scope: !1060, atomGroup: 9, atomRank: 1)
!1079 = distinct !DIAssignID()
!1080 = !DILocation(line: 761, column: 13, scope: !1060)
!1081 = !DILocation(line: 762, column: 31, scope: !1082, atomGroup: 10, atomRank: 1)
!1082 = distinct !DILexicalBlock(scope: !1083, file: !128, line: 762, column: 21)
!1083 = distinct !DILexicalBlock(scope: !1060, file: !128, line: 761, column: 16)
!1084 = !DILocation(line: 762, column: 39, scope: !1082)
!1085 = !DILocation(line: 762, column: 43, scope: !1082, atomGroup: 11, atomRank: 2)
!1086 = !DILocation(line: 762, column: 31, scope: !1082, atomGroup: 11, atomRank: 1)
!1087 = !DILocation(line: 763, column: 21, scope: !1088)
!1088 = distinct !DILexicalBlock(scope: !1082, file: !128, line: 762, column: 49)
!1089 = !DILocation(line: 764, column: 17, scope: !1088)
!1090 = !DILocation(line: 765, column: 42, scope: !1083)
!1091 = !DILocalVariable(name: "kind", arg: 1, scope: !1092, file: !128, line: 950, type: !26)
!1092 = distinct !DISubprogram(name: "Font_ReadChar", scope: !128, file: !128, line: 950, type: !1093, scopeLine: 950, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1095, keyInstructions: true)
!1093 = !DISubroutineType(types: !1094)
!1094 = !{!7, !26, !638}
!1095 = !{!1091, !1096}
!1096 = !DILocalVariable(name: "p", arg: 2, scope: !1092, file: !128, line: 950, type: !638)
!1097 = !DILocation(line: 0, scope: !1092, inlinedAt: !1098)
!1098 = distinct !DILocation(line: 765, column: 22, scope: !1083)
!1099 = !DILocation(line: 953, column: 16, scope: !1100, inlinedAt: !1098, atomGroup: 2, atomRank: 2)
!1100 = distinct !DILexicalBlock(scope: !1092, file: !128, line: 951, column: 19)
!1101 = !DILocation(line: 953, column: 9, scope: !1100, inlinedAt: !1098, atomGroup: 2, atomRank: 1)
!1102 = !DILocation(line: 951, column: 5, scope: !1092, inlinedAt: !1098, atomGroup: 1, atomRank: 1)
!1103 = !DILocation(line: 955, column: 16, scope: !1100, inlinedAt: !1098, atomGroup: 3, atomRank: 3)
!1104 = !DILocation(line: 955, column: 16, scope: !1100, inlinedAt: !1098, atomGroup: 3, atomRank: 2)
!1105 = !DILocation(line: 955, column: 9, scope: !1100, inlinedAt: !1098, atomGroup: 3, atomRank: 1)
!1106 = !DILocation(line: 957, column: 16, scope: !1100, inlinedAt: !1098, atomGroup: 4, atomRank: 2)
!1107 = !DILocation(line: 957, column: 9, scope: !1100, inlinedAt: !1098, atomGroup: 4, atomRank: 1)
!1108 = !DILocation(line: 0, scope: !1100, inlinedAt: !1098)
!1109 = !DILocation(line: 766, column: 49, scope: !1083, atomGroup: 13, atomRank: 2)
!1110 = !DILocation(line: 766, column: 21, scope: !1083, atomGroup: 13, atomRank: 1)
!1111 = distinct !DIAssignID()
!1112 = !DILocation(line: 767, column: 59, scope: !1060)
!1113 = !DILocation(line: 767, column: 23, scope: !1060)
!1114 = !DILocation(line: 767, column: 22, scope: !1060)
!1115 = !DILocation(line: 767, column: 13, scope: !1083, atomGroup: 15, atomRank: 1)
!1116 = distinct !{!1116, !1080, !1117}
!1117 = !DILocation(line: 767, column: 63, scope: !1060)
!1118 = !DILocation(line: 771, column: 23, scope: !1060)
!1119 = !DILocation(line: 771, column: 23, scope: !1060, atomGroup: 17, atomRank: 3)
!1120 = !DILocation(line: 771, column: 18, scope: !1060, atomGroup: 17, atomRank: 2)
!1121 = !DILocation(line: 0, scope: !778, inlinedAt: !1122)
!1122 = distinct !DILocation(line: 772, column: 17, scope: !1060)
!1123 = !DILocation(line: 807, column: 18, scope: !778, inlinedAt: !1122)
!1124 = !DILocation(line: 807, column: 18, scope: !778, inlinedAt: !1122, atomGroup: 1, atomRank: 2)
!1125 = !DILocation(line: 807, column: 5, scope: !778, inlinedAt: !1122, atomGroup: 1, atomRank: 1)
!1126 = !DILocation(line: 809, column: 14, scope: !790, inlinedAt: !1122)
!1127 = !DILocation(line: 809, column: 41, scope: !790, inlinedAt: !1122)
!1128 = !DILocation(line: 809, column: 11, scope: !790, inlinedAt: !1122, atomGroup: 2, atomRank: 2)
!1129 = !DILocation(line: 810, column: 9, scope: !790, inlinedAt: !1122, atomGroup: 3, atomRank: 1)
!1130 = !DILocation(line: 814, column: 14, scope: !790, inlinedAt: !1122)
!1131 = !DILocation(line: 814, column: 11, scope: !790, inlinedAt: !1122, atomGroup: 4, atomRank: 2)
!1132 = !DILocation(line: 815, column: 9, scope: !790, inlinedAt: !1122, atomGroup: 5, atomRank: 1)
!1133 = !DILocation(line: 772, column: 15, scope: !1060, atomGroup: 18, atomRank: 1)
!1134 = distinct !DIAssignID()
!1135 = !DILocation(line: 773, column: 13, scope: !1060)
!1136 = !DILocation(line: 774, column: 13, scope: !1060, atomGroup: 19, atomRank: 1)
!1137 = !DILocation(line: 0, scope: !778, inlinedAt: !1138)
!1138 = distinct !DILocation(line: 776, column: 17, scope: !1060)
!1139 = !DILocation(line: 807, column: 18, scope: !778, inlinedAt: !1138)
!1140 = !DILocation(line: 807, column: 18, scope: !778, inlinedAt: !1138, atomGroup: 1, atomRank: 2)
!1141 = !DILocation(line: 807, column: 5, scope: !778, inlinedAt: !1138, atomGroup: 1, atomRank: 1)
!1142 = !DILocation(line: 809, column: 14, scope: !790, inlinedAt: !1138)
!1143 = !DILocation(line: 809, column: 41, scope: !790, inlinedAt: !1138)
!1144 = !DILocation(line: 809, column: 11, scope: !790, inlinedAt: !1138, atomGroup: 2, atomRank: 2)
!1145 = !DILocation(line: 810, column: 9, scope: !790, inlinedAt: !1138, atomGroup: 3, atomRank: 1)
!1146 = !DILocation(line: 814, column: 14, scope: !790, inlinedAt: !1138)
!1147 = !DILocation(line: 814, column: 11, scope: !790, inlinedAt: !1138, atomGroup: 4, atomRank: 2)
!1148 = !DILocation(line: 815, column: 9, scope: !790, inlinedAt: !1138, atomGroup: 5, atomRank: 1)
!1149 = !DILocation(line: 776, column: 15, scope: !1060, atomGroup: 20, atomRank: 1)
!1150 = distinct !DIAssignID()
!1151 = !DILocation(line: 777, column: 35, scope: !1060)
!1152 = !DILocalVariable(name: "digits", arg: 1, scope: !1153, file: !128, line: 986, type: !26)
!1153 = distinct !DISubprogram(name: "Font_Pow10", scope: !128, file: !128, line: 986, type: !55, scopeLine: 986, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1154, keyInstructions: true)
!1154 = !{!1152, !1155, !1156}
!1155 = !DILocalVariable(name: "result", scope: !1153, file: !128, line: 987, type: !26)
!1156 = !DILocalVariable(name: "i", scope: !1153, file: !128, line: 988, type: !26)
!1157 = !DILocation(line: 0, scope: !1153, inlinedAt: !1158)
!1158 = distinct !DILocation(line: 777, column: 19, scope: !1060)
!1159 = !DILocation(line: 990, column: 19, scope: !1160, inlinedAt: !1158, atomGroup: 114, atomRank: 1)
!1160 = distinct !DILexicalBlock(scope: !1153, file: !128, line: 990, column: 5)
!1161 = !DILocation(line: 990, column: 5, scope: !1153, inlinedAt: !1158, atomGroup: 115, atomRank: 1)
!1162 = !DILocation(line: 777, column: 30, scope: !1060)
!1163 = !DILocation(line: 990, column: 5, scope: !1153, inlinedAt: !1158)
!1164 = !DILocation(line: 991, column: 16, scope: !1165, inlinedAt: !1158, atomGroup: 179, atomRank: 2)
!1165 = distinct !DILexicalBlock(scope: !1160, file: !128, line: 990, column: 34)
!1166 = !DILocation(line: 990, column: 5, scope: !1153, inlinedAt: !1158, atomGroup: 182, atomRank: 1)
!1167 = distinct !{!1167, !1163, !1168}
!1168 = !DILocation(line: 992, column: 5, scope: !1153, inlinedAt: !1158)
!1169 = !DILocation(line: 778, column: 27, scope: !1170, atomGroup: 127, atomRank: 1)
!1170 = distinct !DILexicalBlock(scope: !1060, file: !128, line: 778, column: 13)
!1171 = !DILocation(line: 778, column: 13, scope: !1060, atomGroup: 128, atomRank: 1)
!1172 = !DILocation(line: 990, column: 5, scope: !1153, inlinedAt: !1158, atomGroup: 4, atomRank: 1)
!1173 = !DILocation(line: 991, column: 16, scope: !1165, inlinedAt: !1158, atomGroup: 151, atomRank: 2)
!1174 = !DILocation(line: 990, column: 5, scope: !1153, inlinedAt: !1158, atomGroup: 154, atomRank: 1)
!1175 = distinct !{!1175, !1176}
!1176 = !{!"llvm.loop.unroll.disable"}
!1177 = !DILocation(line: 779, column: 55, scope: !1178)
!1178 = distinct !DILexicalBlock(scope: !1170, file: !128, line: 778, column: 47)
!1179 = !DILocation(line: 779, column: 59, scope: !1178)
!1180 = !DILocation(line: 779, column: 66, scope: !1178)
!1181 = !DILocation(line: 779, column: 49, scope: !1178)
!1182 = !DILocation(line: 779, column: 17, scope: !1178)
!1183 = !DILocation(line: 780, column: 21, scope: !1178, atomGroup: 25, atomRank: 2)
!1184 = !DILocation(line: 778, column: 43, scope: !1170, atomGroup: 26, atomRank: 2)
!1185 = !DILocation(line: 778, column: 34, scope: !1170)
!1186 = !DILocation(line: 778, column: 29, scope: !1170)
!1187 = !DILocation(line: 778, column: 27, scope: !1170, atomGroup: 23, atomRank: 1)
!1188 = !DILocation(line: 778, column: 13, scope: !1060, atomGroup: 24, atomRank: 1)
!1189 = distinct !{!1189, !1190, !1191}
!1190 = !DILocation(line: 778, column: 13, scope: !1060)
!1191 = !DILocation(line: 781, column: 13, scope: !1060)
!1192 = !DILocation(line: 785, column: 1, scope: !1018)
!1193 = !DILocation(line: 785, column: 1, scope: !1018, atomGroup: 29, atomRank: 1)
!1194 = !DILocation(line: 569, column: 33, scope: !1004, atomGroup: 1, atomRank: 2)
!1195 = !DILocation(line: 569, column: 19, scope: !1004, atomGroup: 1, atomRank: 1)
!1196 = !DILocation(line: 570, column: 33, scope: !1004, atomGroup: 2, atomRank: 2)
!1197 = !DILocation(line: 570, column: 19, scope: !1004, atomGroup: 2, atomRank: 1)
!1198 = !DILocation(line: 571, column: 1, scope: !1004, atomGroup: 3, atomRank: 1)
!1199 = !DILocation(line: 0, scope: !1010)
!1200 = !DILocation(line: 1048, column: 19, scope: !1010, atomGroup: 1, atomRank: 1)
!1201 = !DILocation(line: 1049, column: 1, scope: !1010, atomGroup: 2, atomRank: 1)
!1202 = distinct !DISubprogram(name: "Font_GetCmdCount", scope: !128, file: !128, line: 332, type: !1203, scopeLine: 332, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!1203 = !DISubroutineType(types: !1204)
!1204 = !{!26}
!1205 = !DILocation(line: 333, column: 12, scope: !1202, atomGroup: 1, atomRank: 2)
!1206 = !DILocation(line: 333, column: 5, scope: !1202, atomGroup: 1, atomRank: 1)
!1207 = distinct !DISubprogram(name: "Font_SetEnabled", scope: !128, file: !128, line: 337, type: !469, scopeLine: 337, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1208, keyInstructions: true)
!1208 = !{!1209}
!1209 = !DILocalVariable(name: "enabled", arg: 1, scope: !1207, file: !128, line: 337, type: !26)
!1210 = !DILocation(line: 0, scope: !1207)
!1211 = !DILocation(line: 338, column: 9, scope: !1212)
!1212 = distinct !DILexicalBlock(scope: !1207, file: !128, line: 338, column: 9)
!1213 = !DILocation(line: 338, column: 9, scope: !1212, atomGroup: 1, atomRank: 2)
!1214 = !DILocation(line: 338, column: 9, scope: !1212, atomGroup: 1, atomRank: 1)
!1215 = !DILocation(line: 339, column: 22, scope: !1216, atomGroup: 2, atomRank: 1)
!1216 = distinct !DILexicalBlock(scope: !1212, file: !128, line: 338, column: 21)
!1217 = !DILocation(line: 340, column: 5, scope: !1216)
!1218 = !DILocation(line: 341, column: 1, scope: !1207, atomGroup: 3, atomRank: 1)
!1219 = distinct !DISubprogram(name: "Font_IsEnabled", scope: !128, file: !128, line: 344, type: !1203, scopeLine: 344, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!1220 = !DILocation(line: 345, column: 12, scope: !1219, atomGroup: 1, atomRank: 2)
!1221 = !DILocation(line: 345, column: 5, scope: !1219, atomGroup: 1, atomRank: 1)
!1222 = distinct !DISubprogram(name: "Font_GetLineHeight", scope: !128, file: !128, line: 349, type: !1203, scopeLine: 349, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!1223 = !DILocation(line: 350, column: 12, scope: !1222, atomGroup: 1, atomRank: 2)
!1224 = !DILocation(line: 350, column: 5, scope: !1222, atomGroup: 1, atomRank: 1)
!1225 = distinct !DISubprogram(name: "Font_GetGlyphHeight", scope: !128, file: !128, line: 354, type: !1203, scopeLine: 354, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!1226 = !DILocation(line: 355, column: 12, scope: !1225, atomGroup: 1, atomRank: 2)
!1227 = !DILocation(line: 355, column: 5, scope: !1225, atomGroup: 1, atomRank: 1)
!1228 = distinct !DISubprogram(name: "Font_MeasureWidthEx", scope: !128, file: !128, line: 359, type: !1229, scopeLine: 359, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1231, keyInstructions: true)
!1229 = !DISubroutineType(types: !1230)
!1230 = !{!26, !638, !26, !63}
!1231 = !{!1232, !1233, !1234, !1235, !1261, !1262, !1263, !1264, !1265}
!1232 = !DILocalVariable(name: "str", arg: 1, scope: !1228, file: !128, line: 359, type: !638)
!1233 = !DILocalVariable(name: "kind", arg: 2, scope: !1228, file: !128, line: 359, type: !26)
!1234 = !DILocalVariable(name: "scale", arg: 3, scope: !1228, file: !128, line: 359, type: !63)
!1235 = !DILocalVariable(name: "style", scope: !1228, file: !128, line: 360, type: !1236)
!1236 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1237, size: 32)
!1237 = !DIDerivedType(tag: DW_TAG_typedef, name: "FontStyle", file: !11, line: 112, baseType: !1238)
!1238 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "FontStyle", file: !11, line: 90, size: 576, elements: !1239)
!1239 = !{!1240, !1241, !1242, !1243, !1244, !1245, !1246, !1247, !1248, !1249, !1250, !1251, !1252, !1253, !1254, !1255, !1256, !1257, !1258, !1259, !1260}
!1240 = !DIDerivedType(tag: DW_TAG_member, name: "scaleX", scope: !1238, file: !11, line: 91, baseType: !63, size: 32)
!1241 = !DIDerivedType(tag: DW_TAG_member, name: "scaleY", scope: !1238, file: !11, line: 92, baseType: !63, size: 32, offset: 32)
!1242 = !DIDerivedType(tag: DW_TAG_member, name: "scale", scope: !1238, file: !11, line: 93, baseType: !63, size: 32, offset: 64)
!1243 = !DIDerivedType(tag: DW_TAG_member, name: "color", scope: !1238, file: !11, line: 94, baseType: !85, size: 32, offset: 96)
!1244 = !DIDerivedType(tag: DW_TAG_member, name: "color2", scope: !1238, file: !11, line: 95, baseType: !85, size: 32, offset: 128)
!1245 = !DIDerivedType(tag: DW_TAG_member, name: "spacingX", scope: !1238, file: !11, line: 96, baseType: !26, size: 32, offset: 160)
!1246 = !DIDerivedType(tag: DW_TAG_member, name: "spacingY", scope: !1238, file: !11, line: 97, baseType: !26, size: 32, offset: 192)
!1247 = !DIDerivedType(tag: DW_TAG_member, name: "align", scope: !1238, file: !11, line: 98, baseType: !85, size: 32, offset: 224)
!1248 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !1238, file: !11, line: 99, baseType: !26, size: 32, offset: 256)
!1249 = !DIDerivedType(tag: DW_TAG_member, name: "shadowMode", scope: !1238, file: !11, line: 100, baseType: !85, size: 32, offset: 288)
!1250 = !DIDerivedType(tag: DW_TAG_member, name: "shadowColor", scope: !1238, file: !11, line: 101, baseType: !85, size: 32, offset: 320)
!1251 = !DIDerivedType(tag: DW_TAG_member, name: "shadowDx", scope: !1238, file: !11, line: 102, baseType: !7, size: 16, offset: 352)
!1252 = !DIDerivedType(tag: DW_TAG_member, name: "shadowDy", scope: !1238, file: !11, line: 103, baseType: !7, size: 16, offset: 368)
!1253 = !DIDerivedType(tag: DW_TAG_member, name: "clipX0", scope: !1238, file: !11, line: 104, baseType: !7, size: 16, offset: 384)
!1254 = !DIDerivedType(tag: DW_TAG_member, name: "clipY0", scope: !1238, file: !11, line: 105, baseType: !7, size: 16, offset: 400)
!1255 = !DIDerivedType(tag: DW_TAG_member, name: "clipX1", scope: !1238, file: !11, line: 106, baseType: !7, size: 16, offset: 416)
!1256 = !DIDerivedType(tag: DW_TAG_member, name: "clipY1", scope: !1238, file: !11, line: 107, baseType: !7, size: 16, offset: 432)
!1257 = !DIDerivedType(tag: DW_TAG_member, name: "userFlags", scope: !1238, file: !11, line: 108, baseType: !26, size: 32, offset: 448)
!1258 = !DIDerivedType(tag: DW_TAG_member, name: "begin", scope: !1238, file: !11, line: 109, baseType: !100, size: 32, offset: 480)
!1259 = !DIDerivedType(tag: DW_TAG_member, name: "tag", scope: !1238, file: !11, line: 110, baseType: !102, size: 32, offset: 512)
!1260 = !DIDerivedType(tag: DW_TAG_member, name: "tagArg", scope: !1238, file: !11, line: 111, baseType: !65, size: 32, offset: 544)
!1261 = !DILocalVariable(name: "max", scope: !1228, file: !128, line: 361, type: !26)
!1262 = !DILocalVariable(name: "width", scope: !1228, file: !128, line: 362, type: !26)
!1263 = !DILocalVariable(name: "gap", scope: !1228, file: !128, line: 363, type: !26)
!1264 = !DILocalVariable(name: "ch", scope: !1228, file: !128, line: 364, type: !7)
!1265 = !DILocalVariable(name: "glyph", scope: !1228, file: !128, line: 365, type: !44)
!1266 = !DILocation(line: 0, scope: !1228)
!1267 = !DILocation(line: 363, column: 15, scope: !1228)
!1268 = !DILocation(line: 363, column: 38, scope: !1228)
!1269 = !DILocation(line: 363, column: 29, scope: !1228, atomGroup: 4, atomRank: 2)
!1270 = !DILocation(line: 0, scope: !1100, inlinedAt: !1271)
!1271 = distinct !DILocation(line: 368, column: 14, scope: !1272)
!1272 = distinct !DILexicalBlock(scope: !1228, file: !128, line: 367, column: 15)
!1273 = !DILocation(line: 367, column: 5, scope: !1228)
!1274 = !DILocation(line: 951, column: 5, scope: !1092, inlinedAt: !1271, atomGroup: 1, atomRank: 1)
!1275 = !DILocation(line: 0, scope: !1092, inlinedAt: !1271)
!1276 = !DILocation(line: 953, column: 16, scope: !1100, inlinedAt: !1271, atomGroup: 2, atomRank: 2)
!1277 = !DILocation(line: 953, column: 9, scope: !1100, inlinedAt: !1271, atomGroup: 2, atomRank: 1)
!1278 = !DILocation(line: 955, column: 16, scope: !1100, inlinedAt: !1271, atomGroup: 3, atomRank: 3)
!1279 = !DILocation(line: 955, column: 16, scope: !1100, inlinedAt: !1271, atomGroup: 3, atomRank: 2)
!1280 = !DILocation(line: 955, column: 9, scope: !1100, inlinedAt: !1271, atomGroup: 3, atomRank: 1)
!1281 = !DILocation(line: 957, column: 16, scope: !1100, inlinedAt: !1271, atomGroup: 4, atomRank: 2)
!1282 = !DILocation(line: 957, column: 9, scope: !1100, inlinedAt: !1271, atomGroup: 4, atomRank: 1)
!1283 = !DILocation(line: 369, column: 41, scope: !1272, atomGroup: 6, atomRank: 3)
!1284 = !DILocation(line: 370, column: 16, scope: !1285, atomGroup: 7, atomRank: 1)
!1285 = distinct !DILexicalBlock(scope: !1272, file: !128, line: 370, column: 13)
!1286 = !DILocation(line: 374, column: 30, scope: !1287, atomGroup: 10, atomRank: 1)
!1287 = distinct !DILexicalBlock(scope: !1288, file: !128, line: 374, column: 17)
!1288 = distinct !DILexicalBlock(scope: !1289, file: !128, line: 373, column: 33)
!1289 = distinct !DILexicalBlock(scope: !1272, file: !128, line: 373, column: 13)
!1290 = !DILocation(line: 379, column: 21, scope: !1291, atomGroup: 13, atomRank: 3)
!1291 = distinct !DILexicalBlock(scope: !1289, file: !128, line: 378, column: 16)
!1292 = !DILocation(line: 379, column: 21, scope: !1291, atomGroup: 13, atomRank: 2)
!1293 = !DILocation(line: 380, column: 23, scope: !1294, atomGroup: 14, atomRank: 2)
!1294 = distinct !DILexicalBlock(scope: !1291, file: !128, line: 380, column: 17)
!1295 = !DILocation(line: 380, column: 23, scope: !1294, atomGroup: 14, atomRank: 1)
!1296 = !DILocation(line: 381, column: 46, scope: !1297)
!1297 = distinct !DILexicalBlock(scope: !1294, file: !128, line: 380, column: 29)
!1298 = !DILocation(line: 381, column: 48, scope: !1297)
!1299 = !DILocation(line: 381, column: 55, scope: !1297)
!1300 = !DILocation(line: 381, column: 32, scope: !1297)
!1301 = !DILocation(line: 381, column: 63, scope: !1297)
!1302 = !DILocation(line: 381, column: 79, scope: !1297)
!1303 = !DILocation(line: 381, column: 87, scope: !1297)
!1304 = !DILocation(line: 381, column: 26, scope: !1297)
!1305 = !DILocation(line: 381, column: 103, scope: !1297)
!1306 = !DILocation(line: 381, column: 23, scope: !1297, atomGroup: 15, atomRank: 2)
!1307 = !DILocation(line: 382, column: 25, scope: !1308, atomGroup: 16, atomRank: 1)
!1308 = distinct !DILexicalBlock(scope: !1297, file: !128, line: 382, column: 21)
!1309 = !DILocation(line: 388, column: 16, scope: !1228, atomGroup: 19, atomRank: 2)
!1310 = !DILocation(line: 388, column: 5, scope: !1228, atomGroup: 19, atomRank: 1)
!1311 = !DILocation(line: 0, scope: !1092)
!1312 = !DILocation(line: 0, scope: !1100)
!1313 = !DILocation(line: 951, column: 5, scope: !1092, atomGroup: 1, atomRank: 1)
!1314 = !DILocation(line: 953, column: 16, scope: !1100, atomGroup: 2, atomRank: 2)
!1315 = !DILocation(line: 953, column: 9, scope: !1100, atomGroup: 2, atomRank: 1)
!1316 = !DILocation(line: 955, column: 16, scope: !1100, atomGroup: 3, atomRank: 3)
!1317 = !DILocation(line: 955, column: 16, scope: !1100, atomGroup: 3, atomRank: 2)
!1318 = !DILocation(line: 955, column: 9, scope: !1100, atomGroup: 3, atomRank: 1)
!1319 = !DILocation(line: 957, column: 16, scope: !1100, atomGroup: 4, atomRank: 2)
!1320 = !DILocation(line: 957, column: 9, scope: !1100, atomGroup: 4, atomRank: 1)
!1321 = !DILocation(line: 959, column: 1, scope: !1092, atomGroup: 5, atomRank: 1)
!1322 = distinct !DISubprogram(name: "Font_CharSize", scope: !128, file: !128, line: 932, type: !55, scopeLine: 932, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1323, keyInstructions: true)
!1323 = !{!1324, !1325}
!1324 = !DILocalVariable(name: "kind", arg: 1, scope: !1322, file: !128, line: 932, type: !26)
!1325 = !DILocalVariable(name: "size", scope: !1322, file: !128, line: 933, type: !26)
!1326 = !DILocation(line: 0, scope: !1322)
!1327 = !DILocation(line: 935, column: 5, scope: !1322, atomGroup: 1, atomRank: 1)
!1328 = !DILocation(line: 946, column: 5, scope: !1322, atomGroup: 9, atomRank: 1)
!1329 = distinct !DISubprogram(name: "Font_FindGlyph", scope: !128, file: !128, line: 997, type: !1330, scopeLine: 997, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1334, keyInstructions: true)
!1330 = !DISubroutineType(types: !1331)
!1331 = !{!1332, !7, !1333}
!1332 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !45, size: 64)
!1333 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !546, size: 64)
!1334 = !{!1335, !1336, !1337, !1338, !1339}
!1335 = !DILocalVariable(name: "ch", arg: 1, scope: !1329, file: !128, line: 997, type: !7)
!1336 = !DILocalVariable(name: "slotOut", arg: 2, scope: !1329, file: !128, line: 997, type: !1333)
!1337 = !DILocalVariable(name: "glyph", scope: !1329, file: !128, line: 998, type: !44)
!1338 = !DILocalVariable(name: "slot", scope: !1329, file: !128, line: 999, type: !546)
!1339 = !DILocalVariable(name: "i", scope: !1329, file: !128, line: 1000, type: !26)
!1340 = !DILocation(line: 0, scope: !1329)
!1341 = !DILocation(line: 999, column: 38, scope: !1329, atomGroup: 2, atomRank: 2)
!1342 = !DILocation(line: 1002, column: 5, scope: !1329, atomGroup: 111, atomRank: 1)
!1343 = !DILocation(line: 1003, column: 19, scope: !1344)
!1344 = distinct !DILexicalBlock(scope: !1345, file: !128, line: 1003, column: 13)
!1345 = distinct !DILexicalBlock(scope: !1346, file: !128, line: 1002, column: 37)
!1346 = distinct !DILexicalBlock(scope: !1329, file: !128, line: 1002, column: 5)
!1347 = !DILocation(line: 1003, column: 24, scope: !1344, atomGroup: 6, atomRank: 2)
!1348 = !DILocation(line: 1003, column: 24, scope: !1344, atomGroup: 6, atomRank: 1)
!1349 = !DILocalVariable(name: "slot", arg: 1, scope: !1350, file: !128, line: 1020, type: !410)
!1350 = distinct !DISubprogram(name: "Font_SearchGlyph", scope: !128, file: !128, line: 1020, type: !1351, scopeLine: 1020, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1353, keyInstructions: true)
!1351 = !DISubroutineType(types: !1352)
!1352 = !{!1332, !410, !7}
!1353 = !{!1349, !1354, !1355, !1356, !1357, !1358, !1359}
!1354 = !DILocalVariable(name: "ch", arg: 2, scope: !1350, file: !128, line: 1020, type: !7)
!1355 = !DILocalVariable(name: "lo", scope: !1350, file: !128, line: 1021, type: !26)
!1356 = !DILocalVariable(name: "hi", scope: !1350, file: !128, line: 1022, type: !26)
!1357 = !DILocalVariable(name: "glyphs", scope: !1350, file: !128, line: 1023, type: !44)
!1358 = !DILocalVariable(name: "glyph", scope: !1350, file: !128, line: 1024, type: !44)
!1359 = !DILocalVariable(name: "mid", scope: !1350, file: !128, line: 1025, type: !26)
!1360 = !DILocation(line: 0, scope: !1350, inlinedAt: !1361)
!1361 = distinct !DILocation(line: 1004, column: 21, scope: !1362)
!1362 = distinct !DILexicalBlock(scope: !1344, file: !128, line: 1003, column: 30)
!1363 = !DILocation(line: 1022, column: 26, scope: !1350, inlinedAt: !1361)
!1364 = !DILocation(line: 1027, column: 15, scope: !1350, inlinedAt: !1361, atomGroup: 107, atomRank: 1)
!1365 = !DILocation(line: 1027, column: 5, scope: !1350, inlinedAt: !1361, atomGroup: 108, atomRank: 1)
!1366 = !DILocation(line: 1022, column: 37, scope: !1350, inlinedAt: !1361, atomGroup: 2, atomRank: 2)
!1367 = !DILocation(line: 1023, column: 53, scope: !1350, inlinedAt: !1361)
!1368 = !DILocation(line: 1023, column: 53, scope: !1350, inlinedAt: !1361, atomGroup: 3, atomRank: 2)
!1369 = !DILocation(line: 1028, column: 24, scope: !1370, inlinedAt: !1361)
!1370 = distinct !DILexicalBlock(scope: !1350, file: !128, line: 1027, column: 22)
!1371 = !DILocation(line: 1028, column: 30, scope: !1370, inlinedAt: !1361)
!1372 = !DILocation(line: 1028, column: 18, scope: !1370, inlinedAt: !1361, atomGroup: 6, atomRank: 2)
!1373 = !DILocation(line: 1029, column: 51, scope: !1370, inlinedAt: !1361)
!1374 = !DILocation(line: 1029, column: 71, scope: !1370, inlinedAt: !1361, atomGroup: 7, atomRank: 4)
!1375 = !DILocation(line: 1029, column: 17, scope: !1370, inlinedAt: !1361, atomGroup: 7, atomRank: 2)
!1376 = !DILocation(line: 1030, column: 20, scope: !1377, inlinedAt: !1361)
!1377 = distinct !DILexicalBlock(scope: !1370, file: !128, line: 1030, column: 13)
!1378 = !DILocation(line: 1030, column: 25, scope: !1377, inlinedAt: !1361, atomGroup: 8, atomRank: 2)
!1379 = !DILocation(line: 1030, column: 25, scope: !1377, inlinedAt: !1361, atomGroup: 8, atomRank: 1)
!1380 = !DILocation(line: 1031, column: 22, scope: !1381, inlinedAt: !1361, atomGroup: 9, atomRank: 2)
!1381 = distinct !DILexicalBlock(scope: !1377, file: !128, line: 1030, column: 31)
!1382 = !DILocation(line: 1032, column: 9, scope: !1381, inlinedAt: !1361)
!1383 = !DILocation(line: 1032, column: 23, scope: !1384, inlinedAt: !1361, atomGroup: 10, atomRank: 2)
!1384 = distinct !DILexicalBlock(scope: !1377, file: !128, line: 1032, column: 20)
!1385 = !DILocation(line: 1032, column: 23, scope: !1384, inlinedAt: !1361, atomGroup: 10, atomRank: 1)
!1386 = !DILocation(line: 1033, column: 22, scope: !1387, inlinedAt: !1361, atomGroup: 11, atomRank: 2)
!1387 = distinct !DILexicalBlock(scope: !1384, file: !128, line: 1032, column: 38)
!1388 = !DILocation(line: 1034, column: 9, scope: !1387, inlinedAt: !1361)
!1389 = !DILocation(line: 1035, column: 20, scope: !1390, inlinedAt: !1361, atomGroup: 13, atomRank: 2)
!1390 = distinct !DILexicalBlock(scope: !1391, file: !128, line: 1034, column: 39)
!1391 = distinct !DILexicalBlock(scope: !1384, file: !128, line: 1034, column: 20)
!1392 = !DILocation(line: 1035, column: 13, scope: !1390, inlinedAt: !1361, atomGroup: 13, atomRank: 1)
!1393 = !DILocation(line: 1027, column: 15, scope: !1350, inlinedAt: !1361, atomGroup: 4, atomRank: 1)
!1394 = !DILocation(line: 1027, column: 5, scope: !1350, inlinedAt: !1361, atomGroup: 5, atomRank: 1)
!1395 = distinct !{!1395, !1396, !1397}
!1396 = !DILocation(line: 1027, column: 5, scope: !1350, inlinedAt: !1361)
!1397 = !DILocation(line: 1037, column: 5, scope: !1350, inlinedAt: !1361)
!1398 = !DILocation(line: 1004, column: 21, scope: !1362, atomGroup: 7, atomRank: 2)
!1399 = !DILocation(line: 1005, column: 23, scope: !1400, atomGroup: 8, atomRank: 2)
!1400 = distinct !DILexicalBlock(scope: !1362, file: !128, line: 1005, column: 17)
!1401 = !DILocation(line: 1005, column: 23, scope: !1400, atomGroup: 8, atomRank: 1)
!1402 = !DILocation(line: 1006, column: 29, scope: !1403, atomGroup: 9, atomRank: 2)
!1403 = distinct !DILexicalBlock(scope: !1404, file: !128, line: 1006, column: 21)
!1404 = distinct !DILexicalBlock(scope: !1400, file: !128, line: 1005, column: 29)
!1405 = !DILocation(line: 1006, column: 29, scope: !1403, atomGroup: 9, atomRank: 1)
!1406 = !DILocation(line: 1002, column: 25, scope: !1346, atomGroup: 12, atomRank: 2)
!1407 = !DILocation(line: 1002, column: 33, scope: !1346, atomGroup: 13, atomRank: 2)
!1408 = !DILocation(line: 1002, column: 19, scope: !1346, atomGroup: 4, atomRank: 1)
!1409 = !DILocation(line: 1002, column: 5, scope: !1329, atomGroup: 5, atomRank: 1)
!1410 = distinct !{!1410, !1411, !1412}
!1411 = !DILocation(line: 1002, column: 5, scope: !1329)
!1412 = !DILocation(line: 1012, column: 5, scope: !1329)
!1413 = !DILocation(line: 1013, column: 20, scope: !1414, atomGroup: 15, atomRank: 1)
!1414 = distinct !DILexicalBlock(scope: !1329, file: !128, line: 1013, column: 9)
!1415 = !DILocation(line: 0, scope: !1329, inlinedAt: !1416)
!1416 = distinct !DILocation(line: 1014, column: 17, scope: !1417)
!1417 = distinct !DILexicalBlock(scope: !1414, file: !128, line: 1013, column: 35)
!1418 = !DILocation(line: 1003, column: 19, scope: !1344, inlinedAt: !1416)
!1419 = !DILocation(line: 1003, column: 24, scope: !1344, inlinedAt: !1416, atomGroup: 6, atomRank: 2)
!1420 = !DILocation(line: 1003, column: 24, scope: !1344, inlinedAt: !1416, atomGroup: 6, atomRank: 1)
!1421 = !DILocation(line: 0, scope: !1350, inlinedAt: !1422)
!1422 = distinct !DILocation(line: 1004, column: 21, scope: !1362, inlinedAt: !1416)
!1423 = !DILocation(line: 1022, column: 26, scope: !1350, inlinedAt: !1422)
!1424 = !DILocation(line: 1027, column: 15, scope: !1350, inlinedAt: !1422, atomGroup: 107, atomRank: 1)
!1425 = !DILocation(line: 1027, column: 5, scope: !1350, inlinedAt: !1422, atomGroup: 108, atomRank: 1)
!1426 = !DILocation(line: 1022, column: 37, scope: !1350, inlinedAt: !1422, atomGroup: 2, atomRank: 2)
!1427 = !DILocation(line: 1023, column: 53, scope: !1350, inlinedAt: !1422)
!1428 = !DILocation(line: 1023, column: 53, scope: !1350, inlinedAt: !1422, atomGroup: 3, atomRank: 2)
!1429 = !DILocation(line: 1028, column: 24, scope: !1370, inlinedAt: !1422)
!1430 = !DILocation(line: 1028, column: 30, scope: !1370, inlinedAt: !1422)
!1431 = !DILocation(line: 1028, column: 18, scope: !1370, inlinedAt: !1422, atomGroup: 6, atomRank: 2)
!1432 = !DILocation(line: 1029, column: 51, scope: !1370, inlinedAt: !1422)
!1433 = !DILocation(line: 1029, column: 71, scope: !1370, inlinedAt: !1422, atomGroup: 7, atomRank: 4)
!1434 = !DILocation(line: 1029, column: 17, scope: !1370, inlinedAt: !1422, atomGroup: 7, atomRank: 2)
!1435 = !DILocation(line: 1030, column: 20, scope: !1377, inlinedAt: !1422)
!1436 = !DILocation(line: 1030, column: 25, scope: !1377, inlinedAt: !1422, atomGroup: 8, atomRank: 2)
!1437 = !DILocation(line: 1030, column: 25, scope: !1377, inlinedAt: !1422, atomGroup: 8, atomRank: 1)
!1438 = !DILocation(line: 1031, column: 22, scope: !1381, inlinedAt: !1422, atomGroup: 9, atomRank: 2)
!1439 = !DILocation(line: 1032, column: 9, scope: !1381, inlinedAt: !1422)
!1440 = !DILocation(line: 1032, column: 23, scope: !1384, inlinedAt: !1422, atomGroup: 10, atomRank: 2)
!1441 = !DILocation(line: 1032, column: 23, scope: !1384, inlinedAt: !1422, atomGroup: 10, atomRank: 1)
!1442 = !DILocation(line: 1033, column: 22, scope: !1387, inlinedAt: !1422, atomGroup: 11, atomRank: 2)
!1443 = !DILocation(line: 1034, column: 9, scope: !1387, inlinedAt: !1422)
!1444 = !DILocation(line: 1035, column: 20, scope: !1390, inlinedAt: !1422, atomGroup: 13, atomRank: 2)
!1445 = !DILocation(line: 1035, column: 13, scope: !1390, inlinedAt: !1422, atomGroup: 13, atomRank: 1)
!1446 = !DILocation(line: 1027, column: 15, scope: !1350, inlinedAt: !1422, atomGroup: 4, atomRank: 1)
!1447 = !DILocation(line: 1027, column: 5, scope: !1350, inlinedAt: !1422, atomGroup: 5, atomRank: 1)
!1448 = distinct !{!1448, !1449, !1450}
!1449 = !DILocation(line: 1027, column: 5, scope: !1350, inlinedAt: !1422)
!1450 = !DILocation(line: 1037, column: 5, scope: !1350, inlinedAt: !1422)
!1451 = !DILocation(line: 1004, column: 21, scope: !1362, inlinedAt: !1416, atomGroup: 7, atomRank: 2)
!1452 = !DILocation(line: 1005, column: 23, scope: !1400, inlinedAt: !1416, atomGroup: 8, atomRank: 2)
!1453 = !DILocation(line: 1005, column: 23, scope: !1400, inlinedAt: !1416, atomGroup: 8, atomRank: 1)
!1454 = !DILocation(line: 1006, column: 29, scope: !1403, inlinedAt: !1416, atomGroup: 9, atomRank: 2)
!1455 = !DILocation(line: 1006, column: 29, scope: !1403, inlinedAt: !1416, atomGroup: 9, atomRank: 1)
!1456 = !DILocation(line: 1002, column: 25, scope: !1346, inlinedAt: !1416, atomGroup: 12, atomRank: 2)
!1457 = !DILocation(line: 1002, column: 33, scope: !1346, inlinedAt: !1416, atomGroup: 13, atomRank: 2)
!1458 = !DILocation(line: 1002, column: 19, scope: !1346, inlinedAt: !1416, atomGroup: 4, atomRank: 1)
!1459 = !DILocation(line: 1002, column: 5, scope: !1329, inlinedAt: !1416, atomGroup: 5, atomRank: 1)
!1460 = distinct !{!1460, !1461, !1462}
!1461 = !DILocation(line: 1002, column: 5, scope: !1329, inlinedAt: !1416)
!1462 = !DILocation(line: 1012, column: 5, scope: !1329, inlinedAt: !1416)
!1463 = !DILocation(line: 1016, column: 12, scope: !1329, atomGroup: 19, atomRank: 2)
!1464 = !DILocation(line: 1016, column: 5, scope: !1329, atomGroup: 19, atomRank: 1)
!1465 = distinct !DISubprogram(name: "Font_GetWidth", scope: !128, file: !128, line: 392, type: !1466, scopeLine: 392, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1469, keyInstructions: true)
!1466 = !DISubroutineType(types: !1467)
!1467 = !{!26, !1468}
!1468 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!1469 = !{!1470}
!1470 = !DILocalVariable(name: "str", arg: 1, scope: !1465, file: !128, line: 392, type: !1468)
!1471 = !DILocation(line: 0, scope: !1465)
!1472 = !DILocation(line: 393, column: 12, scope: !1465, atomGroup: 1, atomRank: 2)
!1473 = !DILocation(line: 393, column: 5, scope: !1465, atomGroup: 1, atomRank: 1)
!1474 = distinct !DISubprogram(name: "Font_GetWidthAscii", scope: !128, file: !128, line: 397, type: !1475, scopeLine: 397, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1479, keyInstructions: true)
!1475 = !DISubroutineType(types: !1476)
!1476 = !{!26, !1477}
!1477 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1478, size: 64)
!1478 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!1479 = !{!1480}
!1480 = !DILocalVariable(name: "str", arg: 1, scope: !1474, file: !128, line: 397, type: !1477)
!1481 = !DILocation(line: 0, scope: !1474)
!1482 = !DILocation(line: 398, column: 12, scope: !1474, atomGroup: 1, atomRank: 2)
!1483 = !DILocation(line: 398, column: 5, scope: !1474, atomGroup: 1, atomRank: 1)
!1484 = distinct !DISubprogram(name: "Font_FitScale", scope: !128, file: !128, line: 402, type: !1485, scopeLine: 402, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1487, keyInstructions: true)
!1485 = !DISubroutineType(types: !1486)
!1486 = !{!63, !1468, !26}
!1487 = !{!1488, !1489, !1490, !1491}
!1488 = !DILocalVariable(name: "str", arg: 1, scope: !1484, file: !128, line: 402, type: !1468)
!1489 = !DILocalVariable(name: "width", arg: 2, scope: !1484, file: !128, line: 402, type: !26)
!1490 = !DILocalVariable(name: "step", scope: !1484, file: !128, line: 403, type: !63)
!1491 = !DILocalVariable(name: "scale", scope: !1484, file: !128, line: 404, type: !63)
!1492 = !DILocation(line: 0, scope: !1484)
!1493 = !DILocation(line: 406, column: 5, scope: !1484, atomGroup: 137, atomRank: 1)
!1494 = !DILocation(line: 407, column: 13, scope: !1495)
!1495 = distinct !DILexicalBlock(scope: !1496, file: !128, line: 407, column: 13)
!1496 = distinct !DILexicalBlock(scope: !1484, file: !128, line: 406, column: 26)
!1497 = !DILocation(line: 407, column: 48, scope: !1495, atomGroup: 5, atomRank: 2)
!1498 = !DILocation(line: 407, column: 48, scope: !1495, atomGroup: 5, atomRank: 1)
!1499 = !DILocation(line: 410, column: 15, scope: !1496, atomGroup: 7, atomRank: 2)
!1500 = !DILocation(line: 406, column: 17, scope: !1484, atomGroup: 3, atomRank: 1)
!1501 = !DILocation(line: 406, column: 5, scope: !1484, atomGroup: 4, atomRank: 1)
!1502 = distinct !{!1502, !1503, !1504}
!1503 = !DILocation(line: 406, column: 5, scope: !1484)
!1504 = !DILocation(line: 411, column: 5, scope: !1484)
!1505 = !DILocation(line: 412, column: 5, scope: !1484, atomGroup: 9, atomRank: 1)
!1506 = distinct !DISubprogram(name: "Font_CountLinesEx", scope: !128, file: !128, line: 416, type: !1507, scopeLine: 416, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1509, keyInstructions: true)
!1507 = !DISubroutineType(types: !1508)
!1508 = !{!26, !638, !26}
!1509 = !{!1510, !1511, !1512, !1513}
!1510 = !DILocalVariable(name: "str", arg: 1, scope: !1506, file: !128, line: 416, type: !638)
!1511 = !DILocalVariable(name: "kind", arg: 2, scope: !1506, file: !128, line: 416, type: !26)
!1512 = !DILocalVariable(name: "lines", scope: !1506, file: !128, line: 417, type: !26)
!1513 = !DILocalVariable(name: "ch", scope: !1506, file: !128, line: 418, type: !7)
!1514 = !DILocation(line: 0, scope: !1506)
!1515 = !DILocation(line: 0, scope: !1100, inlinedAt: !1516)
!1516 = distinct !DILocation(line: 421, column: 14, scope: !1517)
!1517 = distinct !DILexicalBlock(scope: !1518, file: !128, line: 420, column: 14)
!1518 = distinct !DILexicalBlock(scope: !1506, file: !128, line: 420, column: 5)
!1519 = !DILocation(line: 420, column: 5, scope: !1506)
!1520 = !DILocation(line: 0, scope: !1092, inlinedAt: !1516)
!1521 = !DILocation(line: 951, column: 5, scope: !1092, inlinedAt: !1516, atomGroup: 1, atomRank: 1)
!1522 = !DILocation(line: 953, column: 16, scope: !1100, inlinedAt: !1516, atomGroup: 2, atomRank: 2)
!1523 = !DILocation(line: 953, column: 9, scope: !1100, inlinedAt: !1516, atomGroup: 2, atomRank: 1)
!1524 = !DILocation(line: 955, column: 16, scope: !1100, inlinedAt: !1516, atomGroup: 3, atomRank: 3)
!1525 = !DILocation(line: 955, column: 16, scope: !1100, inlinedAt: !1516, atomGroup: 3, atomRank: 2)
!1526 = !DILocation(line: 955, column: 9, scope: !1100, inlinedAt: !1516, atomGroup: 3, atomRank: 1)
!1527 = !DILocation(line: 957, column: 16, scope: !1100, inlinedAt: !1516, atomGroup: 4, atomRank: 2)
!1528 = !DILocation(line: 957, column: 9, scope: !1100, inlinedAt: !1516, atomGroup: 4, atomRank: 1)
!1529 = !DILocation(line: 423, column: 16, scope: !1530, atomGroup: 4, atomRank: 2)
!1530 = distinct !DILexicalBlock(scope: !1517, file: !128, line: 423, column: 13)
!1531 = !DILocation(line: 423, column: 16, scope: !1530, atomGroup: 4, atomRank: 1)
!1532 = !DILocation(line: 422, column: 41, scope: !1517, atomGroup: 3, atomRank: 3)
!1533 = !DILocation(line: 0, scope: !748, inlinedAt: !1534)
!1534 = distinct !DILocation(line: 426, column: 13, scope: !1535)
!1535 = distinct !DILexicalBlock(scope: !1517, file: !128, line: 426, column: 13)
!1536 = !DILocation(line: 965, column: 12, scope: !756, inlinedAt: !1534, atomGroup: 2, atomRank: 2)
!1537 = !DILocation(line: 426, column: 13, scope: !1535, atomGroup: 6, atomRank: 1)
!1538 = !DILocation(line: 420, column: 5, scope: !1518, atomGroup: 8, atomRank: 1)
!1539 = distinct !{!1539, !1519, !1540}
!1540 = !DILocation(line: 429, column: 5, scope: !1506)
!1541 = !DILocation(line: 430, column: 5, scope: !1506, atomGroup: 10, atomRank: 1)
!1542 = distinct !DISubprogram(name: "Font_GetHeight", scope: !128, file: !128, line: 434, type: !1466, scopeLine: 434, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1543, keyInstructions: true)
!1543 = !{!1544, !1545, !1546}
!1544 = !DILocalVariable(name: "str", arg: 1, scope: !1542, file: !128, line: 434, type: !1468)
!1545 = !DILocalVariable(name: "style", scope: !1542, file: !128, line: 435, type: !1236)
!1546 = !DILocalVariable(name: "lines", scope: !1542, file: !128, line: 436, type: !26)
!1547 = !DILocation(line: 0, scope: !1542)
!1548 = !DILocation(line: 0, scope: !1506, inlinedAt: !1549)
!1549 = distinct !DILocation(line: 436, column: 17, scope: !1542)
!1550 = !DILocation(line: 0, scope: !1100, inlinedAt: !1551)
!1551 = distinct !DILocation(line: 421, column: 14, scope: !1517, inlinedAt: !1549)
!1552 = !DILocation(line: 0, scope: !1092, inlinedAt: !1551)
!1553 = !DILocation(line: 953, column: 16, scope: !1100, inlinedAt: !1551, atomGroup: 138, atomRank: 2)
!1554 = !DILocation(line: 423, column: 16, scope: !1530, inlinedAt: !1549, atomGroup: 139, atomRank: 2)
!1555 = !DILocation(line: 423, column: 16, scope: !1530, inlinedAt: !1549, atomGroup: 139, atomRank: 1)
!1556 = !DILocation(line: 422, column: 41, scope: !1517, inlinedAt: !1549, atomGroup: 3, atomRank: 3)
!1557 = !DILocation(line: 0, scope: !748, inlinedAt: !1558)
!1558 = distinct !DILocation(line: 426, column: 13, scope: !1535, inlinedAt: !1549)
!1559 = !DILocation(line: 965, column: 12, scope: !756, inlinedAt: !1558, atomGroup: 2, atomRank: 2)
!1560 = !DILocation(line: 426, column: 13, scope: !1535, inlinedAt: !1549, atomGroup: 6, atomRank: 1)
!1561 = !DILocation(line: 953, column: 16, scope: !1100, inlinedAt: !1551, atomGroup: 2, atomRank: 2)
!1562 = !DILocation(line: 423, column: 16, scope: !1530, inlinedAt: !1549, atomGroup: 4, atomRank: 2)
!1563 = !DILocation(line: 423, column: 16, scope: !1530, inlinedAt: !1549, atomGroup: 4, atomRank: 1)
!1564 = distinct !{!1564, !1565, !1566}
!1565 = !DILocation(line: 420, column: 5, scope: !1506, inlinedAt: !1549)
!1566 = !DILocation(line: 429, column: 5, scope: !1506, inlinedAt: !1549)
!1567 = !DILocation(line: 355, column: 12, scope: !1225, inlinedAt: !1568, atomGroup: 1, atomRank: 2)
!1568 = distinct !DILocation(line: 438, column: 32, scope: !1542)
!1569 = !DILocation(line: 438, column: 27, scope: !1542)
!1570 = !DILocation(line: 438, column: 63, scope: !1542)
!1571 = !DILocation(line: 438, column: 54, scope: !1542)
!1572 = !DILocation(line: 438, column: 79, scope: !1542)
!1573 = !DILocation(line: 438, column: 70, scope: !1542)
!1574 = !DILocation(line: 438, column: 21, scope: !1542)
!1575 = !DILocation(line: 438, column: 95, scope: !1542)
!1576 = !DILocation(line: 438, column: 86, scope: !1542)
!1577 = !DILocation(line: 438, column: 18, scope: !1542)
!1578 = !DILocation(line: 438, column: 105, scope: !1542, atomGroup: 4, atomRank: 2)
!1579 = !DILocation(line: 438, column: 5, scope: !1542, atomGroup: 4, atomRank: 1)
!1580 = distinct !DISubprogram(name: "Font_GetHeightAscii", scope: !128, file: !128, line: 443, type: !1475, scopeLine: 443, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1581, keyInstructions: true)
!1581 = !{!1582, !1583}
!1582 = !DILocalVariable(name: "str", arg: 1, scope: !1580, file: !128, line: 443, type: !1477)
!1583 = !DILocalVariable(name: "lines", scope: !1580, file: !128, line: 444, type: !26)
!1584 = !DILocation(line: 0, scope: !1580)
!1585 = !DILocation(line: 0, scope: !1506, inlinedAt: !1586)
!1586 = distinct !DILocation(line: 444, column: 17, scope: !1580)
!1587 = !DILocation(line: 0, scope: !1100, inlinedAt: !1588)
!1588 = distinct !DILocation(line: 421, column: 14, scope: !1517, inlinedAt: !1586)
!1589 = !DILocation(line: 0, scope: !1092, inlinedAt: !1588)
!1590 = !DILocation(line: 955, column: 16, scope: !1100, inlinedAt: !1588, atomGroup: 140, atomRank: 3)
!1591 = !DILocation(line: 423, column: 16, scope: !1530, inlinedAt: !1586, atomGroup: 141, atomRank: 2)
!1592 = !DILocation(line: 423, column: 16, scope: !1530, inlinedAt: !1586, atomGroup: 141, atomRank: 1)
!1593 = !DILocation(line: 422, column: 41, scope: !1517, inlinedAt: !1586, atomGroup: 3, atomRank: 3)
!1594 = !DILocation(line: 0, scope: !748, inlinedAt: !1595)
!1595 = distinct !DILocation(line: 426, column: 13, scope: !1535, inlinedAt: !1586)
!1596 = !DILocation(line: 965, column: 12, scope: !756, inlinedAt: !1595, atomGroup: 2, atomRank: 2)
!1597 = !DILocation(line: 426, column: 13, scope: !1535, inlinedAt: !1586, atomGroup: 6, atomRank: 1)
!1598 = !DILocation(line: 955, column: 16, scope: !1100, inlinedAt: !1588, atomGroup: 3, atomRank: 3)
!1599 = !DILocation(line: 423, column: 16, scope: !1530, inlinedAt: !1586, atomGroup: 4, atomRank: 2)
!1600 = !DILocation(line: 423, column: 16, scope: !1530, inlinedAt: !1586, atomGroup: 4, atomRank: 1)
!1601 = distinct !{!1601, !1602, !1603}
!1602 = !DILocation(line: 420, column: 5, scope: !1506, inlinedAt: !1586)
!1603 = !DILocation(line: 429, column: 5, scope: !1506, inlinedAt: !1586)
!1604 = !DILocation(line: 355, column: 12, scope: !1225, inlinedAt: !1605, atomGroup: 1, atomRank: 2)
!1605 = distinct !DILocation(line: 446, column: 20, scope: !1580)
!1606 = !DILocation(line: 446, column: 18, scope: !1580, atomGroup: 3, atomRank: 2)
!1607 = !DILocation(line: 446, column: 5, scope: !1580, atomGroup: 3, atomRank: 1)
!1608 = distinct !DISubprogram(name: "Font_CountLines", scope: !128, file: !128, line: 450, type: !1466, scopeLine: 450, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1609, keyInstructions: true)
!1609 = !{!1610}
!1610 = !DILocalVariable(name: "str", arg: 1, scope: !1608, file: !128, line: 450, type: !1468)
!1611 = !DILocation(line: 0, scope: !1608)
!1612 = !DILocation(line: 0, scope: !1506, inlinedAt: !1613)
!1613 = distinct !DILocation(line: 451, column: 12, scope: !1608)
!1614 = !DILocation(line: 0, scope: !1100, inlinedAt: !1615)
!1615 = distinct !DILocation(line: 421, column: 14, scope: !1517, inlinedAt: !1613)
!1616 = !DILocation(line: 0, scope: !1092, inlinedAt: !1615)
!1617 = !DILocation(line: 953, column: 16, scope: !1100, inlinedAt: !1615, atomGroup: 142, atomRank: 2)
!1618 = !DILocation(line: 423, column: 16, scope: !1530, inlinedAt: !1613, atomGroup: 143, atomRank: 2)
!1619 = !DILocation(line: 423, column: 16, scope: !1530, inlinedAt: !1613, atomGroup: 143, atomRank: 1)
!1620 = !DILocation(line: 422, column: 41, scope: !1517, inlinedAt: !1613, atomGroup: 3, atomRank: 3)
!1621 = !DILocation(line: 0, scope: !748, inlinedAt: !1622)
!1622 = distinct !DILocation(line: 426, column: 13, scope: !1535, inlinedAt: !1613)
!1623 = !DILocation(line: 965, column: 12, scope: !756, inlinedAt: !1622, atomGroup: 2, atomRank: 2)
!1624 = !DILocation(line: 426, column: 13, scope: !1535, inlinedAt: !1613, atomGroup: 6, atomRank: 1)
!1625 = !DILocation(line: 953, column: 16, scope: !1100, inlinedAt: !1615, atomGroup: 2, atomRank: 2)
!1626 = !DILocation(line: 423, column: 16, scope: !1530, inlinedAt: !1613, atomGroup: 4, atomRank: 2)
!1627 = !DILocation(line: 423, column: 16, scope: !1530, inlinedAt: !1613, atomGroup: 4, atomRank: 1)
!1628 = distinct !{!1628, !1629, !1630}
!1629 = !DILocation(line: 420, column: 5, scope: !1506, inlinedAt: !1613)
!1630 = !DILocation(line: 429, column: 5, scope: !1506, inlinedAt: !1613)
!1631 = !DILocation(line: 451, column: 5, scope: !1608, atomGroup: 1, atomRank: 1)
!1632 = distinct !DISubprogram(name: "Font_CountLinesAscii", scope: !128, file: !128, line: 455, type: !1475, scopeLine: 455, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1633, keyInstructions: true)
!1633 = !{!1634}
!1634 = !DILocalVariable(name: "str", arg: 1, scope: !1632, file: !128, line: 455, type: !1477)
!1635 = !DILocation(line: 0, scope: !1632)
!1636 = !DILocation(line: 0, scope: !1506, inlinedAt: !1637)
!1637 = distinct !DILocation(line: 456, column: 12, scope: !1632)
!1638 = !DILocation(line: 0, scope: !1100, inlinedAt: !1639)
!1639 = distinct !DILocation(line: 421, column: 14, scope: !1517, inlinedAt: !1637)
!1640 = !DILocation(line: 0, scope: !1092, inlinedAt: !1639)
!1641 = !DILocation(line: 955, column: 16, scope: !1100, inlinedAt: !1639, atomGroup: 144, atomRank: 3)
!1642 = !DILocation(line: 423, column: 16, scope: !1530, inlinedAt: !1637, atomGroup: 145, atomRank: 2)
!1643 = !DILocation(line: 423, column: 16, scope: !1530, inlinedAt: !1637, atomGroup: 145, atomRank: 1)
!1644 = !DILocation(line: 422, column: 41, scope: !1517, inlinedAt: !1637, atomGroup: 3, atomRank: 3)
!1645 = !DILocation(line: 0, scope: !748, inlinedAt: !1646)
!1646 = distinct !DILocation(line: 426, column: 13, scope: !1535, inlinedAt: !1637)
!1647 = !DILocation(line: 965, column: 12, scope: !756, inlinedAt: !1646, atomGroup: 2, atomRank: 2)
!1648 = !DILocation(line: 426, column: 13, scope: !1535, inlinedAt: !1637, atomGroup: 6, atomRank: 1)
!1649 = !DILocation(line: 955, column: 16, scope: !1100, inlinedAt: !1639, atomGroup: 3, atomRank: 3)
!1650 = !DILocation(line: 423, column: 16, scope: !1530, inlinedAt: !1637, atomGroup: 4, atomRank: 2)
!1651 = !DILocation(line: 423, column: 16, scope: !1530, inlinedAt: !1637, atomGroup: 4, atomRank: 1)
!1652 = distinct !{!1652, !1653, !1654}
!1653 = !DILocation(line: 420, column: 5, scope: !1506, inlinedAt: !1637)
!1654 = !DILocation(line: 429, column: 5, scope: !1506, inlinedAt: !1637)
!1655 = !DILocation(line: 456, column: 5, scope: !1632, atomGroup: 1, atomRank: 1)
!1656 = distinct !DISubprogram(name: "Font_AddCmd", scope: !128, file: !128, line: 460, type: !1657, scopeLine: 460, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1659, keyInstructions: true)
!1657 = !DISubroutineType(types: !1658)
!1658 = !{null, !26, !26, !26}
!1659 = !{!1660, !1661, !1662}
!1660 = !DILocalVariable(name: "arg", arg: 1, scope: !1656, file: !128, line: 460, type: !26)
!1661 = !DILocalVariable(name: "digits", arg: 2, scope: !1656, file: !128, line: 460, type: !26)
!1662 = !DILocalVariable(name: "kind", arg: 3, scope: !1656, file: !128, line: 460, type: !26)
!1663 = !DILocation(line: 0, scope: !1656)
!1664 = !DILocation(line: 461, column: 61, scope: !1656)
!1665 = !DILocation(line: 461, column: 76, scope: !1656)
!1666 = !DILocation(line: 461, column: 91, scope: !1656)
!1667 = !DILocalVariable(name: "arg", arg: 1, scope: !1668, file: !128, line: 1052, type: !26)
!1668 = distinct !DISubprogram(name: "Font_NewCmd", scope: !128, file: !128, line: 1052, type: !1669, scopeLine: 1052, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1671, keyInstructions: true)
!1669 = !DISubroutineType(types: !1670)
!1670 = !{!114, !26, !26, !26, !26, !26, !26}
!1671 = !{!1667, !1672, !1673, !1674, !1675, !1676, !1677}
!1672 = !DILocalVariable(name: "digits", arg: 2, scope: !1668, file: !128, line: 1052, type: !26)
!1673 = !DILocalVariable(name: "x", arg: 3, scope: !1668, file: !128, line: 1052, type: !26)
!1674 = !DILocalVariable(name: "y", arg: 4, scope: !1668, file: !128, line: 1052, type: !26)
!1675 = !DILocalVariable(name: "homeX", arg: 5, scope: !1668, file: !128, line: 1052, type: !26)
!1676 = !DILocalVariable(name: "kind", arg: 6, scope: !1668, file: !128, line: 1052, type: !26)
!1677 = !DILocalVariable(name: "cmd", scope: !1668, file: !128, line: 1053, type: !832)
!1678 = !DILocation(line: 0, scope: !1668, inlinedAt: !1679)
!1679 = distinct !DILocation(line: 461, column: 24, scope: !1656)
!1680 = !DILocation(line: 1043, column: 13, scope: !1681, inlinedAt: !1684)
!1681 = distinct !DISubprogram(name: "Font_AllocCmd", scope: !128, file: !128, line: 1042, type: !1682, scopeLine: 1042, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!1682 = !DISubroutineType(types: !1683)
!1683 = !{!114}
!1684 = distinct !DILocation(line: 1053, column: 36, scope: !1668, inlinedAt: !1679)
!1685 = !DILocation(line: 1043, column: 36, scope: !1681, inlinedAt: !1684)
!1686 = !DILocation(line: 1043, column: 36, scope: !1681, inlinedAt: !1684, atomGroup: 2, atomRank: 2)
!1687 = !DILocation(line: 1043, column: 36, scope: !1681, inlinedAt: !1684, atomGroup: 2, atomRank: 1)
!1688 = !DILocation(line: 1043, column: 13, scope: !1681, inlinedAt: !1684, atomGroup: 1, atomRank: 3)
!1689 = !DILocation(line: 1043, column: 12, scope: !1681, inlinedAt: !1684, atomGroup: 1, atomRank: 2)
!1690 = !DILocation(line: 1055, column: 10, scope: !1668, inlinedAt: !1679)
!1691 = !DILocation(line: 1055, column: 14, scope: !1668, inlinedAt: !1679, atomGroup: 2, atomRank: 1)
!1692 = !DILocation(line: 1056, column: 14, scope: !1668, inlinedAt: !1679, atomGroup: 3, atomRank: 2)
!1693 = !DILocation(line: 1056, column: 10, scope: !1668, inlinedAt: !1679)
!1694 = !DILocation(line: 1056, column: 12, scope: !1668, inlinedAt: !1679, atomGroup: 3, atomRank: 1)
!1695 = !DILocation(line: 1057, column: 14, scope: !1668, inlinedAt: !1679, atomGroup: 4, atomRank: 2)
!1696 = !DILocation(line: 1057, column: 10, scope: !1668, inlinedAt: !1679)
!1697 = !DILocation(line: 1057, column: 12, scope: !1668, inlinedAt: !1679, atomGroup: 4, atomRank: 1)
!1698 = !DILocation(line: 1058, column: 19, scope: !1668, inlinedAt: !1679, atomGroup: 5, atomRank: 2)
!1699 = !DILocation(line: 1058, column: 10, scope: !1668, inlinedAt: !1679)
!1700 = !DILocation(line: 1058, column: 17, scope: !1668, inlinedAt: !1679, atomGroup: 5, atomRank: 1)
!1701 = !DILocation(line: 1059, column: 18, scope: !1668, inlinedAt: !1679, atomGroup: 6, atomRank: 2)
!1702 = !DILocation(line: 1059, column: 10, scope: !1668, inlinedAt: !1679)
!1703 = !DILocation(line: 1059, column: 16, scope: !1668, inlinedAt: !1679, atomGroup: 6, atomRank: 1)
!1704 = !DILocation(line: 1060, column: 15, scope: !1668, inlinedAt: !1679, atomGroup: 7, atomRank: 1)
!1705 = !DILocation(line: 1061, column: 30, scope: !1668, inlinedAt: !1679)
!1706 = !DILocation(line: 1061, column: 50, scope: !1668, inlinedAt: !1679)
!1707 = !DILocation(line: 1061, column: 37, scope: !1668, inlinedAt: !1679, atomGroup: 8, atomRank: 2)
!1708 = !DILocation(line: 1061, column: 10, scope: !1668, inlinedAt: !1679)
!1709 = !DILocation(line: 1061, column: 17, scope: !1668, inlinedAt: !1679, atomGroup: 8, atomRank: 1)
!1710 = !DILocation(line: 1062, column: 30, scope: !1668, inlinedAt: !1679)
!1711 = !DILocation(line: 1062, column: 50, scope: !1668, inlinedAt: !1679)
!1712 = !DILocation(line: 1062, column: 37, scope: !1668, inlinedAt: !1679, atomGroup: 9, atomRank: 2)
!1713 = !DILocation(line: 1062, column: 10, scope: !1668, inlinedAt: !1679)
!1714 = !DILocation(line: 1062, column: 17, scope: !1668, inlinedAt: !1679, atomGroup: 9, atomRank: 1)
!1715 = !DILocation(line: 1063, column: 32, scope: !1668, inlinedAt: !1679, atomGroup: 10, atomRank: 3)
!1716 = !DILocation(line: 1063, column: 21, scope: !1668, inlinedAt: !1679, atomGroup: 10, atomRank: 2)
!1717 = !DILocation(line: 1063, column: 10, scope: !1668, inlinedAt: !1679)
!1718 = !DILocation(line: 1063, column: 19, scope: !1668, inlinedAt: !1679, atomGroup: 10, atomRank: 1)
!1719 = !DILocation(line: 1064, column: 32, scope: !1668, inlinedAt: !1679, atomGroup: 11, atomRank: 3)
!1720 = !DILocation(line: 1064, column: 21, scope: !1668, inlinedAt: !1679, atomGroup: 11, atomRank: 2)
!1721 = !DILocation(line: 1064, column: 10, scope: !1668, inlinedAt: !1679)
!1722 = !DILocation(line: 1064, column: 19, scope: !1668, inlinedAt: !1679, atomGroup: 11, atomRank: 1)
!1723 = !DILocation(line: 1065, column: 29, scope: !1668, inlinedAt: !1679, atomGroup: 12, atomRank: 2)
!1724 = !DILocation(line: 1065, column: 10, scope: !1668, inlinedAt: !1679)
!1725 = !DILocation(line: 1065, column: 16, scope: !1668, inlinedAt: !1679, atomGroup: 12, atomRank: 1)
!1726 = !DILocation(line: 1066, column: 30, scope: !1668, inlinedAt: !1679, atomGroup: 13, atomRank: 2)
!1727 = !DILocation(line: 1066, column: 10, scope: !1668, inlinedAt: !1679)
!1728 = !DILocation(line: 1066, column: 17, scope: !1668, inlinedAt: !1679, atomGroup: 13, atomRank: 1)
!1729 = !DILocation(line: 1067, column: 29, scope: !1668, inlinedAt: !1679, atomGroup: 14, atomRank: 2)
!1730 = !DILocation(line: 1067, column: 10, scope: !1668, inlinedAt: !1679)
!1731 = !DILocation(line: 1067, column: 16, scope: !1668, inlinedAt: !1679, atomGroup: 14, atomRank: 1)
!1732 = !DILocation(line: 1068, column: 29, scope: !1668, inlinedAt: !1679, atomGroup: 15, atomRank: 2)
!1733 = !DILocation(line: 1068, column: 10, scope: !1668, inlinedAt: !1679)
!1734 = !DILocation(line: 1068, column: 16, scope: !1668, inlinedAt: !1679, atomGroup: 15, atomRank: 1)
!1735 = !DILocation(line: 1069, column: 30, scope: !1668, inlinedAt: !1679, atomGroup: 16, atomRank: 2)
!1736 = !DILocation(line: 1069, column: 10, scope: !1668, inlinedAt: !1679)
!1737 = !DILocation(line: 1069, column: 17, scope: !1668, inlinedAt: !1679, atomGroup: 16, atomRank: 1)
!1738 = !DILocation(line: 1070, column: 30, scope: !1668, inlinedAt: !1679, atomGroup: 17, atomRank: 2)
!1739 = !DILocation(line: 1070, column: 10, scope: !1668, inlinedAt: !1679)
!1740 = !DILocation(line: 1070, column: 17, scope: !1668, inlinedAt: !1679, atomGroup: 17, atomRank: 1)
!1741 = !DILocation(line: 1071, column: 30, scope: !1668, inlinedAt: !1679, atomGroup: 18, atomRank: 2)
!1742 = !DILocation(line: 1071, column: 10, scope: !1668, inlinedAt: !1679)
!1743 = !DILocation(line: 1071, column: 17, scope: !1668, inlinedAt: !1679, atomGroup: 18, atomRank: 1)
!1744 = !DILocation(line: 1072, column: 30, scope: !1668, inlinedAt: !1679, atomGroup: 19, atomRank: 2)
!1745 = !DILocation(line: 1072, column: 10, scope: !1668, inlinedAt: !1679)
!1746 = !DILocation(line: 1072, column: 17, scope: !1668, inlinedAt: !1679, atomGroup: 19, atomRank: 1)
!1747 = !DILocation(line: 1073, column: 33, scope: !1668, inlinedAt: !1679, atomGroup: 20, atomRank: 2)
!1748 = !DILocation(line: 1073, column: 10, scope: !1668, inlinedAt: !1679)
!1749 = !DILocation(line: 1073, column: 20, scope: !1668, inlinedAt: !1679, atomGroup: 20, atomRank: 1)
!1750 = !DILocation(line: 1074, column: 34, scope: !1668, inlinedAt: !1679, atomGroup: 21, atomRank: 2)
!1751 = !DILocation(line: 1074, column: 10, scope: !1668, inlinedAt: !1679)
!1752 = !DILocation(line: 1074, column: 21, scope: !1668, inlinedAt: !1679, atomGroup: 21, atomRank: 1)
!1753 = !DILocation(line: 1075, column: 35, scope: !1668, inlinedAt: !1679, atomGroup: 22, atomRank: 2)
!1754 = !DILocation(line: 1075, column: 10, scope: !1668, inlinedAt: !1679)
!1755 = !DILocation(line: 1075, column: 22, scope: !1668, inlinedAt: !1679, atomGroup: 22, atomRank: 1)
!1756 = !DILocation(line: 1076, column: 32, scope: !1668, inlinedAt: !1679, atomGroup: 23, atomRank: 2)
!1757 = !DILocation(line: 1076, column: 10, scope: !1668, inlinedAt: !1679)
!1758 = !DILocation(line: 1076, column: 19, scope: !1668, inlinedAt: !1679, atomGroup: 23, atomRank: 1)
!1759 = !DILocation(line: 1077, column: 32, scope: !1668, inlinedAt: !1679, atomGroup: 24, atomRank: 2)
!1760 = !DILocation(line: 1077, column: 10, scope: !1668, inlinedAt: !1679)
!1761 = !DILocation(line: 1077, column: 19, scope: !1668, inlinedAt: !1679, atomGroup: 24, atomRank: 1)
!1762 = !DILocation(line: 1078, column: 29, scope: !1668, inlinedAt: !1679, atomGroup: 25, atomRank: 2)
!1763 = !DILocation(line: 1078, column: 10, scope: !1668, inlinedAt: !1679)
!1764 = !DILocation(line: 1078, column: 16, scope: !1668, inlinedAt: !1679, atomGroup: 25, atomRank: 1)
!1765 = !DILocation(line: 1079, column: 27, scope: !1668, inlinedAt: !1679, atomGroup: 26, atomRank: 2)
!1766 = !DILocation(line: 1079, column: 10, scope: !1668, inlinedAt: !1679)
!1767 = !DILocation(line: 1079, column: 14, scope: !1668, inlinedAt: !1679, atomGroup: 26, atomRank: 1)
!1768 = !DILocation(line: 1080, column: 30, scope: !1668, inlinedAt: !1679, atomGroup: 27, atomRank: 2)
!1769 = !DILocation(line: 1080, column: 10, scope: !1668, inlinedAt: !1679)
!1770 = !DILocation(line: 1080, column: 17, scope: !1668, inlinedAt: !1679, atomGroup: 27, atomRank: 1)
!1771 = !DILocation(line: 1081, column: 10, scope: !1668, inlinedAt: !1679)
!1772 = !DILocation(line: 1081, column: 19, scope: !1668, inlinedAt: !1679, atomGroup: 28, atomRank: 1)
!1773 = !DILocation(line: 1085, column: 9, scope: !1774, inlinedAt: !1679)
!1774 = distinct !DILexicalBlock(scope: !1668, file: !128, line: 1083, column: 5)
!1775 = !DILocation(line: 461, column: 5, scope: !1656)
!1776 = !DILocation(line: 462, column: 1, scope: !1656, atomGroup: 1, atomRank: 1)
!1777 = distinct !DISubprogram(name: "Font_AdvanceCursor", scope: !128, file: !128, line: 872, type: !1778, scopeLine: 872, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1780, keyInstructions: true)
!1778 = !DISubroutineType(types: !1779)
!1779 = !{null, !114}
!1780 = !{!1781, !1782, !1783, !1784, !1785, !1786, !1787, !1788}
!1781 = !DILocalVariable(name: "cmd", arg: 1, scope: !1777, file: !128, line: 872, type: !114)
!1782 = !DILocalVariable(name: "x", scope: !1777, file: !128, line: 873, type: !26)
!1783 = !DILocalVariable(name: "y", scope: !1777, file: !128, line: 874, type: !26)
!1784 = !DILocalVariable(name: "kind", scope: !1777, file: !128, line: 875, type: !26)
!1785 = !DILocalVariable(name: "str", scope: !1777, file: !128, line: 876, type: !65)
!1786 = !DILocalVariable(name: "ch", scope: !1777, file: !128, line: 877, type: !7)
!1787 = !DILocalVariable(name: "div", scope: !1777, file: !128, line: 878, type: !26)
!1788 = !DILocalVariable(name: "i", scope: !1777, file: !128, line: 879, type: !26)
!1789 = distinct !DIAssignID()
!1790 = !DILocation(line: 0, scope: !1777)
!1791 = distinct !DIAssignID()
!1792 = !DILocation(line: 873, column: 5, scope: !1777)
!1793 = !DILocation(line: 874, column: 5, scope: !1777)
!1794 = !DILocation(line: 881, column: 17, scope: !1777, atomGroup: 1, atomRank: 2)
!1795 = !DILocation(line: 882, column: 21, scope: !1777, atomGroup: 2, atomRank: 2)
!1796 = !DILocation(line: 882, column: 7, scope: !1777, atomGroup: 2, atomRank: 1)
!1797 = distinct !DIAssignID()
!1798 = !DILocation(line: 883, column: 21, scope: !1777, atomGroup: 3, atomRank: 2)
!1799 = !DILocation(line: 883, column: 7, scope: !1777, atomGroup: 3, atomRank: 1)
!1800 = distinct !DIAssignID()
!1801 = !DILocation(line: 884, column: 5, scope: !1777, atomGroup: 4, atomRank: 1)
!1802 = !DILocation(line: 887, column: 44, scope: !1803)
!1803 = distinct !DILexicalBlock(scope: !1777, file: !128, line: 884, column: 19)
!1804 = !DILocation(line: 887, column: 44, scope: !1803, atomGroup: 5, atomRank: 3)
!1805 = !DILocation(line: 887, column: 15, scope: !1803, atomGroup: 5, atomRank: 2)
!1806 = !DILocation(line: 888, column: 9, scope: !1803)
!1807 = !DILocation(line: 0, scope: !1803)
!1808 = !DILocation(line: 0, scope: !1092, inlinedAt: !1809)
!1809 = distinct !DILocation(line: 889, column: 18, scope: !1810)
!1810 = distinct !DILexicalBlock(scope: !1803, file: !128, line: 888, column: 12)
!1811 = !DILocation(line: 951, column: 5, scope: !1092, inlinedAt: !1809, atomGroup: 1, atomRank: 1)
!1812 = !DILocation(line: 953, column: 16, scope: !1100, inlinedAt: !1809, atomGroup: 2, atomRank: 2)
!1813 = !DILocation(line: 953, column: 9, scope: !1100, inlinedAt: !1809, atomGroup: 2, atomRank: 1)
!1814 = !DILocation(line: 955, column: 16, scope: !1100, inlinedAt: !1809, atomGroup: 3, atomRank: 3)
!1815 = !DILocation(line: 955, column: 16, scope: !1100, inlinedAt: !1809, atomGroup: 3, atomRank: 2)
!1816 = !DILocation(line: 955, column: 9, scope: !1100, inlinedAt: !1809, atomGroup: 3, atomRank: 1)
!1817 = !DILocation(line: 957, column: 16, scope: !1100, inlinedAt: !1809, atomGroup: 4, atomRank: 2)
!1818 = !DILocation(line: 957, column: 9, scope: !1100, inlinedAt: !1809, atomGroup: 4, atomRank: 1)
!1819 = !DILocation(line: 0, scope: !1100, inlinedAt: !1809)
!1820 = !DILocation(line: 890, column: 45, scope: !1810, atomGroup: 7, atomRank: 2)
!1821 = !DILocation(line: 891, column: 19, scope: !1803)
!1822 = !DILocation(line: 891, column: 18, scope: !1803)
!1823 = !DILocation(line: 891, column: 9, scope: !1810, atomGroup: 9, atomRank: 1)
!1824 = distinct !{!1824, !1806, !1825}
!1825 = !DILocation(line: 891, column: 52, scope: !1803)
!1826 = !DILocation(line: 895, column: 44, scope: !1803)
!1827 = !DILocation(line: 895, column: 39, scope: !1803)
!1828 = !DILocation(line: 895, column: 9, scope: !1803)
!1829 = !DILocation(line: 896, column: 9, scope: !1803, atomGroup: 11, atomRank: 1)
!1830 = !DILocation(line: 898, column: 31, scope: !1803)
!1831 = !DILocation(line: 0, scope: !1153, inlinedAt: !1832)
!1832 = distinct !DILocation(line: 898, column: 15, scope: !1803)
!1833 = !DILocation(line: 990, column: 19, scope: !1160, inlinedAt: !1832, atomGroup: 114, atomRank: 1)
!1834 = !DILocation(line: 990, column: 5, scope: !1153, inlinedAt: !1832, atomGroup: 115, atomRank: 1)
!1835 = !DILocation(line: 898, column: 26, scope: !1803)
!1836 = !DILocation(line: 990, column: 5, scope: !1153, inlinedAt: !1832)
!1837 = !DILocation(line: 991, column: 16, scope: !1165, inlinedAt: !1832, atomGroup: 211, atomRank: 2)
!1838 = !DILocation(line: 990, column: 5, scope: !1153, inlinedAt: !1832, atomGroup: 214, atomRank: 1)
!1839 = distinct !{!1839, !1836, !1840}
!1840 = !DILocation(line: 992, column: 5, scope: !1153, inlinedAt: !1832)
!1841 = !DILocation(line: 899, column: 23, scope: !1842, atomGroup: 146, atomRank: 1)
!1842 = distinct !DILexicalBlock(scope: !1803, file: !128, line: 899, column: 9)
!1843 = !DILocation(line: 899, column: 9, scope: !1803, atomGroup: 147, atomRank: 1)
!1844 = !DILocation(line: 990, column: 5, scope: !1153, inlinedAt: !1832, atomGroup: 4, atomRank: 1)
!1845 = !DILocation(line: 991, column: 16, scope: !1165, inlinedAt: !1832, atomGroup: 183, atomRank: 2)
!1846 = !DILocation(line: 990, column: 5, scope: !1153, inlinedAt: !1832, atomGroup: 186, atomRank: 1)
!1847 = distinct !{!1847, !1176}
!1848 = !DILocation(line: 900, column: 49, scope: !1849)
!1849 = distinct !DILexicalBlock(scope: !1842, file: !128, line: 899, column: 43)
!1850 = !DILocation(line: 900, column: 53, scope: !1849)
!1851 = !DILocation(line: 900, column: 60, scope: !1849)
!1852 = !DILocation(line: 900, column: 43, scope: !1849)
!1853 = !DILocation(line: 900, column: 13, scope: !1849)
!1854 = !DILocation(line: 901, column: 17, scope: !1849, atomGroup: 16, atomRank: 2)
!1855 = !DILocation(line: 899, column: 39, scope: !1842, atomGroup: 17, atomRank: 2)
!1856 = !DILocation(line: 899, column: 30, scope: !1842)
!1857 = !DILocation(line: 899, column: 25, scope: !1842)
!1858 = !DILocation(line: 899, column: 23, scope: !1842, atomGroup: 14, atomRank: 1)
!1859 = !DILocation(line: 899, column: 9, scope: !1803, atomGroup: 15, atomRank: 1)
!1860 = distinct !{!1860, !1861, !1862}
!1861 = !DILocation(line: 899, column: 9, scope: !1803)
!1862 = !DILocation(line: 902, column: 9, scope: !1803)
!1863 = !DILocation(line: 905, column: 21, scope: !1777, atomGroup: 20, atomRank: 2)
!1864 = !DILocation(line: 905, column: 19, scope: !1777, atomGroup: 20, atomRank: 1)
!1865 = !DILocation(line: 906, column: 21, scope: !1777, atomGroup: 21, atomRank: 2)
!1866 = !DILocation(line: 906, column: 19, scope: !1777, atomGroup: 21, atomRank: 1)
!1867 = !DILocation(line: 907, column: 1, scope: !1777)
!1868 = !DILocation(line: 907, column: 1, scope: !1777, atomGroup: 22, atomRank: 1)
!1869 = !DILocation(line: 0, scope: !1668)
!1870 = !DILocation(line: 1043, column: 13, scope: !1681, inlinedAt: !1871)
!1871 = distinct !DILocation(line: 1053, column: 36, scope: !1668)
!1872 = !DILocation(line: 1043, column: 36, scope: !1681, inlinedAt: !1871)
!1873 = !DILocation(line: 1043, column: 36, scope: !1681, inlinedAt: !1871, atomGroup: 2, atomRank: 2)
!1874 = !DILocation(line: 1043, column: 36, scope: !1681, inlinedAt: !1871, atomGroup: 2, atomRank: 1)
!1875 = !DILocation(line: 1043, column: 13, scope: !1681, inlinedAt: !1871, atomGroup: 1, atomRank: 3)
!1876 = !DILocation(line: 1043, column: 12, scope: !1681, inlinedAt: !1871, atomGroup: 1, atomRank: 2)
!1877 = !DILocation(line: 1055, column: 10, scope: !1668)
!1878 = !DILocation(line: 1055, column: 14, scope: !1668, atomGroup: 2, atomRank: 1)
!1879 = !DILocation(line: 1056, column: 14, scope: !1668, atomGroup: 3, atomRank: 2)
!1880 = !DILocation(line: 1056, column: 10, scope: !1668)
!1881 = !DILocation(line: 1056, column: 12, scope: !1668, atomGroup: 3, atomRank: 1)
!1882 = !DILocation(line: 1057, column: 14, scope: !1668, atomGroup: 4, atomRank: 2)
!1883 = !DILocation(line: 1057, column: 10, scope: !1668)
!1884 = !DILocation(line: 1057, column: 12, scope: !1668, atomGroup: 4, atomRank: 1)
!1885 = !DILocation(line: 1058, column: 19, scope: !1668, atomGroup: 5, atomRank: 2)
!1886 = !DILocation(line: 1058, column: 10, scope: !1668)
!1887 = !DILocation(line: 1058, column: 17, scope: !1668, atomGroup: 5, atomRank: 1)
!1888 = !DILocation(line: 1059, column: 18, scope: !1668, atomGroup: 6, atomRank: 2)
!1889 = !DILocation(line: 1059, column: 10, scope: !1668)
!1890 = !DILocation(line: 1059, column: 16, scope: !1668, atomGroup: 6, atomRank: 1)
!1891 = !DILocation(line: 1060, column: 15, scope: !1668, atomGroup: 7, atomRank: 1)
!1892 = !DILocation(line: 1061, column: 30, scope: !1668)
!1893 = !DILocation(line: 1061, column: 50, scope: !1668)
!1894 = !DILocation(line: 1061, column: 37, scope: !1668, atomGroup: 8, atomRank: 2)
!1895 = !DILocation(line: 1061, column: 10, scope: !1668)
!1896 = !DILocation(line: 1061, column: 17, scope: !1668, atomGroup: 8, atomRank: 1)
!1897 = !DILocation(line: 1062, column: 30, scope: !1668)
!1898 = !DILocation(line: 1062, column: 50, scope: !1668)
!1899 = !DILocation(line: 1062, column: 37, scope: !1668, atomGroup: 9, atomRank: 2)
!1900 = !DILocation(line: 1062, column: 10, scope: !1668)
!1901 = !DILocation(line: 1062, column: 17, scope: !1668, atomGroup: 9, atomRank: 1)
!1902 = !DILocation(line: 1063, column: 32, scope: !1668, atomGroup: 10, atomRank: 3)
!1903 = !DILocation(line: 1063, column: 21, scope: !1668, atomGroup: 10, atomRank: 2)
!1904 = !DILocation(line: 1063, column: 10, scope: !1668)
!1905 = !DILocation(line: 1063, column: 19, scope: !1668, atomGroup: 10, atomRank: 1)
!1906 = !DILocation(line: 1064, column: 32, scope: !1668, atomGroup: 11, atomRank: 3)
!1907 = !DILocation(line: 1064, column: 21, scope: !1668, atomGroup: 11, atomRank: 2)
!1908 = !DILocation(line: 1064, column: 10, scope: !1668)
!1909 = !DILocation(line: 1064, column: 19, scope: !1668, atomGroup: 11, atomRank: 1)
!1910 = !DILocation(line: 1065, column: 29, scope: !1668, atomGroup: 12, atomRank: 2)
!1911 = !DILocation(line: 1065, column: 10, scope: !1668)
!1912 = !DILocation(line: 1065, column: 16, scope: !1668, atomGroup: 12, atomRank: 1)
!1913 = !DILocation(line: 1066, column: 30, scope: !1668, atomGroup: 13, atomRank: 2)
!1914 = !DILocation(line: 1066, column: 10, scope: !1668)
!1915 = !DILocation(line: 1066, column: 17, scope: !1668, atomGroup: 13, atomRank: 1)
!1916 = !DILocation(line: 1067, column: 29, scope: !1668, atomGroup: 14, atomRank: 2)
!1917 = !DILocation(line: 1067, column: 10, scope: !1668)
!1918 = !DILocation(line: 1067, column: 16, scope: !1668, atomGroup: 14, atomRank: 1)
!1919 = !DILocation(line: 1068, column: 29, scope: !1668, atomGroup: 15, atomRank: 2)
!1920 = !DILocation(line: 1068, column: 10, scope: !1668)
!1921 = !DILocation(line: 1068, column: 16, scope: !1668, atomGroup: 15, atomRank: 1)
!1922 = !DILocation(line: 1069, column: 30, scope: !1668, atomGroup: 16, atomRank: 2)
!1923 = !DILocation(line: 1069, column: 10, scope: !1668)
!1924 = !DILocation(line: 1069, column: 17, scope: !1668, atomGroup: 16, atomRank: 1)
!1925 = !DILocation(line: 1070, column: 30, scope: !1668, atomGroup: 17, atomRank: 2)
!1926 = !DILocation(line: 1070, column: 10, scope: !1668)
!1927 = !DILocation(line: 1070, column: 17, scope: !1668, atomGroup: 17, atomRank: 1)
!1928 = !DILocation(line: 1071, column: 30, scope: !1668, atomGroup: 18, atomRank: 2)
!1929 = !DILocation(line: 1071, column: 10, scope: !1668)
!1930 = !DILocation(line: 1071, column: 17, scope: !1668, atomGroup: 18, atomRank: 1)
!1931 = !DILocation(line: 1072, column: 30, scope: !1668, atomGroup: 19, atomRank: 2)
!1932 = !DILocation(line: 1072, column: 10, scope: !1668)
!1933 = !DILocation(line: 1072, column: 17, scope: !1668, atomGroup: 19, atomRank: 1)
!1934 = !DILocation(line: 1073, column: 33, scope: !1668, atomGroup: 20, atomRank: 2)
!1935 = !DILocation(line: 1073, column: 10, scope: !1668)
!1936 = !DILocation(line: 1073, column: 20, scope: !1668, atomGroup: 20, atomRank: 1)
!1937 = !DILocation(line: 1074, column: 34, scope: !1668, atomGroup: 21, atomRank: 2)
!1938 = !DILocation(line: 1074, column: 10, scope: !1668)
!1939 = !DILocation(line: 1074, column: 21, scope: !1668, atomGroup: 21, atomRank: 1)
!1940 = !DILocation(line: 1075, column: 35, scope: !1668, atomGroup: 22, atomRank: 2)
!1941 = !DILocation(line: 1075, column: 10, scope: !1668)
!1942 = !DILocation(line: 1075, column: 22, scope: !1668, atomGroup: 22, atomRank: 1)
!1943 = !DILocation(line: 1076, column: 32, scope: !1668, atomGroup: 23, atomRank: 2)
!1944 = !DILocation(line: 1076, column: 10, scope: !1668)
!1945 = !DILocation(line: 1076, column: 19, scope: !1668, atomGroup: 23, atomRank: 1)
!1946 = !DILocation(line: 1077, column: 32, scope: !1668, atomGroup: 24, atomRank: 2)
!1947 = !DILocation(line: 1077, column: 10, scope: !1668)
!1948 = !DILocation(line: 1077, column: 19, scope: !1668, atomGroup: 24, atomRank: 1)
!1949 = !DILocation(line: 1078, column: 29, scope: !1668, atomGroup: 25, atomRank: 2)
!1950 = !DILocation(line: 1078, column: 10, scope: !1668)
!1951 = !DILocation(line: 1078, column: 16, scope: !1668, atomGroup: 25, atomRank: 1)
!1952 = !DILocation(line: 1079, column: 27, scope: !1668, atomGroup: 26, atomRank: 2)
!1953 = !DILocation(line: 1079, column: 10, scope: !1668)
!1954 = !DILocation(line: 1079, column: 14, scope: !1668, atomGroup: 26, atomRank: 1)
!1955 = !DILocation(line: 1080, column: 30, scope: !1668, atomGroup: 27, atomRank: 2)
!1956 = !DILocation(line: 1080, column: 10, scope: !1668)
!1957 = !DILocation(line: 1080, column: 17, scope: !1668, atomGroup: 27, atomRank: 1)
!1958 = !DILocation(line: 1081, column: 10, scope: !1668)
!1959 = !DILocation(line: 1081, column: 19, scope: !1668, atomGroup: 28, atomRank: 1)
!1960 = !DILocation(line: 1085, column: 9, scope: !1774)
!1961 = !DILocation(line: 1088, column: 5, scope: !1668, atomGroup: 30, atomRank: 1)
!1962 = distinct !DISubprogram(name: "Font_AddCmdAt", scope: !128, file: !128, line: 465, type: !1963, scopeLine: 465, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1965, keyInstructions: true)
!1963 = !DISubroutineType(types: !1964)
!1964 = !{!114, !26, !26, !26, !26, !26}
!1965 = !{!1966, !1967, !1968, !1969, !1970}
!1966 = !DILocalVariable(name: "x", arg: 1, scope: !1962, file: !128, line: 465, type: !26)
!1967 = !DILocalVariable(name: "y", arg: 2, scope: !1962, file: !128, line: 465, type: !26)
!1968 = !DILocalVariable(name: "arg", arg: 3, scope: !1962, file: !128, line: 465, type: !26)
!1969 = !DILocalVariable(name: "digits", arg: 4, scope: !1962, file: !128, line: 465, type: !26)
!1970 = !DILocalVariable(name: "kind", arg: 5, scope: !1962, file: !128, line: 465, type: !26)
!1971 = !DILocation(line: 0, scope: !1962)
!1972 = !DILocation(line: 0, scope: !1668, inlinedAt: !1973)
!1973 = distinct !DILocation(line: 466, column: 12, scope: !1962)
!1974 = !DILocation(line: 1043, column: 13, scope: !1681, inlinedAt: !1975)
!1975 = distinct !DILocation(line: 1053, column: 36, scope: !1668, inlinedAt: !1973)
!1976 = !DILocation(line: 1043, column: 36, scope: !1681, inlinedAt: !1975)
!1977 = !DILocation(line: 1043, column: 36, scope: !1681, inlinedAt: !1975, atomGroup: 2, atomRank: 2)
!1978 = !DILocation(line: 1043, column: 36, scope: !1681, inlinedAt: !1975, atomGroup: 2, atomRank: 1)
!1979 = !DILocation(line: 1043, column: 13, scope: !1681, inlinedAt: !1975, atomGroup: 1, atomRank: 3)
!1980 = !DILocation(line: 1043, column: 12, scope: !1681, inlinedAt: !1975, atomGroup: 1, atomRank: 2)
!1981 = !DILocation(line: 1055, column: 10, scope: !1668, inlinedAt: !1973)
!1982 = !DILocation(line: 1055, column: 14, scope: !1668, inlinedAt: !1973, atomGroup: 2, atomRank: 1)
!1983 = !DILocation(line: 1056, column: 14, scope: !1668, inlinedAt: !1973, atomGroup: 3, atomRank: 2)
!1984 = !DILocation(line: 1056, column: 10, scope: !1668, inlinedAt: !1973)
!1985 = !DILocation(line: 1056, column: 12, scope: !1668, inlinedAt: !1973, atomGroup: 3, atomRank: 1)
!1986 = !DILocation(line: 1057, column: 14, scope: !1668, inlinedAt: !1973, atomGroup: 4, atomRank: 2)
!1987 = !DILocation(line: 1057, column: 10, scope: !1668, inlinedAt: !1973)
!1988 = !DILocation(line: 1057, column: 12, scope: !1668, inlinedAt: !1973, atomGroup: 4, atomRank: 1)
!1989 = !DILocation(line: 1058, column: 19, scope: !1668, inlinedAt: !1973, atomGroup: 5, atomRank: 2)
!1990 = !DILocation(line: 1058, column: 10, scope: !1668, inlinedAt: !1973)
!1991 = !DILocation(line: 1058, column: 17, scope: !1668, inlinedAt: !1973, atomGroup: 5, atomRank: 1)
!1992 = !DILocation(line: 1059, column: 10, scope: !1668, inlinedAt: !1973)
!1993 = !DILocation(line: 1059, column: 16, scope: !1668, inlinedAt: !1973, atomGroup: 6, atomRank: 1)
!1994 = !DILocation(line: 1060, column: 15, scope: !1668, inlinedAt: !1973, atomGroup: 7, atomRank: 1)
!1995 = !DILocation(line: 1061, column: 30, scope: !1668, inlinedAt: !1973)
!1996 = !DILocation(line: 1061, column: 50, scope: !1668, inlinedAt: !1973)
!1997 = !DILocation(line: 1061, column: 37, scope: !1668, inlinedAt: !1973, atomGroup: 8, atomRank: 2)
!1998 = !DILocation(line: 1061, column: 10, scope: !1668, inlinedAt: !1973)
!1999 = !DILocation(line: 1061, column: 17, scope: !1668, inlinedAt: !1973, atomGroup: 8, atomRank: 1)
!2000 = !DILocation(line: 1062, column: 30, scope: !1668, inlinedAt: !1973)
!2001 = !DILocation(line: 1062, column: 50, scope: !1668, inlinedAt: !1973)
!2002 = !DILocation(line: 1062, column: 37, scope: !1668, inlinedAt: !1973, atomGroup: 9, atomRank: 2)
!2003 = !DILocation(line: 1062, column: 10, scope: !1668, inlinedAt: !1973)
!2004 = !DILocation(line: 1062, column: 17, scope: !1668, inlinedAt: !1973, atomGroup: 9, atomRank: 1)
!2005 = !DILocation(line: 1063, column: 32, scope: !1668, inlinedAt: !1973, atomGroup: 10, atomRank: 3)
!2006 = !DILocation(line: 1063, column: 21, scope: !1668, inlinedAt: !1973, atomGroup: 10, atomRank: 2)
!2007 = !DILocation(line: 1063, column: 10, scope: !1668, inlinedAt: !1973)
!2008 = !DILocation(line: 1063, column: 19, scope: !1668, inlinedAt: !1973, atomGroup: 10, atomRank: 1)
!2009 = !DILocation(line: 1064, column: 32, scope: !1668, inlinedAt: !1973, atomGroup: 11, atomRank: 3)
!2010 = !DILocation(line: 1064, column: 21, scope: !1668, inlinedAt: !1973, atomGroup: 11, atomRank: 2)
!2011 = !DILocation(line: 1064, column: 10, scope: !1668, inlinedAt: !1973)
!2012 = !DILocation(line: 1064, column: 19, scope: !1668, inlinedAt: !1973, atomGroup: 11, atomRank: 1)
!2013 = !DILocation(line: 1065, column: 29, scope: !1668, inlinedAt: !1973, atomGroup: 12, atomRank: 2)
!2014 = !DILocation(line: 1065, column: 10, scope: !1668, inlinedAt: !1973)
!2015 = !DILocation(line: 1065, column: 16, scope: !1668, inlinedAt: !1973, atomGroup: 12, atomRank: 1)
!2016 = !DILocation(line: 1066, column: 30, scope: !1668, inlinedAt: !1973, atomGroup: 13, atomRank: 2)
!2017 = !DILocation(line: 1066, column: 10, scope: !1668, inlinedAt: !1973)
!2018 = !DILocation(line: 1066, column: 17, scope: !1668, inlinedAt: !1973, atomGroup: 13, atomRank: 1)
!2019 = !DILocation(line: 1067, column: 29, scope: !1668, inlinedAt: !1973, atomGroup: 14, atomRank: 2)
!2020 = !DILocation(line: 1067, column: 10, scope: !1668, inlinedAt: !1973)
!2021 = !DILocation(line: 1067, column: 16, scope: !1668, inlinedAt: !1973, atomGroup: 14, atomRank: 1)
!2022 = !DILocation(line: 1068, column: 29, scope: !1668, inlinedAt: !1973, atomGroup: 15, atomRank: 2)
!2023 = !DILocation(line: 1068, column: 10, scope: !1668, inlinedAt: !1973)
!2024 = !DILocation(line: 1068, column: 16, scope: !1668, inlinedAt: !1973, atomGroup: 15, atomRank: 1)
!2025 = !DILocation(line: 1069, column: 30, scope: !1668, inlinedAt: !1973, atomGroup: 16, atomRank: 2)
!2026 = !DILocation(line: 1069, column: 10, scope: !1668, inlinedAt: !1973)
!2027 = !DILocation(line: 1069, column: 17, scope: !1668, inlinedAt: !1973, atomGroup: 16, atomRank: 1)
!2028 = !DILocation(line: 1070, column: 30, scope: !1668, inlinedAt: !1973, atomGroup: 17, atomRank: 2)
!2029 = !DILocation(line: 1070, column: 10, scope: !1668, inlinedAt: !1973)
!2030 = !DILocation(line: 1070, column: 17, scope: !1668, inlinedAt: !1973, atomGroup: 17, atomRank: 1)
!2031 = !DILocation(line: 1071, column: 30, scope: !1668, inlinedAt: !1973, atomGroup: 18, atomRank: 2)
!2032 = !DILocation(line: 1071, column: 10, scope: !1668, inlinedAt: !1973)
!2033 = !DILocation(line: 1071, column: 17, scope: !1668, inlinedAt: !1973, atomGroup: 18, atomRank: 1)
!2034 = !DILocation(line: 1072, column: 30, scope: !1668, inlinedAt: !1973, atomGroup: 19, atomRank: 2)
!2035 = !DILocation(line: 1072, column: 10, scope: !1668, inlinedAt: !1973)
!2036 = !DILocation(line: 1072, column: 17, scope: !1668, inlinedAt: !1973, atomGroup: 19, atomRank: 1)
!2037 = !DILocation(line: 1073, column: 33, scope: !1668, inlinedAt: !1973, atomGroup: 20, atomRank: 2)
!2038 = !DILocation(line: 1073, column: 10, scope: !1668, inlinedAt: !1973)
!2039 = !DILocation(line: 1073, column: 20, scope: !1668, inlinedAt: !1973, atomGroup: 20, atomRank: 1)
!2040 = !DILocation(line: 1074, column: 34, scope: !1668, inlinedAt: !1973, atomGroup: 21, atomRank: 2)
!2041 = !DILocation(line: 1074, column: 10, scope: !1668, inlinedAt: !1973)
!2042 = !DILocation(line: 1074, column: 21, scope: !1668, inlinedAt: !1973, atomGroup: 21, atomRank: 1)
!2043 = !DILocation(line: 1075, column: 35, scope: !1668, inlinedAt: !1973, atomGroup: 22, atomRank: 2)
!2044 = !DILocation(line: 1075, column: 10, scope: !1668, inlinedAt: !1973)
!2045 = !DILocation(line: 1075, column: 22, scope: !1668, inlinedAt: !1973, atomGroup: 22, atomRank: 1)
!2046 = !DILocation(line: 1076, column: 32, scope: !1668, inlinedAt: !1973, atomGroup: 23, atomRank: 2)
!2047 = !DILocation(line: 1076, column: 10, scope: !1668, inlinedAt: !1973)
!2048 = !DILocation(line: 1076, column: 19, scope: !1668, inlinedAt: !1973, atomGroup: 23, atomRank: 1)
!2049 = !DILocation(line: 1077, column: 32, scope: !1668, inlinedAt: !1973, atomGroup: 24, atomRank: 2)
!2050 = !DILocation(line: 1077, column: 10, scope: !1668, inlinedAt: !1973)
!2051 = !DILocation(line: 1077, column: 19, scope: !1668, inlinedAt: !1973, atomGroup: 24, atomRank: 1)
!2052 = !DILocation(line: 1078, column: 29, scope: !1668, inlinedAt: !1973, atomGroup: 25, atomRank: 2)
!2053 = !DILocation(line: 1078, column: 10, scope: !1668, inlinedAt: !1973)
!2054 = !DILocation(line: 1078, column: 16, scope: !1668, inlinedAt: !1973, atomGroup: 25, atomRank: 1)
!2055 = !DILocation(line: 1079, column: 27, scope: !1668, inlinedAt: !1973, atomGroup: 26, atomRank: 2)
!2056 = !DILocation(line: 1079, column: 10, scope: !1668, inlinedAt: !1973)
!2057 = !DILocation(line: 1079, column: 14, scope: !1668, inlinedAt: !1973, atomGroup: 26, atomRank: 1)
!2058 = !DILocation(line: 1080, column: 30, scope: !1668, inlinedAt: !1973, atomGroup: 27, atomRank: 2)
!2059 = !DILocation(line: 1080, column: 10, scope: !1668, inlinedAt: !1973)
!2060 = !DILocation(line: 1080, column: 17, scope: !1668, inlinedAt: !1973, atomGroup: 27, atomRank: 1)
!2061 = !DILocation(line: 1081, column: 10, scope: !1668, inlinedAt: !1973)
!2062 = !DILocation(line: 1081, column: 19, scope: !1668, inlinedAt: !1973, atomGroup: 28, atomRank: 1)
!2063 = !DILocation(line: 1085, column: 9, scope: !1774, inlinedAt: !1973)
!2064 = !DILocation(line: 466, column: 5, scope: !1962, atomGroup: 1, atomRank: 1)
!2065 = distinct !DISubprogram(name: "Font_Print", scope: !128, file: !128, line: 470, type: !2066, scopeLine: 470, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2068, keyInstructions: true)
!2066 = !DISubroutineType(types: !2067)
!2067 = !{null, !1468}
!2068 = !{!2069}
!2069 = !DILocalVariable(name: "str", arg: 1, scope: !2065, file: !128, line: 470, type: !1468)
!2070 = !DILocation(line: 0, scope: !2065)
!2071 = !DILocation(line: 471, column: 17, scope: !2065)
!2072 = !DILocation(line: 471, column: 5, scope: !2065)
!2073 = !DILocation(line: 472, column: 1, scope: !2065, atomGroup: 1, atomRank: 1)
!2074 = distinct !DISubprogram(name: "Font_PrintAt", scope: !128, file: !128, line: 475, type: !2075, scopeLine: 475, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2077, keyInstructions: true)
!2075 = !DISubroutineType(types: !2076)
!2076 = !{null, !26, !26, !1468}
!2077 = !{!2078, !2079, !2080}
!2078 = !DILocalVariable(name: "x", arg: 1, scope: !2074, file: !128, line: 475, type: !26)
!2079 = !DILocalVariable(name: "y", arg: 2, scope: !2074, file: !128, line: 475, type: !26)
!2080 = !DILocalVariable(name: "str", arg: 3, scope: !2074, file: !128, line: 475, type: !1468)
!2081 = !DILocation(line: 0, scope: !2074)
!2082 = !DILocation(line: 476, column: 25, scope: !2074)
!2083 = !DILocation(line: 0, scope: !1962, inlinedAt: !2084)
!2084 = distinct !DILocation(line: 476, column: 5, scope: !2074)
!2085 = !DILocation(line: 0, scope: !1668, inlinedAt: !2086)
!2086 = distinct !DILocation(line: 466, column: 12, scope: !1962, inlinedAt: !2084)
!2087 = !DILocation(line: 1043, column: 13, scope: !1681, inlinedAt: !2088)
!2088 = distinct !DILocation(line: 1053, column: 36, scope: !1668, inlinedAt: !2086)
!2089 = !DILocation(line: 1043, column: 36, scope: !1681, inlinedAt: !2088)
!2090 = !DILocation(line: 1043, column: 36, scope: !1681, inlinedAt: !2088, atomGroup: 2, atomRank: 2)
!2091 = !DILocation(line: 1043, column: 36, scope: !1681, inlinedAt: !2088, atomGroup: 2, atomRank: 1)
!2092 = !DILocation(line: 1043, column: 13, scope: !1681, inlinedAt: !2088, atomGroup: 1, atomRank: 3)
!2093 = !DILocation(line: 1055, column: 10, scope: !1668, inlinedAt: !2086)
!2094 = !DILocation(line: 1055, column: 14, scope: !1668, inlinedAt: !2086, atomGroup: 2, atomRank: 1)
!2095 = !DILocation(line: 1056, column: 14, scope: !1668, inlinedAt: !2086, atomGroup: 3, atomRank: 2)
!2096 = !DILocation(line: 1056, column: 10, scope: !1668, inlinedAt: !2086)
!2097 = !DILocation(line: 1056, column: 12, scope: !1668, inlinedAt: !2086, atomGroup: 3, atomRank: 1)
!2098 = !DILocation(line: 1057, column: 14, scope: !1668, inlinedAt: !2086, atomGroup: 4, atomRank: 2)
!2099 = !DILocation(line: 1057, column: 10, scope: !1668, inlinedAt: !2086)
!2100 = !DILocation(line: 1057, column: 12, scope: !1668, inlinedAt: !2086, atomGroup: 4, atomRank: 1)
!2101 = !DILocation(line: 1058, column: 10, scope: !1668, inlinedAt: !2086)
!2102 = !DILocation(line: 1058, column: 17, scope: !1668, inlinedAt: !2086, atomGroup: 5, atomRank: 1)
!2103 = !DILocation(line: 1059, column: 10, scope: !1668, inlinedAt: !2086)
!2104 = !DILocation(line: 1059, column: 16, scope: !1668, inlinedAt: !2086, atomGroup: 6, atomRank: 1)
!2105 = !DILocation(line: 1060, column: 15, scope: !1668, inlinedAt: !2086, atomGroup: 7, atomRank: 1)
!2106 = !DILocation(line: 1061, column: 30, scope: !1668, inlinedAt: !2086)
!2107 = !DILocation(line: 1061, column: 50, scope: !1668, inlinedAt: !2086)
!2108 = !DILocation(line: 1061, column: 37, scope: !1668, inlinedAt: !2086, atomGroup: 8, atomRank: 2)
!2109 = !DILocation(line: 1061, column: 10, scope: !1668, inlinedAt: !2086)
!2110 = !DILocation(line: 1061, column: 17, scope: !1668, inlinedAt: !2086, atomGroup: 8, atomRank: 1)
!2111 = !DILocation(line: 1062, column: 30, scope: !1668, inlinedAt: !2086)
!2112 = !DILocation(line: 1062, column: 50, scope: !1668, inlinedAt: !2086)
!2113 = !DILocation(line: 1062, column: 37, scope: !1668, inlinedAt: !2086, atomGroup: 9, atomRank: 2)
!2114 = !DILocation(line: 1062, column: 10, scope: !1668, inlinedAt: !2086)
!2115 = !DILocation(line: 1062, column: 17, scope: !1668, inlinedAt: !2086, atomGroup: 9, atomRank: 1)
!2116 = !DILocation(line: 1063, column: 32, scope: !1668, inlinedAt: !2086, atomGroup: 10, atomRank: 3)
!2117 = !DILocation(line: 1063, column: 21, scope: !1668, inlinedAt: !2086, atomGroup: 10, atomRank: 2)
!2118 = !DILocation(line: 1063, column: 10, scope: !1668, inlinedAt: !2086)
!2119 = !DILocation(line: 1063, column: 19, scope: !1668, inlinedAt: !2086, atomGroup: 10, atomRank: 1)
!2120 = !DILocation(line: 1064, column: 32, scope: !1668, inlinedAt: !2086, atomGroup: 11, atomRank: 3)
!2121 = !DILocation(line: 1064, column: 21, scope: !1668, inlinedAt: !2086, atomGroup: 11, atomRank: 2)
!2122 = !DILocation(line: 1064, column: 10, scope: !1668, inlinedAt: !2086)
!2123 = !DILocation(line: 1064, column: 19, scope: !1668, inlinedAt: !2086, atomGroup: 11, atomRank: 1)
!2124 = !DILocation(line: 1065, column: 29, scope: !1668, inlinedAt: !2086, atomGroup: 12, atomRank: 2)
!2125 = !DILocation(line: 1065, column: 10, scope: !1668, inlinedAt: !2086)
!2126 = !DILocation(line: 1065, column: 16, scope: !1668, inlinedAt: !2086, atomGroup: 12, atomRank: 1)
!2127 = !DILocation(line: 1066, column: 30, scope: !1668, inlinedAt: !2086, atomGroup: 13, atomRank: 2)
!2128 = !DILocation(line: 1066, column: 10, scope: !1668, inlinedAt: !2086)
!2129 = !DILocation(line: 1066, column: 17, scope: !1668, inlinedAt: !2086, atomGroup: 13, atomRank: 1)
!2130 = !DILocation(line: 1067, column: 29, scope: !1668, inlinedAt: !2086, atomGroup: 14, atomRank: 2)
!2131 = !DILocation(line: 1067, column: 10, scope: !1668, inlinedAt: !2086)
!2132 = !DILocation(line: 1067, column: 16, scope: !1668, inlinedAt: !2086, atomGroup: 14, atomRank: 1)
!2133 = !DILocation(line: 1068, column: 29, scope: !1668, inlinedAt: !2086, atomGroup: 15, atomRank: 2)
!2134 = !DILocation(line: 1068, column: 10, scope: !1668, inlinedAt: !2086)
!2135 = !DILocation(line: 1068, column: 16, scope: !1668, inlinedAt: !2086, atomGroup: 15, atomRank: 1)
!2136 = !DILocation(line: 1069, column: 30, scope: !1668, inlinedAt: !2086, atomGroup: 16, atomRank: 2)
!2137 = !DILocation(line: 1069, column: 10, scope: !1668, inlinedAt: !2086)
!2138 = !DILocation(line: 1069, column: 17, scope: !1668, inlinedAt: !2086, atomGroup: 16, atomRank: 1)
!2139 = !DILocation(line: 1070, column: 30, scope: !1668, inlinedAt: !2086, atomGroup: 17, atomRank: 2)
!2140 = !DILocation(line: 1070, column: 10, scope: !1668, inlinedAt: !2086)
!2141 = !DILocation(line: 1070, column: 17, scope: !1668, inlinedAt: !2086, atomGroup: 17, atomRank: 1)
!2142 = !DILocation(line: 1071, column: 30, scope: !1668, inlinedAt: !2086, atomGroup: 18, atomRank: 2)
!2143 = !DILocation(line: 1071, column: 10, scope: !1668, inlinedAt: !2086)
!2144 = !DILocation(line: 1071, column: 17, scope: !1668, inlinedAt: !2086, atomGroup: 18, atomRank: 1)
!2145 = !DILocation(line: 1072, column: 30, scope: !1668, inlinedAt: !2086, atomGroup: 19, atomRank: 2)
!2146 = !DILocation(line: 1072, column: 10, scope: !1668, inlinedAt: !2086)
!2147 = !DILocation(line: 1072, column: 17, scope: !1668, inlinedAt: !2086, atomGroup: 19, atomRank: 1)
!2148 = !DILocation(line: 1073, column: 33, scope: !1668, inlinedAt: !2086, atomGroup: 20, atomRank: 2)
!2149 = !DILocation(line: 1073, column: 10, scope: !1668, inlinedAt: !2086)
!2150 = !DILocation(line: 1073, column: 20, scope: !1668, inlinedAt: !2086, atomGroup: 20, atomRank: 1)
!2151 = !DILocation(line: 1074, column: 34, scope: !1668, inlinedAt: !2086, atomGroup: 21, atomRank: 2)
!2152 = !DILocation(line: 1074, column: 10, scope: !1668, inlinedAt: !2086)
!2153 = !DILocation(line: 1074, column: 21, scope: !1668, inlinedAt: !2086, atomGroup: 21, atomRank: 1)
!2154 = !DILocation(line: 1075, column: 35, scope: !1668, inlinedAt: !2086, atomGroup: 22, atomRank: 2)
!2155 = !DILocation(line: 1075, column: 10, scope: !1668, inlinedAt: !2086)
!2156 = !DILocation(line: 1075, column: 22, scope: !1668, inlinedAt: !2086, atomGroup: 22, atomRank: 1)
!2157 = !DILocation(line: 1076, column: 32, scope: !1668, inlinedAt: !2086, atomGroup: 23, atomRank: 2)
!2158 = !DILocation(line: 1076, column: 10, scope: !1668, inlinedAt: !2086)
!2159 = !DILocation(line: 1076, column: 19, scope: !1668, inlinedAt: !2086, atomGroup: 23, atomRank: 1)
!2160 = !DILocation(line: 1077, column: 32, scope: !1668, inlinedAt: !2086, atomGroup: 24, atomRank: 2)
!2161 = !DILocation(line: 1077, column: 10, scope: !1668, inlinedAt: !2086)
!2162 = !DILocation(line: 1077, column: 19, scope: !1668, inlinedAt: !2086, atomGroup: 24, atomRank: 1)
!2163 = !DILocation(line: 1078, column: 29, scope: !1668, inlinedAt: !2086, atomGroup: 25, atomRank: 2)
!2164 = !DILocation(line: 1078, column: 10, scope: !1668, inlinedAt: !2086)
!2165 = !DILocation(line: 1078, column: 16, scope: !1668, inlinedAt: !2086, atomGroup: 25, atomRank: 1)
!2166 = !DILocation(line: 1079, column: 27, scope: !1668, inlinedAt: !2086, atomGroup: 26, atomRank: 2)
!2167 = !DILocation(line: 1079, column: 10, scope: !1668, inlinedAt: !2086)
!2168 = !DILocation(line: 1079, column: 14, scope: !1668, inlinedAt: !2086, atomGroup: 26, atomRank: 1)
!2169 = !DILocation(line: 1080, column: 30, scope: !1668, inlinedAt: !2086, atomGroup: 27, atomRank: 2)
!2170 = !DILocation(line: 1080, column: 10, scope: !1668, inlinedAt: !2086)
!2171 = !DILocation(line: 1080, column: 17, scope: !1668, inlinedAt: !2086, atomGroup: 27, atomRank: 1)
!2172 = !DILocation(line: 1081, column: 10, scope: !1668, inlinedAt: !2086)
!2173 = !DILocation(line: 1081, column: 19, scope: !1668, inlinedAt: !2086, atomGroup: 28, atomRank: 1)
!2174 = !DILocation(line: 1085, column: 9, scope: !1774, inlinedAt: !2086)
!2175 = !DILocation(line: 477, column: 1, scope: !2074, atomGroup: 1, atomRank: 1)
!2176 = distinct !DISubprogram(name: "Font_PutChar", scope: !128, file: !128, line: 480, type: !2177, scopeLine: 480, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2179, keyInstructions: true)
!2177 = !DISubroutineType(types: !2178)
!2178 = !{null, !7}
!2179 = !{!2180}
!2180 = !DILocalVariable(name: "ch", arg: 1, scope: !2176, file: !128, line: 480, type: !7)
!2181 = !DILocation(line: 0, scope: !2176)
!2182 = !DILocation(line: 481, column: 17, scope: !2176)
!2183 = !DILocation(line: 481, column: 5, scope: !2176)
!2184 = !DILocation(line: 482, column: 1, scope: !2176, atomGroup: 1, atomRank: 1)
!2185 = distinct !DISubprogram(name: "Font_PutCharAt", scope: !128, file: !128, line: 485, type: !2186, scopeLine: 485, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2188, keyInstructions: true)
!2186 = !DISubroutineType(types: !2187)
!2187 = !{null, !26, !26, !7}
!2188 = !{!2189, !2190, !2191}
!2189 = !DILocalVariable(name: "x", arg: 1, scope: !2185, file: !128, line: 485, type: !26)
!2190 = !DILocalVariable(name: "y", arg: 2, scope: !2185, file: !128, line: 485, type: !26)
!2191 = !DILocalVariable(name: "ch", arg: 3, scope: !2185, file: !128, line: 485, type: !7)
!2192 = !DILocation(line: 0, scope: !2185)
!2193 = !DILocation(line: 486, column: 25, scope: !2185)
!2194 = !DILocation(line: 0, scope: !1962, inlinedAt: !2195)
!2195 = distinct !DILocation(line: 486, column: 5, scope: !2185)
!2196 = !DILocation(line: 0, scope: !1668, inlinedAt: !2197)
!2197 = distinct !DILocation(line: 466, column: 12, scope: !1962, inlinedAt: !2195)
!2198 = !DILocation(line: 1043, column: 13, scope: !1681, inlinedAt: !2199)
!2199 = distinct !DILocation(line: 1053, column: 36, scope: !1668, inlinedAt: !2197)
!2200 = !DILocation(line: 1043, column: 36, scope: !1681, inlinedAt: !2199)
!2201 = !DILocation(line: 1043, column: 36, scope: !1681, inlinedAt: !2199, atomGroup: 2, atomRank: 2)
!2202 = !DILocation(line: 1043, column: 36, scope: !1681, inlinedAt: !2199, atomGroup: 2, atomRank: 1)
!2203 = !DILocation(line: 1043, column: 13, scope: !1681, inlinedAt: !2199, atomGroup: 1, atomRank: 3)
!2204 = !DILocation(line: 1055, column: 10, scope: !1668, inlinedAt: !2197)
!2205 = !DILocation(line: 1055, column: 14, scope: !1668, inlinedAt: !2197, atomGroup: 2, atomRank: 1)
!2206 = !DILocation(line: 1056, column: 14, scope: !1668, inlinedAt: !2197, atomGroup: 3, atomRank: 2)
!2207 = !DILocation(line: 1056, column: 10, scope: !1668, inlinedAt: !2197)
!2208 = !DILocation(line: 1056, column: 12, scope: !1668, inlinedAt: !2197, atomGroup: 3, atomRank: 1)
!2209 = !DILocation(line: 1057, column: 14, scope: !1668, inlinedAt: !2197, atomGroup: 4, atomRank: 2)
!2210 = !DILocation(line: 1057, column: 10, scope: !1668, inlinedAt: !2197)
!2211 = !DILocation(line: 1057, column: 12, scope: !1668, inlinedAt: !2197, atomGroup: 4, atomRank: 1)
!2212 = !DILocation(line: 1058, column: 10, scope: !1668, inlinedAt: !2197)
!2213 = !DILocation(line: 1058, column: 17, scope: !1668, inlinedAt: !2197, atomGroup: 5, atomRank: 1)
!2214 = !DILocation(line: 1059, column: 10, scope: !1668, inlinedAt: !2197)
!2215 = !DILocation(line: 1059, column: 16, scope: !1668, inlinedAt: !2197, atomGroup: 6, atomRank: 1)
!2216 = !DILocation(line: 1060, column: 15, scope: !1668, inlinedAt: !2197, atomGroup: 7, atomRank: 1)
!2217 = !DILocation(line: 1061, column: 30, scope: !1668, inlinedAt: !2197)
!2218 = !DILocation(line: 1061, column: 50, scope: !1668, inlinedAt: !2197)
!2219 = !DILocation(line: 1061, column: 37, scope: !1668, inlinedAt: !2197, atomGroup: 8, atomRank: 2)
!2220 = !DILocation(line: 1061, column: 10, scope: !1668, inlinedAt: !2197)
!2221 = !DILocation(line: 1061, column: 17, scope: !1668, inlinedAt: !2197, atomGroup: 8, atomRank: 1)
!2222 = !DILocation(line: 1062, column: 30, scope: !1668, inlinedAt: !2197)
!2223 = !DILocation(line: 1062, column: 50, scope: !1668, inlinedAt: !2197)
!2224 = !DILocation(line: 1062, column: 37, scope: !1668, inlinedAt: !2197, atomGroup: 9, atomRank: 2)
!2225 = !DILocation(line: 1062, column: 10, scope: !1668, inlinedAt: !2197)
!2226 = !DILocation(line: 1062, column: 17, scope: !1668, inlinedAt: !2197, atomGroup: 9, atomRank: 1)
!2227 = !DILocation(line: 1063, column: 32, scope: !1668, inlinedAt: !2197, atomGroup: 10, atomRank: 3)
!2228 = !DILocation(line: 1063, column: 21, scope: !1668, inlinedAt: !2197, atomGroup: 10, atomRank: 2)
!2229 = !DILocation(line: 1063, column: 10, scope: !1668, inlinedAt: !2197)
!2230 = !DILocation(line: 1063, column: 19, scope: !1668, inlinedAt: !2197, atomGroup: 10, atomRank: 1)
!2231 = !DILocation(line: 1064, column: 32, scope: !1668, inlinedAt: !2197, atomGroup: 11, atomRank: 3)
!2232 = !DILocation(line: 1064, column: 21, scope: !1668, inlinedAt: !2197, atomGroup: 11, atomRank: 2)
!2233 = !DILocation(line: 1064, column: 10, scope: !1668, inlinedAt: !2197)
!2234 = !DILocation(line: 1064, column: 19, scope: !1668, inlinedAt: !2197, atomGroup: 11, atomRank: 1)
!2235 = !DILocation(line: 1065, column: 29, scope: !1668, inlinedAt: !2197, atomGroup: 12, atomRank: 2)
!2236 = !DILocation(line: 1065, column: 10, scope: !1668, inlinedAt: !2197)
!2237 = !DILocation(line: 1065, column: 16, scope: !1668, inlinedAt: !2197, atomGroup: 12, atomRank: 1)
!2238 = !DILocation(line: 1066, column: 30, scope: !1668, inlinedAt: !2197, atomGroup: 13, atomRank: 2)
!2239 = !DILocation(line: 1066, column: 10, scope: !1668, inlinedAt: !2197)
!2240 = !DILocation(line: 1066, column: 17, scope: !1668, inlinedAt: !2197, atomGroup: 13, atomRank: 1)
!2241 = !DILocation(line: 1067, column: 29, scope: !1668, inlinedAt: !2197, atomGroup: 14, atomRank: 2)
!2242 = !DILocation(line: 1067, column: 10, scope: !1668, inlinedAt: !2197)
!2243 = !DILocation(line: 1067, column: 16, scope: !1668, inlinedAt: !2197, atomGroup: 14, atomRank: 1)
!2244 = !DILocation(line: 1068, column: 29, scope: !1668, inlinedAt: !2197, atomGroup: 15, atomRank: 2)
!2245 = !DILocation(line: 1068, column: 10, scope: !1668, inlinedAt: !2197)
!2246 = !DILocation(line: 1068, column: 16, scope: !1668, inlinedAt: !2197, atomGroup: 15, atomRank: 1)
!2247 = !DILocation(line: 1069, column: 30, scope: !1668, inlinedAt: !2197, atomGroup: 16, atomRank: 2)
!2248 = !DILocation(line: 1069, column: 10, scope: !1668, inlinedAt: !2197)
!2249 = !DILocation(line: 1069, column: 17, scope: !1668, inlinedAt: !2197, atomGroup: 16, atomRank: 1)
!2250 = !DILocation(line: 1070, column: 30, scope: !1668, inlinedAt: !2197, atomGroup: 17, atomRank: 2)
!2251 = !DILocation(line: 1070, column: 10, scope: !1668, inlinedAt: !2197)
!2252 = !DILocation(line: 1070, column: 17, scope: !1668, inlinedAt: !2197, atomGroup: 17, atomRank: 1)
!2253 = !DILocation(line: 1071, column: 30, scope: !1668, inlinedAt: !2197, atomGroup: 18, atomRank: 2)
!2254 = !DILocation(line: 1071, column: 10, scope: !1668, inlinedAt: !2197)
!2255 = !DILocation(line: 1071, column: 17, scope: !1668, inlinedAt: !2197, atomGroup: 18, atomRank: 1)
!2256 = !DILocation(line: 1072, column: 30, scope: !1668, inlinedAt: !2197, atomGroup: 19, atomRank: 2)
!2257 = !DILocation(line: 1072, column: 10, scope: !1668, inlinedAt: !2197)
!2258 = !DILocation(line: 1072, column: 17, scope: !1668, inlinedAt: !2197, atomGroup: 19, atomRank: 1)
!2259 = !DILocation(line: 1073, column: 33, scope: !1668, inlinedAt: !2197, atomGroup: 20, atomRank: 2)
!2260 = !DILocation(line: 1073, column: 10, scope: !1668, inlinedAt: !2197)
!2261 = !DILocation(line: 1073, column: 20, scope: !1668, inlinedAt: !2197, atomGroup: 20, atomRank: 1)
!2262 = !DILocation(line: 1074, column: 34, scope: !1668, inlinedAt: !2197, atomGroup: 21, atomRank: 2)
!2263 = !DILocation(line: 1074, column: 10, scope: !1668, inlinedAt: !2197)
!2264 = !DILocation(line: 1074, column: 21, scope: !1668, inlinedAt: !2197, atomGroup: 21, atomRank: 1)
!2265 = !DILocation(line: 1075, column: 35, scope: !1668, inlinedAt: !2197, atomGroup: 22, atomRank: 2)
!2266 = !DILocation(line: 1075, column: 10, scope: !1668, inlinedAt: !2197)
!2267 = !DILocation(line: 1075, column: 22, scope: !1668, inlinedAt: !2197, atomGroup: 22, atomRank: 1)
!2268 = !DILocation(line: 1076, column: 32, scope: !1668, inlinedAt: !2197, atomGroup: 23, atomRank: 2)
!2269 = !DILocation(line: 1076, column: 10, scope: !1668, inlinedAt: !2197)
!2270 = !DILocation(line: 1076, column: 19, scope: !1668, inlinedAt: !2197, atomGroup: 23, atomRank: 1)
!2271 = !DILocation(line: 1077, column: 32, scope: !1668, inlinedAt: !2197, atomGroup: 24, atomRank: 2)
!2272 = !DILocation(line: 1077, column: 10, scope: !1668, inlinedAt: !2197)
!2273 = !DILocation(line: 1077, column: 19, scope: !1668, inlinedAt: !2197, atomGroup: 24, atomRank: 1)
!2274 = !DILocation(line: 1078, column: 29, scope: !1668, inlinedAt: !2197, atomGroup: 25, atomRank: 2)
!2275 = !DILocation(line: 1078, column: 10, scope: !1668, inlinedAt: !2197)
!2276 = !DILocation(line: 1078, column: 16, scope: !1668, inlinedAt: !2197, atomGroup: 25, atomRank: 1)
!2277 = !DILocation(line: 1079, column: 27, scope: !1668, inlinedAt: !2197, atomGroup: 26, atomRank: 2)
!2278 = !DILocation(line: 1079, column: 10, scope: !1668, inlinedAt: !2197)
!2279 = !DILocation(line: 1079, column: 14, scope: !1668, inlinedAt: !2197, atomGroup: 26, atomRank: 1)
!2280 = !DILocation(line: 1080, column: 30, scope: !1668, inlinedAt: !2197, atomGroup: 27, atomRank: 2)
!2281 = !DILocation(line: 1080, column: 10, scope: !1668, inlinedAt: !2197)
!2282 = !DILocation(line: 1080, column: 17, scope: !1668, inlinedAt: !2197, atomGroup: 27, atomRank: 1)
!2283 = !DILocation(line: 1081, column: 10, scope: !1668, inlinedAt: !2197)
!2284 = !DILocation(line: 1081, column: 19, scope: !1668, inlinedAt: !2197, atomGroup: 28, atomRank: 1)
!2285 = !DILocation(line: 1085, column: 9, scope: !1774, inlinedAt: !2197)
!2286 = !DILocation(line: 487, column: 1, scope: !2185, atomGroup: 1, atomRank: 1)
!2287 = distinct !DISubprogram(name: "Font_PrintAscii", scope: !128, file: !128, line: 490, type: !2288, scopeLine: 490, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2290, keyInstructions: true)
!2288 = !DISubroutineType(types: !2289)
!2289 = !{null, !1477}
!2290 = !{!2291}
!2291 = !DILocalVariable(name: "str", arg: 1, scope: !2287, file: !128, line: 490, type: !1477)
!2292 = !DILocation(line: 0, scope: !2287)
!2293 = !DILocation(line: 491, column: 17, scope: !2287)
!2294 = !DILocation(line: 491, column: 5, scope: !2287)
!2295 = !DILocation(line: 492, column: 1, scope: !2287, atomGroup: 1, atomRank: 1)
!2296 = distinct !DISubprogram(name: "Font_PrintAsciiAt", scope: !128, file: !128, line: 495, type: !2297, scopeLine: 495, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2299, keyInstructions: true)
!2297 = !DISubroutineType(types: !2298)
!2298 = !{null, !26, !26, !1477}
!2299 = !{!2300, !2301, !2302}
!2300 = !DILocalVariable(name: "x", arg: 1, scope: !2296, file: !128, line: 495, type: !26)
!2301 = !DILocalVariable(name: "y", arg: 2, scope: !2296, file: !128, line: 495, type: !26)
!2302 = !DILocalVariable(name: "str", arg: 3, scope: !2296, file: !128, line: 495, type: !1477)
!2303 = !DILocation(line: 0, scope: !2296)
!2304 = !DILocation(line: 496, column: 25, scope: !2296)
!2305 = !DILocation(line: 0, scope: !1962, inlinedAt: !2306)
!2306 = distinct !DILocation(line: 496, column: 5, scope: !2296)
!2307 = !DILocation(line: 0, scope: !1668, inlinedAt: !2308)
!2308 = distinct !DILocation(line: 466, column: 12, scope: !1962, inlinedAt: !2306)
!2309 = !DILocation(line: 1043, column: 13, scope: !1681, inlinedAt: !2310)
!2310 = distinct !DILocation(line: 1053, column: 36, scope: !1668, inlinedAt: !2308)
!2311 = !DILocation(line: 1043, column: 36, scope: !1681, inlinedAt: !2310)
!2312 = !DILocation(line: 1043, column: 36, scope: !1681, inlinedAt: !2310, atomGroup: 2, atomRank: 2)
!2313 = !DILocation(line: 1043, column: 36, scope: !1681, inlinedAt: !2310, atomGroup: 2, atomRank: 1)
!2314 = !DILocation(line: 1043, column: 13, scope: !1681, inlinedAt: !2310, atomGroup: 1, atomRank: 3)
!2315 = !DILocation(line: 1055, column: 10, scope: !1668, inlinedAt: !2308)
!2316 = !DILocation(line: 1055, column: 14, scope: !1668, inlinedAt: !2308, atomGroup: 2, atomRank: 1)
!2317 = !DILocation(line: 1056, column: 14, scope: !1668, inlinedAt: !2308, atomGroup: 3, atomRank: 2)
!2318 = !DILocation(line: 1056, column: 10, scope: !1668, inlinedAt: !2308)
!2319 = !DILocation(line: 1056, column: 12, scope: !1668, inlinedAt: !2308, atomGroup: 3, atomRank: 1)
!2320 = !DILocation(line: 1057, column: 14, scope: !1668, inlinedAt: !2308, atomGroup: 4, atomRank: 2)
!2321 = !DILocation(line: 1057, column: 10, scope: !1668, inlinedAt: !2308)
!2322 = !DILocation(line: 1057, column: 12, scope: !1668, inlinedAt: !2308, atomGroup: 4, atomRank: 1)
!2323 = !DILocation(line: 1058, column: 10, scope: !1668, inlinedAt: !2308)
!2324 = !DILocation(line: 1058, column: 17, scope: !1668, inlinedAt: !2308, atomGroup: 5, atomRank: 1)
!2325 = !DILocation(line: 1059, column: 10, scope: !1668, inlinedAt: !2308)
!2326 = !DILocation(line: 1059, column: 16, scope: !1668, inlinedAt: !2308, atomGroup: 6, atomRank: 1)
!2327 = !DILocation(line: 1060, column: 15, scope: !1668, inlinedAt: !2308, atomGroup: 7, atomRank: 1)
!2328 = !DILocation(line: 1061, column: 30, scope: !1668, inlinedAt: !2308)
!2329 = !DILocation(line: 1061, column: 50, scope: !1668, inlinedAt: !2308)
!2330 = !DILocation(line: 1061, column: 37, scope: !1668, inlinedAt: !2308, atomGroup: 8, atomRank: 2)
!2331 = !DILocation(line: 1061, column: 10, scope: !1668, inlinedAt: !2308)
!2332 = !DILocation(line: 1061, column: 17, scope: !1668, inlinedAt: !2308, atomGroup: 8, atomRank: 1)
!2333 = !DILocation(line: 1062, column: 30, scope: !1668, inlinedAt: !2308)
!2334 = !DILocation(line: 1062, column: 50, scope: !1668, inlinedAt: !2308)
!2335 = !DILocation(line: 1062, column: 37, scope: !1668, inlinedAt: !2308, atomGroup: 9, atomRank: 2)
!2336 = !DILocation(line: 1062, column: 10, scope: !1668, inlinedAt: !2308)
!2337 = !DILocation(line: 1062, column: 17, scope: !1668, inlinedAt: !2308, atomGroup: 9, atomRank: 1)
!2338 = !DILocation(line: 1063, column: 32, scope: !1668, inlinedAt: !2308, atomGroup: 10, atomRank: 3)
!2339 = !DILocation(line: 1063, column: 21, scope: !1668, inlinedAt: !2308, atomGroup: 10, atomRank: 2)
!2340 = !DILocation(line: 1063, column: 10, scope: !1668, inlinedAt: !2308)
!2341 = !DILocation(line: 1063, column: 19, scope: !1668, inlinedAt: !2308, atomGroup: 10, atomRank: 1)
!2342 = !DILocation(line: 1064, column: 32, scope: !1668, inlinedAt: !2308, atomGroup: 11, atomRank: 3)
!2343 = !DILocation(line: 1064, column: 21, scope: !1668, inlinedAt: !2308, atomGroup: 11, atomRank: 2)
!2344 = !DILocation(line: 1064, column: 10, scope: !1668, inlinedAt: !2308)
!2345 = !DILocation(line: 1064, column: 19, scope: !1668, inlinedAt: !2308, atomGroup: 11, atomRank: 1)
!2346 = !DILocation(line: 1065, column: 29, scope: !1668, inlinedAt: !2308, atomGroup: 12, atomRank: 2)
!2347 = !DILocation(line: 1065, column: 10, scope: !1668, inlinedAt: !2308)
!2348 = !DILocation(line: 1065, column: 16, scope: !1668, inlinedAt: !2308, atomGroup: 12, atomRank: 1)
!2349 = !DILocation(line: 1066, column: 30, scope: !1668, inlinedAt: !2308, atomGroup: 13, atomRank: 2)
!2350 = !DILocation(line: 1066, column: 10, scope: !1668, inlinedAt: !2308)
!2351 = !DILocation(line: 1066, column: 17, scope: !1668, inlinedAt: !2308, atomGroup: 13, atomRank: 1)
!2352 = !DILocation(line: 1067, column: 29, scope: !1668, inlinedAt: !2308, atomGroup: 14, atomRank: 2)
!2353 = !DILocation(line: 1067, column: 10, scope: !1668, inlinedAt: !2308)
!2354 = !DILocation(line: 1067, column: 16, scope: !1668, inlinedAt: !2308, atomGroup: 14, atomRank: 1)
!2355 = !DILocation(line: 1068, column: 29, scope: !1668, inlinedAt: !2308, atomGroup: 15, atomRank: 2)
!2356 = !DILocation(line: 1068, column: 10, scope: !1668, inlinedAt: !2308)
!2357 = !DILocation(line: 1068, column: 16, scope: !1668, inlinedAt: !2308, atomGroup: 15, atomRank: 1)
!2358 = !DILocation(line: 1069, column: 30, scope: !1668, inlinedAt: !2308, atomGroup: 16, atomRank: 2)
!2359 = !DILocation(line: 1069, column: 10, scope: !1668, inlinedAt: !2308)
!2360 = !DILocation(line: 1069, column: 17, scope: !1668, inlinedAt: !2308, atomGroup: 16, atomRank: 1)
!2361 = !DILocation(line: 1070, column: 30, scope: !1668, inlinedAt: !2308, atomGroup: 17, atomRank: 2)
!2362 = !DILocation(line: 1070, column: 10, scope: !1668, inlinedAt: !2308)
!2363 = !DILocation(line: 1070, column: 17, scope: !1668, inlinedAt: !2308, atomGroup: 17, atomRank: 1)
!2364 = !DILocation(line: 1071, column: 30, scope: !1668, inlinedAt: !2308, atomGroup: 18, atomRank: 2)
!2365 = !DILocation(line: 1071, column: 10, scope: !1668, inlinedAt: !2308)
!2366 = !DILocation(line: 1071, column: 17, scope: !1668, inlinedAt: !2308, atomGroup: 18, atomRank: 1)
!2367 = !DILocation(line: 1072, column: 30, scope: !1668, inlinedAt: !2308, atomGroup: 19, atomRank: 2)
!2368 = !DILocation(line: 1072, column: 10, scope: !1668, inlinedAt: !2308)
!2369 = !DILocation(line: 1072, column: 17, scope: !1668, inlinedAt: !2308, atomGroup: 19, atomRank: 1)
!2370 = !DILocation(line: 1073, column: 33, scope: !1668, inlinedAt: !2308, atomGroup: 20, atomRank: 2)
!2371 = !DILocation(line: 1073, column: 10, scope: !1668, inlinedAt: !2308)
!2372 = !DILocation(line: 1073, column: 20, scope: !1668, inlinedAt: !2308, atomGroup: 20, atomRank: 1)
!2373 = !DILocation(line: 1074, column: 34, scope: !1668, inlinedAt: !2308, atomGroup: 21, atomRank: 2)
!2374 = !DILocation(line: 1074, column: 10, scope: !1668, inlinedAt: !2308)
!2375 = !DILocation(line: 1074, column: 21, scope: !1668, inlinedAt: !2308, atomGroup: 21, atomRank: 1)
!2376 = !DILocation(line: 1075, column: 35, scope: !1668, inlinedAt: !2308, atomGroup: 22, atomRank: 2)
!2377 = !DILocation(line: 1075, column: 10, scope: !1668, inlinedAt: !2308)
!2378 = !DILocation(line: 1075, column: 22, scope: !1668, inlinedAt: !2308, atomGroup: 22, atomRank: 1)
!2379 = !DILocation(line: 1076, column: 32, scope: !1668, inlinedAt: !2308, atomGroup: 23, atomRank: 2)
!2380 = !DILocation(line: 1076, column: 10, scope: !1668, inlinedAt: !2308)
!2381 = !DILocation(line: 1076, column: 19, scope: !1668, inlinedAt: !2308, atomGroup: 23, atomRank: 1)
!2382 = !DILocation(line: 1077, column: 32, scope: !1668, inlinedAt: !2308, atomGroup: 24, atomRank: 2)
!2383 = !DILocation(line: 1077, column: 10, scope: !1668, inlinedAt: !2308)
!2384 = !DILocation(line: 1077, column: 19, scope: !1668, inlinedAt: !2308, atomGroup: 24, atomRank: 1)
!2385 = !DILocation(line: 1078, column: 29, scope: !1668, inlinedAt: !2308, atomGroup: 25, atomRank: 2)
!2386 = !DILocation(line: 1078, column: 10, scope: !1668, inlinedAt: !2308)
!2387 = !DILocation(line: 1078, column: 16, scope: !1668, inlinedAt: !2308, atomGroup: 25, atomRank: 1)
!2388 = !DILocation(line: 1079, column: 27, scope: !1668, inlinedAt: !2308, atomGroup: 26, atomRank: 2)
!2389 = !DILocation(line: 1079, column: 10, scope: !1668, inlinedAt: !2308)
!2390 = !DILocation(line: 1079, column: 14, scope: !1668, inlinedAt: !2308, atomGroup: 26, atomRank: 1)
!2391 = !DILocation(line: 1080, column: 30, scope: !1668, inlinedAt: !2308, atomGroup: 27, atomRank: 2)
!2392 = !DILocation(line: 1080, column: 10, scope: !1668, inlinedAt: !2308)
!2393 = !DILocation(line: 1080, column: 17, scope: !1668, inlinedAt: !2308, atomGroup: 27, atomRank: 1)
!2394 = !DILocation(line: 1081, column: 10, scope: !1668, inlinedAt: !2308)
!2395 = !DILocation(line: 1081, column: 19, scope: !1668, inlinedAt: !2308, atomGroup: 28, atomRank: 1)
!2396 = !DILocation(line: 1085, column: 9, scope: !1774, inlinedAt: !2308)
!2397 = !DILocation(line: 497, column: 1, scope: !2296, atomGroup: 1, atomRank: 1)
!2398 = distinct !DISubprogram(name: "Font_PutAsciiChar", scope: !128, file: !128, line: 500, type: !2399, scopeLine: 500, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2401, keyInstructions: true)
!2399 = !DISubroutineType(types: !2400)
!2400 = !{null, !109}
!2401 = !{!2402}
!2402 = !DILocalVariable(name: "ch", arg: 1, scope: !2398, file: !128, line: 500, type: !109)
!2403 = !DILocation(line: 0, scope: !2398)
!2404 = !DILocation(line: 501, column: 17, scope: !2398)
!2405 = !DILocation(line: 501, column: 5, scope: !2398)
!2406 = !DILocation(line: 502, column: 1, scope: !2398, atomGroup: 1, atomRank: 1)
!2407 = distinct !DISubprogram(name: "Font_PutAsciiCharAt", scope: !128, file: !128, line: 505, type: !2408, scopeLine: 505, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2410, keyInstructions: true)
!2408 = !DISubroutineType(types: !2409)
!2409 = !{null, !26, !26, !109}
!2410 = !{!2411, !2412, !2413}
!2411 = !DILocalVariable(name: "x", arg: 1, scope: !2407, file: !128, line: 505, type: !26)
!2412 = !DILocalVariable(name: "y", arg: 2, scope: !2407, file: !128, line: 505, type: !26)
!2413 = !DILocalVariable(name: "ch", arg: 3, scope: !2407, file: !128, line: 505, type: !109)
!2414 = !DILocation(line: 0, scope: !2407)
!2415 = !DILocation(line: 506, column: 25, scope: !2407)
!2416 = !DILocation(line: 0, scope: !1962, inlinedAt: !2417)
!2417 = distinct !DILocation(line: 506, column: 5, scope: !2407)
!2418 = !DILocation(line: 0, scope: !1668, inlinedAt: !2419)
!2419 = distinct !DILocation(line: 466, column: 12, scope: !1962, inlinedAt: !2417)
!2420 = !DILocation(line: 1043, column: 13, scope: !1681, inlinedAt: !2421)
!2421 = distinct !DILocation(line: 1053, column: 36, scope: !1668, inlinedAt: !2419)
!2422 = !DILocation(line: 1043, column: 36, scope: !1681, inlinedAt: !2421)
!2423 = !DILocation(line: 1043, column: 36, scope: !1681, inlinedAt: !2421, atomGroup: 2, atomRank: 2)
!2424 = !DILocation(line: 1043, column: 36, scope: !1681, inlinedAt: !2421, atomGroup: 2, atomRank: 1)
!2425 = !DILocation(line: 1043, column: 13, scope: !1681, inlinedAt: !2421, atomGroup: 1, atomRank: 3)
!2426 = !DILocation(line: 1055, column: 10, scope: !1668, inlinedAt: !2419)
!2427 = !DILocation(line: 1055, column: 14, scope: !1668, inlinedAt: !2419, atomGroup: 2, atomRank: 1)
!2428 = !DILocation(line: 1056, column: 14, scope: !1668, inlinedAt: !2419, atomGroup: 3, atomRank: 2)
!2429 = !DILocation(line: 1056, column: 10, scope: !1668, inlinedAt: !2419)
!2430 = !DILocation(line: 1056, column: 12, scope: !1668, inlinedAt: !2419, atomGroup: 3, atomRank: 1)
!2431 = !DILocation(line: 1057, column: 14, scope: !1668, inlinedAt: !2419, atomGroup: 4, atomRank: 2)
!2432 = !DILocation(line: 1057, column: 10, scope: !1668, inlinedAt: !2419)
!2433 = !DILocation(line: 1057, column: 12, scope: !1668, inlinedAt: !2419, atomGroup: 4, atomRank: 1)
!2434 = !DILocation(line: 1058, column: 10, scope: !1668, inlinedAt: !2419)
!2435 = !DILocation(line: 1058, column: 17, scope: !1668, inlinedAt: !2419, atomGroup: 5, atomRank: 1)
!2436 = !DILocation(line: 1059, column: 10, scope: !1668, inlinedAt: !2419)
!2437 = !DILocation(line: 1059, column: 16, scope: !1668, inlinedAt: !2419, atomGroup: 6, atomRank: 1)
!2438 = !DILocation(line: 1060, column: 15, scope: !1668, inlinedAt: !2419, atomGroup: 7, atomRank: 1)
!2439 = !DILocation(line: 1061, column: 30, scope: !1668, inlinedAt: !2419)
!2440 = !DILocation(line: 1061, column: 50, scope: !1668, inlinedAt: !2419)
!2441 = !DILocation(line: 1061, column: 37, scope: !1668, inlinedAt: !2419, atomGroup: 8, atomRank: 2)
!2442 = !DILocation(line: 1061, column: 10, scope: !1668, inlinedAt: !2419)
!2443 = !DILocation(line: 1061, column: 17, scope: !1668, inlinedAt: !2419, atomGroup: 8, atomRank: 1)
!2444 = !DILocation(line: 1062, column: 30, scope: !1668, inlinedAt: !2419)
!2445 = !DILocation(line: 1062, column: 50, scope: !1668, inlinedAt: !2419)
!2446 = !DILocation(line: 1062, column: 37, scope: !1668, inlinedAt: !2419, atomGroup: 9, atomRank: 2)
!2447 = !DILocation(line: 1062, column: 10, scope: !1668, inlinedAt: !2419)
!2448 = !DILocation(line: 1062, column: 17, scope: !1668, inlinedAt: !2419, atomGroup: 9, atomRank: 1)
!2449 = !DILocation(line: 1063, column: 32, scope: !1668, inlinedAt: !2419, atomGroup: 10, atomRank: 3)
!2450 = !DILocation(line: 1063, column: 21, scope: !1668, inlinedAt: !2419, atomGroup: 10, atomRank: 2)
!2451 = !DILocation(line: 1063, column: 10, scope: !1668, inlinedAt: !2419)
!2452 = !DILocation(line: 1063, column: 19, scope: !1668, inlinedAt: !2419, atomGroup: 10, atomRank: 1)
!2453 = !DILocation(line: 1064, column: 32, scope: !1668, inlinedAt: !2419, atomGroup: 11, atomRank: 3)
!2454 = !DILocation(line: 1064, column: 21, scope: !1668, inlinedAt: !2419, atomGroup: 11, atomRank: 2)
!2455 = !DILocation(line: 1064, column: 10, scope: !1668, inlinedAt: !2419)
!2456 = !DILocation(line: 1064, column: 19, scope: !1668, inlinedAt: !2419, atomGroup: 11, atomRank: 1)
!2457 = !DILocation(line: 1065, column: 29, scope: !1668, inlinedAt: !2419, atomGroup: 12, atomRank: 2)
!2458 = !DILocation(line: 1065, column: 10, scope: !1668, inlinedAt: !2419)
!2459 = !DILocation(line: 1065, column: 16, scope: !1668, inlinedAt: !2419, atomGroup: 12, atomRank: 1)
!2460 = !DILocation(line: 1066, column: 30, scope: !1668, inlinedAt: !2419, atomGroup: 13, atomRank: 2)
!2461 = !DILocation(line: 1066, column: 10, scope: !1668, inlinedAt: !2419)
!2462 = !DILocation(line: 1066, column: 17, scope: !1668, inlinedAt: !2419, atomGroup: 13, atomRank: 1)
!2463 = !DILocation(line: 1067, column: 29, scope: !1668, inlinedAt: !2419, atomGroup: 14, atomRank: 2)
!2464 = !DILocation(line: 1067, column: 10, scope: !1668, inlinedAt: !2419)
!2465 = !DILocation(line: 1067, column: 16, scope: !1668, inlinedAt: !2419, atomGroup: 14, atomRank: 1)
!2466 = !DILocation(line: 1068, column: 29, scope: !1668, inlinedAt: !2419, atomGroup: 15, atomRank: 2)
!2467 = !DILocation(line: 1068, column: 10, scope: !1668, inlinedAt: !2419)
!2468 = !DILocation(line: 1068, column: 16, scope: !1668, inlinedAt: !2419, atomGroup: 15, atomRank: 1)
!2469 = !DILocation(line: 1069, column: 30, scope: !1668, inlinedAt: !2419, atomGroup: 16, atomRank: 2)
!2470 = !DILocation(line: 1069, column: 10, scope: !1668, inlinedAt: !2419)
!2471 = !DILocation(line: 1069, column: 17, scope: !1668, inlinedAt: !2419, atomGroup: 16, atomRank: 1)
!2472 = !DILocation(line: 1070, column: 30, scope: !1668, inlinedAt: !2419, atomGroup: 17, atomRank: 2)
!2473 = !DILocation(line: 1070, column: 10, scope: !1668, inlinedAt: !2419)
!2474 = !DILocation(line: 1070, column: 17, scope: !1668, inlinedAt: !2419, atomGroup: 17, atomRank: 1)
!2475 = !DILocation(line: 1071, column: 30, scope: !1668, inlinedAt: !2419, atomGroup: 18, atomRank: 2)
!2476 = !DILocation(line: 1071, column: 10, scope: !1668, inlinedAt: !2419)
!2477 = !DILocation(line: 1071, column: 17, scope: !1668, inlinedAt: !2419, atomGroup: 18, atomRank: 1)
!2478 = !DILocation(line: 1072, column: 30, scope: !1668, inlinedAt: !2419, atomGroup: 19, atomRank: 2)
!2479 = !DILocation(line: 1072, column: 10, scope: !1668, inlinedAt: !2419)
!2480 = !DILocation(line: 1072, column: 17, scope: !1668, inlinedAt: !2419, atomGroup: 19, atomRank: 1)
!2481 = !DILocation(line: 1073, column: 33, scope: !1668, inlinedAt: !2419, atomGroup: 20, atomRank: 2)
!2482 = !DILocation(line: 1073, column: 10, scope: !1668, inlinedAt: !2419)
!2483 = !DILocation(line: 1073, column: 20, scope: !1668, inlinedAt: !2419, atomGroup: 20, atomRank: 1)
!2484 = !DILocation(line: 1074, column: 34, scope: !1668, inlinedAt: !2419, atomGroup: 21, atomRank: 2)
!2485 = !DILocation(line: 1074, column: 10, scope: !1668, inlinedAt: !2419)
!2486 = !DILocation(line: 1074, column: 21, scope: !1668, inlinedAt: !2419, atomGroup: 21, atomRank: 1)
!2487 = !DILocation(line: 1075, column: 35, scope: !1668, inlinedAt: !2419, atomGroup: 22, atomRank: 2)
!2488 = !DILocation(line: 1075, column: 10, scope: !1668, inlinedAt: !2419)
!2489 = !DILocation(line: 1075, column: 22, scope: !1668, inlinedAt: !2419, atomGroup: 22, atomRank: 1)
!2490 = !DILocation(line: 1076, column: 32, scope: !1668, inlinedAt: !2419, atomGroup: 23, atomRank: 2)
!2491 = !DILocation(line: 1076, column: 10, scope: !1668, inlinedAt: !2419)
!2492 = !DILocation(line: 1076, column: 19, scope: !1668, inlinedAt: !2419, atomGroup: 23, atomRank: 1)
!2493 = !DILocation(line: 1077, column: 32, scope: !1668, inlinedAt: !2419, atomGroup: 24, atomRank: 2)
!2494 = !DILocation(line: 1077, column: 10, scope: !1668, inlinedAt: !2419)
!2495 = !DILocation(line: 1077, column: 19, scope: !1668, inlinedAt: !2419, atomGroup: 24, atomRank: 1)
!2496 = !DILocation(line: 1078, column: 29, scope: !1668, inlinedAt: !2419, atomGroup: 25, atomRank: 2)
!2497 = !DILocation(line: 1078, column: 10, scope: !1668, inlinedAt: !2419)
!2498 = !DILocation(line: 1078, column: 16, scope: !1668, inlinedAt: !2419, atomGroup: 25, atomRank: 1)
!2499 = !DILocation(line: 1079, column: 27, scope: !1668, inlinedAt: !2419, atomGroup: 26, atomRank: 2)
!2500 = !DILocation(line: 1079, column: 10, scope: !1668, inlinedAt: !2419)
!2501 = !DILocation(line: 1079, column: 14, scope: !1668, inlinedAt: !2419, atomGroup: 26, atomRank: 1)
!2502 = !DILocation(line: 1080, column: 30, scope: !1668, inlinedAt: !2419, atomGroup: 27, atomRank: 2)
!2503 = !DILocation(line: 1080, column: 10, scope: !1668, inlinedAt: !2419)
!2504 = !DILocation(line: 1080, column: 17, scope: !1668, inlinedAt: !2419, atomGroup: 27, atomRank: 1)
!2505 = !DILocation(line: 1081, column: 10, scope: !1668, inlinedAt: !2419)
!2506 = !DILocation(line: 1081, column: 19, scope: !1668, inlinedAt: !2419, atomGroup: 28, atomRank: 1)
!2507 = !DILocation(line: 1085, column: 9, scope: !1774, inlinedAt: !2419)
!2508 = !DILocation(line: 507, column: 1, scope: !2407, atomGroup: 1, atomRank: 1)
!2509 = distinct !DISubprogram(name: "Font_PrintNum", scope: !128, file: !128, line: 510, type: !477, scopeLine: 510, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2510, keyInstructions: true)
!2510 = !{!2511, !2512}
!2511 = !DILocalVariable(name: "value", arg: 1, scope: !2509, file: !128, line: 510, type: !26)
!2512 = !DILocalVariable(name: "digits", arg: 2, scope: !2509, file: !128, line: 510, type: !26)
!2513 = !DILocation(line: 0, scope: !2509)
!2514 = !DILocation(line: 511, column: 16, scope: !2515, atomGroup: 1, atomRank: 2)
!2515 = distinct !DILexicalBlock(scope: !2509, file: !128, line: 511, column: 9)
!2516 = !DILocation(line: 511, column: 16, scope: !2515, atomGroup: 1, atomRank: 1)
!2517 = !DILocalVariable(name: "value", arg: 1, scope: !2518, file: !128, line: 972, type: !26)
!2518 = distinct !DISubprogram(name: "Font_CountDigits", scope: !128, file: !128, line: 972, type: !55, scopeLine: 972, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2519, keyInstructions: true)
!2519 = !{!2517, !2520, !2521}
!2520 = !DILocalVariable(name: "limit", scope: !2518, file: !128, line: 973, type: !26)
!2521 = !DILocalVariable(name: "n", scope: !2518, file: !128, line: 974, type: !26)
!2522 = !DILocation(line: 0, scope: !2518, inlinedAt: !2523)
!2523 = distinct !DILocation(line: 512, column: 18, scope: !2524)
!2524 = distinct !DILexicalBlock(scope: !2515, file: !128, line: 511, column: 22)
!2525 = !DILocation(line: 976, column: 5, scope: !2518, inlinedAt: !2523, atomGroup: 150, atomRank: 1)
!2526 = !DILocation(line: 980, column: 15, scope: !2527, inlinedAt: !2523, atomGroup: 7, atomRank: 2)
!2527 = distinct !DILexicalBlock(scope: !2528, file: !128, line: 976, column: 30)
!2528 = distinct !DILexicalBlock(scope: !2518, file: !128, line: 976, column: 5)
!2529 = !DILocation(line: 976, column: 26, scope: !2528, inlinedAt: !2523, atomGroup: 8, atomRank: 2)
!2530 = !DILocation(line: 976, column: 19, scope: !2528, inlinedAt: !2523, atomGroup: 3, atomRank: 1)
!2531 = !DILocation(line: 976, column: 5, scope: !2518, inlinedAt: !2523, atomGroup: 4, atomRank: 1)
!2532 = distinct !{!2532, !2533, !2534}
!2533 = !DILocation(line: 976, column: 5, scope: !2518, inlinedAt: !2523)
!2534 = !DILocation(line: 981, column: 5, scope: !2518, inlinedAt: !2523)
!2535 = !DILocation(line: 514, column: 5, scope: !2509)
!2536 = !DILocation(line: 515, column: 1, scope: !2509, atomGroup: 3, atomRank: 1)
!2537 = !DILocation(line: 0, scope: !2518)
!2538 = !DILocation(line: 976, column: 5, scope: !2518, atomGroup: 150, atomRank: 1)
!2539 = !DILocation(line: 980, column: 15, scope: !2527, atomGroup: 7, atomRank: 2)
!2540 = !DILocation(line: 976, column: 26, scope: !2528, atomGroup: 8, atomRank: 2)
!2541 = !DILocation(line: 976, column: 19, scope: !2528, atomGroup: 3, atomRank: 1)
!2542 = !DILocation(line: 976, column: 5, scope: !2518, atomGroup: 4, atomRank: 1)
!2543 = distinct !{!2543, !2544, !2545}
!2544 = !DILocation(line: 976, column: 5, scope: !2518)
!2545 = !DILocation(line: 981, column: 5, scope: !2518)
!2546 = !DILocation(line: 976, scope: !2518, atomGroup: 2, atomRank: 1)
!2547 = !DILocation(line: 982, column: 5, scope: !2518, atomGroup: 11, atomRank: 1)
!2548 = distinct !DISubprogram(name: "Font_PrintNumAt", scope: !128, file: !128, line: 518, type: !2549, scopeLine: 518, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2551, keyInstructions: true)
!2549 = !DISubroutineType(types: !2550)
!2550 = !{null, !26, !26, !26, !26}
!2551 = !{!2552, !2553, !2554, !2555}
!2552 = !DILocalVariable(name: "x", arg: 1, scope: !2548, file: !128, line: 518, type: !26)
!2553 = !DILocalVariable(name: "y", arg: 2, scope: !2548, file: !128, line: 518, type: !26)
!2554 = !DILocalVariable(name: "value", arg: 3, scope: !2548, file: !128, line: 518, type: !26)
!2555 = !DILocalVariable(name: "digits", arg: 4, scope: !2548, file: !128, line: 518, type: !26)
!2556 = !DILocation(line: 0, scope: !2548)
!2557 = !DILocation(line: 519, column: 16, scope: !2558, atomGroup: 1, atomRank: 2)
!2558 = distinct !DILexicalBlock(scope: !2548, file: !128, line: 519, column: 9)
!2559 = !DILocation(line: 519, column: 16, scope: !2558, atomGroup: 1, atomRank: 1)
!2560 = !DILocation(line: 0, scope: !2518, inlinedAt: !2561)
!2561 = distinct !DILocation(line: 520, column: 18, scope: !2562)
!2562 = distinct !DILexicalBlock(scope: !2558, file: !128, line: 519, column: 22)
!2563 = !DILocation(line: 976, column: 5, scope: !2518, inlinedAt: !2561, atomGroup: 150, atomRank: 1)
!2564 = !DILocation(line: 980, column: 15, scope: !2527, inlinedAt: !2561, atomGroup: 7, atomRank: 2)
!2565 = !DILocation(line: 976, column: 26, scope: !2528, inlinedAt: !2561, atomGroup: 8, atomRank: 2)
!2566 = !DILocation(line: 976, column: 19, scope: !2528, inlinedAt: !2561, atomGroup: 3, atomRank: 1)
!2567 = !DILocation(line: 976, column: 5, scope: !2518, inlinedAt: !2561, atomGroup: 4, atomRank: 1)
!2568 = distinct !{!2568, !2569, !2570}
!2569 = !DILocation(line: 976, column: 5, scope: !2518, inlinedAt: !2561)
!2570 = !DILocation(line: 981, column: 5, scope: !2518, inlinedAt: !2561)
!2571 = !DILocation(line: 0, scope: !1962, inlinedAt: !2572)
!2572 = distinct !DILocation(line: 522, column: 5, scope: !2548)
!2573 = !DILocation(line: 0, scope: !1668, inlinedAt: !2574)
!2574 = distinct !DILocation(line: 466, column: 12, scope: !1962, inlinedAt: !2572)
!2575 = !DILocation(line: 1043, column: 13, scope: !1681, inlinedAt: !2576)
!2576 = distinct !DILocation(line: 1053, column: 36, scope: !1668, inlinedAt: !2574)
!2577 = !DILocation(line: 1043, column: 36, scope: !1681, inlinedAt: !2576)
!2578 = !DILocation(line: 1043, column: 36, scope: !1681, inlinedAt: !2576, atomGroup: 2, atomRank: 2)
!2579 = !DILocation(line: 1043, column: 36, scope: !1681, inlinedAt: !2576, atomGroup: 2, atomRank: 1)
!2580 = !DILocation(line: 1043, column: 13, scope: !1681, inlinedAt: !2576, atomGroup: 1, atomRank: 3)
!2581 = !DILocation(line: 1055, column: 10, scope: !1668, inlinedAt: !2574)
!2582 = !DILocation(line: 1055, column: 14, scope: !1668, inlinedAt: !2574, atomGroup: 2, atomRank: 1)
!2583 = !DILocation(line: 1056, column: 14, scope: !1668, inlinedAt: !2574, atomGroup: 3, atomRank: 2)
!2584 = !DILocation(line: 1056, column: 10, scope: !1668, inlinedAt: !2574)
!2585 = !DILocation(line: 1056, column: 12, scope: !1668, inlinedAt: !2574, atomGroup: 3, atomRank: 1)
!2586 = !DILocation(line: 1057, column: 14, scope: !1668, inlinedAt: !2574, atomGroup: 4, atomRank: 2)
!2587 = !DILocation(line: 1057, column: 10, scope: !1668, inlinedAt: !2574)
!2588 = !DILocation(line: 1057, column: 12, scope: !1668, inlinedAt: !2574, atomGroup: 4, atomRank: 1)
!2589 = !DILocation(line: 1058, column: 19, scope: !1668, inlinedAt: !2574, atomGroup: 5, atomRank: 2)
!2590 = !DILocation(line: 1058, column: 10, scope: !1668, inlinedAt: !2574)
!2591 = !DILocation(line: 1058, column: 17, scope: !1668, inlinedAt: !2574, atomGroup: 5, atomRank: 1)
!2592 = !DILocation(line: 1059, column: 10, scope: !1668, inlinedAt: !2574)
!2593 = !DILocation(line: 1059, column: 16, scope: !1668, inlinedAt: !2574, atomGroup: 6, atomRank: 1)
!2594 = !DILocation(line: 1060, column: 15, scope: !1668, inlinedAt: !2574, atomGroup: 7, atomRank: 1)
!2595 = !DILocation(line: 1061, column: 30, scope: !1668, inlinedAt: !2574)
!2596 = !DILocation(line: 1061, column: 50, scope: !1668, inlinedAt: !2574)
!2597 = !DILocation(line: 1061, column: 37, scope: !1668, inlinedAt: !2574, atomGroup: 8, atomRank: 2)
!2598 = !DILocation(line: 1061, column: 10, scope: !1668, inlinedAt: !2574)
!2599 = !DILocation(line: 1061, column: 17, scope: !1668, inlinedAt: !2574, atomGroup: 8, atomRank: 1)
!2600 = !DILocation(line: 1062, column: 30, scope: !1668, inlinedAt: !2574)
!2601 = !DILocation(line: 1062, column: 50, scope: !1668, inlinedAt: !2574)
!2602 = !DILocation(line: 1062, column: 37, scope: !1668, inlinedAt: !2574, atomGroup: 9, atomRank: 2)
!2603 = !DILocation(line: 1062, column: 10, scope: !1668, inlinedAt: !2574)
!2604 = !DILocation(line: 1062, column: 17, scope: !1668, inlinedAt: !2574, atomGroup: 9, atomRank: 1)
!2605 = !DILocation(line: 1063, column: 32, scope: !1668, inlinedAt: !2574, atomGroup: 10, atomRank: 3)
!2606 = !DILocation(line: 1063, column: 21, scope: !1668, inlinedAt: !2574, atomGroup: 10, atomRank: 2)
!2607 = !DILocation(line: 1063, column: 10, scope: !1668, inlinedAt: !2574)
!2608 = !DILocation(line: 1063, column: 19, scope: !1668, inlinedAt: !2574, atomGroup: 10, atomRank: 1)
!2609 = !DILocation(line: 1064, column: 32, scope: !1668, inlinedAt: !2574, atomGroup: 11, atomRank: 3)
!2610 = !DILocation(line: 1064, column: 21, scope: !1668, inlinedAt: !2574, atomGroup: 11, atomRank: 2)
!2611 = !DILocation(line: 1064, column: 10, scope: !1668, inlinedAt: !2574)
!2612 = !DILocation(line: 1064, column: 19, scope: !1668, inlinedAt: !2574, atomGroup: 11, atomRank: 1)
!2613 = !DILocation(line: 1065, column: 29, scope: !1668, inlinedAt: !2574, atomGroup: 12, atomRank: 2)
!2614 = !DILocation(line: 1065, column: 10, scope: !1668, inlinedAt: !2574)
!2615 = !DILocation(line: 1065, column: 16, scope: !1668, inlinedAt: !2574, atomGroup: 12, atomRank: 1)
!2616 = !DILocation(line: 1066, column: 30, scope: !1668, inlinedAt: !2574, atomGroup: 13, atomRank: 2)
!2617 = !DILocation(line: 1066, column: 10, scope: !1668, inlinedAt: !2574)
!2618 = !DILocation(line: 1066, column: 17, scope: !1668, inlinedAt: !2574, atomGroup: 13, atomRank: 1)
!2619 = !DILocation(line: 1067, column: 29, scope: !1668, inlinedAt: !2574, atomGroup: 14, atomRank: 2)
!2620 = !DILocation(line: 1067, column: 10, scope: !1668, inlinedAt: !2574)
!2621 = !DILocation(line: 1067, column: 16, scope: !1668, inlinedAt: !2574, atomGroup: 14, atomRank: 1)
!2622 = !DILocation(line: 1068, column: 29, scope: !1668, inlinedAt: !2574, atomGroup: 15, atomRank: 2)
!2623 = !DILocation(line: 1068, column: 10, scope: !1668, inlinedAt: !2574)
!2624 = !DILocation(line: 1068, column: 16, scope: !1668, inlinedAt: !2574, atomGroup: 15, atomRank: 1)
!2625 = !DILocation(line: 1069, column: 30, scope: !1668, inlinedAt: !2574, atomGroup: 16, atomRank: 2)
!2626 = !DILocation(line: 1069, column: 10, scope: !1668, inlinedAt: !2574)
!2627 = !DILocation(line: 1069, column: 17, scope: !1668, inlinedAt: !2574, atomGroup: 16, atomRank: 1)
!2628 = !DILocation(line: 1070, column: 30, scope: !1668, inlinedAt: !2574, atomGroup: 17, atomRank: 2)
!2629 = !DILocation(line: 1070, column: 10, scope: !1668, inlinedAt: !2574)
!2630 = !DILocation(line: 1070, column: 17, scope: !1668, inlinedAt: !2574, atomGroup: 17, atomRank: 1)
!2631 = !DILocation(line: 1071, column: 30, scope: !1668, inlinedAt: !2574, atomGroup: 18, atomRank: 2)
!2632 = !DILocation(line: 1071, column: 10, scope: !1668, inlinedAt: !2574)
!2633 = !DILocation(line: 1071, column: 17, scope: !1668, inlinedAt: !2574, atomGroup: 18, atomRank: 1)
!2634 = !DILocation(line: 1072, column: 30, scope: !1668, inlinedAt: !2574, atomGroup: 19, atomRank: 2)
!2635 = !DILocation(line: 1072, column: 10, scope: !1668, inlinedAt: !2574)
!2636 = !DILocation(line: 1072, column: 17, scope: !1668, inlinedAt: !2574, atomGroup: 19, atomRank: 1)
!2637 = !DILocation(line: 1073, column: 33, scope: !1668, inlinedAt: !2574, atomGroup: 20, atomRank: 2)
!2638 = !DILocation(line: 1073, column: 10, scope: !1668, inlinedAt: !2574)
!2639 = !DILocation(line: 1073, column: 20, scope: !1668, inlinedAt: !2574, atomGroup: 20, atomRank: 1)
!2640 = !DILocation(line: 1074, column: 34, scope: !1668, inlinedAt: !2574, atomGroup: 21, atomRank: 2)
!2641 = !DILocation(line: 1074, column: 10, scope: !1668, inlinedAt: !2574)
!2642 = !DILocation(line: 1074, column: 21, scope: !1668, inlinedAt: !2574, atomGroup: 21, atomRank: 1)
!2643 = !DILocation(line: 1075, column: 35, scope: !1668, inlinedAt: !2574, atomGroup: 22, atomRank: 2)
!2644 = !DILocation(line: 1075, column: 10, scope: !1668, inlinedAt: !2574)
!2645 = !DILocation(line: 1075, column: 22, scope: !1668, inlinedAt: !2574, atomGroup: 22, atomRank: 1)
!2646 = !DILocation(line: 1076, column: 32, scope: !1668, inlinedAt: !2574, atomGroup: 23, atomRank: 2)
!2647 = !DILocation(line: 1076, column: 10, scope: !1668, inlinedAt: !2574)
!2648 = !DILocation(line: 1076, column: 19, scope: !1668, inlinedAt: !2574, atomGroup: 23, atomRank: 1)
!2649 = !DILocation(line: 1077, column: 32, scope: !1668, inlinedAt: !2574, atomGroup: 24, atomRank: 2)
!2650 = !DILocation(line: 1077, column: 10, scope: !1668, inlinedAt: !2574)
!2651 = !DILocation(line: 1077, column: 19, scope: !1668, inlinedAt: !2574, atomGroup: 24, atomRank: 1)
!2652 = !DILocation(line: 1078, column: 29, scope: !1668, inlinedAt: !2574, atomGroup: 25, atomRank: 2)
!2653 = !DILocation(line: 1078, column: 10, scope: !1668, inlinedAt: !2574)
!2654 = !DILocation(line: 1078, column: 16, scope: !1668, inlinedAt: !2574, atomGroup: 25, atomRank: 1)
!2655 = !DILocation(line: 1079, column: 27, scope: !1668, inlinedAt: !2574, atomGroup: 26, atomRank: 2)
!2656 = !DILocation(line: 1079, column: 10, scope: !1668, inlinedAt: !2574)
!2657 = !DILocation(line: 1079, column: 14, scope: !1668, inlinedAt: !2574, atomGroup: 26, atomRank: 1)
!2658 = !DILocation(line: 1080, column: 30, scope: !1668, inlinedAt: !2574, atomGroup: 27, atomRank: 2)
!2659 = !DILocation(line: 1080, column: 10, scope: !1668, inlinedAt: !2574)
!2660 = !DILocation(line: 1080, column: 17, scope: !1668, inlinedAt: !2574, atomGroup: 27, atomRank: 1)
!2661 = !DILocation(line: 1081, column: 10, scope: !1668, inlinedAt: !2574)
!2662 = !DILocation(line: 1081, column: 19, scope: !1668, inlinedAt: !2574, atomGroup: 28, atomRank: 1)
!2663 = !DILocation(line: 1085, column: 9, scope: !1774, inlinedAt: !2574)
!2664 = !DILocation(line: 523, column: 1, scope: !2548, atomGroup: 3, atomRank: 1)
!2665 = distinct !DISubprogram(name: "Font_SetCursorState", scope: !128, file: !128, line: 526, type: !2666, scopeLine: 526, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2676, keyInstructions: true)
!2666 = !DISubroutineType(types: !2667)
!2667 = !{null, !2668}
!2668 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2669, size: 64)
!2669 = !DIDerivedType(tag: DW_TAG_typedef, name: "FontCursor", file: !11, line: 79, baseType: !2670)
!2670 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "FontCursor", file: !11, line: 74, size: 128, elements: !2671)
!2671 = !{!2672, !2673, !2674, !2675}
!2672 = !DIDerivedType(tag: DW_TAG_member, name: "homeX", scope: !2670, file: !11, line: 75, baseType: !26, size: 32)
!2673 = !DIDerivedType(tag: DW_TAG_member, name: "homeY", scope: !2670, file: !11, line: 76, baseType: !26, size: 32, offset: 32)
!2674 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !2670, file: !11, line: 77, baseType: !26, size: 32, offset: 64)
!2675 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !2670, file: !11, line: 78, baseType: !26, size: 32, offset: 96)
!2676 = !{!2677}
!2677 = !DILocalVariable(name: "cursor", arg: 1, scope: !2665, file: !128, line: 526, type: !2668)
!2678 = !DILocation(line: 0, scope: !2665)
!2679 = !DILocation(line: 527, column: 19, scope: !2665, atomGroup: 1, atomRank: 1)
!2680 = !DILocation(line: 528, column: 1, scope: !2665, atomGroup: 2, atomRank: 1)
!2681 = distinct !DISubprogram(name: "Font_PushCursor", scope: !128, file: !128, line: 531, type: !688, scopeLine: 531, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!2682 = !DILocation(line: 532, column: 5, scope: !2681)
!2683 = !DILocation(line: 532, column: 22, scope: !2681)
!2684 = !DILocation(line: 532, column: 42, scope: !2681, atomGroup: 1, atomRank: 1)
!2685 = !DILocation(line: 533, column: 21, scope: !2681)
!2686 = !DILocation(line: 533, column: 21, scope: !2681, atomGroup: 2, atomRank: 2)
!2687 = !DILocation(line: 533, column: 21, scope: !2681, atomGroup: 2, atomRank: 1)
!2688 = !DILocation(line: 534, column: 1, scope: !2681, atomGroup: 3, atomRank: 1)
!2689 = distinct !DISubprogram(name: "Font_PopCursor", scope: !128, file: !128, line: 537, type: !688, scopeLine: 537, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!2690 = !DILocation(line: 538, column: 21, scope: !2689)
!2691 = !DILocation(line: 538, column: 21, scope: !2689, atomGroup: 1, atomRank: 2)
!2692 = !DILocation(line: 538, column: 21, scope: !2689, atomGroup: 1, atomRank: 1)
!2693 = !DILocation(line: 539, column: 19, scope: !2689)
!2694 = !DILocation(line: 539, column: 19, scope: !2689, atomGroup: 2, atomRank: 1)
!2695 = !DILocation(line: 540, column: 1, scope: !2689, atomGroup: 3, atomRank: 1)
!2696 = distinct !DISubprogram(name: "Font_SetHome", scope: !128, file: !128, line: 543, type: !477, scopeLine: 543, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2697, keyInstructions: true)
!2697 = !{!2698, !2699}
!2698 = !DILocalVariable(name: "x", arg: 1, scope: !2696, file: !128, line: 543, type: !26)
!2699 = !DILocalVariable(name: "y", arg: 2, scope: !2696, file: !128, line: 543, type: !26)
!2700 = !DILocation(line: 0, scope: !2696)
!2701 = !DILocation(line: 544, column: 23, scope: !2696, atomGroup: 1, atomRank: 1)
!2702 = !DILocation(line: 545, column: 23, scope: !2696, atomGroup: 2, atomRank: 1)
!2703 = !DILocation(line: 569, column: 19, scope: !1004, inlinedAt: !2704, atomGroup: 1, atomRank: 1)
!2704 = distinct !DILocation(line: 546, column: 5, scope: !2696)
!2705 = !DILocation(line: 570, column: 19, scope: !1004, inlinedAt: !2704, atomGroup: 2, atomRank: 1)
!2706 = !DILocation(line: 547, column: 1, scope: !2696, atomGroup: 3, atomRank: 1)
!2707 = distinct !DISubprogram(name: "Font_GetHome", scope: !128, file: !128, line: 550, type: !2708, scopeLine: 550, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2710, keyInstructions: true)
!2708 = !DISubroutineType(types: !2709)
!2709 = !{null, !105, !105}
!2710 = !{!2711, !2712}
!2711 = !DILocalVariable(name: "x", arg: 1, scope: !2707, file: !128, line: 550, type: !105)
!2712 = !DILocalVariable(name: "y", arg: 2, scope: !2707, file: !128, line: 550, type: !105)
!2713 = !DILocation(line: 0, scope: !2707)
!2714 = !DILocation(line: 551, column: 22, scope: !2707, atomGroup: 1, atomRank: 2)
!2715 = !DILocation(line: 551, column: 8, scope: !2707, atomGroup: 1, atomRank: 1)
!2716 = !DILocation(line: 552, column: 22, scope: !2707, atomGroup: 2, atomRank: 2)
!2717 = !DILocation(line: 552, column: 8, scope: !2707, atomGroup: 2, atomRank: 1)
!2718 = !DILocation(line: 553, column: 1, scope: !2707, atomGroup: 3, atomRank: 1)
!2719 = distinct !DISubprogram(name: "Font_SetCursor", scope: !128, file: !128, line: 556, type: !477, scopeLine: 556, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2720, keyInstructions: true)
!2720 = !{!2721, !2722}
!2721 = !DILocalVariable(name: "x", arg: 1, scope: !2719, file: !128, line: 556, type: !26)
!2722 = !DILocalVariable(name: "y", arg: 2, scope: !2719, file: !128, line: 556, type: !26)
!2723 = !DILocation(line: 0, scope: !2719)
!2724 = !DILocation(line: 557, column: 19, scope: !2719, atomGroup: 1, atomRank: 1)
!2725 = !DILocation(line: 558, column: 19, scope: !2719, atomGroup: 2, atomRank: 1)
!2726 = !DILocation(line: 559, column: 1, scope: !2719, atomGroup: 3, atomRank: 1)
!2727 = distinct !DISubprogram(name: "Font_GetCursor", scope: !128, file: !128, line: 562, type: !2708, scopeLine: 562, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2728, keyInstructions: true)
!2728 = !{!2729, !2730}
!2729 = !DILocalVariable(name: "x", arg: 1, scope: !2727, file: !128, line: 562, type: !105)
!2730 = !DILocalVariable(name: "y", arg: 2, scope: !2727, file: !128, line: 562, type: !105)
!2731 = !DILocation(line: 0, scope: !2727)
!2732 = !DILocation(line: 563, column: 22, scope: !2727, atomGroup: 1, atomRank: 2)
!2733 = !DILocation(line: 563, column: 8, scope: !2727, atomGroup: 1, atomRank: 1)
!2734 = !DILocation(line: 564, column: 22, scope: !2727, atomGroup: 2, atomRank: 2)
!2735 = !DILocation(line: 564, column: 8, scope: !2727, atomGroup: 2, atomRank: 1)
!2736 = !DILocation(line: 565, column: 1, scope: !2727, atomGroup: 3, atomRank: 1)
!2737 = distinct !DISubprogram(name: "Font_NewLine", scope: !128, file: !128, line: 574, type: !688, scopeLine: 574, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!2738 = !DILocation(line: 575, column: 33, scope: !2737, atomGroup: 1, atomRank: 2)
!2739 = !DILocation(line: 575, column: 19, scope: !2737, atomGroup: 1, atomRank: 1)
!2740 = !DILocation(line: 576, column: 34, scope: !2737)
!2741 = !DILocation(line: 576, column: 63, scope: !2737)
!2742 = !DILocation(line: 576, column: 50, scope: !2737)
!2743 = !DILocation(line: 576, column: 28, scope: !2737)
!2744 = !DILocation(line: 576, column: 87, scope: !2737)
!2745 = !DILocation(line: 576, column: 107, scope: !2737)
!2746 = !DILocation(line: 576, column: 94, scope: !2737)
!2747 = !DILocation(line: 576, column: 73, scope: !2737)
!2748 = !DILocation(line: 576, column: 22, scope: !2737)
!2749 = !DILocation(line: 576, column: 19, scope: !2737)
!2750 = !DILocation(line: 576, column: 19, scope: !2737, atomGroup: 2, atomRank: 2)
!2751 = !DILocation(line: 576, column: 19, scope: !2737, atomGroup: 2, atomRank: 1)
!2752 = !DILocation(line: 577, column: 1, scope: !2737, atomGroup: 3, atomRank: 1)
!2753 = distinct !DISubprogram(name: "Font_SetStyle", scope: !128, file: !128, line: 580, type: !2754, scopeLine: 580, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2757, keyInstructions: true)
!2754 = !DISubroutineType(types: !2755)
!2755 = !{null, !2756}
!2756 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1237, size: 64)
!2757 = !{!2758}
!2758 = !DILocalVariable(name: "style", arg: 1, scope: !2753, file: !128, line: 580, type: !2756)
!2759 = !DILocation(line: 0, scope: !2753)
!2760 = !DILocation(line: 581, column: 18, scope: !2753, atomGroup: 1, atomRank: 1)
!2761 = !DILocation(line: 582, column: 1, scope: !2753, atomGroup: 2, atomRank: 1)
!2762 = distinct !DISubprogram(name: "Font_GetStyle", scope: !128, file: !128, line: 585, type: !2763, scopeLine: 585, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!2763 = !DISubroutineType(types: !2764)
!2764 = !{!2756}
!2765 = !DILocation(line: 586, column: 5, scope: !2762, atomGroup: 1, atomRank: 1)
!2766 = distinct !DISubprogram(name: "Font_PushStyle", scope: !128, file: !128, line: 590, type: !688, scopeLine: 590, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!2767 = !DILocation(line: 591, column: 5, scope: !2766)
!2768 = !DILocation(line: 591, column: 21, scope: !2766)
!2769 = !DILocation(line: 591, column: 40, scope: !2766, atomGroup: 1, atomRank: 1)
!2770 = !DILocation(line: 592, column: 20, scope: !2766)
!2771 = !DILocation(line: 592, column: 20, scope: !2766, atomGroup: 2, atomRank: 2)
!2772 = !DILocation(line: 592, column: 20, scope: !2766, atomGroup: 2, atomRank: 1)
!2773 = !DILocation(line: 593, column: 1, scope: !2766, atomGroup: 3, atomRank: 1)
!2774 = distinct !DISubprogram(name: "Font_PopStyle", scope: !128, file: !128, line: 596, type: !688, scopeLine: 596, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!2775 = !DILocation(line: 597, column: 20, scope: !2774)
!2776 = !DILocation(line: 597, column: 20, scope: !2774, atomGroup: 1, atomRank: 2)
!2777 = !DILocation(line: 597, column: 20, scope: !2774, atomGroup: 1, atomRank: 1)
!2778 = !DILocation(line: 598, column: 18, scope: !2774)
!2779 = !DILocation(line: 598, column: 18, scope: !2774, atomGroup: 2, atomRank: 1)
!2780 = !DILocation(line: 599, column: 1, scope: !2774, atomGroup: 3, atomRank: 1)
!2781 = distinct !DISubprogram(name: "Font_SetColor", scope: !128, file: !128, line: 602, type: !2782, scopeLine: 602, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2784, keyInstructions: true)
!2782 = !DISubroutineType(types: !2783)
!2783 = !{null, !85}
!2784 = !{!2785}
!2785 = !DILocalVariable(name: "color", arg: 1, scope: !2781, file: !128, line: 602, type: !85)
!2786 = !DILocation(line: 0, scope: !2781)
!2787 = !DILocation(line: 603, column: 22, scope: !2781, atomGroup: 1, atomRank: 1)
!2788 = !DILocation(line: 604, column: 1, scope: !2781, atomGroup: 2, atomRank: 1)
!2789 = distinct !DISubprogram(name: "Font_GetColor", scope: !128, file: !128, line: 606, type: !2790, scopeLine: 606, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!2790 = !DISubroutineType(types: !2791)
!2791 = !{!85}
!2792 = !DILocation(line: 607, column: 23, scope: !2789, atomGroup: 1, atomRank: 2)
!2793 = !DILocation(line: 607, column: 5, scope: !2789, atomGroup: 1, atomRank: 1)
!2794 = distinct !DISubprogram(name: "Font_SetScale", scope: !128, file: !128, line: 611, type: !2795, scopeLine: 611, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2797, keyInstructions: true)
!2795 = !DISubroutineType(types: !2796)
!2796 = !{null, !63}
!2797 = !{!2798}
!2798 = !DILocalVariable(name: "scale", arg: 1, scope: !2794, file: !128, line: 611, type: !63)
!2799 = !DILocation(line: 0, scope: !2794)
!2800 = !DILocation(line: 612, column: 22, scope: !2794, atomGroup: 1, atomRank: 1)
!2801 = !DILocation(line: 613, column: 1, scope: !2794, atomGroup: 2, atomRank: 1)
!2802 = distinct !DISubprogram(name: "Font_GetScale", scope: !128, file: !128, line: 615, type: !2803, scopeLine: 615, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!2803 = !DISubroutineType(types: !2804)
!2804 = !{!63}
!2805 = !DILocation(line: 616, column: 23, scope: !2802, atomGroup: 1, atomRank: 2)
!2806 = !DILocation(line: 616, column: 5, scope: !2802, atomGroup: 1, atomRank: 1)
!2807 = distinct !DISubprogram(name: "Font_SetScaleXY", scope: !128, file: !128, line: 620, type: !2808, scopeLine: 620, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2810, keyInstructions: true)
!2808 = !DISubroutineType(types: !2809)
!2809 = !{null, !63, !63}
!2810 = !{!2811, !2812}
!2811 = !DILocalVariable(name: "x", arg: 1, scope: !2807, file: !128, line: 620, type: !63)
!2812 = !DILocalVariable(name: "y", arg: 2, scope: !2807, file: !128, line: 620, type: !63)
!2813 = !DILocation(line: 0, scope: !2807)
!2814 = !DILocation(line: 621, column: 23, scope: !2807, atomGroup: 1, atomRank: 1)
!2815 = !DILocation(line: 622, column: 23, scope: !2807, atomGroup: 2, atomRank: 1)
!2816 = !DILocation(line: 623, column: 1, scope: !2807, atomGroup: 3, atomRank: 1)
!2817 = distinct !DISubprogram(name: "Font_GetScaleXY", scope: !128, file: !128, line: 625, type: !2818, scopeLine: 625, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2821, keyInstructions: true)
!2818 = !DISubroutineType(types: !2819)
!2819 = !{null, !2820, !2820}
!2820 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !63, size: 64)
!2821 = !{!2822, !2823}
!2822 = !DILocalVariable(name: "x", arg: 1, scope: !2817, file: !128, line: 625, type: !2820)
!2823 = !DILocalVariable(name: "y", arg: 2, scope: !2817, file: !128, line: 625, type: !2820)
!2824 = !DILocation(line: 0, scope: !2817)
!2825 = !DILocation(line: 626, column: 21, scope: !2817, atomGroup: 1, atomRank: 2)
!2826 = !DILocation(line: 626, column: 8, scope: !2817, atomGroup: 1, atomRank: 1)
!2827 = !DILocation(line: 627, column: 21, scope: !2817, atomGroup: 2, atomRank: 2)
!2828 = !DILocation(line: 627, column: 8, scope: !2817, atomGroup: 2, atomRank: 1)
!2829 = !DILocation(line: 628, column: 1, scope: !2817, atomGroup: 3, atomRank: 1)
!2830 = distinct !DISubprogram(name: "Font_SetSpacing", scope: !128, file: !128, line: 631, type: !477, scopeLine: 631, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2831, keyInstructions: true)
!2831 = !{!2832, !2833}
!2832 = !DILocalVariable(name: "x", arg: 1, scope: !2830, file: !128, line: 631, type: !26)
!2833 = !DILocalVariable(name: "y", arg: 2, scope: !2830, file: !128, line: 631, type: !26)
!2834 = !DILocation(line: 0, scope: !2830)
!2835 = !DILocation(line: 632, column: 25, scope: !2830, atomGroup: 1, atomRank: 1)
!2836 = !DILocation(line: 633, column: 25, scope: !2830, atomGroup: 2, atomRank: 1)
!2837 = !DILocation(line: 634, column: 1, scope: !2830, atomGroup: 3, atomRank: 1)
!2838 = distinct !DISubprogram(name: "Font_GetSpacing", scope: !128, file: !128, line: 636, type: !2708, scopeLine: 636, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2839, keyInstructions: true)
!2839 = !{!2840, !2841}
!2840 = !DILocalVariable(name: "x", arg: 1, scope: !2838, file: !128, line: 636, type: !105)
!2841 = !DILocalVariable(name: "y", arg: 2, scope: !2838, file: !128, line: 636, type: !105)
!2842 = !DILocation(line: 0, scope: !2838)
!2843 = !DILocation(line: 637, column: 21, scope: !2838, atomGroup: 1, atomRank: 2)
!2844 = !DILocation(line: 637, column: 8, scope: !2838, atomGroup: 1, atomRank: 1)
!2845 = !DILocation(line: 638, column: 21, scope: !2838, atomGroup: 2, atomRank: 2)
!2846 = !DILocation(line: 638, column: 8, scope: !2838, atomGroup: 2, atomRank: 1)
!2847 = !DILocation(line: 639, column: 1, scope: !2838, atomGroup: 3, atomRank: 1)
!2848 = distinct !DISubprogram(name: "Font_SetClip", scope: !128, file: !128, line: 642, type: !2549, scopeLine: 642, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2849, keyInstructions: true)
!2849 = !{!2850, !2851, !2852, !2853}
!2850 = !DILocalVariable(name: "x0", arg: 1, scope: !2848, file: !128, line: 642, type: !26)
!2851 = !DILocalVariable(name: "y0", arg: 2, scope: !2848, file: !128, line: 642, type: !26)
!2852 = !DILocalVariable(name: "x1", arg: 3, scope: !2848, file: !128, line: 642, type: !26)
!2853 = !DILocalVariable(name: "y1", arg: 4, scope: !2848, file: !128, line: 642, type: !26)
!2854 = !DILocation(line: 0, scope: !2848)
!2855 = !DILocation(line: 643, column: 25, scope: !2848, atomGroup: 1, atomRank: 2)
!2856 = !DILocation(line: 643, column: 23, scope: !2848, atomGroup: 1, atomRank: 1)
!2857 = !DILocation(line: 644, column: 25, scope: !2848, atomGroup: 2, atomRank: 2)
!2858 = !DILocation(line: 644, column: 23, scope: !2848, atomGroup: 2, atomRank: 1)
!2859 = !DILocation(line: 645, column: 25, scope: !2848, atomGroup: 3, atomRank: 2)
!2860 = !DILocation(line: 645, column: 23, scope: !2848, atomGroup: 3, atomRank: 1)
!2861 = !DILocation(line: 646, column: 25, scope: !2848, atomGroup: 4, atomRank: 2)
!2862 = !DILocation(line: 646, column: 23, scope: !2848, atomGroup: 4, atomRank: 1)
!2863 = !DILocation(line: 647, column: 1, scope: !2848, atomGroup: 5, atomRank: 1)
!2864 = distinct !DISubprogram(name: "Font_GetClip", scope: !128, file: !128, line: 649, type: !2865, scopeLine: 649, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2867, keyInstructions: true)
!2865 = !DISubroutineType(types: !2866)
!2866 = !{null, !105, !105, !105, !105}
!2867 = !{!2868, !2869, !2870, !2871}
!2868 = !DILocalVariable(name: "x0", arg: 1, scope: !2864, file: !128, line: 649, type: !105)
!2869 = !DILocalVariable(name: "y0", arg: 2, scope: !2864, file: !128, line: 649, type: !105)
!2870 = !DILocalVariable(name: "x1", arg: 3, scope: !2864, file: !128, line: 649, type: !105)
!2871 = !DILocalVariable(name: "y1", arg: 4, scope: !2864, file: !128, line: 649, type: !105)
!2872 = !DILocation(line: 0, scope: !2864)
!2873 = !DILocation(line: 650, column: 22, scope: !2864, atomGroup: 1, atomRank: 3)
!2874 = !DILocation(line: 650, column: 11, scope: !2864, atomGroup: 1, atomRank: 2)
!2875 = !DILocation(line: 650, column: 9, scope: !2864, atomGroup: 1, atomRank: 1)
!2876 = !DILocation(line: 651, column: 22, scope: !2864, atomGroup: 2, atomRank: 3)
!2877 = !DILocation(line: 651, column: 11, scope: !2864, atomGroup: 2, atomRank: 2)
!2878 = !DILocation(line: 651, column: 9, scope: !2864, atomGroup: 2, atomRank: 1)
!2879 = !DILocation(line: 652, column: 22, scope: !2864, atomGroup: 3, atomRank: 3)
!2880 = !DILocation(line: 652, column: 11, scope: !2864, atomGroup: 3, atomRank: 2)
!2881 = !DILocation(line: 652, column: 9, scope: !2864, atomGroup: 3, atomRank: 1)
!2882 = !DILocation(line: 653, column: 22, scope: !2864, atomGroup: 4, atomRank: 3)
!2883 = !DILocation(line: 653, column: 11, scope: !2864, atomGroup: 4, atomRank: 2)
!2884 = !DILocation(line: 653, column: 9, scope: !2864, atomGroup: 4, atomRank: 1)
!2885 = !DILocation(line: 654, column: 1, scope: !2864, atomGroup: 5, atomRank: 1)
!2886 = distinct !DISubprogram(name: "Font_SetAlign", scope: !128, file: !128, line: 657, type: !469, scopeLine: 657, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2887, keyInstructions: true)
!2887 = !{!2888}
!2888 = !DILocalVariable(name: "align", arg: 1, scope: !2886, file: !128, line: 657, type: !26)
!2889 = !DILocation(line: 0, scope: !2886)
!2890 = !DILocation(line: 658, column: 22, scope: !2886, atomGroup: 1, atomRank: 1)
!2891 = !DILocation(line: 659, column: 1, scope: !2886, atomGroup: 2, atomRank: 1)
!2892 = distinct !DISubprogram(name: "Font_GetAlign", scope: !128, file: !128, line: 661, type: !1203, scopeLine: 661, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!2893 = !DILocation(line: 662, column: 23, scope: !2892, atomGroup: 1, atomRank: 2)
!2894 = !DILocation(line: 662, column: 5, scope: !2892, atomGroup: 1, atomRank: 1)
!2895 = distinct !DISubprogram(name: "Font_SetFlags", scope: !128, file: !128, line: 666, type: !469, scopeLine: 666, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2896, keyInstructions: true)
!2896 = !{!2897}
!2897 = !DILocalVariable(name: "flags", arg: 1, scope: !2895, file: !128, line: 666, type: !26)
!2898 = !DILocation(line: 0, scope: !2895)
!2899 = !DILocation(line: 667, column: 22, scope: !2895, atomGroup: 1, atomRank: 1)
!2900 = !DILocation(line: 668, column: 1, scope: !2895, atomGroup: 2, atomRank: 1)
!2901 = distinct !DISubprogram(name: "Font_GetFlags", scope: !128, file: !128, line: 670, type: !1203, scopeLine: 670, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!2902 = !DILocation(line: 671, column: 23, scope: !2901, atomGroup: 1, atomRank: 2)
!2903 = !DILocation(line: 671, column: 5, scope: !2901, atomGroup: 1, atomRank: 1)
!2904 = distinct !DISubprogram(name: "Font_SetShadowMode", scope: !128, file: !128, line: 675, type: !469, scopeLine: 675, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2905, keyInstructions: true)
!2905 = !{!2906}
!2906 = !DILocalVariable(name: "mode", arg: 1, scope: !2904, file: !128, line: 675, type: !26)
!2907 = !DILocation(line: 0, scope: !2904)
!2908 = !DILocation(line: 676, column: 27, scope: !2904, atomGroup: 1, atomRank: 1)
!2909 = !DILocation(line: 677, column: 1, scope: !2904, atomGroup: 2, atomRank: 1)
!2910 = distinct !DISubprogram(name: "Font_GetShadowMode", scope: !128, file: !128, line: 679, type: !1203, scopeLine: 679, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!2911 = !DILocation(line: 680, column: 23, scope: !2910, atomGroup: 1, atomRank: 2)
!2912 = !DILocation(line: 680, column: 5, scope: !2910, atomGroup: 1, atomRank: 1)
!2913 = distinct !DISubprogram(name: "Font_SetShadowColor", scope: !128, file: !128, line: 684, type: !2782, scopeLine: 684, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2914, keyInstructions: true)
!2914 = !{!2915}
!2915 = !DILocalVariable(name: "color", arg: 1, scope: !2913, file: !128, line: 684, type: !85)
!2916 = !DILocation(line: 0, scope: !2913)
!2917 = !DILocation(line: 685, column: 28, scope: !2913, atomGroup: 1, atomRank: 1)
!2918 = !DILocation(line: 686, column: 1, scope: !2913, atomGroup: 2, atomRank: 1)
!2919 = distinct !DISubprogram(name: "Font_GetShadowColor", scope: !128, file: !128, line: 688, type: !2790, scopeLine: 688, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!2920 = !DILocation(line: 689, column: 23, scope: !2919, atomGroup: 1, atomRank: 2)
!2921 = !DILocation(line: 689, column: 5, scope: !2919, atomGroup: 1, atomRank: 1)
!2922 = distinct !DISubprogram(name: "Font_SetShadowOffset", scope: !128, file: !128, line: 693, type: !477, scopeLine: 693, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2923, keyInstructions: true)
!2923 = !{!2924, !2925}
!2924 = !DILocalVariable(name: "dx", arg: 1, scope: !2922, file: !128, line: 693, type: !26)
!2925 = !DILocalVariable(name: "dy", arg: 2, scope: !2922, file: !128, line: 693, type: !26)
!2926 = !DILocation(line: 0, scope: !2922)
!2927 = !DILocation(line: 694, column: 27, scope: !2922, atomGroup: 1, atomRank: 2)
!2928 = !DILocation(line: 694, column: 25, scope: !2922, atomGroup: 1, atomRank: 1)
!2929 = !DILocation(line: 695, column: 27, scope: !2922, atomGroup: 2, atomRank: 2)
!2930 = !DILocation(line: 695, column: 25, scope: !2922, atomGroup: 2, atomRank: 1)
!2931 = !DILocation(line: 696, column: 1, scope: !2922, atomGroup: 3, atomRank: 1)
!2932 = distinct !DISubprogram(name: "Font_GetShadowOffset", scope: !128, file: !128, line: 698, type: !2708, scopeLine: 698, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2933, keyInstructions: true)
!2933 = !{!2934, !2935}
!2934 = !DILocalVariable(name: "dx", arg: 1, scope: !2932, file: !128, line: 698, type: !105)
!2935 = !DILocalVariable(name: "dy", arg: 2, scope: !2932, file: !128, line: 698, type: !105)
!2936 = !DILocation(line: 0, scope: !2932)
!2937 = !DILocation(line: 699, column: 22, scope: !2932, atomGroup: 1, atomRank: 3)
!2938 = !DILocation(line: 699, column: 11, scope: !2932, atomGroup: 1, atomRank: 2)
!2939 = !DILocation(line: 699, column: 9, scope: !2932, atomGroup: 1, atomRank: 1)
!2940 = !DILocation(line: 700, column: 22, scope: !2932, atomGroup: 2, atomRank: 3)
!2941 = !DILocation(line: 700, column: 11, scope: !2932, atomGroup: 2, atomRank: 2)
!2942 = !DILocation(line: 700, column: 9, scope: !2932, atomGroup: 2, atomRank: 1)
!2943 = !DILocation(line: 701, column: 1, scope: !2932, atomGroup: 3, atomRank: 1)
!2944 = distinct !DISubprogram(name: "Font_SetColorRGBA", scope: !128, file: !128, line: 704, type: !2945, scopeLine: 704, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2947, keyInstructions: true)
!2945 = !DISubroutineType(types: !2946)
!2946 = !{null, !16, !16, !16, !26}
!2947 = !{!2948, !2949, !2950, !2951}
!2948 = !DILocalVariable(name: "r", arg: 1, scope: !2944, file: !128, line: 704, type: !16)
!2949 = !DILocalVariable(name: "g", arg: 2, scope: !2944, file: !128, line: 704, type: !16)
!2950 = !DILocalVariable(name: "b", arg: 3, scope: !2944, file: !128, line: 704, type: !16)
!2951 = !DILocalVariable(name: "a", arg: 4, scope: !2944, file: !128, line: 704, type: !26)
!2952 = !DILocation(line: 0, scope: !2944)
!2953 = !DILocation(line: 705, column: 25, scope: !2944)
!2954 = !DILocation(line: 705, column: 32, scope: !2944)
!2955 = !DILocation(line: 705, column: 27, scope: !2944)
!2956 = !DILocation(line: 705, column: 44, scope: !2944)
!2957 = !DILocation(line: 705, column: 46, scope: !2944)
!2958 = !DILocation(line: 705, column: 56, scope: !2944)
!2959 = !DILocation(line: 705, column: 58, scope: !2944)
!2960 = !DILocation(line: 705, column: 53, scope: !2944)
!2961 = !DILocation(line: 705, column: 40, scope: !2944, atomGroup: 1, atomRank: 2)
!2962 = !DILocation(line: 705, column: 22, scope: !2944, atomGroup: 1, atomRank: 1)
!2963 = !DILocation(line: 706, column: 1, scope: !2944, atomGroup: 2, atomRank: 1)
!2964 = distinct !DISubprogram(name: "Font_SetColor2RGBA", scope: !128, file: !128, line: 709, type: !2945, scopeLine: 709, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2965, keyInstructions: true)
!2965 = !{!2966, !2967, !2968, !2969}
!2966 = !DILocalVariable(name: "r", arg: 1, scope: !2964, file: !128, line: 709, type: !16)
!2967 = !DILocalVariable(name: "g", arg: 2, scope: !2964, file: !128, line: 709, type: !16)
!2968 = !DILocalVariable(name: "b", arg: 3, scope: !2964, file: !128, line: 709, type: !16)
!2969 = !DILocalVariable(name: "a", arg: 4, scope: !2964, file: !128, line: 709, type: !26)
!2970 = !DILocation(line: 0, scope: !2964)
!2971 = !DILocation(line: 710, column: 26, scope: !2964)
!2972 = !DILocation(line: 710, column: 33, scope: !2964)
!2973 = !DILocation(line: 710, column: 28, scope: !2964)
!2974 = !DILocation(line: 710, column: 45, scope: !2964)
!2975 = !DILocation(line: 710, column: 47, scope: !2964)
!2976 = !DILocation(line: 710, column: 57, scope: !2964)
!2977 = !DILocation(line: 710, column: 59, scope: !2964)
!2978 = !DILocation(line: 710, column: 54, scope: !2964)
!2979 = !DILocation(line: 710, column: 41, scope: !2964, atomGroup: 1, atomRank: 2)
!2980 = !DILocation(line: 710, column: 23, scope: !2964, atomGroup: 1, atomRank: 1)
!2981 = !DILocation(line: 711, column: 1, scope: !2964, atomGroup: 2, atomRank: 1)
!2982 = distinct !DISubprogram(name: "Font_SetShadowColorRGBA", scope: !128, file: !128, line: 714, type: !2945, scopeLine: 714, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2983, keyInstructions: true)
!2983 = !{!2984, !2985, !2986, !2987}
!2984 = !DILocalVariable(name: "r", arg: 1, scope: !2982, file: !128, line: 714, type: !16)
!2985 = !DILocalVariable(name: "g", arg: 2, scope: !2982, file: !128, line: 714, type: !16)
!2986 = !DILocalVariable(name: "b", arg: 3, scope: !2982, file: !128, line: 714, type: !16)
!2987 = !DILocalVariable(name: "a", arg: 4, scope: !2982, file: !128, line: 714, type: !26)
!2988 = !DILocation(line: 0, scope: !2982)
!2989 = !DILocation(line: 715, column: 31, scope: !2982)
!2990 = !DILocation(line: 715, column: 38, scope: !2982)
!2991 = !DILocation(line: 715, column: 33, scope: !2982)
!2992 = !DILocation(line: 715, column: 50, scope: !2982)
!2993 = !DILocation(line: 715, column: 52, scope: !2982)
!2994 = !DILocation(line: 715, column: 62, scope: !2982)
!2995 = !DILocation(line: 715, column: 64, scope: !2982)
!2996 = !DILocation(line: 715, column: 59, scope: !2982)
!2997 = !DILocation(line: 715, column: 46, scope: !2982, atomGroup: 1, atomRank: 2)
!2998 = !DILocation(line: 715, column: 28, scope: !2982, atomGroup: 1, atomRank: 1)
!2999 = !DILocation(line: 716, column: 1, scope: !2982, atomGroup: 2, atomRank: 1)
!3000 = distinct !DISubprogram(name: "Font_SetBeginCallback", scope: !128, file: !128, line: 719, type: !3001, scopeLine: 719, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3003, keyInstructions: true)
!3001 = !DISubroutineType(types: !3002)
!3002 = !{null, !100}
!3003 = !{!3004}
!3004 = !DILocalVariable(name: "fn", arg: 1, scope: !3000, file: !128, line: 719, type: !100)
!3005 = !DILocation(line: 0, scope: !3000)
!3006 = !DILocation(line: 720, column: 22, scope: !3000, atomGroup: 1, atomRank: 1)
!3007 = !DILocation(line: 721, column: 1, scope: !3000, atomGroup: 2, atomRank: 1)
!3008 = distinct !DISubprogram(name: "Font_SetTagCallback", scope: !128, file: !128, line: 724, type: !3009, scopeLine: 724, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3011, keyInstructions: true)
!3009 = !DISubroutineType(types: !3010)
!3010 = !{null, !102, !638}
!3011 = !{!3012, !3013}
!3012 = !DILocalVariable(name: "fn", arg: 1, scope: !3008, file: !128, line: 724, type: !102)
!3013 = !DILocalVariable(name: "arg", arg: 2, scope: !3008, file: !128, line: 724, type: !638)
!3014 = !DILocation(line: 0, scope: !3008)
!3015 = !DILocation(line: 725, column: 20, scope: !3008, atomGroup: 1, atomRank: 1)
!3016 = !DILocation(line: 726, column: 25, scope: !3008, atomGroup: 2, atomRank: 2)
!3017 = !DILocation(line: 726, column: 23, scope: !3008, atomGroup: 2, atomRank: 1)
!3018 = !DILocation(line: 727, column: 1, scope: !3008, atomGroup: 3, atomRank: 1)
!3019 = distinct !DISubprogram(name: "Font_ChangeUserFlags", scope: !128, file: !128, line: 730, type: !477, scopeLine: 730, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3020, keyInstructions: true)
!3020 = !{!3021, !3022}
!3021 = !DILocalVariable(name: "mask", arg: 1, scope: !3019, file: !128, line: 730, type: !26)
!3022 = !DILocalVariable(name: "set", arg: 2, scope: !3019, file: !128, line: 730, type: !26)
!3023 = !DILocation(line: 0, scope: !3019)
!3024 = !DILocation(line: 731, column: 40, scope: !3019)
!3025 = !DILocation(line: 731, column: 50, scope: !3019)
!3026 = !DILocation(line: 731, column: 58, scope: !3019, atomGroup: 1, atomRank: 2)
!3027 = !DILocation(line: 731, column: 26, scope: !3019, atomGroup: 1, atomRank: 1)
!3028 = !DILocation(line: 732, column: 1, scope: !3019, atomGroup: 2, atomRank: 1)
!3029 = distinct !DISubprogram(name: "Font_GetUserFlags", scope: !128, file: !128, line: 734, type: !1203, scopeLine: 734, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!3030 = !DILocation(line: 735, column: 23, scope: !3029, atomGroup: 1, atomRank: 2)
!3031 = !DILocation(line: 735, column: 5, scope: !3029, atomGroup: 1, atomRank: 1)
!3032 = !DILocation(line: 0, scope: !778)
!3033 = !DILocation(line: 807, column: 18, scope: !778)
!3034 = !DILocation(line: 807, column: 18, scope: !778, atomGroup: 1, atomRank: 2)
!3035 = !DILocation(line: 807, column: 5, scope: !778, atomGroup: 1, atomRank: 1)
!3036 = !DILocation(line: 809, column: 14, scope: !790)
!3037 = !DILocation(line: 809, column: 41, scope: !790)
!3038 = !DILocation(line: 809, column: 11, scope: !790, atomGroup: 2, atomRank: 2)
!3039 = !DILocation(line: 810, column: 9, scope: !790, atomGroup: 3, atomRank: 1)
!3040 = !DILocation(line: 814, column: 14, scope: !790)
!3041 = !DILocation(line: 814, column: 11, scope: !790, atomGroup: 4, atomRank: 2)
!3042 = !DILocation(line: 815, column: 9, scope: !790, atomGroup: 5, atomRank: 1)
!3043 = !DILocation(line: 817, column: 5, scope: !778, atomGroup: 6, atomRank: 1)
!3044 = !DILocation(line: 0, scope: !1153)
!3045 = !DILocation(line: 990, column: 19, scope: !1160, atomGroup: 114, atomRank: 1)
!3046 = !DILocation(line: 990, column: 5, scope: !1153, atomGroup: 115, atomRank: 1)
!3047 = !DILocation(line: 990, column: 5, scope: !1153)
!3048 = !DILocation(line: 991, column: 16, scope: !1165, atomGroup: 243, atomRank: 2)
!3049 = !DILocation(line: 990, column: 5, scope: !1153, atomGroup: 246, atomRank: 1)
!3050 = distinct !{!3050, !3047, !3051}
!3051 = !DILocation(line: 992, column: 5, scope: !1153)
!3052 = !DILocation(line: 990, column: 5, scope: !1153, atomGroup: 4, atomRank: 1)
!3053 = !DILocation(line: 991, column: 16, scope: !1165, atomGroup: 215, atomRank: 2)
!3054 = !DILocation(line: 990, column: 5, scope: !1153, atomGroup: 218, atomRank: 1)
!3055 = distinct !{!3055, !1176}
!3056 = !DILocation(line: 993, column: 5, scope: !1153, atomGroup: 9, atomRank: 1)
!3057 = distinct !DISubprogram(name: "Font_DrawGlyph", scope: !128, file: !128, line: 1114, type: !3058, scopeLine: 1114, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3060, keyInstructions: true)
!3058 = !DISubroutineType(types: !3059)
!3059 = !{!26, !60, !114, !26, !26, !7}
!3060 = !{!3061, !3062, !3063, !3064, !3065, !3066, !3067, !3068, !3069, !3070, !3071, !3072, !3073, !3074, !3075, !3076, !3077, !3078, !3079, !3080, !3081, !3082, !3083, !3084, !3085}
!3061 = !DILocalVariable(name: "pkt", arg: 1, scope: !3057, file: !128, line: 1114, type: !60)
!3062 = !DILocalVariable(name: "cmd", arg: 2, scope: !3057, file: !128, line: 1114, type: !114)
!3063 = !DILocalVariable(name: "x", arg: 3, scope: !3057, file: !128, line: 1114, type: !26)
!3064 = !DILocalVariable(name: "y", arg: 4, scope: !3057, file: !128, line: 1114, type: !26)
!3065 = !DILocalVariable(name: "ch", arg: 5, scope: !3057, file: !128, line: 1114, type: !7)
!3066 = !DILocalVariable(name: "slot", scope: !3057, file: !128, line: 1115, type: !546)
!3067 = !DILocalVariable(name: "color", scope: !3057, file: !128, line: 1116, type: !85)
!3068 = !DILocalVariable(name: "shadowColor", scope: !3057, file: !128, line: 1117, type: !85)
!3069 = !DILocalVariable(name: "glyph", scope: !3057, file: !128, line: 1118, type: !44)
!3070 = !DILocalVariable(name: "tex0", scope: !3057, file: !128, line: 1119, type: !3)
!3071 = !DILocalVariable(name: "u0", scope: !3057, file: !128, line: 1120, type: !26)
!3072 = !DILocalVariable(name: "v0", scope: !3057, file: !128, line: 1121, type: !26)
!3073 = !DILocalVariable(name: "u1", scope: !3057, file: !128, line: 1122, type: !26)
!3074 = !DILocalVariable(name: "v1", scope: !3057, file: !128, line: 1123, type: !26)
!3075 = !DILocalVariable(name: "w", scope: !3057, file: !128, line: 1124, type: !26)
!3076 = !DILocalVariable(name: "h", scope: !3057, file: !128, line: 1125, type: !26)
!3077 = !DILocalVariable(name: "x1", scope: !3057, file: !128, line: 1126, type: !26)
!3078 = !DILocalVariable(name: "y1", scope: !3057, file: !128, line: 1127, type: !26)
!3079 = !DILocalVariable(name: "sx0", scope: !3057, file: !128, line: 1128, type: !26)
!3080 = !DILocalVariable(name: "sy0", scope: !3057, file: !128, line: 1129, type: !26)
!3081 = !DILocalVariable(name: "sx1", scope: !3057, file: !128, line: 1130, type: !26)
!3082 = !DILocalVariable(name: "sy1", scope: !3057, file: !128, line: 1131, type: !26)
!3083 = !DILocalVariable(name: "dx", scope: !3057, file: !128, line: 1132, type: !26)
!3084 = !DILocalVariable(name: "dy", scope: !3057, file: !128, line: 1133, type: !26)
!3085 = !DILocalVariable(name: "i", scope: !3057, file: !128, line: 1134, type: !26)
!3086 = distinct !DIAssignID()
!3087 = !DILocation(line: 0, scope: !3057)
!3088 = !DILocation(line: 1115, column: 5, scope: !3057)
!3089 = !DILocation(line: 1136, column: 18, scope: !3057)
!3090 = !DILocation(line: 1136, column: 18, scope: !3057, atomGroup: 1, atomRank: 2)
!3091 = !DILocation(line: 1137, column: 24, scope: !3057)
!3092 = !DILocation(line: 1137, column: 24, scope: !3057, atomGroup: 2, atomRank: 2)
!3093 = !DILocation(line: 1138, column: 13, scope: !3057, atomGroup: 3, atomRank: 3)
!3094 = !DILocation(line: 1138, column: 13, scope: !3057, atomGroup: 3, atomRank: 2)
!3095 = !DILocation(line: 1139, column: 15, scope: !3096, atomGroup: 4, atomRank: 2)
!3096 = distinct !DILexicalBlock(scope: !3057, file: !128, line: 1139, column: 9)
!3097 = !DILocation(line: 1139, column: 15, scope: !3096, atomGroup: 4, atomRank: 1)
!3098 = !DILocation(line: 1144, column: 17, scope: !3057)
!3099 = !DILocation(line: 1144, column: 10, scope: !3057)
!3100 = !DILocation(line: 1144, column: 19, scope: !3057)
!3101 = !DILocation(line: 1144, column: 26, scope: !3057, atomGroup: 8, atomRank: 2)
!3102 = !DILocation(line: 1145, column: 17, scope: !3057)
!3103 = !DILocation(line: 1145, column: 10, scope: !3057)
!3104 = !DILocation(line: 1145, column: 19, scope: !3057)
!3105 = !DILocation(line: 1145, column: 26, scope: !3057, atomGroup: 9, atomRank: 2)
!3106 = !DILocation(line: 1146, column: 19, scope: !3057, atomGroup: 10, atomRank: 2)
!3107 = !DILocation(line: 1147, column: 19, scope: !3057, atomGroup: 11, atomRank: 2)
!3108 = !DILocation(line: 1148, column: 20, scope: !3057)
!3109 = !DILocation(line: 1148, column: 34, scope: !3057)
!3110 = !DILocation(line: 1148, column: 27, scope: !3057)
!3111 = !DILocation(line: 1148, column: 14, scope: !3057)
!3112 = !DILocation(line: 1148, column: 12, scope: !3057, atomGroup: 12, atomRank: 2)
!3113 = !DILocation(line: 1149, column: 20, scope: !3057)
!3114 = !DILocation(line: 1149, column: 34, scope: !3057)
!3115 = !DILocation(line: 1149, column: 27, scope: !3057)
!3116 = !DILocation(line: 1149, column: 14, scope: !3057)
!3117 = !DILocation(line: 1149, column: 12, scope: !3057, atomGroup: 13, atomRank: 2)
!3118 = !DILocation(line: 1150, column: 13, scope: !3057, atomGroup: 14, atomRank: 2)
!3119 = !DILocation(line: 1151, column: 13, scope: !3057, atomGroup: 15, atomRank: 2)
!3120 = !DILocation(line: 1154, column: 26, scope: !3057)
!3121 = !DILocation(line: 1154, column: 50, scope: !3057)
!3122 = !DILocation(line: 1154, column: 68, scope: !3057)
!3123 = !DILocation(line: 1154, column: 56, scope: !3057)
!3124 = !DILocation(line: 0, scope: !407, inlinedAt: !3125)
!3125 = distinct !DILocation(line: 1154, column: 12, scope: !3057)
!3126 = !DILocation(line: 185, column: 22, scope: !407, inlinedAt: !3125)
!3127 = !DILocation(line: 185, column: 28, scope: !407, inlinedAt: !3125)
!3128 = !DILocation(line: 185, column: 33, scope: !407, inlinedAt: !3125)
!3129 = !DILocation(line: 185, column: 33, scope: !407, inlinedAt: !3125, atomGroup: 1, atomRank: 2)
!3130 = !DILocation(line: 187, column: 25, scope: !407, inlinedAt: !3125)
!3131 = !DILocation(line: 187, column: 29, scope: !407, inlinedAt: !3125)
!3132 = !DILocation(line: 187, column: 13, scope: !407, inlinedAt: !3125)
!3133 = !DILocation(line: 187, column: 37, scope: !407, inlinedAt: !3125)
!3134 = !DILocation(line: 188, column: 19, scope: !407, inlinedAt: !3125)
!3135 = !DILocation(line: 188, column: 13, scope: !407, inlinedAt: !3125)
!3136 = !DILocation(line: 189, column: 17, scope: !407, inlinedAt: !3125, atomGroup: 5, atomRank: 2)
!3137 = !DILocation(line: 1155, column: 15, scope: !3057)
!3138 = !DILocation(line: 1155, column: 15, scope: !3057, atomGroup: 19, atomRank: 3)
!3139 = !DILocation(line: 1155, column: 10, scope: !3057, atomGroup: 19, atomRank: 2)
!3140 = !DILocation(line: 1156, column: 15, scope: !3057)
!3141 = !DILocation(line: 1156, column: 15, scope: !3057, atomGroup: 20, atomRank: 3)
!3142 = !DILocation(line: 1156, column: 10, scope: !3057, atomGroup: 20, atomRank: 2)
!3143 = !DILocation(line: 1157, column: 18, scope: !3057)
!3144 = !DILocation(line: 1157, column: 18, scope: !3057, atomGroup: 21, atomRank: 2)
!3145 = !DILocation(line: 1157, column: 5, scope: !3057, atomGroup: 21, atomRank: 1)
!3146 = !DILocation(line: 1225, column: 9, scope: !3147, atomGroup: 124, atomRank: 1)
!3147 = distinct !DILexicalBlock(scope: !3057, file: !128, line: 1157, column: 30)
!3148 = !DILocation(line: 1168, column: 9, scope: !3147, atomGroup: 126, atomRank: 1)
!3149 = !DILocation(line: 1159, column: 17, scope: !3147, atomGroup: 22, atomRank: 2)
!3150 = !DILocation(line: 1160, column: 17, scope: !3147, atomGroup: 23, atomRank: 2)
!3151 = !DILocation(line: 1161, column: 18, scope: !3147, atomGroup: 24, atomRank: 2)
!3152 = !DILocation(line: 1162, column: 18, scope: !3147, atomGroup: 25, atomRank: 2)
!3153 = !DILocation(line: 0, scope: !140, inlinedAt: !3154)
!3154 = distinct !DILocation(line: 1163, column: 13, scope: !3155)
!3155 = distinct !DILexicalBlock(scope: !3147, file: !128, line: 1163, column: 13)
!3156 = !DILocation(line: 24, column: 18, scope: !140, inlinedAt: !3154)
!3157 = !DILocation(line: 24, column: 12, scope: !140, inlinedAt: !3154)
!3158 = !DILocation(line: 24, column: 21, scope: !140, inlinedAt: !3154, atomGroup: 2, atomRank: 2)
!3159 = !DILocation(line: 24, column: 26, scope: !140, inlinedAt: !3154, atomGroup: 2, atomRank: 1)
!3160 = !DILocation(line: 24, column: 40, scope: !140, inlinedAt: !3154)
!3161 = !DILocation(line: 24, column: 34, scope: !140, inlinedAt: !3154)
!3162 = !DILocation(line: 24, column: 32, scope: !140, inlinedAt: !3154, atomGroup: 3, atomRank: 2)
!3163 = !DILocation(line: 24, column: 43, scope: !140, inlinedAt: !3154, atomGroup: 3, atomRank: 1)
!3164 = !DILocation(line: 24, column: 52, scope: !140, inlinedAt: !3154)
!3165 = !DILocation(line: 24, column: 46, scope: !140, inlinedAt: !3154)
!3166 = !DILocation(line: 24, column: 55, scope: !140, inlinedAt: !3154, atomGroup: 4, atomRank: 2)
!3167 = !DILocation(line: 24, column: 60, scope: !140, inlinedAt: !3154, atomGroup: 4, atomRank: 1)
!3168 = !DILocation(line: 24, column: 74, scope: !140, inlinedAt: !3154)
!3169 = !DILocation(line: 24, column: 68, scope: !140, inlinedAt: !3154)
!3170 = !DILocation(line: 24, column: 66, scope: !140, inlinedAt: !3154)
!3171 = !DILocation(line: 1163, column: 13, scope: !3155, atomGroup: 26, atomRank: 1)
!3172 = !DILocation(line: 0, scope: !255, inlinedAt: !3173)
!3173 = distinct !DILocation(line: 1164, column: 13, scope: !3174)
!3174 = distinct !DILexicalBlock(scope: !3155, file: !128, line: 1163, column: 235)
!3175 = !DILocation(line: 0, scope: !127, inlinedAt: !3176)
!3176 = distinct !DILocation(line: 65, column: 9, scope: !273, inlinedAt: !3173)
!3177 = !DILocation(line: 19, column: 15, scope: !127, inlinedAt: !3176, atomGroup: 2, atomRank: 2)
!3178 = !DILocation(line: 19, column: 19, scope: !127, inlinedAt: !3176, atomGroup: 2, atomRank: 1)
!3179 = !DILocation(line: 65, column: 9, scope: !273, inlinedAt: !3173, atomGroup: 5, atomRank: 2)
!3180 = !DILocation(line: 65, column: 9, scope: !273, inlinedAt: !3173, atomGroup: 5, atomRank: 1)
!3181 = !DILocation(line: 64, column: 8, scope: !255, inlinedAt: !3173, atomGroup: 4, atomRank: 2)
!3182 = !DILocation(line: 63, column: 8, scope: !255, inlinedAt: !3173, atomGroup: 3, atomRank: 2)
!3183 = !DILocation(line: 61, column: 8, scope: !255, inlinedAt: !3173, atomGroup: 1, atomRank: 2)
!3184 = !DILocation(line: 66, column: 14, scope: !283, inlinedAt: !3173)
!3185 = !DILocation(line: 66, column: 19, scope: !283, inlinedAt: !3173, atomGroup: 6, atomRank: 1)
!3186 = !DILocation(line: 67, column: 21, scope: !283, inlinedAt: !3173)
!3187 = !DILocation(line: 67, column: 31, scope: !283, inlinedAt: !3173, atomGroup: 7, atomRank: 2)
!3188 = !DILocation(line: 67, column: 14, scope: !283, inlinedAt: !3173)
!3189 = !DILocation(line: 67, column: 9, scope: !283, inlinedAt: !3173)
!3190 = !DILocation(line: 67, column: 19, scope: !283, inlinedAt: !3173, atomGroup: 7, atomRank: 1)
!3191 = !DILocation(line: 68, column: 16, scope: !283, inlinedAt: !3173)
!3192 = !DILocation(line: 68, column: 16, scope: !283, inlinedAt: !3173, atomGroup: 8, atomRank: 2)
!3193 = !DILocation(line: 68, column: 16, scope: !283, inlinedAt: !3173, atomGroup: 8, atomRank: 1)
!3194 = !DILocation(line: 69, column: 30, scope: !283, inlinedAt: !3173)
!3195 = !DILocation(line: 69, column: 52, scope: !283, inlinedAt: !3173)
!3196 = !DILocation(line: 69, column: 40, scope: !283, inlinedAt: !3173, atomGroup: 9, atomRank: 2)
!3197 = !DILocation(line: 69, column: 19, scope: !283, inlinedAt: !3173, atomGroup: 9, atomRank: 1)
!3198 = !DILocation(line: 70, column: 22, scope: !283, inlinedAt: !3173)
!3199 = !DILocation(line: 70, column: 30, scope: !283, inlinedAt: !3173)
!3200 = !DILocation(line: 70, column: 39, scope: !283, inlinedAt: !3173)
!3201 = !DILocation(line: 70, column: 47, scope: !283, inlinedAt: !3173)
!3202 = !DILocation(line: 70, column: 54, scope: !283, inlinedAt: !3173, atomGroup: 10, atomRank: 2)
!3203 = !DILocation(line: 70, column: 14, scope: !283, inlinedAt: !3173)
!3204 = !DILocation(line: 70, column: 9, scope: !283, inlinedAt: !3173)
!3205 = !DILocation(line: 70, column: 19, scope: !283, inlinedAt: !3173, atomGroup: 10, atomRank: 1)
!3206 = !DILocation(line: 71, column: 16, scope: !283, inlinedAt: !3173)
!3207 = !DILocation(line: 71, column: 16, scope: !283, inlinedAt: !3173, atomGroup: 11, atomRank: 2)
!3208 = !DILocation(line: 71, column: 16, scope: !283, inlinedAt: !3173, atomGroup: 11, atomRank: 1)
!3209 = !DILocation(line: 72, column: 30, scope: !283, inlinedAt: !3173)
!3210 = !DILocation(line: 72, column: 52, scope: !283, inlinedAt: !3173)
!3211 = !DILocation(line: 72, column: 40, scope: !283, inlinedAt: !3173, atomGroup: 12, atomRank: 2)
!3212 = !DILocation(line: 72, column: 19, scope: !283, inlinedAt: !3173, atomGroup: 12, atomRank: 1)
!3213 = !DILocation(line: 73, column: 30, scope: !283, inlinedAt: !3173)
!3214 = !DILocation(line: 73, column: 39, scope: !283, inlinedAt: !3173)
!3215 = !DILocation(line: 73, column: 47, scope: !283, inlinedAt: !3173)
!3216 = !DILocation(line: 73, column: 54, scope: !283, inlinedAt: !3173, atomGroup: 13, atomRank: 2)
!3217 = !DILocation(line: 73, column: 14, scope: !283, inlinedAt: !3173)
!3218 = !DILocation(line: 73, column: 9, scope: !283, inlinedAt: !3173)
!3219 = !DILocation(line: 73, column: 19, scope: !283, inlinedAt: !3173, atomGroup: 13, atomRank: 1)
!3220 = !DILocation(line: 74, column: 16, scope: !283, inlinedAt: !3173)
!3221 = !DILocation(line: 74, column: 16, scope: !283, inlinedAt: !3173, atomGroup: 14, atomRank: 2)
!3222 = !DILocation(line: 74, column: 16, scope: !283, inlinedAt: !3173, atomGroup: 14, atomRank: 1)
!3223 = !DILocation(line: 75, column: 5, scope: !283, inlinedAt: !3173)
!3224 = !DILocation(line: 1169, column: 13, scope: !3225, atomGroup: 31, atomRank: 1)
!3225 = distinct !DILexicalBlock(scope: !3226, file: !128, line: 1168, column: 33)
!3226 = distinct !DILexicalBlock(scope: !3147, file: !128, line: 1168, column: 9)
!3227 = !DILocation(line: 1181, column: 17, scope: !3228, atomGroup: 41, atomRank: 1)
!3228 = distinct !DILexicalBlock(scope: !3225, file: !128, line: 1169, column: 24)
!3229 = !DILocation(line: 1187, column: 17, scope: !3228, atomGroup: 46, atomRank: 1)
!3230 = !DILocation(line: 1193, column: 17, scope: !3228, atomGroup: 51, atomRank: 1)
!3231 = !DILocation(line: 1199, column: 17, scope: !3228, atomGroup: 56, atomRank: 1)
!3232 = !DILocation(line: 1205, column: 17, scope: !3228, atomGroup: 61, atomRank: 1)
!3233 = !DILocation(line: 1211, column: 17, scope: !3228, atomGroup: 66, atomRank: 1)
!3234 = !DILocation(line: 1217, column: 17, scope: !3228, atomGroup: 71, atomRank: 1)
!3235 = !DILocation(line: 0, scope: !140, inlinedAt: !3236)
!3236 = distinct !DILocation(line: 1219, column: 17, scope: !3237)
!3237 = distinct !DILexicalBlock(scope: !3225, file: !128, line: 1219, column: 17)
!3238 = !DILocation(line: 24, column: 18, scope: !140, inlinedAt: !3236)
!3239 = !DILocation(line: 24, column: 12, scope: !140, inlinedAt: !3236)
!3240 = !DILocation(line: 24, column: 21, scope: !140, inlinedAt: !3236, atomGroup: 2, atomRank: 2)
!3241 = !DILocation(line: 24, column: 26, scope: !140, inlinedAt: !3236, atomGroup: 2, atomRank: 1)
!3242 = !DILocation(line: 24, column: 40, scope: !140, inlinedAt: !3236)
!3243 = !DILocation(line: 24, column: 34, scope: !140, inlinedAt: !3236)
!3244 = !DILocation(line: 24, column: 32, scope: !140, inlinedAt: !3236, atomGroup: 3, atomRank: 2)
!3245 = !DILocation(line: 24, column: 43, scope: !140, inlinedAt: !3236, atomGroup: 3, atomRank: 1)
!3246 = !DILocation(line: 24, column: 52, scope: !140, inlinedAt: !3236)
!3247 = !DILocation(line: 24, column: 46, scope: !140, inlinedAt: !3236)
!3248 = !DILocation(line: 24, column: 55, scope: !140, inlinedAt: !3236, atomGroup: 4, atomRank: 2)
!3249 = !DILocation(line: 24, column: 60, scope: !140, inlinedAt: !3236, atomGroup: 4, atomRank: 1)
!3250 = !DILocation(line: 24, column: 74, scope: !140, inlinedAt: !3236)
!3251 = !DILocation(line: 24, column: 68, scope: !140, inlinedAt: !3236)
!3252 = !DILocation(line: 24, column: 66, scope: !140, inlinedAt: !3236)
!3253 = !DILocation(line: 1219, column: 17, scope: !3237, atomGroup: 72, atomRank: 1)
!3254 = !DILocation(line: 0, scope: !255, inlinedAt: !3255)
!3255 = distinct !DILocation(line: 1220, column: 17, scope: !3256)
!3256 = distinct !DILexicalBlock(scope: !3237, file: !128, line: 1219, column: 239)
!3257 = !DILocation(line: 0, scope: !127, inlinedAt: !3258)
!3258 = distinct !DILocation(line: 65, column: 9, scope: !273, inlinedAt: !3255)
!3259 = !DILocation(line: 19, column: 15, scope: !127, inlinedAt: !3258, atomGroup: 2, atomRank: 2)
!3260 = !DILocation(line: 19, column: 19, scope: !127, inlinedAt: !3258, atomGroup: 2, atomRank: 1)
!3261 = !DILocation(line: 65, column: 9, scope: !273, inlinedAt: !3255, atomGroup: 5, atomRank: 2)
!3262 = !DILocation(line: 65, column: 9, scope: !273, inlinedAt: !3255, atomGroup: 5, atomRank: 1)
!3263 = !DILocation(line: 64, column: 8, scope: !255, inlinedAt: !3255, atomGroup: 4, atomRank: 2)
!3264 = !DILocation(line: 63, column: 8, scope: !255, inlinedAt: !3255, atomGroup: 3, atomRank: 2)
!3265 = !DILocation(line: 61, column: 8, scope: !255, inlinedAt: !3255, atomGroup: 1, atomRank: 2)
!3266 = !DILocation(line: 66, column: 14, scope: !283, inlinedAt: !3255)
!3267 = !DILocation(line: 66, column: 19, scope: !283, inlinedAt: !3255, atomGroup: 6, atomRank: 1)
!3268 = !DILocation(line: 67, column: 14, scope: !283, inlinedAt: !3255)
!3269 = !DILocation(line: 67, column: 9, scope: !283, inlinedAt: !3255)
!3270 = !DILocation(line: 67, column: 19, scope: !283, inlinedAt: !3255, atomGroup: 7, atomRank: 1)
!3271 = !DILocation(line: 68, column: 16, scope: !283, inlinedAt: !3255)
!3272 = !DILocation(line: 68, column: 16, scope: !283, inlinedAt: !3255, atomGroup: 8, atomRank: 2)
!3273 = !DILocation(line: 68, column: 16, scope: !283, inlinedAt: !3255, atomGroup: 8, atomRank: 1)
!3274 = !DILocation(line: 69, column: 19, scope: !283, inlinedAt: !3255, atomGroup: 9, atomRank: 1)
!3275 = !DILocation(line: 70, column: 22, scope: !283, inlinedAt: !3255)
!3276 = !DILocation(line: 70, column: 30, scope: !283, inlinedAt: !3255)
!3277 = !DILocation(line: 70, column: 39, scope: !283, inlinedAt: !3255)
!3278 = !DILocation(line: 70, column: 47, scope: !283, inlinedAt: !3255)
!3279 = !DILocation(line: 70, column: 54, scope: !283, inlinedAt: !3255, atomGroup: 10, atomRank: 2)
!3280 = !DILocation(line: 70, column: 14, scope: !283, inlinedAt: !3255)
!3281 = !DILocation(line: 70, column: 9, scope: !283, inlinedAt: !3255)
!3282 = !DILocation(line: 70, column: 19, scope: !283, inlinedAt: !3255, atomGroup: 10, atomRank: 1)
!3283 = !DILocation(line: 71, column: 16, scope: !283, inlinedAt: !3255)
!3284 = !DILocation(line: 71, column: 16, scope: !283, inlinedAt: !3255, atomGroup: 11, atomRank: 2)
!3285 = !DILocation(line: 71, column: 16, scope: !283, inlinedAt: !3255, atomGroup: 11, atomRank: 1)
!3286 = !DILocation(line: 72, column: 19, scope: !283, inlinedAt: !3255, atomGroup: 12, atomRank: 1)
!3287 = !DILocation(line: 73, column: 30, scope: !283, inlinedAt: !3255)
!3288 = !DILocation(line: 73, column: 39, scope: !283, inlinedAt: !3255)
!3289 = !DILocation(line: 73, column: 47, scope: !283, inlinedAt: !3255)
!3290 = !DILocation(line: 73, column: 54, scope: !283, inlinedAt: !3255, atomGroup: 13, atomRank: 2)
!3291 = !DILocation(line: 73, column: 14, scope: !283, inlinedAt: !3255)
!3292 = !DILocation(line: 73, column: 9, scope: !283, inlinedAt: !3255)
!3293 = !DILocation(line: 73, column: 19, scope: !283, inlinedAt: !3255, atomGroup: 13, atomRank: 1)
!3294 = !DILocation(line: 74, column: 16, scope: !283, inlinedAt: !3255)
!3295 = !DILocation(line: 74, column: 16, scope: !283, inlinedAt: !3255, atomGroup: 14, atomRank: 2)
!3296 = !DILocation(line: 74, column: 16, scope: !283, inlinedAt: !3255, atomGroup: 14, atomRank: 1)
!3297 = !DILocation(line: 75, column: 5, scope: !283, inlinedAt: !3255)
!3298 = !DILocation(line: 1168, column: 29, scope: !3226, atomGroup: 73, atomRank: 2)
!3299 = !DILocation(line: 1168, column: 23, scope: !3226, atomGroup: 29, atomRank: 1)
!3300 = !DILocation(line: 1168, column: 9, scope: !3147, atomGroup: 30, atomRank: 1)
!3301 = distinct !{!3301, !3302, !3303}
!3302 = !DILocation(line: 1168, column: 9, scope: !3147)
!3303 = !DILocation(line: 1222, column: 9, scope: !3147)
!3304 = !DILocation(line: 1226, column: 13, scope: !3305, atomGroup: 79, atomRank: 1)
!3305 = distinct !DILexicalBlock(scope: !3306, file: !128, line: 1225, column: 33)
!3306 = distinct !DILexicalBlock(scope: !3147, file: !128, line: 1225, column: 9)
!3307 = !DILocation(line: 1238, column: 17, scope: !3308, atomGroup: 89, atomRank: 1)
!3308 = distinct !DILexicalBlock(scope: !3305, file: !128, line: 1226, column: 24)
!3309 = !DILocation(line: 1244, column: 17, scope: !3308, atomGroup: 94, atomRank: 1)
!3310 = !DILocation(line: 1250, column: 17, scope: !3308, atomGroup: 99, atomRank: 1)
!3311 = !DILocation(line: 0, scope: !140, inlinedAt: !3312)
!3312 = distinct !DILocation(line: 1252, column: 17, scope: !3313)
!3313 = distinct !DILexicalBlock(scope: !3305, file: !128, line: 1252, column: 17)
!3314 = !DILocation(line: 24, column: 18, scope: !140, inlinedAt: !3312)
!3315 = !DILocation(line: 24, column: 12, scope: !140, inlinedAt: !3312)
!3316 = !DILocation(line: 24, column: 21, scope: !140, inlinedAt: !3312, atomGroup: 2, atomRank: 2)
!3317 = !DILocation(line: 24, column: 26, scope: !140, inlinedAt: !3312, atomGroup: 2, atomRank: 1)
!3318 = !DILocation(line: 24, column: 40, scope: !140, inlinedAt: !3312)
!3319 = !DILocation(line: 24, column: 34, scope: !140, inlinedAt: !3312)
!3320 = !DILocation(line: 24, column: 32, scope: !140, inlinedAt: !3312, atomGroup: 3, atomRank: 2)
!3321 = !DILocation(line: 24, column: 43, scope: !140, inlinedAt: !3312, atomGroup: 3, atomRank: 1)
!3322 = !DILocation(line: 24, column: 52, scope: !140, inlinedAt: !3312)
!3323 = !DILocation(line: 24, column: 46, scope: !140, inlinedAt: !3312)
!3324 = !DILocation(line: 24, column: 55, scope: !140, inlinedAt: !3312, atomGroup: 4, atomRank: 2)
!3325 = !DILocation(line: 24, column: 60, scope: !140, inlinedAt: !3312, atomGroup: 4, atomRank: 1)
!3326 = !DILocation(line: 24, column: 74, scope: !140, inlinedAt: !3312)
!3327 = !DILocation(line: 24, column: 68, scope: !140, inlinedAt: !3312)
!3328 = !DILocation(line: 24, column: 66, scope: !140, inlinedAt: !3312)
!3329 = !DILocation(line: 1252, column: 17, scope: !3313, atomGroup: 100, atomRank: 1)
!3330 = !DILocation(line: 0, scope: !255, inlinedAt: !3331)
!3331 = distinct !DILocation(line: 1253, column: 17, scope: !3332)
!3332 = distinct !DILexicalBlock(scope: !3313, file: !128, line: 1252, column: 239)
!3333 = !DILocation(line: 0, scope: !127, inlinedAt: !3334)
!3334 = distinct !DILocation(line: 65, column: 9, scope: !273, inlinedAt: !3331)
!3335 = !DILocation(line: 19, column: 15, scope: !127, inlinedAt: !3334, atomGroup: 2, atomRank: 2)
!3336 = !DILocation(line: 19, column: 19, scope: !127, inlinedAt: !3334, atomGroup: 2, atomRank: 1)
!3337 = !DILocation(line: 65, column: 9, scope: !273, inlinedAt: !3331, atomGroup: 5, atomRank: 2)
!3338 = !DILocation(line: 65, column: 9, scope: !273, inlinedAt: !3331, atomGroup: 5, atomRank: 1)
!3339 = !DILocation(line: 64, column: 8, scope: !255, inlinedAt: !3331, atomGroup: 4, atomRank: 2)
!3340 = !DILocation(line: 63, column: 8, scope: !255, inlinedAt: !3331, atomGroup: 3, atomRank: 2)
!3341 = !DILocation(line: 61, column: 8, scope: !255, inlinedAt: !3331, atomGroup: 1, atomRank: 2)
!3342 = !DILocation(line: 66, column: 14, scope: !283, inlinedAt: !3331)
!3343 = !DILocation(line: 66, column: 19, scope: !283, inlinedAt: !3331, atomGroup: 6, atomRank: 1)
!3344 = !DILocation(line: 67, column: 14, scope: !283, inlinedAt: !3331)
!3345 = !DILocation(line: 67, column: 9, scope: !283, inlinedAt: !3331)
!3346 = !DILocation(line: 67, column: 19, scope: !283, inlinedAt: !3331, atomGroup: 7, atomRank: 1)
!3347 = !DILocation(line: 68, column: 16, scope: !283, inlinedAt: !3331)
!3348 = !DILocation(line: 68, column: 16, scope: !283, inlinedAt: !3331, atomGroup: 8, atomRank: 2)
!3349 = !DILocation(line: 68, column: 16, scope: !283, inlinedAt: !3331, atomGroup: 8, atomRank: 1)
!3350 = !DILocation(line: 69, column: 19, scope: !283, inlinedAt: !3331, atomGroup: 9, atomRank: 1)
!3351 = !DILocation(line: 70, column: 22, scope: !283, inlinedAt: !3331)
!3352 = !DILocation(line: 70, column: 30, scope: !283, inlinedAt: !3331)
!3353 = !DILocation(line: 70, column: 39, scope: !283, inlinedAt: !3331)
!3354 = !DILocation(line: 70, column: 47, scope: !283, inlinedAt: !3331)
!3355 = !DILocation(line: 70, column: 54, scope: !283, inlinedAt: !3331, atomGroup: 10, atomRank: 2)
!3356 = !DILocation(line: 70, column: 14, scope: !283, inlinedAt: !3331)
!3357 = !DILocation(line: 70, column: 9, scope: !283, inlinedAt: !3331)
!3358 = !DILocation(line: 70, column: 19, scope: !283, inlinedAt: !3331, atomGroup: 10, atomRank: 1)
!3359 = !DILocation(line: 71, column: 16, scope: !283, inlinedAt: !3331)
!3360 = !DILocation(line: 71, column: 16, scope: !283, inlinedAt: !3331, atomGroup: 11, atomRank: 2)
!3361 = !DILocation(line: 71, column: 16, scope: !283, inlinedAt: !3331, atomGroup: 11, atomRank: 1)
!3362 = !DILocation(line: 72, column: 19, scope: !283, inlinedAt: !3331, atomGroup: 12, atomRank: 1)
!3363 = !DILocation(line: 73, column: 30, scope: !283, inlinedAt: !3331)
!3364 = !DILocation(line: 73, column: 39, scope: !283, inlinedAt: !3331)
!3365 = !DILocation(line: 73, column: 47, scope: !283, inlinedAt: !3331)
!3366 = !DILocation(line: 73, column: 54, scope: !283, inlinedAt: !3331, atomGroup: 13, atomRank: 2)
!3367 = !DILocation(line: 73, column: 14, scope: !283, inlinedAt: !3331)
!3368 = !DILocation(line: 73, column: 9, scope: !283, inlinedAt: !3331)
!3369 = !DILocation(line: 73, column: 19, scope: !283, inlinedAt: !3331, atomGroup: 13, atomRank: 1)
!3370 = !DILocation(line: 74, column: 16, scope: !283, inlinedAt: !3331)
!3371 = !DILocation(line: 74, column: 16, scope: !283, inlinedAt: !3331, atomGroup: 14, atomRank: 2)
!3372 = !DILocation(line: 74, column: 16, scope: !283, inlinedAt: !3331, atomGroup: 14, atomRank: 1)
!3373 = !DILocation(line: 75, column: 5, scope: !283, inlinedAt: !3331)
!3374 = !DILocation(line: 1225, column: 29, scope: !3306, atomGroup: 101, atomRank: 2)
!3375 = !DILocation(line: 1225, column: 23, scope: !3306, atomGroup: 77, atomRank: 1)
!3376 = !DILocation(line: 1225, column: 9, scope: !3147, atomGroup: 78, atomRank: 1)
!3377 = distinct !{!3377, !3378, !3379}
!3378 = !DILocation(line: 1225, column: 9, scope: !3147)
!3379 = !DILocation(line: 1255, column: 9, scope: !3147)
!3380 = !DILocation(line: 0, scope: !140, inlinedAt: !3381)
!3381 = distinct !DILocation(line: 1258, column: 9, scope: !3382)
!3382 = distinct !DILexicalBlock(scope: !3057, file: !128, line: 1258, column: 9)
!3383 = !DILocation(line: 24, column: 18, scope: !140, inlinedAt: !3381)
!3384 = !DILocation(line: 24, column: 12, scope: !140, inlinedAt: !3381)
!3385 = !DILocation(line: 24, column: 21, scope: !140, inlinedAt: !3381, atomGroup: 2, atomRank: 2)
!3386 = !DILocation(line: 24, column: 26, scope: !140, inlinedAt: !3381, atomGroup: 2, atomRank: 1)
!3387 = !DILocation(line: 24, column: 40, scope: !140, inlinedAt: !3381)
!3388 = !DILocation(line: 24, column: 34, scope: !140, inlinedAt: !3381)
!3389 = !DILocation(line: 24, column: 32, scope: !140, inlinedAt: !3381, atomGroup: 3, atomRank: 2)
!3390 = !DILocation(line: 24, column: 43, scope: !140, inlinedAt: !3381, atomGroup: 3, atomRank: 1)
!3391 = !DILocation(line: 24, column: 52, scope: !140, inlinedAt: !3381)
!3392 = !DILocation(line: 24, column: 46, scope: !140, inlinedAt: !3381)
!3393 = !DILocation(line: 24, column: 55, scope: !140, inlinedAt: !3381, atomGroup: 4, atomRank: 2)
!3394 = !DILocation(line: 24, column: 60, scope: !140, inlinedAt: !3381, atomGroup: 4, atomRank: 1)
!3395 = !DILocation(line: 24, column: 74, scope: !140, inlinedAt: !3381)
!3396 = !DILocation(line: 24, column: 68, scope: !140, inlinedAt: !3381)
!3397 = !DILocation(line: 24, column: 66, scope: !140, inlinedAt: !3381)
!3398 = !DILocation(line: 1258, column: 9, scope: !3382, atomGroup: 104, atomRank: 1)
!3399 = !DILocation(line: 0, scope: !255, inlinedAt: !3400)
!3400 = distinct !DILocation(line: 1259, column: 9, scope: !3401)
!3401 = distinct !DILexicalBlock(scope: !3382, file: !128, line: 1258, column: 225)
!3402 = !DILocation(line: 0, scope: !127, inlinedAt: !3403)
!3403 = distinct !DILocation(line: 65, column: 9, scope: !273, inlinedAt: !3400)
!3404 = !DILocation(line: 19, column: 15, scope: !127, inlinedAt: !3403, atomGroup: 2, atomRank: 2)
!3405 = !DILocation(line: 19, column: 19, scope: !127, inlinedAt: !3403, atomGroup: 2, atomRank: 1)
!3406 = !DILocation(line: 65, column: 9, scope: !273, inlinedAt: !3400, atomGroup: 5, atomRank: 2)
!3407 = !DILocation(line: 65, column: 9, scope: !273, inlinedAt: !3400, atomGroup: 5, atomRank: 1)
!3408 = !DILocation(line: 64, column: 8, scope: !255, inlinedAt: !3400, atomGroup: 4, atomRank: 2)
!3409 = !DILocation(line: 63, column: 8, scope: !255, inlinedAt: !3400, atomGroup: 3, atomRank: 2)
!3410 = !DILocation(line: 61, column: 8, scope: !255, inlinedAt: !3400, atomGroup: 1, atomRank: 2)
!3411 = !DILocation(line: 66, column: 14, scope: !283, inlinedAt: !3400)
!3412 = !DILocation(line: 66, column: 19, scope: !283, inlinedAt: !3400, atomGroup: 6, atomRank: 1)
!3413 = !DILocation(line: 67, column: 21, scope: !283, inlinedAt: !3400)
!3414 = !DILocation(line: 67, column: 31, scope: !283, inlinedAt: !3400, atomGroup: 7, atomRank: 2)
!3415 = !DILocation(line: 67, column: 14, scope: !283, inlinedAt: !3400)
!3416 = !DILocation(line: 67, column: 9, scope: !283, inlinedAt: !3400)
!3417 = !DILocation(line: 67, column: 19, scope: !283, inlinedAt: !3400, atomGroup: 7, atomRank: 1)
!3418 = !DILocation(line: 68, column: 16, scope: !283, inlinedAt: !3400)
!3419 = !DILocation(line: 68, column: 16, scope: !283, inlinedAt: !3400, atomGroup: 8, atomRank: 2)
!3420 = !DILocation(line: 68, column: 16, scope: !283, inlinedAt: !3400, atomGroup: 8, atomRank: 1)
!3421 = !DILocation(line: 69, column: 30, scope: !283, inlinedAt: !3400)
!3422 = !DILocation(line: 69, column: 52, scope: !283, inlinedAt: !3400)
!3423 = !DILocation(line: 69, column: 40, scope: !283, inlinedAt: !3400, atomGroup: 9, atomRank: 2)
!3424 = !DILocation(line: 69, column: 19, scope: !283, inlinedAt: !3400, atomGroup: 9, atomRank: 1)
!3425 = !DILocation(line: 70, column: 22, scope: !283, inlinedAt: !3400)
!3426 = !DILocation(line: 70, column: 30, scope: !283, inlinedAt: !3400)
!3427 = !DILocation(line: 70, column: 39, scope: !283, inlinedAt: !3400)
!3428 = !DILocation(line: 70, column: 47, scope: !283, inlinedAt: !3400)
!3429 = !DILocation(line: 70, column: 54, scope: !283, inlinedAt: !3400, atomGroup: 10, atomRank: 2)
!3430 = !DILocation(line: 70, column: 14, scope: !283, inlinedAt: !3400)
!3431 = !DILocation(line: 70, column: 9, scope: !283, inlinedAt: !3400)
!3432 = !DILocation(line: 70, column: 19, scope: !283, inlinedAt: !3400, atomGroup: 10, atomRank: 1)
!3433 = !DILocation(line: 71, column: 16, scope: !283, inlinedAt: !3400)
!3434 = !DILocation(line: 71, column: 16, scope: !283, inlinedAt: !3400, atomGroup: 11, atomRank: 2)
!3435 = !DILocation(line: 71, column: 16, scope: !283, inlinedAt: !3400, atomGroup: 11, atomRank: 1)
!3436 = !DILocation(line: 72, column: 30, scope: !283, inlinedAt: !3400)
!3437 = !DILocation(line: 72, column: 52, scope: !283, inlinedAt: !3400)
!3438 = !DILocation(line: 72, column: 40, scope: !283, inlinedAt: !3400, atomGroup: 12, atomRank: 2)
!3439 = !DILocation(line: 72, column: 19, scope: !283, inlinedAt: !3400, atomGroup: 12, atomRank: 1)
!3440 = !DILocation(line: 73, column: 30, scope: !283, inlinedAt: !3400)
!3441 = !DILocation(line: 73, column: 39, scope: !283, inlinedAt: !3400)
!3442 = !DILocation(line: 73, column: 47, scope: !283, inlinedAt: !3400)
!3443 = !DILocation(line: 73, column: 54, scope: !283, inlinedAt: !3400, atomGroup: 13, atomRank: 2)
!3444 = !DILocation(line: 73, column: 14, scope: !283, inlinedAt: !3400)
!3445 = !DILocation(line: 73, column: 9, scope: !283, inlinedAt: !3400)
!3446 = !DILocation(line: 73, column: 19, scope: !283, inlinedAt: !3400, atomGroup: 13, atomRank: 1)
!3447 = !DILocation(line: 74, column: 16, scope: !283, inlinedAt: !3400)
!3448 = !DILocation(line: 74, column: 16, scope: !283, inlinedAt: !3400, atomGroup: 14, atomRank: 2)
!3449 = !DILocation(line: 74, column: 16, scope: !283, inlinedAt: !3400, atomGroup: 14, atomRank: 1)
!3450 = !DILocation(line: 75, column: 5, scope: !283, inlinedAt: !3400)
!3451 = !DILocation(line: 1261, column: 32, scope: !3057)
!3452 = !DILocation(line: 1261, column: 34, scope: !3057)
!3453 = !DILocation(line: 1261, column: 41, scope: !3057)
!3454 = !DILocation(line: 1261, column: 18, scope: !3057)
!3455 = !DILocation(line: 1261, column: 56, scope: !3057)
!3456 = !DILocation(line: 1261, column: 49, scope: !3057)
!3457 = !DILocation(line: 1261, column: 12, scope: !3057)
!3458 = !DILocation(line: 1261, column: 66, scope: !3057)
!3459 = !DILocation(line: 1261, column: 87, scope: !3057)
!3460 = !DILocation(line: 1261, column: 82, scope: !3057)
!3461 = !DILocation(line: 1261, column: 64, scope: !3057)
!3462 = !DILocation(line: 1261, column: 80, scope: !3057, atomGroup: 105, atomRank: 2)
!3463 = !DILocation(line: 1261, column: 5, scope: !3057, atomGroup: 105, atomRank: 1)
!3464 = !DILocation(line: 1262, column: 1, scope: !3057)
!3465 = !DILocation(line: 1262, column: 1, scope: !3057, atomGroup: 106, atomRank: 1)
!3466 = distinct !DISubprogram(name: "Font_MeasureLine", scope: !128, file: !128, line: 821, type: !3467, scopeLine: 821, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3469, keyInstructions: true)
!3467 = !DISubroutineType(types: !3468)
!3468 = !{!26, !114, !638}
!3469 = !{!3470, !3471, !3472, !3473, !3474, !3475, !3476}
!3470 = !DILocalVariable(name: "cmd", arg: 1, scope: !3466, file: !128, line: 821, type: !114)
!3471 = !DILocalVariable(name: "str", arg: 2, scope: !3466, file: !128, line: 821, type: !638)
!3472 = !DILocalVariable(name: "width", scope: !3466, file: !128, line: 822, type: !26)
!3473 = !DILocalVariable(name: "kind", scope: !3466, file: !128, line: 823, type: !26)
!3474 = !DILocalVariable(name: "ch", scope: !3466, file: !128, line: 824, type: !7)
!3475 = !DILocalVariable(name: "div", scope: !3466, file: !128, line: 825, type: !26)
!3476 = !DILocalVariable(name: "i", scope: !3466, file: !128, line: 826, type: !26)
!3477 = !DILocation(line: 0, scope: !3466)
!3478 = !DILocation(line: 828, column: 17, scope: !3466, atomGroup: 1, atomRank: 2)
!3479 = !DILocation(line: 830, column: 5, scope: !3466, atomGroup: 3, atomRank: 1)
!3480 = !DILocation(line: 0, scope: !1100, inlinedAt: !3481)
!3481 = distinct !DILocation(line: 834, column: 18, scope: !3482)
!3482 = distinct !DILexicalBlock(scope: !3483, file: !128, line: 833, column: 12)
!3483 = distinct !DILexicalBlock(scope: !3466, file: !128, line: 830, column: 19)
!3484 = !DILocation(line: 833, column: 9, scope: !3483)
!3485 = !DILocation(line: 951, column: 5, scope: !1092, inlinedAt: !3481, atomGroup: 1, atomRank: 1)
!3486 = !DILocation(line: 0, scope: !1092, inlinedAt: !3481)
!3487 = !DILocation(line: 953, column: 16, scope: !1100, inlinedAt: !3481, atomGroup: 2, atomRank: 2)
!3488 = !DILocation(line: 953, column: 9, scope: !1100, inlinedAt: !3481, atomGroup: 2, atomRank: 1)
!3489 = !DILocation(line: 955, column: 16, scope: !1100, inlinedAt: !3481, atomGroup: 3, atomRank: 3)
!3490 = !DILocation(line: 955, column: 16, scope: !1100, inlinedAt: !3481, atomGroup: 3, atomRank: 2)
!3491 = !DILocation(line: 955, column: 9, scope: !1100, inlinedAt: !3481, atomGroup: 3, atomRank: 1)
!3492 = !DILocation(line: 957, column: 16, scope: !1100, inlinedAt: !3481, atomGroup: 4, atomRank: 2)
!3493 = !DILocation(line: 957, column: 9, scope: !1100, inlinedAt: !3481, atomGroup: 4, atomRank: 1)
!3494 = !DILocalVariable(name: "cmd", arg: 1, scope: !3495, file: !128, line: 854, type: !114)
!3495 = distinct !DISubprogram(name: "Font_MeasureChar", scope: !128, file: !128, line: 854, type: !3496, scopeLine: 854, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3498, keyInstructions: true)
!3496 = !DISubroutineType(types: !3497)
!3497 = !{!26, !114, !105, !7}
!3498 = !{!3494, !3499, !3500, !3501, !3502}
!3499 = !DILocalVariable(name: "width", arg: 2, scope: !3495, file: !128, line: 854, type: !105)
!3500 = !DILocalVariable(name: "ch", arg: 3, scope: !3495, file: !128, line: 854, type: !7)
!3501 = !DILocalVariable(name: "done", scope: !3495, file: !128, line: 855, type: !26)
!3502 = !DILocalVariable(name: "glyph", scope: !3495, file: !128, line: 856, type: !44)
!3503 = !DILocation(line: 0, scope: !3495, inlinedAt: !3504)
!3504 = distinct !DILocation(line: 836, column: 19, scope: !3483)
!3505 = !DILocation(line: 858, column: 12, scope: !3506, inlinedAt: !3504, atomGroup: 2, atomRank: 1)
!3506 = distinct !DILexicalBlock(scope: !3495, file: !128, line: 858, column: 9)
!3507 = !DILocation(line: 835, column: 45, scope: !3482, atomGroup: 5, atomRank: 3)
!3508 = !DILocation(line: 863, column: 17, scope: !3509, inlinedAt: !3504, atomGroup: 6, atomRank: 3)
!3509 = distinct !DILexicalBlock(scope: !3510, file: !128, line: 862, column: 12)
!3510 = distinct !DILexicalBlock(scope: !3506, file: !128, line: 860, column: 16)
!3511 = !DILocation(line: 863, column: 17, scope: !3509, inlinedAt: !3504, atomGroup: 6, atomRank: 2)
!3512 = !DILocation(line: 864, column: 19, scope: !3513, inlinedAt: !3504, atomGroup: 7, atomRank: 2)
!3513 = distinct !DILexicalBlock(scope: !3509, file: !128, line: 864, column: 13)
!3514 = !DILocation(line: 864, column: 19, scope: !3513, inlinedAt: !3504, atomGroup: 7, atomRank: 1)
!3515 = !DILocation(line: 865, column: 43, scope: !3516, inlinedAt: !3504)
!3516 = distinct !DILexicalBlock(scope: !3513, file: !128, line: 864, column: 25)
!3517 = !DILocation(line: 865, column: 45, scope: !3516, inlinedAt: !3504)
!3518 = !DILocation(line: 865, column: 52, scope: !3516, inlinedAt: !3504)
!3519 = !DILocation(line: 865, column: 29, scope: !3516, inlinedAt: !3504)
!3520 = !DILocation(line: 865, column: 67, scope: !3516, inlinedAt: !3504)
!3521 = !DILocation(line: 865, column: 60, scope: !3516, inlinedAt: !3504)
!3522 = !DILocation(line: 865, column: 23, scope: !3516, inlinedAt: !3504)
!3523 = !DILocation(line: 865, column: 83, scope: !3516, inlinedAt: !3504)
!3524 = !DILocation(line: 865, column: 78, scope: !3516, inlinedAt: !3504)
!3525 = !DILocation(line: 865, column: 92, scope: !3516, inlinedAt: !3504)
!3526 = !DILocation(line: 865, column: 75, scope: !3516, inlinedAt: !3504)
!3527 = !DILocation(line: 865, column: 20, scope: !3516, inlinedAt: !3504, atomGroup: 8, atomRank: 2)
!3528 = !DILocation(line: 866, column: 9, scope: !3516, inlinedAt: !3504)
!3529 = !DILocation(line: 840, column: 44, scope: !3483)
!3530 = !DILocation(line: 840, column: 39, scope: !3483)
!3531 = !DILocation(line: 0, scope: !3495, inlinedAt: !3532)
!3532 = distinct !DILocation(line: 840, column: 9, scope: !3483)
!3533 = !DILocation(line: 858, column: 12, scope: !3506, inlinedAt: !3532, atomGroup: 2, atomRank: 1)
!3534 = !DILocation(line: 863, column: 17, scope: !3509, inlinedAt: !3532, atomGroup: 6, atomRank: 3)
!3535 = !DILocation(line: 863, column: 17, scope: !3509, inlinedAt: !3532, atomGroup: 6, atomRank: 2)
!3536 = !DILocation(line: 864, column: 19, scope: !3513, inlinedAt: !3532, atomGroup: 7, atomRank: 2)
!3537 = !DILocation(line: 864, column: 19, scope: !3513, inlinedAt: !3532, atomGroup: 7, atomRank: 1)
!3538 = !DILocation(line: 865, column: 43, scope: !3516, inlinedAt: !3532)
!3539 = !DILocation(line: 865, column: 45, scope: !3516, inlinedAt: !3532)
!3540 = !DILocation(line: 865, column: 52, scope: !3516, inlinedAt: !3532)
!3541 = !DILocation(line: 865, column: 29, scope: !3516, inlinedAt: !3532)
!3542 = !DILocation(line: 865, column: 67, scope: !3516, inlinedAt: !3532)
!3543 = !DILocation(line: 865, column: 60, scope: !3516, inlinedAt: !3532)
!3544 = !DILocation(line: 865, column: 23, scope: !3516, inlinedAt: !3532)
!3545 = !DILocation(line: 865, column: 83, scope: !3516, inlinedAt: !3532)
!3546 = !DILocation(line: 865, column: 78, scope: !3516, inlinedAt: !3532)
!3547 = !DILocation(line: 865, column: 94, scope: !3516, inlinedAt: !3532)
!3548 = !DILocation(line: 865, column: 92, scope: !3516, inlinedAt: !3532)
!3549 = !DILocation(line: 865, column: 20, scope: !3516, inlinedAt: !3532, atomGroup: 8, atomRank: 2)
!3550 = !DILocation(line: 866, column: 9, scope: !3516, inlinedAt: !3532)
!3551 = !DILocation(line: 843, column: 31, scope: !3483)
!3552 = !DILocation(line: 843, column: 26, scope: !3483)
!3553 = !DILocation(line: 0, scope: !1153, inlinedAt: !3554)
!3554 = distinct !DILocation(line: 843, column: 15, scope: !3483)
!3555 = !DILocation(line: 990, column: 19, scope: !1160, inlinedAt: !3554, atomGroup: 114, atomRank: 1)
!3556 = !DILocation(line: 990, column: 5, scope: !1153, inlinedAt: !3554, atomGroup: 115, atomRank: 1)
!3557 = !DILocation(line: 990, column: 5, scope: !1153, inlinedAt: !3554)
!3558 = !DILocation(line: 991, column: 16, scope: !1165, inlinedAt: !3554, atomGroup: 275, atomRank: 2)
!3559 = !DILocation(line: 990, column: 5, scope: !1153, inlinedAt: !3554, atomGroup: 278, atomRank: 1)
!3560 = distinct !{!3560, !3557, !3561}
!3561 = !DILocation(line: 992, column: 5, scope: !1153, inlinedAt: !3554)
!3562 = !DILocation(line: 844, column: 23, scope: !3563, atomGroup: 116, atomRank: 1)
!3563 = distinct !DILexicalBlock(scope: !3483, file: !128, line: 844, column: 9)
!3564 = !DILocation(line: 844, column: 9, scope: !3483, atomGroup: 117, atomRank: 1)
!3565 = !DILocation(line: 990, column: 5, scope: !1153, inlinedAt: !3554, atomGroup: 4, atomRank: 1)
!3566 = !DILocation(line: 991, column: 16, scope: !1165, inlinedAt: !3554, atomGroup: 247, atomRank: 2)
!3567 = !DILocation(line: 990, column: 5, scope: !1153, inlinedAt: !3554, atomGroup: 250, atomRank: 1)
!3568 = distinct !{!3568, !1176}
!3569 = !DILocation(line: 845, column: 53, scope: !3570)
!3570 = distinct !DILexicalBlock(scope: !3563, file: !128, line: 844, column: 43)
!3571 = !DILocation(line: 845, column: 60, scope: !3570)
!3572 = !DILocation(line: 845, column: 43, scope: !3570)
!3573 = !DILocation(line: 0, scope: !3495, inlinedAt: !3574)
!3574 = distinct !DILocation(line: 845, column: 13, scope: !3570)
!3575 = !DILocation(line: 863, column: 17, scope: !3509, inlinedAt: !3574, atomGroup: 6, atomRank: 3)
!3576 = !DILocation(line: 863, column: 17, scope: !3509, inlinedAt: !3574, atomGroup: 6, atomRank: 2)
!3577 = !DILocation(line: 864, column: 19, scope: !3513, inlinedAt: !3574, atomGroup: 7, atomRank: 2)
!3578 = !DILocation(line: 864, column: 19, scope: !3513, inlinedAt: !3574, atomGroup: 7, atomRank: 1)
!3579 = !DILocation(line: 865, column: 43, scope: !3516, inlinedAt: !3574)
!3580 = !DILocation(line: 865, column: 45, scope: !3516, inlinedAt: !3574)
!3581 = !DILocation(line: 865, column: 52, scope: !3516, inlinedAt: !3574)
!3582 = !DILocation(line: 865, column: 29, scope: !3516, inlinedAt: !3574)
!3583 = !DILocation(line: 865, column: 67, scope: !3516, inlinedAt: !3574)
!3584 = !DILocation(line: 865, column: 60, scope: !3516, inlinedAt: !3574)
!3585 = !DILocation(line: 865, column: 23, scope: !3516, inlinedAt: !3574)
!3586 = !DILocation(line: 865, column: 83, scope: !3516, inlinedAt: !3574)
!3587 = !DILocation(line: 865, column: 78, scope: !3516, inlinedAt: !3574)
!3588 = !DILocation(line: 865, column: 92, scope: !3516, inlinedAt: !3574)
!3589 = !DILocation(line: 865, column: 75, scope: !3516, inlinedAt: !3574)
!3590 = !DILocation(line: 865, column: 20, scope: !3516, inlinedAt: !3574, atomGroup: 8, atomRank: 2)
!3591 = !DILocation(line: 866, column: 9, scope: !3516, inlinedAt: !3574)
!3592 = !DILocation(line: 846, column: 17, scope: !3570, atomGroup: 14, atomRank: 2)
!3593 = !DILocation(line: 844, column: 39, scope: !3563, atomGroup: 15, atomRank: 2)
!3594 = !DILocation(line: 844, column: 23, scope: !3563, atomGroup: 12, atomRank: 1)
!3595 = !DILocation(line: 844, column: 9, scope: !3483, atomGroup: 13, atomRank: 1)
!3596 = distinct !{!3596, !3597, !3598}
!3597 = !DILocation(line: 844, column: 9, scope: !3483)
!3598 = !DILocation(line: 847, column: 9, scope: !3483)
!3599 = !DILocation(line: 829, column: 11, scope: !3466, atomGroup: 2, atomRank: 1)
!3600 = !DILocation(line: 850, column: 5, scope: !3466, atomGroup: 19, atomRank: 1)
!3601 = !DILocation(line: 0, scope: !3495)
!3602 = !DILocation(line: 858, column: 12, scope: !3506, atomGroup: 2, atomRank: 1)
!3603 = !DILocation(line: 863, column: 17, scope: !3509, atomGroup: 6, atomRank: 3)
!3604 = !DILocation(line: 863, column: 17, scope: !3509, atomGroup: 6, atomRank: 2)
!3605 = !DILocation(line: 864, column: 19, scope: !3513, atomGroup: 7, atomRank: 2)
!3606 = !DILocation(line: 864, column: 19, scope: !3513, atomGroup: 7, atomRank: 1)
!3607 = !DILocation(line: 865, column: 43, scope: !3516)
!3608 = !DILocation(line: 865, column: 45, scope: !3516)
!3609 = !DILocation(line: 865, column: 52, scope: !3516)
!3610 = !DILocation(line: 865, column: 29, scope: !3516)
!3611 = !DILocation(line: 865, column: 67, scope: !3516)
!3612 = !DILocation(line: 865, column: 60, scope: !3516)
!3613 = !DILocation(line: 865, column: 23, scope: !3516)
!3614 = !DILocation(line: 865, column: 83, scope: !3516)
!3615 = !DILocation(line: 865, column: 78, scope: !3516)
!3616 = !DILocation(line: 865, column: 94, scope: !3516)
!3617 = !DILocation(line: 865, column: 92, scope: !3516)
!3618 = !DILocation(line: 865, column: 20, scope: !3516)
!3619 = !DILocation(line: 865, column: 75, scope: !3516)
!3620 = !DILocation(line: 865, column: 20, scope: !3516, atomGroup: 8, atomRank: 2)
!3621 = !DILocation(line: 865, column: 20, scope: !3516, atomGroup: 8, atomRank: 1)
!3622 = !DILocation(line: 866, column: 9, scope: !3516)
!3623 = !DILocation(line: 868, column: 5, scope: !3495, atomGroup: 10, atomRank: 1)
!3624 = distinct !DISubprogram(name: "Font_AdvanceChar", scope: !128, file: !128, line: 910, type: !3625, scopeLine: 910, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3627, keyInstructions: true)
!3625 = !DISubroutineType(types: !3626)
!3626 = !{!26, !114, !105, !105, !7}
!3627 = !{!3628, !3629, !3630, !3631, !3632, !3633}
!3628 = !DILocalVariable(name: "cmd", arg: 1, scope: !3624, file: !128, line: 910, type: !114)
!3629 = !DILocalVariable(name: "x", arg: 2, scope: !3624, file: !128, line: 910, type: !105)
!3630 = !DILocalVariable(name: "y", arg: 3, scope: !3624, file: !128, line: 910, type: !105)
!3631 = !DILocalVariable(name: "ch", arg: 4, scope: !3624, file: !128, line: 910, type: !7)
!3632 = !DILocalVariable(name: "done", scope: !3624, file: !128, line: 911, type: !26)
!3633 = !DILocalVariable(name: "glyph", scope: !3624, file: !128, line: 912, type: !44)
!3634 = !DILocation(line: 0, scope: !3624)
!3635 = !DILocation(line: 914, column: 12, scope: !3636, atomGroup: 2, atomRank: 1)
!3636 = distinct !DILexicalBlock(scope: !3624, file: !128, line: 914, column: 9)
!3637 = !DILocation(line: 917, column: 26, scope: !3638, atomGroup: 5, atomRank: 2)
!3638 = distinct !DILexicalBlock(scope: !3639, file: !128, line: 916, column: 36)
!3639 = distinct !DILexicalBlock(scope: !3636, file: !128, line: 916, column: 16)
!3640 = !DILocation(line: 917, column: 12, scope: !3638, atomGroup: 5, atomRank: 1)
!3641 = !DILocation(line: 918, column: 27, scope: !3638)
!3642 = !DILocation(line: 918, column: 50, scope: !3638)
!3643 = !DILocation(line: 918, column: 45, scope: !3638)
!3644 = !DILocation(line: 918, column: 43, scope: !3638)
!3645 = !DILocation(line: 918, column: 21, scope: !3638)
!3646 = !DILocation(line: 918, column: 67, scope: !3638)
!3647 = !DILocation(line: 918, column: 60, scope: !3638)
!3648 = !DILocation(line: 918, column: 15, scope: !3638)
!3649 = !DILocation(line: 918, column: 12, scope: !3638)
!3650 = !DILocation(line: 918, column: 12, scope: !3638, atomGroup: 6, atomRank: 2)
!3651 = !DILocation(line: 918, column: 12, scope: !3638, atomGroup: 6, atomRank: 1)
!3652 = !DILocation(line: 919, column: 18, scope: !3653)
!3653 = distinct !DILexicalBlock(scope: !3638, file: !128, line: 919, column: 13)
!3654 = !DILocation(line: 919, column: 24, scope: !3653)
!3655 = !DILocation(line: 919, column: 24, scope: !3653, atomGroup: 7, atomRank: 1)
!3656 = !DILocation(line: 923, column: 17, scope: !3657, atomGroup: 9, atomRank: 3)
!3657 = distinct !DILexicalBlock(scope: !3639, file: !128, line: 922, column: 12)
!3658 = !DILocation(line: 923, column: 17, scope: !3657, atomGroup: 9, atomRank: 2)
!3659 = !DILocation(line: 924, column: 19, scope: !3660, atomGroup: 10, atomRank: 2)
!3660 = distinct !DILexicalBlock(scope: !3657, file: !128, line: 924, column: 13)
!3661 = !DILocation(line: 924, column: 19, scope: !3660, atomGroup: 10, atomRank: 1)
!3662 = !DILocation(line: 925, column: 39, scope: !3663)
!3663 = distinct !DILexicalBlock(scope: !3660, file: !128, line: 924, column: 25)
!3664 = !DILocation(line: 925, column: 41, scope: !3663)
!3665 = !DILocation(line: 925, column: 48, scope: !3663)
!3666 = !DILocation(line: 925, column: 25, scope: !3663)
!3667 = !DILocation(line: 925, column: 63, scope: !3663)
!3668 = !DILocation(line: 925, column: 56, scope: !3663)
!3669 = !DILocation(line: 925, column: 19, scope: !3663)
!3670 = !DILocation(line: 925, column: 79, scope: !3663)
!3671 = !DILocation(line: 925, column: 74, scope: !3663)
!3672 = !DILocation(line: 925, column: 90, scope: !3663)
!3673 = !DILocation(line: 925, column: 88, scope: !3663)
!3674 = !DILocation(line: 925, column: 16, scope: !3663)
!3675 = !DILocation(line: 925, column: 71, scope: !3663)
!3676 = !DILocation(line: 925, column: 16, scope: !3663, atomGroup: 11, atomRank: 2)
!3677 = !DILocation(line: 925, column: 16, scope: !3663, atomGroup: 11, atomRank: 1)
!3678 = !DILocation(line: 926, column: 9, scope: !3663)
!3679 = !DILocation(line: 928, column: 5, scope: !3624, atomGroup: 13, atomRank: 1)
!3680 = !DILocation(line: 0, scope: !1350)
!3681 = !DILocation(line: 1022, column: 20, scope: !1350)
!3682 = !DILocation(line: 1022, column: 26, scope: !1350)
!3683 = !DILocation(line: 1027, column: 15, scope: !1350, atomGroup: 107, atomRank: 1)
!3684 = !DILocation(line: 1027, column: 5, scope: !1350, atomGroup: 108, atomRank: 1)
!3685 = !DILocation(line: 1022, column: 37, scope: !1350, atomGroup: 2, atomRank: 2)
!3686 = !DILocation(line: 1023, column: 53, scope: !1350)
!3687 = !DILocation(line: 1023, column: 53, scope: !1350, atomGroup: 3, atomRank: 2)
!3688 = !DILocation(line: 1028, column: 24, scope: !1370)
!3689 = !DILocation(line: 1028, column: 30, scope: !1370)
!3690 = !DILocation(line: 1028, column: 18, scope: !1370, atomGroup: 6, atomRank: 2)
!3691 = !DILocation(line: 1029, column: 51, scope: !1370)
!3692 = !DILocation(line: 1029, column: 71, scope: !1370, atomGroup: 7, atomRank: 4)
!3693 = !DILocation(line: 1029, column: 17, scope: !1370, atomGroup: 7, atomRank: 2)
!3694 = !DILocation(line: 1030, column: 20, scope: !1377)
!3695 = !DILocation(line: 1030, column: 25, scope: !1377, atomGroup: 8, atomRank: 2)
!3696 = !DILocation(line: 1030, column: 25, scope: !1377, atomGroup: 8, atomRank: 1)
!3697 = !DILocation(line: 1031, column: 22, scope: !1381, atomGroup: 9, atomRank: 2)
!3698 = !DILocation(line: 1032, column: 9, scope: !1381)
!3699 = !DILocation(line: 1032, column: 23, scope: !1384, atomGroup: 10, atomRank: 2)
!3700 = !DILocation(line: 1032, column: 23, scope: !1384, atomGroup: 10, atomRank: 1)
!3701 = !DILocation(line: 1033, column: 22, scope: !1387, atomGroup: 11, atomRank: 2)
!3702 = !DILocation(line: 1034, column: 9, scope: !1387)
!3703 = !DILocation(line: 1035, column: 20, scope: !1390, atomGroup: 13, atomRank: 2)
!3704 = !DILocation(line: 1035, column: 13, scope: !1390, atomGroup: 13, atomRank: 1)
!3705 = !DILocation(line: 1027, column: 15, scope: !1350, atomGroup: 4, atomRank: 1)
!3706 = !DILocation(line: 1027, column: 5, scope: !1350, atomGroup: 5, atomRank: 1)
!3707 = distinct !{!3707, !3708, !3709}
!3708 = !DILocation(line: 1027, column: 5, scope: !1350)
!3709 = !DILocation(line: 1037, column: 5, scope: !1350)
!3710 = !DILocation(line: 1039, column: 1, scope: !1350, atomGroup: 15, atomRank: 1)
!3711 = !DILocation(line: 1043, column: 13, scope: !1681)
!3712 = !DILocation(line: 1043, column: 36, scope: !1681)
!3713 = !DILocation(line: 1043, column: 36, scope: !1681, atomGroup: 2, atomRank: 2)
!3714 = !DILocation(line: 1043, column: 36, scope: !1681, atomGroup: 2, atomRank: 1)
!3715 = !DILocation(line: 1043, column: 13, scope: !1681, atomGroup: 1, atomRank: 3)
!3716 = !DILocation(line: 1043, column: 12, scope: !1681, atomGroup: 1, atomRank: 2)
!3717 = !DILocation(line: 1043, column: 5, scope: !1681, atomGroup: 1, atomRank: 1)
!3718 = !DISubprogram(name: "PortA11y_FontText", scope: !128, file: !128, line: 1084, type: !1657, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
