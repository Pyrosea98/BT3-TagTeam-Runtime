; ModuleID = '/src/src/battle/btl_input.c'
source_filename = "/src/src/battle/btl_input.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.Pad = type { [256 x i8], i32, i32, i32, [4 x i8], i32, [18 x i8], i32, i16, [2 x i8], [2 x float], [2 x float], i32, i32, i32, i32, i32, i32, i32, i32, float, i32, [24 x i8], i32, i32, i32, i32, i32, i32, i32, i32, i32, [2 x float], [2 x float], [12 x i8] }

@__const.BtlInput_GetKeyMask.padBit = private unnamed_addr constant [8 x i32] [i32 8192, i32 16384, i32 32768, i32 4096, i32 1024, i32 256, i32 2048, i32 512], align 16
@gSaveData = external local_unnamed_addr global i32, align 4
@.str = private unnamed_addr constant [18 x i8] c"mod_clash_buttons\00", align 1, !dbg !0
@gPad = external global [2 x %struct.Pad], align 16

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local range(i8 0, -1) i8 @BtlInput_StickToByte(float noundef %0) local_unnamed_addr #0 !dbg !18 {
    #dbg_value(float %0, !27, !DIExpression(), !31)
  %2 = fmul float %0, 5.000000e-01, !dbg !32
  %3 = fadd float %2, 5.000000e-01, !dbg !33
  %4 = fmul float %3, 2.540000e+02, !dbg !34
  %5 = fptosi float %4 to i32, !dbg !35
    #dbg_value(i32 %5, !28, !DIExpression(), !31)
  %6 = tail call i32 @llvm.smax.i32(i32 %5, i32 0), !dbg !36
    #dbg_value(i32 %6, !28, !DIExpression(), !31)
  %7 = tail call i32 @llvm.umin.i32(i32 %6, i32 254), !dbg !38
    #dbg_value(i32 %7, !28, !DIExpression(), !31)
  %8 = trunc nuw i32 %7 to i8, !dbg !40
  ret i8 %8, !dbg !41
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef float @BtlInput_ByteToStick(i8 noundef %0) local_unnamed_addr #0 !dbg !42 {
    #dbg_value(i8 %0, !46, !DIExpression(), !47)
  %2 = uitofp i8 %0 to float, !dbg !48
  %3 = fmul float %2, 0x3F70204080000000, !dbg !49
  %4 = fmul float %3, 2.000000e+00, !dbg !50
  %5 = fadd float %4, -1.000000e+00, !dbg !51
  ret float %5, !dbg !52
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local nonnull ptr @BtlInput_Get(ptr noundef readnone captures(ret: address, provenance) %0) local_unnamed_addr #0 !dbg !53 {
    #dbg_value(ptr %0, !168, !DIExpression(), !169)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 1392, !dbg !170
  ret ptr %2, !dbg !171
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(argmem: read) uwtable
define dso_local i32 @BtlInput_RemapButtons(i32 noundef %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #2 !dbg !172 {
    #dbg_value(i32 %0, !177, !DIExpression(), !184)
    #dbg_value(ptr %1, !178, !DIExpression(), !184)
    #dbg_value(i32 0, !179, !DIExpression(), !184)
    #dbg_value(i32 0, !180, !DIExpression(), !184)
  br label %3, !dbg !185

3:                                                ; preds = %14, %2
  %4 = phi ptr [ %1, %2 ], [ %27, %14 ]
  %5 = phi i32 [ 0, %2 ], [ %28, %14 ]
  %6 = phi i32 [ 0, %2 ], [ %26, %14 ]
    #dbg_value(ptr %4, !178, !DIExpression(), !184)
    #dbg_value(i32 %5, !180, !DIExpression(), !184)
    #dbg_value(i32 %6, !179, !DIExpression(), !184)
  %7 = shl nuw nsw i32 1, %5, !dbg !186
    #dbg_value(!DIArgList(i32 1, i32 %5), !181, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_stack_value), !187)
  %8 = load i32, ptr %4, align 4, !dbg !188
  %9 = and i32 %8, %0, !dbg !188
  %10 = icmp eq i32 %9, 0, !dbg !190
  %11 = select i1 %10, i32 0, i32 %7, !dbg !190
  %12 = or i32 %11, %6, !dbg !188
    #dbg_value(i32 %12, !179, !DIExpression(), !184)
    #dbg_value(ptr %4, !178, !DIExpression(DW_OP_plus_uconst, 4, DW_OP_stack_value), !184)
    #dbg_value(i32 %5, !180, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !184)
  %13 = icmp eq i32 %5, 30, !dbg !191
  br i1 %13, label %29, label %14, !dbg !192, !llvm.loop !193

14:                                               ; preds = %3
    #dbg_value(i32 %5, !180, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !184)
  %15 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !196
    #dbg_value(ptr %15, !178, !DIExpression(), !184)
    #dbg_value(ptr %15, !178, !DIExpression(), !184)
    #dbg_value(i32 %5, !180, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !184)
    #dbg_value(i32 %12, !179, !DIExpression(), !184)
  %16 = shl nuw nsw i32 2, %5, !dbg !197
    #dbg_value(i32 %16, !181, !DIExpression(), !187)
  %17 = and i32 %16, 32768, !dbg !198
  %18 = icmp eq i32 %17, 0, !dbg !199
  %19 = load i32, ptr %15, align 4, !dbg !188
  %20 = and i32 %19, %0, !dbg !188
  %21 = icmp eq i32 %20, %19, !dbg !200
  %22 = select i1 %21, i32 %16, i32 0, !dbg !200
  %23 = icmp eq i32 %20, 0, !dbg !200
  %24 = select i1 %23, i32 0, i32 %16, !dbg !200
  %25 = select i1 %18, i32 %24, i32 %22, !dbg !200
  %26 = or i32 %25, %12, !dbg !188
    #dbg_value(i32 %26, !179, !DIExpression(), !184)
  %27 = getelementptr inbounds nuw i8, ptr %4, i64 8, !dbg !201
    #dbg_value(ptr %27, !178, !DIExpression(), !184)
  %28 = add nuw nsw i32 %5, 2, !dbg !202
    #dbg_value(i32 %28, !180, !DIExpression(), !184)
  br label %3, !dbg !203

29:                                               ; preds = %3
  ret i32 %12, !dbg !204
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @BtlInput_TickCounter(i32 noundef %0, ptr noundef captures(none) %1) local_unnamed_addr #3 !dbg !205 {
    #dbg_value(i32 %0, !210, !DIExpression(), !212)
    #dbg_value(ptr %1, !211, !DIExpression(), !212)
  %3 = icmp eq i32 %0, 0, !dbg !213
  br i1 %3, label %9, label %4, !dbg !215

4:                                                ; preds = %2
  %5 = load i8, ptr %1, align 1, !dbg !216
  %6 = icmp slt i8 %5, 100, !dbg !219
  br i1 %6, label %7, label %11, !dbg !220

7:                                                ; preds = %4
  %8 = add nsw i8 %5, 1, !dbg !221
  br label %9, !dbg !223

9:                                                ; preds = %2, %7
  %10 = phi i8 [ %8, %7 ], [ 0, %2 ]
  store i8 %10, ptr %1, align 1, !dbg !224
  br label %11, !dbg !225

11:                                               ; preds = %9, %4
  ret void, !dbg !225
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @BtlInput_TickCounters(ptr noundef captures(none) %0, i32 noundef %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #4 !dbg !226 {
    #dbg_value(ptr %0, !231, !DIExpression(), !239)
    #dbg_value(i32 %1, !232, !DIExpression(), !239)
    #dbg_value(i32 %2, !233, !DIExpression(), !239)
    #dbg_value(i32 %3, !234, !DIExpression(), !239)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 128, !dbg !240
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !241
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(32) %5, ptr noundef nonnull align 1 dereferenceable(32) %6, i64 32, i1 false), !dbg !242
    #dbg_value(i32 0, !235, !DIExpression(), !239)
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 96
    #dbg_value(i32 0, !235, !DIExpression(), !239)
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 32
  br label %9, !dbg !243

9:                                                ; preds = %4, %55
  %10 = phi i64 [ 0, %4 ], [ %56, %55 ]
    #dbg_value(i64 %10, !235, !DIExpression(), !239)
  %11 = trunc nuw nsw i64 %10 to i32, !dbg !244
  %12 = shl nuw i32 1, %11, !dbg !244
    #dbg_value(i32 %12, !236, !DIExpression(), !245)
  %13 = and i32 %12, %1, !dbg !246
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 %10, !dbg !247
    #dbg_value(i32 %13, !210, !DIExpression(), !248)
    #dbg_value(ptr %14, !211, !DIExpression(), !248)
  %15 = icmp eq i32 %13, 0, !dbg !250
  br i1 %15, label %24, label %16, !dbg !251

16:                                               ; preds = %9
  %17 = load i8, ptr %14, align 1, !dbg !252
  %18 = icmp slt i8 %17, 100, !dbg !253
  br i1 %18, label %21, label %19, !dbg !254

19:                                               ; preds = %16
  %20 = getelementptr inbounds nuw i8, ptr %8, i64 %10, !dbg !255
    #dbg_value(i1 %15, !210, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !256)
    #dbg_value(ptr %20, !211, !DIExpression(), !256)
  br label %30, !dbg !258

21:                                               ; preds = %16
  %22 = add nsw i8 %17, 1, !dbg !259
  store i8 %22, ptr %14, align 1, !dbg !260
  %23 = getelementptr inbounds nuw i8, ptr %8, i64 %10, !dbg !255
    #dbg_value(i1 %15, !210, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !256)
    #dbg_value(ptr %23, !211, !DIExpression(), !256)
  br label %30, !dbg !261

24:                                               ; preds = %9
  store i8 0, ptr %14, align 1, !dbg !260
  %25 = getelementptr inbounds nuw i8, ptr %8, i64 %10, !dbg !255
    #dbg_value(i1 %15, !210, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !256)
    #dbg_value(ptr %25, !211, !DIExpression(), !256)
  %26 = load i8, ptr %25, align 1, !dbg !262
  %27 = icmp slt i8 %26, 100, !dbg !263
  br i1 %27, label %28, label %33, !dbg !264

28:                                               ; preds = %24
  %29 = add nsw i8 %26, 1, !dbg !265
  br label %30, !dbg !266

30:                                               ; preds = %21, %19, %28
  %31 = phi ptr [ %25, %28 ], [ %23, %21 ], [ %20, %19 ]
  %32 = phi i8 [ %29, %28 ], [ 0, %21 ], [ 0, %19 ]
  store i8 %32, ptr %31, align 1, !dbg !267
  br label %33, !dbg !268

33:                                               ; preds = %24, %30
  %34 = getelementptr inbounds nuw i8, ptr %6, i64 %10, !dbg !269
    #dbg_value(!DIArgList(i32 %2, i64 %10), !210, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_constu, 18446744073709551615, DW_OP_xor, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !270)
    #dbg_value(ptr %34, !211, !DIExpression(), !270)
  %35 = and i32 %12, %2, !dbg !272
  %36 = icmp eq i32 %35, 0, !dbg !272
  br i1 %36, label %37, label %42, !dbg !273

37:                                               ; preds = %33
  %38 = load i8, ptr %34, align 1, !dbg !274
  %39 = icmp slt i8 %38, 100, !dbg !275
  br i1 %39, label %40, label %44, !dbg !276

40:                                               ; preds = %37
  %41 = add nsw i8 %38, 1, !dbg !277
  br label %42, !dbg !278

42:                                               ; preds = %40, %33
  %43 = phi i8 [ %41, %40 ], [ 0, %33 ]
  store i8 %43, ptr %34, align 1, !dbg !279
  br label %44, !dbg !280

44:                                               ; preds = %37, %42
  %45 = getelementptr inbounds nuw i8, ptr %7, i64 %10, !dbg !281
    #dbg_value(!DIArgList(i32 %3, i64 %10), !210, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_constu, 18446744073709551615, DW_OP_xor, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !282)
    #dbg_value(ptr %45, !211, !DIExpression(), !282)
  %46 = and i32 %12, %3, !dbg !284
  %47 = icmp eq i32 %46, 0, !dbg !284
  br i1 %47, label %48, label %53, !dbg !285

48:                                               ; preds = %44
  %49 = load i8, ptr %45, align 1, !dbg !286
  %50 = icmp slt i8 %49, 100, !dbg !287
  br i1 %50, label %51, label %55, !dbg !288

51:                                               ; preds = %48
  %52 = add nsw i8 %49, 1, !dbg !289
  br label %53, !dbg !290

53:                                               ; preds = %51, %44
  %54 = phi i8 [ %52, %51 ], [ 0, %44 ]
  store i8 %54, ptr %45, align 1, !dbg !291
  br label %55, !dbg !292

55:                                               ; preds = %48, %53
  %56 = add nuw nsw i64 %10, 1, !dbg !293
    #dbg_value(i64 %56, !235, !DIExpression(), !239)
  %57 = icmp eq i64 %56, 32, !dbg !294
  br i1 %57, label %58, label %9, !dbg !295, !llvm.loop !296

58:                                               ; preds = %55
  ret void, !dbg !299
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #5

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @BtlInput_RingPush(ptr noundef captures(none) %0, i32 noundef %1, i32 noundef %2, ptr noundef readonly captures(none) %3) local_unnamed_addr #3 !dbg !300 {
    #dbg_value(ptr %0, !305, !DIExpression(), !311)
    #dbg_value(i32 %1, !306, !DIExpression(), !311)
    #dbg_value(i32 %2, !307, !DIExpression(), !311)
    #dbg_value(ptr %3, !308, !DIExpression(), !311)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 1392, !dbg !312
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !313
    #dbg_value(ptr addrspace(271) %6, !309, !DIExpression(), !311)
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 928, !dbg !314
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !314
  %9 = add nsw i32 %8, 1, !dbg !316
  %10 = srem i32 %9, 8, !dbg !317
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 932, !dbg !318
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !318
  %13 = icmp eq i32 %10, %12, !dbg !319
  br i1 %13, label %32, label %14, !dbg !320

14:                                               ; preds = %4
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 848, !dbg !321
  %16 = getelementptr inbounds i32, ptr addrspace(271) %15, i32 %8, !dbg !323
  store i32 %1, ptr addrspace(271) %16, align 4, !dbg !324
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 880, !dbg !325
  %18 = load i32, ptr addrspace(271) %7, align 4, !dbg !326
  %19 = getelementptr inbounds i32, ptr addrspace(271) %17, i32 %18, !dbg !327
  store i32 %2, ptr addrspace(271) %19, align 4, !dbg !328
  %20 = load i8, ptr %3, align 1, !dbg !329
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 912, !dbg !330
  %22 = load i32, ptr addrspace(271) %7, align 4, !dbg !331
  %23 = getelementptr inbounds [2 x i8], ptr addrspace(271) %21, i32 %22, !dbg !332
  store i8 %20, ptr addrspace(271) %23, align 2, !dbg !333
  %24 = getelementptr inbounds nuw i8, ptr %3, i64 1, !dbg !334
  %25 = load i8, ptr %24, align 1, !dbg !335
  %26 = load i32, ptr addrspace(271) %7, align 4, !dbg !336
  %27 = getelementptr inbounds [2 x i8], ptr addrspace(271) %21, i32 %26, !dbg !337
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 1, !dbg !337
  store i8 %25, ptr addrspace(271) %28, align 1, !dbg !338
  %29 = load i32, ptr addrspace(271) %7, align 4, !dbg !339
  %30 = add nsw i32 %29, 1, !dbg !340
  %31 = srem i32 %30, 8, !dbg !341
  store i32 %31, ptr addrspace(271) %7, align 4, !dbg !342
  br label %32, !dbg !343

32:                                               ; preds = %14, %4
  ret void, !dbg !344
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @BtlInput_RingPop(ptr noundef captures(none) %0, ptr noundef writeonly captures(address_is_null) %1, ptr noundef writeonly captures(address_is_null) %2, ptr noundef writeonly captures(none) initializes((0, 2)) %3) local_unnamed_addr #3 !dbg !345 {
    #dbg_value(ptr %0, !349, !DIExpression(), !356)
    #dbg_value(ptr %1, !350, !DIExpression(), !356)
    #dbg_value(ptr %2, !351, !DIExpression(), !356)
    #dbg_value(ptr %3, !352, !DIExpression(), !356)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 1392, !dbg !357
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !358
    #dbg_value(ptr addrspace(271) %6, !353, !DIExpression(), !356)
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 928, !dbg !359
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !359
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 932, !dbg !361
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !361
  %11 = icmp eq i32 %8, %10, !dbg !362
  br i1 %11, label %12, label %20, !dbg !363

12:                                               ; preds = %4
  %13 = icmp eq ptr %1, null, !dbg !364
  br i1 %13, label %15, label %14, !dbg !367

14:                                               ; preds = %12
  store i32 0, ptr %1, align 4, !dbg !368
  br label %15, !dbg !370

15:                                               ; preds = %14, %12
  %16 = icmp eq ptr %2, null, !dbg !371
  br i1 %16, label %18, label %17, !dbg !373

17:                                               ; preds = %15
  store i32 0, ptr %2, align 4, !dbg !374
  br label %18, !dbg !376

18:                                               ; preds = %17, %15
  store i8 127, ptr %3, align 1, !dbg !377
  %19 = getelementptr inbounds nuw i8, ptr %3, i64 1, !dbg !378
  store i8 127, ptr %19, align 1, !dbg !379
  br label %44, !dbg !380

20:                                               ; preds = %4
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 848, !dbg !381
  %22 = getelementptr inbounds i32, ptr addrspace(271) %21, i32 %10, !dbg !382
  %23 = load i32, ptr addrspace(271) %22, align 4, !dbg !383
    #dbg_value(i32 %23, !354, !DIExpression(), !356)
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 880, !dbg !384
  %25 = getelementptr inbounds i32, ptr addrspace(271) %24, i32 %10, !dbg !385
  %26 = load i32, ptr addrspace(271) %25, align 4, !dbg !386
    #dbg_value(i32 %26, !355, !DIExpression(), !356)
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 912, !dbg !387
  %28 = getelementptr inbounds [2 x i8], ptr addrspace(271) %27, i32 %10, !dbg !388
  %29 = load i8, ptr addrspace(271) %28, align 2, !dbg !389
  store i8 %29, ptr %3, align 1, !dbg !390
  %30 = load i32, ptr addrspace(271) %9, align 4, !dbg !391
  %31 = getelementptr inbounds [2 x i8], ptr addrspace(271) %27, i32 %30, !dbg !392
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 1, !dbg !392
  %33 = load i8, ptr addrspace(271) %32, align 1, !dbg !393
  %34 = getelementptr inbounds nuw i8, ptr %3, i64 1, !dbg !394
  store i8 %33, ptr %34, align 1, !dbg !395
  %35 = icmp eq ptr %1, null, !dbg !396
  br i1 %35, label %37, label %36, !dbg !398

36:                                               ; preds = %20
  store i32 %23, ptr %1, align 4, !dbg !399
  br label %37, !dbg !401

37:                                               ; preds = %36, %20
  %38 = icmp eq ptr %2, null, !dbg !402
  br i1 %38, label %40, label %39, !dbg !404

39:                                               ; preds = %37
  store i32 %26, ptr %2, align 4, !dbg !405
  br label %40, !dbg !407

40:                                               ; preds = %39, %37
  %41 = load i32, ptr addrspace(271) %9, align 4, !dbg !408
  %42 = add nsw i32 %41, 1, !dbg !409
  %43 = srem i32 %42, 8, !dbg !410
  store i32 %43, ptr addrspace(271) %9, align 4, !dbg !411
  br label %44, !dbg !412

44:                                               ; preds = %40, %18
  ret void, !dbg !413
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i32 @BtlInput_AddDoubleTaps(ptr noundef readonly captures(none) %0, i32 noundef %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #6 !dbg !414 {
    #dbg_value(ptr %0, !418, !DIExpression(), !424)
    #dbg_value(i32 %1, !419, !DIExpression(), !424)
    #dbg_value(i32 %2, !420, !DIExpression(), !424)
    #dbg_value(i32 %3, !421, !DIExpression(), !424)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 1392, !dbg !425
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !426
    #dbg_value(ptr addrspace(271) %6, !422, !DIExpression(), !424)
  %7 = xor i32 %2, -1, !dbg !427
  %8 = and i32 %1, %7, !dbg !428
    #dbg_value(i32 %8, !423, !DIExpression(), !424)
  %9 = icmp ult i32 %3, 2, !dbg !429
  br i1 %9, label %10, label %29, !dbg !429

10:                                               ; preds = %4
  %11 = and i32 %8, 2048, !dbg !430
  %12 = icmp eq i32 %11, 0, !dbg !433
  br i1 %12, label %19, label %13, !dbg !434

13:                                               ; preds = %10
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 279, !dbg !435
  %15 = load i8, ptr addrspace(271) %14, align 1, !dbg !435
  %16 = icmp slt i8 %15, 7, !dbg !436
  %17 = or i32 %1, 2097152
  %18 = select i1 %16, i32 %17, i32 %1, !dbg !437
  br label %19, !dbg !437

19:                                               ; preds = %13, %10
  %20 = phi i32 [ %1, %10 ], [ %18, %13 ]
    #dbg_value(i32 %20, !419, !DIExpression(), !424)
  %21 = and i32 %8, 4096, !dbg !438
  %22 = icmp eq i32 %21, 0, !dbg !440
  br i1 %22, label %29, label %23, !dbg !441

23:                                               ; preds = %19
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 280, !dbg !442
  %25 = load i8, ptr addrspace(271) %24, align 4, !dbg !442
  %26 = icmp slt i8 %25, 7, !dbg !443
  %27 = or i32 %20, 4194304
  %28 = select i1 %26, i32 %27, i32 %20, !dbg !444
  br label %29, !dbg !444

29:                                               ; preds = %23, %4, %19
  %30 = phi i32 [ %1, %4 ], [ %20, %19 ], [ %28, %23 ]
    #dbg_value(i32 %30, !419, !DIExpression(), !424)
  ret i32 %30, !dbg !445
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlInput_TestSwitch(ptr noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #7 !dbg !446 {
    #dbg_value(ptr %0, !450, !DIExpression(), !454)
    #dbg_value(i32 %1, !451, !DIExpression(), !454)
    #dbg_value(i32 %2, !452, !DIExpression(), !454)
    #dbg_value(i32 %3, !453, !DIExpression(), !454)
  %5 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 162) #14, !dbg !455
  %6 = icmp eq i32 %5, 0, !dbg !457
  br i1 %6, label %10, label %7, !dbg !458

7:                                                ; preds = %4
  %8 = and i32 %2, 4, !dbg !459
  %9 = icmp eq i32 %8, 0, !dbg !462
  br i1 %9, label %45, label %44, !dbg !463

10:                                               ; preds = %4
  %11 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 163) #14, !dbg !464
  %12 = icmp eq i32 %11, 0, !dbg !466
  br i1 %12, label %16, label %13, !dbg !467

13:                                               ; preds = %10
  %14 = and i32 %3, 4, !dbg !468
  %15 = icmp eq i32 %14, 0, !dbg !471
  br i1 %15, label %44, label %45, !dbg !472

16:                                               ; preds = %10
  %17 = tail call ptr @BtlSuper_GetPromptRow(ptr noundef %0, i32 noundef %1) #14, !dbg !473
  %18 = getelementptr inbounds nuw i8, ptr %17, i64 2, !dbg !475
  %19 = load i8, ptr %18, align 1, !dbg !476
  switch i8 %19, label %44 [
    i8 1, label %20
    i8 0, label %26
    i8 2, label %32
    i8 3, label %38
  ], !dbg !477

20:                                               ; preds = %16
  %21 = and i32 %2, 32, !dbg !478
  %22 = icmp eq i32 %21, 0, !dbg !481
  %23 = and i32 %3, 8
  %24 = icmp eq i32 %23, 0
  %25 = or i1 %22, %24, !dbg !482
  br i1 %25, label %44, label %45, !dbg !482

26:                                               ; preds = %16
  %27 = and i32 %2, 16, !dbg !483
  %28 = icmp eq i32 %27, 0, !dbg !485
  %29 = and i32 %3, 8
  %30 = icmp eq i32 %29, 0
  %31 = or i1 %28, %30, !dbg !486
  br i1 %31, label %44, label %45, !dbg !486

32:                                               ; preds = %16
  %33 = and i32 %2, 64, !dbg !487
  %34 = icmp eq i32 %33, 0, !dbg !489
  %35 = and i32 %3, 8
  %36 = icmp eq i32 %35, 0
  %37 = or i1 %34, %36, !dbg !490
  br i1 %37, label %44, label %45, !dbg !490

38:                                               ; preds = %16
  %39 = and i32 %2, 128, !dbg !491
  %40 = icmp eq i32 %39, 0, !dbg !493
  %41 = and i32 %3, 8
  %42 = icmp eq i32 %41, 0
  %43 = or i1 %40, %42, !dbg !494
  br i1 %43, label %44, label %45, !dbg !494

44:                                               ; preds = %13, %38, %32, %26, %20, %16, %7
  br label %45, !dbg !495

45:                                               ; preds = %38, %32, %26, %20, %13, %7, %44
  %46 = phi i32 [ 0, %44 ], [ 1, %32 ], [ 1, %7 ], [ 1, %13 ], [ 1, %20 ], [ 1, %26 ], [ 1, %38 ], !dbg !454
  ret i32 %46, !dbg !496
}

; Function Attrs: noimplicitfloat
declare !dbg !497 dso_local i32 @BtlChar_TestFlag(ptr noundef, i32 noundef) local_unnamed_addr #8

; Function Attrs: noimplicitfloat
declare !dbg !500 dso_local ptr @BtlSuper_GetPromptRow(ptr noundef, i32 noundef) local_unnamed_addr #8

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local i32 @BtlInput_MergeStick(ptr noundef readnone captures(none) %0, i32 noundef %1, ptr noundef captures(none) %2) local_unnamed_addr #3 !dbg !509 {
    #dbg_value(ptr %0, !513, !DIExpression(), !522)
    #dbg_value(i32 %1, !514, !DIExpression(), !522)
    #dbg_value(ptr %2, !515, !DIExpression(), !522)
  %4 = and i32 %1, 240, !dbg !523
  %5 = icmp eq i32 %4, 0, !dbg !524
  br i1 %5, label %23, label %6, !dbg !525

6:                                                ; preds = %3
  %7 = and i32 %1, 192, !dbg !526
  %8 = icmp eq i32 %7, 0, !dbg !526
  br i1 %8, label %13, label %9, !dbg !526

9:                                                ; preds = %6
  %10 = shl i32 %1, 24, !dbg !529
  %11 = ashr i32 %10, 31, !dbg !529
  %12 = trunc nsw i32 %11 to i8, !dbg !529
  store i8 %12, ptr %2, align 1, !dbg !526
  br label %13, !dbg !526

13:                                               ; preds = %6, %9
  %14 = and i32 %1, 16, !dbg !526
  %15 = icmp eq i32 %14, 0, !dbg !531
  br i1 %15, label %18, label %16, !dbg !532

16:                                               ; preds = %13
  %17 = getelementptr inbounds nuw i8, ptr %2, i64 1, !dbg !533
  store i8 0, ptr %17, align 1, !dbg !535
  br label %18, !dbg !536

18:                                               ; preds = %16, %13
  %19 = and i32 %1, 32, !dbg !537
  %20 = icmp eq i32 %19, 0, !dbg !539
  br i1 %20, label %46, label %21, !dbg !540

21:                                               ; preds = %18
  %22 = getelementptr inbounds nuw i8, ptr %2, i64 1, !dbg !541
  store i8 -1, ptr %22, align 1, !dbg !543
  br label %46, !dbg !544

23:                                               ; preds = %3
  %24 = load i8, ptr %2, align 1, !dbg !545
    #dbg_value(i8 %24, !516, !DIExpression(), !546)
  %25 = getelementptr inbounds nuw i8, ptr %2, i64 1, !dbg !547
  %26 = load i8, ptr %25, align 1, !dbg !548
    #dbg_value(i8 %26, !519, !DIExpression(), !546)
  %27 = zext i8 %24 to i32, !dbg !549
  %28 = add nsw i32 %27, -127, !dbg !550
  %29 = tail call i32 @llvm.abs.i32(i32 %28, i1 true), !dbg !551
    #dbg_value(i32 %29, !520, !DIExpression(), !546)
  %30 = zext i8 %26 to i32, !dbg !552
  %31 = add nsw i32 %30, -127, !dbg !553
  %32 = tail call i32 @llvm.abs.i32(i32 %31, i1 true), !dbg !554
    #dbg_value(i32 %32, !521, !DIExpression(), !546)
  %33 = icmp samesign ugt i32 %29, 1, !dbg !555
  %34 = icmp samesign ugt i32 %32, 1
  %35 = select i1 %33, i1 true, i1 %34, !dbg !557
  br i1 %35, label %36, label %46, !dbg !557

36:                                               ; preds = %23
  %37 = icmp samesign ult i32 %32, %29, !dbg !558
  br i1 %37, label %38, label %42, !dbg !561

38:                                               ; preds = %36
  %39 = icmp slt i8 %24, 0, !dbg !562
  %40 = select i1 %39, i32 128, i32 64, !dbg !564
  %41 = or disjoint i32 %40, %1, !dbg !564
    #dbg_value(i32 %41, !514, !DIExpression(), !522)
  br label %46, !dbg !565

42:                                               ; preds = %36
  %43 = icmp slt i8 %26, 0, !dbg !566
  %44 = select i1 %43, i32 32, i32 16, !dbg !568
  %45 = or disjoint i32 %44, %1, !dbg !568
    #dbg_value(i32 %45, !514, !DIExpression(), !522)
  br label %46

46:                                               ; preds = %23, %42, %38, %18, %21
  %47 = phi i32 [ %1, %21 ], [ %1, %18 ], [ %41, %38 ], [ %45, %42 ], [ %1, %23 ]
    #dbg_value(i32 %47, !514, !DIExpression(), !522)
  ret i32 %47, !dbg !569
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.abs.i32(i32, i1 immarg) #9

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 128, 1073741824) i32 @BtlInput_BuildCommands(ptr noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #7 !dbg !570 {
    #dbg_value(ptr %0, !574, !DIExpression(), !584)
    #dbg_value(i32 %1, !575, !DIExpression(), !584)
    #dbg_value(i32 %2, !576, !DIExpression(), !584)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 1392, !dbg !585
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !586
    #dbg_value(ptr addrspace(271) %5, !577, !DIExpression(), !584)
    #dbg_value(i32 0, !578, !DIExpression(), !584)
    #dbg_value(i32 poison, !579, !DIExpression(), !584)
  %6 = xor i32 %2, -1, !dbg !587
  %7 = and i32 %1, %6, !dbg !588
    #dbg_value(!DIArgList(i32 %1, i32 %6), !580, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_and, DW_OP_stack_value), !584)
  %8 = and i32 %1, 2, !dbg !589
  %9 = icmp eq i32 %8, 0, !dbg !590
  %10 = and i32 %1, 512, !dbg !591
  %11 = icmp ne i32 %10, 0, !dbg !591
  %12 = select i1 %11, i32 8, i32 1, !dbg !591
  %13 = select i1 %9, i32 0, i32 %12, !dbg !591
    #dbg_value(i32 %13, !578, !DIExpression(), !584)
  %14 = and i32 %7, 2, !dbg !592
  %15 = icmp eq i32 %14, 0, !dbg !594
  br i1 %15, label %43, label %16, !dbg !595

16:                                               ; preds = %3
    #dbg_value(i32 %13, !578, !DIExpression(DW_OP_constu, 262148, DW_OP_or, DW_OP_stack_value), !584)
    #dbg_value(i32 %13, !578, !DIExpression(DW_OP_constu, 8650756, DW_OP_or, DW_OP_stack_value), !584)
  %17 = select i1 %11, i32 8650758, i32 8650756, !dbg !596
  %18 = or disjoint i32 %13, %17, !dbg !596
    #dbg_value(i32 %18, !578, !DIExpression(), !584)
  %19 = and i32 %1, 64, !dbg !599
  %20 = icmp eq i32 %19, 0, !dbg !601
  %21 = or disjoint i32 %18, 67174400, !dbg !602
  %22 = select i1 %20, i32 %18, i32 %21, !dbg !602
    #dbg_value(i32 %22, !578, !DIExpression(), !584)
  %23 = and i32 %1, 128, !dbg !603
  %24 = icmp eq i32 %23, 0, !dbg !605
  %25 = or i32 %22, 134283264, !dbg !606
  %26 = select i1 %24, i32 %22, i32 %25, !dbg !606
    #dbg_value(i32 %26, !578, !DIExpression(), !584)
  %27 = and i32 %1, 32, !dbg !607
  %28 = icmp eq i32 %27, 0, !dbg !609
  %29 = or i32 %26, 536936448, !dbg !610
  %30 = select i1 %28, i32 %26, i32 %29, !dbg !610
    #dbg_value(i32 %30, !578, !DIExpression(), !584)
  %31 = and i32 %1, 16, !dbg !611
  %32 = icmp eq i32 %31, 0, !dbg !613
  %33 = or i32 %30, 268500992, !dbg !614
  %34 = select i1 %32, i32 %30, i32 %33, !dbg !614
    #dbg_value(i32 %34, !578, !DIExpression(), !584)
  %35 = and i32 %1, 240, !dbg !615
  %36 = icmp eq i32 %35, 0, !dbg !617
  br i1 %36, label %37, label %43, !dbg !618

37:                                               ; preds = %16
    #dbg_value(i32 %33, !578, !DIExpression(), !584)
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 269, !dbg !619
  %39 = load i8, ptr addrspace(271) %38, align 1, !dbg !619
  %40 = icmp slt i8 %39, 7, !dbg !622
  %41 = or i32 %34, 268632064
  %42 = select i1 %40, i32 %41, i32 %33, !dbg !623
  br label %43, !dbg !623

43:                                               ; preds = %37, %16, %3
  %44 = phi i32 [ %34, %16 ], [ %13, %3 ], [ %42, %37 ], !dbg !584
    #dbg_value(i32 %44, !578, !DIExpression(), !584)
  %45 = and i32 %1, 1, !dbg !624
  %46 = icmp eq i32 %45, 0, !dbg !626
  %47 = and i32 %7, 192, !dbg !627
  %48 = icmp eq i32 %47, 0, !dbg !627
  %49 = select i1 %48, i32 1048592, i32 1572880, !dbg !627
  %50 = select i1 %46, i32 0, i32 %49, !dbg !627
  %51 = or i32 %44, %50, !dbg !627
    #dbg_value(i32 %51, !578, !DIExpression(), !584)
  br i1 %11, label %52, label %78, !dbg !628

52:                                               ; preds = %43
  %53 = and i32 %7, 4, !dbg !630
  %54 = icmp eq i32 %53, 0, !dbg !633
  br i1 %54, label %67, label %55, !dbg !634

55:                                               ; preds = %52
  %56 = and i32 %1, 32, !dbg !635
  %57 = icmp eq i32 %56, 0, !dbg !638
  br i1 %57, label %60, label %58, !dbg !639

58:                                               ; preds = %55
  %59 = or i32 %51, 2048, !dbg !640
    #dbg_value(i32 %59, !578, !DIExpression(), !584)
  br label %67, !dbg !642

60:                                               ; preds = %55
  %61 = and i32 %1, 16, !dbg !643
  %62 = icmp eq i32 %61, 0, !dbg !645
  br i1 %62, label %65, label %63, !dbg !646

63:                                               ; preds = %60
  %64 = or i32 %51, 1024, !dbg !647
    #dbg_value(i32 %64, !578, !DIExpression(), !584)
  br label %67, !dbg !649

65:                                               ; preds = %60
  %66 = or i32 %51, 512, !dbg !650
    #dbg_value(i32 %66, !578, !DIExpression(), !584)
  br label %67

67:                                               ; preds = %58, %65, %63, %52
  %68 = phi i32 [ %59, %58 ], [ %64, %63 ], [ %66, %65 ], [ %51, %52 ], !dbg !584
    #dbg_value(i32 %68, !578, !DIExpression(), !584)
  %69 = and i32 %7, 1, !dbg !652
  %70 = icmp eq i32 %69, 0, !dbg !654
  br i1 %70, label %78, label %71, !dbg !655

71:                                               ; preds = %67
  %72 = and i32 %1, 16, !dbg !656
  %73 = icmp eq i32 %72, 0, !dbg !659
  br i1 %73, label %76, label %74, !dbg !660

74:                                               ; preds = %71
  %75 = or i32 %68, 32768, !dbg !661
    #dbg_value(i32 %75, !578, !DIExpression(), !584)
  br label %78, !dbg !663

76:                                               ; preds = %71
  %77 = or i32 %68, 16384, !dbg !664
    #dbg_value(i32 %77, !578, !DIExpression(), !584)
  br label %78

78:                                               ; preds = %67, %76, %74, %43
  %79 = phi i32 [ %75, %74 ], [ %77, %76 ], [ %68, %67 ], [ %51, %43 ], !dbg !584
    #dbg_value(i32 %79, !578, !DIExpression(), !584)
  %80 = and i32 %1, 8, !dbg !666
  %81 = xor i32 %80, 8, !dbg !666
  %82 = and i32 %81, %2, !dbg !667
  %83 = icmp eq i32 %82, 0, !dbg !669
  br i1 %83, label %90, label %84, !dbg !670

84:                                               ; preds = %78
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 207, !dbg !671
  %86 = load i8, ptr addrspace(271) %85, align 1, !dbg !671
  %87 = icmp slt i8 %86, 7, !dbg !674
  %88 = or i32 %79, 32
  %89 = select i1 %87, i32 %88, i32 %79, !dbg !675
  br label %90, !dbg !675

90:                                               ; preds = %84, %78
  %91 = phi i32 [ %79, %78 ], [ %89, %84 ], !dbg !584
    #dbg_value(i32 %91, !578, !DIExpression(), !584)
  %92 = icmp eq i32 %80, 0, !dbg !676
  br i1 %92, label %122, label %93, !dbg !678

93:                                               ; preds = %90
  %94 = shl i32 %2, 21, !dbg !679
  %95 = and i32 %94, 16777216, !dbg !679
  %96 = xor i32 %95, 16777216, !dbg !679
  %97 = or i32 %91, %96, !dbg !679
    #dbg_value(i32 %97, !578, !DIExpression(), !584)
  %98 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 207, !dbg !682
  %99 = load i8, ptr addrspace(271) %98, align 1, !dbg !682
  %100 = icmp eq i8 %99, 6, !dbg !684
  %101 = or i32 %97, 64, !dbg !685
  %102 = select i1 %100, i32 %101, i32 %97, !dbg !685
    #dbg_value(i32 %102, !578, !DIExpression(), !584)
    #dbg_value(i32 %102, !578, !DIExpression(DW_OP_constu, 128, DW_OP_or, DW_OP_stack_value), !584)
  %103 = and i32 %1, 16, !dbg !686
  %104 = icmp eq i32 %103, 0, !dbg !688
  br i1 %104, label %107, label %105, !dbg !689

105:                                              ; preds = %93
  %106 = or i32 %102, 268435584, !dbg !690
    #dbg_value(i32 %106, !578, !DIExpression(), !584)
  br label %124, !dbg !692

107:                                              ; preds = %93
  %108 = and i32 %1, 32, !dbg !693
  %109 = icmp eq i32 %108, 0, !dbg !695
  br i1 %109, label %112, label %110, !dbg !696

110:                                              ; preds = %107
  %111 = or i32 %102, 536871040, !dbg !697
    #dbg_value(i32 %111, !578, !DIExpression(), !584)
  br label %124, !dbg !699

112:                                              ; preds = %107
  %113 = and i32 %1, 64, !dbg !700
  %114 = icmp eq i32 %113, 0, !dbg !702
  br i1 %114, label %117, label %115, !dbg !703

115:                                              ; preds = %112
  %116 = or i32 %102, 67108992, !dbg !704
    #dbg_value(i32 %116, !578, !DIExpression(), !584)
  br label %124, !dbg !706

117:                                              ; preds = %112
  %118 = and i32 %1, 128, !dbg !707
  %119 = icmp eq i32 %118, 0, !dbg !709
  %120 = select i1 %119, i32 128, i32 134217856, !dbg !710
  %121 = or i32 %102, %120, !dbg !710
  br label %124, !dbg !710

122:                                              ; preds = %90
  %123 = or i32 %91, 256, !dbg !711
    #dbg_value(i32 %123, !578, !DIExpression(), !584)
  br label %124

124:                                              ; preds = %117, %105, %115, %110, %122
  %125 = phi i32 [ %106, %105 ], [ %111, %110 ], [ %116, %115 ], [ %123, %122 ], [ %121, %117 ], !dbg !713
    #dbg_value(i32 %125, !578, !DIExpression(), !584)
  %126 = and i32 %7, 4, !dbg !714
  %127 = icmp eq i32 %126, 0, !dbg !716
  %128 = or i1 %11, %127, !dbg !717
  br i1 %128, label %146, label %129, !dbg !717

129:                                              ; preds = %124
  %130 = and i32 %1, 16, !dbg !718
  %131 = icmp eq i32 %130, 0, !dbg !721
  br i1 %131, label %134, label %132, !dbg !722

132:                                              ; preds = %129
  %133 = or i32 %125, 270532608, !dbg !723
    #dbg_value(i32 %133, !578, !DIExpression(), !584)
  br label %146, !dbg !725

134:                                              ; preds = %129
  %135 = and i32 %1, 64, !dbg !726
  %136 = icmp eq i32 %135, 0, !dbg !728
  br i1 %136, label %139, label %137, !dbg !729

137:                                              ; preds = %134
  %138 = or i32 %125, 69206016, !dbg !730
    #dbg_value(i32 %138, !578, !DIExpression(), !584)
  br label %146, !dbg !732

139:                                              ; preds = %134
  %140 = and i32 %1, 128, !dbg !733
  %141 = icmp eq i32 %140, 0, !dbg !735
  br i1 %141, label %144, label %142, !dbg !736

142:                                              ; preds = %139
  %143 = or i32 %125, 136314880, !dbg !737
    #dbg_value(i32 %143, !578, !DIExpression(), !584)
  br label %146, !dbg !739

144:                                              ; preds = %139
  %145 = or i32 %125, 538968064, !dbg !740
    #dbg_value(i32 %145, !578, !DIExpression(), !584)
  br label %146

146:                                              ; preds = %124, %132, %142, %144, %137
  %147 = phi i32 [ %125, %124 ], [ %133, %132 ], [ %138, %137 ], [ %143, %142 ], [ %145, %144 ], !dbg !584
    #dbg_value(i32 %147, !578, !DIExpression(), !584)
  %148 = shl i32 %7, 8, !dbg !742
  %149 = and i32 %148, 4194304, !dbg !742
  %150 = or i32 %147, %149, !dbg !742
    #dbg_value(i32 %150, !578, !DIExpression(), !584)
  %151 = and i32 %7, 240, !dbg !744
  %152 = icmp eq i32 %151, 0, !dbg !746
  %153 = or i32 %150, 33554432, !dbg !747
  %154 = select i1 %152, i32 %150, i32 %153, !dbg !747
    #dbg_value(i32 %154, !578, !DIExpression(), !584)
  %155 = getelementptr inbounds nuw i8, ptr %0, i64 5524, !dbg !748
  %156 = load i32, ptr %155, align 4, !dbg !748
  %157 = icmp sgt i32 %156, 1, !dbg !750
  br i1 %157, label %158, label %163, !dbg !751

158:                                              ; preds = %146
  %159 = tail call i32 @BtlInput_TestSwitch(ptr noundef nonnull %0, i32 noundef %156, i32 noundef %1, i32 noundef %7) #15, !dbg !752
  %160 = icmp eq i32 %159, 0, !dbg !755
  %161 = or i32 %154, 4096
  %162 = select i1 %160, i32 %154, i32 %161, !dbg !756
  br label %163, !dbg !756

163:                                              ; preds = %158, %146
  %164 = phi i32 [ %154, %146 ], [ %162, %158 ], !dbg !584
    #dbg_value(i32 %164, !578, !DIExpression(), !584)
  ret i32 %164, !dbg !757
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlInput_BuildRecord(ptr noundef %0) local_unnamed_addr #7 !dbg !758 {
  %2 = alloca [2 x i8], align 1, !DIAssignID !777
    #dbg_assign(i1 poison, !763, !DIExpression(), !777, ptr %2, !DIExpression(), !778)
  %3 = alloca i32, align 4, !DIAssignID !779
    #dbg_assign(i1 poison, !765, !DIExpression(), !779, ptr %3, !DIExpression(), !778)
    #dbg_value(ptr %0, !762, !DIExpression(), !778)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #16, !dbg !780
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #16, !dbg !781
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 1392, !dbg !782
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !783
    #dbg_value(ptr addrspace(271) %5, !766, !DIExpression(), !778)
    #dbg_assign(i32 0, !765, !DIExpression(), !784, ptr %3, !DIExpression(), !778)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 2360, !dbg !785
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 2368, !dbg !786
  %8 = load i32, ptr %7, align 4, !dbg !787
    #dbg_value(i32 %8, !768, !DIExpression(), !778)
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 2372, !dbg !788
  %10 = load i32, ptr %9, align 4, !dbg !789
    #dbg_value(i32 %10, !769, !DIExpression(), !778)
  store i8 127, ptr %2, align 1, !dbg !790, !DIAssignID !791
    #dbg_assign(i8 127, !763, !DIExpression(DW_OP_LLVM_fragment, 0, 8), !791, ptr %2, !DIExpression(), !778)
  %11 = getelementptr inbounds nuw i8, ptr %2, i64 1, !dbg !792
  store i8 127, ptr %11, align 1, !dbg !793, !DIAssignID !794
    #dbg_assign(i8 127, !763, !DIExpression(DW_OP_LLVM_fragment, 8, 8), !794, ptr %11, !DIExpression(), !778)
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 4728, !dbg !795
  %13 = load i32, ptr %12, align 4, !dbg !795
  %14 = icmp eq i32 %13, 0, !dbg !796
  br i1 %14, label %93, label %15, !dbg !797

15:                                               ; preds = %1
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 4736, !dbg !798
  %17 = load float, ptr %16, align 4, !dbg !799
    #dbg_value(float %17, !771, !DIExpression(), !800)
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 4740, !dbg !801
  %19 = load float, ptr %18, align 4, !dbg !802
    #dbg_value(float %19, !774, !DIExpression(), !800)
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 4732, !dbg !803
  %21 = load i32, ptr %20, align 4, !dbg !804
    #dbg_assign(i32 %21, !765, !DIExpression(), !805, ptr %3, !DIExpression(), !778)
  %22 = load i32, ptr %0, align 4, !dbg !806
  %23 = tail call i32 @Port_ReviveCpuHold(i32 noundef %22) #14, !dbg !809
  %24 = icmp eq i32 %23, 0, !dbg !810
  br i1 %24, label %25, label %53, !dbg !811

25:                                               ; preds = %15
    #dbg_value(float %19, !774, !DIExpression(), !800)
    #dbg_value(float %17, !771, !DIExpression(), !800)
    #dbg_value(float %17, !764, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !778)
    #dbg_value(float %19, !764, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !778)
    #dbg_assign(i32 %21, !765, !DIExpression(DW_OP_constu, 1048576, DW_OP_or, DW_OP_stack_value), !812, ptr %3, !DIExpression(), !778)
  %26 = shl i32 %21, 20, !dbg !813
  %27 = and i32 %26, 1048576, !dbg !813
  %28 = or i32 %21, %27, !dbg !813
  %29 = and i32 %21, 4, !dbg !815
  %30 = icmp eq i32 %29, 0, !dbg !817
  br i1 %30, label %33, label %31, !dbg !818

31:                                               ; preds = %25
  %32 = or i32 %28, 16777216, !dbg !819
  store i32 %32, ptr %3, align 4, !dbg !821, !DIAssignID !822
    #dbg_assign(i32 %32, !765, !DIExpression(), !822, ptr %3, !DIExpression(), !778)
  br label %33, !dbg !823

33:                                               ; preds = %31, %25
  %34 = phi i32 [ %32, %31 ], [ %28, %25 ], !dbg !824
    #dbg_assign(i32 %34, !765, !DIExpression(DW_OP_constu, 33554432, DW_OP_or, DW_OP_stack_value), !826, ptr %3, !DIExpression(), !778)
  %35 = shl i32 %34, 9, !dbg !827
  %36 = and i32 %35, 33554432, !dbg !827
    #dbg_assign(!DIArgList(i32 %34, i32 %36), !765, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_or, DW_OP_constu, 67108864, DW_OP_or, DW_OP_stack_value), !828, ptr %3, !DIExpression(), !778)
  %37 = shl i32 %34, 9, !dbg !829
  %38 = and i32 %37, 67108864, !dbg !829
  %39 = or disjoint i32 %36, %38, !dbg !829
  %40 = or i32 %39, %34, !dbg !829
  %41 = fmul float %17, 5.000000e-01, !dbg !831
  %42 = fadd float %41, 5.000000e-01, !dbg !833
  %43 = fmul float %42, 2.540000e+02, !dbg !834
  %44 = fptosi float %43 to i32, !dbg !835
  %45 = tail call i32 @llvm.smax.i32(i32 %44, i32 0), !dbg !836
  %46 = tail call i32 @llvm.umin.i32(i32 %45, i32 254), !dbg !837
  %47 = fmul float %19, 5.000000e-01, !dbg !838
  %48 = fadd float %47, 5.000000e-01, !dbg !840
  %49 = fmul float %48, 2.540000e+02, !dbg !841
  %50 = fptosi float %49 to i32, !dbg !842
  %51 = tail call i32 @llvm.smax.i32(i32 %50, i32 0), !dbg !843
  %52 = tail call i32 @llvm.umin.i32(i32 %51, i32 254), !dbg !844
  br label %53, !dbg !829

53:                                               ; preds = %33, %15
  %54 = phi i32 [ 127, %15 ], [ %46, %33 ]
  %55 = phi i32 [ 127, %15 ], [ %52, %33 ]
  %56 = phi i32 [ 0, %15 ], [ %40, %33 ], !dbg !845
    #dbg_value(float poison, !27, !DIExpression(), !846)
    #dbg_value(i32 %54, !28, !DIExpression(), !846)
    #dbg_value(i32 %54, !28, !DIExpression(), !846)
    #dbg_value(i32 %54, !28, !DIExpression(), !846)
  %57 = trunc nuw i32 %54 to i8, !dbg !847
  store i8 %57, ptr %2, align 1, !dbg !848, !DIAssignID !849
    #dbg_assign(i8 %57, !763, !DIExpression(DW_OP_LLVM_fragment, 0, 8), !849, ptr %2, !DIExpression(), !778)
    #dbg_value(float poison, !27, !DIExpression(), !850)
    #dbg_value(i32 %55, !28, !DIExpression(), !850)
    #dbg_value(i32 %55, !28, !DIExpression(), !850)
    #dbg_value(i32 %55, !28, !DIExpression(), !850)
  %58 = trunc nuw i32 %55 to i8, !dbg !851
  store i8 %58, ptr %11, align 1, !dbg !852, !DIAssignID !853
    #dbg_assign(i8 %58, !763, !DIExpression(DW_OP_LLVM_fragment, 8, 8), !853, ptr %11, !DIExpression(), !778)
    #dbg_value(ptr %0, !513, !DIExpression(), !854)
    #dbg_value(i32 %56, !514, !DIExpression(), !854)
    #dbg_value(ptr %2, !515, !DIExpression(), !854)
  %59 = and i32 %56, 240, !dbg !856
  %60 = icmp eq i32 %59, 0, !dbg !857
  br i1 %60, label %71, label %61, !dbg !858

61:                                               ; preds = %53
  %62 = and i32 %56, 192, !dbg !859
  %63 = icmp eq i32 %62, 0, !dbg !859
  br i1 %63, label %68, label %64, !dbg !859

64:                                               ; preds = %61
  %65 = shl i32 %56, 24, !dbg !860
  %66 = ashr i32 %65, 31, !dbg !860
  %67 = trunc nsw i32 %66 to i8, !dbg !860
  store i8 %67, ptr %2, align 1, !dbg !859, !DIAssignID !861
    #dbg_assign(i8 %67, !763, !DIExpression(DW_OP_LLVM_fragment, 0, 8), !861, ptr %2, !DIExpression(), !778)
  br label %68, !dbg !859

68:                                               ; preds = %64, %61
    #dbg_assign(i8 -1, !763, !DIExpression(DW_OP_LLVM_fragment, 8, 8), !862, ptr %11, !DIExpression(), !778)
  %69 = and i32 %56, 48, !dbg !863
  %70 = icmp eq i32 %69, 0, !dbg !863
  br i1 %70, label %195, label %89, !dbg !864

71:                                               ; preds = %53
    #dbg_value(i8 %57, !516, !DIExpression(), !865)
    #dbg_value(i8 %58, !519, !DIExpression(), !865)
  %72 = add nsw i32 %54, -127, !dbg !866
  %73 = tail call i32 @llvm.abs.i32(i32 %72, i1 true), !dbg !867
    #dbg_value(i32 %73, !520, !DIExpression(), !865)
  %74 = add nsw i32 %55, -127, !dbg !868
  %75 = tail call i32 @llvm.abs.i32(i32 %74, i1 true), !dbg !869
    #dbg_value(i32 %75, !521, !DIExpression(), !865)
  %76 = icmp samesign ugt i32 %73, 1, !dbg !870
  %77 = icmp samesign ugt i32 %75, 1
  %78 = select i1 %76, i1 true, i1 %77, !dbg !871
  br i1 %78, label %79, label %195, !dbg !871

79:                                               ; preds = %71
  %80 = icmp samesign ult i32 %75, %73, !dbg !872
  br i1 %80, label %81, label %85, !dbg !873

81:                                               ; preds = %79
  %82 = icmp slt i8 %57, 0, !dbg !874
  %83 = select i1 %82, i32 128, i32 64, !dbg !875
  %84 = or disjoint i32 %56, %83, !dbg !875
    #dbg_value(i32 %84, !514, !DIExpression(), !854)
  br label %195, !dbg !876

85:                                               ; preds = %79
  %86 = icmp slt i8 %58, 0, !dbg !877
  %87 = select i1 %86, i32 32, i32 16, !dbg !878
  %88 = or disjoint i32 %56, %87, !dbg !878
    #dbg_value(i32 %88, !514, !DIExpression(), !854)
  br label %195

89:                                               ; preds = %68
  %90 = shl i32 %56, 26, !dbg !879
  %91 = ashr i32 %90, 31, !dbg !879
  %92 = trunc nsw i32 %91 to i8, !dbg !879
  store i8 %92, ptr %11, align 1, !dbg !863
  br label %195, !dbg !863

93:                                               ; preds = %1
    #dbg_value(ptr addrspace(271) %5, !775, !DIExpression(), !880)
  %94 = icmp eq ptr addrspace(271) %5, null, !dbg !881
  br i1 %94, label %142, label %95, !dbg !883

95:                                               ; preds = %93
  %96 = load i32, ptr addrspace(271) %5, align 4, !dbg !884
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 8, !dbg !886
  %98 = addrspacecast ptr addrspace(271) %97 to ptr, !dbg !887
    #dbg_value(i32 %96, !177, !DIExpression(), !888)
    #dbg_value(ptr %98, !178, !DIExpression(), !888)
    #dbg_value(i32 0, !179, !DIExpression(), !888)
    #dbg_value(i32 0, !180, !DIExpression(), !888)
  br label %99, !dbg !890

99:                                               ; preds = %110, %95
  %100 = phi ptr [ %98, %95 ], [ %123, %110 ]
  %101 = phi i32 [ 0, %95 ], [ %124, %110 ]
  %102 = phi i32 [ 0, %95 ], [ %122, %110 ]
    #dbg_value(ptr %100, !178, !DIExpression(), !888)
    #dbg_value(i32 %101, !180, !DIExpression(), !888)
    #dbg_value(i32 %102, !179, !DIExpression(), !888)
  %103 = shl nuw nsw i32 1, %101, !dbg !891
    #dbg_value(!DIArgList(i32 1, i32 %101), !181, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_stack_value), !892)
  %104 = load i32, ptr %100, align 4, !dbg !893
  %105 = and i32 %104, %96, !dbg !893
  %106 = icmp eq i32 %105, 0, !dbg !894
  %107 = select i1 %106, i32 0, i32 %103, !dbg !894
  %108 = or i32 %107, %102, !dbg !893
    #dbg_value(!DIArgList(i32 %107, i32 %102), !179, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_or, DW_OP_stack_value), !888)
    #dbg_value(ptr %100, !178, !DIExpression(DW_OP_plus_uconst, 4, DW_OP_stack_value), !888)
    #dbg_value(i32 %101, !180, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !888)
  %109 = icmp eq i32 %101, 30, !dbg !895
  br i1 %109, label %125, label %110, !dbg !896, !llvm.loop !897

110:                                              ; preds = %99
    #dbg_value(i32 %101, !180, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !888)
  %111 = getelementptr inbounds nuw i8, ptr %100, i64 4, !dbg !900
    #dbg_value(ptr %111, !178, !DIExpression(), !888)
    #dbg_value(ptr %111, !178, !DIExpression(), !888)
    #dbg_value(i32 %101, !180, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !888)
    #dbg_value(!DIArgList(i32 %107, i32 %102), !179, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_or, DW_OP_stack_value), !888)
  %112 = shl nuw nsw i32 2, %101, !dbg !901
    #dbg_value(i32 %112, !181, !DIExpression(), !892)
  %113 = and i32 %112, 32768, !dbg !902
  %114 = icmp eq i32 %113, 0, !dbg !903
  %115 = load i32, ptr %111, align 4, !dbg !893
  %116 = and i32 %115, %96, !dbg !893
  %117 = icmp eq i32 %116, %115, !dbg !904
  %118 = select i1 %117, i32 %112, i32 0, !dbg !904
  %119 = icmp eq i32 %116, 0, !dbg !904
  %120 = select i1 %119, i32 0, i32 %112, !dbg !904
  %121 = select i1 %114, i32 %120, i32 %118, !dbg !904
  %122 = or i32 %121, %108, !dbg !893
    #dbg_value(i32 %122, !179, !DIExpression(), !888)
  %123 = getelementptr inbounds nuw i8, ptr %100, i64 8, !dbg !905
    #dbg_value(ptr %123, !178, !DIExpression(), !888)
  %124 = add nuw nsw i32 %101, 2, !dbg !906
    #dbg_value(i32 %124, !180, !DIExpression(), !888)
  br label %99, !dbg !907

125:                                              ; preds = %99
    #dbg_assign(!DIArgList(i32 %107, i32 %102), !765, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_or, DW_OP_stack_value), !908, ptr %3, !DIExpression(), !778)
  %126 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 4, !dbg !909
  %127 = load i8, ptr addrspace(271) %126, align 4, !dbg !910
  store i8 %127, ptr %2, align 1, !dbg !911, !DIAssignID !912
    #dbg_assign(i8 %127, !763, !DIExpression(DW_OP_LLVM_fragment, 0, 8), !912, ptr %2, !DIExpression(), !778)
  %128 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 5, !dbg !913
  %129 = load i8, ptr addrspace(271) %128, align 1, !dbg !914
  store i8 %129, ptr %11, align 1, !dbg !915, !DIAssignID !916
    #dbg_assign(i8 %129, !763, !DIExpression(DW_OP_LLVM_fragment, 8, 8), !916, ptr %11, !DIExpression(), !778)
    #dbg_value(ptr %0, !513, !DIExpression(), !917)
    #dbg_value(!DIArgList(i32 %107, i32 %102), !514, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_or, DW_OP_stack_value), !917)
    #dbg_value(ptr %2, !515, !DIExpression(), !917)
  %130 = and i32 %102, 240, !dbg !919
  %131 = icmp eq i32 %130, 0, !dbg !920
  br i1 %131, label %142, label %132, !dbg !921

132:                                              ; preds = %125
  %133 = and i32 %102, 192, !dbg !922
  %134 = icmp eq i32 %133, 0, !dbg !922
  br i1 %134, label %139, label %135, !dbg !922

135:                                              ; preds = %132
  %136 = shl i32 %102, 24, !dbg !923
  %137 = ashr i32 %136, 31, !dbg !923
  %138 = trunc nsw i32 %137 to i8, !dbg !923
  store i8 %138, ptr %2, align 1, !dbg !922, !DIAssignID !924
    #dbg_assign(i8 %138, !763, !DIExpression(DW_OP_LLVM_fragment, 0, 8), !924, ptr %2, !DIExpression(), !778)
  br label %139, !dbg !922

139:                                              ; preds = %135, %132
    #dbg_assign(i8 -1, !763, !DIExpression(DW_OP_LLVM_fragment, 8, 8), !925, ptr %11, !DIExpression(), !778)
  %140 = and i32 %102, 48, !dbg !926
  %141 = icmp eq i32 %140, 0, !dbg !926
  br i1 %141, label %169, label %165, !dbg !927

142:                                              ; preds = %93, %125
  %143 = phi i32 [ %108, %125 ], [ 0, %93 ]
  %144 = phi i8 [ %127, %125 ], [ 127, %93 ]
  %145 = phi i8 [ %129, %125 ], [ 127, %93 ]
    #dbg_value(i8 %144, !516, !DIExpression(), !928)
    #dbg_value(i8 %145, !519, !DIExpression(), !928)
  %146 = zext i8 %144 to i32, !dbg !929
  %147 = add nsw i32 %146, -127, !dbg !930
  %148 = tail call i32 @llvm.abs.i32(i32 %147, i1 true), !dbg !931
    #dbg_value(i32 %148, !520, !DIExpression(), !928)
  %149 = zext i8 %145 to i32, !dbg !932
  %150 = add nsw i32 %149, -127, !dbg !933
  %151 = tail call i32 @llvm.abs.i32(i32 %150, i1 true), !dbg !934
    #dbg_value(i32 %151, !521, !DIExpression(), !928)
  %152 = icmp samesign ugt i32 %148, 1, !dbg !935
  %153 = icmp samesign ugt i32 %151, 1
  %154 = select i1 %152, i1 true, i1 %153, !dbg !936
  br i1 %154, label %155, label %169, !dbg !936

155:                                              ; preds = %142
  %156 = icmp samesign ult i32 %151, %148, !dbg !937
  br i1 %156, label %157, label %161, !dbg !938

157:                                              ; preds = %155
  %158 = icmp slt i8 %144, 0, !dbg !939
  %159 = select i1 %158, i32 128, i32 64, !dbg !940
  %160 = or disjoint i32 %159, %143, !dbg !940
    #dbg_value(i32 %160, !514, !DIExpression(), !917)
  br label %169, !dbg !941

161:                                              ; preds = %155
  %162 = icmp slt i8 %145, 0, !dbg !942
  %163 = select i1 %162, i32 32, i32 16, !dbg !943
  %164 = or disjoint i32 %163, %143, !dbg !943
    #dbg_value(i32 %164, !514, !DIExpression(), !917)
  br label %169

165:                                              ; preds = %139
  %166 = shl i32 %102, 26, !dbg !944
  %167 = ashr i32 %166, 31, !dbg !944
  %168 = trunc nsw i32 %167 to i8, !dbg !944
  store i8 %168, ptr %11, align 1, !dbg !926
  br label %169, !dbg !926

169:                                              ; preds = %165, %139, %142, %157, %161
  %170 = phi i32 [ %164, %161 ], [ %143, %142 ], [ %160, %157 ], [ %108, %139 ], [ %108, %165 ]
    #dbg_value(i32 %170, !514, !DIExpression(), !917)
    #dbg_assign(i32 %170, !765, !DIExpression(), !945, ptr %3, !DIExpression(), !778)
  %171 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 132, !dbg !946
  %172 = load i32, ptr addrspace(271) %171, align 4, !dbg !946
    #dbg_value(ptr %0, !418, !DIExpression(), !947)
    #dbg_value(i32 %170, !419, !DIExpression(), !947)
    #dbg_value(i32 %8, !420, !DIExpression(), !947)
    #dbg_value(i32 %172, !421, !DIExpression(), !947)
    #dbg_value(ptr addrspace(271) %5, !422, !DIExpression(), !947)
  %173 = xor i32 %8, -1, !dbg !949
  %174 = and i32 %170, %173, !dbg !950
    #dbg_value(i32 %174, !423, !DIExpression(), !947)
  %175 = icmp ult i32 %172, 2, !dbg !951
  br i1 %175, label %176, label %195, !dbg !951

176:                                              ; preds = %169
  %177 = and i32 %174, 2048, !dbg !952
  %178 = icmp eq i32 %177, 0, !dbg !953
  br i1 %178, label %185, label %179, !dbg !954

179:                                              ; preds = %176
  %180 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 279, !dbg !955
  %181 = load i8, ptr addrspace(271) %180, align 1, !dbg !955
  %182 = icmp slt i8 %181, 7, !dbg !956
  %183 = or i32 %170, 2097152
  %184 = select i1 %182, i32 %183, i32 %170, !dbg !957
  br label %185, !dbg !957

185:                                              ; preds = %179, %176
  %186 = phi i32 [ %170, %176 ], [ %184, %179 ]
    #dbg_value(i32 %186, !419, !DIExpression(), !947)
  %187 = and i32 %174, 4096, !dbg !958
  %188 = icmp eq i32 %187, 0, !dbg !959
  br i1 %188, label %195, label %189, !dbg !960

189:                                              ; preds = %185
  %190 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 280, !dbg !961
  %191 = load i8, ptr addrspace(271) %190, align 4, !dbg !961
  %192 = icmp slt i8 %191, 7, !dbg !962
  %193 = or i32 %186, 4194304
  %194 = select i1 %192, i32 %193, i32 %186, !dbg !963
  br label %195, !dbg !963

195:                                              ; preds = %189, %185, %169, %85, %81, %71, %68, %89
  %196 = phi i32 [ %56, %89 ], [ %88, %85 ], [ %56, %71 ], [ %84, %81 ], [ %56, %68 ], [ %170, %169 ], [ %186, %185 ], [ %194, %189 ]
  store i32 %196, ptr %3, align 4, !dbg !964, !DIAssignID !965
  %197 = tail call i32 @BtlInput_BuildCommands(ptr noundef nonnull %0, i32 noundef %196, i32 noundef %8) #15, !dbg !964
    #dbg_value(i32 %197, !767, !DIExpression(), !778)
    #dbg_value(i32 0, !770, !DIExpression(), !778)
  %198 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 2) #14, !dbg !966
  %199 = icmp eq i32 %198, 0, !dbg !968
  br i1 %199, label %200, label %203, !dbg !969

200:                                              ; preds = %195
  %201 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 3) #14, !dbg !970
  %202 = icmp eq i32 %201, 0, !dbg !971
  br i1 %202, label %216, label %203, !dbg !972

203:                                              ; preds = %200, %195
  %204 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 310) #14, !dbg !973
  %205 = icmp eq i32 %204, 0, !dbg !976
  br i1 %205, label %206, label %216, !dbg !977

206:                                              ; preds = %203
  %207 = tail call i32 @BtlChars_IsTimeStopped() #14, !dbg !978
  %208 = icmp eq i32 %207, 0, !dbg !980
    #dbg_value(i32 poison, !770, !DIExpression(), !778)
  br i1 %208, label %209, label %216, !dbg !981

209:                                              ; preds = %206
  %210 = tail call i32 @BattleReplay_IsActive() #14, !dbg !983
  %211 = icmp eq i32 %210, 0, !dbg !986
  br i1 %211, label %215, label %212, !dbg !987

212:                                              ; preds = %209
  call void @BtlReplay_Play(ptr noundef nonnull %0, ptr noundef nonnull %3, ptr noundef nonnull %2) #14, !dbg !988
  %213 = load i32, ptr %3, align 4, !dbg !990
  %214 = call i32 @BtlInput_BuildCommands(ptr noundef nonnull %0, i32 noundef %213, i32 noundef %8) #15, !dbg !991
    #dbg_value(i32 %214, !767, !DIExpression(), !778)
  br label %217, !dbg !992

215:                                              ; preds = %209
  call void @BtlReplay_Record(ptr noundef nonnull %0, i32 noundef %196, i32 noundef %197, ptr noundef nonnull %2) #14, !dbg !993
  br label %217

216:                                              ; preds = %203, %200, %206
  store i32 0, ptr %3, align 4, !dbg !995, !DIAssignID !997
    #dbg_assign(i32 0, !765, !DIExpression(), !997, ptr %3, !DIExpression(), !778)
  store i8 127, ptr %2, align 1, !dbg !998, !DIAssignID !999
    #dbg_assign(i8 127, !763, !DIExpression(DW_OP_LLVM_fragment, 0, 8), !999, ptr %2, !DIExpression(), !778)
  store i8 127, ptr %11, align 1, !dbg !1000, !DIAssignID !1001
    #dbg_assign(i8 127, !763, !DIExpression(DW_OP_LLVM_fragment, 8, 8), !1001, ptr %11, !DIExpression(), !778)
    #dbg_value(i32 0, !767, !DIExpression(), !778)
  br label %217

217:                                              ; preds = %212, %215, %216
  %218 = phi i32 [ %214, %212 ], [ %197, %215 ], [ 0, %216 ], !dbg !778
    #dbg_value(i32 %218, !767, !DIExpression(), !778)
  store i8 79, ptr %6, align 4, !dbg !1002
  %219 = getelementptr inbounds nuw i8, ptr %0, i64 2361, !dbg !1003
  store i8 80, ptr %219, align 1, !dbg !1004
  %220 = getelementptr inbounds nuw i8, ptr %0, i64 2362, !dbg !1005
  store i8 82, ptr %220, align 2, !dbg !1006
  %221 = getelementptr inbounds nuw i8, ptr %0, i64 2363, !dbg !1007
  store i8 84, ptr %221, align 1, !dbg !1008
  %222 = load i32, ptr %0, align 4, !dbg !1009
  %223 = trunc i32 %222 to i8, !dbg !1010
  %224 = getelementptr inbounds nuw i8, ptr %0, i64 2364, !dbg !1011
  store i8 %223, ptr %224, align 4, !dbg !1012
  %225 = load i32, ptr %3, align 4, !dbg !1013
  store i32 %225, ptr %7, align 4, !dbg !1014
  %226 = load i8, ptr %2, align 1, !dbg !1015
  %227 = getelementptr inbounds nuw i8, ptr %0, i64 2366, !dbg !1016
  store i8 %226, ptr %227, align 2, !dbg !1017
  %228 = load i8, ptr %11, align 1, !dbg !1018
  %229 = getelementptr inbounds nuw i8, ptr %0, i64 2367, !dbg !1019
  store i8 %228, ptr %229, align 1, !dbg !1020
  store i32 %218, ptr %9, align 4, !dbg !1021
  %230 = getelementptr inbounds nuw i8, ptr %0, i64 2365, !dbg !1022
  store i8 0, ptr %230, align 1, !dbg !1023
  %231 = call i32 @BtlChars_IsTimeStopped() #14, !dbg !1024
  %232 = icmp eq i32 %231, 0, !dbg !1026
  br i1 %232, label %233, label %352, !dbg !1027

233:                                              ; preds = %217
  %234 = getelementptr inbounds nuw i8, ptr %0, i64 1532, !dbg !1028
  %235 = load i32, ptr %3, align 4, !dbg !1030
  %236 = xor i32 %8, -1, !dbg !1031
  %237 = and i32 %235, %236, !dbg !1032
  %238 = xor i32 %235, -1, !dbg !1033
  %239 = and i32 %8, %238, !dbg !1034
    #dbg_value(ptr %234, !231, !DIExpression(), !1035)
    #dbg_value(i32 %235, !232, !DIExpression(), !1035)
    #dbg_value(i32 %237, !233, !DIExpression(), !1035)
    #dbg_value(i32 %239, !234, !DIExpression(), !1035)
  %240 = getelementptr inbounds nuw i8, ptr %0, i64 1660, !dbg !1037
  %241 = getelementptr inbounds nuw i8, ptr %0, i64 1596, !dbg !1038
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(32) %240, ptr noundef nonnull align 1 dereferenceable(32) %241, i64 32, i1 false), !dbg !1039
    #dbg_value(i32 0, !235, !DIExpression(), !1035)
  %242 = getelementptr inbounds nuw i8, ptr %0, i64 1628
  %243 = getelementptr inbounds nuw i8, ptr %0, i64 1564
  br label %244, !dbg !1040

244:                                              ; preds = %290, %233
  %245 = phi i64 [ 0, %233 ], [ %291, %290 ]
    #dbg_value(i64 %245, !235, !DIExpression(), !1035)
  %246 = trunc nuw nsw i64 %245 to i32, !dbg !1041
  %247 = shl nuw i32 1, %246, !dbg !1041
    #dbg_value(i32 %247, !236, !DIExpression(), !1042)
  %248 = and i32 %247, %235, !dbg !1043
  %249 = getelementptr inbounds nuw i8, ptr %234, i64 %245, !dbg !1044
    #dbg_value(i32 %248, !210, !DIExpression(), !1045)
    #dbg_value(ptr %249, !211, !DIExpression(), !1045)
  %250 = icmp eq i32 %248, 0, !dbg !1047
  br i1 %250, label %259, label %251, !dbg !1048

251:                                              ; preds = %244
  %252 = load i8, ptr %249, align 1, !dbg !1049
  %253 = icmp slt i8 %252, 100, !dbg !1050
  br i1 %253, label %256, label %254, !dbg !1051

254:                                              ; preds = %251
  %255 = getelementptr inbounds nuw i8, ptr %243, i64 %245, !dbg !1052
    #dbg_value(i1 %250, !210, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1053)
    #dbg_value(ptr %255, !211, !DIExpression(), !1053)
  br label %265, !dbg !1055

256:                                              ; preds = %251
  %257 = add nsw i8 %252, 1, !dbg !1056
  store i8 %257, ptr %249, align 1, !dbg !1057
  %258 = getelementptr inbounds nuw i8, ptr %243, i64 %245, !dbg !1052
    #dbg_value(i1 %250, !210, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1053)
    #dbg_value(ptr %258, !211, !DIExpression(), !1053)
  br label %265, !dbg !1058

259:                                              ; preds = %244
  store i8 0, ptr %249, align 1, !dbg !1057
  %260 = getelementptr inbounds nuw i8, ptr %243, i64 %245, !dbg !1052
    #dbg_value(i1 %250, !210, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1053)
    #dbg_value(ptr %260, !211, !DIExpression(), !1053)
  %261 = load i8, ptr %260, align 1, !dbg !1059
  %262 = icmp slt i8 %261, 100, !dbg !1060
  br i1 %262, label %263, label %268, !dbg !1061

263:                                              ; preds = %259
  %264 = add nsw i8 %261, 1, !dbg !1062
  br label %265, !dbg !1063

265:                                              ; preds = %263, %256, %254
  %266 = phi ptr [ %260, %263 ], [ %258, %256 ], [ %255, %254 ]
  %267 = phi i8 [ %264, %263 ], [ 0, %256 ], [ 0, %254 ]
  store i8 %267, ptr %266, align 1, !dbg !1064
  br label %268, !dbg !1065

268:                                              ; preds = %265, %259
  %269 = getelementptr inbounds nuw i8, ptr %241, i64 %245, !dbg !1066
    #dbg_value(!DIArgList(i32 %237, i64 %245), !210, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_constu, 18446744073709551615, DW_OP_xor, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !1067)
    #dbg_value(ptr %269, !211, !DIExpression(), !1067)
  %270 = and i32 %237, %247, !dbg !1069
  %271 = icmp eq i32 %270, 0, !dbg !1069
  br i1 %271, label %272, label %277, !dbg !1070

272:                                              ; preds = %268
  %273 = load i8, ptr %269, align 1, !dbg !1071
  %274 = icmp slt i8 %273, 100, !dbg !1072
  br i1 %274, label %275, label %279, !dbg !1073

275:                                              ; preds = %272
  %276 = add nsw i8 %273, 1, !dbg !1074
  br label %277, !dbg !1075

277:                                              ; preds = %275, %268
  %278 = phi i8 [ %276, %275 ], [ 0, %268 ]
  store i8 %278, ptr %269, align 1, !dbg !1076
  br label %279, !dbg !1077

279:                                              ; preds = %277, %272
  %280 = getelementptr inbounds nuw i8, ptr %242, i64 %245, !dbg !1078
    #dbg_value(!DIArgList(i32 %239, i64 %245), !210, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_constu, 18446744073709551615, DW_OP_xor, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !1079)
    #dbg_value(ptr %280, !211, !DIExpression(), !1079)
  %281 = and i32 %239, %247, !dbg !1081
  %282 = icmp eq i32 %281, 0, !dbg !1081
  br i1 %282, label %283, label %288, !dbg !1082

283:                                              ; preds = %279
  %284 = load i8, ptr %280, align 1, !dbg !1083
  %285 = icmp slt i8 %284, 100, !dbg !1084
  br i1 %285, label %286, label %290, !dbg !1085

286:                                              ; preds = %283
  %287 = add nsw i8 %284, 1, !dbg !1086
  br label %288, !dbg !1087

288:                                              ; preds = %286, %279
  %289 = phi i8 [ %287, %286 ], [ 0, %279 ]
  store i8 %289, ptr %280, align 1, !dbg !1088
  br label %290, !dbg !1089

290:                                              ; preds = %288, %283
  %291 = add nuw nsw i64 %245, 1, !dbg !1090
    #dbg_value(i64 %291, !235, !DIExpression(), !1035)
  %292 = icmp eq i64 %291, 32, !dbg !1091
  br i1 %292, label %293, label %244, !dbg !1092, !llvm.loop !1093

293:                                              ; preds = %290
  %294 = getelementptr inbounds nuw i8, ptr %0, i64 1692, !dbg !1096
  %295 = xor i32 %10, -1, !dbg !1097
  %296 = and i32 %218, %295, !dbg !1098
  %297 = xor i32 %218, -1, !dbg !1099
  %298 = and i32 %10, %297, !dbg !1100
    #dbg_value(ptr %294, !231, !DIExpression(), !1101)
    #dbg_value(i32 %218, !232, !DIExpression(), !1101)
    #dbg_value(i32 %296, !233, !DIExpression(), !1101)
    #dbg_value(i32 %298, !234, !DIExpression(), !1101)
  %299 = getelementptr inbounds nuw i8, ptr %0, i64 1820, !dbg !1103
  %300 = getelementptr inbounds nuw i8, ptr %0, i64 1756, !dbg !1104
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(32) %299, ptr noundef nonnull align 1 dereferenceable(32) %300, i64 32, i1 false), !dbg !1105
    #dbg_value(i32 0, !235, !DIExpression(), !1101)
  %301 = getelementptr inbounds nuw i8, ptr %0, i64 1788
  %302 = getelementptr inbounds nuw i8, ptr %0, i64 1724
  br label %303, !dbg !1106

303:                                              ; preds = %349, %293
  %304 = phi i64 [ 0, %293 ], [ %350, %349 ]
    #dbg_value(i64 %304, !235, !DIExpression(), !1101)
  %305 = trunc nuw nsw i64 %304 to i32, !dbg !1107
  %306 = shl nuw i32 1, %305, !dbg !1107
    #dbg_value(i32 %306, !236, !DIExpression(), !1108)
  %307 = and i32 %306, %218, !dbg !1109
  %308 = getelementptr inbounds nuw i8, ptr %294, i64 %304, !dbg !1110
    #dbg_value(i32 %307, !210, !DIExpression(), !1111)
    #dbg_value(ptr %308, !211, !DIExpression(), !1111)
  %309 = icmp eq i32 %307, 0, !dbg !1113
  br i1 %309, label %318, label %310, !dbg !1114

310:                                              ; preds = %303
  %311 = load i8, ptr %308, align 1, !dbg !1115
  %312 = icmp slt i8 %311, 100, !dbg !1116
  br i1 %312, label %315, label %313, !dbg !1117

313:                                              ; preds = %310
  %314 = getelementptr inbounds nuw i8, ptr %302, i64 %304, !dbg !1118
    #dbg_value(i1 %309, !210, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1119)
    #dbg_value(ptr %314, !211, !DIExpression(), !1119)
  br label %324, !dbg !1121

315:                                              ; preds = %310
  %316 = add nsw i8 %311, 1, !dbg !1122
  store i8 %316, ptr %308, align 1, !dbg !1123
  %317 = getelementptr inbounds nuw i8, ptr %302, i64 %304, !dbg !1118
    #dbg_value(i1 %309, !210, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1119)
    #dbg_value(ptr %317, !211, !DIExpression(), !1119)
  br label %324, !dbg !1124

318:                                              ; preds = %303
  store i8 0, ptr %308, align 1, !dbg !1123
  %319 = getelementptr inbounds nuw i8, ptr %302, i64 %304, !dbg !1118
    #dbg_value(i1 %309, !210, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1119)
    #dbg_value(ptr %319, !211, !DIExpression(), !1119)
  %320 = load i8, ptr %319, align 1, !dbg !1125
  %321 = icmp slt i8 %320, 100, !dbg !1126
  br i1 %321, label %322, label %327, !dbg !1127

322:                                              ; preds = %318
  %323 = add nsw i8 %320, 1, !dbg !1128
  br label %324, !dbg !1129

324:                                              ; preds = %322, %315, %313
  %325 = phi ptr [ %319, %322 ], [ %317, %315 ], [ %314, %313 ]
  %326 = phi i8 [ %323, %322 ], [ 0, %315 ], [ 0, %313 ]
  store i8 %326, ptr %325, align 1, !dbg !1130
  br label %327, !dbg !1131

327:                                              ; preds = %324, %318
  %328 = getelementptr inbounds nuw i8, ptr %300, i64 %304, !dbg !1132
    #dbg_value(!DIArgList(i32 %296, i64 %304), !210, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_constu, 18446744073709551615, DW_OP_xor, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !1133)
    #dbg_value(ptr %328, !211, !DIExpression(), !1133)
  %329 = and i32 %296, %306, !dbg !1135
  %330 = icmp eq i32 %329, 0, !dbg !1135
  br i1 %330, label %331, label %336, !dbg !1136

331:                                              ; preds = %327
  %332 = load i8, ptr %328, align 1, !dbg !1137
  %333 = icmp slt i8 %332, 100, !dbg !1138
  br i1 %333, label %334, label %338, !dbg !1139

334:                                              ; preds = %331
  %335 = add nsw i8 %332, 1, !dbg !1140
  br label %336, !dbg !1141

336:                                              ; preds = %334, %327
  %337 = phi i8 [ %335, %334 ], [ 0, %327 ]
  store i8 %337, ptr %328, align 1, !dbg !1142
  br label %338, !dbg !1143

338:                                              ; preds = %336, %331
  %339 = getelementptr inbounds nuw i8, ptr %301, i64 %304, !dbg !1144
    #dbg_value(!DIArgList(i32 %298, i64 %304), !210, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_constu, 18446744073709551615, DW_OP_xor, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !1145)
    #dbg_value(ptr %339, !211, !DIExpression(), !1145)
  %340 = and i32 %298, %306, !dbg !1147
  %341 = icmp eq i32 %340, 0, !dbg !1147
  br i1 %341, label %342, label %347, !dbg !1148

342:                                              ; preds = %338
  %343 = load i8, ptr %339, align 1, !dbg !1149
  %344 = icmp slt i8 %343, 100, !dbg !1150
  br i1 %344, label %345, label %349, !dbg !1151

345:                                              ; preds = %342
  %346 = add nsw i8 %343, 1, !dbg !1152
  br label %347, !dbg !1153

347:                                              ; preds = %345, %338
  %348 = phi i8 [ %346, %345 ], [ 0, %338 ]
  store i8 %348, ptr %339, align 1, !dbg !1154
  br label %349, !dbg !1155

349:                                              ; preds = %347, %342
  %350 = add nuw nsw i64 %304, 1, !dbg !1156
    #dbg_value(i64 %350, !235, !DIExpression(), !1101)
  %351 = icmp eq i64 %350, 32, !dbg !1157
  br i1 %351, label %352, label %303, !dbg !1158, !llvm.loop !1159

352:                                              ; preds = %349, %217
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #16, !dbg !1162
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #16, !dbg !1162
  ret void, !dbg !1163
}

; Function Attrs: noimplicitfloat
declare !dbg !1164 dso_local i32 @Port_ReviveCpuHold(i32 noundef) local_unnamed_addr #8

; Function Attrs: noimplicitfloat
declare !dbg !1167 dso_local i32 @BtlChars_IsTimeStopped() local_unnamed_addr #8

; Function Attrs: noimplicitfloat
declare !dbg !1170 dso_local i32 @BattleReplay_IsActive() local_unnamed_addr #8

; Function Attrs: noimplicitfloat
declare !dbg !1171 dso_local void @BtlReplay_Play(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #8

; Function Attrs: noimplicitfloat
declare !dbg !1174 dso_local void @BtlReplay_Record(ptr noundef, i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #8

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlInput_Fetch(ptr noundef %0, ptr noundef writeonly captures(address_is_null) %1, ptr noundef writeonly captures(address_is_null) %2, ptr noundef captures(none) initializes((0, 2)) %3) local_unnamed_addr #7 !dbg !1175 {
    #dbg_value(ptr %0, !1177, !DIExpression(), !1185)
    #dbg_value(ptr %1, !1178, !DIExpression(), !1185)
    #dbg_value(ptr %2, !1179, !DIExpression(), !1185)
    #dbg_value(ptr %3, !1180, !DIExpression(), !1185)
    #dbg_value(i32 0, !1183, !DIExpression(), !1185)
    #dbg_value(i32 0, !1184, !DIExpression(), !1185)
  store i8 127, ptr %3, align 1, !dbg !1186
  %5 = getelementptr inbounds nuw i8, ptr %3, i64 1, !dbg !1187
  store i8 127, ptr %5, align 1, !dbg !1188
    #dbg_value(i32 0, !1181, !DIExpression(), !1185)
    #dbg_value(i32 0, !1182, !DIExpression(), !1185)
  %6 = load i32, ptr %0, align 4, !dbg !1189
  %7 = tail call i32 @Port_ReviveProtected(i32 noundef %6) #14, !dbg !1192
  %8 = icmp eq i32 %7, 0, !dbg !1193
  br i1 %8, label %9, label %13, !dbg !1194

9:                                                ; preds = %4
  %10 = load i32, ptr %0, align 4, !dbg !1195
  %11 = tail call i32 @Port_AssistHolding(i32 noundef %10) #14, !dbg !1196
  %12 = icmp eq i32 %11, 0, !dbg !1197
  br i1 %12, label %57, label %13, !dbg !1198

13:                                               ; preds = %9, %4
    #dbg_value(ptr %0, !305, !DIExpression(), !1199)
    #dbg_value(i32 0, !306, !DIExpression(), !1199)
    #dbg_value(i32 0, !307, !DIExpression(), !1199)
    #dbg_value(ptr %3, !308, !DIExpression(), !1199)
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 1392, !dbg !1202
  %15 = addrspacecast ptr %14 to ptr addrspace(271), !dbg !1203
    #dbg_value(ptr addrspace(271) %15, !309, !DIExpression(), !1199)
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 928, !dbg !1204
  %17 = load i32, ptr addrspace(271) %16, align 4, !dbg !1204
  %18 = add nsw i32 %17, 1, !dbg !1205
  %19 = srem i32 %18, 8, !dbg !1206
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 932, !dbg !1207
  %21 = load i32, ptr addrspace(271) %20, align 4, !dbg !1207
  %22 = icmp eq i32 %19, %21, !dbg !1208
  br i1 %22, label %41, label %23, !dbg !1209

23:                                               ; preds = %13
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 848, !dbg !1210
  %25 = getelementptr inbounds i32, ptr addrspace(271) %24, i32 %17, !dbg !1211
  store i32 0, ptr addrspace(271) %25, align 4, !dbg !1212
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 880, !dbg !1213
  %27 = load i32, ptr addrspace(271) %16, align 4, !dbg !1214
  %28 = getelementptr inbounds i32, ptr addrspace(271) %26, i32 %27, !dbg !1215
  store i32 0, ptr addrspace(271) %28, align 4, !dbg !1216
  %29 = load i8, ptr %3, align 1, !dbg !1217
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 912, !dbg !1218
  %31 = load i32, ptr addrspace(271) %16, align 4, !dbg !1219
  %32 = getelementptr inbounds [2 x i8], ptr addrspace(271) %30, i32 %31, !dbg !1220
  store i8 %29, ptr addrspace(271) %32, align 2, !dbg !1221
  %33 = load i8, ptr %5, align 1, !dbg !1222
  %34 = load i32, ptr addrspace(271) %16, align 4, !dbg !1223
  %35 = getelementptr inbounds [2 x i8], ptr addrspace(271) %30, i32 %34, !dbg !1224
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 1, !dbg !1224
  store i8 %33, ptr addrspace(271) %36, align 1, !dbg !1225
  %37 = load i32, ptr addrspace(271) %16, align 4, !dbg !1226
  %38 = add nsw i32 %37, 1, !dbg !1227
  %39 = srem i32 %38, 8, !dbg !1228
  store i32 %39, ptr addrspace(271) %16, align 4, !dbg !1229
  %40 = load i32, ptr addrspace(271) %20, align 4, !dbg !1230
  br label %41, !dbg !1232

41:                                               ; preds = %13, %23
  %42 = phi i32 [ %19, %13 ], [ %40, %23 ], !dbg !1230
  %43 = phi i32 [ %17, %13 ], [ %39, %23 ], !dbg !1233
    #dbg_value(ptr %0, !349, !DIExpression(), !1234)
    #dbg_value(ptr poison, !350, !DIExpression(), !1234)
    #dbg_value(ptr poison, !351, !DIExpression(), !1234)
    #dbg_value(ptr %3, !352, !DIExpression(), !1234)
    #dbg_value(ptr addrspace(271) %15, !353, !DIExpression(), !1234)
  %44 = icmp eq i32 %43, %42, !dbg !1235
  br i1 %44, label %56, label %45, !dbg !1236

45:                                               ; preds = %41
    #dbg_value(i32 poison, !354, !DIExpression(), !1234)
    #dbg_value(i32 poison, !355, !DIExpression(), !1234)
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 912, !dbg !1237
  %47 = getelementptr inbounds [2 x i8], ptr addrspace(271) %46, i32 %42, !dbg !1238
  %48 = load i8, ptr addrspace(271) %47, align 2, !dbg !1239
  store i8 %48, ptr %3, align 1, !dbg !1240
  %49 = load i32, ptr addrspace(271) %20, align 4, !dbg !1241
  %50 = getelementptr inbounds [2 x i8], ptr addrspace(271) %46, i32 %49, !dbg !1242
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 1, !dbg !1242
  %52 = load i8, ptr addrspace(271) %51, align 1, !dbg !1243
  store i8 %52, ptr %5, align 1, !dbg !1244
    #dbg_value(i32 poison, !1181, !DIExpression(), !1185)
    #dbg_value(i32 poison, !1182, !DIExpression(), !1185)
  %53 = load i32, ptr addrspace(271) %20, align 4, !dbg !1245
  %54 = add nsw i32 %53, 1, !dbg !1246
  %55 = srem i32 %54, 8, !dbg !1247
  store i32 %55, ptr addrspace(271) %20, align 4, !dbg !1248
  br label %56, !dbg !1249

56:                                               ; preds = %41, %45
  store i32 0, ptr %2, align 4, !dbg !1250
  store i32 0, ptr %1, align 4, !dbg !1251
  store i8 127, ptr %5, align 1, !dbg !1252
  store i8 127, ptr %3, align 1, !dbg !1253
  br label %180, !dbg !1254

57:                                               ; preds = %9
    #dbg_value(ptr %0, !305, !DIExpression(), !1255)
    #dbg_value(i32 poison, !306, !DIExpression(), !1255)
    #dbg_value(i32 poison, !307, !DIExpression(), !1255)
    #dbg_value(ptr %0, !308, !DIExpression(DW_OP_plus_uconst, 2366, DW_OP_stack_value), !1255)
  %58 = getelementptr inbounds nuw i8, ptr %0, i64 1392, !dbg !1257
  %59 = addrspacecast ptr %58 to ptr addrspace(271), !dbg !1258
    #dbg_value(ptr addrspace(271) %59, !309, !DIExpression(), !1255)
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 928, !dbg !1259
  %61 = load i32, ptr addrspace(271) %60, align 4, !dbg !1259
  %62 = add nsw i32 %61, 1, !dbg !1260
  %63 = srem i32 %62, 8, !dbg !1261
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 932, !dbg !1262
  %65 = load i32, ptr addrspace(271) %64, align 4, !dbg !1262
  %66 = icmp eq i32 %63, %65, !dbg !1263
  br i1 %66, label %91, label %67, !dbg !1264

67:                                               ; preds = %57
  %68 = getelementptr inbounds nuw i8, ptr %0, i64 2366, !dbg !1265
    #dbg_value(ptr %68, !308, !DIExpression(), !1255)
  %69 = getelementptr inbounds nuw i8, ptr %0, i64 2372, !dbg !1266
  %70 = load i32, ptr %69, align 4, !dbg !1266
    #dbg_value(i32 %70, !307, !DIExpression(), !1255)
  %71 = getelementptr inbounds nuw i8, ptr %0, i64 2368, !dbg !1267
  %72 = load i32, ptr %71, align 4, !dbg !1267
    #dbg_value(i32 %72, !306, !DIExpression(), !1255)
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 848, !dbg !1268
  %74 = getelementptr inbounds i32, ptr addrspace(271) %73, i32 %61, !dbg !1269
  store i32 %72, ptr addrspace(271) %74, align 4, !dbg !1270
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 880, !dbg !1271
  %76 = load i32, ptr addrspace(271) %60, align 4, !dbg !1272
  %77 = getelementptr inbounds i32, ptr addrspace(271) %75, i32 %76, !dbg !1273
  store i32 %70, ptr addrspace(271) %77, align 4, !dbg !1274
  %78 = load i8, ptr %68, align 2, !dbg !1275
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 912, !dbg !1276
  %80 = load i32, ptr addrspace(271) %60, align 4, !dbg !1277
  %81 = getelementptr inbounds [2 x i8], ptr addrspace(271) %79, i32 %80, !dbg !1278
  store i8 %78, ptr addrspace(271) %81, align 2, !dbg !1279
  %82 = getelementptr inbounds nuw i8, ptr %0, i64 2367, !dbg !1280
  %83 = load i8, ptr %82, align 1, !dbg !1281
  %84 = load i32, ptr addrspace(271) %60, align 4, !dbg !1282
  %85 = getelementptr inbounds [2 x i8], ptr addrspace(271) %79, i32 %84, !dbg !1283
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %85, i32 1, !dbg !1283
  store i8 %83, ptr addrspace(271) %86, align 1, !dbg !1284
  %87 = load i32, ptr addrspace(271) %60, align 4, !dbg !1285
  %88 = add nsw i32 %87, 1, !dbg !1286
  %89 = srem i32 %88, 8, !dbg !1287
  store i32 %89, ptr addrspace(271) %60, align 4, !dbg !1288
  %90 = load i32, ptr addrspace(271) %64, align 4, !dbg !1289
  br label %91, !dbg !1291

91:                                               ; preds = %57, %67
  %92 = phi i32 [ %63, %57 ], [ %90, %67 ], !dbg !1289
  %93 = phi i32 [ %61, %57 ], [ %89, %67 ], !dbg !1292
    #dbg_value(ptr %0, !349, !DIExpression(), !1293)
    #dbg_value(ptr poison, !350, !DIExpression(), !1293)
    #dbg_value(ptr poison, !351, !DIExpression(), !1293)
    #dbg_value(ptr %3, !352, !DIExpression(), !1293)
    #dbg_value(ptr addrspace(271) %59, !353, !DIExpression(), !1293)
  %94 = icmp eq i32 %93, %92, !dbg !1294
  br i1 %94, label %95, label %96, !dbg !1295

95:                                               ; preds = %91
    #dbg_value(i32 0, !1181, !DIExpression(), !1185)
    #dbg_value(i32 0, !1182, !DIExpression(), !1185)
  store i8 127, ptr %3, align 1, !dbg !1296
  store i8 127, ptr %5, align 1, !dbg !1297
  br label %113, !dbg !1298

96:                                               ; preds = %91
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 848, !dbg !1299
  %98 = getelementptr inbounds i32, ptr addrspace(271) %97, i32 %92, !dbg !1300
  %99 = load i32, ptr addrspace(271) %98, align 4, !dbg !1301
    #dbg_value(i32 %99, !354, !DIExpression(), !1293)
  %100 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 880, !dbg !1302
  %101 = getelementptr inbounds i32, ptr addrspace(271) %100, i32 %92, !dbg !1303
  %102 = load i32, ptr addrspace(271) %101, align 4, !dbg !1304
    #dbg_value(i32 %102, !355, !DIExpression(), !1293)
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 912, !dbg !1305
  %104 = getelementptr inbounds [2 x i8], ptr addrspace(271) %103, i32 %92, !dbg !1306
  %105 = load i8, ptr addrspace(271) %104, align 2, !dbg !1307
  store i8 %105, ptr %3, align 1, !dbg !1308
  %106 = load i32, ptr addrspace(271) %64, align 4, !dbg !1309
  %107 = getelementptr inbounds [2 x i8], ptr addrspace(271) %103, i32 %106, !dbg !1310
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %107, i32 1, !dbg !1310
  %109 = load i8, ptr addrspace(271) %108, align 1, !dbg !1311
  store i8 %109, ptr %5, align 1, !dbg !1312
    #dbg_value(i32 %99, !1181, !DIExpression(), !1185)
    #dbg_value(i32 %102, !1182, !DIExpression(), !1185)
  %110 = load i32, ptr addrspace(271) %64, align 4, !dbg !1313
  %111 = add nsw i32 %110, 1, !dbg !1314
  %112 = srem i32 %111, 8, !dbg !1315
  store i32 %112, ptr addrspace(271) %64, align 4, !dbg !1316
  br label %113, !dbg !1317

113:                                              ; preds = %95, %96
  %114 = phi i32 [ 0, %95 ], [ %99, %96 ], !dbg !1293
  %115 = phi i32 [ 0, %95 ], [ %102, %96 ], !dbg !1293
    #dbg_value(i32 %115, !1182, !DIExpression(), !1185)
    #dbg_value(i32 %114, !1181, !DIExpression(), !1185)
  %116 = tail call ptr @Battle_GetWork() #14, !dbg !1318
  %117 = getelementptr inbounds nuw i8, ptr %116, i64 6640, !dbg !1320
  %118 = load i64, ptr %117, align 8, !dbg !1320
  %119 = and i64 %118, 1024, !dbg !1321
  %120 = icmp eq i64 %119, 0, !dbg !1322
  br i1 %120, label %125, label %121, !dbg !1323

121:                                              ; preds = %113
  %122 = tail call i32 @BtlChar_IsStage4Or27() #14, !dbg !1324
  %123 = icmp ne i32 %122, 0, !dbg !1327
  %124 = zext i1 %123 to i32
  br label %125

125:                                              ; preds = %121, %113
  %126 = phi i32 [ %124, %121 ], [ 0, %113 ], !dbg !1185
  %127 = phi i1 [ %123, %121 ], [ true, %113 ], !dbg !1185
    #dbg_value(i32 poison, !1184, !DIExpression(), !1185)
    #dbg_value(i32 %126, !1183, !DIExpression(), !1185)
  %128 = tail call ptr @Battle_GetWork() #14, !dbg !1328
  %129 = getelementptr inbounds nuw i8, ptr %128, i64 6640, !dbg !1330
  %130 = load i64, ptr %129, align 8, !dbg !1330
  %131 = and i64 %130, 1024, !dbg !1331
  %132 = icmp eq i64 %131, 0, !dbg !1332
  br i1 %132, label %141, label %133, !dbg !1333

133:                                              ; preds = %125
  %134 = getelementptr inbounds nuw i8, ptr %0, i64 4728, !dbg !1334
  %135 = load i32, ptr %134, align 4, !dbg !1334
  %136 = icmp eq i32 %135, 0, !dbg !1335
  br i1 %136, label %141, label %137, !dbg !1336

137:                                              ; preds = %133
  %138 = tail call i32 @BtlChar_GetCount() #14, !dbg !1337
  %139 = icmp sgt i32 %138, 2, !dbg !1340
  %140 = select i1 %139, i32 1, i32 %126, !dbg !1341
  br label %141, !dbg !1341

141:                                              ; preds = %137, %133, %125
  %142 = phi i32 [ %126, %125 ], [ %140, %137 ], [ %126, %133 ], !dbg !1185
    #dbg_value(i32 %142, !1183, !DIExpression(), !1185)
  %143 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 177) #14, !dbg !1342
  %144 = icmp eq i32 %143, 0, !dbg !1345
  br i1 %144, label %150, label %145, !dbg !1346

145:                                              ; preds = %141
  %146 = tail call i32 @BtlChar_IsDead(ptr noundef nonnull %0) #14, !dbg !1347
  %147 = icmp eq i32 %146, 0, !dbg !1348
  br i1 %147, label %148, label %150, !dbg !1349

148:                                              ; preds = %145
  %149 = load i32, ptr %0, align 4, !dbg !1350
  tail call void @Port_B1Log(i32 noundef %149) #14, !dbg !1352
  br label %150, !dbg !1353

150:                                              ; preds = %148, %145, %141
  %151 = tail call ptr @Battle_GetWork() #14, !dbg !1354
  %152 = getelementptr inbounds nuw i8, ptr %151, i64 6640, !dbg !1356
  %153 = load i64, ptr %152, align 8, !dbg !1356
  %154 = and i64 %153, 512, !dbg !1357
  %155 = icmp eq i64 %154, 0, !dbg !1358
  br i1 %155, label %156, label %171, !dbg !1359

156:                                              ; preds = %150
  %157 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 286) #14, !dbg !1360
  %158 = icmp eq i32 %157, 0, !dbg !1361
  br i1 %158, label %159, label %171, !dbg !1362

159:                                              ; preds = %156
  %160 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 287) #14, !dbg !1363
  %161 = icmp eq i32 %160, 0, !dbg !1364
  br i1 %161, label %162, label %171, !dbg !1365

162:                                              ; preds = %159
  %163 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 177) #14, !dbg !1366
  %164 = icmp eq i32 %163, 0, !dbg !1367
  br i1 %164, label %165, label %171, !dbg !1368

165:                                              ; preds = %162
    #dbg_value(i32 %142, !1183, !DIExpression(), !1185)
  %166 = and i32 %114, 9378035, !dbg !1369
  %167 = and i32 %115, 1006698513, !dbg !1369
  %168 = select i1 %127, i32 %114, i32 %166, !dbg !1369
  %169 = select i1 %127, i32 %115, i32 %167, !dbg !1369
    #dbg_value(i32 %169, !1182, !DIExpression(), !1185)
    #dbg_value(i32 %168, !1181, !DIExpression(), !1185)
  %170 = icmp eq i32 %142, 0, !dbg !1371
  br i1 %170, label %172, label %171, !dbg !1373

171:                                              ; preds = %162, %159, %156, %150, %165
    #dbg_value(i32 0, !1181, !DIExpression(), !1185)
    #dbg_value(i32 0, !1182, !DIExpression(), !1185)
  store i8 127, ptr %3, align 1, !dbg !1374
  store i8 127, ptr %5, align 1, !dbg !1376
  br label %172, !dbg !1377

172:                                              ; preds = %171, %165
  %173 = phi i32 [ %168, %165 ], [ 0, %171 ], !dbg !1185
  %174 = phi i32 [ %169, %165 ], [ 0, %171 ], !dbg !1185
    #dbg_value(i32 %174, !1182, !DIExpression(), !1185)
    #dbg_value(i32 %173, !1181, !DIExpression(), !1185)
  %175 = icmp eq ptr %1, null, !dbg !1378
  br i1 %175, label %177, label %176, !dbg !1380

176:                                              ; preds = %172
  store i32 %173, ptr %1, align 4, !dbg !1381
  br label %177, !dbg !1383

177:                                              ; preds = %176, %172
  %178 = icmp eq ptr %2, null, !dbg !1384
  br i1 %178, label %180, label %179, !dbg !1386

179:                                              ; preds = %177
  store i32 %174, ptr %2, align 4, !dbg !1387
  br label %180, !dbg !1389

180:                                              ; preds = %177, %179, %56
  ret void, !dbg !1390
}

; Function Attrs: noimplicitfloat
declare !dbg !1391 dso_local i32 @Port_ReviveProtected(i32 noundef) local_unnamed_addr #8

; Function Attrs: noimplicitfloat
declare !dbg !1392 dso_local i32 @Port_AssistHolding(i32 noundef) local_unnamed_addr #8

; Function Attrs: noimplicitfloat
declare !dbg !1393 dso_local ptr @Battle_GetWork() local_unnamed_addr #8

; Function Attrs: noimplicitfloat
declare !dbg !1552 dso_local i32 @BtlChar_IsStage4Or27() local_unnamed_addr #8

; Function Attrs: noimplicitfloat
declare !dbg !1553 dso_local i32 @BtlChar_IsDead(ptr noundef) local_unnamed_addr #8

; Function Attrs: noimplicitfloat
declare !dbg !1557 dso_local void @Port_B1Log(i32 noundef) local_unnamed_addr #8

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @BtlInput_GetKeyMask(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #10 !dbg !1560 {
    #dbg_value(ptr %0, !1564, !DIExpression(), !1568)
    #dbg_value(i32 %1, !1565, !DIExpression(), !1568)
    #dbg_value(i32 0, !1567, !DIExpression(), !1568)
  %3 = load ptr addrspace(271), ptr @gSaveData, align 4
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 5644
  %5 = load i32, ptr %0, align 4
  %6 = icmp slt i32 %5, 2
  %7 = select i1 %6, i32 %5, i32 0
  %8 = getelementptr inbounds [8 x i32], ptr addrspace(271) %4, i32 %7
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !1569
  %10 = icmp eq i32 %9, %1, !dbg !1573
  br i1 %10, label %11, label %15, !dbg !1574

11:                                               ; preds = %39, %35, %31, %27, %23, %19, %15, %2
  %12 = phi i64 [ 0, %2 ], [ 1, %15 ], [ 2, %19 ], [ 3, %23 ], [ 4, %27 ], [ 5, %31 ], [ 6, %35 ], [ 7, %39 ]
  %13 = getelementptr inbounds nuw i32, ptr @__const.BtlInput_GetKeyMask.padBit, i64 %12, !dbg !1575
  %14 = load i32, ptr %13, align 4, !dbg !1577
  br label %43, !dbg !1578

15:                                               ; preds = %2
    #dbg_value(i32 1, !1567, !DIExpression(), !1568)
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 4, !dbg !1569
  %17 = load i32, ptr addrspace(271) %16, align 4, !dbg !1569
  %18 = icmp eq i32 %17, %1, !dbg !1579
  br i1 %18, label %11, label %19, !dbg !1580

19:                                               ; preds = %15
    #dbg_value(i32 2, !1567, !DIExpression(), !1568)
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 8, !dbg !1569
  %21 = load i32, ptr addrspace(271) %20, align 4, !dbg !1569
  %22 = icmp eq i32 %21, %1, !dbg !1581
  br i1 %22, label %11, label %23, !dbg !1582

23:                                               ; preds = %19
    #dbg_value(i32 3, !1567, !DIExpression(), !1568)
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 12, !dbg !1569
  %25 = load i32, ptr addrspace(271) %24, align 4, !dbg !1569
  %26 = icmp eq i32 %25, %1, !dbg !1583
  br i1 %26, label %11, label %27, !dbg !1584

27:                                               ; preds = %23
    #dbg_value(i32 4, !1567, !DIExpression(), !1568)
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 16, !dbg !1569
  %29 = load i32, ptr addrspace(271) %28, align 4, !dbg !1569
  %30 = icmp eq i32 %29, %1, !dbg !1585
  br i1 %30, label %11, label %31, !dbg !1586

31:                                               ; preds = %27
    #dbg_value(i32 5, !1567, !DIExpression(), !1568)
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 20, !dbg !1569
  %33 = load i32, ptr addrspace(271) %32, align 4, !dbg !1569
  %34 = icmp eq i32 %33, %1, !dbg !1587
  br i1 %34, label %11, label %35, !dbg !1588

35:                                               ; preds = %31
    #dbg_value(i32 6, !1567, !DIExpression(), !1568)
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 24, !dbg !1569
  %37 = load i32, ptr addrspace(271) %36, align 4, !dbg !1569
  %38 = icmp eq i32 %37, %1, !dbg !1589
  br i1 %38, label %11, label %39, !dbg !1590

39:                                               ; preds = %35
    #dbg_value(i32 7, !1567, !DIExpression(), !1568)
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 28, !dbg !1569
  %41 = load i32, ptr addrspace(271) %40, align 4, !dbg !1569
  %42 = icmp eq i32 %41, %1, !dbg !1591
  br i1 %42, label %11, label %43, !dbg !1592

43:                                               ; preds = %39, %11
  %44 = phi i32 [ %14, %11 ], [ 0, %39 ], !dbg !1568
  ret i32 %44, !dbg !1593
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @BtlInput_BuildMaskTable(ptr noundef captures(none) %0) local_unnamed_addr #11 !dbg !1594 {
    #dbg_value(ptr %0, !1596, !DIExpression(), !1598)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 1392, !dbg !1599
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1600
    #dbg_value(ptr addrspace(271) %3, !1597, !DIExpression(), !1598)
    #dbg_value(ptr %0, !1564, !DIExpression(), !1601)
    #dbg_value(i32 0, !1565, !DIExpression(), !1601)
    #dbg_value(i32 0, !1567, !DIExpression(), !1601)
  %4 = load ptr addrspace(271), ptr @gSaveData, align 4
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 5644
  %6 = load i32, ptr %0, align 4
  %7 = icmp slt i32 %6, 2
  %8 = select i1 %7, i32 %6, i32 0
  %9 = getelementptr inbounds [8 x i32], ptr addrspace(271) %5, i32 %8
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !1603
  %11 = icmp eq i32 %10, 0, !dbg !1604
  br i1 %11, label %12, label %16, !dbg !1605

12:                                               ; preds = %40, %36, %32, %28, %24, %20, %16, %1
  %13 = phi i64 [ 0, %1 ], [ 1, %16 ], [ 2, %20 ], [ 3, %24 ], [ 4, %28 ], [ 5, %32 ], [ 6, %36 ], [ 7, %40 ]
  %14 = getelementptr inbounds nuw i32, ptr @__const.BtlInput_GetKeyMask.padBit, i64 %13, !dbg !1606
  %15 = load i32, ptr %14, align 4, !dbg !1607
  br label %44, !dbg !1608

16:                                               ; preds = %1
    #dbg_value(i32 1, !1567, !DIExpression(), !1601)
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 4, !dbg !1603
  %18 = load i32, ptr addrspace(271) %17, align 4, !dbg !1603
  %19 = icmp eq i32 %18, 0, !dbg !1609
  br i1 %19, label %12, label %20, !dbg !1610

20:                                               ; preds = %16
    #dbg_value(i32 2, !1567, !DIExpression(), !1601)
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 8, !dbg !1603
  %22 = load i32, ptr addrspace(271) %21, align 4, !dbg !1603
  %23 = icmp eq i32 %22, 0, !dbg !1611
  br i1 %23, label %12, label %24, !dbg !1612

24:                                               ; preds = %20
    #dbg_value(i32 3, !1567, !DIExpression(), !1601)
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 12, !dbg !1603
  %26 = load i32, ptr addrspace(271) %25, align 4, !dbg !1603
  %27 = icmp eq i32 %26, 0, !dbg !1613
  br i1 %27, label %12, label %28, !dbg !1614

28:                                               ; preds = %24
    #dbg_value(i32 4, !1567, !DIExpression(), !1601)
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 16, !dbg !1603
  %30 = load i32, ptr addrspace(271) %29, align 4, !dbg !1603
  %31 = icmp eq i32 %30, 0, !dbg !1615
  br i1 %31, label %12, label %32, !dbg !1616

32:                                               ; preds = %28
    #dbg_value(i32 5, !1567, !DIExpression(), !1601)
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 20, !dbg !1603
  %34 = load i32, ptr addrspace(271) %33, align 4, !dbg !1603
  %35 = icmp eq i32 %34, 0, !dbg !1617
  br i1 %35, label %12, label %36, !dbg !1618

36:                                               ; preds = %32
    #dbg_value(i32 6, !1567, !DIExpression(), !1601)
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 24, !dbg !1603
  %38 = load i32, ptr addrspace(271) %37, align 4, !dbg !1603
  %39 = icmp eq i32 %38, 0, !dbg !1619
  br i1 %39, label %12, label %40, !dbg !1620

40:                                               ; preds = %36
    #dbg_value(i32 7, !1567, !DIExpression(), !1601)
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 28, !dbg !1603
  %42 = load i32, ptr addrspace(271) %41, align 4, !dbg !1603
  %43 = icmp eq i32 %42, 0, !dbg !1621
  br i1 %43, label %12, label %44, !dbg !1622

44:                                               ; preds = %12, %40
  %45 = phi i32 [ %15, %12 ], [ 0, %40 ], !dbg !1601
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 8, !dbg !1623
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 20, !dbg !1624
  store i32 %45, ptr addrspace(271) %47, align 4, !dbg !1625
    #dbg_value(ptr %0, !1564, !DIExpression(), !1626)
    #dbg_value(i32 3, !1565, !DIExpression(), !1626)
    #dbg_value(i32 0, !1567, !DIExpression(), !1626)
  %48 = load ptr addrspace(271), ptr @gSaveData, align 4
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 5644
  %50 = load i32, ptr %0, align 4
  %51 = icmp slt i32 %50, 2
  %52 = select i1 %51, i32 %50, i32 0
  %53 = getelementptr inbounds [8 x i32], ptr addrspace(271) %49, i32 %52
  %54 = load i32, ptr addrspace(271) %53, align 4, !dbg !1628
  %55 = icmp eq i32 %54, 3, !dbg !1629
  br i1 %55, label %56, label %60, !dbg !1630

56:                                               ; preds = %84, %80, %76, %72, %68, %64, %60, %44
  %57 = phi i64 [ 0, %44 ], [ 1, %60 ], [ 2, %64 ], [ 3, %68 ], [ 4, %72 ], [ 5, %76 ], [ 6, %80 ], [ 7, %84 ]
  %58 = getelementptr inbounds nuw i32, ptr @__const.BtlInput_GetKeyMask.padBit, i64 %57, !dbg !1631
  %59 = load i32, ptr %58, align 4, !dbg !1632
  br label %88, !dbg !1633

60:                                               ; preds = %44
    #dbg_value(i32 1, !1567, !DIExpression(), !1626)
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %53, i32 4, !dbg !1628
  %62 = load i32, ptr addrspace(271) %61, align 4, !dbg !1628
  %63 = icmp eq i32 %62, 3, !dbg !1634
  br i1 %63, label %56, label %64, !dbg !1635

64:                                               ; preds = %60
    #dbg_value(i32 2, !1567, !DIExpression(), !1626)
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %53, i32 8, !dbg !1628
  %66 = load i32, ptr addrspace(271) %65, align 4, !dbg !1628
  %67 = icmp eq i32 %66, 3, !dbg !1636
  br i1 %67, label %56, label %68, !dbg !1637

68:                                               ; preds = %64
    #dbg_value(i32 3, !1567, !DIExpression(), !1626)
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %53, i32 12, !dbg !1628
  %70 = load i32, ptr addrspace(271) %69, align 4, !dbg !1628
  %71 = icmp eq i32 %70, 3, !dbg !1638
  br i1 %71, label %56, label %72, !dbg !1639

72:                                               ; preds = %68
    #dbg_value(i32 4, !1567, !DIExpression(), !1626)
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %53, i32 16, !dbg !1628
  %74 = load i32, ptr addrspace(271) %73, align 4, !dbg !1628
  %75 = icmp eq i32 %74, 3, !dbg !1640
  br i1 %75, label %56, label %76, !dbg !1641

76:                                               ; preds = %72
    #dbg_value(i32 5, !1567, !DIExpression(), !1626)
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %53, i32 20, !dbg !1628
  %78 = load i32, ptr addrspace(271) %77, align 4, !dbg !1628
  %79 = icmp eq i32 %78, 3, !dbg !1642
  br i1 %79, label %56, label %80, !dbg !1643

80:                                               ; preds = %76
    #dbg_value(i32 6, !1567, !DIExpression(), !1626)
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %53, i32 24, !dbg !1628
  %82 = load i32, ptr addrspace(271) %81, align 4, !dbg !1628
  %83 = icmp eq i32 %82, 3, !dbg !1644
  br i1 %83, label %56, label %84, !dbg !1645

84:                                               ; preds = %80
    #dbg_value(i32 7, !1567, !DIExpression(), !1626)
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %53, i32 28, !dbg !1628
  %86 = load i32, ptr addrspace(271) %85, align 4, !dbg !1628
  %87 = icmp eq i32 %86, 3, !dbg !1646
  br i1 %87, label %56, label %88, !dbg !1647

88:                                               ; preds = %56, %84
  %89 = phi i32 [ %59, %56 ], [ 0, %84 ], !dbg !1626
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 16, !dbg !1648
  store i32 %89, ptr addrspace(271) %90, align 4, !dbg !1649
    #dbg_value(ptr %0, !1564, !DIExpression(), !1650)
    #dbg_value(i32 2, !1565, !DIExpression(), !1650)
    #dbg_value(i32 0, !1567, !DIExpression(), !1650)
  %91 = load ptr addrspace(271), ptr @gSaveData, align 4
  %92 = getelementptr inbounds nuw i8, ptr addrspace(271) %91, i32 5644
  %93 = load i32, ptr %0, align 4
  %94 = icmp slt i32 %93, 2
  %95 = select i1 %94, i32 %93, i32 0
  %96 = getelementptr inbounds [8 x i32], ptr addrspace(271) %92, i32 %95
  %97 = load i32, ptr addrspace(271) %96, align 4, !dbg !1652
  %98 = icmp eq i32 %97, 2, !dbg !1653
  br i1 %98, label %99, label %103, !dbg !1654

99:                                               ; preds = %127, %123, %119, %115, %111, %107, %103, %88
  %100 = phi i64 [ 0, %88 ], [ 1, %103 ], [ 2, %107 ], [ 3, %111 ], [ 4, %115 ], [ 5, %119 ], [ 6, %123 ], [ 7, %127 ]
  %101 = getelementptr inbounds nuw i32, ptr @__const.BtlInput_GetKeyMask.padBit, i64 %100, !dbg !1655
  %102 = load i32, ptr %101, align 4, !dbg !1656
  br label %131, !dbg !1657

103:                                              ; preds = %88
    #dbg_value(i32 1, !1567, !DIExpression(), !1650)
  %104 = getelementptr inbounds nuw i8, ptr addrspace(271) %96, i32 4, !dbg !1652
  %105 = load i32, ptr addrspace(271) %104, align 4, !dbg !1652
  %106 = icmp eq i32 %105, 2, !dbg !1658
  br i1 %106, label %99, label %107, !dbg !1659

107:                                              ; preds = %103
    #dbg_value(i32 2, !1567, !DIExpression(), !1650)
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %96, i32 8, !dbg !1652
  %109 = load i32, ptr addrspace(271) %108, align 4, !dbg !1652
  %110 = icmp eq i32 %109, 2, !dbg !1660
  br i1 %110, label %99, label %111, !dbg !1661

111:                                              ; preds = %107
    #dbg_value(i32 3, !1567, !DIExpression(), !1650)
  %112 = getelementptr inbounds nuw i8, ptr addrspace(271) %96, i32 12, !dbg !1652
  %113 = load i32, ptr addrspace(271) %112, align 4, !dbg !1652
  %114 = icmp eq i32 %113, 2, !dbg !1662
  br i1 %114, label %99, label %115, !dbg !1663

115:                                              ; preds = %111
    #dbg_value(i32 4, !1567, !DIExpression(), !1650)
  %116 = getelementptr inbounds nuw i8, ptr addrspace(271) %96, i32 16, !dbg !1652
  %117 = load i32, ptr addrspace(271) %116, align 4, !dbg !1652
  %118 = icmp eq i32 %117, 2, !dbg !1664
  br i1 %118, label %99, label %119, !dbg !1665

119:                                              ; preds = %115
    #dbg_value(i32 5, !1567, !DIExpression(), !1650)
  %120 = getelementptr inbounds nuw i8, ptr addrspace(271) %96, i32 20, !dbg !1652
  %121 = load i32, ptr addrspace(271) %120, align 4, !dbg !1652
  %122 = icmp eq i32 %121, 2, !dbg !1666
  br i1 %122, label %99, label %123, !dbg !1667

123:                                              ; preds = %119
    #dbg_value(i32 6, !1567, !DIExpression(), !1650)
  %124 = getelementptr inbounds nuw i8, ptr addrspace(271) %96, i32 24, !dbg !1652
  %125 = load i32, ptr addrspace(271) %124, align 4, !dbg !1652
  %126 = icmp eq i32 %125, 2, !dbg !1668
  br i1 %126, label %99, label %127, !dbg !1669

127:                                              ; preds = %123
    #dbg_value(i32 7, !1567, !DIExpression(), !1650)
  %128 = getelementptr inbounds nuw i8, ptr addrspace(271) %96, i32 28, !dbg !1652
  %129 = load i32, ptr addrspace(271) %128, align 4, !dbg !1652
  %130 = icmp eq i32 %129, 2, !dbg !1670
  br i1 %130, label %99, label %131, !dbg !1671

131:                                              ; preds = %99, %127
  %132 = phi i32 [ %102, %99 ], [ 0, %127 ], !dbg !1650
  store i32 %132, ptr addrspace(271) %46, align 4, !dbg !1672
    #dbg_value(ptr %0, !1564, !DIExpression(), !1673)
    #dbg_value(i32 1, !1565, !DIExpression(), !1673)
    #dbg_value(i32 0, !1567, !DIExpression(), !1673)
  %133 = load ptr addrspace(271), ptr @gSaveData, align 4
  %134 = getelementptr inbounds nuw i8, ptr addrspace(271) %133, i32 5644
  %135 = load i32, ptr %0, align 4
  %136 = icmp slt i32 %135, 2
  %137 = select i1 %136, i32 %135, i32 0
  %138 = getelementptr inbounds [8 x i32], ptr addrspace(271) %134, i32 %137
  %139 = load i32, ptr addrspace(271) %138, align 4, !dbg !1675
  %140 = icmp eq i32 %139, 1, !dbg !1676
  br i1 %140, label %141, label %145, !dbg !1677

141:                                              ; preds = %169, %165, %161, %157, %153, %149, %145, %131
  %142 = phi i64 [ 0, %131 ], [ 1, %145 ], [ 2, %149 ], [ 3, %153 ], [ 4, %157 ], [ 5, %161 ], [ 6, %165 ], [ 7, %169 ]
  %143 = getelementptr inbounds nuw i32, ptr @__const.BtlInput_GetKeyMask.padBit, i64 %142, !dbg !1678
  %144 = load i32, ptr %143, align 4, !dbg !1679
  br label %173, !dbg !1680

145:                                              ; preds = %131
    #dbg_value(i32 1, !1567, !DIExpression(), !1673)
  %146 = getelementptr inbounds nuw i8, ptr addrspace(271) %138, i32 4, !dbg !1675
  %147 = load i32, ptr addrspace(271) %146, align 4, !dbg !1675
  %148 = icmp eq i32 %147, 1, !dbg !1681
  br i1 %148, label %141, label %149, !dbg !1682

149:                                              ; preds = %145
    #dbg_value(i32 2, !1567, !DIExpression(), !1673)
  %150 = getelementptr inbounds nuw i8, ptr addrspace(271) %138, i32 8, !dbg !1675
  %151 = load i32, ptr addrspace(271) %150, align 4, !dbg !1675
  %152 = icmp eq i32 %151, 1, !dbg !1683
  br i1 %152, label %141, label %153, !dbg !1684

153:                                              ; preds = %149
    #dbg_value(i32 3, !1567, !DIExpression(), !1673)
  %154 = getelementptr inbounds nuw i8, ptr addrspace(271) %138, i32 12, !dbg !1675
  %155 = load i32, ptr addrspace(271) %154, align 4, !dbg !1675
  %156 = icmp eq i32 %155, 1, !dbg !1685
  br i1 %156, label %141, label %157, !dbg !1686

157:                                              ; preds = %153
    #dbg_value(i32 4, !1567, !DIExpression(), !1673)
  %158 = getelementptr inbounds nuw i8, ptr addrspace(271) %138, i32 16, !dbg !1675
  %159 = load i32, ptr addrspace(271) %158, align 4, !dbg !1675
  %160 = icmp eq i32 %159, 1, !dbg !1687
  br i1 %160, label %141, label %161, !dbg !1688

161:                                              ; preds = %157
    #dbg_value(i32 5, !1567, !DIExpression(), !1673)
  %162 = getelementptr inbounds nuw i8, ptr addrspace(271) %138, i32 20, !dbg !1675
  %163 = load i32, ptr addrspace(271) %162, align 4, !dbg !1675
  %164 = icmp eq i32 %163, 1, !dbg !1689
  br i1 %164, label %141, label %165, !dbg !1690

165:                                              ; preds = %161
    #dbg_value(i32 6, !1567, !DIExpression(), !1673)
  %166 = getelementptr inbounds nuw i8, ptr addrspace(271) %138, i32 24, !dbg !1675
  %167 = load i32, ptr addrspace(271) %166, align 4, !dbg !1675
  %168 = icmp eq i32 %167, 1, !dbg !1691
  br i1 %168, label %141, label %169, !dbg !1692

169:                                              ; preds = %165
    #dbg_value(i32 7, !1567, !DIExpression(), !1673)
  %170 = getelementptr inbounds nuw i8, ptr addrspace(271) %138, i32 28, !dbg !1675
  %171 = load i32, ptr addrspace(271) %170, align 4, !dbg !1675
  %172 = icmp eq i32 %171, 1, !dbg !1693
  br i1 %172, label %141, label %173, !dbg !1694

173:                                              ; preds = %141, %169
  %174 = phi i32 [ %144, %141 ], [ 0, %169 ], !dbg !1673
  %175 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 12, !dbg !1695
  store i32 %174, ptr addrspace(271) %175, align 4, !dbg !1696
    #dbg_value(ptr %0, !1564, !DIExpression(), !1697)
    #dbg_value(i32 6, !1565, !DIExpression(), !1697)
    #dbg_value(i32 0, !1567, !DIExpression(), !1697)
  %176 = load ptr addrspace(271), ptr @gSaveData, align 4
  %177 = getelementptr inbounds nuw i8, ptr addrspace(271) %176, i32 5644
  %178 = load i32, ptr %0, align 4
  %179 = icmp slt i32 %178, 2
  %180 = select i1 %179, i32 %178, i32 0
  %181 = getelementptr inbounds [8 x i32], ptr addrspace(271) %177, i32 %180
  %182 = load i32, ptr addrspace(271) %181, align 4, !dbg !1699
  %183 = icmp eq i32 %182, 6, !dbg !1700
  br i1 %183, label %184, label %188, !dbg !1701

184:                                              ; preds = %212, %208, %204, %200, %196, %192, %188, %173
  %185 = phi i64 [ 0, %173 ], [ 1, %188 ], [ 2, %192 ], [ 3, %196 ], [ 4, %200 ], [ 5, %204 ], [ 6, %208 ], [ 7, %212 ]
  %186 = getelementptr inbounds nuw i32, ptr @__const.BtlInput_GetKeyMask.padBit, i64 %185, !dbg !1702
  %187 = load i32, ptr %186, align 4, !dbg !1703
  br label %216, !dbg !1704

188:                                              ; preds = %173
    #dbg_value(i32 1, !1567, !DIExpression(), !1697)
  %189 = getelementptr inbounds nuw i8, ptr addrspace(271) %181, i32 4, !dbg !1699
  %190 = load i32, ptr addrspace(271) %189, align 4, !dbg !1699
  %191 = icmp eq i32 %190, 6, !dbg !1705
  br i1 %191, label %184, label %192, !dbg !1706

192:                                              ; preds = %188
    #dbg_value(i32 2, !1567, !DIExpression(), !1697)
  %193 = getelementptr inbounds nuw i8, ptr addrspace(271) %181, i32 8, !dbg !1699
  %194 = load i32, ptr addrspace(271) %193, align 4, !dbg !1699
  %195 = icmp eq i32 %194, 6, !dbg !1707
  br i1 %195, label %184, label %196, !dbg !1708

196:                                              ; preds = %192
    #dbg_value(i32 3, !1567, !DIExpression(), !1697)
  %197 = getelementptr inbounds nuw i8, ptr addrspace(271) %181, i32 12, !dbg !1699
  %198 = load i32, ptr addrspace(271) %197, align 4, !dbg !1699
  %199 = icmp eq i32 %198, 6, !dbg !1709
  br i1 %199, label %184, label %200, !dbg !1710

200:                                              ; preds = %196
    #dbg_value(i32 4, !1567, !DIExpression(), !1697)
  %201 = getelementptr inbounds nuw i8, ptr addrspace(271) %181, i32 16, !dbg !1699
  %202 = load i32, ptr addrspace(271) %201, align 4, !dbg !1699
  %203 = icmp eq i32 %202, 6, !dbg !1711
  br i1 %203, label %184, label %204, !dbg !1712

204:                                              ; preds = %200
    #dbg_value(i32 5, !1567, !DIExpression(), !1697)
  %205 = getelementptr inbounds nuw i8, ptr addrspace(271) %181, i32 20, !dbg !1699
  %206 = load i32, ptr addrspace(271) %205, align 4, !dbg !1699
  %207 = icmp eq i32 %206, 6, !dbg !1713
  br i1 %207, label %184, label %208, !dbg !1714

208:                                              ; preds = %204
    #dbg_value(i32 6, !1567, !DIExpression(), !1697)
  %209 = getelementptr inbounds nuw i8, ptr addrspace(271) %181, i32 24, !dbg !1699
  %210 = load i32, ptr addrspace(271) %209, align 4, !dbg !1699
  %211 = icmp eq i32 %210, 6, !dbg !1715
  br i1 %211, label %184, label %212, !dbg !1716

212:                                              ; preds = %208
    #dbg_value(i32 7, !1567, !DIExpression(), !1697)
  %213 = getelementptr inbounds nuw i8, ptr addrspace(271) %181, i32 28, !dbg !1699
  %214 = load i32, ptr addrspace(271) %213, align 4, !dbg !1699
  %215 = icmp eq i32 %214, 6, !dbg !1717
  br i1 %215, label %184, label %216, !dbg !1718

216:                                              ; preds = %184, %212
  %217 = phi i32 [ %187, %184 ], [ 0, %212 ], !dbg !1697
  %218 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 52, !dbg !1719
  store i32 %217, ptr addrspace(271) %218, align 4, !dbg !1720
    #dbg_value(ptr %0, !1564, !DIExpression(), !1721)
    #dbg_value(i32 7, !1565, !DIExpression(), !1721)
    #dbg_value(i32 0, !1567, !DIExpression(), !1721)
  %219 = load ptr addrspace(271), ptr @gSaveData, align 4
  %220 = getelementptr inbounds nuw i8, ptr addrspace(271) %219, i32 5644
  %221 = load i32, ptr %0, align 4
  %222 = icmp slt i32 %221, 2
  %223 = select i1 %222, i32 %221, i32 0
  %224 = getelementptr inbounds [8 x i32], ptr addrspace(271) %220, i32 %223
  %225 = load i32, ptr addrspace(271) %224, align 4, !dbg !1723
  %226 = icmp eq i32 %225, 7, !dbg !1724
  br i1 %226, label %227, label %231, !dbg !1725

227:                                              ; preds = %255, %251, %247, %243, %239, %235, %231, %216
  %228 = phi i64 [ 0, %216 ], [ 1, %231 ], [ 2, %235 ], [ 3, %239 ], [ 4, %243 ], [ 5, %247 ], [ 6, %251 ], [ 7, %255 ]
  %229 = getelementptr inbounds nuw i32, ptr @__const.BtlInput_GetKeyMask.padBit, i64 %228, !dbg !1726
  %230 = load i32, ptr %229, align 4, !dbg !1727
  br label %259, !dbg !1728

231:                                              ; preds = %216
    #dbg_value(i32 1, !1567, !DIExpression(), !1721)
  %232 = getelementptr inbounds nuw i8, ptr addrspace(271) %224, i32 4, !dbg !1723
  %233 = load i32, ptr addrspace(271) %232, align 4, !dbg !1723
  %234 = icmp eq i32 %233, 7, !dbg !1729
  br i1 %234, label %227, label %235, !dbg !1730

235:                                              ; preds = %231
    #dbg_value(i32 2, !1567, !DIExpression(), !1721)
  %236 = getelementptr inbounds nuw i8, ptr addrspace(271) %224, i32 8, !dbg !1723
  %237 = load i32, ptr addrspace(271) %236, align 4, !dbg !1723
  %238 = icmp eq i32 %237, 7, !dbg !1731
  br i1 %238, label %227, label %239, !dbg !1732

239:                                              ; preds = %235
    #dbg_value(i32 3, !1567, !DIExpression(), !1721)
  %240 = getelementptr inbounds nuw i8, ptr addrspace(271) %224, i32 12, !dbg !1723
  %241 = load i32, ptr addrspace(271) %240, align 4, !dbg !1723
  %242 = icmp eq i32 %241, 7, !dbg !1733
  br i1 %242, label %227, label %243, !dbg !1734

243:                                              ; preds = %239
    #dbg_value(i32 4, !1567, !DIExpression(), !1721)
  %244 = getelementptr inbounds nuw i8, ptr addrspace(271) %224, i32 16, !dbg !1723
  %245 = load i32, ptr addrspace(271) %244, align 4, !dbg !1723
  %246 = icmp eq i32 %245, 7, !dbg !1735
  br i1 %246, label %227, label %247, !dbg !1736

247:                                              ; preds = %243
    #dbg_value(i32 5, !1567, !DIExpression(), !1721)
  %248 = getelementptr inbounds nuw i8, ptr addrspace(271) %224, i32 20, !dbg !1723
  %249 = load i32, ptr addrspace(271) %248, align 4, !dbg !1723
  %250 = icmp eq i32 %249, 7, !dbg !1737
  br i1 %250, label %227, label %251, !dbg !1738

251:                                              ; preds = %247
    #dbg_value(i32 6, !1567, !DIExpression(), !1721)
  %252 = getelementptr inbounds nuw i8, ptr addrspace(271) %224, i32 24, !dbg !1723
  %253 = load i32, ptr addrspace(271) %252, align 4, !dbg !1723
  %254 = icmp eq i32 %253, 7, !dbg !1739
  br i1 %254, label %227, label %255, !dbg !1740

255:                                              ; preds = %251
    #dbg_value(i32 7, !1567, !DIExpression(), !1721)
  %256 = getelementptr inbounds nuw i8, ptr addrspace(271) %224, i32 28, !dbg !1723
  %257 = load i32, ptr addrspace(271) %256, align 4, !dbg !1723
  %258 = icmp eq i32 %257, 7, !dbg !1741
  br i1 %258, label %227, label %259, !dbg !1742

259:                                              ; preds = %227, %255
  %260 = phi i32 [ %230, %227 ], [ 0, %255 ], !dbg !1721
  %261 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 56, !dbg !1743
  store i32 %260, ptr addrspace(271) %261, align 4, !dbg !1744
    #dbg_value(ptr %0, !1564, !DIExpression(), !1745)
    #dbg_value(i32 5, !1565, !DIExpression(), !1745)
    #dbg_value(i32 0, !1567, !DIExpression(), !1745)
  %262 = load ptr addrspace(271), ptr @gSaveData, align 4
  %263 = getelementptr inbounds nuw i8, ptr addrspace(271) %262, i32 5644
  %264 = load i32, ptr %0, align 4
  %265 = icmp slt i32 %264, 2
  %266 = select i1 %265, i32 %264, i32 0
  %267 = getelementptr inbounds [8 x i32], ptr addrspace(271) %263, i32 %266
  %268 = load i32, ptr addrspace(271) %267, align 4, !dbg !1747
  %269 = icmp eq i32 %268, 5, !dbg !1748
  br i1 %269, label %270, label %274, !dbg !1749

270:                                              ; preds = %298, %294, %290, %286, %282, %278, %274, %259
  %271 = phi i64 [ 0, %259 ], [ 1, %274 ], [ 2, %278 ], [ 3, %282 ], [ 4, %286 ], [ 5, %290 ], [ 6, %294 ], [ 7, %298 ]
  %272 = getelementptr inbounds nuw i32, ptr @__const.BtlInput_GetKeyMask.padBit, i64 %271, !dbg !1750
  %273 = load i32, ptr %272, align 4, !dbg !1751
  br label %302, !dbg !1752

274:                                              ; preds = %259
    #dbg_value(i32 1, !1567, !DIExpression(), !1745)
  %275 = getelementptr inbounds nuw i8, ptr addrspace(271) %267, i32 4, !dbg !1747
  %276 = load i32, ptr addrspace(271) %275, align 4, !dbg !1747
  %277 = icmp eq i32 %276, 5, !dbg !1753
  br i1 %277, label %270, label %278, !dbg !1754

278:                                              ; preds = %274
    #dbg_value(i32 2, !1567, !DIExpression(), !1745)
  %279 = getelementptr inbounds nuw i8, ptr addrspace(271) %267, i32 8, !dbg !1747
  %280 = load i32, ptr addrspace(271) %279, align 4, !dbg !1747
  %281 = icmp eq i32 %280, 5, !dbg !1755
  br i1 %281, label %270, label %282, !dbg !1756

282:                                              ; preds = %278
    #dbg_value(i32 3, !1567, !DIExpression(), !1745)
  %283 = getelementptr inbounds nuw i8, ptr addrspace(271) %267, i32 12, !dbg !1747
  %284 = load i32, ptr addrspace(271) %283, align 4, !dbg !1747
  %285 = icmp eq i32 %284, 5, !dbg !1757
  br i1 %285, label %270, label %286, !dbg !1758

286:                                              ; preds = %282
    #dbg_value(i32 4, !1567, !DIExpression(), !1745)
  %287 = getelementptr inbounds nuw i8, ptr addrspace(271) %267, i32 16, !dbg !1747
  %288 = load i32, ptr addrspace(271) %287, align 4, !dbg !1747
  %289 = icmp eq i32 %288, 5, !dbg !1759
  br i1 %289, label %270, label %290, !dbg !1760

290:                                              ; preds = %286
    #dbg_value(i32 5, !1567, !DIExpression(), !1745)
  %291 = getelementptr inbounds nuw i8, ptr addrspace(271) %267, i32 20, !dbg !1747
  %292 = load i32, ptr addrspace(271) %291, align 4, !dbg !1747
  %293 = icmp eq i32 %292, 5, !dbg !1761
  br i1 %293, label %270, label %294, !dbg !1762

294:                                              ; preds = %290
    #dbg_value(i32 6, !1567, !DIExpression(), !1745)
  %295 = getelementptr inbounds nuw i8, ptr addrspace(271) %267, i32 24, !dbg !1747
  %296 = load i32, ptr addrspace(271) %295, align 4, !dbg !1747
  %297 = icmp eq i32 %296, 5, !dbg !1763
  br i1 %297, label %270, label %298, !dbg !1764

298:                                              ; preds = %294
    #dbg_value(i32 7, !1567, !DIExpression(), !1745)
  %299 = getelementptr inbounds nuw i8, ptr addrspace(271) %267, i32 28, !dbg !1747
  %300 = load i32, ptr addrspace(271) %299, align 4, !dbg !1747
  %301 = icmp eq i32 %300, 5, !dbg !1765
  br i1 %301, label %270, label %302, !dbg !1766

302:                                              ; preds = %270, %298
  %303 = phi i32 [ %273, %270 ], [ 0, %298 ], !dbg !1745
  %304 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 44, !dbg !1767
  store i32 %303, ptr addrspace(271) %304, align 4, !dbg !1768
    #dbg_value(ptr %0, !1564, !DIExpression(), !1769)
    #dbg_value(i32 4, !1565, !DIExpression(), !1769)
    #dbg_value(i32 0, !1567, !DIExpression(), !1769)
  %305 = load ptr addrspace(271), ptr @gSaveData, align 4
  %306 = getelementptr inbounds nuw i8, ptr addrspace(271) %305, i32 5644
  %307 = load i32, ptr %0, align 4
  %308 = icmp slt i32 %307, 2
  %309 = select i1 %308, i32 %307, i32 0
  %310 = getelementptr inbounds [8 x i32], ptr addrspace(271) %306, i32 %309
  %311 = load i32, ptr addrspace(271) %310, align 4, !dbg !1771
  %312 = icmp eq i32 %311, 4, !dbg !1772
  br i1 %312, label %313, label %317, !dbg !1773

313:                                              ; preds = %341, %337, %333, %329, %325, %321, %317, %302
  %314 = phi i64 [ 0, %302 ], [ 1, %317 ], [ 2, %321 ], [ 3, %325 ], [ 4, %329 ], [ 5, %333 ], [ 6, %337 ], [ 7, %341 ]
  %315 = getelementptr inbounds nuw i32, ptr @__const.BtlInput_GetKeyMask.padBit, i64 %314, !dbg !1774
  %316 = load i32, ptr %315, align 4, !dbg !1775
  br label %345, !dbg !1776

317:                                              ; preds = %302
    #dbg_value(i32 1, !1567, !DIExpression(), !1769)
  %318 = getelementptr inbounds nuw i8, ptr addrspace(271) %310, i32 4, !dbg !1771
  %319 = load i32, ptr addrspace(271) %318, align 4, !dbg !1771
  %320 = icmp eq i32 %319, 4, !dbg !1777
  br i1 %320, label %313, label %321, !dbg !1778

321:                                              ; preds = %317
    #dbg_value(i32 2, !1567, !DIExpression(), !1769)
  %322 = getelementptr inbounds nuw i8, ptr addrspace(271) %310, i32 8, !dbg !1771
  %323 = load i32, ptr addrspace(271) %322, align 4, !dbg !1771
  %324 = icmp eq i32 %323, 4, !dbg !1779
  br i1 %324, label %313, label %325, !dbg !1780

325:                                              ; preds = %321
    #dbg_value(i32 3, !1567, !DIExpression(), !1769)
  %326 = getelementptr inbounds nuw i8, ptr addrspace(271) %310, i32 12, !dbg !1771
  %327 = load i32, ptr addrspace(271) %326, align 4, !dbg !1771
  %328 = icmp eq i32 %327, 4, !dbg !1781
  br i1 %328, label %313, label %329, !dbg !1782

329:                                              ; preds = %325
    #dbg_value(i32 4, !1567, !DIExpression(), !1769)
  %330 = getelementptr inbounds nuw i8, ptr addrspace(271) %310, i32 16, !dbg !1771
  %331 = load i32, ptr addrspace(271) %330, align 4, !dbg !1771
  %332 = icmp eq i32 %331, 4, !dbg !1783
  br i1 %332, label %313, label %333, !dbg !1784

333:                                              ; preds = %329
    #dbg_value(i32 5, !1567, !DIExpression(), !1769)
  %334 = getelementptr inbounds nuw i8, ptr addrspace(271) %310, i32 20, !dbg !1771
  %335 = load i32, ptr addrspace(271) %334, align 4, !dbg !1771
  %336 = icmp eq i32 %335, 4, !dbg !1785
  br i1 %336, label %313, label %337, !dbg !1786

337:                                              ; preds = %333
    #dbg_value(i32 6, !1567, !DIExpression(), !1769)
  %338 = getelementptr inbounds nuw i8, ptr addrspace(271) %310, i32 24, !dbg !1771
  %339 = load i32, ptr addrspace(271) %338, align 4, !dbg !1771
  %340 = icmp eq i32 %339, 4, !dbg !1787
  br i1 %340, label %313, label %341, !dbg !1788

341:                                              ; preds = %337
    #dbg_value(i32 7, !1567, !DIExpression(), !1769)
  %342 = getelementptr inbounds nuw i8, ptr addrspace(271) %310, i32 28, !dbg !1771
  %343 = load i32, ptr addrspace(271) %342, align 4, !dbg !1771
  %344 = icmp eq i32 %343, 4, !dbg !1789
  br i1 %344, label %313, label %345, !dbg !1790

345:                                              ; preds = %313, %341
  %346 = phi i32 [ %316, %313 ], [ 0, %341 ], !dbg !1769
  %347 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 64, !dbg !1791
  store i32 %346, ptr addrspace(271) %347, align 4, !dbg !1792
  %348 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 60, !dbg !1793
  store i32 4, ptr addrspace(271) %348, align 4, !dbg !1794
  %349 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 68, !dbg !1795
  store i32 6, ptr addrspace(271) %349, align 4, !dbg !1796
  %350 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 24, !dbg !1797
  store i32 16, ptr addrspace(271) %350, align 4, !dbg !1798
  %351 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 28, !dbg !1799
  store i32 64, ptr addrspace(271) %351, align 4, !dbg !1800
  %352 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 32, !dbg !1801
  store i32 128, ptr addrspace(271) %352, align 4, !dbg !1802
  %353 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 36, !dbg !1803
  store i32 32, ptr addrspace(271) %353, align 4, !dbg !1804
  %354 = or i32 %89, %45, !dbg !1805
  %355 = or i32 %354, %132, !dbg !1806
  %356 = or i32 %355, %174, !dbg !1807
  %357 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 88, !dbg !1808
  store i32 %356, ptr addrspace(271) %357, align 4, !dbg !1809
  %358 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 100, !dbg !1810
  store i32 1, ptr addrspace(271) %358, align 4, !dbg !1811
  %359 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 72, !dbg !1812
  store i32 8388608, ptr addrspace(271) %359, align 4, !dbg !1813
  %360 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 76, !dbg !1814
  store i32 4194304, ptr addrspace(271) %360, align 4, !dbg !1815
  %361 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 80, !dbg !1816
  store i32 1048576, ptr addrspace(271) %361, align 4, !dbg !1817
  %362 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 84, !dbg !1818
  store i32 2097152, ptr addrspace(271) %362, align 4, !dbg !1819
  %363 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 108, !dbg !1820
  store i32 8388608, ptr addrspace(271) %363, align 4, !dbg !1821
  %364 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 112, !dbg !1822
  store i32 4194304, ptr addrspace(271) %364, align 4, !dbg !1823
  %365 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 40, !dbg !1824
  store i32 1048576, ptr addrspace(271) %365, align 4, !dbg !1825
  %366 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 92, !dbg !1826
  store i32 0, ptr addrspace(271) %366, align 4, !dbg !1827
  %367 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 96, !dbg !1828
  store i32 0, ptr addrspace(271) %367, align 4, !dbg !1829
  %368 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 104, !dbg !1830
  store i32 %89, ptr addrspace(271) %368, align 4, !dbg !1831
  %369 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 48, !dbg !1832
  store i32 2097152, ptr addrspace(271) %369, align 4, !dbg !1833
  %370 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 116, !dbg !1834
  store i32 8192, ptr addrspace(271) %370, align 4, !dbg !1835
  %371 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 120, !dbg !1836
  store i32 16384, ptr addrspace(271) %371, align 4, !dbg !1837
  %372 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 124, !dbg !1838
  store i32 4096, ptr addrspace(271) %372, align 4, !dbg !1839
  %373 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 128, !dbg !1840
  store i32 32768, ptr addrspace(271) %373, align 4, !dbg !1841
  ret void, !dbg !1842
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @BtlInput_Init(ptr noundef captures(none) %0) local_unnamed_addr #11 !dbg !1843 {
    #dbg_value(ptr %0, !1845, !DIExpression(), !1846)
  tail call void @BtlInput_BuildMaskTable(ptr noundef %0) #15, !dbg !1847
  ret void, !dbg !1848
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlInput_Sample(ptr noundef %0) local_unnamed_addr #7 !dbg !1849 {
  %2 = alloca i32, align 4, !DIAssignID !1915
    #dbg_assign(i1 poison, !1904, !DIExpression(), !1915, ptr %2, !DIExpression(), !1916)
  %3 = alloca i32, align 4, !DIAssignID !1917
    #dbg_assign(i1 poison, !1906, !DIExpression(), !1917, ptr %3, !DIExpression(), !1916)
    #dbg_value(ptr %0, !1851, !DIExpression(), !1918)
  %4 = tail call ptr @BtlChar_GetPad(ptr noundef %0) #14, !dbg !1919
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !1920
    #dbg_value(ptr addrspace(271) %5, !1852, !DIExpression(), !1918)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 1392, !dbg !1921
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !1922
    #dbg_value(ptr addrspace(271) %7, !1903, !DIExpression(), !1918)
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 384, !dbg !1923
  %9 = load i32, ptr addrspace(271) %8, align 16, !dbg !1924
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 132, !dbg !1925
  store i32 %9, ptr addrspace(271) %10, align 4, !dbg !1926
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 388, !dbg !1927
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !1928
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 136, !dbg !1929
  store i32 %12, ptr addrspace(271) %13, align 4, !dbg !1930
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 328, !dbg !1931
  %15 = load i32, ptr addrspace(271) %14, align 8, !dbg !1932
  store i32 %15, ptr addrspace(271) %7, align 4, !dbg !1933
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 304, !dbg !1934
  %17 = load float, ptr addrspace(271) %16, align 16, !dbg !1935
    #dbg_value(float %17, !27, !DIExpression(), !1936)
  %18 = fmul float %17, 5.000000e-01, !dbg !1938
  %19 = fadd float %18, 5.000000e-01, !dbg !1939
  %20 = fmul float %19, 2.540000e+02, !dbg !1940
  %21 = fptosi float %20 to i32, !dbg !1941
    #dbg_value(i32 %21, !28, !DIExpression(), !1936)
  %22 = tail call i32 @llvm.smax.i32(i32 %21, i32 0), !dbg !1942
    #dbg_value(i32 %22, !28, !DIExpression(), !1936)
  %23 = tail call i32 @llvm.umin.i32(i32 %22, i32 254), !dbg !1943
    #dbg_value(i32 %23, !28, !DIExpression(), !1936)
  %24 = trunc nuw i32 %23 to i8, !dbg !1944
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 4, !dbg !1945
  store i8 %24, ptr addrspace(271) %25, align 4, !dbg !1946
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 308, !dbg !1947
  %27 = load float, ptr addrspace(271) %26, align 4, !dbg !1947
    #dbg_value(float %27, !27, !DIExpression(), !1948)
  %28 = fmul float %27, 5.000000e-01, !dbg !1950
  %29 = fadd float %28, 5.000000e-01, !dbg !1951
  %30 = fmul float %29, 2.540000e+02, !dbg !1952
  %31 = fptosi float %30 to i32, !dbg !1953
    #dbg_value(i32 %31, !28, !DIExpression(), !1948)
  %32 = tail call i32 @llvm.smax.i32(i32 %31, i32 0), !dbg !1954
    #dbg_value(i32 %32, !28, !DIExpression(), !1948)
  %33 = tail call i32 @llvm.umin.i32(i32 %32, i32 254), !dbg !1955
    #dbg_value(i32 %33, !28, !DIExpression(), !1948)
  %34 = trunc nuw i32 %33 to i8, !dbg !1956
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 5, !dbg !1957
  store i8 %34, ptr addrspace(271) %35, align 1, !dbg !1958
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #16, !dbg !1959
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #16, !dbg !1959
  %36 = getelementptr inbounds nuw i8, ptr %0, i64 4728, !dbg !1960
  %37 = load i32, ptr %36, align 4, !dbg !1960
  %38 = icmp eq i32 %37, 0, !dbg !1961
  br i1 %38, label %39, label %102, !dbg !1962

39:                                               ; preds = %1
  %40 = load i32, ptr %0, align 4, !dbg !1963
  %41 = call i32 @Port_FusionControlPads(i32 noundef %40, ptr noundef nonnull %2, ptr noundef nonnull %3) #14, !dbg !1964
  %42 = icmp eq i32 %41, 0, !dbg !1965
  br i1 %42, label %102, label %43, !dbg !1966

43:                                               ; preds = %39
  %44 = load i32, ptr %2, align 4, !dbg !1967
  %45 = call ptr @Port_Pad(i32 noundef %44) #14, !dbg !1968
  %46 = addrspacecast ptr %45 to ptr addrspace(271), !dbg !1969
    #dbg_value(ptr addrspace(271) %46, !1907, !DIExpression(), !1970)
  %47 = load i32, ptr %3, align 4, !dbg !1971
  %48 = call ptr @Port_Pad(i32 noundef %47) #14, !dbg !1972
  %49 = addrspacecast ptr %48 to ptr addrspace(271), !dbg !1973
    #dbg_value(ptr addrspace(271) %49, !1910, !DIExpression(), !1970)
    #dbg_value(i32 1002224, !1911, !DIExpression(), !1970)
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 328, !dbg !1974
  %51 = load i32, ptr addrspace(271) %50, align 8, !dbg !1974
  %52 = and i32 %51, 1002224, !dbg !1975
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 328, !dbg !1976
  %54 = load i32, ptr addrspace(271) %53, align 8, !dbg !1976
  %55 = and i32 %54, -1002225, !dbg !1977
  %56 = or disjoint i32 %55, %52, !dbg !1978
  store i32 %56, ptr addrspace(271) %7, align 4, !dbg !1979
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 304, !dbg !1980
  %58 = load float, ptr addrspace(271) %57, align 16, !dbg !1981
    #dbg_value(float %58, !27, !DIExpression(), !1982)
  %59 = fmul float %58, 5.000000e-01, !dbg !1984
  %60 = fadd float %59, 5.000000e-01, !dbg !1985
  %61 = fmul float %60, 2.540000e+02, !dbg !1986
  %62 = fptosi float %61 to i32, !dbg !1987
    #dbg_value(i32 %62, !28, !DIExpression(), !1982)
  %63 = call i32 @llvm.smax.i32(i32 %62, i32 0), !dbg !1988
    #dbg_value(i32 %63, !28, !DIExpression(), !1982)
  %64 = call i32 @llvm.umin.i32(i32 %63, i32 254), !dbg !1989
    #dbg_value(i32 %64, !28, !DIExpression(), !1982)
  %65 = trunc nuw i32 %64 to i8, !dbg !1990
  store i8 %65, ptr addrspace(271) %25, align 4, !dbg !1991
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 308, !dbg !1992
  %67 = load float, ptr addrspace(271) %66, align 4, !dbg !1992
    #dbg_value(float %67, !27, !DIExpression(), !1993)
  %68 = fmul float %67, 5.000000e-01, !dbg !1995
  %69 = fadd float %68, 5.000000e-01, !dbg !1996
  %70 = fmul float %69, 2.540000e+02, !dbg !1997
  %71 = fptosi float %70 to i32, !dbg !1998
    #dbg_value(i32 %71, !28, !DIExpression(), !1993)
  %72 = call i32 @llvm.smax.i32(i32 %71, i32 0), !dbg !1999
    #dbg_value(i32 %72, !28, !DIExpression(), !1993)
  %73 = call i32 @llvm.umin.i32(i32 %72, i32 254), !dbg !2000
    #dbg_value(i32 %73, !28, !DIExpression(), !1993)
  %74 = trunc nuw i32 %73 to i8, !dbg !2001
  store i8 %74, ptr addrspace(271) %35, align 1, !dbg !2002
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 384, !dbg !2003
  %76 = load i32, ptr addrspace(271) %75, align 16, !dbg !2004
  store i32 %76, ptr addrspace(271) %10, align 4, !dbg !2005
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 388, !dbg !2006
  %78 = load i32, ptr addrspace(271) %77, align 4, !dbg !2007
  store i32 %78, ptr addrspace(271) %13, align 4, !dbg !2008
  %79 = call i32 @BtlAct_GetCurrent(ptr noundef nonnull %0) #14, !dbg !2009
    #dbg_value(i32 %79, !1913, !DIExpression(), !2010)
  %80 = call i32 @Port_Setting(ptr noundef nonnull @.str, i32 noundef 0) #14, !dbg !2011
  %81 = icmp eq i32 %80, 0, !dbg !2013
  br i1 %81, label %102, label %82, !dbg !2014

82:                                               ; preds = %43
  switch i32 %79, label %102 [
    i32 306, label %83
    i32 305, label %83
    i32 304, label %83
    i32 250, label %83
  ], !dbg !2015

83:                                               ; preds = %82, %82, %82, %82
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 304, !dbg !2016
  %85 = load float, ptr addrspace(271) %84, align 16, !dbg !2018
    #dbg_value(float %85, !27, !DIExpression(), !2019)
  %86 = fmul float %85, 5.000000e-01, !dbg !2021
  %87 = fadd float %86, 5.000000e-01, !dbg !2022
  %88 = fmul float %87, 2.540000e+02, !dbg !2023
  %89 = fptosi float %88 to i32, !dbg !2024
    #dbg_value(i32 %89, !28, !DIExpression(), !2019)
  %90 = call i32 @llvm.smax.i32(i32 %89, i32 0), !dbg !2025
    #dbg_value(i32 %90, !28, !DIExpression(), !2019)
  %91 = call i32 @llvm.umin.i32(i32 %90, i32 254), !dbg !2026
    #dbg_value(i32 %91, !28, !DIExpression(), !2019)
  %92 = trunc nuw i32 %91 to i8, !dbg !2027
  store i8 %92, ptr addrspace(271) %25, align 4, !dbg !2028
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 308, !dbg !2029
  %94 = load float, ptr addrspace(271) %93, align 4, !dbg !2029
    #dbg_value(float %94, !27, !DIExpression(), !2030)
  %95 = fmul float %94, 5.000000e-01, !dbg !2032
  %96 = fadd float %95, 5.000000e-01, !dbg !2033
  %97 = fmul float %96, 2.540000e+02, !dbg !2034
  %98 = fptosi float %97 to i32, !dbg !2035
    #dbg_value(i32 %98, !28, !DIExpression(), !2030)
  %99 = call i32 @llvm.smax.i32(i32 %98, i32 0), !dbg !2036
    #dbg_value(i32 %99, !28, !DIExpression(), !2030)
  %100 = call i32 @llvm.umin.i32(i32 %99, i32 254), !dbg !2037
    #dbg_value(i32 %100, !28, !DIExpression(), !2030)
  %101 = trunc nuw i32 %100 to i8, !dbg !2038
  store i8 %101, ptr addrspace(271) %35, align 1, !dbg !2039
  br label %102, !dbg !2040

102:                                              ; preds = %82, %43, %83, %39, %1
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #16, !dbg !2041
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #16, !dbg !2041
  %103 = call i32 @Port_NetActive() #14, !dbg !2042
  %104 = icmp eq i32 %103, 0, !dbg !2045
  br i1 %104, label %118, label %105, !dbg !2046

105:                                              ; preds = %102
  %106 = call ptr @Battle_GetWork() #14, !dbg !2047
  %107 = getelementptr inbounds nuw i8, ptr %106, i64 6640, !dbg !2048
  %108 = load i64, ptr %107, align 8, !dbg !2048
  %109 = and i64 %108, 16384, !dbg !2049
  %110 = icmp eq i64 %109, 0, !dbg !2050
  br i1 %110, label %118, label %111, !dbg !2051

111:                                              ; preds = %105
  %112 = call i32 @BtlPause_GetMenuPad() #14, !dbg !2052
  %113 = sext i32 %112 to i64, !dbg !2053
  %114 = getelementptr inbounds %struct.Pad, ptr @gPad, i64 %113, !dbg !2053
  %115 = addrspacecast ptr %114 to ptr addrspace(271), !dbg !2054
  %116 = icmp eq ptr addrspace(271) %5, %115, !dbg !2055
  br i1 %116, label %117, label %118, !dbg !2056

117:                                              ; preds = %111
  store i32 0, ptr addrspace(271) %7, align 4, !dbg !2057
  store i8 127, ptr addrspace(271) %25, align 4, !dbg !2059
  store i8 127, ptr addrspace(271) %35, align 1, !dbg !2060
  br label %118, !dbg !2061

118:                                              ; preds = %117, %111, %105, %102
  %119 = load i32, ptr %0, align 4, !dbg !2062
  %120 = load i32, ptr addrspace(271) %7, align 4, !dbg !2064
  %121 = call i32 @Port_FusionConsentInput(i32 noundef %119, i32 noundef %120, i32 noundef 4) #14, !dbg !2065
  store i32 %121, ptr addrspace(271) %7, align 4, !dbg !2066
  %122 = load i32, ptr %0, align 4, !dbg !2067
  %123 = call i32 @Port_AssistInput(i32 noundef %122, i32 noundef %121, i32 noundef 4) #14, !dbg !2068
  store i32 %123, ptr addrspace(271) %7, align 4, !dbg !2069
  call void @BtlInput_BuildRecord(ptr noundef nonnull %0) #15, !dbg !2070
  ret void, !dbg !2071
}

; Function Attrs: noimplicitfloat
declare !dbg !2072 dso_local ptr @BtlChar_GetPad(ptr noundef) local_unnamed_addr #8

; Function Attrs: noimplicitfloat
declare !dbg !2076 dso_local i32 @Port_FusionControlPads(i32 noundef, ptr noundef, ptr noundef) local_unnamed_addr #8

; Function Attrs: noimplicitfloat
declare !dbg !2080 dso_local ptr @Port_Pad(i32 noundef) local_unnamed_addr #8

; Function Attrs: noimplicitfloat
declare !dbg !2083 dso_local i32 @BtlAct_GetCurrent(ptr noundef) local_unnamed_addr #8

; Function Attrs: noimplicitfloat
declare !dbg !2086 dso_local i32 @Port_Setting(ptr noundef, i32 noundef) local_unnamed_addr #8

; Function Attrs: noimplicitfloat
declare !dbg !2091 dso_local i32 @Port_NetActive() local_unnamed_addr #8

; Function Attrs: noimplicitfloat
declare !dbg !2094 dso_local i32 @BtlPause_GetMenuPad() local_unnamed_addr #8

; Function Attrs: noimplicitfloat
declare !dbg !2095 dso_local i32 @Port_FusionConsentInput(i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #8

; Function Attrs: noimplicitfloat
declare !dbg !2098 dso_local i32 @Port_AssistInput(i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #8

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlInput_Update(ptr noundef %0) local_unnamed_addr #7 !dbg !2099 {
  %2 = alloca [2 x i8], align 1, !DIAssignID !2118
    #dbg_assign(i1 poison, !2102, !DIExpression(), !2118, ptr %2, !DIExpression(), !2119)
  %3 = alloca i32, align 4, !DIAssignID !2120
    #dbg_assign(i1 poison, !2103, !DIExpression(), !2120, ptr %3, !DIExpression(), !2119)
  %4 = alloca i32, align 4, !DIAssignID !2121
    #dbg_assign(i1 poison, !2104, !DIExpression(), !2121, ptr %4, !DIExpression(), !2119)
    #dbg_value(ptr %0, !2101, !DIExpression(), !2119)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #16, !dbg !2122
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #16, !dbg !2123
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #16, !dbg !2124
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 1392, !dbg !2125
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !2126
    #dbg_value(ptr addrspace(271) %6, !2105, !DIExpression(), !2119)
  %7 = tail call ptr @BtlChar_GetPad(ptr noundef %0) #14, !dbg !2127
  call void @BtlInput_Fetch(ptr noundef %0, ptr noundef nonnull %3, ptr noundef nonnull %4, ptr noundef nonnull %2) #15, !dbg !2128
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 460, !dbg !2129
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !2129
  %10 = load i32, ptr %3, align 4, !dbg !2130
  %11 = xor i32 %10, -1, !dbg !2131
  %12 = and i32 %9, %11, !dbg !2132
    #dbg_value(i32 %12, !2112, !DIExpression(), !2119)
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 508, !dbg !2133
  %14 = load float, ptr addrspace(271) %13, align 4, !dbg !2134
    #dbg_value(float %14, !2107, !DIExpression(), !2119)
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 512, !dbg !2135
  %16 = load float, ptr addrspace(271) %15, align 4, !dbg !2136
    #dbg_value(float %16, !2108, !DIExpression(), !2119)
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 492, !dbg !2137
  %18 = load float, ptr addrspace(271) %17, align 4, !dbg !2138
    #dbg_value(float %18, !2109, !DIExpression(), !2119)
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 496, !dbg !2139
  %20 = load float, ptr addrspace(271) %19, align 4, !dbg !2140
    #dbg_value(float %20, !2110, !DIExpression(), !2119)
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 476, !dbg !2141
  %22 = load i32, ptr addrspace(271) %21, align 4, !dbg !2141
  %23 = load i32, ptr %4, align 4, !dbg !2142
  %24 = xor i32 %23, -1, !dbg !2143
  %25 = and i32 %22, %24, !dbg !2144
    #dbg_value(i32 %25, !2114, !DIExpression(), !2119)
  %26 = xor i32 %9, -1, !dbg !2145
  %27 = and i32 %10, %26, !dbg !2146
    #dbg_value(i32 %27, !2111, !DIExpression(), !2119)
  %28 = call i32 asm "", "=r,0,~{dirflag},~{fpsr},~{flags}"(i32 %27) #17, !dbg !2147, !srcloc !2148
    #dbg_value(i32 %28, !2111, !DIExpression(), !2119)
  %29 = xor i32 %22, -1, !dbg !2149
  %30 = and i32 %23, %29, !dbg !2150
    #dbg_value(i32 %30, !2113, !DIExpression(), !2119)
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 500, !dbg !2151
  store float %18, ptr addrspace(271) %31, align 4, !dbg !2152
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 504, !dbg !2153
  store float %20, ptr addrspace(271) %32, align 4, !dbg !2154
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 516, !dbg !2155
  store float %14, ptr addrspace(271) %33, align 4, !dbg !2156
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 520, !dbg !2157
  store float %16, ptr addrspace(271) %34, align 4, !dbg !2158
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 468, !dbg !2159
  store i32 %28, ptr addrspace(271) %35, align 4, !dbg !2160
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 472, !dbg !2161
  store i32 %12, ptr addrspace(271) %36, align 4, !dbg !2162
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 484, !dbg !2163
  store i32 %30, ptr addrspace(271) %37, align 4, !dbg !2164
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 488, !dbg !2165
  store i32 %25, ptr addrspace(271) %38, align 4, !dbg !2166
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 464, !dbg !2167
  store i32 %9, ptr addrspace(271) %39, align 4, !dbg !2168
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 480, !dbg !2169
  store i32 %22, ptr addrspace(271) %40, align 4, !dbg !2170
  store i32 %10, ptr addrspace(271) %8, align 4, !dbg !2171
  store i32 %23, ptr addrspace(271) %21, align 4, !dbg !2172
  %41 = load i8, ptr %2, align 1, !dbg !2173
    #dbg_value(i8 %41, !46, !DIExpression(), !2174)
  %42 = uitofp i8 %41 to float, !dbg !2176
  %43 = fmul float %42, 0x3F70204080000000, !dbg !2177
  %44 = fmul float %43, 2.000000e+00, !dbg !2178
  %45 = fadd float %44, -1.000000e+00, !dbg !2179
  store float %45, ptr addrspace(271) %13, align 4, !dbg !2180
  %46 = getelementptr inbounds nuw i8, ptr %2, i64 1, !dbg !2181
  %47 = load i8, ptr %46, align 1, !dbg !2181
    #dbg_value(i8 %47, !46, !DIExpression(), !2182)
  %48 = uitofp i8 %47 to float, !dbg !2184
  %49 = fmul float %48, 0x3F70204080000000, !dbg !2185
  %50 = fmul float %49, 2.000000e+00, !dbg !2186
  %51 = fadd float %50, -1.000000e+00, !dbg !2187
  store float %51, ptr addrspace(271) %15, align 4, !dbg !2188
  %52 = call i32 @BtlChars_IsTimeStopped() #14, !dbg !2189
  %53 = icmp eq i32 %52, 0, !dbg !2191
  %54 = load float, ptr addrspace(271) %13, align 4, !dbg !2192
  br i1 %53, label %57, label %55, !dbg !2193

55:                                               ; preds = %1
  %56 = load float, ptr addrspace(271) %15, align 4, !dbg !2194
  br label %67, !dbg !2196

57:                                               ; preds = %1
  %58 = load float, ptr addrspace(271) %17, align 4, !dbg !2197
  %59 = fsub float %54, %58, !dbg !2199
  %60 = fmul float %59, 5.000000e-01, !dbg !2200
  %61 = fadd float %58, %60, !dbg !2201
  %62 = load float, ptr addrspace(271) %15, align 4, !dbg !2202
  %63 = load float, ptr addrspace(271) %19, align 4, !dbg !2203
  %64 = fsub float %62, %63, !dbg !2204
  %65 = fmul float %64, 5.000000e-01, !dbg !2205
  %66 = fadd float %63, %65, !dbg !2206
  br label %67

67:                                               ; preds = %57, %55
  %68 = phi float [ %61, %57 ], [ %54, %55 ], !dbg !2192
  %69 = phi float [ %66, %57 ], [ %56, %55 ], !dbg !2192
  store float %68, ptr addrspace(271) %17, align 4, !dbg !2192
  store float %69, ptr addrspace(271) %19, align 4, !dbg !2192
  %70 = fmul float %68, %68, !dbg !2207
  %71 = fmul float %69, %69, !dbg !2208
  %72 = fadd float %71, %70, !dbg !2209
  %73 = call float @Port_sqrtf(float noundef %72) #14, !dbg !2210
    #dbg_value(float %73, !2106, !DIExpression(), !2119)
  %74 = fcmp ogt float %73, 1.000000e+00, !dbg !2211
  br i1 %74, label %75, label %81, !dbg !2212

75:                                               ; preds = %67
  %76 = fdiv float 1.000000e+00, %73, !dbg !2213
    #dbg_value(float %76, !2115, !DIExpression(), !2214)
  %77 = load float, ptr addrspace(271) %17, align 4, !dbg !2215
  %78 = fmul float %76, %77, !dbg !2216
  store float %78, ptr addrspace(271) %17, align 4, !dbg !2217
  %79 = load float, ptr addrspace(271) %19, align 4, !dbg !2218
  %80 = fmul float %76, %79, !dbg !2219
  store float %80, ptr addrspace(271) %19, align 4, !dbg !2220
  br label %81, !dbg !2221

81:                                               ; preds = %75, %67
  %82 = load float, ptr addrspace(271) %13, align 4, !dbg !2222
  %83 = call float @llvm.fabs.f32(float %82), !dbg !2224
  %84 = fcmp ogt float %83, 0x3F847AE140000000, !dbg !2225
  br i1 %84, label %89, label %85, !dbg !2226

85:                                               ; preds = %81
  %86 = load float, ptr addrspace(271) %15, align 4, !dbg !2227
  %87 = call float @llvm.fabs.f32(float %86), !dbg !2228
  %88 = fcmp ogt float %87, 0x3F847AE140000000, !dbg !2229
  br i1 %88, label %89, label %105, !dbg !2230

89:                                               ; preds = %85, %81
  %90 = load float, ptr addrspace(271) %33, align 4, !dbg !2231
  %91 = call float @llvm.fabs.f32(float %90), !dbg !2232
  %92 = fcmp ogt float %91, 0x3F847AE140000000, !dbg !2233
  br i1 %92, label %97, label %93, !dbg !2234

93:                                               ; preds = %89
  %94 = load float, ptr addrspace(271) %34, align 4, !dbg !2235
  %95 = call float @llvm.fabs.f32(float %94), !dbg !2236
  %96 = fcmp ogt float %95, 0x3F847AE140000000, !dbg !2237
  br i1 %96, label %97, label %105, !dbg !2238

97:                                               ; preds = %93, %89
  %98 = load float, ptr addrspace(271) %15, align 4, !dbg !2239
  %99 = call float @Port_atan2f(float noundef %82, float noundef %98) #14, !dbg !2241
  %100 = load float, ptr addrspace(271) %33, align 4, !dbg !2242
  %101 = load float, ptr addrspace(271) %34, align 4, !dbg !2243
  %102 = call float @Port_atan2f(float noundef %100, float noundef %101) #14, !dbg !2244
  %103 = fsub float %99, %102, !dbg !2245
  %104 = call float @BtlUtil_WrapAngle(float noundef %103) #14, !dbg !2246
  br label %105, !dbg !2247

105:                                              ; preds = %85, %93, %97
  %106 = phi float [ %104, %97 ], [ 0.000000e+00, %93 ], [ 0.000000e+00, %85 ]
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 524, !dbg !2248
  store float %106, ptr addrspace(271) %107, align 4, !dbg !2248
  %108 = call i32 @BtlChars_IsTimeStopped() #14, !dbg !2249
  %109 = icmp eq i32 %108, 0, !dbg !2251
  br i1 %109, label %110, label %228, !dbg !2252

110:                                              ; preds = %105
  %111 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 528, !dbg !2253
  %112 = addrspacecast ptr addrspace(271) %111 to ptr, !dbg !2255
  %113 = load i32, ptr addrspace(271) %8, align 4, !dbg !2256
  %114 = load i32, ptr addrspace(271) %35, align 4, !dbg !2257
  %115 = load i32, ptr addrspace(271) %36, align 4, !dbg !2258
    #dbg_value(ptr %112, !231, !DIExpression(), !2259)
    #dbg_value(i32 %113, !232, !DIExpression(), !2259)
    #dbg_value(i32 %114, !233, !DIExpression(), !2259)
    #dbg_value(i32 %115, !234, !DIExpression(), !2259)
  %116 = getelementptr inbounds nuw i8, ptr %112, i64 128, !dbg !2261
  %117 = getelementptr inbounds nuw i8, ptr %112, i64 64, !dbg !2262
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(32) %116, ptr noundef nonnull align 1 dereferenceable(32) %117, i64 32, i1 false), !dbg !2263
    #dbg_value(i32 0, !235, !DIExpression(), !2259)
  %118 = getelementptr inbounds nuw i8, ptr %112, i64 96
  %119 = getelementptr inbounds nuw i8, ptr %112, i64 32
  br label %120, !dbg !2264

120:                                              ; preds = %166, %110
  %121 = phi i64 [ 0, %110 ], [ %167, %166 ]
    #dbg_value(i64 %121, !235, !DIExpression(), !2259)
  %122 = trunc nuw nsw i64 %121 to i32, !dbg !2265
  %123 = shl nuw i32 1, %122, !dbg !2265
    #dbg_value(i32 %123, !236, !DIExpression(), !2266)
  %124 = and i32 %123, %113, !dbg !2267
  %125 = getelementptr inbounds nuw i8, ptr %112, i64 %121, !dbg !2268
    #dbg_value(i32 %124, !210, !DIExpression(), !2269)
    #dbg_value(ptr %125, !211, !DIExpression(), !2269)
  %126 = icmp eq i32 %124, 0, !dbg !2271
  br i1 %126, label %135, label %127, !dbg !2272

127:                                              ; preds = %120
  %128 = load i8, ptr %125, align 1, !dbg !2273
  %129 = icmp slt i8 %128, 100, !dbg !2274
  br i1 %129, label %132, label %130, !dbg !2275

130:                                              ; preds = %127
  %131 = getelementptr inbounds nuw i8, ptr %119, i64 %121, !dbg !2276
    #dbg_value(i1 %126, !210, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !2277)
    #dbg_value(ptr %131, !211, !DIExpression(), !2277)
  br label %141, !dbg !2279

132:                                              ; preds = %127
  %133 = add nsw i8 %128, 1, !dbg !2280
  store i8 %133, ptr %125, align 1, !dbg !2281
  %134 = getelementptr inbounds nuw i8, ptr %119, i64 %121, !dbg !2276
    #dbg_value(i1 %126, !210, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !2277)
    #dbg_value(ptr %134, !211, !DIExpression(), !2277)
  br label %141, !dbg !2282

135:                                              ; preds = %120
  store i8 0, ptr %125, align 1, !dbg !2281
  %136 = getelementptr inbounds nuw i8, ptr %119, i64 %121, !dbg !2276
    #dbg_value(i1 %126, !210, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !2277)
    #dbg_value(ptr %136, !211, !DIExpression(), !2277)
  %137 = load i8, ptr %136, align 1, !dbg !2283
  %138 = icmp slt i8 %137, 100, !dbg !2284
  br i1 %138, label %139, label %144, !dbg !2285

139:                                              ; preds = %135
  %140 = add nsw i8 %137, 1, !dbg !2286
  br label %141, !dbg !2287

141:                                              ; preds = %139, %132, %130
  %142 = phi ptr [ %136, %139 ], [ %134, %132 ], [ %131, %130 ]
  %143 = phi i8 [ %140, %139 ], [ 0, %132 ], [ 0, %130 ]
  store i8 %143, ptr %142, align 1, !dbg !2288
  br label %144, !dbg !2289

144:                                              ; preds = %141, %135
  %145 = getelementptr inbounds nuw i8, ptr %117, i64 %121, !dbg !2290
    #dbg_value(!DIArgList(i32 %114, i64 %121), !210, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_constu, 18446744073709551615, DW_OP_xor, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !2291)
    #dbg_value(ptr %145, !211, !DIExpression(), !2291)
  %146 = and i32 %123, %114, !dbg !2293
  %147 = icmp eq i32 %146, 0, !dbg !2293
  br i1 %147, label %148, label %153, !dbg !2294

148:                                              ; preds = %144
  %149 = load i8, ptr %145, align 1, !dbg !2295
  %150 = icmp slt i8 %149, 100, !dbg !2296
  br i1 %150, label %151, label %155, !dbg !2297

151:                                              ; preds = %148
  %152 = add nsw i8 %149, 1, !dbg !2298
  br label %153, !dbg !2299

153:                                              ; preds = %151, %144
  %154 = phi i8 [ %152, %151 ], [ 0, %144 ]
  store i8 %154, ptr %145, align 1, !dbg !2300
  br label %155, !dbg !2301

155:                                              ; preds = %153, %148
  %156 = getelementptr inbounds nuw i8, ptr %118, i64 %121, !dbg !2302
    #dbg_value(!DIArgList(i32 %115, i64 %121), !210, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_constu, 18446744073709551615, DW_OP_xor, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !2303)
    #dbg_value(ptr %156, !211, !DIExpression(), !2303)
  %157 = and i32 %123, %115, !dbg !2305
  %158 = icmp eq i32 %157, 0, !dbg !2305
  br i1 %158, label %159, label %164, !dbg !2306

159:                                              ; preds = %155
  %160 = load i8, ptr %156, align 1, !dbg !2307
  %161 = icmp slt i8 %160, 100, !dbg !2308
  br i1 %161, label %162, label %166, !dbg !2309

162:                                              ; preds = %159
  %163 = add nsw i8 %160, 1, !dbg !2310
  br label %164, !dbg !2311

164:                                              ; preds = %162, %155
  %165 = phi i8 [ %163, %162 ], [ 0, %155 ]
  store i8 %165, ptr %156, align 1, !dbg !2312
  br label %166, !dbg !2313

166:                                              ; preds = %164, %159
  %167 = add nuw nsw i64 %121, 1, !dbg !2314
    #dbg_value(i64 %167, !235, !DIExpression(), !2259)
  %168 = icmp eq i64 %167, 32, !dbg !2315
  br i1 %168, label %169, label %120, !dbg !2316, !llvm.loop !2317

169:                                              ; preds = %166
  %170 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 688, !dbg !2320
  %171 = addrspacecast ptr addrspace(271) %170 to ptr, !dbg !2321
  %172 = load i32, ptr addrspace(271) %21, align 4, !dbg !2322
  %173 = load i32, ptr addrspace(271) %37, align 4, !dbg !2323
  %174 = load i32, ptr addrspace(271) %38, align 4, !dbg !2324
    #dbg_value(ptr %171, !231, !DIExpression(), !2325)
    #dbg_value(i32 %172, !232, !DIExpression(), !2325)
    #dbg_value(i32 %173, !233, !DIExpression(), !2325)
    #dbg_value(i32 %174, !234, !DIExpression(), !2325)
  %175 = getelementptr inbounds nuw i8, ptr %171, i64 128, !dbg !2327
  %176 = getelementptr inbounds nuw i8, ptr %171, i64 64, !dbg !2328
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(32) %175, ptr noundef nonnull align 1 dereferenceable(32) %176, i64 32, i1 false), !dbg !2329
    #dbg_value(i32 0, !235, !DIExpression(), !2325)
  %177 = getelementptr inbounds nuw i8, ptr %171, i64 96
  %178 = getelementptr inbounds nuw i8, ptr %171, i64 32
  br label %179, !dbg !2330

179:                                              ; preds = %225, %169
  %180 = phi i64 [ 0, %169 ], [ %226, %225 ]
    #dbg_value(i64 %180, !235, !DIExpression(), !2325)
  %181 = trunc nuw nsw i64 %180 to i32, !dbg !2331
  %182 = shl nuw i32 1, %181, !dbg !2331
    #dbg_value(i32 %182, !236, !DIExpression(), !2332)
  %183 = and i32 %182, %172, !dbg !2333
  %184 = getelementptr inbounds nuw i8, ptr %171, i64 %180, !dbg !2334
    #dbg_value(i32 %183, !210, !DIExpression(), !2335)
    #dbg_value(ptr %184, !211, !DIExpression(), !2335)
  %185 = icmp eq i32 %183, 0, !dbg !2337
  br i1 %185, label %194, label %186, !dbg !2338

186:                                              ; preds = %179
  %187 = load i8, ptr %184, align 1, !dbg !2339
  %188 = icmp slt i8 %187, 100, !dbg !2340
  br i1 %188, label %191, label %189, !dbg !2341

189:                                              ; preds = %186
  %190 = getelementptr inbounds nuw i8, ptr %178, i64 %180, !dbg !2342
    #dbg_value(i1 %185, !210, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !2343)
    #dbg_value(ptr %190, !211, !DIExpression(), !2343)
  br label %200, !dbg !2345

191:                                              ; preds = %186
  %192 = add nsw i8 %187, 1, !dbg !2346
  store i8 %192, ptr %184, align 1, !dbg !2347
  %193 = getelementptr inbounds nuw i8, ptr %178, i64 %180, !dbg !2342
    #dbg_value(i1 %185, !210, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !2343)
    #dbg_value(ptr %193, !211, !DIExpression(), !2343)
  br label %200, !dbg !2348

194:                                              ; preds = %179
  store i8 0, ptr %184, align 1, !dbg !2347
  %195 = getelementptr inbounds nuw i8, ptr %178, i64 %180, !dbg !2342
    #dbg_value(i1 %185, !210, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !2343)
    #dbg_value(ptr %195, !211, !DIExpression(), !2343)
  %196 = load i8, ptr %195, align 1, !dbg !2349
  %197 = icmp slt i8 %196, 100, !dbg !2350
  br i1 %197, label %198, label %203, !dbg !2351

198:                                              ; preds = %194
  %199 = add nsw i8 %196, 1, !dbg !2352
  br label %200, !dbg !2353

200:                                              ; preds = %198, %191, %189
  %201 = phi ptr [ %195, %198 ], [ %193, %191 ], [ %190, %189 ]
  %202 = phi i8 [ %199, %198 ], [ 0, %191 ], [ 0, %189 ]
  store i8 %202, ptr %201, align 1, !dbg !2354
  br label %203, !dbg !2355

203:                                              ; preds = %200, %194
  %204 = getelementptr inbounds nuw i8, ptr %176, i64 %180, !dbg !2356
    #dbg_value(!DIArgList(i32 %173, i64 %180), !210, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_constu, 18446744073709551615, DW_OP_xor, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !2357)
    #dbg_value(ptr %204, !211, !DIExpression(), !2357)
  %205 = and i32 %182, %173, !dbg !2359
  %206 = icmp eq i32 %205, 0, !dbg !2359
  br i1 %206, label %207, label %212, !dbg !2360

207:                                              ; preds = %203
  %208 = load i8, ptr %204, align 1, !dbg !2361
  %209 = icmp slt i8 %208, 100, !dbg !2362
  br i1 %209, label %210, label %214, !dbg !2363

210:                                              ; preds = %207
  %211 = add nsw i8 %208, 1, !dbg !2364
  br label %212, !dbg !2365

212:                                              ; preds = %210, %203
  %213 = phi i8 [ %211, %210 ], [ 0, %203 ]
  store i8 %213, ptr %204, align 1, !dbg !2366
  br label %214, !dbg !2367

214:                                              ; preds = %212, %207
  %215 = getelementptr inbounds nuw i8, ptr %177, i64 %180, !dbg !2368
    #dbg_value(!DIArgList(i32 %174, i64 %180), !210, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_constu, 18446744073709551615, DW_OP_xor, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !2369)
    #dbg_value(ptr %215, !211, !DIExpression(), !2369)
  %216 = and i32 %182, %174, !dbg !2371
  %217 = icmp eq i32 %216, 0, !dbg !2371
  br i1 %217, label %218, label %223, !dbg !2372

218:                                              ; preds = %214
  %219 = load i8, ptr %215, align 1, !dbg !2373
  %220 = icmp slt i8 %219, 100, !dbg !2374
  br i1 %220, label %221, label %225, !dbg !2375

221:                                              ; preds = %218
  %222 = add nsw i8 %219, 1, !dbg !2376
  br label %223, !dbg !2377

223:                                              ; preds = %221, %214
  %224 = phi i8 [ %222, %221 ], [ 0, %214 ]
  store i8 %224, ptr %215, align 1, !dbg !2378
  br label %225, !dbg !2379

225:                                              ; preds = %223, %218
  %226 = add nuw nsw i64 %180, 1, !dbg !2380
    #dbg_value(i64 %226, !235, !DIExpression(), !2325)
  %227 = icmp eq i64 %226, 32, !dbg !2381
  br i1 %227, label %228, label %179, !dbg !2382, !llvm.loop !2383

228:                                              ; preds = %225, %105
    #dbg_value(ptr %0, !2386, !DIExpression(), !2389)
  %229 = getelementptr inbounds nuw i8, ptr %0, i64 2328, !dbg !2391
  %230 = call ptr @memset(ptr noundef nonnull %229, i32 noundef 0, i32 noundef 30) #14, !dbg !2392
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #16, !dbg !2393
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #16, !dbg !2393
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #16, !dbg !2393
  ret void, !dbg !2394
}

; Function Attrs: noimplicitfloat
declare !dbg !2395 dso_local float @Port_sqrtf(float noundef) local_unnamed_addr #8

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.fabs.f32(float) #12

; Function Attrs: noimplicitfloat
declare !dbg !2398 dso_local float @BtlUtil_WrapAngle(float noundef) local_unnamed_addr #8

; Function Attrs: noimplicitfloat
declare !dbg !2401 dso_local float @Port_atan2f(float noundef, float noundef) local_unnamed_addr #8

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlInput_ClearFrameBits(ptr noundef %0) local_unnamed_addr #7 !dbg !2387 {
    #dbg_value(ptr %0, !2386, !DIExpression(), !2404)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 2328, !dbg !2405
  %3 = tail call ptr @memset(ptr noundef nonnull %2, i32 noundef 0, i32 noundef 30) #14, !dbg !2406
  ret void, !dbg !2407
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @BtlInput_Stub() local_unnamed_addr #0 !dbg !2408 {
  ret void, !dbg !2411
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @BtlInput_Push(ptr noundef captures(none) %0, i32 noundef %1, i32 noundef %2, ptr noundef readonly captures(none) %3) local_unnamed_addr #3 !dbg !2412 {
    #dbg_value(ptr %0, !2414, !DIExpression(), !2418)
    #dbg_value(i32 %1, !2415, !DIExpression(), !2418)
    #dbg_value(i32 %2, !2416, !DIExpression(), !2418)
    #dbg_value(ptr %3, !2417, !DIExpression(), !2418)
    #dbg_value(ptr %0, !305, !DIExpression(), !2419)
    #dbg_value(i32 %1, !306, !DIExpression(), !2419)
    #dbg_value(i32 %2, !307, !DIExpression(), !2419)
    #dbg_value(ptr %3, !308, !DIExpression(), !2419)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 1392, !dbg !2421
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !2422
    #dbg_value(ptr addrspace(271) %6, !309, !DIExpression(), !2419)
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 928, !dbg !2423
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !2423
  %9 = add nsw i32 %8, 1, !dbg !2424
  %10 = srem i32 %9, 8, !dbg !2425
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 932, !dbg !2426
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !2426
  %13 = icmp eq i32 %10, %12, !dbg !2427
  br i1 %13, label %32, label %14, !dbg !2428

14:                                               ; preds = %4
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 848, !dbg !2429
  %16 = getelementptr inbounds i32, ptr addrspace(271) %15, i32 %8, !dbg !2430
  store i32 %1, ptr addrspace(271) %16, align 4, !dbg !2431
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 880, !dbg !2432
  %18 = load i32, ptr addrspace(271) %7, align 4, !dbg !2433
  %19 = getelementptr inbounds i32, ptr addrspace(271) %17, i32 %18, !dbg !2434
  store i32 %2, ptr addrspace(271) %19, align 4, !dbg !2435
  %20 = load i8, ptr %3, align 1, !dbg !2436
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 912, !dbg !2437
  %22 = load i32, ptr addrspace(271) %7, align 4, !dbg !2438
  %23 = getelementptr inbounds [2 x i8], ptr addrspace(271) %21, i32 %22, !dbg !2439
  store i8 %20, ptr addrspace(271) %23, align 2, !dbg !2440
  %24 = getelementptr inbounds nuw i8, ptr %3, i64 1, !dbg !2441
  %25 = load i8, ptr %24, align 1, !dbg !2442
  %26 = load i32, ptr addrspace(271) %7, align 4, !dbg !2443
  %27 = getelementptr inbounds [2 x i8], ptr addrspace(271) %21, i32 %26, !dbg !2444
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 1, !dbg !2444
  store i8 %25, ptr addrspace(271) %28, align 1, !dbg !2445
  %29 = load i32, ptr addrspace(271) %7, align 4, !dbg !2446
  %30 = add nsw i32 %29, 1, !dbg !2447
  %31 = srem i32 %30, 8, !dbg !2448
  store i32 %31, ptr addrspace(271) %7, align 4, !dbg !2449
  br label %32, !dbg !2450

32:                                               ; preds = %4, %14
  ret void, !dbg !2451
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @BtlInput_Pop(ptr noundef captures(none) %0, ptr noundef writeonly captures(address_is_null) %1, ptr noundef writeonly captures(address_is_null) %2, ptr noundef writeonly captures(address_is_null) %3) local_unnamed_addr #3 !dbg !2452 {
    #dbg_value(ptr poison, !352, !DIExpression(DW_OP_LLVM_fragment, 0, 8), !2461)
    #dbg_value(ptr poison, !352, !DIExpression(DW_OP_LLVM_fragment, 8, 8), !2461)
    #dbg_value(ptr %0, !2454, !DIExpression(), !2463)
    #dbg_value(ptr %1, !2455, !DIExpression(), !2463)
    #dbg_value(ptr %2, !2456, !DIExpression(), !2463)
    #dbg_value(ptr %3, !2457, !DIExpression(), !2463)
    #dbg_value(ptr %0, !349, !DIExpression(), !2461)
    #dbg_value(ptr poison, !350, !DIExpression(), !2461)
    #dbg_value(ptr poison, !351, !DIExpression(), !2461)
    #dbg_value(ptr undef, !352, !DIExpression(), !2461)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 1392, !dbg !2464
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !2465
    #dbg_value(ptr addrspace(271) %6, !353, !DIExpression(), !2461)
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 928, !dbg !2466
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !2466
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 932, !dbg !2467
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !2467
  %11 = icmp eq i32 %8, %10, !dbg !2468
  br i1 %11, label %26, label %12, !dbg !2469

12:                                               ; preds = %4
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 848, !dbg !2470
  %14 = getelementptr inbounds i32, ptr addrspace(271) %13, i32 %10, !dbg !2471
  %15 = load i32, ptr addrspace(271) %14, align 4, !dbg !2472
    #dbg_value(i32 %15, !354, !DIExpression(), !2461)
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 880, !dbg !2473
  %17 = getelementptr inbounds i32, ptr addrspace(271) %16, i32 %10, !dbg !2474
  %18 = load i32, ptr addrspace(271) %17, align 4, !dbg !2475
    #dbg_value(i32 %18, !355, !DIExpression(), !2461)
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 912, !dbg !2476
  %20 = getelementptr inbounds [2 x i8], ptr addrspace(271) %19, i32 %10, !dbg !2477
  %21 = load i8, ptr addrspace(271) %20, align 2, !dbg !2478
    #dbg_value(i8 %21, !2458, !DIExpression(DW_OP_LLVM_fragment, 0, 8), !2463)
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 1, !dbg !2479
  %23 = load i8, ptr addrspace(271) %22, align 1, !dbg !2480
    #dbg_value(i8 %23, !2458, !DIExpression(DW_OP_LLVM_fragment, 8, 8), !2463)
    #dbg_value(i32 %15, !2459, !DIExpression(), !2463)
    #dbg_value(i32 %18, !2460, !DIExpression(), !2463)
  %24 = add nsw i32 %10, 1, !dbg !2481
  %25 = srem i32 %24, 8, !dbg !2482
  store i32 %25, ptr addrspace(271) %9, align 4, !dbg !2483
  br label %26, !dbg !2484

26:                                               ; preds = %4, %12
  %27 = phi i8 [ %23, %12 ], [ 127, %4 ], !dbg !2461
  %28 = phi i8 [ %21, %12 ], [ 127, %4 ], !dbg !2461
  %29 = phi i32 [ %15, %12 ], [ 0, %4 ], !dbg !2461
  %30 = phi i32 [ %18, %12 ], [ 0, %4 ], !dbg !2461
    #dbg_value(i32 %30, !2460, !DIExpression(), !2463)
    #dbg_value(i32 %29, !2459, !DIExpression(), !2463)
    #dbg_value(i8 %28, !2458, !DIExpression(DW_OP_LLVM_fragment, 0, 8), !2463)
    #dbg_value(i8 %27, !2458, !DIExpression(DW_OP_LLVM_fragment, 8, 8), !2463)
  %31 = icmp eq ptr %1, null, !dbg !2485
  br i1 %31, label %33, label %32, !dbg !2487

32:                                               ; preds = %26
  store i32 %29, ptr %1, align 4, !dbg !2488
  br label %33, !dbg !2490

33:                                               ; preds = %32, %26
  %34 = icmp eq ptr %2, null, !dbg !2491
  br i1 %34, label %36, label %35, !dbg !2493

35:                                               ; preds = %33
  store i32 %30, ptr %2, align 4, !dbg !2494
  br label %36, !dbg !2496

36:                                               ; preds = %35, %33
  %37 = icmp eq ptr %3, null, !dbg !2497
  br i1 %37, label %40, label %38, !dbg !2499

38:                                               ; preds = %36
  store i8 %28, ptr %3, align 1, !dbg !2500
  %39 = getelementptr inbounds nuw i8, ptr %3, i64 1, !dbg !2502
  store i8 %27, ptr %39, align 1, !dbg !2503
  br label %40, !dbg !2504

40:                                               ; preds = %38, %36
  ret void, !dbg !2505
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i32 -7, 8) i32 @BtlInput_GetQueued(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 !dbg !2506 {
    #dbg_value(ptr %0, !2510, !DIExpression(), !2512)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 1392, !dbg !2513
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !2514
    #dbg_value(ptr addrspace(271) %3, !2511, !DIExpression(), !2512)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 928, !dbg !2515
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !2515
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 932, !dbg !2516
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !2516
  %8 = add i32 %5, 8, !dbg !2517
  %9 = sub i32 %8, %7, !dbg !2518
  %10 = srem i32 %9, 8, !dbg !2519
  ret i32 %10, !dbg !2520
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i32 0, 2) i32 @BtlInput_IsPressed(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #6 !dbg !2521 {
    #dbg_value(ptr %0, !2525, !DIExpression(), !2527)
    #dbg_value(i32 %1, !2526, !DIExpression(), !2527)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 1860, !dbg !2528
  %4 = load i32, ptr %3, align 4, !dbg !2528
  %5 = and i32 %4, %1, !dbg !2529
  %6 = icmp ne i32 %5, 0, !dbg !2530
  %7 = zext i1 %6 to i32, !dbg !2531
  ret i32 %7, !dbg !2532
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i32 0, 2) i32 @BtlInput_IsHeldNotPrev(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #6 !dbg !2533 {
    #dbg_value(ptr %0, !2535, !DIExpression(), !2537)
    #dbg_value(i32 %1, !2536, !DIExpression(), !2537)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 1856, !dbg !2538
  %4 = load i32, ptr %3, align 4, !dbg !2538
  %5 = and i32 %4, %1, !dbg !2540
  %6 = icmp eq i32 %5, 0, !dbg !2541
  br i1 %6, label %7, label %13, !dbg !2542

7:                                                ; preds = %2
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 1852, !dbg !2543
  %9 = load i32, ptr %8, align 4, !dbg !2543
  %10 = and i32 %9, %1, !dbg !2544
  %11 = icmp ne i32 %10, 0, !dbg !2545
  %12 = zext i1 %11 to i32, !dbg !2546
  br label %13, !dbg !2547

13:                                               ; preds = %2, %7
  %14 = phi i32 [ %12, %7 ], [ 0, %2 ], !dbg !2537
  ret i32 %14, !dbg !2548
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i32 0, 2) i32 @BtlInput_IsHeld(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #6 !dbg !2549 {
    #dbg_value(ptr %0, !2551, !DIExpression(), !2553)
    #dbg_value(i32 %1, !2552, !DIExpression(), !2553)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 1852, !dbg !2554
  %4 = load i32, ptr %3, align 4, !dbg !2554
  %5 = and i32 %4, %1, !dbg !2555
  %6 = icmp ne i32 %5, 0, !dbg !2556
  %7 = zext i1 %6 to i32, !dbg !2557
  ret i32 %7, !dbg !2558
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i32 0, 2) i32 @BtlInput_IsReleased(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #6 !dbg !2559 {
    #dbg_value(ptr %0, !2561, !DIExpression(), !2563)
    #dbg_value(i32 %1, !2562, !DIExpression(), !2563)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 1864, !dbg !2564
  %4 = load i32, ptr %3, align 4, !dbg !2564
  %5 = and i32 %4, %1, !dbg !2565
  %6 = icmp ne i32 %5, 0, !dbg !2566
  %7 = zext i1 %6 to i32, !dbg !2567
  ret i32 %7, !dbg !2568
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i32 -128, 128) i32 @BtlInput_GetHeldFrames(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #6 !dbg !2569 {
    #dbg_value(ptr %0, !2571, !DIExpression(), !2573)
    #dbg_value(i32 %1, !2572, !DIExpression(), !2573)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 1920, !dbg !2574
  %4 = sext i32 %1 to i64, !dbg !2575
  %5 = getelementptr inbounds i8, ptr %3, i64 %4, !dbg !2575
  %6 = load i8, ptr %5, align 1, !dbg !2576
  %7 = sext i8 %6 to i32, !dbg !2577
  ret i32 %7, !dbg !2578
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i32 -128, 128) i32 @BtlInput_GetNotHeldFrames(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #6 !dbg !2579 {
    #dbg_value(ptr %0, !2581, !DIExpression(), !2583)
    #dbg_value(i32 %1, !2582, !DIExpression(), !2583)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 1952, !dbg !2584
  %4 = sext i32 %1 to i64, !dbg !2585
  %5 = getelementptr inbounds i8, ptr %3, i64 %4, !dbg !2585
  %6 = load i8, ptr %5, align 1, !dbg !2586
  %7 = sext i8 %6 to i32, !dbg !2587
  ret i32 %7, !dbg !2588
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i32 -128, 128) i32 @BtlInput_GetFramesSincePress(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #6 !dbg !2589 {
    #dbg_value(ptr %0, !2591, !DIExpression(), !2593)
    #dbg_value(i32 %1, !2592, !DIExpression(), !2593)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 1984, !dbg !2594
  %4 = sext i32 %1 to i64, !dbg !2595
  %5 = getelementptr inbounds i8, ptr %3, i64 %4, !dbg !2595
  %6 = load i8, ptr %5, align 1, !dbg !2596
  %7 = sext i8 %6 to i32, !dbg !2597
  ret i32 %7, !dbg !2598
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i32 -128, 128) i32 @BtlInput_GetFramesSinceRelease(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #6 !dbg !2599 {
    #dbg_value(ptr %0, !2601, !DIExpression(), !2603)
    #dbg_value(i32 %1, !2602, !DIExpression(), !2603)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 2016, !dbg !2604
  %4 = sext i32 %1 to i64, !dbg !2605
  %5 = getelementptr inbounds i8, ptr %3, i64 %4, !dbg !2605
  %6 = load i8, ptr %5, align 1, !dbg !2606
  %7 = sext i8 %6 to i32, !dbg !2607
  ret i32 %7, !dbg !2608
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i32 -128, 128) i32 @BtlInput_GetPrevFramesSincePress(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #6 !dbg !2609 {
    #dbg_value(ptr %0, !2611, !DIExpression(), !2613)
    #dbg_value(i32 %1, !2612, !DIExpression(), !2613)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 2048, !dbg !2614
  %4 = sext i32 %1 to i64, !dbg !2615
  %5 = getelementptr inbounds i8, ptr %3, i64 %4, !dbg !2615
  %6 = load i8, ptr %5, align 1, !dbg !2616
  %7 = sext i8 %6 to i32, !dbg !2617
  ret i32 %7, !dbg !2618
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i32 0, 2) i32 @BtlInput_IsCmdPressed(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #6 !dbg !2619 {
    #dbg_value(ptr %0, !2621, !DIExpression(), !2623)
    #dbg_value(i32 %1, !2622, !DIExpression(), !2623)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 1876, !dbg !2624
  %4 = load i32, ptr %3, align 4, !dbg !2624
  %5 = and i32 %4, %1, !dbg !2625
  %6 = icmp ne i32 %5, 0, !dbg !2626
  %7 = zext i1 %6 to i32, !dbg !2627
  ret i32 %7, !dbg !2628
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i32 0, 2) i32 @BtlInput_IsCmdHeld(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #6 !dbg !2629 {
    #dbg_value(ptr %0, !2631, !DIExpression(), !2633)
    #dbg_value(i32 %1, !2632, !DIExpression(), !2633)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 1868, !dbg !2634
  %4 = load i32, ptr %3, align 4, !dbg !2634
  %5 = and i32 %4, %1, !dbg !2635
  %6 = icmp ne i32 %5, 0, !dbg !2636
  %7 = zext i1 %6 to i32, !dbg !2637
  ret i32 %7, !dbg !2638
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i32 0, 2) i32 @BtlInput_IsCmdReleased(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #6 !dbg !2639 {
    #dbg_value(ptr %0, !2641, !DIExpression(), !2643)
    #dbg_value(i32 %1, !2642, !DIExpression(), !2643)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 1880, !dbg !2644
  %4 = load i32, ptr %3, align 4, !dbg !2644
  %5 = and i32 %4, %1, !dbg !2645
  %6 = icmp ne i32 %5, 0, !dbg !2646
  %7 = zext i1 %6 to i32, !dbg !2647
  ret i32 %7, !dbg !2648
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i32 -128, 128) i32 @BtlInput_GetCmdHeldFrames(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #6 !dbg !2649 {
    #dbg_value(ptr %0, !2651, !DIExpression(), !2653)
    #dbg_value(i32 %1, !2652, !DIExpression(), !2653)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 2080, !dbg !2654
  %4 = sext i32 %1 to i64, !dbg !2655
  %5 = getelementptr inbounds i8, ptr %3, i64 %4, !dbg !2655
  %6 = load i8, ptr %5, align 1, !dbg !2656
  %7 = sext i8 %6 to i32, !dbg !2657
  ret i32 %7, !dbg !2658
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i32 -128, 128) i32 @BtlInput_GetCmdNotHeldFrames(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #6 !dbg !2659 {
    #dbg_value(ptr %0, !2661, !DIExpression(), !2663)
    #dbg_value(i32 %1, !2662, !DIExpression(), !2663)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 2112, !dbg !2664
  %4 = sext i32 %1 to i64, !dbg !2665
  %5 = getelementptr inbounds i8, ptr %3, i64 %4, !dbg !2665
  %6 = load i8, ptr %5, align 1, !dbg !2666
  %7 = sext i8 %6 to i32, !dbg !2667
  ret i32 %7, !dbg !2668
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i32 -128, 128) i32 @BtlInput_GetCmdPrevFramesSincePress(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #6 !dbg !2669 {
    #dbg_value(ptr %0, !2671, !DIExpression(), !2673)
    #dbg_value(i32 %1, !2672, !DIExpression(), !2673)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 2208, !dbg !2674
  %4 = sext i32 %1 to i64, !dbg !2675
  %5 = getelementptr inbounds i8, ptr %3, i64 %4, !dbg !2675
  %6 = load i8, ptr %5, align 1, !dbg !2676
  %7 = sext i8 %6 to i32, !dbg !2677
  ret i32 %7, !dbg !2678
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @BtlInput_SetFrameBit(ptr noundef captures(none) %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #3 !dbg !2679 {
    #dbg_value(ptr %0, !2683, !DIExpression(), !2688)
    #dbg_value(i32 %1, !2684, !DIExpression(), !2688)
    #dbg_value(i32 %2, !2685, !DIExpression(), !2688)
    #dbg_value(i32 %1, !2686, !DIExpression(DW_OP_constu, 3, DW_OP_shra, DW_OP_stack_value), !2688)
  %4 = and i32 %1, 7, !dbg !2689
    #dbg_value(i32 %4, !2687, !DIExpression(), !2688)
  %5 = icmp ne i32 %2, 0, !dbg !2690
  %6 = zext i1 %5 to i32, !dbg !2691
    #dbg_value(i32 %6, !2685, !DIExpression(), !2688)
  %7 = shl nuw nsw i32 1, %4, !dbg !2692
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 2328, !dbg !2693
  %9 = ashr i32 %1, 2, !dbg !2694
  %10 = and i32 %9, -2, !dbg !2694
  %11 = or disjoint i32 %10, %6, !dbg !2695
  %12 = sext i32 %11 to i64, !dbg !2696
  %13 = getelementptr inbounds i8, ptr %8, i64 %12, !dbg !2696
  %14 = load i8, ptr %13, align 1, !dbg !2697
  %15 = trunc nuw i32 %7 to i8, !dbg !2698
  %16 = or i8 %14, %15, !dbg !2698
  store i8 %16, ptr %13, align 1, !dbg !2699
  ret void, !dbg !2700
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i32 0, 2) i32 @BtlInput_TestFrameBit(ptr noundef readonly captures(none) %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #6 !dbg !2701 {
    #dbg_value(ptr %0, !2705, !DIExpression(), !2711)
    #dbg_value(i32 %1, !2706, !DIExpression(), !2711)
    #dbg_value(i32 %2, !2707, !DIExpression(), !2711)
    #dbg_value(i32 %1, !2708, !DIExpression(DW_OP_constu, 3, DW_OP_shra, DW_OP_stack_value), !2711)
  %4 = and i32 %1, 7, !dbg !2712
    #dbg_value(i32 %4, !2709, !DIExpression(), !2711)
  %5 = icmp ne i32 %2, 0, !dbg !2713
  %6 = zext i1 %5 to i32, !dbg !2714
    #dbg_value(i32 %6, !2707, !DIExpression(), !2711)
    #dbg_value(!DIArgList(i32 1, i32 %4), !2710, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !2711)
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 2328, !dbg !2715
  %8 = ashr i32 %1, 2, !dbg !2716
  %9 = and i32 %8, -2, !dbg !2716
  %10 = or disjoint i32 %9, %6, !dbg !2717
  %11 = sext i32 %10 to i64, !dbg !2718
  %12 = getelementptr inbounds i8, ptr %7, i64 %11, !dbg !2718
  %13 = load i8, ptr %12, align 1, !dbg !2718
  %14 = zext i8 %13 to i32, !dbg !2718
  %15 = lshr i32 %14, %4, !dbg !2719
  %16 = and i32 %15, 1, !dbg !2719
  ret i32 %16, !dbg !2720
}

; Function Attrs: noimplicitfloat
declare !dbg !2721 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #8

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #7 !dbg !2724 {
    #dbg_value(ptr %0, !2726, !DIExpression(), !2731)
    #dbg_value(i32 %1, !2727, !DIExpression(), !2731)
    #dbg_value(i32 %2, !2728, !DIExpression(), !2731)
    #dbg_value(i32 %2, !2729, !DIExpression(DW_OP_lit0, DW_OP_eq, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !2731)
    #dbg_value(ptr %0, !2683, !DIExpression(), !2732)
    #dbg_value(i32 %1, !2684, !DIExpression(), !2732)
    #dbg_value(i32 %2, !2685, !DIExpression(), !2732)
    #dbg_value(i32 %1, !2686, !DIExpression(DW_OP_constu, 3, DW_OP_shra, DW_OP_stack_value), !2732)
  %4 = and i32 %1, 7, !dbg !2734
    #dbg_value(i32 %4, !2687, !DIExpression(), !2732)
  %5 = icmp ne i32 %2, 0, !dbg !2735
  %6 = zext i1 %5 to i32, !dbg !2736
    #dbg_value(i32 %6, !2685, !DIExpression(), !2732)
  %7 = shl nuw nsw i32 1, %4, !dbg !2737
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 2328, !dbg !2738
  %9 = ashr i32 %1, 2, !dbg !2739
  %10 = and i32 %9, -2, !dbg !2739
  %11 = or disjoint i32 %10, %6, !dbg !2740
  %12 = sext i32 %11 to i64, !dbg !2741
  %13 = getelementptr inbounds i8, ptr %8, i64 %12, !dbg !2741
  %14 = load i8, ptr %13, align 1, !dbg !2742
  %15 = trunc nuw i32 %7 to i8, !dbg !2743
  %16 = or i8 %14, %15, !dbg !2743
  store i8 %16, ptr %13, align 1, !dbg !2744
    #dbg_value(i32 0, !2730, !DIExpression(), !2731)
  switch i32 %1, label %1054 [
    i32 1, label %17
    i32 2, label %26
    i32 3, label %43
    i32 4, label %52
    i32 5, label %78
    i32 6, label %91
    i32 7, label %104
    i32 8, label %114
    i32 9, label %119
    i32 10, label %124
    i32 12, label %132
    i32 14, label %140
    i32 11, label %150
    i32 13, label %158
    i32 15, label %166
    i32 16, label %171
    i32 17, label %177
    i32 18, label %182
    i32 20, label %188
    i32 21, label %198
    i32 22, label %208
    i32 23, label %213
    i32 24, label %223
    i32 25, label %233
    i32 26, label %241
    i32 27, label %249
    i32 28, label %257
    i32 30, label %265
    i32 31, label %275
    i32 32, label %285
    i32 29, label %295
    i32 49, label %305
    i32 50, label %318
    i32 51, label %324
    i32 97, label %329
    i32 98, label %334
    i32 19, label %339
    i32 34, label %344
    i32 35, label %349
    i32 36, label %363
    i32 37, label %373
    i32 38, label %383
    i32 40, label %391
    i32 41, label %396
    i32 42, label %401
    i32 43, label %406
    i32 44, label %411
    i32 45, label %416
    i32 46, label %430
    i32 47, label %440
    i32 48, label %450
    i32 52, label %460
    i32 53, label %465
    i32 54, label %475
    i32 55, label %485
    i32 56, label %495
    i32 57, label %505
    i32 58, label %516
    i32 59, label %524
    i32 60, label %532
    i32 61, label %540
    i32 62, label %548
    i32 63, label %557
    i32 64, label %562
    i32 65, label %572
    i32 66, label %578
    i32 77, label %588
    i32 78, label %598
    i32 79, label %608
    i32 80, label %613
    i32 82, label %618
    i32 83, label %628
    i32 84, label %638
    i32 85, label %648
    i32 86, label %658
    i32 87, label %668
    i32 68, label %678
    i32 69, label %686
    i32 70, label %694
    i32 71, label %702
    i32 74, label %710
    i32 75, label %718
    i32 72, label %726
    i32 73, label %734
    i32 76, label %742
    i32 92, label %751
    i32 93, label %761
    i32 94, label %766
    i32 95, label %776
    i32 96, label %786
    i32 33, label %796
    i32 39, label %796
    i32 81, label %796
    i32 88, label %801
    i32 89, label %825
    i32 90, label %840
    i32 67, label %850
    i32 91, label %850
    i32 99, label %856
    i32 100, label %875
    i32 101, label %894
    i32 102, label %913
    i32 103, label %932
    i32 104, label %951
    i32 105, label %965
    i32 106, label %979
    i32 107, label %993
    i32 108, label %998
    i32 109, label %1006
    i32 110, label %1014
    i32 111, label %1022
    i32 112, label %1030
    i32 113, label %1038
    i32 114, label %1046
  ], !dbg !2745

17:                                               ; preds = %3
    #dbg_value(ptr %0, !2551, !DIExpression(), !2746)
    #dbg_value(i32 8192, !2552, !DIExpression(), !2746)
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 1852, !dbg !2750
  %19 = load i32, ptr %18, align 4, !dbg !2750
  %20 = and i32 %19, 8192, !dbg !2751
  %21 = icmp eq i32 %20, 0, !dbg !2751
  br i1 %21, label %22, label %1054, !dbg !2752

22:                                               ; preds = %17
    #dbg_value(ptr %0, !2551, !DIExpression(), !2753)
    #dbg_value(i32 240, !2552, !DIExpression(), !2753)
  %23 = and i32 %19, 240, !dbg !2756
  %24 = icmp ne i32 %23, 0, !dbg !2757
  %25 = zext i1 %24 to i32, !dbg !2758
    #dbg_value(i32 %25, !2730, !DIExpression(), !2731)
  br label %1054, !dbg !2759

26:                                               ; preds = %3
    #dbg_value(ptr %0, !2581, !DIExpression(), !2760)
    #dbg_value(i32 4, !2582, !DIExpression(), !2760)
  %27 = getelementptr inbounds nuw i8, ptr %0, i64 1956, !dbg !2763
  %28 = load i8, ptr %27, align 1, !dbg !2764
  %29 = icmp slt i8 %28, 3, !dbg !2765
  br i1 %29, label %1054, label %30, !dbg !2766

30:                                               ; preds = %26
    #dbg_value(ptr %0, !2581, !DIExpression(), !2767)
    #dbg_value(i32 5, !2582, !DIExpression(), !2767)
  %31 = getelementptr inbounds nuw i8, ptr %0, i64 1957, !dbg !2770
  %32 = load i8, ptr %31, align 1, !dbg !2771
  %33 = icmp slt i8 %32, 3, !dbg !2772
  br i1 %33, label %1054, label %34, !dbg !2773

34:                                               ; preds = %30
    #dbg_value(ptr %0, !2581, !DIExpression(), !2774)
    #dbg_value(i32 6, !2582, !DIExpression(), !2774)
  %35 = getelementptr inbounds nuw i8, ptr %0, i64 1958, !dbg !2777
  %36 = load i8, ptr %35, align 1, !dbg !2778
  %37 = icmp sgt i8 %36, 2, !dbg !2779
  br i1 %37, label %38, label %1054, !dbg !2780

38:                                               ; preds = %34
    #dbg_value(ptr %0, !2581, !DIExpression(), !2781)
    #dbg_value(i32 7, !2582, !DIExpression(), !2781)
  %39 = getelementptr inbounds nuw i8, ptr %0, i64 1959, !dbg !2783
  %40 = load i8, ptr %39, align 1, !dbg !2784
  %41 = icmp sgt i8 %40, 2, !dbg !2785
  %42 = zext i1 %41 to i32, !dbg !2786
  br label %1054, !dbg !2786

43:                                               ; preds = %3
    #dbg_value(ptr %0, !2551, !DIExpression(), !2787)
    #dbg_value(i32 8192, !2552, !DIExpression(), !2787)
  %44 = getelementptr inbounds nuw i8, ptr %0, i64 1852, !dbg !2790
  %45 = load i32, ptr %44, align 4, !dbg !2790
  %46 = and i32 %45, 8192, !dbg !2791
  %47 = icmp eq i32 %46, 0, !dbg !2791
  br i1 %47, label %48, label %1054, !dbg !2792

48:                                               ; preds = %43
    #dbg_value(ptr %0, !2631, !DIExpression(), !2793)
    #dbg_value(i32 1, !2632, !DIExpression(), !2793)
  %49 = getelementptr inbounds nuw i8, ptr %0, i64 1868, !dbg !2796
  %50 = load i32, ptr %49, align 4, !dbg !2796
  %51 = and i32 %50, 1, !dbg !2797
    #dbg_value(i32 %51, !2730, !DIExpression(), !2731)
  br label %1054, !dbg !2798

52:                                               ; preds = %3
    #dbg_value(ptr %0, !2551, !DIExpression(), !2799)
    #dbg_value(i32 240, !2552, !DIExpression(), !2799)
  %53 = getelementptr inbounds nuw i8, ptr %0, i64 1852, !dbg !2802
  %54 = load i32, ptr %53, align 4, !dbg !2802
  %55 = and i32 %54, 240, !dbg !2803
  %56 = icmp eq i32 %55, 0, !dbg !2804
  br i1 %56, label %1054, label %57, !dbg !2805

57:                                               ; preds = %52
  %58 = tail call float @BtlInput_GetStickTurnFromFacing(ptr noundef nonnull %0) #15, !dbg !2806
  %59 = tail call float @Port_fabsf(float noundef %58) #14, !dbg !2809
  %60 = fcmp ogt float %59, 0x3FE921FB40000000, !dbg !2810
  br i1 %60, label %61, label %71, !dbg !2811

61:                                               ; preds = %57
    #dbg_value(ptr %0, !2535, !DIExpression(), !2812)
    #dbg_value(i32 240, !2536, !DIExpression(), !2812)
  %62 = getelementptr inbounds nuw i8, ptr %0, i64 1856, !dbg !2815
  %63 = load i32, ptr %62, align 4, !dbg !2815
  %64 = and i32 %63, 240, !dbg !2816
  %65 = icmp eq i32 %64, 0, !dbg !2817
  br i1 %65, label %66, label %71, !dbg !2818

66:                                               ; preds = %61
  %67 = load i32, ptr %53, align 4, !dbg !2819
  %68 = and i32 %67, 240, !dbg !2820
  %69 = icmp ne i32 %68, 0, !dbg !2821
  %70 = zext i1 %69 to i32, !dbg !2822
  br label %71, !dbg !2823

71:                                               ; preds = %66, %61, %57
  %72 = phi i32 [ 0, %57 ], [ %70, %66 ], [ 0, %61 ], !dbg !2731
    #dbg_value(i32 %72, !2730, !DIExpression(), !2731)
  %73 = getelementptr inbounds nuw i8, ptr %0, i64 1916, !dbg !2824
  %74 = load float, ptr %73, align 4, !dbg !2824
  %75 = tail call float @Port_fabsf(float noundef %74) #14, !dbg !2826
  %76 = fcmp ogt float %75, 0x3FF78861A0000000, !dbg !2827
  br i1 %76, label %77, label %1054, !dbg !2828

77:                                               ; preds = %71
    #dbg_value(i32 1, !2730, !DIExpression(), !2731)
  br label %1054, !dbg !2829

78:                                               ; preds = %3
    #dbg_value(ptr %0, !2551, !DIExpression(), !2831)
    #dbg_value(i32 240, !2552, !DIExpression(), !2831)
  %79 = getelementptr inbounds nuw i8, ptr %0, i64 1852, !dbg !2834
  %80 = load i32, ptr %79, align 4, !dbg !2834
  %81 = and i32 %80, 240, !dbg !2835
  %82 = icmp eq i32 %81, 0, !dbg !2836
  br i1 %82, label %1054, label %83, !dbg !2837

83:                                               ; preds = %78
  %84 = tail call float @BtlInput_GetStickTurnFromFacing(ptr noundef nonnull %0) #15, !dbg !2838
  %85 = tail call float @Port_fabsf(float noundef %84) #14, !dbg !2841
  %86 = fcmp ogt float %85, 0x3FE921FB40000000, !dbg !2842
  br i1 %86, label %87, label %1054, !dbg !2843

87:                                               ; preds = %83
    #dbg_value(ptr %0, !2631, !DIExpression(), !2844)
    #dbg_value(i32 1, !2632, !DIExpression(), !2844)
  %88 = getelementptr inbounds nuw i8, ptr %0, i64 1868, !dbg !2847
  %89 = load i32, ptr %88, align 4, !dbg !2847
  %90 = and i32 %89, 1, !dbg !2848
    #dbg_value(i32 %90, !2730, !DIExpression(), !2731)
  br label %1054, !dbg !2849

91:                                               ; preds = %3
    #dbg_value(ptr %0, !2661, !DIExpression(), !2850)
    #dbg_value(i32 0, !2662, !DIExpression(), !2850)
  %92 = getelementptr inbounds nuw i8, ptr %0, i64 2112, !dbg !2853
  %93 = load i8, ptr %92, align 1, !dbg !2854
  %94 = icmp sgt i8 %93, 5, !dbg !2855
  %95 = getelementptr inbounds nuw i8, ptr %0, i64 1852
  %96 = load i32, ptr %95, align 4, !dbg !2856
  %97 = and i32 %96, 240, !dbg !2858
  %98 = icmp eq i32 %97, 0, !dbg !2858
  %99 = select i1 %94, i1 %98, i1 false, !dbg !2858
    #dbg_value(i1 %99, !2730, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !2731)
    #dbg_value(ptr %0, !2551, !DIExpression(), !2859)
    #dbg_value(i32 8192, !2552, !DIExpression(), !2859)
  %100 = and i32 %96, 8192, !dbg !2862
  %101 = icmp ne i32 %100, 0, !dbg !2862
  %102 = select i1 %101, i1 true, i1 %99, !dbg !2863
  %103 = zext i1 %102 to i32, !dbg !2863
  br label %1054, !dbg !2863

104:                                              ; preds = %3
    #dbg_value(ptr %0, !2551, !DIExpression(), !2864)
    #dbg_value(i32 512, !2552, !DIExpression(), !2864)
  %105 = getelementptr inbounds nuw i8, ptr %0, i64 1852, !dbg !2867
  %106 = load i32, ptr %105, align 4, !dbg !2867
  %107 = and i32 %106, 512, !dbg !2868
  %108 = icmp eq i32 %107, 0, !dbg !2868
  br i1 %108, label %109, label %1054, !dbg !2869

109:                                              ; preds = %104
    #dbg_value(ptr %0, !2525, !DIExpression(), !2870)
    #dbg_value(i32 2, !2526, !DIExpression(), !2870)
  %110 = getelementptr inbounds nuw i8, ptr %0, i64 1860, !dbg !2873
  %111 = load i32, ptr %110, align 4, !dbg !2873
  %112 = lshr i32 %111, 1, !dbg !2874
  %113 = and i32 %112, 1, !dbg !2874
    #dbg_value(i32 %113, !2730, !DIExpression(), !2731)
  br label %1054, !dbg !2875

114:                                              ; preds = %3
    #dbg_value(ptr %0, !2525, !DIExpression(), !2876)
    #dbg_value(i32 2048, !2526, !DIExpression(), !2876)
  %115 = getelementptr inbounds nuw i8, ptr %0, i64 1860, !dbg !2878
  %116 = load i32, ptr %115, align 4, !dbg !2878
  %117 = lshr i32 %116, 11, !dbg !2879
  %118 = and i32 %117, 1, !dbg !2879
    #dbg_value(i32 %118, !2730, !DIExpression(), !2731)
  br label %1054, !dbg !2880

119:                                              ; preds = %3
    #dbg_value(ptr %0, !2525, !DIExpression(), !2881)
    #dbg_value(i32 2048, !2526, !DIExpression(), !2881)
  %120 = getelementptr inbounds nuw i8, ptr %0, i64 1860, !dbg !2883
  %121 = load i32, ptr %120, align 4, !dbg !2883
  %122 = lshr i32 %121, 11, !dbg !2884
  %123 = and i32 %122, 1, !dbg !2884
    #dbg_value(i32 %123, !2730, !DIExpression(), !2731)
  br label %1054, !dbg !2885

124:                                              ; preds = %3
    #dbg_value(ptr %0, !2551, !DIExpression(), !2886)
    #dbg_value(i32 4096, !2552, !DIExpression(), !2886)
  %125 = getelementptr inbounds nuw i8, ptr %0, i64 1852, !dbg !2889
  %126 = load i32, ptr %125, align 4, !dbg !2889
  %127 = and i32 %126, 4096, !dbg !2890
  %128 = icmp eq i32 %127, 0, !dbg !2890
  br i1 %128, label %129, label %1054, !dbg !2891

129:                                              ; preds = %124
    #dbg_value(ptr %0, !2551, !DIExpression(), !2892)
    #dbg_value(i32 2048, !2552, !DIExpression(), !2892)
  %130 = lshr i32 %126, 11, !dbg !2895
  %131 = and i32 %130, 1, !dbg !2895
    #dbg_value(i32 %131, !2730, !DIExpression(), !2731)
  br label %1054, !dbg !2896

132:                                              ; preds = %3
    #dbg_value(ptr %0, !2551, !DIExpression(), !2897)
    #dbg_value(i32 2048, !2552, !DIExpression(), !2897)
  %133 = getelementptr inbounds nuw i8, ptr %0, i64 1852, !dbg !2900
  %134 = load i32, ptr %133, align 4, !dbg !2900
  %135 = and i32 %134, 2048, !dbg !2901
  %136 = icmp eq i32 %135, 0, !dbg !2901
  br i1 %136, label %137, label %1054, !dbg !2902

137:                                              ; preds = %132
    #dbg_value(ptr %0, !2551, !DIExpression(), !2903)
    #dbg_value(i32 4096, !2552, !DIExpression(), !2903)
  %138 = lshr i32 %134, 12, !dbg !2906
  %139 = and i32 %138, 1, !dbg !2906
    #dbg_value(i32 %139, !2730, !DIExpression(), !2731)
  br label %1054, !dbg !2907

140:                                              ; preds = %3
    #dbg_value(ptr %0, !2551, !DIExpression(), !2908)
    #dbg_value(i32 2048, !2552, !DIExpression(), !2908)
  %141 = getelementptr inbounds nuw i8, ptr %0, i64 1852, !dbg !2911
  %142 = load i32, ptr %141, align 4, !dbg !2911
  %143 = and i32 %142, 2048, !dbg !2912
  %144 = icmp eq i32 %143, 0, !dbg !2912
  br i1 %144, label %145, label %1054, !dbg !2913

145:                                              ; preds = %140
    #dbg_value(ptr %0, !2525, !DIExpression(), !2914)
    #dbg_value(i32 4096, !2526, !DIExpression(), !2914)
  %146 = getelementptr inbounds nuw i8, ptr %0, i64 1860, !dbg !2917
  %147 = load i32, ptr %146, align 4, !dbg !2917
  %148 = lshr i32 %147, 12, !dbg !2918
  %149 = and i32 %148, 1, !dbg !2918
    #dbg_value(i32 %149, !2730, !DIExpression(), !2731)
  br label %1054, !dbg !2919

150:                                              ; preds = %3
    #dbg_value(ptr %0, !2551, !DIExpression(), !2920)
    #dbg_value(i32 2048, !2552, !DIExpression(), !2920)
  %151 = getelementptr inbounds nuw i8, ptr %0, i64 1852, !dbg !2922
  %152 = load i32, ptr %151, align 4, !dbg !2922
  %153 = and i32 %152, 2048, !dbg !2923
  %154 = icmp eq i32 %153, 0, !dbg !2923
  br i1 %154, label %1054, label %155, !dbg !2924

155:                                              ; preds = %150
    #dbg_value(ptr %0, !2551, !DIExpression(), !2925)
    #dbg_value(i32 4096, !2552, !DIExpression(), !2925)
  %156 = lshr i32 %152, 12, !dbg !2927
  %157 = and i32 %156, 1, !dbg !2927
  br label %1054, !dbg !2928

158:                                              ; preds = %3
    #dbg_value(ptr %0, !2551, !DIExpression(), !2929)
    #dbg_value(i32 4096, !2552, !DIExpression(), !2929)
  %159 = getelementptr inbounds nuw i8, ptr %0, i64 1852, !dbg !2931
  %160 = load i32, ptr %159, align 4, !dbg !2931
  %161 = and i32 %160, 4096, !dbg !2932
  %162 = icmp eq i32 %161, 0, !dbg !2932
  br i1 %162, label %1054, label %163, !dbg !2933

163:                                              ; preds = %158
    #dbg_value(ptr %0, !2551, !DIExpression(), !2934)
    #dbg_value(i32 2048, !2552, !DIExpression(), !2934)
  %164 = lshr i32 %160, 11, !dbg !2936
  %165 = and i32 %164, 1, !dbg !2936
  br label %1054, !dbg !2937

166:                                              ; preds = %3
    #dbg_value(ptr %0, !2525, !DIExpression(), !2938)
    #dbg_value(i32 2097152, !2526, !DIExpression(), !2938)
  %167 = getelementptr inbounds nuw i8, ptr %0, i64 1860, !dbg !2940
  %168 = load i32, ptr %167, align 4, !dbg !2940
  %169 = lshr i32 %168, 21, !dbg !2941
  %170 = and i32 %169, 1, !dbg !2941
    #dbg_value(i32 %170, !2730, !DIExpression(), !2731)
  br label %1054, !dbg !2942

171:                                              ; preds = %3
    #dbg_value(ptr %0, !2551, !DIExpression(), !2943)
    #dbg_value(i32 2048, !2552, !DIExpression(), !2943)
  %172 = getelementptr inbounds nuw i8, ptr %0, i64 1852, !dbg !2945
  %173 = load i32, ptr %172, align 4, !dbg !2945
  %174 = lshr i32 %173, 11, !dbg !2946
  %175 = and i32 %174, 1, !dbg !2946
  %176 = xor i32 %175, 1, !dbg !2947
    #dbg_value(i32 %176, !2730, !DIExpression(), !2731)
  br label %1054, !dbg !2948

177:                                              ; preds = %3
    #dbg_value(ptr %0, !2525, !DIExpression(), !2949)
    #dbg_value(i32 4194304, !2526, !DIExpression(), !2949)
  %178 = getelementptr inbounds nuw i8, ptr %0, i64 1860, !dbg !2951
  %179 = load i32, ptr %178, align 4, !dbg !2951
  %180 = lshr i32 %179, 22, !dbg !2952
  %181 = and i32 %180, 1, !dbg !2952
    #dbg_value(i32 %181, !2730, !DIExpression(), !2731)
  br label %1054, !dbg !2953

182:                                              ; preds = %3
    #dbg_value(ptr %0, !2551, !DIExpression(), !2954)
    #dbg_value(i32 4096, !2552, !DIExpression(), !2954)
  %183 = getelementptr inbounds nuw i8, ptr %0, i64 1852, !dbg !2956
  %184 = load i32, ptr %183, align 4, !dbg !2956
  %185 = lshr i32 %184, 12, !dbg !2957
  %186 = and i32 %185, 1, !dbg !2957
  %187 = xor i32 %186, 1, !dbg !2958
    #dbg_value(i32 %187, !2730, !DIExpression(), !2731)
  br label %1054, !dbg !2959

188:                                              ; preds = %3
    #dbg_value(ptr %0, !2551, !DIExpression(), !2960)
    #dbg_value(i32 240, !2552, !DIExpression(), !2960)
  %189 = getelementptr inbounds nuw i8, ptr %0, i64 1852, !dbg !2963
  %190 = load i32, ptr %189, align 4, !dbg !2963
  %191 = and i32 %190, 240, !dbg !2964
  %192 = icmp eq i32 %191, 0, !dbg !2965
  br i1 %192, label %193, label %1054, !dbg !2966

193:                                              ; preds = %188
    #dbg_value(ptr %0, !2621, !DIExpression(), !2967)
    #dbg_value(i32 2, !2622, !DIExpression(), !2967)
  %194 = getelementptr inbounds nuw i8, ptr %0, i64 1876, !dbg !2970
  %195 = load i32, ptr %194, align 4, !dbg !2970
  %196 = lshr i32 %195, 1, !dbg !2971
  %197 = and i32 %196, 1, !dbg !2971
    #dbg_value(i32 %197, !2730, !DIExpression(), !2731)
  br label %1054, !dbg !2972

198:                                              ; preds = %3
    #dbg_value(ptr %0, !2551, !DIExpression(), !2973)
    #dbg_value(i32 240, !2552, !DIExpression(), !2973)
  %199 = getelementptr inbounds nuw i8, ptr %0, i64 1852, !dbg !2976
  %200 = load i32, ptr %199, align 4, !dbg !2976
  %201 = and i32 %200, 240, !dbg !2977
  %202 = icmp eq i32 %201, 0, !dbg !2978
  br i1 %202, label %1054, label %203, !dbg !2979

203:                                              ; preds = %198
    #dbg_value(ptr %0, !2621, !DIExpression(), !2980)
    #dbg_value(i32 2, !2622, !DIExpression(), !2980)
  %204 = getelementptr inbounds nuw i8, ptr %0, i64 1876, !dbg !2983
  %205 = load i32, ptr %204, align 4, !dbg !2983
  %206 = lshr i32 %205, 1, !dbg !2984
  %207 = and i32 %206, 1, !dbg !2984
    #dbg_value(i32 %207, !2730, !DIExpression(), !2731)
  br label %1054, !dbg !2985

208:                                              ; preds = %3
    #dbg_value(ptr %0, !2621, !DIExpression(), !2986)
    #dbg_value(i32 4, !2622, !DIExpression(), !2986)
  %209 = getelementptr inbounds nuw i8, ptr %0, i64 1876, !dbg !2988
  %210 = load i32, ptr %209, align 4, !dbg !2988
  %211 = lshr i32 %210, 2, !dbg !2989
  %212 = and i32 %211, 1, !dbg !2989
    #dbg_value(i32 %212, !2730, !DIExpression(), !2731)
  br label %1054, !dbg !2990

213:                                              ; preds = %3
    #dbg_value(ptr %0, !2551, !DIExpression(), !2991)
    #dbg_value(i32 240, !2552, !DIExpression(), !2991)
  %214 = getelementptr inbounds nuw i8, ptr %0, i64 1852, !dbg !2994
  %215 = load i32, ptr %214, align 4, !dbg !2994
  %216 = and i32 %215, 240, !dbg !2995
  %217 = icmp eq i32 %216, 0, !dbg !2996
  br i1 %217, label %218, label %1054, !dbg !2997

218:                                              ; preds = %213
    #dbg_value(ptr %0, !2631, !DIExpression(), !2998)
    #dbg_value(i32 8, !2632, !DIExpression(), !2998)
  %219 = getelementptr inbounds nuw i8, ptr %0, i64 1868, !dbg !3001
  %220 = load i32, ptr %219, align 4, !dbg !3001
  %221 = lshr i32 %220, 3, !dbg !3002
  %222 = and i32 %221, 1, !dbg !3002
    #dbg_value(i32 %222, !2730, !DIExpression(), !2731)
  br label %1054, !dbg !3003

223:                                              ; preds = %3
    #dbg_value(ptr %0, !2551, !DIExpression(), !3004)
    #dbg_value(i32 240, !2552, !DIExpression(), !3004)
  %224 = getelementptr inbounds nuw i8, ptr %0, i64 1852, !dbg !3007
  %225 = load i32, ptr %224, align 4, !dbg !3007
  %226 = and i32 %225, 240, !dbg !3008
  %227 = icmp eq i32 %226, 0, !dbg !3009
  br i1 %227, label %1054, label %228, !dbg !3010

228:                                              ; preds = %223
    #dbg_value(ptr %0, !2631, !DIExpression(), !3011)
    #dbg_value(i32 8, !2632, !DIExpression(), !3011)
  %229 = getelementptr inbounds nuw i8, ptr %0, i64 1868, !dbg !3014
  %230 = load i32, ptr %229, align 4, !dbg !3014
  %231 = lshr i32 %230, 3, !dbg !3015
  %232 = and i32 %231, 1, !dbg !3015
    #dbg_value(i32 %232, !2730, !DIExpression(), !2731)
  br label %1054, !dbg !3016

233:                                              ; preds = %3
    #dbg_value(ptr %0, !2621, !DIExpression(), !3017)
    #dbg_value(i32 65536, !2622, !DIExpression(), !3017)
  %234 = getelementptr inbounds nuw i8, ptr %0, i64 1876, !dbg !3019
  %235 = load i32, ptr %234, align 4, !dbg !3019
  %236 = and i32 %235, 65536, !dbg !3020
  %237 = icmp eq i32 %236, 0, !dbg !3020
  br i1 %237, label %1054, label %238, !dbg !3021

238:                                              ; preds = %233
    #dbg_value(ptr %0, !2621, !DIExpression(), !3022)
    #dbg_value(i32 536870912, !2622, !DIExpression(), !3022)
  %239 = lshr i32 %235, 29, !dbg !3024
  %240 = and i32 %239, 1, !dbg !3024
  br label %1054

241:                                              ; preds = %3
    #dbg_value(ptr %0, !2621, !DIExpression(), !3025)
    #dbg_value(i32 65536, !2622, !DIExpression(), !3025)
  %242 = getelementptr inbounds nuw i8, ptr %0, i64 1876, !dbg !3027
  %243 = load i32, ptr %242, align 4, !dbg !3027
  %244 = and i32 %243, 65536, !dbg !3028
  %245 = icmp eq i32 %244, 0, !dbg !3028
  br i1 %245, label %1054, label %246, !dbg !3029

246:                                              ; preds = %241
    #dbg_value(ptr %0, !2621, !DIExpression(), !3030)
    #dbg_value(i32 67108864, !2622, !DIExpression(), !3030)
  %247 = lshr i32 %243, 26, !dbg !3032
  %248 = and i32 %247, 1, !dbg !3032
  br label %1054

249:                                              ; preds = %3
    #dbg_value(ptr %0, !2621, !DIExpression(), !3033)
    #dbg_value(i32 65536, !2622, !DIExpression(), !3033)
  %250 = getelementptr inbounds nuw i8, ptr %0, i64 1876, !dbg !3035
  %251 = load i32, ptr %250, align 4, !dbg !3035
  %252 = and i32 %251, 65536, !dbg !3036
  %253 = icmp eq i32 %252, 0, !dbg !3036
  br i1 %253, label %1054, label %254, !dbg !3037

254:                                              ; preds = %249
    #dbg_value(ptr %0, !2621, !DIExpression(), !3038)
    #dbg_value(i32 134217728, !2622, !DIExpression(), !3038)
  %255 = lshr i32 %251, 27, !dbg !3040
  %256 = and i32 %255, 1, !dbg !3040
  br label %1054

257:                                              ; preds = %3
    #dbg_value(ptr %0, !2621, !DIExpression(), !3041)
    #dbg_value(i32 65536, !2622, !DIExpression(), !3041)
  %258 = getelementptr inbounds nuw i8, ptr %0, i64 1876, !dbg !3043
  %259 = load i32, ptr %258, align 4, !dbg !3043
  %260 = and i32 %259, 65536, !dbg !3044
  %261 = icmp eq i32 %260, 0, !dbg !3044
  br i1 %261, label %1054, label %262, !dbg !3045

262:                                              ; preds = %257
    #dbg_value(ptr %0, !2621, !DIExpression(), !3046)
    #dbg_value(i32 268435456, !2622, !DIExpression(), !3046)
  %263 = lshr i32 %259, 28, !dbg !3048
  %264 = and i32 %263, 1, !dbg !3048
  br label %1054

265:                                              ; preds = %3
    #dbg_value(ptr %0, !2621, !DIExpression(), !3049)
    #dbg_value(i32 16, !2622, !DIExpression(), !3049)
  %266 = getelementptr inbounds nuw i8, ptr %0, i64 1876, !dbg !3051
  %267 = load i32, ptr %266, align 4, !dbg !3051
  %268 = and i32 %267, 16, !dbg !3052
  %269 = icmp eq i32 %268, 0, !dbg !3052
  br i1 %269, label %1054, label %270, !dbg !3053

270:                                              ; preds = %265
    #dbg_value(ptr %0, !2551, !DIExpression(), !3054)
    #dbg_value(i32 64, !2552, !DIExpression(), !3054)
  %271 = getelementptr inbounds nuw i8, ptr %0, i64 1852, !dbg !3056
  %272 = load i32, ptr %271, align 4, !dbg !3056
  %273 = lshr i32 %272, 6, !dbg !3057
  %274 = and i32 %273, 1, !dbg !3057
  br label %1054

275:                                              ; preds = %3
    #dbg_value(ptr %0, !2621, !DIExpression(), !3058)
    #dbg_value(i32 16, !2622, !DIExpression(), !3058)
  %276 = getelementptr inbounds nuw i8, ptr %0, i64 1876, !dbg !3060
  %277 = load i32, ptr %276, align 4, !dbg !3060
  %278 = and i32 %277, 16, !dbg !3061
  %279 = icmp eq i32 %278, 0, !dbg !3061
  br i1 %279, label %1054, label %280, !dbg !3062

280:                                              ; preds = %275
    #dbg_value(ptr %0, !2551, !DIExpression(), !3063)
    #dbg_value(i32 128, !2552, !DIExpression(), !3063)
  %281 = getelementptr inbounds nuw i8, ptr %0, i64 1852, !dbg !3065
  %282 = load i32, ptr %281, align 4, !dbg !3065
  %283 = lshr i32 %282, 7, !dbg !3066
  %284 = and i32 %283, 1, !dbg !3066
  br label %1054

285:                                              ; preds = %3
    #dbg_value(ptr %0, !2621, !DIExpression(), !3067)
    #dbg_value(i32 16, !2622, !DIExpression(), !3067)
  %286 = getelementptr inbounds nuw i8, ptr %0, i64 1876, !dbg !3069
  %287 = load i32, ptr %286, align 4, !dbg !3069
  %288 = and i32 %287, 16, !dbg !3070
  %289 = icmp eq i32 %288, 0, !dbg !3070
  br i1 %289, label %1054, label %290, !dbg !3071

290:                                              ; preds = %285
    #dbg_value(ptr %0, !2551, !DIExpression(), !3072)
    #dbg_value(i32 16, !2552, !DIExpression(), !3072)
  %291 = getelementptr inbounds nuw i8, ptr %0, i64 1852, !dbg !3074
  %292 = load i32, ptr %291, align 4, !dbg !3074
  %293 = lshr i32 %292, 4, !dbg !3075
  %294 = and i32 %293, 1, !dbg !3075
  br label %1054

295:                                              ; preds = %3
    #dbg_value(ptr %0, !2621, !DIExpression(), !3076)
    #dbg_value(i32 16, !2622, !DIExpression(), !3076)
  %296 = getelementptr inbounds nuw i8, ptr %0, i64 1876, !dbg !3078
  %297 = load i32, ptr %296, align 4, !dbg !3078
  %298 = and i32 %297, 16, !dbg !3079
  %299 = icmp eq i32 %298, 0, !dbg !3079
  br i1 %299, label %1054, label %300, !dbg !3080

300:                                              ; preds = %295
    #dbg_value(ptr %0, !2551, !DIExpression(), !3081)
    #dbg_value(i32 32, !2552, !DIExpression(), !3081)
  %301 = getelementptr inbounds nuw i8, ptr %0, i64 1852, !dbg !3083
  %302 = load i32, ptr %301, align 4, !dbg !3083
  %303 = lshr i32 %302, 5, !dbg !3084
  %304 = and i32 %303, 1, !dbg !3084
  br label %1054

305:                                              ; preds = %3
    #dbg_value(ptr %0, !2551, !DIExpression(), !3085)
    #dbg_value(i32 240, !2552, !DIExpression(), !3085)
  %306 = getelementptr inbounds nuw i8, ptr %0, i64 1852, !dbg !3088
  %307 = load i32, ptr %306, align 4, !dbg !3088
  %308 = and i32 %307, 240, !dbg !3089
  %309 = icmp ne i32 %308, 0, !dbg !3090
    #dbg_value(ptr %0, !2551, !DIExpression(), !3091)
    #dbg_value(i32 512, !2552, !DIExpression(), !3091)
  %310 = and i32 %307, 512
  %311 = icmp eq i32 %310, 0
  %312 = and i1 %309, %311, !dbg !3095
  br i1 %312, label %313, label %1054, !dbg !3095

313:                                              ; preds = %305
    #dbg_value(ptr %0, !2621, !DIExpression(), !3096)
    #dbg_value(i32 16, !2622, !DIExpression(), !3096)
  %314 = getelementptr inbounds nuw i8, ptr %0, i64 1876, !dbg !3099
  %315 = load i32, ptr %314, align 4, !dbg !3099
  %316 = lshr i32 %315, 4, !dbg !3100
  %317 = and i32 %316, 1, !dbg !3100
    #dbg_value(i32 %317, !2730, !DIExpression(), !2731)
  br label %1054, !dbg !3101

318:                                              ; preds = %3
    #dbg_value(ptr %0, !2631, !DIExpression(), !3102)
    #dbg_value(i32 16, !2632, !DIExpression(), !3102)
  %319 = getelementptr inbounds nuw i8, ptr %0, i64 1868, !dbg !3104
  %320 = load i32, ptr %319, align 4, !dbg !3104
  %321 = lshr i32 %320, 4, !dbg !3105
  %322 = and i32 %321, 1, !dbg !3105
  %323 = xor i32 %322, 1, !dbg !3106
    #dbg_value(i32 %323, !2730, !DIExpression(), !2731)
  br label %1054, !dbg !3107

324:                                              ; preds = %3
    #dbg_value(ptr %0, !2631, !DIExpression(), !3108)
    #dbg_value(i32 33554432, !2632, !DIExpression(), !3108)
  %325 = getelementptr inbounds nuw i8, ptr %0, i64 1868, !dbg !3110
  %326 = load i32, ptr %325, align 4, !dbg !3110
  %327 = lshr i32 %326, 25, !dbg !3111
  %328 = and i32 %327, 1, !dbg !3111
    #dbg_value(i32 %328, !2730, !DIExpression(), !2731)
  br label %1054, !dbg !3112

329:                                              ; preds = %3
    #dbg_value(ptr %0, !2551, !DIExpression(), !3113)
    #dbg_value(i32 256, !2552, !DIExpression(), !3113)
  %330 = getelementptr inbounds nuw i8, ptr %0, i64 1852, !dbg !3115
  %331 = load i32, ptr %330, align 4, !dbg !3115
  %332 = lshr i32 %331, 8, !dbg !3116
  %333 = and i32 %332, 1, !dbg !3116
    #dbg_value(i32 %333, !2730, !DIExpression(), !2731)
  br label %1054, !dbg !3117

334:                                              ; preds = %3
    #dbg_value(ptr %0, !2551, !DIExpression(), !3118)
    #dbg_value(i32 1024, !2552, !DIExpression(), !3118)
  %335 = getelementptr inbounds nuw i8, ptr %0, i64 1852, !dbg !3120
  %336 = load i32, ptr %335, align 4, !dbg !3120
  %337 = lshr i32 %336, 10, !dbg !3121
  %338 = and i32 %337, 1, !dbg !3121
    #dbg_value(i32 %338, !2730, !DIExpression(), !2731)
  br label %1054, !dbg !3122

339:                                              ; preds = %3
    #dbg_value(ptr %0, !2551, !DIExpression(), !3123)
    #dbg_value(i32 512, !2552, !DIExpression(), !3123)
  %340 = getelementptr inbounds nuw i8, ptr %0, i64 1852, !dbg !3125
  %341 = load i32, ptr %340, align 4, !dbg !3125
  %342 = lshr i32 %341, 9, !dbg !3126
  %343 = and i32 %342, 1, !dbg !3126
    #dbg_value(i32 %343, !2730, !DIExpression(), !2731)
  br label %1054, !dbg !3127

344:                                              ; preds = %3
    #dbg_value(ptr %0, !2631, !DIExpression(), !3128)
    #dbg_value(i32 16, !2632, !DIExpression(), !3128)
  %345 = getelementptr inbounds nuw i8, ptr %0, i64 1868, !dbg !3130
  %346 = load i32, ptr %345, align 4, !dbg !3130
  %347 = lshr i32 %346, 4, !dbg !3131
  %348 = and i32 %347, 1, !dbg !3131
    #dbg_value(i32 %348, !2730, !DIExpression(), !2731)
  br label %1054, !dbg !3132

349:                                              ; preds = %3
    #dbg_value(ptr %0, !2631, !DIExpression(), !3133)
    #dbg_value(i32 16, !2632, !DIExpression(), !3133)
  %350 = getelementptr inbounds nuw i8, ptr %0, i64 1868, !dbg !3135
  %351 = load i32, ptr %350, align 4, !dbg !3135
  %352 = and i32 %351, 16, !dbg !3136
  %353 = icmp eq i32 %352, 0, !dbg !3136
  br i1 %353, label %1054, label %354, !dbg !3137

354:                                              ; preds = %349
    #dbg_value(ptr %0, !2551, !DIExpression(), !3138)
    #dbg_value(i32 16, !2552, !DIExpression(), !3138)
  %355 = getelementptr inbounds nuw i8, ptr %0, i64 1852, !dbg !3140
  %356 = load i32, ptr %355, align 4, !dbg !3140
  %357 = and i32 %356, 16, !dbg !3141
  %358 = icmp eq i32 %357, 0, !dbg !3141
  br i1 %358, label %359, label %1054, !dbg !3142

359:                                              ; preds = %354
    #dbg_value(ptr %0, !2551, !DIExpression(), !3143)
    #dbg_value(i32 32, !2552, !DIExpression(), !3143)
  %360 = lshr i32 %356, 5, !dbg !3145
  %361 = and i32 %360, 1, !dbg !3145
  %362 = xor i32 %361, 1, !dbg !3146
  br label %1054

363:                                              ; preds = %3
    #dbg_value(ptr %0, !2631, !DIExpression(), !3147)
    #dbg_value(i32 16, !2632, !DIExpression(), !3147)
  %364 = getelementptr inbounds nuw i8, ptr %0, i64 1868, !dbg !3149
  %365 = load i32, ptr %364, align 4, !dbg !3149
  %366 = and i32 %365, 16, !dbg !3150
  %367 = icmp eq i32 %366, 0, !dbg !3150
  br i1 %367, label %1054, label %368, !dbg !3151

368:                                              ; preds = %363
    #dbg_value(ptr %0, !2551, !DIExpression(), !3152)
    #dbg_value(i32 16, !2552, !DIExpression(), !3152)
  %369 = getelementptr inbounds nuw i8, ptr %0, i64 1852, !dbg !3154
  %370 = load i32, ptr %369, align 4, !dbg !3154
  %371 = lshr i32 %370, 4, !dbg !3155
  %372 = and i32 %371, 1, !dbg !3155
  br label %1054

373:                                              ; preds = %3
    #dbg_value(ptr %0, !2631, !DIExpression(), !3156)
    #dbg_value(i32 16, !2632, !DIExpression(), !3156)
  %374 = getelementptr inbounds nuw i8, ptr %0, i64 1868, !dbg !3158
  %375 = load i32, ptr %374, align 4, !dbg !3158
  %376 = and i32 %375, 16, !dbg !3159
  %377 = icmp eq i32 %376, 0, !dbg !3159
  br i1 %377, label %1054, label %378, !dbg !3160

378:                                              ; preds = %373
    #dbg_value(ptr %0, !2551, !DIExpression(), !3161)
    #dbg_value(i32 32, !2552, !DIExpression(), !3161)
  %379 = getelementptr inbounds nuw i8, ptr %0, i64 1852, !dbg !3163
  %380 = load i32, ptr %379, align 4, !dbg !3163
  %381 = lshr i32 %380, 5, !dbg !3164
  %382 = and i32 %381, 1, !dbg !3164
  br label %1054

383:                                              ; preds = %3
    #dbg_value(ptr %0, !2525, !DIExpression(), !3165)
    #dbg_value(i32 16, !2526, !DIExpression(), !3165)
  %384 = getelementptr inbounds nuw i8, ptr %0, i64 1860, !dbg !3167
  %385 = load i32, ptr %384, align 4, !dbg !3167
  %386 = and i32 %385, 16, !dbg !3168
  %387 = icmp eq i32 %386, 0, !dbg !3168
  br i1 %387, label %1054, label %388, !dbg !3169

388:                                              ; preds = %383
    #dbg_value(ptr %0, !2525, !DIExpression(), !3170)
    #dbg_value(i32 8, !2526, !DIExpression(), !3170)
  %389 = lshr i32 %385, 3, !dbg !3172
  %390 = and i32 %389, 1, !dbg !3172
  br label %1054

391:                                              ; preds = %3
    #dbg_value(ptr %0, !2551, !DIExpression(), !3173)
    #dbg_value(i32 32, !2552, !DIExpression(), !3173)
  %392 = getelementptr inbounds nuw i8, ptr %0, i64 1852, !dbg !3175
  %393 = load i32, ptr %392, align 4, !dbg !3175
  %394 = lshr i32 %393, 5, !dbg !3176
  %395 = and i32 %394, 1, !dbg !3176
    #dbg_value(i32 %395, !2730, !DIExpression(), !2731)
  br label %1054, !dbg !3177

396:                                              ; preds = %3
    #dbg_value(ptr %0, !2551, !DIExpression(), !3178)
    #dbg_value(i32 16, !2552, !DIExpression(), !3178)
  %397 = getelementptr inbounds nuw i8, ptr %0, i64 1852, !dbg !3180
  %398 = load i32, ptr %397, align 4, !dbg !3180
  %399 = lshr i32 %398, 4, !dbg !3181
  %400 = and i32 %399, 1, !dbg !3181
    #dbg_value(i32 %400, !2730, !DIExpression(), !2731)
  br label %1054, !dbg !3182

401:                                              ; preds = %3
    #dbg_value(ptr %0, !2621, !DIExpression(), !3183)
    #dbg_value(i32 262144, !2622, !DIExpression(), !3183)
  %402 = getelementptr inbounds nuw i8, ptr %0, i64 1876, !dbg !3185
  %403 = load i32, ptr %402, align 4, !dbg !3185
  %404 = lshr i32 %403, 18, !dbg !3186
  %405 = and i32 %404, 1, !dbg !3186
    #dbg_value(i32 %405, !2730, !DIExpression(), !2731)
  br label %1054, !dbg !3187

406:                                              ; preds = %3
    #dbg_value(ptr %0, !2621, !DIExpression(), !3188)
    #dbg_value(i32 524288, !2622, !DIExpression(), !3188)
  %407 = getelementptr inbounds nuw i8, ptr %0, i64 1876, !dbg !3190
  %408 = load i32, ptr %407, align 4, !dbg !3190
  %409 = lshr i32 %408, 19, !dbg !3191
  %410 = and i32 %409, 1, !dbg !3191
    #dbg_value(i32 %410, !2730, !DIExpression(), !2731)
  br label %1054, !dbg !3192

411:                                              ; preds = %3
    #dbg_value(ptr %0, !2621, !DIExpression(), !3193)
    #dbg_value(i32 1048576, !2622, !DIExpression(), !3193)
  %412 = getelementptr inbounds nuw i8, ptr %0, i64 1876, !dbg !3195
  %413 = load i32, ptr %412, align 4, !dbg !3195
  %414 = lshr i32 %413, 20, !dbg !3196
  %415 = and i32 %414, 1, !dbg !3196
    #dbg_value(i32 %415, !2730, !DIExpression(), !2731)
  br label %1054, !dbg !3197

416:                                              ; preds = %3
    #dbg_value(ptr %0, !2551, !DIExpression(), !3198)
    #dbg_value(i32 32, !2552, !DIExpression(), !3198)
  %417 = getelementptr inbounds nuw i8, ptr %0, i64 1852, !dbg !3201
  %418 = load i32, ptr %417, align 4, !dbg !3201
  %419 = and i32 %418, 32, !dbg !3202
  %420 = icmp eq i32 %419, 0, !dbg !3202
  br i1 %420, label %1054, label %421, !dbg !3203

421:                                              ; preds = %416
    #dbg_value(ptr %0, !2571, !DIExpression(), !3204)
    #dbg_value(i32 11, !2572, !DIExpression(), !3204)
  %422 = getelementptr inbounds nuw i8, ptr %0, i64 1931, !dbg !3208
  %423 = load i8, ptr %422, align 1, !dbg !3209
  %424 = icmp sgt i8 %423, 5, !dbg !3210
  br i1 %424, label %425, label %1054, !dbg !3211

425:                                              ; preds = %421
    #dbg_value(ptr %0, !2571, !DIExpression(), !3212)
    #dbg_value(i32 12, !2572, !DIExpression(), !3212)
  %426 = getelementptr inbounds nuw i8, ptr %0, i64 1932, !dbg !3214
  %427 = load i8, ptr %426, align 1, !dbg !3215
  %428 = icmp sgt i8 %427, 5, !dbg !3216
  %429 = zext i1 %428 to i32, !dbg !3217
  br label %1054, !dbg !3217

430:                                              ; preds = %3
    #dbg_value(ptr %0, !2621, !DIExpression(), !3218)
    #dbg_value(i32 4194304, !2622, !DIExpression(), !3218)
  %431 = getelementptr inbounds nuw i8, ptr %0, i64 1876, !dbg !3221
  %432 = load i32, ptr %431, align 4, !dbg !3221
  %433 = and i32 %432, 4194304, !dbg !3222
  %434 = icmp eq i32 %433, 0, !dbg !3222
  br i1 %434, label %1054, label %435, !dbg !3223

435:                                              ; preds = %430
    #dbg_value(ptr %0, !2671, !DIExpression(), !3224)
    #dbg_value(i32 22, !2672, !DIExpression(), !3224)
  %436 = getelementptr inbounds nuw i8, ptr %0, i64 2230, !dbg !3228
  %437 = load i8, ptr %436, align 1, !dbg !3229
  %438 = icmp slt i8 %437, 7, !dbg !3230
  %439 = zext i1 %438 to i32, !dbg !3231
  br label %1054, !dbg !3231

440:                                              ; preds = %3
    #dbg_value(ptr %0, !2551, !DIExpression(), !3232)
    #dbg_value(i32 32, !2552, !DIExpression(), !3232)
  %441 = getelementptr inbounds nuw i8, ptr %0, i64 1852, !dbg !3235
  %442 = load i32, ptr %441, align 4, !dbg !3235
  %443 = and i32 %442, 32, !dbg !3236
  %444 = icmp eq i32 %443, 0, !dbg !3236
  br i1 %444, label %1054, label %445, !dbg !3237

445:                                              ; preds = %440
    #dbg_value(ptr %0, !2525, !DIExpression(), !3238)
    #dbg_value(i32 1048576, !2526, !DIExpression(), !3238)
  %446 = getelementptr inbounds nuw i8, ptr %0, i64 1860, !dbg !3241
  %447 = load i32, ptr %446, align 4, !dbg !3241
  %448 = lshr i32 %447, 20, !dbg !3242
  %449 = and i32 %448, 1, !dbg !3242
    #dbg_value(i32 %449, !2730, !DIExpression(), !2731)
  br label %1054, !dbg !3243

450:                                              ; preds = %3
    #dbg_value(ptr %0, !2551, !DIExpression(), !3244)
    #dbg_value(i32 16, !2552, !DIExpression(), !3244)
  %451 = getelementptr inbounds nuw i8, ptr %0, i64 1852, !dbg !3247
  %452 = load i32, ptr %451, align 4, !dbg !3247
  %453 = and i32 %452, 16, !dbg !3248
  %454 = icmp eq i32 %453, 0, !dbg !3248
  br i1 %454, label %1054, label %455, !dbg !3249

455:                                              ; preds = %450
    #dbg_value(ptr %0, !2525, !DIExpression(), !3250)
    #dbg_value(i32 1048576, !2526, !DIExpression(), !3250)
  %456 = getelementptr inbounds nuw i8, ptr %0, i64 1860, !dbg !3253
  %457 = load i32, ptr %456, align 4, !dbg !3253
  %458 = lshr i32 %457, 20, !dbg !3254
  %459 = and i32 %458, 1, !dbg !3254
    #dbg_value(i32 %459, !2730, !DIExpression(), !2731)
  br label %1054, !dbg !3255

460:                                              ; preds = %3
    #dbg_value(ptr %0, !2631, !DIExpression(), !3256)
    #dbg_value(i32 32, !2632, !DIExpression(), !3256)
  %461 = getelementptr inbounds nuw i8, ptr %0, i64 1868, !dbg !3258
  %462 = load i32, ptr %461, align 4, !dbg !3258
  %463 = lshr i32 %462, 5, !dbg !3259
  %464 = and i32 %463, 1, !dbg !3259
    #dbg_value(i32 %464, !2730, !DIExpression(), !2731)
  br label %1054, !dbg !3260

465:                                              ; preds = %3
    #dbg_value(ptr %0, !2621, !DIExpression(), !3261)
    #dbg_value(i32 64, !2622, !DIExpression(), !3261)
  %466 = getelementptr inbounds nuw i8, ptr %0, i64 1876, !dbg !3263
  %467 = load i32, ptr %466, align 4, !dbg !3263
  %468 = and i32 %467, 64, !dbg !3264
  %469 = icmp eq i32 %468, 0, !dbg !3264
  br i1 %469, label %1054, label %470, !dbg !3265

470:                                              ; preds = %465
    #dbg_value(ptr %0, !2631, !DIExpression(), !3266)
    #dbg_value(i32 268435456, !2632, !DIExpression(), !3266)
  %471 = getelementptr inbounds nuw i8, ptr %0, i64 1868, !dbg !3268
  %472 = load i32, ptr %471, align 4, !dbg !3268
  %473 = lshr i32 %472, 28, !dbg !3269
  %474 = and i32 %473, 1, !dbg !3269
  br label %1054

475:                                              ; preds = %3
    #dbg_value(ptr %0, !2621, !DIExpression(), !3270)
    #dbg_value(i32 64, !2622, !DIExpression(), !3270)
  %476 = getelementptr inbounds nuw i8, ptr %0, i64 1876, !dbg !3272
  %477 = load i32, ptr %476, align 4, !dbg !3272
  %478 = and i32 %477, 64, !dbg !3273
  %479 = icmp eq i32 %478, 0, !dbg !3273
  br i1 %479, label %1054, label %480, !dbg !3274

480:                                              ; preds = %475
    #dbg_value(ptr %0, !2631, !DIExpression(), !3275)
    #dbg_value(i32 536870912, !2632, !DIExpression(), !3275)
  %481 = getelementptr inbounds nuw i8, ptr %0, i64 1868, !dbg !3277
  %482 = load i32, ptr %481, align 4, !dbg !3277
  %483 = lshr i32 %482, 29, !dbg !3278
  %484 = and i32 %483, 1, !dbg !3278
  br label %1054

485:                                              ; preds = %3
    #dbg_value(ptr %0, !2621, !DIExpression(), !3279)
    #dbg_value(i32 64, !2622, !DIExpression(), !3279)
  %486 = getelementptr inbounds nuw i8, ptr %0, i64 1876, !dbg !3281
  %487 = load i32, ptr %486, align 4, !dbg !3281
  %488 = and i32 %487, 64, !dbg !3282
  %489 = icmp eq i32 %488, 0, !dbg !3282
  br i1 %489, label %1054, label %490, !dbg !3283

490:                                              ; preds = %485
    #dbg_value(ptr %0, !2631, !DIExpression(), !3284)
    #dbg_value(i32 67108864, !2632, !DIExpression(), !3284)
  %491 = getelementptr inbounds nuw i8, ptr %0, i64 1868, !dbg !3286
  %492 = load i32, ptr %491, align 4, !dbg !3286
  %493 = lshr i32 %492, 26, !dbg !3287
  %494 = and i32 %493, 1, !dbg !3287
  br label %1054

495:                                              ; preds = %3
    #dbg_value(ptr %0, !2621, !DIExpression(), !3288)
    #dbg_value(i32 64, !2622, !DIExpression(), !3288)
  %496 = getelementptr inbounds nuw i8, ptr %0, i64 1876, !dbg !3290
  %497 = load i32, ptr %496, align 4, !dbg !3290
  %498 = and i32 %497, 64, !dbg !3291
  %499 = icmp eq i32 %498, 0, !dbg !3291
  br i1 %499, label %1054, label %500, !dbg !3292

500:                                              ; preds = %495
    #dbg_value(ptr %0, !2631, !DIExpression(), !3293)
    #dbg_value(i32 134217728, !2632, !DIExpression(), !3293)
  %501 = getelementptr inbounds nuw i8, ptr %0, i64 1868, !dbg !3295
  %502 = load i32, ptr %501, align 4, !dbg !3295
  %503 = lshr i32 %502, 27, !dbg !3296
  %504 = and i32 %503, 1, !dbg !3296
  br label %1054

505:                                              ; preds = %3
    #dbg_value(ptr %0, !2621, !DIExpression(), !3297)
    #dbg_value(i32 64, !2622, !DIExpression(), !3297)
  %506 = getelementptr inbounds nuw i8, ptr %0, i64 1876, !dbg !3299
  %507 = load i32, ptr %506, align 4, !dbg !3299
  %508 = and i32 %507, 64, !dbg !3300
  %509 = icmp eq i32 %508, 0, !dbg !3300
  br i1 %509, label %1054, label %510, !dbg !3301

510:                                              ; preds = %505
    #dbg_value(ptr %0, !2631, !DIExpression(), !3302)
    #dbg_value(i32 1006632960, !2632, !DIExpression(), !3302)
  %511 = getelementptr inbounds nuw i8, ptr %0, i64 1868, !dbg !3304
  %512 = load i32, ptr %511, align 4, !dbg !3304
  %513 = and i32 %512, 1006632960, !dbg !3305
  %514 = icmp eq i32 %513, 0, !dbg !3306
  %515 = zext i1 %514 to i32, !dbg !3307
  br label %1054

516:                                              ; preds = %3
    #dbg_value(ptr %0, !2631, !DIExpression(), !3308)
    #dbg_value(i32 128, !2632, !DIExpression(), !3308)
  %517 = getelementptr inbounds nuw i8, ptr %0, i64 1868, !dbg !3310
  %518 = load i32, ptr %517, align 4, !dbg !3310
  %519 = and i32 %518, 128, !dbg !3311
  %520 = icmp eq i32 %519, 0, !dbg !3311
  br i1 %520, label %1054, label %521, !dbg !3312

521:                                              ; preds = %516
    #dbg_value(ptr %0, !2631, !DIExpression(), !3313)
    #dbg_value(i32 268435456, !2632, !DIExpression(), !3313)
  %522 = lshr i32 %518, 28, !dbg !3315
  %523 = and i32 %522, 1, !dbg !3315
  br label %1054

524:                                              ; preds = %3
    #dbg_value(ptr %0, !2631, !DIExpression(), !3316)
    #dbg_value(i32 128, !2632, !DIExpression(), !3316)
  %525 = getelementptr inbounds nuw i8, ptr %0, i64 1868, !dbg !3318
  %526 = load i32, ptr %525, align 4, !dbg !3318
  %527 = and i32 %526, 128, !dbg !3319
  %528 = icmp eq i32 %527, 0, !dbg !3319
  br i1 %528, label %1054, label %529, !dbg !3320

529:                                              ; preds = %524
    #dbg_value(ptr %0, !2631, !DIExpression(), !3321)
    #dbg_value(i32 536870912, !2632, !DIExpression(), !3321)
  %530 = lshr i32 %526, 29, !dbg !3323
  %531 = and i32 %530, 1, !dbg !3323
  br label %1054

532:                                              ; preds = %3
    #dbg_value(ptr %0, !2631, !DIExpression(), !3324)
    #dbg_value(i32 128, !2632, !DIExpression(), !3324)
  %533 = getelementptr inbounds nuw i8, ptr %0, i64 1868, !dbg !3326
  %534 = load i32, ptr %533, align 4, !dbg !3326
  %535 = and i32 %534, 128, !dbg !3327
  %536 = icmp eq i32 %535, 0, !dbg !3327
  br i1 %536, label %1054, label %537, !dbg !3328

537:                                              ; preds = %532
    #dbg_value(ptr %0, !2631, !DIExpression(), !3329)
    #dbg_value(i32 67108864, !2632, !DIExpression(), !3329)
  %538 = lshr i32 %534, 26, !dbg !3331
  %539 = and i32 %538, 1, !dbg !3331
  br label %1054

540:                                              ; preds = %3
    #dbg_value(ptr %0, !2631, !DIExpression(), !3332)
    #dbg_value(i32 128, !2632, !DIExpression(), !3332)
  %541 = getelementptr inbounds nuw i8, ptr %0, i64 1868, !dbg !3334
  %542 = load i32, ptr %541, align 4, !dbg !3334
  %543 = and i32 %542, 128, !dbg !3335
  %544 = icmp eq i32 %543, 0, !dbg !3335
  br i1 %544, label %1054, label %545, !dbg !3336

545:                                              ; preds = %540
    #dbg_value(ptr %0, !2631, !DIExpression(), !3337)
    #dbg_value(i32 134217728, !2632, !DIExpression(), !3337)
  %546 = lshr i32 %542, 27, !dbg !3339
  %547 = and i32 %546, 1, !dbg !3339
  br label %1054

548:                                              ; preds = %3
    #dbg_value(ptr %0, !2631, !DIExpression(), !3340)
    #dbg_value(i32 128, !2632, !DIExpression(), !3340)
  %549 = getelementptr inbounds nuw i8, ptr %0, i64 1868, !dbg !3342
  %550 = load i32, ptr %549, align 4, !dbg !3342
  %551 = and i32 %550, 128, !dbg !3343
  %552 = icmp eq i32 %551, 0, !dbg !3343
  br i1 %552, label %1054, label %553, !dbg !3344

553:                                              ; preds = %548
    #dbg_value(ptr %0, !2631, !DIExpression(), !3345)
    #dbg_value(i32 1006632960, !2632, !DIExpression(), !3345)
  %554 = and i32 %550, 1006632960, !dbg !3347
  %555 = icmp eq i32 %554, 0, !dbg !3348
  %556 = zext i1 %555 to i32, !dbg !3349
  br label %1054

557:                                              ; preds = %3
    #dbg_value(ptr %0, !2631, !DIExpression(), !3350)
    #dbg_value(i32 256, !2632, !DIExpression(), !3350)
  %558 = getelementptr inbounds nuw i8, ptr %0, i64 1868, !dbg !3352
  %559 = load i32, ptr %558, align 4, !dbg !3352
  %560 = lshr i32 %559, 8, !dbg !3353
  %561 = and i32 %560, 1, !dbg !3353
    #dbg_value(i32 %561, !2730, !DIExpression(), !2731)
  br label %1054, !dbg !3354

562:                                              ; preds = %3
    #dbg_value(ptr %0, !2551, !DIExpression(), !3355)
    #dbg_value(i32 4, !2552, !DIExpression(), !3355)
  %563 = getelementptr inbounds nuw i8, ptr %0, i64 1852, !dbg !3358
  %564 = load i32, ptr %563, align 4, !dbg !3358
  %565 = and i32 %564, 4, !dbg !3359
  %566 = icmp eq i32 %565, 0, !dbg !3359
  br i1 %566, label %567, label %1054, !dbg !3360

567:                                              ; preds = %562
    #dbg_value(ptr %0, !2525, !DIExpression(), !3361)
    #dbg_value(i32 8, !2526, !DIExpression(), !3361)
  %568 = getelementptr inbounds nuw i8, ptr %0, i64 1860, !dbg !3364
  %569 = load i32, ptr %568, align 4, !dbg !3364
  %570 = lshr i32 %569, 3, !dbg !3365
  %571 = and i32 %570, 1, !dbg !3365
    #dbg_value(i32 %571, !2730, !DIExpression(), !2731)
  br label %1054, !dbg !3366

572:                                              ; preds = %3
    #dbg_value(ptr %0, !2551, !DIExpression(), !3367)
    #dbg_value(i32 8, !2552, !DIExpression(), !3367)
  %573 = getelementptr inbounds nuw i8, ptr %0, i64 1852, !dbg !3369
  %574 = load i32, ptr %573, align 4, !dbg !3369
  %575 = lshr i32 %574, 3, !dbg !3370
  %576 = and i32 %575, 1, !dbg !3370
  %577 = xor i32 %576, 1, !dbg !3371
    #dbg_value(i32 %577, !2730, !DIExpression(), !2731)
  br label %1054, !dbg !3372

578:                                              ; preds = %3
    #dbg_value(ptr %0, !2551, !DIExpression(), !3373)
    #dbg_value(i32 248, !2552, !DIExpression(), !3373)
  %579 = getelementptr inbounds nuw i8, ptr %0, i64 1852, !dbg !3376
  %580 = load i32, ptr %579, align 4, !dbg !3376
  %581 = and i32 %580, 248, !dbg !3377
  %582 = icmp eq i32 %581, 0, !dbg !3378
  br i1 %582, label %583, label %1054, !dbg !3379

583:                                              ; preds = %578
    #dbg_value(ptr %0, !2525, !DIExpression(), !3380)
    #dbg_value(i32 4, !2526, !DIExpression(), !3380)
  %584 = getelementptr inbounds nuw i8, ptr %0, i64 1860, !dbg !3383
  %585 = load i32, ptr %584, align 4, !dbg !3383
  %586 = lshr i32 %585, 2, !dbg !3384
  %587 = and i32 %586, 1, !dbg !3384
    #dbg_value(i32 %587, !2730, !DIExpression(), !2731)
  br label %1054, !dbg !3385

588:                                              ; preds = %3
    #dbg_value(ptr %0, !2551, !DIExpression(), !3386)
    #dbg_value(i32 8, !2552, !DIExpression(), !3386)
  %589 = getelementptr inbounds nuw i8, ptr %0, i64 1852, !dbg !3389
  %590 = load i32, ptr %589, align 4, !dbg !3389
    #dbg_value(ptr %0, !2551, !DIExpression(), !3390)
    #dbg_value(i32 16, !2552, !DIExpression(), !3390)
  %591 = and i32 %590, 24, !dbg !3392
  %592 = icmp eq i32 %591, 16, !dbg !3392
  br i1 %592, label %593, label %1054, !dbg !3392

593:                                              ; preds = %588
    #dbg_value(ptr %0, !2525, !DIExpression(), !3393)
    #dbg_value(i32 4, !2526, !DIExpression(), !3393)
  %594 = getelementptr inbounds nuw i8, ptr %0, i64 1860, !dbg !3395
  %595 = load i32, ptr %594, align 4, !dbg !3395
  %596 = lshr i32 %595, 2, !dbg !3396
  %597 = and i32 %596, 1, !dbg !3396
  br label %1054

598:                                              ; preds = %3
    #dbg_value(ptr %0, !2551, !DIExpression(), !3397)
    #dbg_value(i32 8, !2552, !DIExpression(), !3397)
  %599 = getelementptr inbounds nuw i8, ptr %0, i64 1852, !dbg !3400
  %600 = load i32, ptr %599, align 4, !dbg !3400
    #dbg_value(ptr %0, !2551, !DIExpression(), !3401)
    #dbg_value(i32 32, !2552, !DIExpression(), !3401)
  %601 = and i32 %600, 40, !dbg !3403
  %602 = icmp eq i32 %601, 32, !dbg !3403
  br i1 %602, label %603, label %1054, !dbg !3403

603:                                              ; preds = %598
    #dbg_value(ptr %0, !2525, !DIExpression(), !3404)
    #dbg_value(i32 4, !2526, !DIExpression(), !3404)
  %604 = getelementptr inbounds nuw i8, ptr %0, i64 1860, !dbg !3406
  %605 = load i32, ptr %604, align 4, !dbg !3406
  %606 = lshr i32 %605, 2, !dbg !3407
  %607 = and i32 %606, 1, !dbg !3407
  br label %1054

608:                                              ; preds = %3
    #dbg_value(ptr %0, !2525, !DIExpression(), !3408)
    #dbg_value(i32 8, !2526, !DIExpression(), !3408)
  %609 = getelementptr inbounds nuw i8, ptr %0, i64 1860, !dbg !3410
  %610 = load i32, ptr %609, align 4, !dbg !3410
  %611 = lshr i32 %610, 3, !dbg !3411
  %612 = and i32 %611, 1, !dbg !3411
    #dbg_value(i32 %612, !2730, !DIExpression(), !2731)
  br label %1054, !dbg !3412

613:                                              ; preds = %3
    #dbg_value(ptr %0, !2525, !DIExpression(), !3413)
    #dbg_value(i32 4, !2526, !DIExpression(), !3413)
  %614 = getelementptr inbounds nuw i8, ptr %0, i64 1860, !dbg !3415
  %615 = load i32, ptr %614, align 4, !dbg !3415
  %616 = lshr i32 %615, 2, !dbg !3416
  %617 = and i32 %616, 1, !dbg !3416
    #dbg_value(i32 %617, !2730, !DIExpression(), !2731)
  br label %1054, !dbg !3417

618:                                              ; preds = %3
    #dbg_value(ptr %0, !2551, !DIExpression(), !3418)
    #dbg_value(i32 16, !2552, !DIExpression(), !3418)
  %619 = getelementptr inbounds nuw i8, ptr %0, i64 1852, !dbg !3420
  %620 = load i32, ptr %619, align 4, !dbg !3420
  %621 = and i32 %620, 16, !dbg !3421
  %622 = icmp eq i32 %621, 0, !dbg !3421
  br i1 %622, label %1054, label %623, !dbg !3422

623:                                              ; preds = %618
    #dbg_value(ptr %0, !2525, !DIExpression(), !3423)
    #dbg_value(i32 8, !2526, !DIExpression(), !3423)
  %624 = getelementptr inbounds nuw i8, ptr %0, i64 1860, !dbg !3425
  %625 = load i32, ptr %624, align 4, !dbg !3425
  %626 = lshr i32 %625, 3, !dbg !3426
  %627 = and i32 %626, 1, !dbg !3426
  br label %1054

628:                                              ; preds = %3
    #dbg_value(ptr %0, !2551, !DIExpression(), !3427)
    #dbg_value(i32 16, !2552, !DIExpression(), !3427)
  %629 = getelementptr inbounds nuw i8, ptr %0, i64 1852, !dbg !3429
  %630 = load i32, ptr %629, align 4, !dbg !3429
  %631 = and i32 %630, 16, !dbg !3430
  %632 = icmp eq i32 %631, 0, !dbg !3430
  br i1 %632, label %1054, label %633, !dbg !3431

633:                                              ; preds = %628
    #dbg_value(ptr %0, !2525, !DIExpression(), !3432)
    #dbg_value(i32 4, !2526, !DIExpression(), !3432)
  %634 = getelementptr inbounds nuw i8, ptr %0, i64 1860, !dbg !3434
  %635 = load i32, ptr %634, align 4, !dbg !3434
  %636 = lshr i32 %635, 2, !dbg !3435
  %637 = and i32 %636, 1, !dbg !3435
  br label %1054

638:                                              ; preds = %3
    #dbg_value(ptr %0, !2551, !DIExpression(), !3436)
    #dbg_value(i32 16, !2552, !DIExpression(), !3436)
  %639 = getelementptr inbounds nuw i8, ptr %0, i64 1852, !dbg !3438
  %640 = load i32, ptr %639, align 4, !dbg !3438
  %641 = and i32 %640, 16, !dbg !3439
  %642 = icmp eq i32 %641, 0, !dbg !3439
  br i1 %642, label %1054, label %643, !dbg !3440

643:                                              ; preds = %638
    #dbg_value(ptr %0, !2621, !DIExpression(), !3441)
    #dbg_value(i32 16, !2622, !DIExpression(), !3441)
  %644 = getelementptr inbounds nuw i8, ptr %0, i64 1876, !dbg !3443
  %645 = load i32, ptr %644, align 4, !dbg !3443
  %646 = lshr i32 %645, 4, !dbg !3444
  %647 = and i32 %646, 1, !dbg !3444
  br label %1054

648:                                              ; preds = %3
    #dbg_value(ptr %0, !2551, !DIExpression(), !3445)
    #dbg_value(i32 32, !2552, !DIExpression(), !3445)
  %649 = getelementptr inbounds nuw i8, ptr %0, i64 1852, !dbg !3447
  %650 = load i32, ptr %649, align 4, !dbg !3447
  %651 = and i32 %650, 32, !dbg !3448
  %652 = icmp eq i32 %651, 0, !dbg !3448
  br i1 %652, label %1054, label %653, !dbg !3449

653:                                              ; preds = %648
    #dbg_value(ptr %0, !2525, !DIExpression(), !3450)
    #dbg_value(i32 8, !2526, !DIExpression(), !3450)
  %654 = getelementptr inbounds nuw i8, ptr %0, i64 1860, !dbg !3452
  %655 = load i32, ptr %654, align 4, !dbg !3452
  %656 = lshr i32 %655, 3, !dbg !3453
  %657 = and i32 %656, 1, !dbg !3453
  br label %1054

658:                                              ; preds = %3
    #dbg_value(ptr %0, !2551, !DIExpression(), !3454)
    #dbg_value(i32 32, !2552, !DIExpression(), !3454)
  %659 = getelementptr inbounds nuw i8, ptr %0, i64 1852, !dbg !3456
  %660 = load i32, ptr %659, align 4, !dbg !3456
  %661 = and i32 %660, 32, !dbg !3457
  %662 = icmp eq i32 %661, 0, !dbg !3457
  br i1 %662, label %1054, label %663, !dbg !3458

663:                                              ; preds = %658
    #dbg_value(ptr %0, !2525, !DIExpression(), !3459)
    #dbg_value(i32 4, !2526, !DIExpression(), !3459)
  %664 = getelementptr inbounds nuw i8, ptr %0, i64 1860, !dbg !3461
  %665 = load i32, ptr %664, align 4, !dbg !3461
  %666 = lshr i32 %665, 2, !dbg !3462
  %667 = and i32 %666, 1, !dbg !3462
  br label %1054

668:                                              ; preds = %3
    #dbg_value(ptr %0, !2551, !DIExpression(), !3463)
    #dbg_value(i32 32, !2552, !DIExpression(), !3463)
  %669 = getelementptr inbounds nuw i8, ptr %0, i64 1852, !dbg !3465
  %670 = load i32, ptr %669, align 4, !dbg !3465
  %671 = and i32 %670, 32, !dbg !3466
  %672 = icmp eq i32 %671, 0, !dbg !3466
  br i1 %672, label %1054, label %673, !dbg !3467

673:                                              ; preds = %668
    #dbg_value(ptr %0, !2621, !DIExpression(), !3468)
    #dbg_value(i32 16, !2622, !DIExpression(), !3468)
  %674 = getelementptr inbounds nuw i8, ptr %0, i64 1876, !dbg !3470
  %675 = load i32, ptr %674, align 4, !dbg !3470
  %676 = lshr i32 %675, 4, !dbg !3471
  %677 = and i32 %676, 1, !dbg !3471
  br label %1054

678:                                              ; preds = %3
    #dbg_value(ptr %0, !2631, !DIExpression(), !3472)
    #dbg_value(i32 2097152, !2632, !DIExpression(), !3472)
  %679 = getelementptr inbounds nuw i8, ptr %0, i64 1868, !dbg !3474
  %680 = load i32, ptr %679, align 4, !dbg !3474
  %681 = and i32 %680, 2097152, !dbg !3475
  %682 = icmp eq i32 %681, 0, !dbg !3475
  br i1 %682, label %1054, label %683, !dbg !3476

683:                                              ; preds = %678
    #dbg_value(ptr %0, !2631, !DIExpression(), !3477)
    #dbg_value(i32 268435456, !2632, !DIExpression(), !3477)
  %684 = lshr i32 %680, 28, !dbg !3479
  %685 = and i32 %684, 1, !dbg !3479
  br label %1054

686:                                              ; preds = %3
    #dbg_value(ptr %0, !2631, !DIExpression(), !3480)
    #dbg_value(i32 2097152, !2632, !DIExpression(), !3480)
  %687 = getelementptr inbounds nuw i8, ptr %0, i64 1868, !dbg !3482
  %688 = load i32, ptr %687, align 4, !dbg !3482
  %689 = and i32 %688, 2097152, !dbg !3483
  %690 = icmp eq i32 %689, 0, !dbg !3483
  br i1 %690, label %1054, label %691, !dbg !3484

691:                                              ; preds = %686
    #dbg_value(ptr %0, !2631, !DIExpression(), !3485)
    #dbg_value(i32 536870912, !2632, !DIExpression(), !3485)
  %692 = lshr i32 %688, 29, !dbg !3487
  %693 = and i32 %692, 1, !dbg !3487
  br label %1054

694:                                              ; preds = %3
    #dbg_value(ptr %0, !2631, !DIExpression(), !3488)
    #dbg_value(i32 2097152, !2632, !DIExpression(), !3488)
  %695 = getelementptr inbounds nuw i8, ptr %0, i64 1868, !dbg !3490
  %696 = load i32, ptr %695, align 4, !dbg !3490
  %697 = and i32 %696, 2097152, !dbg !3491
  %698 = icmp eq i32 %697, 0, !dbg !3491
  br i1 %698, label %1054, label %699, !dbg !3492

699:                                              ; preds = %694
    #dbg_value(ptr %0, !2631, !DIExpression(), !3493)
    #dbg_value(i32 67108864, !2632, !DIExpression(), !3493)
  %700 = lshr i32 %696, 26, !dbg !3495
  %701 = and i32 %700, 1, !dbg !3495
  br label %1054

702:                                              ; preds = %3
    #dbg_value(ptr %0, !2631, !DIExpression(), !3496)
    #dbg_value(i32 2097152, !2632, !DIExpression(), !3496)
  %703 = getelementptr inbounds nuw i8, ptr %0, i64 1868, !dbg !3498
  %704 = load i32, ptr %703, align 4, !dbg !3498
  %705 = and i32 %704, 2097152, !dbg !3499
  %706 = icmp eq i32 %705, 0, !dbg !3499
  br i1 %706, label %1054, label %707, !dbg !3500

707:                                              ; preds = %702
    #dbg_value(ptr %0, !2631, !DIExpression(), !3501)
    #dbg_value(i32 134217728, !2632, !DIExpression(), !3501)
  %708 = lshr i32 %704, 27, !dbg !3503
  %709 = and i32 %708, 1, !dbg !3503
  br label %1054

710:                                              ; preds = %3
    #dbg_value(ptr %0, !2631, !DIExpression(), !3504)
    #dbg_value(i32 16777216, !2632, !DIExpression(), !3504)
  %711 = getelementptr inbounds nuw i8, ptr %0, i64 1868, !dbg !3506
  %712 = load i32, ptr %711, align 4, !dbg !3506
  %713 = and i32 %712, 16777216, !dbg !3507
  %714 = icmp eq i32 %713, 0, !dbg !3507
  br i1 %714, label %1054, label %715, !dbg !3508

715:                                              ; preds = %710
    #dbg_value(ptr %0, !2631, !DIExpression(), !3509)
    #dbg_value(i32 268435456, !2632, !DIExpression(), !3509)
  %716 = lshr i32 %712, 28, !dbg !3511
  %717 = and i32 %716, 1, !dbg !3511
  br label %1054

718:                                              ; preds = %3
    #dbg_value(ptr %0, !2631, !DIExpression(), !3512)
    #dbg_value(i32 16777216, !2632, !DIExpression(), !3512)
  %719 = getelementptr inbounds nuw i8, ptr %0, i64 1868, !dbg !3514
  %720 = load i32, ptr %719, align 4, !dbg !3514
  %721 = and i32 %720, 16777216, !dbg !3515
  %722 = icmp eq i32 %721, 0, !dbg !3515
  br i1 %722, label %1054, label %723, !dbg !3516

723:                                              ; preds = %718
    #dbg_value(ptr %0, !2631, !DIExpression(), !3517)
    #dbg_value(i32 536870912, !2632, !DIExpression(), !3517)
  %724 = lshr i32 %720, 29, !dbg !3519
  %725 = and i32 %724, 1, !dbg !3519
  br label %1054

726:                                              ; preds = %3
    #dbg_value(ptr %0, !2631, !DIExpression(), !3520)
    #dbg_value(i32 16777216, !2632, !DIExpression(), !3520)
  %727 = getelementptr inbounds nuw i8, ptr %0, i64 1868, !dbg !3522
  %728 = load i32, ptr %727, align 4, !dbg !3522
  %729 = and i32 %728, 16777216, !dbg !3523
  %730 = icmp eq i32 %729, 0, !dbg !3523
  br i1 %730, label %1054, label %731, !dbg !3524

731:                                              ; preds = %726
    #dbg_value(ptr %0, !2631, !DIExpression(), !3525)
    #dbg_value(i32 67108864, !2632, !DIExpression(), !3525)
  %732 = lshr i32 %728, 26, !dbg !3527
  %733 = and i32 %732, 1, !dbg !3527
  br label %1054

734:                                              ; preds = %3
    #dbg_value(ptr %0, !2631, !DIExpression(), !3528)
    #dbg_value(i32 16777216, !2632, !DIExpression(), !3528)
  %735 = getelementptr inbounds nuw i8, ptr %0, i64 1868, !dbg !3530
  %736 = load i32, ptr %735, align 4, !dbg !3530
  %737 = and i32 %736, 16777216, !dbg !3531
  %738 = icmp eq i32 %737, 0, !dbg !3531
  br i1 %738, label %1054, label %739, !dbg !3532

739:                                              ; preds = %734
    #dbg_value(ptr %0, !2631, !DIExpression(), !3533)
    #dbg_value(i32 134217728, !2632, !DIExpression(), !3533)
  %740 = lshr i32 %736, 27, !dbg !3535
  %741 = and i32 %740, 1, !dbg !3535
  br label %1054

742:                                              ; preds = %3
    #dbg_value(ptr %0, !2631, !DIExpression(), !3536)
    #dbg_value(i32 16777216, !2632, !DIExpression(), !3536)
  %743 = getelementptr inbounds nuw i8, ptr %0, i64 1868, !dbg !3538
  %744 = load i32, ptr %743, align 4, !dbg !3538
  %745 = and i32 %744, 16777216, !dbg !3539
  %746 = icmp eq i32 %745, 0, !dbg !3539
  br i1 %746, label %1054, label %747, !dbg !3540

747:                                              ; preds = %742
    #dbg_value(ptr %0, !2631, !DIExpression(), !3541)
    #dbg_value(i32 1006632960, !2632, !DIExpression(), !3541)
  %748 = and i32 %744, 1006632960, !dbg !3543
  %749 = icmp eq i32 %748, 0, !dbg !3544
  %750 = zext i1 %749 to i32, !dbg !3545
  br label %1054

751:                                              ; preds = %3
    #dbg_value(ptr %0, !2551, !DIExpression(), !3546)
    #dbg_value(i32 512, !2552, !DIExpression(), !3546)
  %752 = getelementptr inbounds nuw i8, ptr %0, i64 1852, !dbg !3549
  %753 = load i32, ptr %752, align 4, !dbg !3549
  %754 = and i32 %753, 512, !dbg !3550
  %755 = icmp eq i32 %754, 0, !dbg !3550
  br i1 %755, label %756, label %1054, !dbg !3551

756:                                              ; preds = %751
    #dbg_value(ptr %0, !2621, !DIExpression(), !3552)
    #dbg_value(i32 131072, !2622, !DIExpression(), !3552)
  %757 = getelementptr inbounds nuw i8, ptr %0, i64 1876, !dbg !3555
  %758 = load i32, ptr %757, align 4, !dbg !3555
  %759 = lshr i32 %758, 17, !dbg !3556
  %760 = and i32 %759, 1, !dbg !3556
    #dbg_value(i32 %760, !2730, !DIExpression(), !2731)
  br label %1054, !dbg !3557

761:                                              ; preds = %3
    #dbg_value(ptr %0, !2621, !DIExpression(), !3558)
    #dbg_value(i32 8388608, !2622, !DIExpression(), !3558)
  %762 = getelementptr inbounds nuw i8, ptr %0, i64 1876, !dbg !3560
  %763 = load i32, ptr %762, align 4, !dbg !3560
  %764 = lshr i32 %763, 23, !dbg !3561
  %765 = and i32 %764, 1, !dbg !3561
    #dbg_value(i32 %765, !2730, !DIExpression(), !2731)
  br label %1054, !dbg !3562

766:                                              ; preds = %3
    #dbg_value(ptr %0, !2551, !DIExpression(), !3563)
    #dbg_value(i32 512, !2552, !DIExpression(), !3563)
  %767 = getelementptr inbounds nuw i8, ptr %0, i64 1852, !dbg !3566
  %768 = load i32, ptr %767, align 4, !dbg !3566
    #dbg_value(ptr %0, !2551, !DIExpression(), !3567)
    #dbg_value(i32 16, !2552, !DIExpression(), !3567)
  %769 = and i32 %768, 528, !dbg !3570
  %770 = icmp eq i32 %769, 16, !dbg !3570
  br i1 %770, label %771, label %1054, !dbg !3570

771:                                              ; preds = %766
    #dbg_value(ptr %0, !2525, !DIExpression(), !3571)
    #dbg_value(i32 4, !2526, !DIExpression(), !3571)
  %772 = getelementptr inbounds nuw i8, ptr %0, i64 1860, !dbg !3574
  %773 = load i32, ptr %772, align 4, !dbg !3574
  %774 = lshr i32 %773, 2, !dbg !3575
  %775 = and i32 %774, 1, !dbg !3575
    #dbg_value(i32 %775, !2730, !DIExpression(), !2731)
  br label %1054, !dbg !3576

776:                                              ; preds = %3
    #dbg_value(ptr %0, !2631, !DIExpression(), !3577)
    #dbg_value(i32 16, !2632, !DIExpression(), !3577)
  %777 = getelementptr inbounds nuw i8, ptr %0, i64 1868, !dbg !3580
  %778 = load i32, ptr %777, align 4, !dbg !3580
  %779 = and i32 %778, 16, !dbg !3581
  %780 = icmp eq i32 %779, 0, !dbg !3581
  br i1 %780, label %1054, label %781, !dbg !3582

781:                                              ; preds = %776
    #dbg_value(ptr %0, !2525, !DIExpression(), !3583)
    #dbg_value(i32 16777216, !2526, !DIExpression(), !3583)
  %782 = getelementptr inbounds nuw i8, ptr %0, i64 1860, !dbg !3586
  %783 = load i32, ptr %782, align 4, !dbg !3586
  %784 = lshr i32 %783, 24, !dbg !3587
  %785 = and i32 %784, 1, !dbg !3587
    #dbg_value(i32 %785, !2730, !DIExpression(), !2731)
  br label %1054, !dbg !3588

786:                                              ; preds = %3
    #dbg_value(ptr %0, !2551, !DIExpression(), !3589)
    #dbg_value(i32 240, !2552, !DIExpression(), !3589)
  %787 = getelementptr inbounds nuw i8, ptr %0, i64 1852, !dbg !3592
  %788 = load i32, ptr %787, align 4, !dbg !3592
  %789 = and i32 %788, 240, !dbg !3593
  %790 = icmp eq i32 %789, 0, !dbg !3594
  br i1 %790, label %791, label %1054, !dbg !3595

791:                                              ; preds = %786
    #dbg_value(ptr %0, !2621, !DIExpression(), !3596)
    #dbg_value(i32 16, !2622, !DIExpression(), !3596)
  %792 = getelementptr inbounds nuw i8, ptr %0, i64 1876, !dbg !3599
  %793 = load i32, ptr %792, align 4, !dbg !3599
  %794 = lshr i32 %793, 4, !dbg !3600
  %795 = and i32 %794, 1, !dbg !3600
    #dbg_value(i32 %795, !2730, !DIExpression(), !2731)
  br label %1054, !dbg !3601

796:                                              ; preds = %3, %3, %3
    #dbg_value(ptr %0, !2621, !DIExpression(), !3602)
    #dbg_value(i32 16, !2622, !DIExpression(), !3602)
  %797 = getelementptr inbounds nuw i8, ptr %0, i64 1876, !dbg !3604
  %798 = load i32, ptr %797, align 4, !dbg !3604
  %799 = lshr i32 %798, 4, !dbg !3605
  %800 = and i32 %799, 1, !dbg !3605
    #dbg_value(i32 %800, !2730, !DIExpression(), !2731)
  br label %1054, !dbg !3606

801:                                              ; preds = %3
    #dbg_value(ptr %0, !2551, !DIExpression(), !3607)
    #dbg_value(i32 520, !2552, !DIExpression(), !3607)
  %802 = getelementptr inbounds nuw i8, ptr %0, i64 1852, !dbg !3610
  %803 = load i32, ptr %802, align 4, !dbg !3610
  %804 = and i32 %803, 520, !dbg !3611
  %805 = icmp eq i32 %804, 0, !dbg !3612
  br i1 %805, label %806, label %1054, !dbg !3613

806:                                              ; preds = %801
    #dbg_value(ptr %0, !2561, !DIExpression(), !3614)
    #dbg_value(i32 4, !2562, !DIExpression(), !3614)
  %807 = getelementptr inbounds nuw i8, ptr %0, i64 1864, !dbg !3617
  %808 = load i32, ptr %807, align 4, !dbg !3617
  %809 = and i32 %808, 4, !dbg !3618
  %810 = icmp eq i32 %809, 0, !dbg !3618
  br i1 %810, label %816, label %811, !dbg !3619

811:                                              ; preds = %806
    #dbg_value(ptr %0, !2591, !DIExpression(), !3620)
    #dbg_value(i32 2, !2592, !DIExpression(), !3620)
  %812 = getelementptr inbounds nuw i8, ptr %0, i64 1986, !dbg !3623
  %813 = load i8, ptr %812, align 1, !dbg !3624
  %814 = icmp slt i8 %813, 7, !dbg !3625
  %815 = zext i1 %814 to i32, !dbg !3626
    #dbg_value(i32 %815, !2730, !DIExpression(), !2731)
  br label %816, !dbg !3627

816:                                              ; preds = %811, %806
  %817 = phi i32 [ %815, %811 ], [ 0, %806 ], !dbg !2731
    #dbg_value(i32 %817, !2730, !DIExpression(), !2731)
    #dbg_value(ptr %0, !2551, !DIExpression(), !3628)
    #dbg_value(i32 4, !2552, !DIExpression(), !3628)
  %818 = and i32 %803, 4, !dbg !3631
  %819 = icmp eq i32 %818, 0, !dbg !3631
  br i1 %819, label %1054, label %820, !dbg !3632

820:                                              ; preds = %816
    #dbg_value(ptr %0, !2591, !DIExpression(), !3633)
    #dbg_value(i32 2, !2592, !DIExpression(), !3633)
  %821 = getelementptr inbounds nuw i8, ptr %0, i64 1986, !dbg !3636
  %822 = load i8, ptr %821, align 1, !dbg !3637
  %823 = icmp eq i8 %822, 6, !dbg !3638
  %824 = zext i1 %823 to i32, !dbg !3639
    #dbg_value(i32 %824, !2730, !DIExpression(), !2731)
  br label %1054, !dbg !3640

825:                                              ; preds = %3
    #dbg_value(ptr %0, !2551, !DIExpression(), !3641)
    #dbg_value(i32 520, !2552, !DIExpression(), !3641)
  %826 = getelementptr inbounds nuw i8, ptr %0, i64 1852, !dbg !3644
  %827 = load i32, ptr %826, align 4, !dbg !3644
  %828 = and i32 %827, 520, !dbg !3645
  %829 = icmp eq i32 %828, 0, !dbg !3646
  br i1 %829, label %830, label %1054, !dbg !3647

830:                                              ; preds = %825
    #dbg_value(ptr %0, !2561, !DIExpression(), !3648)
    #dbg_value(i32 4, !2562, !DIExpression(), !3648)
  %831 = getelementptr inbounds nuw i8, ptr %0, i64 1864, !dbg !3651
  %832 = load i32, ptr %831, align 4, !dbg !3651
  %833 = and i32 %832, 4, !dbg !3652
  %834 = icmp eq i32 %833, 0, !dbg !3652
  br i1 %834, label %1054, label %835, !dbg !3653

835:                                              ; preds = %830
    #dbg_value(ptr %0, !2591, !DIExpression(), !3654)
    #dbg_value(i32 2, !2592, !DIExpression(), !3654)
  %836 = getelementptr inbounds nuw i8, ptr %0, i64 1986, !dbg !3657
  %837 = load i8, ptr %836, align 1, !dbg !3658
  %838 = icmp slt i8 %837, 7, !dbg !3659
  %839 = zext i1 %838 to i32, !dbg !3660
    #dbg_value(i32 %839, !2730, !DIExpression(), !2731)
  br label %1054, !dbg !3661

840:                                              ; preds = %3
    #dbg_value(ptr %0, !2551, !DIExpression(), !3662)
    #dbg_value(i32 520, !2552, !DIExpression(), !3662)
  %841 = getelementptr inbounds nuw i8, ptr %0, i64 1852, !dbg !3665
  %842 = load i32, ptr %841, align 4, !dbg !3665
    #dbg_value(ptr %0, !2551, !DIExpression(), !3666)
    #dbg_value(i32 4, !2552, !DIExpression(), !3666)
  %843 = and i32 %842, 524, !dbg !3670
  %844 = icmp eq i32 %843, 4, !dbg !3670
  br i1 %844, label %845, label %1054, !dbg !3670

845:                                              ; preds = %840
    #dbg_value(ptr %0, !2591, !DIExpression(), !3671)
    #dbg_value(i32 2, !2592, !DIExpression(), !3671)
  %846 = getelementptr inbounds nuw i8, ptr %0, i64 1986, !dbg !3674
  %847 = load i8, ptr %846, align 1, !dbg !3675
  %848 = icmp eq i8 %847, 6, !dbg !3676
  %849 = zext i1 %848 to i32, !dbg !3677
    #dbg_value(i32 %849, !2730, !DIExpression(), !2731)
  br label %1054, !dbg !3678

850:                                              ; preds = %3, %3
    #dbg_value(ptr %0, !2551, !DIExpression(), !3679)
    #dbg_value(i32 4, !2552, !DIExpression(), !3679)
  %851 = getelementptr inbounds nuw i8, ptr %0, i64 1852, !dbg !3681
  %852 = load i32, ptr %851, align 4, !dbg !3681
  %853 = lshr i32 %852, 2, !dbg !3682
  %854 = and i32 %853, 1, !dbg !3682
  %855 = xor i32 %854, 1, !dbg !3683
    #dbg_value(i32 %855, !2730, !DIExpression(), !2731)
  br label %1054, !dbg !3684

856:                                              ; preds = %3
    #dbg_value(ptr %0, !2581, !DIExpression(), !3685)
    #dbg_value(i32 15, !2582, !DIExpression(), !3685)
  %857 = getelementptr inbounds nuw i8, ptr %0, i64 1967, !dbg !3688
  %858 = load i8, ptr %857, align 1, !dbg !3689
  %859 = icmp slt i8 %858, 30, !dbg !3690
  br i1 %859, label %1054, label %860, !dbg !3691

860:                                              ; preds = %856
    #dbg_value(ptr %0, !2551, !DIExpression(), !3692)
    #dbg_value(i32 240, !2552, !DIExpression(), !3692)
  %861 = getelementptr inbounds nuw i8, ptr %0, i64 1852, !dbg !3695
  %862 = load i32, ptr %861, align 4, !dbg !3695
  %863 = and i32 %862, 240, !dbg !3696
  %864 = icmp eq i32 %863, 0, !dbg !3697
  br i1 %864, label %865, label %1054, !dbg !3698

865:                                              ; preds = %860
    #dbg_value(ptr %0, !2561, !DIExpression(), !3699)
    #dbg_value(i32 8192, !2562, !DIExpression(), !3699)
  %866 = getelementptr inbounds nuw i8, ptr %0, i64 1864, !dbg !3703
  %867 = load i32, ptr %866, align 4, !dbg !3703
  %868 = and i32 %867, 8192, !dbg !3704
  %869 = icmp eq i32 %868, 0, !dbg !3704
  br i1 %869, label %1054, label %870, !dbg !3705

870:                                              ; preds = %865
    #dbg_value(ptr %0, !2591, !DIExpression(), !3706)
    #dbg_value(i32 13, !2592, !DIExpression(), !3706)
  %871 = getelementptr inbounds nuw i8, ptr %0, i64 1997, !dbg !3709
  %872 = load i8, ptr %871, align 1, !dbg !3710
  %873 = icmp slt i8 %872, 13, !dbg !3711
  %874 = zext i1 %873 to i32, !dbg !3712
    #dbg_value(i32 %874, !2730, !DIExpression(), !2731)
  br label %1054, !dbg !3713

875:                                              ; preds = %3
    #dbg_value(ptr %0, !2581, !DIExpression(), !3714)
    #dbg_value(i32 15, !2582, !DIExpression(), !3714)
  %876 = getelementptr inbounds nuw i8, ptr %0, i64 1967, !dbg !3717
  %877 = load i8, ptr %876, align 1, !dbg !3718
  %878 = icmp sgt i8 %877, 29, !dbg !3719
  br i1 %878, label %879, label %1054, !dbg !3720

879:                                              ; preds = %875
    #dbg_value(ptr %0, !2551, !DIExpression(), !3721)
    #dbg_value(i32 64, !2552, !DIExpression(), !3721)
  %880 = getelementptr inbounds nuw i8, ptr %0, i64 1852, !dbg !3725
  %881 = load i32, ptr %880, align 4, !dbg !3725
  %882 = and i32 %881, 64, !dbg !3726
  %883 = icmp eq i32 %882, 0, !dbg !3726
  br i1 %883, label %1054, label %884, !dbg !3727

884:                                              ; preds = %879
    #dbg_value(ptr %0, !2561, !DIExpression(), !3728)
    #dbg_value(i32 8192, !2562, !DIExpression(), !3728)
  %885 = getelementptr inbounds nuw i8, ptr %0, i64 1864, !dbg !3732
  %886 = load i32, ptr %885, align 4, !dbg !3732
  %887 = and i32 %886, 8192, !dbg !3733
  %888 = icmp eq i32 %887, 0, !dbg !3733
  br i1 %888, label %1054, label %889, !dbg !3734

889:                                              ; preds = %884
    #dbg_value(ptr %0, !2591, !DIExpression(), !3735)
    #dbg_value(i32 13, !2592, !DIExpression(), !3735)
  %890 = getelementptr inbounds nuw i8, ptr %0, i64 1997, !dbg !3738
  %891 = load i8, ptr %890, align 1, !dbg !3739
  %892 = icmp slt i8 %891, 13, !dbg !3740
  %893 = zext i1 %892 to i32, !dbg !3741
    #dbg_value(i32 %893, !2730, !DIExpression(), !2731)
  br label %1054, !dbg !3742

894:                                              ; preds = %3
    #dbg_value(ptr %0, !2581, !DIExpression(), !3743)
    #dbg_value(i32 15, !2582, !DIExpression(), !3743)
  %895 = getelementptr inbounds nuw i8, ptr %0, i64 1967, !dbg !3746
  %896 = load i8, ptr %895, align 1, !dbg !3747
  %897 = icmp sgt i8 %896, 29, !dbg !3748
  br i1 %897, label %898, label %1054, !dbg !3749

898:                                              ; preds = %894
    #dbg_value(ptr %0, !2551, !DIExpression(), !3750)
    #dbg_value(i32 16, !2552, !DIExpression(), !3750)
  %899 = getelementptr inbounds nuw i8, ptr %0, i64 1852, !dbg !3754
  %900 = load i32, ptr %899, align 4, !dbg !3754
  %901 = and i32 %900, 16, !dbg !3755
  %902 = icmp eq i32 %901, 0, !dbg !3755
  br i1 %902, label %1054, label %903, !dbg !3756

903:                                              ; preds = %898
    #dbg_value(ptr %0, !2561, !DIExpression(), !3757)
    #dbg_value(i32 8192, !2562, !DIExpression(), !3757)
  %904 = getelementptr inbounds nuw i8, ptr %0, i64 1864, !dbg !3761
  %905 = load i32, ptr %904, align 4, !dbg !3761
  %906 = and i32 %905, 8192, !dbg !3762
  %907 = icmp eq i32 %906, 0, !dbg !3762
  br i1 %907, label %1054, label %908, !dbg !3763

908:                                              ; preds = %903
    #dbg_value(ptr %0, !2591, !DIExpression(), !3764)
    #dbg_value(i32 13, !2592, !DIExpression(), !3764)
  %909 = getelementptr inbounds nuw i8, ptr %0, i64 1997, !dbg !3767
  %910 = load i8, ptr %909, align 1, !dbg !3768
  %911 = icmp slt i8 %910, 13, !dbg !3769
  %912 = zext i1 %911 to i32, !dbg !3770
    #dbg_value(i32 %912, !2730, !DIExpression(), !2731)
  br label %1054, !dbg !3771

913:                                              ; preds = %3
    #dbg_value(ptr %0, !2581, !DIExpression(), !3772)
    #dbg_value(i32 15, !2582, !DIExpression(), !3772)
  %914 = getelementptr inbounds nuw i8, ptr %0, i64 1967, !dbg !3775
  %915 = load i8, ptr %914, align 1, !dbg !3776
  %916 = icmp sgt i8 %915, 29, !dbg !3777
  br i1 %916, label %917, label %1054, !dbg !3778

917:                                              ; preds = %913
    #dbg_value(ptr %0, !2551, !DIExpression(), !3779)
    #dbg_value(i32 128, !2552, !DIExpression(), !3779)
  %918 = getelementptr inbounds nuw i8, ptr %0, i64 1852, !dbg !3783
  %919 = load i32, ptr %918, align 4, !dbg !3783
  %920 = and i32 %919, 128, !dbg !3784
  %921 = icmp eq i32 %920, 0, !dbg !3784
  br i1 %921, label %1054, label %922, !dbg !3785

922:                                              ; preds = %917
    #dbg_value(ptr %0, !2561, !DIExpression(), !3786)
    #dbg_value(i32 8192, !2562, !DIExpression(), !3786)
  %923 = getelementptr inbounds nuw i8, ptr %0, i64 1864, !dbg !3790
  %924 = load i32, ptr %923, align 4, !dbg !3790
  %925 = and i32 %924, 8192, !dbg !3791
  %926 = icmp eq i32 %925, 0, !dbg !3791
  br i1 %926, label %1054, label %927, !dbg !3792

927:                                              ; preds = %922
    #dbg_value(ptr %0, !2591, !DIExpression(), !3793)
    #dbg_value(i32 13, !2592, !DIExpression(), !3793)
  %928 = getelementptr inbounds nuw i8, ptr %0, i64 1997, !dbg !3796
  %929 = load i8, ptr %928, align 1, !dbg !3797
  %930 = icmp slt i8 %929, 13, !dbg !3798
  %931 = zext i1 %930 to i32, !dbg !3799
    #dbg_value(i32 %931, !2730, !DIExpression(), !2731)
  br label %1054, !dbg !3800

932:                                              ; preds = %3
    #dbg_value(ptr %0, !2581, !DIExpression(), !3801)
    #dbg_value(i32 15, !2582, !DIExpression(), !3801)
  %933 = getelementptr inbounds nuw i8, ptr %0, i64 1967, !dbg !3804
  %934 = load i8, ptr %933, align 1, !dbg !3805
  %935 = icmp sgt i8 %934, 29, !dbg !3806
  br i1 %935, label %936, label %1054, !dbg !3807

936:                                              ; preds = %932
    #dbg_value(ptr %0, !2551, !DIExpression(), !3808)
    #dbg_value(i32 32, !2552, !DIExpression(), !3808)
  %937 = getelementptr inbounds nuw i8, ptr %0, i64 1852, !dbg !3812
  %938 = load i32, ptr %937, align 4, !dbg !3812
  %939 = and i32 %938, 32, !dbg !3813
  %940 = icmp eq i32 %939, 0, !dbg !3813
  br i1 %940, label %1054, label %941, !dbg !3814

941:                                              ; preds = %936
    #dbg_value(ptr %0, !2561, !DIExpression(), !3815)
    #dbg_value(i32 8192, !2562, !DIExpression(), !3815)
  %942 = getelementptr inbounds nuw i8, ptr %0, i64 1864, !dbg !3819
  %943 = load i32, ptr %942, align 4, !dbg !3819
  %944 = and i32 %943, 8192, !dbg !3820
  %945 = icmp eq i32 %944, 0, !dbg !3820
  br i1 %945, label %1054, label %946, !dbg !3821

946:                                              ; preds = %941
    #dbg_value(ptr %0, !2591, !DIExpression(), !3822)
    #dbg_value(i32 13, !2592, !DIExpression(), !3822)
  %947 = getelementptr inbounds nuw i8, ptr %0, i64 1997, !dbg !3825
  %948 = load i8, ptr %947, align 1, !dbg !3826
  %949 = icmp slt i8 %948, 13, !dbg !3827
  %950 = zext i1 %949 to i32, !dbg !3828
    #dbg_value(i32 %950, !2730, !DIExpression(), !2731)
  br label %1054, !dbg !3829

951:                                              ; preds = %3
    #dbg_value(ptr %0, !2581, !DIExpression(), !3830)
    #dbg_value(i32 15, !2582, !DIExpression(), !3830)
  %952 = getelementptr inbounds nuw i8, ptr %0, i64 1967, !dbg !3833
  %953 = load i8, ptr %952, align 1, !dbg !3834
  %954 = icmp sgt i8 %953, 29, !dbg !3835
  br i1 %954, label %955, label %1054, !dbg !3836

955:                                              ; preds = %951
    #dbg_value(ptr %0, !2551, !DIExpression(), !3837)
    #dbg_value(i32 64, !2552, !DIExpression(), !3837)
  %956 = getelementptr inbounds nuw i8, ptr %0, i64 1852, !dbg !3841
  %957 = load i32, ptr %956, align 4, !dbg !3841
    #dbg_value(ptr %0, !2551, !DIExpression(), !3842)
    #dbg_value(i32 8192, !2552, !DIExpression(), !3842)
  %958 = and i32 %957, 8256, !dbg !3846
  %959 = icmp eq i32 %958, 8256, !dbg !3846
  br i1 %959, label %960, label %1054, !dbg !3846

960:                                              ; preds = %955
    #dbg_value(ptr %0, !2591, !DIExpression(), !3847)
    #dbg_value(i32 13, !2592, !DIExpression(), !3847)
  %961 = getelementptr inbounds nuw i8, ptr %0, i64 1997, !dbg !3850
  %962 = load i8, ptr %961, align 1, !dbg !3851
  %963 = icmp eq i8 %962, 12, !dbg !3852
  %964 = zext i1 %963 to i32, !dbg !3853
    #dbg_value(i32 %964, !2730, !DIExpression(), !2731)
  br label %1054, !dbg !3854

965:                                              ; preds = %3
    #dbg_value(ptr %0, !2581, !DIExpression(), !3855)
    #dbg_value(i32 15, !2582, !DIExpression(), !3855)
  %966 = getelementptr inbounds nuw i8, ptr %0, i64 1967, !dbg !3858
  %967 = load i8, ptr %966, align 1, !dbg !3859
  %968 = icmp sgt i8 %967, 29, !dbg !3860
  br i1 %968, label %969, label %1054, !dbg !3861

969:                                              ; preds = %965
    #dbg_value(ptr %0, !2551, !DIExpression(), !3862)
    #dbg_value(i32 16, !2552, !DIExpression(), !3862)
  %970 = getelementptr inbounds nuw i8, ptr %0, i64 1852, !dbg !3866
  %971 = load i32, ptr %970, align 4, !dbg !3866
    #dbg_value(ptr %0, !2551, !DIExpression(), !3867)
    #dbg_value(i32 8192, !2552, !DIExpression(), !3867)
  %972 = and i32 %971, 8208, !dbg !3871
  %973 = icmp eq i32 %972, 8208, !dbg !3871
  br i1 %973, label %974, label %1054, !dbg !3871

974:                                              ; preds = %969
    #dbg_value(ptr %0, !2591, !DIExpression(), !3872)
    #dbg_value(i32 13, !2592, !DIExpression(), !3872)
  %975 = getelementptr inbounds nuw i8, ptr %0, i64 1997, !dbg !3875
  %976 = load i8, ptr %975, align 1, !dbg !3876
  %977 = icmp eq i8 %976, 12, !dbg !3877
  %978 = zext i1 %977 to i32, !dbg !3878
    #dbg_value(i32 %978, !2730, !DIExpression(), !2731)
  br label %1054, !dbg !3879

979:                                              ; preds = %3
    #dbg_value(ptr %0, !2581, !DIExpression(), !3880)
    #dbg_value(i32 15, !2582, !DIExpression(), !3880)
  %980 = getelementptr inbounds nuw i8, ptr %0, i64 1967, !dbg !3883
  %981 = load i8, ptr %980, align 1, !dbg !3884
  %982 = icmp sgt i8 %981, 29, !dbg !3885
  br i1 %982, label %983, label %1054, !dbg !3886

983:                                              ; preds = %979
    #dbg_value(ptr %0, !2551, !DIExpression(), !3887)
    #dbg_value(i32 128, !2552, !DIExpression(), !3887)
  %984 = getelementptr inbounds nuw i8, ptr %0, i64 1852, !dbg !3891
  %985 = load i32, ptr %984, align 4, !dbg !3891
    #dbg_value(ptr %0, !2551, !DIExpression(), !3892)
    #dbg_value(i32 8192, !2552, !DIExpression(), !3892)
  %986 = and i32 %985, 8320, !dbg !3896
  %987 = icmp eq i32 %986, 8320, !dbg !3896
  br i1 %987, label %988, label %1054, !dbg !3896

988:                                              ; preds = %983
    #dbg_value(ptr %0, !2591, !DIExpression(), !3897)
    #dbg_value(i32 13, !2592, !DIExpression(), !3897)
  %989 = getelementptr inbounds nuw i8, ptr %0, i64 1997, !dbg !3900
  %990 = load i8, ptr %989, align 1, !dbg !3901
  %991 = icmp eq i8 %990, 12, !dbg !3902
  %992 = zext i1 %991 to i32, !dbg !3903
    #dbg_value(i32 %992, !2730, !DIExpression(), !2731)
  br label %1054, !dbg !3904

993:                                              ; preds = %3
    #dbg_value(ptr %0, !2525, !DIExpression(), !3905)
    #dbg_value(i32 32768, !2526, !DIExpression(), !3905)
  %994 = getelementptr inbounds nuw i8, ptr %0, i64 1860, !dbg !3907
  %995 = load i32, ptr %994, align 4, !dbg !3907
  %996 = lshr i32 %995, 15, !dbg !3908
  %997 = and i32 %996, 1, !dbg !3908
    #dbg_value(i32 %997, !2730, !DIExpression(), !2731)
  br label %1054, !dbg !3909

998:                                              ; preds = %3
    #dbg_value(ptr %0, !2631, !DIExpression(), !3910)
    #dbg_value(i32 512, !2632, !DIExpression(), !3910)
  %999 = getelementptr inbounds nuw i8, ptr %0, i64 1868, !dbg !3912
  %1000 = load i32, ptr %999, align 4, !dbg !3912
  %1001 = lshr i32 %1000, 9, !dbg !3913
  %1002 = and i32 %1001, 1, !dbg !3913
    #dbg_value(i32 %1002, !2730, !DIExpression(), !2731)
  %1003 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 290) #14, !dbg !3914
  %1004 = icmp eq i32 %1003, 0, !dbg !3916
  br i1 %1004, label %1054, label %1005, !dbg !3917

1005:                                             ; preds = %998
  tail call void @BtlChar_ClearFlag(ptr noundef nonnull %0, i32 noundef 290) #14, !dbg !3918
  tail call void @BtlChar_ClearFlag(ptr noundef nonnull %0, i32 noundef 286) #14, !dbg !3920
    #dbg_value(i32 1, !2730, !DIExpression(), !2731)
  br label %1054, !dbg !3921

1006:                                             ; preds = %3
    #dbg_value(ptr %0, !2631, !DIExpression(), !3922)
    #dbg_value(i32 1024, !2632, !DIExpression(), !3922)
  %1007 = getelementptr inbounds nuw i8, ptr %0, i64 1868, !dbg !3924
  %1008 = load i32, ptr %1007, align 4, !dbg !3924
  %1009 = lshr i32 %1008, 10, !dbg !3925
  %1010 = and i32 %1009, 1, !dbg !3925
    #dbg_value(i32 %1010, !2730, !DIExpression(), !2731)
  %1011 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 291) #14, !dbg !3926
  %1012 = icmp eq i32 %1011, 0, !dbg !3928
  br i1 %1012, label %1054, label %1013, !dbg !3929

1013:                                             ; preds = %1006
  tail call void @BtlChar_ClearFlag(ptr noundef nonnull %0, i32 noundef 291) #14, !dbg !3930
  tail call void @BtlChar_ClearFlag(ptr noundef nonnull %0, i32 noundef 286) #14, !dbg !3932
    #dbg_value(i32 1, !2730, !DIExpression(), !2731)
  br label %1054, !dbg !3933

1014:                                             ; preds = %3
    #dbg_value(ptr %0, !2631, !DIExpression(), !3934)
    #dbg_value(i32 2048, !2632, !DIExpression(), !3934)
  %1015 = getelementptr inbounds nuw i8, ptr %0, i64 1868, !dbg !3936
  %1016 = load i32, ptr %1015, align 4, !dbg !3936
  %1017 = lshr i32 %1016, 11, !dbg !3937
  %1018 = and i32 %1017, 1, !dbg !3937
    #dbg_value(i32 %1018, !2730, !DIExpression(), !2731)
  %1019 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 292) #14, !dbg !3938
  %1020 = icmp eq i32 %1019, 0, !dbg !3940
  br i1 %1020, label %1054, label %1021, !dbg !3941

1021:                                             ; preds = %1014
  tail call void @BtlChar_ClearFlag(ptr noundef nonnull %0, i32 noundef 292) #14, !dbg !3942
  tail call void @BtlChar_ClearFlag(ptr noundef nonnull %0, i32 noundef 286) #14, !dbg !3944
    #dbg_value(i32 1, !2730, !DIExpression(), !2731)
  br label %1054, !dbg !3945

1022:                                             ; preds = %3
    #dbg_value(ptr %0, !2631, !DIExpression(), !3946)
    #dbg_value(i32 4096, !2632, !DIExpression(), !3946)
  %1023 = getelementptr inbounds nuw i8, ptr %0, i64 1868, !dbg !3948
  %1024 = load i32, ptr %1023, align 4, !dbg !3948
  %1025 = lshr i32 %1024, 12, !dbg !3949
  %1026 = and i32 %1025, 1, !dbg !3949
    #dbg_value(i32 %1026, !2730, !DIExpression(), !2731)
  %1027 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 287) #14, !dbg !3950
  %1028 = icmp eq i32 %1027, 0, !dbg !3952
  %1029 = select i1 %1028, i32 %1026, i32 1, !dbg !3953
  br label %1054, !dbg !3953

1030:                                             ; preds = %3
    #dbg_value(ptr %0, !2631, !DIExpression(), !3954)
    #dbg_value(i32 8192, !2632, !DIExpression(), !3954)
  %1031 = getelementptr inbounds nuw i8, ptr %0, i64 1868, !dbg !3956
  %1032 = load i32, ptr %1031, align 4, !dbg !3956
  %1033 = lshr i32 %1032, 13, !dbg !3957
  %1034 = and i32 %1033, 1, !dbg !3957
    #dbg_value(i32 %1034, !2730, !DIExpression(), !2731)
  %1035 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 287) #14, !dbg !3958
  %1036 = icmp eq i32 %1035, 0, !dbg !3960
  %1037 = select i1 %1036, i32 %1034, i32 1, !dbg !3961
  br label %1054, !dbg !3961

1038:                                             ; preds = %3
    #dbg_value(ptr %0, !2631, !DIExpression(), !3962)
    #dbg_value(i32 16384, !2632, !DIExpression(), !3962)
  %1039 = getelementptr inbounds nuw i8, ptr %0, i64 1868, !dbg !3964
  %1040 = load i32, ptr %1039, align 4, !dbg !3964
  %1041 = lshr i32 %1040, 14, !dbg !3965
  %1042 = and i32 %1041, 1, !dbg !3965
    #dbg_value(i32 %1042, !2730, !DIExpression(), !2731)
  %1043 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 288) #14, !dbg !3966
  %1044 = icmp eq i32 %1043, 0, !dbg !3968
  br i1 %1044, label %1054, label %1045, !dbg !3969

1045:                                             ; preds = %1038
  tail call void @BtlChar_ClearFlag(ptr noundef nonnull %0, i32 noundef 288) #14, !dbg !3970
  tail call void @BtlChar_ClearFlag(ptr noundef nonnull %0, i32 noundef 286) #14, !dbg !3972
    #dbg_value(i32 1, !2730, !DIExpression(), !2731)
  br label %1054, !dbg !3973

1046:                                             ; preds = %3
    #dbg_value(ptr %0, !2631, !DIExpression(), !3974)
    #dbg_value(i32 32768, !2632, !DIExpression(), !3974)
  %1047 = getelementptr inbounds nuw i8, ptr %0, i64 1868, !dbg !3976
  %1048 = load i32, ptr %1047, align 4, !dbg !3976
  %1049 = lshr i32 %1048, 15, !dbg !3977
  %1050 = and i32 %1049, 1, !dbg !3977
    #dbg_value(i32 %1050, !2730, !DIExpression(), !2731)
  %1051 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 289) #14, !dbg !3978
  %1052 = icmp eq i32 %1051, 0, !dbg !3980
  br i1 %1052, label %1054, label %1053, !dbg !3981

1053:                                             ; preds = %1046
  tail call void @BtlChar_ClearFlag(ptr noundef nonnull %0, i32 noundef 289) #14, !dbg !3982
  tail call void @BtlChar_ClearFlag(ptr noundef nonnull %0, i32 noundef 286) #14, !dbg !3984
    #dbg_value(i32 1, !2730, !DIExpression(), !2731)
  br label %1054, !dbg !3985

1054:                                             ; preds = %1030, %1022, %435, %425, %91, %38, %742, %747, %734, %739, %726, %731, %718, %723, %710, %715, %702, %707, %694, %699, %686, %691, %678, %683, %668, %673, %658, %663, %648, %653, %638, %643, %628, %633, %618, %623, %603, %593, %548, %553, %540, %545, %532, %537, %524, %529, %516, %521, %505, %510, %495, %500, %485, %490, %475, %480, %465, %470, %383, %388, %373, %378, %363, %368, %349, %354, %359, %295, %300, %285, %290, %275, %280, %265, %270, %257, %262, %249, %254, %241, %246, %233, %238, %158, %163, %150, %155, %1046, %1053, %1038, %1045, %1014, %1021, %1006, %1013, %998, %1005, %979, %988, %983, %965, %974, %969, %951, %960, %955, %932, %941, %946, %936, %913, %922, %927, %917, %894, %903, %908, %898, %875, %884, %889, %879, %860, %870, %865, %856, %840, %845, %830, %835, %825, %816, %820, %801, %786, %791, %776, %781, %771, %766, %751, %756, %598, %588, %578, %583, %562, %567, %450, %455, %440, %445, %430, %416, %421, %305, %313, %223, %228, %213, %218, %198, %203, %188, %193, %140, %145, %132, %137, %124, %129, %104, %109, %78, %87, %83, %52, %77, %71, %43, %48, %34, %30, %26, %17, %22, %3, %993, %850, %796, %761, %613, %608, %572, %557, %460, %411, %406, %401, %396, %391, %344, %339, %334, %329, %324, %318, %208, %182, %177, %171, %166, %119, %114
  %1055 = phi i32 [ 0, %3 ], [ 0, %17 ], [ %25, %22 ], [ 0, %26 ], [ 0, %30 ], [ %1050, %1046 ], [ 0, %710 ], [ 0, %34 ], [ 0, %43 ], [ %51, %48 ], [ 1, %77 ], [ %72, %71 ], [ 0, %52 ], [ %90, %87 ], [ 0, %83 ], [ 0, %78 ], [ %42, %38 ], [ 0, %742 ], [ 0, %104 ], [ %113, %109 ], [ %118, %114 ], [ %123, %119 ], [ 0, %124 ], [ %131, %129 ], [ 0, %132 ], [ %139, %137 ], [ 0, %140 ], [ %149, %145 ], [ %103, %91 ], [ %157, %155 ], [ %170, %166 ], [ %176, %171 ], [ %181, %177 ], [ %187, %182 ], [ 0, %188 ], [ %197, %193 ], [ %207, %203 ], [ 0, %198 ], [ %212, %208 ], [ 0, %213 ], [ %222, %218 ], [ %232, %228 ], [ 0, %223 ], [ %165, %163 ], [ %240, %238 ], [ %248, %246 ], [ %256, %254 ], [ %264, %262 ], [ %274, %270 ], [ %284, %280 ], [ %294, %290 ], [ 0, %702 ], [ %317, %313 ], [ 0, %305 ], [ %323, %318 ], [ %328, %324 ], [ %333, %329 ], [ %338, %334 ], [ %343, %339 ], [ %348, %344 ], [ %304, %300 ], [ %362, %359 ], [ %372, %368 ], [ %382, %378 ], [ %395, %391 ], [ %400, %396 ], [ %405, %401 ], [ %410, %406 ], [ %415, %411 ], [ %390, %388 ], [ 0, %734 ], [ 0, %421 ], [ 0, %416 ], [ %429, %425 ], [ 0, %726 ], [ 0, %430 ], [ %449, %445 ], [ 0, %440 ], [ %459, %455 ], [ 0, %450 ], [ %464, %460 ], [ %439, %435 ], [ %474, %470 ], [ %484, %480 ], [ %494, %490 ], [ %504, %500 ], [ %515, %510 ], [ %523, %521 ], [ %531, %529 ], [ %539, %537 ], [ %547, %545 ], [ %561, %557 ], [ 0, %562 ], [ %571, %567 ], [ %577, %572 ], [ 0, %578 ], [ %587, %583 ], [ 0, %588 ], [ %556, %553 ], [ 0, %598 ], [ %597, %593 ], [ %612, %608 ], [ %617, %613 ], [ %607, %603 ], [ %627, %623 ], [ %637, %633 ], [ %647, %643 ], [ %657, %653 ], [ %667, %663 ], [ %677, %673 ], [ %685, %683 ], [ %693, %691 ], [ %701, %699 ], [ %709, %707 ], [ %717, %715 ], [ %725, %723 ], [ %733, %731 ], [ %741, %739 ], [ 0, %751 ], [ %760, %756 ], [ %765, %761 ], [ 0, %766 ], [ %775, %771 ], [ 0, %678 ], [ %785, %781 ], [ 0, %776 ], [ 0, %786 ], [ %795, %791 ], [ %800, %796 ], [ 0, %801 ], [ %824, %820 ], [ %817, %816 ], [ 0, %825 ], [ %839, %835 ], [ 0, %830 ], [ 0, %840 ], [ %849, %845 ], [ 0, %668 ], [ %855, %850 ], [ 0, %856 ], [ 0, %860 ], [ %874, %870 ], [ 0, %865 ], [ %893, %889 ], [ 0, %884 ], [ 0, %879 ], [ 0, %875 ], [ %912, %908 ], [ 0, %903 ], [ 0, %898 ], [ 0, %894 ], [ %931, %927 ], [ 0, %922 ], [ 0, %917 ], [ 0, %913 ], [ %950, %946 ], [ 0, %941 ], [ 0, %936 ], [ 0, %932 ], [ %964, %960 ], [ 0, %658 ], [ 0, %955 ], [ 0, %951 ], [ %978, %974 ], [ 0, %648 ], [ 0, %969 ], [ 0, %965 ], [ %992, %988 ], [ 0, %638 ], [ 0, %983 ], [ 0, %979 ], [ %997, %993 ], [ 1, %1005 ], [ %1002, %998 ], [ 1, %1013 ], [ %1010, %1006 ], [ 1, %1021 ], [ %1018, %1014 ], [ %750, %747 ], [ 0, %718 ], [ %1029, %1022 ], [ %1037, %1030 ], [ 1, %1045 ], [ %1042, %1038 ], [ 1, %1053 ], [ 1, %150 ], [ 1, %158 ], [ 0, %233 ], [ 0, %241 ], [ 0, %249 ], [ 0, %257 ], [ 0, %265 ], [ 0, %275 ], [ 0, %285 ], [ 0, %295 ], [ 0, %354 ], [ 0, %349 ], [ 0, %363 ], [ 0, %373 ], [ 0, %383 ], [ 0, %465 ], [ 0, %475 ], [ 0, %485 ], [ 0, %495 ], [ 0, %505 ], [ 0, %516 ], [ 0, %524 ], [ 0, %532 ], [ 0, %540 ], [ 0, %548 ], [ 0, %694 ], [ 0, %686 ], [ 0, %618 ], [ 0, %628 ], !dbg !2731
  %1056 = icmp eq i32 %2, 0, !dbg !3986
    #dbg_value(i1 %1056, !2729, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !2731)
  %1057 = zext i1 %1056 to i32, !dbg !3987
    #dbg_value(i32 %1057, !2729, !DIExpression(), !2731)
    #dbg_value(i32 %1055, !2730, !DIExpression(), !2731)
  %1058 = xor i32 %1055, %1057, !dbg !3988
  ret i32 %1058, !dbg !3989
}

; Function Attrs: noimplicitfloat
declare !dbg !3990 dso_local float @Port_fabsf(float noundef) local_unnamed_addr #8

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @BtlInput_GetStickTurnFromFacing(ptr noundef %0) local_unnamed_addr #7 !dbg !3991 {
    #dbg_value(ptr %0, !3995, !DIExpression(), !3996)
    #dbg_value(ptr %0, !3997, !DIExpression(), !4002)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 1900, !dbg !4004
  %3 = load float, ptr %2, align 4, !dbg !4005
    #dbg_value(float %3, !4000, !DIExpression(), !4002)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 1904, !dbg !4006
  %5 = load float, ptr %4, align 4, !dbg !4007
    #dbg_value(float %5, !4001, !DIExpression(), !4002)
  %6 = tail call float @Port_fabsf(float noundef %3) #14, !dbg !4008
  %7 = fcmp olt float %6, 0x3F847AE140000000, !dbg !4010
  br i1 %7, label %8, label %11, !dbg !4011

8:                                                ; preds = %1
  %9 = tail call float @Port_fabsf(float noundef %5) #14, !dbg !4012
  %10 = fcmp olt float %9, 0x3F847AE140000000, !dbg !4013
  br i1 %10, label %14, label %11, !dbg !4014

11:                                               ; preds = %8, %1
  %12 = fneg float %5, !dbg !4015
  %13 = tail call float @Port_atan2f(float noundef %3, float noundef %12) #14, !dbg !4016
  br label %14, !dbg !4017

14:                                               ; preds = %8, %11
  %15 = phi float [ %13, %11 ], [ 0.000000e+00, %8 ], !dbg !4002
  %16 = tail call float @BtlAct_GetFacingRelCam(ptr noundef nonnull %0) #14, !dbg !4018
  %17 = fsub float %15, %16, !dbg !4019
  %18 = tail call float @BtlUtil_WrapAngle(float noundef %17) #14, !dbg !4020
  ret float %18, !dbg !4021
}

; Function Attrs: noimplicitfloat
declare !dbg !4022 dso_local void @BtlChar_ClearFlag(ptr noundef, i32 noundef) local_unnamed_addr #8

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local float @BtlInput_GetStickX(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 !dbg !4025 {
    #dbg_value(ptr %0, !4027, !DIExpression(), !4028)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 1884, !dbg !4029
  %3 = load float, ptr %2, align 4, !dbg !4030
  ret float %3, !dbg !4031
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local float @BtlInput_GetStickY(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 !dbg !4032 {
    #dbg_value(ptr %0, !4034, !DIExpression(), !4035)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 1888, !dbg !4036
  %3 = load float, ptr %2, align 4, !dbg !4037
  ret float %3, !dbg !4038
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @BtlInput_GetStickLength(ptr noundef readonly captures(none) %0) local_unnamed_addr #7 !dbg !4039 {
    #dbg_value(ptr %0, !4041, !DIExpression(), !4042)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 1884, !dbg !4043
  %3 = load float, ptr %2, align 4, !dbg !4044
  %4 = fmul float %3, %3, !dbg !4045
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 1888, !dbg !4046
  %6 = load float, ptr %5, align 4, !dbg !4046
  %7 = fmul float %6, %6, !dbg !4047
  %8 = fadd float %4, %7, !dbg !4048
  %9 = tail call float @Port_sqrtf(float noundef %8) #14, !dbg !4049
  ret float %9, !dbg !4050
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @BtlInput_GetStickAngle(ptr noundef readonly captures(none) %0) local_unnamed_addr #7 !dbg !3998 {
    #dbg_value(ptr %0, !3997, !DIExpression(), !4051)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 1900, !dbg !4052
  %3 = load float, ptr %2, align 4, !dbg !4053
    #dbg_value(float %3, !4000, !DIExpression(), !4051)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 1904, !dbg !4054
  %5 = load float, ptr %4, align 4, !dbg !4055
    #dbg_value(float %5, !4001, !DIExpression(), !4051)
  %6 = tail call float @Port_fabsf(float noundef %3) #14, !dbg !4056
  %7 = fcmp olt float %6, 0x3F847AE140000000, !dbg !4057
  br i1 %7, label %8, label %11, !dbg !4058

8:                                                ; preds = %1
  %9 = tail call float @Port_fabsf(float noundef %5) #14, !dbg !4059
  %10 = fcmp olt float %9, 0x3F847AE140000000, !dbg !4060
  br i1 %10, label %14, label %11, !dbg !4061

11:                                               ; preds = %8, %1
  %12 = fneg float %5, !dbg !4062
  %13 = tail call float @Port_atan2f(float noundef %3, float noundef %12) #14, !dbg !4063
  br label %14, !dbg !4064

14:                                               ; preds = %8, %11
  %15 = phi float [ %13, %11 ], [ 0.000000e+00, %8 ], !dbg !4051
  ret float %15, !dbg !4065
}

; Function Attrs: noimplicitfloat
declare !dbg !4066 dso_local float @BtlAct_GetFacingRelCam(ptr noundef) local_unnamed_addr #8

; Function Attrs: noimplicitfloat
declare !dbg !4067 dso_local i32 @BtlChar_GetCount() local_unnamed_addr #8

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #13

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.umin.i32(i32, i32) #13

attributes #0 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { nofree noimplicitfloat norecurse nosync nounwind memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { nofree noimplicitfloat norecurse nosync nounwind memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #6 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #7 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #8 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #9 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #10 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #11 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #12 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #13 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #14 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #15 = { nobuiltin noimplicitfloat "no-builtins" }
attributes #16 = { nounwind }
attributes #17 = { nounwind memory(none) }

!llvm.dbg.cu = !{!7}
!llvm.module.flags = !{!10, !11, !12, !13, !14, !15, !16}
!llvm.ident = !{!17}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(scope: null, file: !2, line: 607, type: !3, isLocal: true, isDefinition: true)
!2 = !DIFile(filename: "src/battle/btl_input.c", directory: "/src")
!3 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 144, elements: !5)
!4 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!5 = !{!6}
!6 = !DISubrange(count: 18)
!7 = distinct !DICompileUnit(language: DW_LANG_C89, file: !8, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, globals: !9, splitDebugInlining: false, nameTableKind: None)
!8 = !DIFile(filename: "/src/src/battle/btl_input.c", directory: "/src")
!9 = !{!0}
!10 = !{i32 7, !"Dwarf Version", i32 4}
!11 = !{i32 2, !"Debug Info Version", i32 3}
!12 = !{i32 1, !"wchar_size", i32 2}
!13 = !{i32 8, !"PIC Level", i32 2}
!14 = !{i32 7, !"uwtable", i32 2}
!15 = !{i32 1, !"MaxTLSAlign", i32 65536}
!16 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!17 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!18 = distinct !DISubprogram(name: "BtlInput_StickToByte", scope: !2, file: !2, line: 49, type: !19, scopeLine: 49, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !26, keyInstructions: true)
!19 = !DISubroutineType(types: !20)
!20 = !{!21, !24}
!21 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !22, line: 14, baseType: !23)
!22 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!23 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!24 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !22, line: 21, baseType: !25)
!25 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!26 = !{!27, !28}
!27 = !DILocalVariable(name: "v", arg: 1, scope: !18, file: !2, line: 49, type: !24)
!28 = !DILocalVariable(name: "n", scope: !18, file: !2, line: 50, type: !29)
!29 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !22, line: 17, baseType: !30)
!30 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!31 = !DILocation(line: 0, scope: !18)
!32 = !DILocation(line: 50, column: 16, scope: !18)
!33 = !DILocation(line: 50, column: 32, scope: !18)
!34 = !DILocation(line: 50, column: 49, scope: !18, atomGroup: 1, atomRank: 3)
!35 = !DILocation(line: 50, column: 13, scope: !18, atomGroup: 1, atomRank: 2)
!36 = !DILocation(line: 52, column: 11, scope: !37, atomGroup: 2, atomRank: 1)
!37 = distinct !DILexicalBlock(scope: !18, file: !2, line: 52, column: 9)
!38 = !DILocation(line: 55, column: 11, scope: !39, atomGroup: 4, atomRank: 1)
!39 = distinct !DILexicalBlock(scope: !18, file: !2, line: 55, column: 9)
!40 = !DILocation(line: 58, column: 12, scope: !18, atomGroup: 7, atomRank: 2)
!41 = !DILocation(line: 58, column: 5, scope: !18, atomGroup: 7, atomRank: 1)
!42 = distinct !DISubprogram(name: "BtlInput_ByteToStick", scope: !2, file: !2, line: 62, type: !43, scopeLine: 62, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !45, keyInstructions: true)
!43 = !DISubroutineType(types: !44)
!44 = !{!24, !21}
!45 = !{!46}
!46 = !DILocalVariable(name: "b", arg: 1, scope: !42, file: !2, line: 62, type: !21)
!47 = !DILocation(line: 0, scope: !42)
!48 = !DILocation(line: 63, column: 12, scope: !42)
!49 = !DILocation(line: 63, column: 14, scope: !42)
!50 = !DILocation(line: 63, column: 30, scope: !42)
!51 = !DILocation(line: 63, column: 46, scope: !42, atomGroup: 1, atomRank: 2)
!52 = !DILocation(line: 63, column: 5, scope: !42, atomGroup: 1, atomRank: 1)
!53 = distinct !DISubprogram(name: "BtlInput_Get", scope: !2, file: !2, line: 67, type: !54, scopeLine: 67, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !167, keyInstructions: true)
!54 = !DISubroutineType(types: !55)
!55 = !{!56, !139}
!56 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !57, size: 64)
!57 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlCharInput", file: !58, line: 187, baseType: !59)
!58 = !DIFile(filename: "include/battle/btl_input.h", directory: "/src")
!59 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlCharInput", file: !58, line: 154, size: 7872, elements: !60)
!60 = !{!61, !64, !65, !66, !70, !71, !72, !90, !91, !92, !93, !94, !95, !96, !97, !98, !99, !103, !104, !105, !106, !107, !108, !109, !113, !114, !117, !118, !119, !123, !125}
!61 = !DIDerivedType(tag: DW_TAG_member, name: "rawHeld", scope: !59, file: !58, line: 155, baseType: !62, size: 32)
!62 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !22, line: 18, baseType: !63)
!63 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!64 = !DIDerivedType(tag: DW_TAG_member, name: "rawStickX", scope: !59, file: !58, line: 156, baseType: !21, size: 8, offset: 32)
!65 = !DIDerivedType(tag: DW_TAG_member, name: "rawStickY", scope: !59, file: !58, line: 157, baseType: !21, size: 8, offset: 40)
!66 = !DIDerivedType(tag: DW_TAG_member, name: "mask", scope: !59, file: !58, line: 158, baseType: !67, size: 992, offset: 64)
!67 = !DICompositeType(tag: DW_TAG_array_type, baseType: !62, size: 992, elements: !68)
!68 = !{!69}
!69 = !DISubrange(count: 31)
!70 = !DIDerivedType(tag: DW_TAG_member, name: "padStatus", scope: !59, file: !58, line: 159, baseType: !29, size: 32, offset: 1056)
!71 = !DIDerivedType(tag: DW_TAG_member, name: "padLastStatus", scope: !59, file: !58, line: 160, baseType: !29, size: 32, offset: 1088)
!72 = !DIDerivedType(tag: DW_TAG_member, name: "recCount", scope: !59, file: !58, line: 161, baseType: !73, size: 1280, offset: 1120)
!73 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlInputCounters", file: !58, line: 151, baseType: !74)
!74 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlInputCounters", file: !58, line: 144, size: 1280, elements: !75)
!75 = !{!76, !86, !87, !88, !89}
!76 = !DIDerivedType(tag: DW_TAG_member, name: "held", scope: !74, file: !58, line: 145, baseType: !77, size: 256)
!77 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlInputCountRow", file: !58, line: 142, baseType: !78)
!78 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlInputCountRow", file: !58, line: 140, size: 256, elements: !79)
!79 = !{!80}
!80 = !DIDerivedType(tag: DW_TAG_member, name: "n", scope: !78, file: !58, line: 141, baseType: !81, size: 256)
!81 = !DICompositeType(tag: DW_TAG_array_type, baseType: !82, size: 256, elements: !84)
!82 = !DIDerivedType(tag: DW_TAG_typedef, name: "s8", file: !22, line: 13, baseType: !83)
!83 = !DIBasicType(name: "signed char", size: 8, encoding: DW_ATE_signed_char)
!84 = !{!85}
!85 = !DISubrange(count: 32)
!86 = !DIDerivedType(tag: DW_TAG_member, name: "notHeld", scope: !74, file: !58, line: 146, baseType: !77, size: 256, offset: 256)
!87 = !DIDerivedType(tag: DW_TAG_member, name: "sincePress", scope: !74, file: !58, line: 147, baseType: !77, size: 256, offset: 512)
!88 = !DIDerivedType(tag: DW_TAG_member, name: "sinceRelease", scope: !74, file: !58, line: 148, baseType: !77, size: 256, offset: 768)
!89 = !DIDerivedType(tag: DW_TAG_member, name: "prevSincePress", scope: !74, file: !58, line: 149, baseType: !77, size: 256, offset: 1024)
!90 = !DIDerivedType(tag: DW_TAG_member, name: "recCmdCount", scope: !59, file: !58, line: 162, baseType: !73, size: 1280, offset: 2400)
!91 = !DIDerivedType(tag: DW_TAG_member, name: "held", scope: !59, file: !58, line: 163, baseType: !62, size: 32, offset: 3680)
!92 = !DIDerivedType(tag: DW_TAG_member, name: "prev", scope: !59, file: !58, line: 164, baseType: !62, size: 32, offset: 3712)
!93 = !DIDerivedType(tag: DW_TAG_member, name: "pressed", scope: !59, file: !58, line: 165, baseType: !62, size: 32, offset: 3744)
!94 = !DIDerivedType(tag: DW_TAG_member, name: "released", scope: !59, file: !58, line: 166, baseType: !62, size: 32, offset: 3776)
!95 = !DIDerivedType(tag: DW_TAG_member, name: "cmdHeld", scope: !59, file: !58, line: 167, baseType: !62, size: 32, offset: 3808)
!96 = !DIDerivedType(tag: DW_TAG_member, name: "cmdPrev", scope: !59, file: !58, line: 168, baseType: !62, size: 32, offset: 3840)
!97 = !DIDerivedType(tag: DW_TAG_member, name: "cmdPressed", scope: !59, file: !58, line: 169, baseType: !62, size: 32, offset: 3872)
!98 = !DIDerivedType(tag: DW_TAG_member, name: "cmdReleased", scope: !59, file: !58, line: 170, baseType: !62, size: 32, offset: 3904)
!99 = !DIDerivedType(tag: DW_TAG_member, name: "stick", scope: !59, file: !58, line: 171, baseType: !100, size: 64, offset: 3936)
!100 = !DICompositeType(tag: DW_TAG_array_type, baseType: !24, size: 64, elements: !101)
!101 = !{!102}
!102 = !DISubrange(count: 2)
!103 = !DIDerivedType(tag: DW_TAG_member, name: "stickPrev", scope: !59, file: !58, line: 172, baseType: !100, size: 64, offset: 4000)
!104 = !DIDerivedType(tag: DW_TAG_member, name: "stickRaw", scope: !59, file: !58, line: 173, baseType: !100, size: 64, offset: 4064)
!105 = !DIDerivedType(tag: DW_TAG_member, name: "stickRawPrev", scope: !59, file: !58, line: 174, baseType: !100, size: 64, offset: 4128)
!106 = !DIDerivedType(tag: DW_TAG_member, name: "stickTurn", scope: !59, file: !58, line: 175, baseType: !24, size: 32, offset: 4192)
!107 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !59, file: !58, line: 176, baseType: !73, size: 1280, offset: 4224)
!108 = !DIDerivedType(tag: DW_TAG_member, name: "cmdCount", scope: !59, file: !58, line: 177, baseType: !73, size: 1280, offset: 5504)
!109 = !DIDerivedType(tag: DW_TAG_member, name: "ringButtons", scope: !59, file: !58, line: 178, baseType: !110, size: 256, offset: 6784)
!110 = !DICompositeType(tag: DW_TAG_array_type, baseType: !62, size: 256, elements: !111)
!111 = !{!112}
!112 = !DISubrange(count: 8)
!113 = !DIDerivedType(tag: DW_TAG_member, name: "ringCommands", scope: !59, file: !58, line: 179, baseType: !110, size: 256, offset: 7040)
!114 = !DIDerivedType(tag: DW_TAG_member, name: "ringStick", scope: !59, file: !58, line: 180, baseType: !115, size: 128, offset: 7296)
!115 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 128, elements: !116)
!116 = !{!112, !102}
!117 = !DIDerivedType(tag: DW_TAG_member, name: "ringWrite", scope: !59, file: !58, line: 181, baseType: !29, size: 32, offset: 7424)
!118 = !DIDerivedType(tag: DW_TAG_member, name: "ringRead", scope: !59, file: !58, line: 182, baseType: !29, size: 32, offset: 7456)
!119 = !DIDerivedType(tag: DW_TAG_member, name: "frameBits", scope: !59, file: !58, line: 183, baseType: !120, size: 240, offset: 7488)
!120 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 240, elements: !121)
!121 = !{!122}
!122 = !DISubrange(count: 30)
!123 = !DIDerivedType(tag: DW_TAG_member, name: "unk3C6", scope: !59, file: !58, line: 185, baseType: !124, size: 16, offset: 7728)
!124 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 16, elements: !101)
!125 = !DIDerivedType(tag: DW_TAG_member, name: "rec", scope: !59, file: !58, line: 186, baseType: !126, size: 128, offset: 7744)
!126 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlInputRecord", file: !58, line: 137, baseType: !127)
!127 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlInputRecord", file: !58, line: 129, size: 128, elements: !128)
!128 = !{!129, !133, !134, !135, !136, !137, !138}
!129 = !DIDerivedType(tag: DW_TAG_member, name: "tag", scope: !127, file: !58, line: 130, baseType: !130, size: 32)
!130 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 32, elements: !131)
!131 = !{!132}
!132 = !DISubrange(count: 4)
!133 = !DIDerivedType(tag: DW_TAG_member, name: "player", scope: !127, file: !58, line: 131, baseType: !21, size: 8, offset: 32)
!134 = !DIDerivedType(tag: DW_TAG_member, name: "unk5", scope: !127, file: !58, line: 132, baseType: !21, size: 8, offset: 40)
!135 = !DIDerivedType(tag: DW_TAG_member, name: "stickX", scope: !127, file: !58, line: 133, baseType: !21, size: 8, offset: 48)
!136 = !DIDerivedType(tag: DW_TAG_member, name: "stickY", scope: !127, file: !58, line: 134, baseType: !21, size: 8, offset: 56)
!137 = !DIDerivedType(tag: DW_TAG_member, name: "buttons", scope: !127, file: !58, line: 135, baseType: !62, size: 32, offset: 64)
!138 = !DIDerivedType(tag: DW_TAG_member, name: "commands", scope: !127, file: !58, line: 136, baseType: !62, size: 32, offset: 96)
!139 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !140, size: 64)
!140 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlInputChr", file: !58, line: 203, baseType: !141)
!141 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlInputChr", file: !58, line: 190, size: 45056, elements: !142)
!142 = !{!143, !144, !145, !149, !150, !154, !155, !156, !157, !158, !162, !163}
!143 = !DIDerivedType(tag: DW_TAG_member, name: "player", scope: !141, file: !58, line: 191, baseType: !29, size: 32)
!144 = !DIDerivedType(tag: DW_TAG_member, name: "pad", scope: !141, file: !58, line: 192, baseType: !29, size: 32, offset: 32)
!145 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !141, file: !58, line: 193, baseType: !146, size: 11072, offset: 64)
!146 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 11072, elements: !147)
!147 = !{!148}
!148 = !DISubrange(count: 1384)
!149 = !DIDerivedType(tag: DW_TAG_member, name: "input", scope: !141, file: !58, line: 194, baseType: !57, size: 7872, offset: 11136)
!150 = !DIDerivedType(tag: DW_TAG_member, name: "unk948", scope: !141, file: !58, line: 195, baseType: !151, size: 18816, offset: 19008)
!151 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 18816, elements: !152)
!152 = !{!153}
!153 = !DISubrange(count: 2352)
!154 = !DIDerivedType(tag: DW_TAG_member, name: "injectOn", scope: !141, file: !58, line: 196, baseType: !29, size: 32, offset: 37824)
!155 = !DIDerivedType(tag: DW_TAG_member, name: "injectButtons", scope: !141, file: !58, line: 197, baseType: !62, size: 32, offset: 37856)
!156 = !DIDerivedType(tag: DW_TAG_member, name: "injectStickX", scope: !141, file: !58, line: 198, baseType: !24, size: 32, offset: 37888)
!157 = !DIDerivedType(tag: DW_TAG_member, name: "injectStickY", scope: !141, file: !58, line: 199, baseType: !24, size: 32, offset: 37920)
!158 = !DIDerivedType(tag: DW_TAG_member, name: "unk1288", scope: !141, file: !58, line: 200, baseType: !159, size: 6240, offset: 37952)
!159 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 6240, elements: !160)
!160 = !{!161}
!161 = !DISubrange(count: 780)
!162 = !DIDerivedType(tag: DW_TAG_member, name: "unk1594", scope: !141, file: !58, line: 201, baseType: !29, size: 32, offset: 44192)
!163 = !DIDerivedType(tag: DW_TAG_member, name: "unk1598", scope: !141, file: !58, line: 202, baseType: !164, size: 832, offset: 44224)
!164 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 832, elements: !165)
!165 = !{!166}
!166 = !DISubrange(count: 104)
!167 = !{!168}
!168 = !DILocalVariable(name: "chr", arg: 1, scope: !53, file: !2, line: 67, type: !139)
!169 = !DILocation(line: 0, scope: !53)
!170 = !DILocation(line: 68, column: 18, scope: !53, atomGroup: 1, atomRank: 2)
!171 = !DILocation(line: 68, column: 5, scope: !53, atomGroup: 1, atomRank: 1)
!172 = distinct !DISubprogram(name: "BtlInput_RemapButtons", scope: !2, file: !2, line: 72, type: !173, scopeLine: 72, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !176, keyInstructions: true)
!173 = !DISubroutineType(types: !174)
!174 = !{!62, !62, !175}
!175 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !62, size: 64)
!176 = !{!177, !178, !179, !180, !181}
!177 = !DILocalVariable(name: "rawHeld", arg: 1, scope: !172, file: !2, line: 72, type: !62)
!178 = !DILocalVariable(name: "mask", arg: 2, scope: !172, file: !2, line: 72, type: !175)
!179 = !DILocalVariable(name: "out", scope: !172, file: !2, line: 73, type: !62)
!180 = !DILocalVariable(name: "i", scope: !172, file: !2, line: 74, type: !29)
!181 = !DILocalVariable(name: "bit", scope: !182, file: !2, line: 77, type: !62)
!182 = distinct !DILexicalBlock(scope: !183, file: !2, line: 76, column: 30)
!183 = distinct !DILexicalBlock(scope: !172, file: !2, line: 76, column: 5)
!184 = !DILocation(line: 0, scope: !172)
!185 = !DILocation(line: 76, column: 5, scope: !172, atomGroup: 366, atomRank: 1)
!186 = !DILocation(line: 77, column: 21, scope: !182, atomGroup: 5, atomRank: 2)
!187 = !DILocation(line: 0, scope: !182)
!188 = !DILocation(line: 0, scope: !189)
!189 = distinct !DILexicalBlock(scope: !182, file: !2, line: 79, column: 13)
!190 = !DILocation(line: 79, column: 17, scope: !189, atomGroup: 6, atomRank: 1)
!191 = !DILocation(line: 76, column: 19, scope: !183, atomGroup: 3, atomRank: 1)
!192 = !DILocation(line: 76, column: 5, scope: !172, atomGroup: 4, atomRank: 1)
!193 = distinct !{!193, !194, !195}
!194 = !DILocation(line: 76, column: 5, scope: !172)
!195 = !DILocation(line: 89, column: 5, scope: !172)
!196 = !DILocation(line: 88, column: 13, scope: !182, atomGroup: 11, atomRank: 2)
!197 = !DILocation(line: 77, column: 21, scope: !182, atomGroup: 408, atomRank: 2)
!198 = !DILocation(line: 79, column: 17, scope: !189)
!199 = !DILocation(line: 79, column: 17, scope: !189, atomGroup: 409, atomRank: 2)
!200 = !DILocation(line: 79, column: 17, scope: !189, atomGroup: 409, atomRank: 1)
!201 = !DILocation(line: 88, column: 13, scope: !182, atomGroup: 410, atomRank: 2)
!202 = !DILocation(line: 76, column: 26, scope: !183, atomGroup: 411, atomRank: 2)
!203 = !DILocation(line: 76, column: 5, scope: !172, atomGroup: 413, atomRank: 1)
!204 = !DILocation(line: 90, column: 5, scope: !172, atomGroup: 15, atomRank: 1)
!205 = distinct !DISubprogram(name: "BtlInput_TickCounter", scope: !2, file: !2, line: 94, type: !206, scopeLine: 94, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !209, keyInstructions: true)
!206 = !DISubroutineType(types: !207)
!207 = !{null, !29, !208}
!208 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !82, size: 64)
!209 = !{!210, !211}
!210 = !DILocalVariable(name: "cond", arg: 1, scope: !205, file: !2, line: 94, type: !29)
!211 = !DILocalVariable(name: "count", arg: 2, scope: !205, file: !2, line: 94, type: !208)
!212 = !DILocation(line: 0, scope: !205)
!213 = !DILocation(line: 95, column: 9, scope: !214, atomGroup: 1, atomRank: 2)
!214 = distinct !DILexicalBlock(scope: !205, file: !2, line: 95, column: 9)
!215 = !DILocation(line: 95, column: 9, scope: !214, atomGroup: 1, atomRank: 1)
!216 = !DILocation(line: 96, column: 13, scope: !217)
!217 = distinct !DILexicalBlock(scope: !218, file: !2, line: 96, column: 13)
!218 = distinct !DILexicalBlock(scope: !214, file: !2, line: 95, column: 15)
!219 = !DILocation(line: 96, column: 20, scope: !217, atomGroup: 2, atomRank: 2)
!220 = !DILocation(line: 96, column: 20, scope: !217, atomGroup: 2, atomRank: 1)
!221 = !DILocation(line: 97, column: 21, scope: !222, atomGroup: 3, atomRank: 2)
!222 = distinct !DILexicalBlock(scope: !217, file: !2, line: 96, column: 27)
!223 = !DILocation(line: 98, column: 9, scope: !222)
!224 = !DILocation(line: 0, scope: !214)
!225 = !DILocation(line: 102, column: 1, scope: !205, atomGroup: 5, atomRank: 1)
!226 = distinct !DISubprogram(name: "BtlInput_TickCounters", scope: !2, file: !2, line: 105, type: !227, scopeLine: 105, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !230, keyInstructions: true)
!227 = !DISubroutineType(types: !228)
!228 = !{null, !229, !62, !62, !62}
!229 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !73, size: 64)
!230 = !{!231, !232, !233, !234, !235, !236}
!231 = !DILocalVariable(name: "c", arg: 1, scope: !226, file: !2, line: 105, type: !229)
!232 = !DILocalVariable(name: "held", arg: 2, scope: !226, file: !2, line: 105, type: !62)
!233 = !DILocalVariable(name: "pressed", arg: 3, scope: !226, file: !2, line: 105, type: !62)
!234 = !DILocalVariable(name: "released", arg: 4, scope: !226, file: !2, line: 105, type: !62)
!235 = !DILocalVariable(name: "i", scope: !226, file: !2, line: 106, type: !29)
!236 = !DILocalVariable(name: "bit", scope: !237, file: !2, line: 110, type: !62)
!237 = distinct !DILexicalBlock(scope: !238, file: !2, line: 109, column: 30)
!238 = distinct !DILexicalBlock(scope: !226, file: !2, line: 109, column: 5)
!239 = !DILocation(line: 0, scope: !226)
!240 = !DILocation(line: 108, column: 8, scope: !226)
!241 = !DILocation(line: 108, column: 28, scope: !226)
!242 = !DILocation(line: 108, column: 28, scope: !226, atomGroup: 1, atomRank: 1)
!243 = !DILocation(line: 109, column: 5, scope: !226, atomGroup: 370, atomRank: 1)
!244 = !DILocation(line: 110, column: 21, scope: !237, atomGroup: 5, atomRank: 2)
!245 = !DILocation(line: 0, scope: !237)
!246 = !DILocation(line: 112, column: 35, scope: !237)
!247 = !DILocation(line: 112, column: 43, scope: !237)
!248 = !DILocation(line: 0, scope: !205, inlinedAt: !249)
!249 = distinct !DILocation(line: 112, column: 9, scope: !237)
!250 = !DILocation(line: 95, column: 9, scope: !214, inlinedAt: !249, atomGroup: 1, atomRank: 2)
!251 = !DILocation(line: 95, column: 9, scope: !214, inlinedAt: !249, atomGroup: 1, atomRank: 1)
!252 = !DILocation(line: 96, column: 13, scope: !217, inlinedAt: !249)
!253 = !DILocation(line: 96, column: 20, scope: !217, inlinedAt: !249, atomGroup: 2, atomRank: 2)
!254 = !DILocation(line: 96, column: 20, scope: !217, inlinedAt: !249, atomGroup: 2, atomRank: 1)
!255 = !DILocation(line: 113, column: 50, scope: !237)
!256 = !DILocation(line: 0, scope: !205, inlinedAt: !257)
!257 = distinct !DILocation(line: 113, column: 9, scope: !237)
!258 = !DILocation(line: 95, column: 9, scope: !214, inlinedAt: !257, atomGroup: 367, atomRank: 1)
!259 = !DILocation(line: 97, column: 21, scope: !222, inlinedAt: !249, atomGroup: 3, atomRank: 2)
!260 = !DILocation(line: 0, scope: !214, inlinedAt: !249)
!261 = !DILocation(line: 95, column: 9, scope: !214, inlinedAt: !257, atomGroup: 368, atomRank: 1)
!262 = !DILocation(line: 96, column: 13, scope: !217, inlinedAt: !257)
!263 = !DILocation(line: 96, column: 20, scope: !217, inlinedAt: !257, atomGroup: 2, atomRank: 2)
!264 = !DILocation(line: 96, column: 20, scope: !217, inlinedAt: !257, atomGroup: 2, atomRank: 1)
!265 = !DILocation(line: 97, column: 21, scope: !222, inlinedAt: !257, atomGroup: 3, atomRank: 2)
!266 = !DILocation(line: 98, column: 9, scope: !222, inlinedAt: !257)
!267 = !DILocation(line: 0, scope: !214, inlinedAt: !257)
!268 = !DILocation(line: 102, column: 1, scope: !205, inlinedAt: !257, atomGroup: 5, atomRank: 1)
!269 = !DILocation(line: 114, column: 53, scope: !237)
!270 = !DILocation(line: 0, scope: !205, inlinedAt: !271)
!271 = distinct !DILocation(line: 114, column: 9, scope: !237)
!272 = !DILocation(line: 95, column: 9, scope: !214, inlinedAt: !271, atomGroup: 1, atomRank: 2)
!273 = !DILocation(line: 95, column: 9, scope: !214, inlinedAt: !271, atomGroup: 1, atomRank: 1)
!274 = !DILocation(line: 96, column: 13, scope: !217, inlinedAt: !271)
!275 = !DILocation(line: 96, column: 20, scope: !217, inlinedAt: !271, atomGroup: 2, atomRank: 2)
!276 = !DILocation(line: 96, column: 20, scope: !217, inlinedAt: !271, atomGroup: 2, atomRank: 1)
!277 = !DILocation(line: 97, column: 21, scope: !222, inlinedAt: !271, atomGroup: 3, atomRank: 2)
!278 = !DILocation(line: 98, column: 9, scope: !222, inlinedAt: !271)
!279 = !DILocation(line: 0, scope: !214, inlinedAt: !271)
!280 = !DILocation(line: 102, column: 1, scope: !205, inlinedAt: !271, atomGroup: 5, atomRank: 1)
!281 = !DILocation(line: 115, column: 54, scope: !237)
!282 = !DILocation(line: 0, scope: !205, inlinedAt: !283)
!283 = distinct !DILocation(line: 115, column: 9, scope: !237)
!284 = !DILocation(line: 95, column: 9, scope: !214, inlinedAt: !283, atomGroup: 1, atomRank: 2)
!285 = !DILocation(line: 95, column: 9, scope: !214, inlinedAt: !283, atomGroup: 1, atomRank: 1)
!286 = !DILocation(line: 96, column: 13, scope: !217, inlinedAt: !283)
!287 = !DILocation(line: 96, column: 20, scope: !217, inlinedAt: !283, atomGroup: 2, atomRank: 2)
!288 = !DILocation(line: 96, column: 20, scope: !217, inlinedAt: !283, atomGroup: 2, atomRank: 1)
!289 = !DILocation(line: 97, column: 21, scope: !222, inlinedAt: !283, atomGroup: 3, atomRank: 2)
!290 = !DILocation(line: 98, column: 9, scope: !222, inlinedAt: !283)
!291 = !DILocation(line: 0, scope: !214, inlinedAt: !283)
!292 = !DILocation(line: 102, column: 1, scope: !205, inlinedAt: !283, atomGroup: 5, atomRank: 1)
!293 = !DILocation(line: 109, column: 26, scope: !238, atomGroup: 6, atomRank: 2)
!294 = !DILocation(line: 109, column: 19, scope: !238, atomGroup: 3, atomRank: 1)
!295 = !DILocation(line: 109, column: 5, scope: !226, atomGroup: 4, atomRank: 1)
!296 = distinct !{!296, !297, !298}
!297 = !DILocation(line: 109, column: 5, scope: !226)
!298 = !DILocation(line: 116, column: 5, scope: !226)
!299 = !DILocation(line: 117, column: 1, scope: !226, atomGroup: 8, atomRank: 1)
!300 = distinct !DISubprogram(name: "BtlInput_RingPush", scope: !2, file: !2, line: 120, type: !301, scopeLine: 120, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !304, keyInstructions: true)
!301 = !DISubroutineType(types: !302)
!302 = !{null, !139, !62, !62, !303}
!303 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !21, size: 64)
!304 = !{!305, !306, !307, !308, !309}
!305 = !DILocalVariable(name: "chr", arg: 1, scope: !300, file: !2, line: 120, type: !139)
!306 = !DILocalVariable(name: "buttons", arg: 2, scope: !300, file: !2, line: 120, type: !62)
!307 = !DILocalVariable(name: "commands", arg: 3, scope: !300, file: !2, line: 120, type: !62)
!308 = !DILocalVariable(name: "stick", arg: 4, scope: !300, file: !2, line: 120, type: !303)
!309 = !DILocalVariable(name: "in", scope: !300, file: !2, line: 121, type: !310)
!310 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !57, size: 32)
!311 = !DILocation(line: 0, scope: !300)
!312 = !DILocation(line: 121, column: 46, scope: !300, atomGroup: 1, atomRank: 3)
!313 = !DILocation(line: 121, column: 40, scope: !300, atomGroup: 1, atomRank: 2)
!314 = !DILocation(line: 123, column: 14, scope: !315)
!315 = distinct !DILexicalBlock(scope: !300, file: !2, line: 123, column: 9)
!316 = !DILocation(line: 123, column: 24, scope: !315)
!317 = !DILocation(line: 123, column: 29, scope: !315)
!318 = !DILocation(line: 123, column: 40, scope: !315)
!319 = !DILocation(line: 123, column: 33, scope: !315, atomGroup: 2, atomRank: 2)
!320 = !DILocation(line: 123, column: 33, scope: !315, atomGroup: 2, atomRank: 1)
!321 = !DILocation(line: 124, column: 13, scope: !322)
!322 = distinct !DILexicalBlock(scope: !315, file: !2, line: 123, column: 50)
!323 = !DILocation(line: 124, column: 9, scope: !322)
!324 = !DILocation(line: 124, column: 40, scope: !322, atomGroup: 3, atomRank: 1)
!325 = !DILocation(line: 125, column: 13, scope: !322)
!326 = !DILocation(line: 125, column: 30, scope: !322)
!327 = !DILocation(line: 125, column: 9, scope: !322)
!328 = !DILocation(line: 125, column: 41, scope: !322, atomGroup: 4, atomRank: 1)
!329 = !DILocation(line: 126, column: 43, scope: !322, atomGroup: 5, atomRank: 2)
!330 = !DILocation(line: 126, column: 13, scope: !322)
!331 = !DILocation(line: 126, column: 27, scope: !322)
!332 = !DILocation(line: 126, column: 9, scope: !322)
!333 = !DILocation(line: 126, column: 41, scope: !322, atomGroup: 5, atomRank: 1)
!334 = !DILocation(line: 127, column: 43, scope: !322)
!335 = !DILocation(line: 127, column: 43, scope: !322, atomGroup: 6, atomRank: 2)
!336 = !DILocation(line: 127, column: 27, scope: !322)
!337 = !DILocation(line: 127, column: 9, scope: !322)
!338 = !DILocation(line: 127, column: 41, scope: !322, atomGroup: 6, atomRank: 1)
!339 = !DILocation(line: 128, column: 30, scope: !322)
!340 = !DILocation(line: 128, column: 40, scope: !322)
!341 = !DILocation(line: 128, column: 45, scope: !322, atomGroup: 7, atomRank: 2)
!342 = !DILocation(line: 128, column: 23, scope: !322, atomGroup: 7, atomRank: 1)
!343 = !DILocation(line: 129, column: 5, scope: !322)
!344 = !DILocation(line: 130, column: 1, scope: !300, atomGroup: 8, atomRank: 1)
!345 = distinct !DISubprogram(name: "BtlInput_RingPop", scope: !2, file: !2, line: 133, type: !346, scopeLine: 133, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !348, keyInstructions: true)
!346 = !DISubroutineType(types: !347)
!347 = !{null, !139, !175, !175, !303}
!348 = !{!349, !350, !351, !352, !353, !354, !355}
!349 = !DILocalVariable(name: "chr", arg: 1, scope: !345, file: !2, line: 133, type: !139)
!350 = !DILocalVariable(name: "buttons", arg: 2, scope: !345, file: !2, line: 133, type: !175)
!351 = !DILocalVariable(name: "commands", arg: 3, scope: !345, file: !2, line: 133, type: !175)
!352 = !DILocalVariable(name: "stick", arg: 4, scope: !345, file: !2, line: 133, type: !303)
!353 = !DILocalVariable(name: "in", scope: !345, file: !2, line: 134, type: !310)
!354 = !DILocalVariable(name: "b", scope: !345, file: !2, line: 135, type: !62)
!355 = !DILocalVariable(name: "c", scope: !345, file: !2, line: 136, type: !62)
!356 = !DILocation(line: 0, scope: !345)
!357 = !DILocation(line: 134, column: 46, scope: !345, atomGroup: 1, atomRank: 3)
!358 = !DILocation(line: 134, column: 40, scope: !345, atomGroup: 1, atomRank: 2)
!359 = !DILocation(line: 138, column: 13, scope: !360)
!360 = distinct !DILexicalBlock(scope: !345, file: !2, line: 138, column: 9)
!361 = !DILocation(line: 138, column: 30, scope: !360)
!362 = !DILocation(line: 138, column: 23, scope: !360, atomGroup: 2, atomRank: 2)
!363 = !DILocation(line: 138, column: 23, scope: !360, atomGroup: 2, atomRank: 1)
!364 = !DILocation(line: 139, column: 21, scope: !365, atomGroup: 3, atomRank: 2)
!365 = distinct !DILexicalBlock(scope: !366, file: !2, line: 139, column: 13)
!366 = distinct !DILexicalBlock(scope: !360, file: !2, line: 138, column: 40)
!367 = !DILocation(line: 139, column: 21, scope: !365, atomGroup: 3, atomRank: 1)
!368 = !DILocation(line: 140, column: 22, scope: !369, atomGroup: 4, atomRank: 1)
!369 = distinct !DILexicalBlock(scope: !365, file: !2, line: 139, column: 27)
!370 = !DILocation(line: 141, column: 9, scope: !369)
!371 = !DILocation(line: 142, column: 22, scope: !372, atomGroup: 5, atomRank: 2)
!372 = distinct !DILexicalBlock(scope: !366, file: !2, line: 142, column: 13)
!373 = !DILocation(line: 142, column: 22, scope: !372, atomGroup: 5, atomRank: 1)
!374 = !DILocation(line: 143, column: 23, scope: !375, atomGroup: 6, atomRank: 1)
!375 = distinct !DILexicalBlock(scope: !372, file: !2, line: 142, column: 28)
!376 = !DILocation(line: 144, column: 9, scope: !375)
!377 = !DILocation(line: 145, column: 29, scope: !366, atomGroup: 8, atomRank: 1)
!378 = !DILocation(line: 145, column: 9, scope: !366)
!379 = !DILocation(line: 145, column: 18, scope: !366, atomGroup: 7, atomRank: 1)
!380 = !DILocation(line: 146, column: 9, scope: !366, atomGroup: 9, atomRank: 1)
!381 = !DILocation(line: 148, column: 13, scope: !345)
!382 = !DILocation(line: 148, column: 9, scope: !345)
!383 = !DILocation(line: 148, column: 9, scope: !345, atomGroup: 10, atomRank: 2)
!384 = !DILocation(line: 149, column: 13, scope: !345)
!385 = !DILocation(line: 149, column: 9, scope: !345)
!386 = !DILocation(line: 149, column: 9, scope: !345, atomGroup: 11, atomRank: 2)
!387 = !DILocation(line: 150, column: 20, scope: !345)
!388 = !DILocation(line: 150, column: 16, scope: !345)
!389 = !DILocation(line: 150, column: 16, scope: !345, atomGroup: 12, atomRank: 2)
!390 = !DILocation(line: 150, column: 14, scope: !345, atomGroup: 12, atomRank: 1)
!391 = !DILocation(line: 151, column: 34, scope: !345)
!392 = !DILocation(line: 151, column: 16, scope: !345)
!393 = !DILocation(line: 151, column: 16, scope: !345, atomGroup: 13, atomRank: 2)
!394 = !DILocation(line: 151, column: 5, scope: !345)
!395 = !DILocation(line: 151, column: 14, scope: !345, atomGroup: 13, atomRank: 1)
!396 = !DILocation(line: 152, column: 17, scope: !397, atomGroup: 14, atomRank: 2)
!397 = distinct !DILexicalBlock(scope: !345, file: !2, line: 152, column: 9)
!398 = !DILocation(line: 152, column: 17, scope: !397, atomGroup: 14, atomRank: 1)
!399 = !DILocation(line: 153, column: 18, scope: !400, atomGroup: 15, atomRank: 1)
!400 = distinct !DILexicalBlock(scope: !397, file: !2, line: 152, column: 23)
!401 = !DILocation(line: 154, column: 5, scope: !400)
!402 = !DILocation(line: 155, column: 18, scope: !403, atomGroup: 16, atomRank: 2)
!403 = distinct !DILexicalBlock(scope: !345, file: !2, line: 155, column: 9)
!404 = !DILocation(line: 155, column: 18, scope: !403, atomGroup: 16, atomRank: 1)
!405 = !DILocation(line: 156, column: 19, scope: !406, atomGroup: 17, atomRank: 1)
!406 = distinct !DILexicalBlock(scope: !403, file: !2, line: 155, column: 24)
!407 = !DILocation(line: 157, column: 5, scope: !406)
!408 = !DILocation(line: 158, column: 25, scope: !345)
!409 = !DILocation(line: 158, column: 34, scope: !345)
!410 = !DILocation(line: 158, column: 39, scope: !345, atomGroup: 18, atomRank: 2)
!411 = !DILocation(line: 158, column: 18, scope: !345, atomGroup: 18, atomRank: 1)
!412 = !DILocation(line: 159, column: 1, scope: !345)
!413 = !DILocation(line: 159, column: 1, scope: !345, atomGroup: 19, atomRank: 1)
!414 = distinct !DISubprogram(name: "BtlInput_AddDoubleTaps", scope: !2, file: !2, line: 162, type: !415, scopeLine: 162, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !417, keyInstructions: true)
!415 = !DISubroutineType(types: !416)
!416 = !{!62, !139, !62, !62, !29}
!417 = !{!418, !419, !420, !421, !422, !423}
!418 = !DILocalVariable(name: "chr", arg: 1, scope: !414, file: !2, line: 162, type: !139)
!419 = !DILocalVariable(name: "buttons", arg: 2, scope: !414, file: !2, line: 162, type: !62)
!420 = !DILocalVariable(name: "prev", arg: 3, scope: !414, file: !2, line: 162, type: !62)
!421 = !DILocalVariable(name: "padStatus", arg: 4, scope: !414, file: !2, line: 162, type: !29)
!422 = !DILocalVariable(name: "in", scope: !414, file: !2, line: 163, type: !310)
!423 = !DILocalVariable(name: "pressed", scope: !414, file: !2, line: 164, type: !62)
!424 = !DILocation(line: 0, scope: !414)
!425 = !DILocation(line: 163, column: 46, scope: !414, atomGroup: 1, atomRank: 3)
!426 = !DILocation(line: 163, column: 40, scope: !414, atomGroup: 1, atomRank: 2)
!427 = !DILocation(line: 164, column: 29, scope: !414)
!428 = !DILocation(line: 164, column: 27, scope: !414, atomGroup: 2, atomRank: 2)
!429 = !DILocation(line: 166, column: 5, scope: !414, atomGroup: 3, atomRank: 1)
!430 = !DILocation(line: 169, column: 26, scope: !431)
!431 = distinct !DILexicalBlock(scope: !432, file: !2, line: 169, column: 17)
!432 = distinct !DILexicalBlock(scope: !414, file: !2, line: 166, column: 24)
!433 = !DILocation(line: 169, column: 26, scope: !431, atomGroup: 4, atomRank: 2)
!434 = !DILocation(line: 169, column: 40, scope: !431, atomGroup: 4, atomRank: 1)
!435 = !DILocation(line: 169, column: 43, scope: !431)
!436 = !DILocation(line: 169, column: 77, scope: !431, atomGroup: 5, atomRank: 2)
!437 = !DILocation(line: 169, column: 40, scope: !431, atomGroup: 5, atomRank: 1)
!438 = !DILocation(line: 172, column: 26, scope: !439)
!439 = distinct !DILexicalBlock(scope: !432, file: !2, line: 172, column: 17)
!440 = !DILocation(line: 172, column: 26, scope: !439, atomGroup: 7, atomRank: 2)
!441 = !DILocation(line: 172, column: 40, scope: !439, atomGroup: 7, atomRank: 1)
!442 = !DILocation(line: 172, column: 43, scope: !439)
!443 = !DILocation(line: 172, column: 77, scope: !439, atomGroup: 8, atomRank: 2)
!444 = !DILocation(line: 172, column: 40, scope: !439, atomGroup: 8, atomRank: 1)
!445 = !DILocation(line: 177, column: 5, scope: !414, atomGroup: 12, atomRank: 1)
!446 = distinct !DISubprogram(name: "BtlInput_TestSwitch", scope: !2, file: !2, line: 181, type: !447, scopeLine: 181, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !449, keyInstructions: true)
!447 = !DISubroutineType(types: !448)
!448 = !{!29, !139, !29, !62, !62}
!449 = !{!450, !451, !452, !453}
!450 = !DILocalVariable(name: "chr", arg: 1, scope: !446, file: !2, line: 181, type: !139)
!451 = !DILocalVariable(name: "arg", arg: 2, scope: !446, file: !2, line: 181, type: !29)
!452 = !DILocalVariable(name: "held", arg: 3, scope: !446, file: !2, line: 181, type: !62)
!453 = !DILocalVariable(name: "pressed", arg: 4, scope: !446, file: !2, line: 181, type: !62)
!454 = !DILocation(line: 0, scope: !446)
!455 = !DILocation(line: 182, column: 9, scope: !456)
!456 = distinct !DILexicalBlock(scope: !446, file: !2, line: 182, column: 9)
!457 = !DILocation(line: 182, column: 9, scope: !456, atomGroup: 1, atomRank: 2)
!458 = !DILocation(line: 182, column: 9, scope: !456, atomGroup: 1, atomRank: 1)
!459 = !DILocation(line: 183, column: 20, scope: !460)
!460 = distinct !DILexicalBlock(scope: !461, file: !2, line: 183, column: 13)
!461 = distinct !DILexicalBlock(scope: !456, file: !2, line: 182, column: 38)
!462 = !DILocation(line: 183, column: 20, scope: !460, atomGroup: 2, atomRank: 2)
!463 = !DILocation(line: 183, column: 13, scope: !460, atomGroup: 2, atomRank: 1)
!464 = !DILocation(line: 186, column: 16, scope: !465)
!465 = distinct !DILexicalBlock(scope: !456, file: !2, line: 186, column: 16)
!466 = !DILocation(line: 186, column: 16, scope: !465, atomGroup: 4, atomRank: 2)
!467 = !DILocation(line: 186, column: 16, scope: !465, atomGroup: 4, atomRank: 1)
!468 = !DILocation(line: 187, column: 21, scope: !469)
!469 = distinct !DILexicalBlock(scope: !470, file: !2, line: 187, column: 13)
!470 = distinct !DILexicalBlock(scope: !465, file: !2, line: 186, column: 45)
!471 = !DILocation(line: 187, column: 21, scope: !469, atomGroup: 5, atomRank: 2)
!472 = !DILocation(line: 187, column: 21, scope: !469, atomGroup: 5, atomRank: 1)
!473 = !DILocation(line: 191, column: 17, scope: !474)
!474 = distinct !DILexicalBlock(scope: !465, file: !2, line: 190, column: 12)
!475 = !DILocation(line: 191, column: 50, scope: !474)
!476 = !DILocation(line: 191, column: 50, scope: !474, atomGroup: 7, atomRank: 3)
!477 = !DILocation(line: 191, column: 9, scope: !474, atomGroup: 7, atomRank: 1)
!478 = !DILocation(line: 193, column: 27, scope: !479)
!479 = distinct !DILexicalBlock(scope: !480, file: !2, line: 193, column: 21)
!480 = distinct !DILexicalBlock(scope: !474, file: !2, line: 191, column: 55)
!481 = !DILocation(line: 193, column: 27, scope: !479, atomGroup: 8, atomRank: 2)
!482 = !DILocation(line: 193, column: 41, scope: !479, atomGroup: 8, atomRank: 1)
!483 = !DILocation(line: 198, column: 27, scope: !484)
!484 = distinct !DILexicalBlock(scope: !480, file: !2, line: 198, column: 21)
!485 = !DILocation(line: 198, column: 27, scope: !484, atomGroup: 12, atomRank: 2)
!486 = !DILocation(line: 198, column: 41, scope: !484, atomGroup: 12, atomRank: 1)
!487 = !DILocation(line: 203, column: 27, scope: !488)
!488 = distinct !DILexicalBlock(scope: !480, file: !2, line: 203, column: 21)
!489 = !DILocation(line: 203, column: 27, scope: !488, atomGroup: 16, atomRank: 2)
!490 = !DILocation(line: 203, column: 41, scope: !488, atomGroup: 16, atomRank: 1)
!491 = !DILocation(line: 208, column: 27, scope: !492)
!492 = distinct !DILexicalBlock(scope: !480, file: !2, line: 208, column: 21)
!493 = !DILocation(line: 208, column: 27, scope: !492, atomGroup: 20, atomRank: 2)
!494 = !DILocation(line: 208, column: 41, scope: !492, atomGroup: 20, atomRank: 1)
!495 = !DILocation(line: 214, column: 5, scope: !446, atomGroup: 24, atomRank: 1)
!496 = !DILocation(line: 215, column: 1, scope: !446, atomGroup: 25, atomRank: 1)
!497 = !DISubprogram(name: "BtlChar_TestFlag", scope: !2, file: !2, line: 36, type: !498, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!498 = !DISubroutineType(types: !499)
!499 = !{!29, !139, !29}
!500 = !DISubprogram(name: "BtlSuper_GetPromptRow", scope: !2, file: !2, line: 40, type: !501, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!501 = !DISubroutineType(types: !502)
!502 = !{!503, !139, !29}
!503 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !504, size: 64)
!504 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlInputSwitchEntry", file: !58, line: 209, baseType: !505)
!505 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlInputSwitchEntry", file: !58, line: 206, size: 24, elements: !506)
!506 = !{!507, !508}
!507 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !505, file: !58, line: 207, baseType: !124, size: 16)
!508 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !505, file: !58, line: 208, baseType: !82, size: 8, offset: 16)
!509 = distinct !DISubprogram(name: "BtlInput_MergeStick", scope: !2, file: !2, line: 218, type: !510, scopeLine: 218, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !512, keyInstructions: true)
!510 = !DISubroutineType(types: !511)
!511 = !{!62, !139, !62, !303}
!512 = !{!513, !514, !515, !516, !519, !520, !521}
!513 = !DILocalVariable(name: "chr", arg: 1, scope: !509, file: !2, line: 218, type: !139)
!514 = !DILocalVariable(name: "buttons", arg: 2, scope: !509, file: !2, line: 218, type: !62)
!515 = !DILocalVariable(name: "stick", arg: 3, scope: !509, file: !2, line: 218, type: !303)
!516 = !DILocalVariable(name: "x", scope: !517, file: !2, line: 233, type: !21)
!517 = distinct !DILexicalBlock(scope: !518, file: !2, line: 232, column: 12)
!518 = distinct !DILexicalBlock(scope: !509, file: !2, line: 219, column: 9)
!519 = !DILocalVariable(name: "y", scope: !517, file: !2, line: 234, type: !21)
!520 = !DILocalVariable(name: "dx", scope: !517, file: !2, line: 235, type: !29)
!521 = !DILocalVariable(name: "dy", scope: !517, file: !2, line: 236, type: !29)
!522 = !DILocation(line: 0, scope: !509)
!523 = !DILocation(line: 219, column: 17, scope: !518)
!524 = !DILocation(line: 219, column: 17, scope: !518, atomGroup: 1, atomRank: 2)
!525 = !DILocation(line: 219, column: 17, scope: !518, atomGroup: 1, atomRank: 1)
!526 = !DILocation(line: 226, column: 21, scope: !527)
!527 = distinct !DILexicalBlock(scope: !528, file: !2, line: 226, column: 13)
!528 = distinct !DILexicalBlock(scope: !518, file: !2, line: 219, column: 31)
!529 = !DILocation(line: 223, column: 21, scope: !530, atomGroup: 4, atomRank: 1)
!530 = distinct !DILexicalBlock(scope: !528, file: !2, line: 223, column: 13)
!531 = !DILocation(line: 226, column: 21, scope: !527, atomGroup: 6, atomRank: 2)
!532 = !DILocation(line: 226, column: 21, scope: !527, atomGroup: 6, atomRank: 1)
!533 = !DILocation(line: 227, column: 13, scope: !534)
!534 = distinct !DILexicalBlock(scope: !527, file: !2, line: 226, column: 35)
!535 = !DILocation(line: 227, column: 22, scope: !534, atomGroup: 7, atomRank: 1)
!536 = !DILocation(line: 228, column: 9, scope: !534)
!537 = !DILocation(line: 229, column: 21, scope: !538)
!538 = distinct !DILexicalBlock(scope: !528, file: !2, line: 229, column: 13)
!539 = !DILocation(line: 229, column: 21, scope: !538, atomGroup: 8, atomRank: 2)
!540 = !DILocation(line: 229, column: 21, scope: !538, atomGroup: 8, atomRank: 1)
!541 = !DILocation(line: 230, column: 13, scope: !542)
!542 = distinct !DILexicalBlock(scope: !538, file: !2, line: 229, column: 35)
!543 = !DILocation(line: 230, column: 22, scope: !542, atomGroup: 9, atomRank: 1)
!544 = !DILocation(line: 231, column: 9, scope: !542)
!545 = !DILocation(line: 233, column: 16, scope: !517, atomGroup: 10, atomRank: 2)
!546 = !DILocation(line: 0, scope: !517)
!547 = !DILocation(line: 234, column: 16, scope: !517)
!548 = !DILocation(line: 234, column: 16, scope: !517, atomGroup: 11, atomRank: 2)
!549 = !DILocation(line: 235, column: 32, scope: !517)
!550 = !DILocation(line: 235, column: 34, scope: !517)
!551 = !DILocation(line: 235, column: 18, scope: !517, atomGroup: 12, atomRank: 2)
!552 = !DILocation(line: 236, column: 32, scope: !517)
!553 = !DILocation(line: 236, column: 34, scope: !517)
!554 = !DILocation(line: 236, column: 18, scope: !517, atomGroup: 13, atomRank: 2)
!555 = !DILocation(line: 238, column: 16, scope: !556, atomGroup: 14, atomRank: 2)
!556 = distinct !DILexicalBlock(scope: !517, file: !2, line: 238, column: 13)
!557 = !DILocation(line: 238, column: 21, scope: !556, atomGroup: 14, atomRank: 1)
!558 = !DILocation(line: 239, column: 20, scope: !559, atomGroup: 16, atomRank: 2)
!559 = distinct !DILexicalBlock(scope: !560, file: !2, line: 239, column: 17)
!560 = distinct !DILexicalBlock(scope: !556, file: !2, line: 238, column: 33)
!561 = !DILocation(line: 239, column: 20, scope: !559, atomGroup: 16, atomRank: 1)
!562 = !DILocation(line: 240, column: 29, scope: !563, atomGroup: 18, atomRank: 2)
!563 = distinct !DILexicalBlock(scope: !559, file: !2, line: 239, column: 26)
!564 = !DILocation(line: 240, column: 27, scope: !563, atomGroup: 18, atomRank: 1)
!565 = !DILocation(line: 241, column: 13, scope: !563)
!566 = !DILocation(line: 242, column: 29, scope: !567, atomGroup: 20, atomRank: 2)
!567 = distinct !DILexicalBlock(scope: !559, file: !2, line: 241, column: 20)
!568 = !DILocation(line: 242, column: 27, scope: !567, atomGroup: 20, atomRank: 1)
!569 = !DILocation(line: 246, column: 5, scope: !509, atomGroup: 21, atomRank: 1)
!570 = distinct !DISubprogram(name: "BtlInput_BuildCommands", scope: !2, file: !2, line: 250, type: !571, scopeLine: 250, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !573, keyInstructions: true)
!571 = !DISubroutineType(types: !572)
!572 = !{!62, !139, !62, !62}
!573 = !{!574, !575, !576, !577, !578, !579, !580, !581}
!574 = !DILocalVariable(name: "chr", arg: 1, scope: !570, file: !2, line: 250, type: !139)
!575 = !DILocalVariable(name: "held", arg: 2, scope: !570, file: !2, line: 250, type: !62)
!576 = !DILocalVariable(name: "prev", arg: 3, scope: !570, file: !2, line: 250, type: !62)
!577 = !DILocalVariable(name: "in", scope: !570, file: !2, line: 251, type: !310)
!578 = !DILocalVariable(name: "cmd", scope: !570, file: !2, line: 252, type: !62)
!579 = !DILocalVariable(name: "released", scope: !570, file: !2, line: 253, type: !62)
!580 = !DILocalVariable(name: "pressed", scope: !570, file: !2, line: 254, type: !62)
!581 = !DILocalVariable(name: "charge", scope: !582, file: !2, line: 257, type: !62)
!582 = distinct !DILexicalBlock(scope: !583, file: !2, line: 256, column: 28)
!583 = distinct !DILexicalBlock(scope: !570, file: !2, line: 256, column: 9)
!584 = !DILocation(line: 0, scope: !570)
!585 = !DILocation(line: 251, column: 46, scope: !570, atomGroup: 1, atomRank: 3)
!586 = !DILocation(line: 251, column: 40, scope: !570, atomGroup: 1, atomRank: 2)
!587 = !DILocation(line: 254, column: 26, scope: !570)
!588 = !DILocation(line: 254, column: 24, scope: !570, atomGroup: 4, atomRank: 2)
!589 = !DILocation(line: 256, column: 14, scope: !583)
!590 = !DILocation(line: 256, column: 14, scope: !583, atomGroup: 5, atomRank: 2)
!591 = !DILocation(line: 256, column: 14, scope: !583, atomGroup: 5, atomRank: 1)
!592 = !DILocation(line: 264, column: 17, scope: !593)
!593 = distinct !DILexicalBlock(scope: !570, file: !2, line: 264, column: 9)
!594 = !DILocation(line: 264, column: 17, scope: !593, atomGroup: 10, atomRank: 2)
!595 = !DILocation(line: 264, column: 17, scope: !593, atomGroup: 10, atomRank: 1)
!596 = !DILocation(line: 267, column: 18, scope: !597, atomGroup: 13, atomRank: 1)
!597 = distinct !DILexicalBlock(scope: !598, file: !2, line: 267, column: 13)
!598 = distinct !DILexicalBlock(scope: !593, file: !2, line: 264, column: 31)
!599 = !DILocation(line: 270, column: 18, scope: !600)
!600 = distinct !DILexicalBlock(scope: !598, file: !2, line: 270, column: 13)
!601 = !DILocation(line: 270, column: 18, scope: !600, atomGroup: 15, atomRank: 2)
!602 = !DILocation(line: 270, column: 18, scope: !600, atomGroup: 15, atomRank: 1)
!603 = !DILocation(line: 273, column: 18, scope: !604)
!604 = distinct !DILexicalBlock(scope: !598, file: !2, line: 273, column: 13)
!605 = !DILocation(line: 273, column: 18, scope: !604, atomGroup: 17, atomRank: 2)
!606 = !DILocation(line: 273, column: 18, scope: !604, atomGroup: 17, atomRank: 1)
!607 = !DILocation(line: 276, column: 18, scope: !608)
!608 = distinct !DILexicalBlock(scope: !598, file: !2, line: 276, column: 13)
!609 = !DILocation(line: 276, column: 18, scope: !608, atomGroup: 19, atomRank: 2)
!610 = !DILocation(line: 276, column: 18, scope: !608, atomGroup: 19, atomRank: 1)
!611 = !DILocation(line: 279, column: 18, scope: !612)
!612 = distinct !DILexicalBlock(scope: !598, file: !2, line: 279, column: 13)
!613 = !DILocation(line: 279, column: 18, scope: !612, atomGroup: 21, atomRank: 2)
!614 = !DILocation(line: 279, column: 18, scope: !612, atomGroup: 21, atomRank: 1)
!615 = !DILocation(line: 282, column: 20, scope: !616)
!616 = distinct !DILexicalBlock(scope: !598, file: !2, line: 282, column: 13)
!617 = !DILocation(line: 282, column: 20, scope: !616, atomGroup: 23, atomRank: 2)
!618 = !DILocation(line: 282, column: 13, scope: !616, atomGroup: 23, atomRank: 1)
!619 = !DILocation(line: 284, column: 17, scope: !620)
!620 = distinct !DILexicalBlock(scope: !621, file: !2, line: 284, column: 17)
!621 = distinct !DILexicalBlock(scope: !616, file: !2, line: 282, column: 35)
!622 = !DILocation(line: 284, column: 50, scope: !620, atomGroup: 25, atomRank: 2)
!623 = !DILocation(line: 284, column: 50, scope: !620, atomGroup: 25, atomRank: 1)
!624 = !DILocation(line: 289, column: 14, scope: !625)
!625 = distinct !DILexicalBlock(scope: !570, file: !2, line: 289, column: 9)
!626 = !DILocation(line: 289, column: 14, scope: !625, atomGroup: 27, atomRank: 2)
!627 = !DILocation(line: 289, column: 14, scope: !625, atomGroup: 27, atomRank: 1)
!628 = !DILocation(line: 298, column: 14, scope: !629, atomGroup: 33, atomRank: 1)
!629 = distinct !DILexicalBlock(scope: !570, file: !2, line: 298, column: 9)
!630 = !DILocation(line: 299, column: 21, scope: !631)
!631 = distinct !DILexicalBlock(scope: !632, file: !2, line: 299, column: 13)
!632 = distinct !DILexicalBlock(scope: !629, file: !2, line: 298, column: 28)
!633 = !DILocation(line: 299, column: 21, scope: !631, atomGroup: 34, atomRank: 2)
!634 = !DILocation(line: 299, column: 21, scope: !631, atomGroup: 34, atomRank: 1)
!635 = !DILocation(line: 300, column: 22, scope: !636)
!636 = distinct !DILexicalBlock(scope: !637, file: !2, line: 300, column: 17)
!637 = distinct !DILexicalBlock(scope: !631, file: !2, line: 299, column: 35)
!638 = !DILocation(line: 300, column: 22, scope: !636, atomGroup: 35, atomRank: 2)
!639 = !DILocation(line: 300, column: 22, scope: !636, atomGroup: 35, atomRank: 1)
!640 = !DILocation(line: 301, column: 21, scope: !641, atomGroup: 36, atomRank: 2)
!641 = distinct !DILexicalBlock(scope: !636, file: !2, line: 300, column: 36)
!642 = !DILocation(line: 302, column: 13, scope: !641)
!643 = !DILocation(line: 302, column: 29, scope: !644)
!644 = distinct !DILexicalBlock(scope: !636, file: !2, line: 302, column: 24)
!645 = !DILocation(line: 302, column: 29, scope: !644, atomGroup: 37, atomRank: 2)
!646 = !DILocation(line: 302, column: 29, scope: !644, atomGroup: 37, atomRank: 1)
!647 = !DILocation(line: 303, column: 21, scope: !648, atomGroup: 38, atomRank: 2)
!648 = distinct !DILexicalBlock(scope: !644, file: !2, line: 302, column: 43)
!649 = !DILocation(line: 304, column: 13, scope: !648)
!650 = !DILocation(line: 305, column: 21, scope: !651, atomGroup: 39, atomRank: 2)
!651 = distinct !DILexicalBlock(scope: !644, file: !2, line: 304, column: 20)
!652 = !DILocation(line: 308, column: 21, scope: !653)
!653 = distinct !DILexicalBlock(scope: !632, file: !2, line: 308, column: 13)
!654 = !DILocation(line: 308, column: 21, scope: !653, atomGroup: 40, atomRank: 2)
!655 = !DILocation(line: 308, column: 21, scope: !653, atomGroup: 40, atomRank: 1)
!656 = !DILocation(line: 309, column: 22, scope: !657)
!657 = distinct !DILexicalBlock(scope: !658, file: !2, line: 309, column: 17)
!658 = distinct !DILexicalBlock(scope: !653, file: !2, line: 308, column: 35)
!659 = !DILocation(line: 309, column: 22, scope: !657, atomGroup: 41, atomRank: 2)
!660 = !DILocation(line: 309, column: 22, scope: !657, atomGroup: 41, atomRank: 1)
!661 = !DILocation(line: 310, column: 21, scope: !662, atomGroup: 42, atomRank: 2)
!662 = distinct !DILexicalBlock(scope: !657, file: !2, line: 309, column: 36)
!663 = !DILocation(line: 311, column: 13, scope: !662)
!664 = !DILocation(line: 312, column: 21, scope: !665, atomGroup: 43, atomRank: 2)
!665 = distinct !DILexicalBlock(scope: !657, file: !2, line: 311, column: 20)
!666 = !DILocation(line: 253, column: 26, scope: !570, atomGroup: 3, atomRank: 2)
!667 = !DILocation(line: 316, column: 18, scope: !668)
!668 = distinct !DILexicalBlock(scope: !570, file: !2, line: 316, column: 9)
!669 = !DILocation(line: 316, column: 18, scope: !668, atomGroup: 44, atomRank: 2)
!670 = !DILocation(line: 316, column: 18, scope: !668, atomGroup: 44, atomRank: 1)
!671 = !DILocation(line: 317, column: 13, scope: !672)
!672 = distinct !DILexicalBlock(scope: !673, file: !2, line: 317, column: 13)
!673 = distinct !DILexicalBlock(scope: !668, file: !2, line: 316, column: 32)
!674 = !DILocation(line: 317, column: 42, scope: !672, atomGroup: 45, atomRank: 2)
!675 = !DILocation(line: 317, column: 42, scope: !672, atomGroup: 45, atomRank: 1)
!676 = !DILocation(line: 321, column: 14, scope: !677, atomGroup: 47, atomRank: 2)
!677 = distinct !DILexicalBlock(scope: !570, file: !2, line: 321, column: 9)
!678 = !DILocation(line: 321, column: 14, scope: !677, atomGroup: 47, atomRank: 1)
!679 = !DILocation(line: 322, column: 21, scope: !680, atomGroup: 48, atomRank: 1)
!680 = distinct !DILexicalBlock(scope: !681, file: !2, line: 322, column: 13)
!681 = distinct !DILexicalBlock(scope: !677, file: !2, line: 321, column: 28)
!682 = !DILocation(line: 325, column: 13, scope: !683)
!683 = distinct !DILexicalBlock(scope: !681, file: !2, line: 325, column: 13)
!684 = !DILocation(line: 325, column: 42, scope: !683, atomGroup: 50, atomRank: 2)
!685 = !DILocation(line: 325, column: 42, scope: !683, atomGroup: 50, atomRank: 1)
!686 = !DILocation(line: 329, column: 18, scope: !687)
!687 = distinct !DILexicalBlock(scope: !681, file: !2, line: 329, column: 13)
!688 = !DILocation(line: 329, column: 18, scope: !687, atomGroup: 53, atomRank: 2)
!689 = !DILocation(line: 329, column: 18, scope: !687, atomGroup: 53, atomRank: 1)
!690 = !DILocation(line: 330, column: 17, scope: !691, atomGroup: 54, atomRank: 2)
!691 = distinct !DILexicalBlock(scope: !687, file: !2, line: 329, column: 32)
!692 = !DILocation(line: 331, column: 9, scope: !691)
!693 = !DILocation(line: 331, column: 25, scope: !694)
!694 = distinct !DILexicalBlock(scope: !687, file: !2, line: 331, column: 20)
!695 = !DILocation(line: 331, column: 25, scope: !694, atomGroup: 55, atomRank: 2)
!696 = !DILocation(line: 331, column: 25, scope: !694, atomGroup: 55, atomRank: 1)
!697 = !DILocation(line: 332, column: 17, scope: !698, atomGroup: 56, atomRank: 2)
!698 = distinct !DILexicalBlock(scope: !694, file: !2, line: 331, column: 39)
!699 = !DILocation(line: 333, column: 9, scope: !698)
!700 = !DILocation(line: 333, column: 25, scope: !701)
!701 = distinct !DILexicalBlock(scope: !694, file: !2, line: 333, column: 20)
!702 = !DILocation(line: 333, column: 25, scope: !701, atomGroup: 57, atomRank: 2)
!703 = !DILocation(line: 333, column: 25, scope: !701, atomGroup: 57, atomRank: 1)
!704 = !DILocation(line: 334, column: 17, scope: !705, atomGroup: 58, atomRank: 2)
!705 = distinct !DILexicalBlock(scope: !701, file: !2, line: 333, column: 39)
!706 = !DILocation(line: 335, column: 9, scope: !705)
!707 = !DILocation(line: 335, column: 25, scope: !708)
!708 = distinct !DILexicalBlock(scope: !701, file: !2, line: 335, column: 20)
!709 = !DILocation(line: 335, column: 25, scope: !708, atomGroup: 59, atomRank: 2)
!710 = !DILocation(line: 335, column: 25, scope: !708, atomGroup: 59, atomRank: 1)
!711 = !DILocation(line: 339, column: 13, scope: !712, atomGroup: 61, atomRank: 2)
!712 = distinct !DILexicalBlock(scope: !677, file: !2, line: 338, column: 12)
!713 = !DILocation(line: 0, scope: !677)
!714 = !DILocation(line: 341, column: 18, scope: !715)
!715 = distinct !DILexicalBlock(scope: !570, file: !2, line: 341, column: 9)
!716 = !DILocation(line: 341, column: 18, scope: !715, atomGroup: 62, atomRank: 2)
!717 = !DILocation(line: 341, column: 32, scope: !715, atomGroup: 62, atomRank: 1)
!718 = !DILocation(line: 342, column: 18, scope: !719)
!719 = distinct !DILexicalBlock(scope: !720, file: !2, line: 342, column: 13)
!720 = distinct !DILexicalBlock(scope: !715, file: !2, line: 341, column: 57)
!721 = !DILocation(line: 342, column: 18, scope: !719, atomGroup: 64, atomRank: 2)
!722 = !DILocation(line: 342, column: 18, scope: !719, atomGroup: 64, atomRank: 1)
!723 = !DILocation(line: 343, column: 17, scope: !724, atomGroup: 65, atomRank: 2)
!724 = distinct !DILexicalBlock(scope: !719, file: !2, line: 342, column: 32)
!725 = !DILocation(line: 344, column: 9, scope: !724)
!726 = !DILocation(line: 344, column: 25, scope: !727)
!727 = distinct !DILexicalBlock(scope: !719, file: !2, line: 344, column: 20)
!728 = !DILocation(line: 344, column: 25, scope: !727, atomGroup: 66, atomRank: 2)
!729 = !DILocation(line: 344, column: 25, scope: !727, atomGroup: 66, atomRank: 1)
!730 = !DILocation(line: 345, column: 17, scope: !731, atomGroup: 67, atomRank: 2)
!731 = distinct !DILexicalBlock(scope: !727, file: !2, line: 344, column: 39)
!732 = !DILocation(line: 346, column: 9, scope: !731)
!733 = !DILocation(line: 346, column: 25, scope: !734)
!734 = distinct !DILexicalBlock(scope: !727, file: !2, line: 346, column: 20)
!735 = !DILocation(line: 346, column: 25, scope: !734, atomGroup: 68, atomRank: 2)
!736 = !DILocation(line: 346, column: 25, scope: !734, atomGroup: 68, atomRank: 1)
!737 = !DILocation(line: 347, column: 17, scope: !738, atomGroup: 69, atomRank: 2)
!738 = distinct !DILexicalBlock(scope: !734, file: !2, line: 346, column: 39)
!739 = !DILocation(line: 348, column: 9, scope: !738)
!740 = !DILocation(line: 349, column: 17, scope: !741, atomGroup: 70, atomRank: 2)
!741 = distinct !DILexicalBlock(scope: !734, file: !2, line: 348, column: 16)
!742 = !DILocation(line: 352, column: 17, scope: !743, atomGroup: 71, atomRank: 1)
!743 = distinct !DILexicalBlock(scope: !570, file: !2, line: 352, column: 9)
!744 = !DILocation(line: 355, column: 17, scope: !745)
!745 = distinct !DILexicalBlock(scope: !570, file: !2, line: 355, column: 9)
!746 = !DILocation(line: 355, column: 17, scope: !745, atomGroup: 73, atomRank: 2)
!747 = !DILocation(line: 355, column: 17, scope: !745, atomGroup: 73, atomRank: 1)
!748 = !DILocation(line: 358, column: 14, scope: !749)
!749 = distinct !DILexicalBlock(scope: !570, file: !2, line: 358, column: 9)
!750 = !DILocation(line: 358, column: 22, scope: !749, atomGroup: 75, atomRank: 2)
!751 = !DILocation(line: 358, column: 22, scope: !749, atomGroup: 75, atomRank: 1)
!752 = !DILocation(line: 359, column: 13, scope: !753)
!753 = distinct !DILexicalBlock(scope: !754, file: !2, line: 359, column: 13)
!754 = distinct !DILexicalBlock(scope: !749, file: !2, line: 358, column: 28)
!755 = !DILocation(line: 359, column: 13, scope: !753, atomGroup: 76, atomRank: 2)
!756 = !DILocation(line: 359, column: 13, scope: !753, atomGroup: 76, atomRank: 1)
!757 = !DILocation(line: 363, column: 5, scope: !570, atomGroup: 79, atomRank: 1)
!758 = distinct !DISubprogram(name: "BtlInput_BuildRecord", scope: !2, file: !2, line: 367, type: !759, scopeLine: 367, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !761, keyInstructions: true)
!759 = !DISubroutineType(types: !760)
!760 = !{null, !139}
!761 = !{!762, !763, !764, !765, !766, !767, !768, !769, !770, !771, !774, !775}
!762 = !DILocalVariable(name: "chr", arg: 1, scope: !758, file: !2, line: 367, type: !139)
!763 = !DILocalVariable(name: "stick", scope: !758, file: !2, line: 368, type: !124)
!764 = !DILocalVariable(name: "fstick", scope: !758, file: !2, line: 369, type: !100)
!765 = !DILocalVariable(name: "buttons", scope: !758, file: !2, line: 370, type: !62)
!766 = !DILocalVariable(name: "in", scope: !758, file: !2, line: 371, type: !310)
!767 = !DILocalVariable(name: "commands", scope: !758, file: !2, line: 372, type: !62)
!768 = !DILocalVariable(name: "prevButtons", scope: !758, file: !2, line: 373, type: !62)
!769 = !DILocalVariable(name: "prevCommands", scope: !758, file: !2, line: 374, type: !62)
!770 = !DILocalVariable(name: "active", scope: !758, file: !2, line: 375, type: !29)
!771 = !DILocalVariable(name: "x", scope: !772, file: !2, line: 382, type: !24)
!772 = distinct !DILexicalBlock(scope: !773, file: !2, line: 381, column: 24)
!773 = distinct !DILexicalBlock(scope: !758, file: !2, line: 381, column: 9)
!774 = !DILocalVariable(name: "y", scope: !772, file: !2, line: 383, type: !24)
!775 = !DILocalVariable(name: "raw", scope: !776, file: !2, line: 408, type: !310)
!776 = distinct !DILexicalBlock(scope: !773, file: !2, line: 407, column: 12)
!777 = distinct !DIAssignID()
!778 = !DILocation(line: 0, scope: !758)
!779 = distinct !DIAssignID()
!780 = !DILocation(line: 368, column: 5, scope: !758)
!781 = !DILocation(line: 370, column: 5, scope: !758)
!782 = !DILocation(line: 371, column: 46, scope: !758, atomGroup: 1, atomRank: 3)
!783 = !DILocation(line: 371, column: 40, scope: !758, atomGroup: 1, atomRank: 2)
!784 = distinct !DIAssignID()
!785 = !DILocation(line: 378, column: 30, scope: !758)
!786 = !DILocation(line: 378, column: 34, scope: !758)
!787 = !DILocation(line: 378, column: 34, scope: !758, atomGroup: 3, atomRank: 2)
!788 = !DILocation(line: 379, column: 35, scope: !758)
!789 = !DILocation(line: 379, column: 35, scope: !758, atomGroup: 4, atomRank: 2)
!790 = !DILocation(line: 380, column: 25, scope: !758, atomGroup: 6, atomRank: 1)
!791 = distinct !DIAssignID()
!792 = !DILocation(line: 380, column: 5, scope: !758)
!793 = !DILocation(line: 380, column: 14, scope: !758, atomGroup: 5, atomRank: 1)
!794 = distinct !DIAssignID()
!795 = !DILocation(line: 381, column: 14, scope: !773)
!796 = !DILocation(line: 381, column: 9, scope: !773, atomGroup: 7, atomRank: 2)
!797 = !DILocation(line: 381, column: 9, scope: !773, atomGroup: 7, atomRank: 1)
!798 = !DILocation(line: 382, column: 22, scope: !772)
!799 = !DILocation(line: 382, column: 22, scope: !772, atomGroup: 8, atomRank: 2)
!800 = !DILocation(line: 0, scope: !772)
!801 = !DILocation(line: 383, column: 22, scope: !772)
!802 = !DILocation(line: 383, column: 22, scope: !772, atomGroup: 9, atomRank: 2)
!803 = !DILocation(line: 385, column: 24, scope: !772)
!804 = !DILocation(line: 385, column: 24, scope: !772, atomGroup: 10, atomRank: 2)
!805 = distinct !DIAssignID()
!806 = !DILocation(line: 387, column: 72, scope: !807)
!807 = distinct !DILexicalBlock(scope: !808, file: !2, line: 387, column: 48)
!808 = distinct !DILexicalBlock(scope: !772, file: !2, line: 387, column: 9)
!809 = !DILocation(line: 387, column: 48, scope: !807)
!810 = !DILocation(line: 387, column: 48, scope: !807, atomGroup: 11, atomRank: 2)
!811 = !DILocation(line: 387, column: 48, scope: !807, atomGroup: 11, atomRank: 1)
!812 = distinct !DIAssignID()
!813 = !DILocation(line: 391, column: 21, scope: !814, atomGroup: 17, atomRank: 1)
!814 = distinct !DILexicalBlock(scope: !772, file: !2, line: 391, column: 13)
!815 = !DILocation(line: 394, column: 21, scope: !816)
!816 = distinct !DILexicalBlock(scope: !772, file: !2, line: 394, column: 13)
!817 = !DILocation(line: 394, column: 21, scope: !816, atomGroup: 19, atomRank: 2)
!818 = !DILocation(line: 394, column: 21, scope: !816, atomGroup: 19, atomRank: 1)
!819 = !DILocation(line: 395, column: 21, scope: !820, atomGroup: 20, atomRank: 2)
!820 = distinct !DILexicalBlock(scope: !816, file: !2, line: 394, column: 35)
!821 = !DILocation(line: 395, column: 21, scope: !820, atomGroup: 20, atomRank: 1)
!822 = distinct !DIAssignID()
!823 = !DILocation(line: 396, column: 9, scope: !820)
!824 = !DILocation(line: 397, column: 13, scope: !825)
!825 = distinct !DILexicalBlock(scope: !772, file: !2, line: 397, column: 13)
!826 = distinct !DIAssignID()
!827 = !DILocation(line: 397, column: 21, scope: !825, atomGroup: 21, atomRank: 1)
!828 = distinct !DIAssignID()
!829 = !DILocation(line: 400, column: 21, scope: !830, atomGroup: 23, atomRank: 1)
!830 = distinct !DILexicalBlock(scope: !772, file: !2, line: 400, column: 13)
!831 = !DILocation(line: 50, column: 16, scope: !18, inlinedAt: !832)
!832 = distinct !DILocation(line: 403, column: 20, scope: !772)
!833 = !DILocation(line: 50, column: 32, scope: !18, inlinedAt: !832)
!834 = !DILocation(line: 50, column: 49, scope: !18, inlinedAt: !832, atomGroup: 1, atomRank: 3)
!835 = !DILocation(line: 50, column: 13, scope: !18, inlinedAt: !832, atomGroup: 1, atomRank: 2)
!836 = !DILocation(line: 52, column: 11, scope: !37, inlinedAt: !832, atomGroup: 2, atomRank: 1)
!837 = !DILocation(line: 55, column: 11, scope: !39, inlinedAt: !832, atomGroup: 4, atomRank: 1)
!838 = !DILocation(line: 50, column: 16, scope: !18, inlinedAt: !839)
!839 = distinct !DILocation(line: 404, column: 20, scope: !772)
!840 = !DILocation(line: 50, column: 32, scope: !18, inlinedAt: !839)
!841 = !DILocation(line: 50, column: 49, scope: !18, inlinedAt: !839, atomGroup: 1, atomRank: 3)
!842 = !DILocation(line: 50, column: 13, scope: !18, inlinedAt: !839, atomGroup: 1, atomRank: 2)
!843 = !DILocation(line: 52, column: 11, scope: !37, inlinedAt: !839, atomGroup: 2, atomRank: 1)
!844 = !DILocation(line: 55, column: 11, scope: !39, inlinedAt: !839, atomGroup: 4, atomRank: 1)
!845 = !DILocation(line: 405, column: 44, scope: !772)
!846 = !DILocation(line: 0, scope: !18, inlinedAt: !832)
!847 = !DILocation(line: 58, column: 12, scope: !18, inlinedAt: !832, atomGroup: 7, atomRank: 2)
!848 = !DILocation(line: 403, column: 18, scope: !772, atomGroup: 25, atomRank: 1)
!849 = distinct !DIAssignID()
!850 = !DILocation(line: 0, scope: !18, inlinedAt: !839)
!851 = !DILocation(line: 58, column: 12, scope: !18, inlinedAt: !839, atomGroup: 7, atomRank: 2)
!852 = !DILocation(line: 404, column: 18, scope: !772, atomGroup: 26, atomRank: 1)
!853 = distinct !DIAssignID()
!854 = !DILocation(line: 0, scope: !509, inlinedAt: !855)
!855 = distinct !DILocation(line: 405, column: 19, scope: !772)
!856 = !DILocation(line: 219, column: 17, scope: !518, inlinedAt: !855)
!857 = !DILocation(line: 219, column: 17, scope: !518, inlinedAt: !855, atomGroup: 1, atomRank: 2)
!858 = !DILocation(line: 219, column: 17, scope: !518, inlinedAt: !855, atomGroup: 1, atomRank: 1)
!859 = !DILocation(line: 226, column: 21, scope: !527, inlinedAt: !855)
!860 = !DILocation(line: 223, column: 21, scope: !530, inlinedAt: !855, atomGroup: 4, atomRank: 1)
!861 = distinct !DIAssignID()
!862 = distinct !DIAssignID()
!863 = !DILocation(line: 405, column: 17, scope: !772, atomGroup: 27, atomRank: 1)
!864 = !DILocation(line: 405, column: 17, scope: !772)
!865 = !DILocation(line: 0, scope: !517, inlinedAt: !855)
!866 = !DILocation(line: 235, column: 34, scope: !517, inlinedAt: !855)
!867 = !DILocation(line: 235, column: 18, scope: !517, inlinedAt: !855, atomGroup: 12, atomRank: 2)
!868 = !DILocation(line: 236, column: 34, scope: !517, inlinedAt: !855)
!869 = !DILocation(line: 236, column: 18, scope: !517, inlinedAt: !855, atomGroup: 13, atomRank: 2)
!870 = !DILocation(line: 238, column: 16, scope: !556, inlinedAt: !855, atomGroup: 14, atomRank: 2)
!871 = !DILocation(line: 238, column: 21, scope: !556, inlinedAt: !855, atomGroup: 14, atomRank: 1)
!872 = !DILocation(line: 239, column: 20, scope: !559, inlinedAt: !855, atomGroup: 16, atomRank: 2)
!873 = !DILocation(line: 239, column: 20, scope: !559, inlinedAt: !855, atomGroup: 16, atomRank: 1)
!874 = !DILocation(line: 240, column: 29, scope: !563, inlinedAt: !855, atomGroup: 18, atomRank: 2)
!875 = !DILocation(line: 240, column: 27, scope: !563, inlinedAt: !855, atomGroup: 18, atomRank: 1)
!876 = !DILocation(line: 241, column: 13, scope: !563, inlinedAt: !855)
!877 = !DILocation(line: 242, column: 29, scope: !567, inlinedAt: !855, atomGroup: 20, atomRank: 2)
!878 = !DILocation(line: 242, column: 27, scope: !567, inlinedAt: !855, atomGroup: 20, atomRank: 1)
!879 = !DILocation(line: 229, column: 21, scope: !538, inlinedAt: !855, atomGroup: 8, atomRank: 1)
!880 = !DILocation(line: 0, scope: !776)
!881 = !DILocation(line: 410, column: 17, scope: !882, atomGroup: 30, atomRank: 2)
!882 = distinct !DILexicalBlock(scope: !776, file: !2, line: 410, column: 13)
!883 = !DILocation(line: 410, column: 17, scope: !882, atomGroup: 30, atomRank: 1)
!884 = !DILocation(line: 411, column: 50, scope: !885)
!885 = distinct !DILexicalBlock(scope: !882, file: !2, line: 410, column: 23)
!886 = !DILocation(line: 411, column: 64, scope: !885)
!887 = !DILocation(line: 411, column: 59, scope: !885)
!888 = !DILocation(line: 0, scope: !172, inlinedAt: !889)
!889 = distinct !DILocation(line: 411, column: 23, scope: !885)
!890 = !DILocation(line: 76, column: 5, scope: !172, inlinedAt: !889, atomGroup: 366, atomRank: 1)
!891 = !DILocation(line: 77, column: 21, scope: !182, inlinedAt: !889, atomGroup: 5, atomRank: 2)
!892 = !DILocation(line: 0, scope: !182, inlinedAt: !889)
!893 = !DILocation(line: 0, scope: !189, inlinedAt: !889)
!894 = !DILocation(line: 79, column: 17, scope: !189, inlinedAt: !889, atomGroup: 6, atomRank: 1)
!895 = !DILocation(line: 76, column: 19, scope: !183, inlinedAt: !889, atomGroup: 3, atomRank: 1)
!896 = !DILocation(line: 76, column: 5, scope: !172, inlinedAt: !889, atomGroup: 4, atomRank: 1)
!897 = distinct !{!897, !898, !899}
!898 = !DILocation(line: 76, column: 5, scope: !172, inlinedAt: !889)
!899 = !DILocation(line: 89, column: 5, scope: !172, inlinedAt: !889)
!900 = !DILocation(line: 88, column: 13, scope: !182, inlinedAt: !889, atomGroup: 11, atomRank: 2)
!901 = !DILocation(line: 77, column: 21, scope: !182, inlinedAt: !889, atomGroup: 414, atomRank: 2)
!902 = !DILocation(line: 79, column: 17, scope: !189, inlinedAt: !889)
!903 = !DILocation(line: 79, column: 17, scope: !189, inlinedAt: !889, atomGroup: 415, atomRank: 2)
!904 = !DILocation(line: 79, column: 17, scope: !189, inlinedAt: !889, atomGroup: 415, atomRank: 1)
!905 = !DILocation(line: 88, column: 13, scope: !182, inlinedAt: !889, atomGroup: 416, atomRank: 2)
!906 = !DILocation(line: 76, column: 26, scope: !183, inlinedAt: !889, atomGroup: 417, atomRank: 2)
!907 = !DILocation(line: 76, column: 5, scope: !172, inlinedAt: !889, atomGroup: 419, atomRank: 1)
!908 = distinct !DIAssignID()
!909 = !DILocation(line: 412, column: 29, scope: !885)
!910 = !DILocation(line: 412, column: 29, scope: !885, atomGroup: 32, atomRank: 2)
!911 = !DILocation(line: 412, column: 22, scope: !885, atomGroup: 32, atomRank: 1)
!912 = distinct !DIAssignID()
!913 = !DILocation(line: 413, column: 29, scope: !885)
!914 = !DILocation(line: 413, column: 29, scope: !885, atomGroup: 33, atomRank: 2)
!915 = !DILocation(line: 413, column: 22, scope: !885, atomGroup: 33, atomRank: 1)
!916 = distinct !DIAssignID()
!917 = !DILocation(line: 0, scope: !509, inlinedAt: !918)
!918 = distinct !DILocation(line: 415, column: 19, scope: !776)
!919 = !DILocation(line: 219, column: 17, scope: !518, inlinedAt: !918)
!920 = !DILocation(line: 219, column: 17, scope: !518, inlinedAt: !918, atomGroup: 1, atomRank: 2)
!921 = !DILocation(line: 219, column: 17, scope: !518, inlinedAt: !918, atomGroup: 1, atomRank: 1)
!922 = !DILocation(line: 226, column: 21, scope: !527, inlinedAt: !918)
!923 = !DILocation(line: 223, column: 21, scope: !530, inlinedAt: !918, atomGroup: 4, atomRank: 1)
!924 = distinct !DIAssignID()
!925 = distinct !DIAssignID()
!926 = !DILocation(line: 415, column: 17, scope: !776, atomGroup: 34, atomRank: 1)
!927 = !DILocation(line: 415, column: 17, scope: !776)
!928 = !DILocation(line: 0, scope: !517, inlinedAt: !918)
!929 = !DILocation(line: 235, column: 32, scope: !517, inlinedAt: !918)
!930 = !DILocation(line: 235, column: 34, scope: !517, inlinedAt: !918)
!931 = !DILocation(line: 235, column: 18, scope: !517, inlinedAt: !918, atomGroup: 12, atomRank: 2)
!932 = !DILocation(line: 236, column: 32, scope: !517, inlinedAt: !918)
!933 = !DILocation(line: 236, column: 34, scope: !517, inlinedAt: !918)
!934 = !DILocation(line: 236, column: 18, scope: !517, inlinedAt: !918, atomGroup: 13, atomRank: 2)
!935 = !DILocation(line: 238, column: 16, scope: !556, inlinedAt: !918, atomGroup: 14, atomRank: 2)
!936 = !DILocation(line: 238, column: 21, scope: !556, inlinedAt: !918, atomGroup: 14, atomRank: 1)
!937 = !DILocation(line: 239, column: 20, scope: !559, inlinedAt: !918, atomGroup: 16, atomRank: 2)
!938 = !DILocation(line: 239, column: 20, scope: !559, inlinedAt: !918, atomGroup: 16, atomRank: 1)
!939 = !DILocation(line: 240, column: 29, scope: !563, inlinedAt: !918, atomGroup: 18, atomRank: 2)
!940 = !DILocation(line: 240, column: 27, scope: !563, inlinedAt: !918, atomGroup: 18, atomRank: 1)
!941 = !DILocation(line: 241, column: 13, scope: !563, inlinedAt: !918)
!942 = !DILocation(line: 242, column: 29, scope: !567, inlinedAt: !918, atomGroup: 20, atomRank: 2)
!943 = !DILocation(line: 242, column: 27, scope: !567, inlinedAt: !918, atomGroup: 20, atomRank: 1)
!944 = !DILocation(line: 229, column: 21, scope: !538, inlinedAt: !918, atomGroup: 8, atomRank: 1)
!945 = distinct !DIAssignID()
!946 = !DILocation(line: 416, column: 73, scope: !776)
!947 = !DILocation(line: 0, scope: !414, inlinedAt: !948)
!948 = distinct !DILocation(line: 416, column: 19, scope: !776)
!949 = !DILocation(line: 164, column: 29, scope: !414, inlinedAt: !948)
!950 = !DILocation(line: 164, column: 27, scope: !414, inlinedAt: !948, atomGroup: 2, atomRank: 2)
!951 = !DILocation(line: 166, column: 5, scope: !414, inlinedAt: !948, atomGroup: 3, atomRank: 1)
!952 = !DILocation(line: 169, column: 26, scope: !431, inlinedAt: !948)
!953 = !DILocation(line: 169, column: 26, scope: !431, inlinedAt: !948, atomGroup: 4, atomRank: 2)
!954 = !DILocation(line: 169, column: 40, scope: !431, inlinedAt: !948, atomGroup: 4, atomRank: 1)
!955 = !DILocation(line: 169, column: 43, scope: !431, inlinedAt: !948)
!956 = !DILocation(line: 169, column: 77, scope: !431, inlinedAt: !948, atomGroup: 5, atomRank: 2)
!957 = !DILocation(line: 169, column: 40, scope: !431, inlinedAt: !948, atomGroup: 5, atomRank: 1)
!958 = !DILocation(line: 172, column: 26, scope: !439, inlinedAt: !948)
!959 = !DILocation(line: 172, column: 26, scope: !439, inlinedAt: !948, atomGroup: 7, atomRank: 2)
!960 = !DILocation(line: 172, column: 40, scope: !439, inlinedAt: !948, atomGroup: 7, atomRank: 1)
!961 = !DILocation(line: 172, column: 43, scope: !439, inlinedAt: !948)
!962 = !DILocation(line: 172, column: 77, scope: !439, inlinedAt: !948, atomGroup: 8, atomRank: 2)
!963 = !DILocation(line: 172, column: 40, scope: !439, inlinedAt: !948, atomGroup: 8, atomRank: 1)
!964 = !DILocation(line: 0, scope: !773)
!965 = distinct !DIAssignID()
!966 = !DILocation(line: 420, column: 9, scope: !967)
!967 = distinct !DILexicalBlock(scope: !758, file: !2, line: 420, column: 9)
!968 = !DILocation(line: 420, column: 9, scope: !967, atomGroup: 38, atomRank: 2)
!969 = !DILocation(line: 420, column: 34, scope: !967, atomGroup: 38, atomRank: 1)
!970 = !DILocation(line: 420, column: 37, scope: !967)
!971 = !DILocation(line: 420, column: 37, scope: !967, atomGroup: 39, atomRank: 2)
!972 = !DILocation(line: 420, column: 34, scope: !967, atomGroup: 39, atomRank: 1)
!973 = !DILocation(line: 421, column: 14, scope: !974)
!974 = distinct !DILexicalBlock(scope: !975, file: !2, line: 421, column: 13)
!975 = distinct !DILexicalBlock(scope: !967, file: !2, line: 420, column: 63)
!976 = !DILocation(line: 421, column: 14, scope: !974, atomGroup: 40, atomRank: 2)
!977 = !DILocation(line: 421, column: 13, scope: !974, atomGroup: 40, atomRank: 1)
!978 = !DILocation(line: 422, column: 22, scope: !979)
!979 = distinct !DILexicalBlock(scope: !974, file: !2, line: 421, column: 44)
!980 = !DILocation(line: 422, column: 47, scope: !979, atomGroup: 41, atomRank: 3)
!981 = !DILocation(line: 425, column: 9, scope: !982, atomGroup: 42, atomRank: 1)
!982 = distinct !DILexicalBlock(scope: !758, file: !2, line: 425, column: 9)
!983 = !DILocation(line: 426, column: 13, scope: !984)
!984 = distinct !DILexicalBlock(scope: !985, file: !2, line: 426, column: 13)
!985 = distinct !DILexicalBlock(scope: !982, file: !2, line: 425, column: 17)
!986 = !DILocation(line: 426, column: 13, scope: !984, atomGroup: 43, atomRank: 2)
!987 = !DILocation(line: 426, column: 13, scope: !984, atomGroup: 43, atomRank: 1)
!988 = !DILocation(line: 427, column: 13, scope: !989)
!989 = distinct !DILexicalBlock(scope: !984, file: !2, line: 426, column: 38)
!990 = !DILocation(line: 428, column: 52, scope: !989)
!991 = !DILocation(line: 428, column: 24, scope: !989, atomGroup: 44, atomRank: 2)
!992 = !DILocation(line: 429, column: 9, scope: !989)
!993 = !DILocation(line: 430, column: 13, scope: !994)
!994 = distinct !DILexicalBlock(scope: !984, file: !2, line: 429, column: 16)
!995 = !DILocation(line: 433, column: 17, scope: !996, atomGroup: 45, atomRank: 1)
!996 = distinct !DILexicalBlock(scope: !982, file: !2, line: 432, column: 12)
!997 = distinct !DIAssignID()
!998 = !DILocation(line: 434, column: 29, scope: !996, atomGroup: 47, atomRank: 1)
!999 = distinct !DIAssignID()
!1000 = !DILocation(line: 434, column: 18, scope: !996, atomGroup: 46, atomRank: 1)
!1001 = distinct !DIAssignID()
!1002 = !DILocation(line: 437, column: 27, scope: !758, atomGroup: 49, atomRank: 1)
!1003 = !DILocation(line: 438, column: 5, scope: !758)
!1004 = !DILocation(line: 438, column: 27, scope: !758, atomGroup: 50, atomRank: 1)
!1005 = !DILocation(line: 439, column: 5, scope: !758)
!1006 = !DILocation(line: 439, column: 27, scope: !758, atomGroup: 51, atomRank: 1)
!1007 = !DILocation(line: 440, column: 5, scope: !758)
!1008 = !DILocation(line: 440, column: 27, scope: !758, atomGroup: 52, atomRank: 1)
!1009 = !DILocation(line: 441, column: 34, scope: !758, atomGroup: 53, atomRank: 3)
!1010 = !DILocation(line: 441, column: 29, scope: !758, atomGroup: 53, atomRank: 2)
!1011 = !DILocation(line: 441, column: 20, scope: !758)
!1012 = !DILocation(line: 441, column: 27, scope: !758, atomGroup: 53, atomRank: 1)
!1013 = !DILocation(line: 442, column: 30, scope: !758, atomGroup: 54, atomRank: 2)
!1014 = !DILocation(line: 442, column: 28, scope: !758, atomGroup: 54, atomRank: 1)
!1015 = !DILocation(line: 443, column: 29, scope: !758, atomGroup: 55, atomRank: 2)
!1016 = !DILocation(line: 443, column: 20, scope: !758)
!1017 = !DILocation(line: 443, column: 27, scope: !758, atomGroup: 55, atomRank: 1)
!1018 = !DILocation(line: 444, column: 29, scope: !758, atomGroup: 56, atomRank: 2)
!1019 = !DILocation(line: 444, column: 20, scope: !758)
!1020 = !DILocation(line: 444, column: 27, scope: !758, atomGroup: 56, atomRank: 1)
!1021 = !DILocation(line: 445, column: 29, scope: !758, atomGroup: 57, atomRank: 1)
!1022 = !DILocation(line: 446, column: 20, scope: !758)
!1023 = !DILocation(line: 446, column: 25, scope: !758, atomGroup: 58, atomRank: 1)
!1024 = !DILocation(line: 447, column: 10, scope: !1025)
!1025 = distinct !DILexicalBlock(scope: !758, file: !2, line: 447, column: 9)
!1026 = !DILocation(line: 447, column: 10, scope: !1025, atomGroup: 59, atomRank: 2)
!1027 = !DILocation(line: 447, column: 9, scope: !1025, atomGroup: 59, atomRank: 1)
!1028 = !DILocation(line: 448, column: 43, scope: !1029)
!1029 = distinct !DILexicalBlock(scope: !1025, file: !2, line: 447, column: 36)
!1030 = !DILocation(line: 448, column: 53, scope: !1029)
!1031 = !DILocation(line: 448, column: 72, scope: !1029)
!1032 = !DILocation(line: 448, column: 70, scope: !1029)
!1033 = !DILocation(line: 448, column: 100, scope: !1029)
!1034 = !DILocation(line: 448, column: 98, scope: !1029)
!1035 = !DILocation(line: 0, scope: !226, inlinedAt: !1036)
!1036 = distinct !DILocation(line: 448, column: 9, scope: !1029)
!1037 = !DILocation(line: 108, column: 8, scope: !226, inlinedAt: !1036)
!1038 = !DILocation(line: 108, column: 28, scope: !226, inlinedAt: !1036)
!1039 = !DILocation(line: 108, column: 28, scope: !226, inlinedAt: !1036, atomGroup: 1, atomRank: 1)
!1040 = !DILocation(line: 109, column: 5, scope: !226, inlinedAt: !1036, atomGroup: 370, atomRank: 1)
!1041 = !DILocation(line: 110, column: 21, scope: !237, inlinedAt: !1036, atomGroup: 5, atomRank: 2)
!1042 = !DILocation(line: 0, scope: !237, inlinedAt: !1036)
!1043 = !DILocation(line: 112, column: 35, scope: !237, inlinedAt: !1036)
!1044 = !DILocation(line: 112, column: 43, scope: !237, inlinedAt: !1036)
!1045 = !DILocation(line: 0, scope: !205, inlinedAt: !1046)
!1046 = distinct !DILocation(line: 112, column: 9, scope: !237, inlinedAt: !1036)
!1047 = !DILocation(line: 95, column: 9, scope: !214, inlinedAt: !1046, atomGroup: 1, atomRank: 2)
!1048 = !DILocation(line: 95, column: 9, scope: !214, inlinedAt: !1046, atomGroup: 1, atomRank: 1)
!1049 = !DILocation(line: 96, column: 13, scope: !217, inlinedAt: !1046)
!1050 = !DILocation(line: 96, column: 20, scope: !217, inlinedAt: !1046, atomGroup: 2, atomRank: 2)
!1051 = !DILocation(line: 96, column: 20, scope: !217, inlinedAt: !1046, atomGroup: 2, atomRank: 1)
!1052 = !DILocation(line: 113, column: 50, scope: !237, inlinedAt: !1036)
!1053 = !DILocation(line: 0, scope: !205, inlinedAt: !1054)
!1054 = distinct !DILocation(line: 113, column: 9, scope: !237, inlinedAt: !1036)
!1055 = !DILocation(line: 95, column: 9, scope: !214, inlinedAt: !1054, atomGroup: 367, atomRank: 1)
!1056 = !DILocation(line: 97, column: 21, scope: !222, inlinedAt: !1046, atomGroup: 3, atomRank: 2)
!1057 = !DILocation(line: 0, scope: !214, inlinedAt: !1046)
!1058 = !DILocation(line: 95, column: 9, scope: !214, inlinedAt: !1054, atomGroup: 368, atomRank: 1)
!1059 = !DILocation(line: 96, column: 13, scope: !217, inlinedAt: !1054)
!1060 = !DILocation(line: 96, column: 20, scope: !217, inlinedAt: !1054, atomGroup: 2, atomRank: 2)
!1061 = !DILocation(line: 96, column: 20, scope: !217, inlinedAt: !1054, atomGroup: 2, atomRank: 1)
!1062 = !DILocation(line: 97, column: 21, scope: !222, inlinedAt: !1054, atomGroup: 3, atomRank: 2)
!1063 = !DILocation(line: 98, column: 9, scope: !222, inlinedAt: !1054)
!1064 = !DILocation(line: 0, scope: !214, inlinedAt: !1054)
!1065 = !DILocation(line: 102, column: 1, scope: !205, inlinedAt: !1054, atomGroup: 5, atomRank: 1)
!1066 = !DILocation(line: 114, column: 53, scope: !237, inlinedAt: !1036)
!1067 = !DILocation(line: 0, scope: !205, inlinedAt: !1068)
!1068 = distinct !DILocation(line: 114, column: 9, scope: !237, inlinedAt: !1036)
!1069 = !DILocation(line: 95, column: 9, scope: !214, inlinedAt: !1068, atomGroup: 1, atomRank: 2)
!1070 = !DILocation(line: 95, column: 9, scope: !214, inlinedAt: !1068, atomGroup: 1, atomRank: 1)
!1071 = !DILocation(line: 96, column: 13, scope: !217, inlinedAt: !1068)
!1072 = !DILocation(line: 96, column: 20, scope: !217, inlinedAt: !1068, atomGroup: 2, atomRank: 2)
!1073 = !DILocation(line: 96, column: 20, scope: !217, inlinedAt: !1068, atomGroup: 2, atomRank: 1)
!1074 = !DILocation(line: 97, column: 21, scope: !222, inlinedAt: !1068, atomGroup: 3, atomRank: 2)
!1075 = !DILocation(line: 98, column: 9, scope: !222, inlinedAt: !1068)
!1076 = !DILocation(line: 0, scope: !214, inlinedAt: !1068)
!1077 = !DILocation(line: 102, column: 1, scope: !205, inlinedAt: !1068, atomGroup: 5, atomRank: 1)
!1078 = !DILocation(line: 115, column: 54, scope: !237, inlinedAt: !1036)
!1079 = !DILocation(line: 0, scope: !205, inlinedAt: !1080)
!1080 = distinct !DILocation(line: 115, column: 9, scope: !237, inlinedAt: !1036)
!1081 = !DILocation(line: 95, column: 9, scope: !214, inlinedAt: !1080, atomGroup: 1, atomRank: 2)
!1082 = !DILocation(line: 95, column: 9, scope: !214, inlinedAt: !1080, atomGroup: 1, atomRank: 1)
!1083 = !DILocation(line: 96, column: 13, scope: !217, inlinedAt: !1080)
!1084 = !DILocation(line: 96, column: 20, scope: !217, inlinedAt: !1080, atomGroup: 2, atomRank: 2)
!1085 = !DILocation(line: 96, column: 20, scope: !217, inlinedAt: !1080, atomGroup: 2, atomRank: 1)
!1086 = !DILocation(line: 97, column: 21, scope: !222, inlinedAt: !1080, atomGroup: 3, atomRank: 2)
!1087 = !DILocation(line: 98, column: 9, scope: !222, inlinedAt: !1080)
!1088 = !DILocation(line: 0, scope: !214, inlinedAt: !1080)
!1089 = !DILocation(line: 102, column: 1, scope: !205, inlinedAt: !1080, atomGroup: 5, atomRank: 1)
!1090 = !DILocation(line: 109, column: 26, scope: !238, inlinedAt: !1036, atomGroup: 6, atomRank: 2)
!1091 = !DILocation(line: 109, column: 19, scope: !238, inlinedAt: !1036, atomGroup: 3, atomRank: 1)
!1092 = !DILocation(line: 109, column: 5, scope: !226, inlinedAt: !1036, atomGroup: 4, atomRank: 1)
!1093 = distinct !{!1093, !1094, !1095}
!1094 = !DILocation(line: 109, column: 5, scope: !226, inlinedAt: !1036)
!1095 = !DILocation(line: 116, column: 5, scope: !226, inlinedAt: !1036)
!1096 = !DILocation(line: 449, column: 43, scope: !1029)
!1097 = !DILocation(line: 449, column: 77, scope: !1029)
!1098 = !DILocation(line: 449, column: 75, scope: !1029)
!1099 = !DILocation(line: 449, column: 107, scope: !1029)
!1100 = !DILocation(line: 449, column: 105, scope: !1029)
!1101 = !DILocation(line: 0, scope: !226, inlinedAt: !1102)
!1102 = distinct !DILocation(line: 449, column: 9, scope: !1029)
!1103 = !DILocation(line: 108, column: 8, scope: !226, inlinedAt: !1102)
!1104 = !DILocation(line: 108, column: 28, scope: !226, inlinedAt: !1102)
!1105 = !DILocation(line: 108, column: 28, scope: !226, inlinedAt: !1102, atomGroup: 1, atomRank: 1)
!1106 = !DILocation(line: 109, column: 5, scope: !226, inlinedAt: !1102, atomGroup: 370, atomRank: 1)
!1107 = !DILocation(line: 110, column: 21, scope: !237, inlinedAt: !1102, atomGroup: 5, atomRank: 2)
!1108 = !DILocation(line: 0, scope: !237, inlinedAt: !1102)
!1109 = !DILocation(line: 112, column: 35, scope: !237, inlinedAt: !1102)
!1110 = !DILocation(line: 112, column: 43, scope: !237, inlinedAt: !1102)
!1111 = !DILocation(line: 0, scope: !205, inlinedAt: !1112)
!1112 = distinct !DILocation(line: 112, column: 9, scope: !237, inlinedAt: !1102)
!1113 = !DILocation(line: 95, column: 9, scope: !214, inlinedAt: !1112, atomGroup: 1, atomRank: 2)
!1114 = !DILocation(line: 95, column: 9, scope: !214, inlinedAt: !1112, atomGroup: 1, atomRank: 1)
!1115 = !DILocation(line: 96, column: 13, scope: !217, inlinedAt: !1112)
!1116 = !DILocation(line: 96, column: 20, scope: !217, inlinedAt: !1112, atomGroup: 2, atomRank: 2)
!1117 = !DILocation(line: 96, column: 20, scope: !217, inlinedAt: !1112, atomGroup: 2, atomRank: 1)
!1118 = !DILocation(line: 113, column: 50, scope: !237, inlinedAt: !1102)
!1119 = !DILocation(line: 0, scope: !205, inlinedAt: !1120)
!1120 = distinct !DILocation(line: 113, column: 9, scope: !237, inlinedAt: !1102)
!1121 = !DILocation(line: 95, column: 9, scope: !214, inlinedAt: !1120, atomGroup: 367, atomRank: 1)
!1122 = !DILocation(line: 97, column: 21, scope: !222, inlinedAt: !1112, atomGroup: 3, atomRank: 2)
!1123 = !DILocation(line: 0, scope: !214, inlinedAt: !1112)
!1124 = !DILocation(line: 95, column: 9, scope: !214, inlinedAt: !1120, atomGroup: 368, atomRank: 1)
!1125 = !DILocation(line: 96, column: 13, scope: !217, inlinedAt: !1120)
!1126 = !DILocation(line: 96, column: 20, scope: !217, inlinedAt: !1120, atomGroup: 2, atomRank: 2)
!1127 = !DILocation(line: 96, column: 20, scope: !217, inlinedAt: !1120, atomGroup: 2, atomRank: 1)
!1128 = !DILocation(line: 97, column: 21, scope: !222, inlinedAt: !1120, atomGroup: 3, atomRank: 2)
!1129 = !DILocation(line: 98, column: 9, scope: !222, inlinedAt: !1120)
!1130 = !DILocation(line: 0, scope: !214, inlinedAt: !1120)
!1131 = !DILocation(line: 102, column: 1, scope: !205, inlinedAt: !1120, atomGroup: 5, atomRank: 1)
!1132 = !DILocation(line: 114, column: 53, scope: !237, inlinedAt: !1102)
!1133 = !DILocation(line: 0, scope: !205, inlinedAt: !1134)
!1134 = distinct !DILocation(line: 114, column: 9, scope: !237, inlinedAt: !1102)
!1135 = !DILocation(line: 95, column: 9, scope: !214, inlinedAt: !1134, atomGroup: 1, atomRank: 2)
!1136 = !DILocation(line: 95, column: 9, scope: !214, inlinedAt: !1134, atomGroup: 1, atomRank: 1)
!1137 = !DILocation(line: 96, column: 13, scope: !217, inlinedAt: !1134)
!1138 = !DILocation(line: 96, column: 20, scope: !217, inlinedAt: !1134, atomGroup: 2, atomRank: 2)
!1139 = !DILocation(line: 96, column: 20, scope: !217, inlinedAt: !1134, atomGroup: 2, atomRank: 1)
!1140 = !DILocation(line: 97, column: 21, scope: !222, inlinedAt: !1134, atomGroup: 3, atomRank: 2)
!1141 = !DILocation(line: 98, column: 9, scope: !222, inlinedAt: !1134)
!1142 = !DILocation(line: 0, scope: !214, inlinedAt: !1134)
!1143 = !DILocation(line: 102, column: 1, scope: !205, inlinedAt: !1134, atomGroup: 5, atomRank: 1)
!1144 = !DILocation(line: 115, column: 54, scope: !237, inlinedAt: !1102)
!1145 = !DILocation(line: 0, scope: !205, inlinedAt: !1146)
!1146 = distinct !DILocation(line: 115, column: 9, scope: !237, inlinedAt: !1102)
!1147 = !DILocation(line: 95, column: 9, scope: !214, inlinedAt: !1146, atomGroup: 1, atomRank: 2)
!1148 = !DILocation(line: 95, column: 9, scope: !214, inlinedAt: !1146, atomGroup: 1, atomRank: 1)
!1149 = !DILocation(line: 96, column: 13, scope: !217, inlinedAt: !1146)
!1150 = !DILocation(line: 96, column: 20, scope: !217, inlinedAt: !1146, atomGroup: 2, atomRank: 2)
!1151 = !DILocation(line: 96, column: 20, scope: !217, inlinedAt: !1146, atomGroup: 2, atomRank: 1)
!1152 = !DILocation(line: 97, column: 21, scope: !222, inlinedAt: !1146, atomGroup: 3, atomRank: 2)
!1153 = !DILocation(line: 98, column: 9, scope: !222, inlinedAt: !1146)
!1154 = !DILocation(line: 0, scope: !214, inlinedAt: !1146)
!1155 = !DILocation(line: 102, column: 1, scope: !205, inlinedAt: !1146, atomGroup: 5, atomRank: 1)
!1156 = !DILocation(line: 109, column: 26, scope: !238, inlinedAt: !1102, atomGroup: 6, atomRank: 2)
!1157 = !DILocation(line: 109, column: 19, scope: !238, inlinedAt: !1102, atomGroup: 3, atomRank: 1)
!1158 = !DILocation(line: 109, column: 5, scope: !226, inlinedAt: !1102, atomGroup: 4, atomRank: 1)
!1159 = distinct !{!1159, !1160, !1161}
!1160 = !DILocation(line: 109, column: 5, scope: !226, inlinedAt: !1102)
!1161 = !DILocation(line: 116, column: 5, scope: !226, inlinedAt: !1102)
!1162 = !DILocation(line: 451, column: 1, scope: !758)
!1163 = !DILocation(line: 451, column: 1, scope: !758, atomGroup: 60, atomRank: 1)
!1164 = !DISubprogram(name: "Port_ReviveCpuHold", scope: !2, file: !2, line: 387, type: !1165, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1165 = !DISubroutineType(types: !1166)
!1166 = !{!30, !30}
!1167 = !DISubprogram(name: "BtlChars_IsTimeStopped", scope: !2, file: !2, line: 41, type: !1168, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1168 = !DISubroutineType(types: !1169)
!1169 = !{!29}
!1170 = !DISubprogram(name: "BattleReplay_IsActive", scope: !2, file: !2, line: 39, type: !1168, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1171 = !DISubprogram(name: "BtlReplay_Play", scope: !2, file: !2, line: 42, type: !1172, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1172 = !DISubroutineType(types: !1173)
!1173 = !{null, !139, !175, !303}
!1174 = !DISubprogram(name: "BtlReplay_Record", scope: !2, file: !2, line: 43, type: !301, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1175 = distinct !DISubprogram(name: "BtlInput_Fetch", scope: !2, file: !2, line: 461, type: !346, scopeLine: 461, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !1176, keyInstructions: true)
!1176 = !{!1177, !1178, !1179, !1180, !1181, !1182, !1183, !1184}
!1177 = !DILocalVariable(name: "chr", arg: 1, scope: !1175, file: !2, line: 461, type: !139)
!1178 = !DILocalVariable(name: "outButtons", arg: 2, scope: !1175, file: !2, line: 461, type: !175)
!1179 = !DILocalVariable(name: "outCommands", arg: 3, scope: !1175, file: !2, line: 461, type: !175)
!1180 = !DILocalVariable(name: "stick", arg: 4, scope: !1175, file: !2, line: 461, type: !303)
!1181 = !DILocalVariable(name: "buttons", scope: !1175, file: !2, line: 462, type: !62)
!1182 = !DILocalVariable(name: "commands", scope: !1175, file: !2, line: 463, type: !62)
!1183 = !DILocalVariable(name: "block", scope: !1175, file: !2, line: 464, type: !29)
!1184 = !DILocalVariable(name: "filter", scope: !1175, file: !2, line: 465, type: !29)
!1185 = !DILocation(line: 0, scope: !1175)
!1186 = !DILocation(line: 467, column: 25, scope: !1175, atomGroup: 4, atomRank: 1)
!1187 = !DILocation(line: 467, column: 5, scope: !1175)
!1188 = !DILocation(line: 467, column: 14, scope: !1175, atomGroup: 3, atomRank: 1)
!1189 = !DILocation(line: 471, column: 96, scope: !1190)
!1190 = distinct !DILexicalBlock(scope: !1191, file: !2, line: 471, column: 70)
!1191 = distinct !DILexicalBlock(scope: !1175, file: !2, line: 471, column: 5)
!1192 = !DILocation(line: 471, column: 70, scope: !1190)
!1193 = !DILocation(line: 471, column: 70, scope: !1190, atomGroup: 7, atomRank: 2)
!1194 = !DILocation(line: 471, column: 103, scope: !1190, atomGroup: 7, atomRank: 1)
!1195 = !DILocation(line: 471, column: 129, scope: !1190)
!1196 = !DILocation(line: 471, column: 105, scope: !1190)
!1197 = !DILocation(line: 471, column: 105, scope: !1190, atomGroup: 8, atomRank: 2)
!1198 = !DILocation(line: 471, column: 103, scope: !1190, atomGroup: 8, atomRank: 1)
!1199 = !DILocation(line: 0, scope: !300, inlinedAt: !1200)
!1200 = distinct !DILocation(line: 472, column: 7, scope: !1201)
!1201 = distinct !DILexicalBlock(scope: !1190, file: !2, line: 471, column: 137)
!1202 = !DILocation(line: 121, column: 46, scope: !300, inlinedAt: !1200, atomGroup: 1, atomRank: 3)
!1203 = !DILocation(line: 121, column: 40, scope: !300, inlinedAt: !1200, atomGroup: 1, atomRank: 2)
!1204 = !DILocation(line: 123, column: 14, scope: !315, inlinedAt: !1200)
!1205 = !DILocation(line: 123, column: 24, scope: !315, inlinedAt: !1200)
!1206 = !DILocation(line: 123, column: 29, scope: !315, inlinedAt: !1200)
!1207 = !DILocation(line: 123, column: 40, scope: !315, inlinedAt: !1200)
!1208 = !DILocation(line: 123, column: 33, scope: !315, inlinedAt: !1200, atomGroup: 2, atomRank: 2)
!1209 = !DILocation(line: 123, column: 33, scope: !315, inlinedAt: !1200, atomGroup: 2, atomRank: 1)
!1210 = !DILocation(line: 124, column: 13, scope: !322, inlinedAt: !1200)
!1211 = !DILocation(line: 124, column: 9, scope: !322, inlinedAt: !1200)
!1212 = !DILocation(line: 124, column: 40, scope: !322, inlinedAt: !1200, atomGroup: 3, atomRank: 1)
!1213 = !DILocation(line: 125, column: 13, scope: !322, inlinedAt: !1200)
!1214 = !DILocation(line: 125, column: 30, scope: !322, inlinedAt: !1200)
!1215 = !DILocation(line: 125, column: 9, scope: !322, inlinedAt: !1200)
!1216 = !DILocation(line: 125, column: 41, scope: !322, inlinedAt: !1200, atomGroup: 4, atomRank: 1)
!1217 = !DILocation(line: 126, column: 43, scope: !322, inlinedAt: !1200, atomGroup: 5, atomRank: 2)
!1218 = !DILocation(line: 126, column: 13, scope: !322, inlinedAt: !1200)
!1219 = !DILocation(line: 126, column: 27, scope: !322, inlinedAt: !1200)
!1220 = !DILocation(line: 126, column: 9, scope: !322, inlinedAt: !1200)
!1221 = !DILocation(line: 126, column: 41, scope: !322, inlinedAt: !1200, atomGroup: 5, atomRank: 1)
!1222 = !DILocation(line: 127, column: 43, scope: !322, inlinedAt: !1200, atomGroup: 6, atomRank: 2)
!1223 = !DILocation(line: 127, column: 27, scope: !322, inlinedAt: !1200)
!1224 = !DILocation(line: 127, column: 9, scope: !322, inlinedAt: !1200)
!1225 = !DILocation(line: 127, column: 41, scope: !322, inlinedAt: !1200, atomGroup: 6, atomRank: 1)
!1226 = !DILocation(line: 128, column: 30, scope: !322, inlinedAt: !1200)
!1227 = !DILocation(line: 128, column: 40, scope: !322, inlinedAt: !1200)
!1228 = !DILocation(line: 128, column: 45, scope: !322, inlinedAt: !1200, atomGroup: 7, atomRank: 2)
!1229 = !DILocation(line: 128, column: 23, scope: !322, inlinedAt: !1200, atomGroup: 7, atomRank: 1)
!1230 = !DILocation(line: 138, column: 30, scope: !360, inlinedAt: !1231)
!1231 = distinct !DILocation(line: 472, column: 40, scope: !1201)
!1232 = !DILocation(line: 129, column: 5, scope: !322, inlinedAt: !1200)
!1233 = !DILocation(line: 138, column: 13, scope: !360, inlinedAt: !1231)
!1234 = !DILocation(line: 0, scope: !345, inlinedAt: !1231)
!1235 = !DILocation(line: 138, column: 23, scope: !360, inlinedAt: !1231, atomGroup: 2, atomRank: 2)
!1236 = !DILocation(line: 138, column: 23, scope: !360, inlinedAt: !1231, atomGroup: 2, atomRank: 1)
!1237 = !DILocation(line: 150, column: 20, scope: !345, inlinedAt: !1231)
!1238 = !DILocation(line: 150, column: 16, scope: !345, inlinedAt: !1231)
!1239 = !DILocation(line: 150, column: 16, scope: !345, inlinedAt: !1231, atomGroup: 12, atomRank: 2)
!1240 = !DILocation(line: 150, column: 14, scope: !345, inlinedAt: !1231, atomGroup: 12, atomRank: 1)
!1241 = !DILocation(line: 151, column: 34, scope: !345, inlinedAt: !1231)
!1242 = !DILocation(line: 151, column: 16, scope: !345, inlinedAt: !1231)
!1243 = !DILocation(line: 151, column: 16, scope: !345, inlinedAt: !1231, atomGroup: 13, atomRank: 2)
!1244 = !DILocation(line: 151, column: 14, scope: !345, inlinedAt: !1231, atomGroup: 13, atomRank: 1)
!1245 = !DILocation(line: 158, column: 25, scope: !345, inlinedAt: !1231)
!1246 = !DILocation(line: 158, column: 34, scope: !345, inlinedAt: !1231)
!1247 = !DILocation(line: 158, column: 39, scope: !345, inlinedAt: !1231, atomGroup: 18, atomRank: 2)
!1248 = !DILocation(line: 158, column: 18, scope: !345, inlinedAt: !1231, atomGroup: 18, atomRank: 1)
!1249 = !DILocation(line: 159, column: 1, scope: !345, inlinedAt: !1231)
!1250 = !DILocation(line: 473, column: 31, scope: !1201, atomGroup: 10, atomRank: 1)
!1251 = !DILocation(line: 473, column: 18, scope: !1201, atomGroup: 9, atomRank: 1)
!1252 = !DILocation(line: 473, column: 51, scope: !1201, atomGroup: 12, atomRank: 1)
!1253 = !DILocation(line: 473, column: 42, scope: !1201, atomGroup: 11, atomRank: 1)
!1254 = !DILocation(line: 473, column: 57, scope: !1201, atomGroup: 13, atomRank: 1)
!1255 = !DILocation(line: 0, scope: !300, inlinedAt: !1256)
!1256 = distinct !DILocation(line: 476, column: 5, scope: !1175)
!1257 = !DILocation(line: 121, column: 46, scope: !300, inlinedAt: !1256, atomGroup: 1, atomRank: 3)
!1258 = !DILocation(line: 121, column: 40, scope: !300, inlinedAt: !1256, atomGroup: 1, atomRank: 2)
!1259 = !DILocation(line: 123, column: 14, scope: !315, inlinedAt: !1256)
!1260 = !DILocation(line: 123, column: 24, scope: !315, inlinedAt: !1256)
!1261 = !DILocation(line: 123, column: 29, scope: !315, inlinedAt: !1256)
!1262 = !DILocation(line: 123, column: 40, scope: !315, inlinedAt: !1256)
!1263 = !DILocation(line: 123, column: 33, scope: !315, inlinedAt: !1256, atomGroup: 2, atomRank: 2)
!1264 = !DILocation(line: 123, column: 33, scope: !315, inlinedAt: !1256, atomGroup: 2, atomRank: 1)
!1265 = !DILocation(line: 476, column: 93, scope: !1175)
!1266 = !DILocation(line: 476, column: 67, scope: !1175)
!1267 = !DILocation(line: 476, column: 43, scope: !1175)
!1268 = !DILocation(line: 124, column: 13, scope: !322, inlinedAt: !1256)
!1269 = !DILocation(line: 124, column: 9, scope: !322, inlinedAt: !1256)
!1270 = !DILocation(line: 124, column: 40, scope: !322, inlinedAt: !1256, atomGroup: 3, atomRank: 1)
!1271 = !DILocation(line: 125, column: 13, scope: !322, inlinedAt: !1256)
!1272 = !DILocation(line: 125, column: 30, scope: !322, inlinedAt: !1256)
!1273 = !DILocation(line: 125, column: 9, scope: !322, inlinedAt: !1256)
!1274 = !DILocation(line: 125, column: 41, scope: !322, inlinedAt: !1256, atomGroup: 4, atomRank: 1)
!1275 = !DILocation(line: 126, column: 43, scope: !322, inlinedAt: !1256, atomGroup: 5, atomRank: 2)
!1276 = !DILocation(line: 126, column: 13, scope: !322, inlinedAt: !1256)
!1277 = !DILocation(line: 126, column: 27, scope: !322, inlinedAt: !1256)
!1278 = !DILocation(line: 126, column: 9, scope: !322, inlinedAt: !1256)
!1279 = !DILocation(line: 126, column: 41, scope: !322, inlinedAt: !1256, atomGroup: 5, atomRank: 1)
!1280 = !DILocation(line: 127, column: 43, scope: !322, inlinedAt: !1256)
!1281 = !DILocation(line: 127, column: 43, scope: !322, inlinedAt: !1256, atomGroup: 6, atomRank: 2)
!1282 = !DILocation(line: 127, column: 27, scope: !322, inlinedAt: !1256)
!1283 = !DILocation(line: 127, column: 9, scope: !322, inlinedAt: !1256)
!1284 = !DILocation(line: 127, column: 41, scope: !322, inlinedAt: !1256, atomGroup: 6, atomRank: 1)
!1285 = !DILocation(line: 128, column: 30, scope: !322, inlinedAt: !1256)
!1286 = !DILocation(line: 128, column: 40, scope: !322, inlinedAt: !1256)
!1287 = !DILocation(line: 128, column: 45, scope: !322, inlinedAt: !1256, atomGroup: 7, atomRank: 2)
!1288 = !DILocation(line: 128, column: 23, scope: !322, inlinedAt: !1256, atomGroup: 7, atomRank: 1)
!1289 = !DILocation(line: 138, column: 30, scope: !360, inlinedAt: !1290)
!1290 = distinct !DILocation(line: 477, column: 5, scope: !1175)
!1291 = !DILocation(line: 129, column: 5, scope: !322, inlinedAt: !1256)
!1292 = !DILocation(line: 138, column: 13, scope: !360, inlinedAt: !1290)
!1293 = !DILocation(line: 0, scope: !345, inlinedAt: !1290)
!1294 = !DILocation(line: 138, column: 23, scope: !360, inlinedAt: !1290, atomGroup: 2, atomRank: 2)
!1295 = !DILocation(line: 138, column: 23, scope: !360, inlinedAt: !1290, atomGroup: 2, atomRank: 1)
!1296 = !DILocation(line: 145, column: 29, scope: !366, inlinedAt: !1290, atomGroup: 8, atomRank: 1)
!1297 = !DILocation(line: 145, column: 18, scope: !366, inlinedAt: !1290, atomGroup: 7, atomRank: 1)
!1298 = !DILocation(line: 146, column: 9, scope: !366, inlinedAt: !1290, atomGroup: 9, atomRank: 1)
!1299 = !DILocation(line: 148, column: 13, scope: !345, inlinedAt: !1290)
!1300 = !DILocation(line: 148, column: 9, scope: !345, inlinedAt: !1290)
!1301 = !DILocation(line: 148, column: 9, scope: !345, inlinedAt: !1290, atomGroup: 10, atomRank: 2)
!1302 = !DILocation(line: 149, column: 13, scope: !345, inlinedAt: !1290)
!1303 = !DILocation(line: 149, column: 9, scope: !345, inlinedAt: !1290)
!1304 = !DILocation(line: 149, column: 9, scope: !345, inlinedAt: !1290, atomGroup: 11, atomRank: 2)
!1305 = !DILocation(line: 150, column: 20, scope: !345, inlinedAt: !1290)
!1306 = !DILocation(line: 150, column: 16, scope: !345, inlinedAt: !1290)
!1307 = !DILocation(line: 150, column: 16, scope: !345, inlinedAt: !1290, atomGroup: 12, atomRank: 2)
!1308 = !DILocation(line: 150, column: 14, scope: !345, inlinedAt: !1290, atomGroup: 12, atomRank: 1)
!1309 = !DILocation(line: 151, column: 34, scope: !345, inlinedAt: !1290)
!1310 = !DILocation(line: 151, column: 16, scope: !345, inlinedAt: !1290)
!1311 = !DILocation(line: 151, column: 16, scope: !345, inlinedAt: !1290, atomGroup: 13, atomRank: 2)
!1312 = !DILocation(line: 151, column: 14, scope: !345, inlinedAt: !1290, atomGroup: 13, atomRank: 1)
!1313 = !DILocation(line: 158, column: 25, scope: !345, inlinedAt: !1290)
!1314 = !DILocation(line: 158, column: 34, scope: !345, inlinedAt: !1290)
!1315 = !DILocation(line: 158, column: 39, scope: !345, inlinedAt: !1290, atomGroup: 18, atomRank: 2)
!1316 = !DILocation(line: 158, column: 18, scope: !345, inlinedAt: !1290, atomGroup: 18, atomRank: 1)
!1317 = !DILocation(line: 159, column: 1, scope: !345, inlinedAt: !1290)
!1318 = !DILocation(line: 478, column: 9, scope: !1319)
!1319 = distinct !DILexicalBlock(scope: !1175, file: !2, line: 478, column: 9)
!1320 = !DILocation(line: 478, column: 27, scope: !1319)
!1321 = !DILocation(line: 478, column: 33, scope: !1319)
!1322 = !DILocation(line: 478, column: 33, scope: !1319, atomGroup: 14, atomRank: 2)
!1323 = !DILocation(line: 478, column: 33, scope: !1319, atomGroup: 14, atomRank: 1)
!1324 = !DILocation(line: 479, column: 13, scope: !1325)
!1325 = distinct !DILexicalBlock(scope: !1326, file: !2, line: 479, column: 13)
!1326 = distinct !DILexicalBlock(scope: !1319, file: !2, line: 478, column: 42)
!1327 = !DILocation(line: 479, column: 13, scope: !1325, atomGroup: 15, atomRank: 2)
!1328 = !DILocation(line: 491, column: 10, scope: !1329)
!1329 = distinct !DILexicalBlock(scope: !1175, file: !2, line: 491, column: 9)
!1330 = !DILocation(line: 491, column: 28, scope: !1329)
!1331 = !DILocation(line: 491, column: 34, scope: !1329)
!1332 = !DILocation(line: 491, column: 34, scope: !1329, atomGroup: 18, atomRank: 2)
!1333 = !DILocation(line: 491, column: 43, scope: !1329, atomGroup: 18, atomRank: 1)
!1334 = !DILocation(line: 491, column: 51, scope: !1329)
!1335 = !DILocation(line: 491, column: 46, scope: !1329, atomGroup: 19, atomRank: 2)
!1336 = !DILocation(line: 491, column: 60, scope: !1329, atomGroup: 19, atomRank: 1)
!1337 = !DILocation(line: 456, column: 12, scope: !1338, inlinedAt: !1339, atomGroup: 1, atomRank: 2)
!1338 = distinct !DISubprogram(name: "Port_InputFighters", scope: !2, file: !2, line: 455, type: !1168, scopeLine: 455, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !7, keyInstructions: true)
!1339 = distinct !DILocation(line: 491, column: 63, scope: !1329)
!1340 = !DILocation(line: 491, column: 84, scope: !1329, atomGroup: 20, atomRank: 2)
!1341 = !DILocation(line: 491, column: 60, scope: !1329, atomGroup: 20, atomRank: 1)
!1342 = !DILocation(line: 499, column: 13, scope: !1343)
!1343 = distinct !DILexicalBlock(scope: !1344, file: !2, line: 499, column: 13)
!1344 = distinct !DILexicalBlock(scope: !1175, file: !2, line: 496, column: 5)
!1345 = !DILocation(line: 499, column: 13, scope: !1343, atomGroup: 22, atomRank: 2)
!1346 = !DILocation(line: 499, column: 41, scope: !1343, atomGroup: 22, atomRank: 1)
!1347 = !DILocation(line: 499, column: 45, scope: !1343)
!1348 = !DILocation(line: 499, column: 45, scope: !1343, atomGroup: 23, atomRank: 2)
!1349 = !DILocation(line: 499, column: 41, scope: !1343, atomGroup: 23, atomRank: 1)
!1350 = !DILocation(line: 500, column: 29, scope: !1351)
!1351 = distinct !DILexicalBlock(scope: !1343, file: !2, line: 499, column: 66)
!1352 = !DILocation(line: 500, column: 13, scope: !1351)
!1353 = !DILocation(line: 501, column: 9, scope: !1351)
!1354 = !DILocation(line: 504, column: 10, scope: !1355)
!1355 = distinct !DILexicalBlock(scope: !1175, file: !2, line: 504, column: 9)
!1356 = !DILocation(line: 504, column: 28, scope: !1355)
!1357 = !DILocation(line: 504, column: 34, scope: !1355)
!1358 = !DILocation(line: 504, column: 34, scope: !1355, atomGroup: 24, atomRank: 2)
!1359 = !DILocation(line: 504, column: 43, scope: !1355, atomGroup: 24, atomRank: 1)
!1360 = !DILocation(line: 504, column: 46, scope: !1355)
!1361 = !DILocation(line: 504, column: 46, scope: !1355, atomGroup: 25, atomRank: 2)
!1362 = !DILocation(line: 504, column: 75, scope: !1355, atomGroup: 25, atomRank: 1)
!1363 = !DILocation(line: 504, column: 78, scope: !1355)
!1364 = !DILocation(line: 504, column: 78, scope: !1355, atomGroup: 26, atomRank: 2)
!1365 = !DILocation(line: 504, column: 107, scope: !1355, atomGroup: 26, atomRank: 1)
!1366 = !DILocation(line: 505, column: 9, scope: !1355)
!1367 = !DILocation(line: 505, column: 9, scope: !1355, atomGroup: 27, atomRank: 2)
!1368 = !DILocation(line: 504, column: 107, scope: !1355, atomGroup: 27, atomRank: 1)
!1369 = !DILocation(line: 508, column: 9, scope: !1370, atomGroup: 29, atomRank: 1)
!1370 = distinct !DILexicalBlock(scope: !1175, file: !2, line: 508, column: 9)
!1371 = !DILocation(line: 512, column: 9, scope: !1372, atomGroup: 32, atomRank: 2)
!1372 = distinct !DILexicalBlock(scope: !1175, file: !2, line: 512, column: 9)
!1373 = !DILocation(line: 512, column: 9, scope: !1372, atomGroup: 32, atomRank: 1)
!1374 = !DILocation(line: 515, column: 29, scope: !1375, atomGroup: 36, atomRank: 1)
!1375 = distinct !DILexicalBlock(scope: !1372, file: !2, line: 512, column: 16)
!1376 = !DILocation(line: 515, column: 18, scope: !1375, atomGroup: 35, atomRank: 1)
!1377 = !DILocation(line: 516, column: 5, scope: !1375)
!1378 = !DILocation(line: 517, column: 20, scope: !1379, atomGroup: 37, atomRank: 2)
!1379 = distinct !DILexicalBlock(scope: !1175, file: !2, line: 517, column: 9)
!1380 = !DILocation(line: 517, column: 20, scope: !1379, atomGroup: 37, atomRank: 1)
!1381 = !DILocation(line: 518, column: 21, scope: !1382, atomGroup: 38, atomRank: 1)
!1382 = distinct !DILexicalBlock(scope: !1379, file: !2, line: 517, column: 26)
!1383 = !DILocation(line: 519, column: 5, scope: !1382)
!1384 = !DILocation(line: 520, column: 21, scope: !1385, atomGroup: 39, atomRank: 2)
!1385 = distinct !DILexicalBlock(scope: !1175, file: !2, line: 520, column: 9)
!1386 = !DILocation(line: 520, column: 21, scope: !1385, atomGroup: 39, atomRank: 1)
!1387 = !DILocation(line: 521, column: 22, scope: !1388, atomGroup: 40, atomRank: 1)
!1388 = distinct !DILexicalBlock(scope: !1385, file: !2, line: 520, column: 27)
!1389 = !DILocation(line: 522, column: 5, scope: !1388)
!1390 = !DILocation(line: 523, column: 1, scope: !1175, atomGroup: 41, atomRank: 1)
!1391 = !DISubprogram(name: "Port_ReviveProtected", scope: !2, file: !2, line: 471, type: !1165, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1392 = !DISubprogram(name: "Port_AssistHolding", scope: !2, file: !2, line: 471, type: !1165, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1393 = !DISubprogram(name: "Battle_GetWork", scope: !1394, file: !1394, line: 263, type: !1395, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1394 = !DIFile(filename: "include/battle/battle.h", directory: "/src")
!1395 = !DISubroutineType(types: !1396)
!1396 = !{!1397}
!1397 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1398, size: 64)
!1398 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleWork", file: !1394, line: 260, baseType: !1399)
!1399 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleWork", file: !1394, line: 252, size: 53248, elements: !1400)
!1400 = !{!1401, !1495, !1505, !1532, !1549, !1550, !1551}
!1401 = !DIDerivedType(tag: DW_TAG_member, name: "setup", scope: !1399, file: !1394, line: 253, baseType: !1402, size: 11584)
!1402 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleSetup", file: !1394, line: 210, baseType: !1403)
!1403 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleSetup", file: !1394, line: 201, size: 11584, elements: !1404)
!1404 = !{!1405, !1406, !1407, !1420, !1433, !1434, !1493, !1494}
!1405 = !DIDerivedType(tag: DW_TAG_member, name: "magic", scope: !1403, file: !1394, line: 202, baseType: !130, size: 32)
!1406 = !DIDerivedType(tag: DW_TAG_member, name: "version", scope: !1403, file: !1394, line: 203, baseType: !29, size: 32, offset: 32)
!1407 = !DIDerivedType(tag: DW_TAG_member, name: "rule", scope: !1403, file: !1394, line: 204, baseType: !1408, size: 288, offset: 64)
!1408 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleRule", file: !1394, line: 189, baseType: !1409)
!1409 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleRule", file: !1394, line: 179, size: 288, elements: !1410)
!1410 = !{!1411, !1412, !1413, !1414, !1415, !1416, !1417, !1418, !1419}
!1411 = !DIDerivedType(tag: DW_TAG_member, name: "mode", scope: !1409, file: !1394, line: 180, baseType: !29, size: 32)
!1412 = !DIDerivedType(tag: DW_TAG_member, name: "bgm", scope: !1409, file: !1394, line: 181, baseType: !29, size: 32, offset: 32)
!1413 = !DIDerivedType(tag: DW_TAG_member, name: "timeLimit", scope: !1409, file: !1394, line: 182, baseType: !29, size: 32, offset: 64)
!1414 = !DIDerivedType(tag: DW_TAG_member, name: "announcer", scope: !1409, file: !1394, line: 183, baseType: !29, size: 32, offset: 96)
!1415 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !1409, file: !1394, line: 184, baseType: !29, size: 32, offset: 128)
!1416 = !DIDerivedType(tag: DW_TAG_member, name: "stage", scope: !1409, file: !1394, line: 185, baseType: !29, size: 32, offset: 160)
!1417 = !DIDerivedType(tag: DW_TAG_member, name: "unk18", scope: !1409, file: !1394, line: 186, baseType: !29, size: 32, offset: 192)
!1418 = !DIDerivedType(tag: DW_TAG_member, name: "screenMode", scope: !1409, file: !1394, line: 187, baseType: !29, size: 32, offset: 224)
!1419 = !DIDerivedType(tag: DW_TAG_member, name: "curStage", scope: !1409, file: !1394, line: 188, baseType: !29, size: 32, offset: 256)
!1420 = !DIDerivedType(tag: DW_TAG_member, name: "option", scope: !1403, file: !1394, line: 205, baseType: !1421, size: 1152, offset: 352)
!1421 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleOption", file: !1394, line: 198, baseType: !1422)
!1422 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleOption", file: !1394, line: 192, size: 1152, elements: !1423)
!1423 = !{!1424, !1425, !1427, !1428, !1429}
!1424 = !DIDerivedType(tag: DW_TAG_member, name: "isSet", scope: !1422, file: !1394, line: 193, baseType: !29, size: 32)
!1425 = !DIDerivedType(tag: DW_TAG_member, name: "optA", scope: !1422, file: !1394, line: 194, baseType: !1426, size: 64, offset: 32)
!1426 = !DICompositeType(tag: DW_TAG_array_type, baseType: !29, size: 64, elements: !101)
!1427 = !DIDerivedType(tag: DW_TAG_member, name: "optB", scope: !1422, file: !1394, line: 195, baseType: !1426, size: 64, offset: 96)
!1428 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !1422, file: !1394, line: 196, baseType: !29, size: 32, offset: 160)
!1429 = !DIDerivedType(tag: DW_TAG_member, name: "unk18", scope: !1422, file: !1394, line: 197, baseType: !1430, size: 960, offset: 192)
!1430 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 960, elements: !1431)
!1431 = !{!1432}
!1432 = !DISubrange(count: 120)
!1433 = !DIDerivedType(tag: DW_TAG_member, name: "script", scope: !1403, file: !1394, line: 206, baseType: !29, size: 32, offset: 1504)
!1434 = !DIDerivedType(tag: DW_TAG_member, name: "sides", scope: !1403, file: !1394, line: 207, baseType: !1435, size: 9984, offset: 1536)
!1435 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1436, size: 9984, elements: !101)
!1436 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleSide", file: !1394, line: 176, baseType: !1437)
!1437 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleSide", file: !1394, line: 162, size: 4992, elements: !1438)
!1438 = !{!1439, !1440, !1469, !1470, !1471, !1472, !1473, !1474, !1475, !1483, !1490, !1491, !1492}
!1439 = !DIDerivedType(tag: DW_TAG_member, name: "memberCount", scope: !1437, file: !1394, line: 163, baseType: !29, size: 32)
!1440 = !DIDerivedType(tag: DW_TAG_member, name: "members", scope: !1437, file: !1394, line: 164, baseType: !1441, size: 4000, offset: 32)
!1441 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1442, size: 4000, elements: !1467)
!1442 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleMember", file: !1394, line: 147, baseType: !1443)
!1443 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleMember", file: !1394, line: 132, size: 800, elements: !1444)
!1444 = !{!1445, !1446, !1447, !1448, !1449, !1450, !1458, !1460, !1461, !1463, !1465}
!1445 = !DIDerivedType(tag: DW_TAG_member, name: "chara", scope: !1443, file: !1394, line: 133, baseType: !29, size: 32)
!1446 = !DIDerivedType(tag: DW_TAG_member, name: "costume", scope: !1443, file: !1394, line: 134, baseType: !29, size: 32, offset: 32)
!1447 = !DIDerivedType(tag: DW_TAG_member, name: "variant", scope: !1443, file: !1394, line: 135, baseType: !29, size: 32, offset: 64)
!1448 = !DIDerivedType(tag: DW_TAG_member, name: "cpuLevel", scope: !1443, file: !1394, line: 136, baseType: !29, size: 32, offset: 96)
!1449 = !DIDerivedType(tag: DW_TAG_member, name: "health", scope: !1443, file: !1394, line: 137, baseType: !24, size: 32, offset: 128)
!1450 = !DIDerivedType(tag: DW_TAG_member, name: "items", scope: !1443, file: !1394, line: 138, baseType: !1451, size: 128, offset: 160)
!1451 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleItemSet", file: !1394, line: 129, baseType: !1452)
!1452 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleItemSet", file: !1394, line: 127, size: 128, elements: !1453)
!1453 = !{!1454}
!1454 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !1452, file: !1394, line: 128, baseType: !1455, size: 128)
!1455 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1456, size: 128, elements: !111)
!1456 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !22, line: 16, baseType: !1457)
!1457 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!1458 = !DIDerivedType(tag: DW_TAG_member, name: "bonus", scope: !1443, file: !1394, line: 139, baseType: !1459, size: 256, offset: 288)
!1459 = !DICompositeType(tag: DW_TAG_array_type, baseType: !29, size: 256, elements: !111)
!1460 = !DIDerivedType(tag: DW_TAG_member, name: "aiType", scope: !1443, file: !1394, line: 141, baseType: !29, size: 32, offset: 544)
!1461 = !DIDerivedType(tag: DW_TAG_member, name: "ability", scope: !1443, file: !1394, line: 143, baseType: !1462, size: 128, offset: 576)
!1462 = !DICompositeType(tag: DW_TAG_array_type, baseType: !29, size: 128, elements: !131)
!1463 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !1443, file: !1394, line: 144, baseType: !1464, size: 32, offset: 704)
!1464 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!1465 = !DIDerivedType(tag: DW_TAG_member, name: "buf", scope: !1443, file: !1394, line: 146, baseType: !1466, size: 64, offset: 736)
!1466 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1464, size: 64, elements: !101)
!1467 = !{!1468}
!1468 = !DISubrange(count: 5)
!1469 = !DIDerivedType(tag: DW_TAG_member, name: "lead", scope: !1437, file: !1394, line: 165, baseType: !29, size: 32, offset: 4032)
!1470 = !DIDerivedType(tag: DW_TAG_member, name: "unk1FC", scope: !1437, file: !1394, line: 166, baseType: !29, size: 32, offset: 4064)
!1471 = !DIDerivedType(tag: DW_TAG_member, name: "unk200", scope: !1437, file: !1394, line: 167, baseType: !29, size: 32, offset: 4096)
!1472 = !DIDerivedType(tag: DW_TAG_member, name: "pad", scope: !1437, file: !1394, line: 168, baseType: !29, size: 32, offset: 4128)
!1473 = !DIDerivedType(tag: DW_TAG_member, name: "control", scope: !1437, file: !1394, line: 169, baseType: !29, size: 32, offset: 4160)
!1474 = !DIDerivedType(tag: DW_TAG_member, name: "unk20C", scope: !1437, file: !1394, line: 170, baseType: !29, size: 32, offset: 4192)
!1475 = !DIDerivedType(tag: DW_TAG_member, name: "charaBits", scope: !1437, file: !1394, line: 171, baseType: !1476, size: 512, offset: 4224)
!1476 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleCharaBits", file: !1394, line: 159, baseType: !1477)
!1477 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleCharaBits", file: !1394, line: 157, size: 512, elements: !1478)
!1478 = !{!1479}
!1479 = !DIDerivedType(tag: DW_TAG_member, name: "bits", scope: !1477, file: !1394, line: 158, baseType: !1480, size: 512)
!1480 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1481, size: 512, elements: !111)
!1481 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !22, line: 20, baseType: !1482)
!1482 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!1483 = !DIDerivedType(tag: DW_TAG_member, name: "startForm", scope: !1437, file: !1394, line: 172, baseType: !1484, size: 96, offset: 4736)
!1484 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleForm", file: !1394, line: 154, baseType: !1485)
!1485 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleForm", file: !1394, line: 150, size: 96, elements: !1486)
!1486 = !{!1487, !1488, !1489}
!1487 = !DIDerivedType(tag: DW_TAG_member, name: "chara", scope: !1485, file: !1394, line: 151, baseType: !29, size: 32)
!1488 = !DIDerivedType(tag: DW_TAG_member, name: "costume", scope: !1485, file: !1394, line: 152, baseType: !29, size: 32, offset: 32)
!1489 = !DIDerivedType(tag: DW_TAG_member, name: "variant", scope: !1485, file: !1394, line: 153, baseType: !29, size: 32, offset: 64)
!1490 = !DIDerivedType(tag: DW_TAG_member, name: "form", scope: !1437, file: !1394, line: 173, baseType: !1484, size: 96, offset: 4832)
!1491 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !1437, file: !1394, line: 174, baseType: !29, size: 32, offset: 4928)
!1492 = !DIDerivedType(tag: DW_TAG_member, name: "modelSlot", scope: !1437, file: !1394, line: 175, baseType: !29, size: 32, offset: 4960)
!1493 = !DIDerivedType(tag: DW_TAG_member, name: "unk5A0", scope: !1403, file: !1394, line: 208, baseType: !29, size: 32, offset: 11520)
!1494 = !DIDerivedType(tag: DW_TAG_member, name: "unk5A4", scope: !1403, file: !1394, line: 209, baseType: !29, size: 32, offset: 11552)
!1495 = !DIDerivedType(tag: DW_TAG_member, name: "pool", scope: !1399, file: !1394, line: 254, baseType: !1496, size: 40064, offset: 11584)
!1496 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleMemberPool", file: !1394, line: 217, baseType: !1497)
!1497 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleMemberPool", file: !1394, line: 213, size: 40064, elements: !1498)
!1498 = !{!1499, !1500, !1501}
!1499 = !DIDerivedType(tag: DW_TAG_member, name: "cur", scope: !1497, file: !1394, line: 214, baseType: !29, size: 32)
!1500 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !1497, file: !1394, line: 215, baseType: !29, size: 32, offset: 32)
!1501 = !DIDerivedType(tag: DW_TAG_member, name: "members", scope: !1497, file: !1394, line: 216, baseType: !1502, size: 40000, offset: 64)
!1502 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1442, size: 40000, elements: !1503)
!1503 = !{!1504}
!1504 = !DISubrange(count: 50)
!1505 = !DIDerivedType(tag: DW_TAG_member, name: "result", scope: !1399, file: !1394, line: 255, baseType: !1506, size: 576, offset: 51648)
!1506 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleResult", file: !1394, line: 233, baseType: !1507)
!1507 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleResult", file: !1394, line: 221, size: 576, elements: !1508)
!1508 = !{!1509, !1510, !1511, !1512, !1513, !1514, !1515, !1516, !1517, !1518, !1531}
!1509 = !DIDerivedType(tag: DW_TAG_member, name: "winner", scope: !1507, file: !1394, line: 222, baseType: !29, size: 32)
!1510 = !DIDerivedType(tag: DW_TAG_member, name: "reason", scope: !1507, file: !1394, line: 223, baseType: !29, size: 32, offset: 32)
!1511 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !1507, file: !1394, line: 224, baseType: !29, size: 32, offset: 64)
!1512 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !1507, file: !1394, line: 225, baseType: !29, size: 32, offset: 96)
!1513 = !DIDerivedType(tag: DW_TAG_member, name: "eventSummary", scope: !1507, file: !1394, line: 226, baseType: !1481, size: 64, offset: 128)
!1514 = !DIDerivedType(tag: DW_TAG_member, name: "frames", scope: !1507, file: !1394, line: 227, baseType: !29, size: 32, offset: 192)
!1515 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C", scope: !1507, file: !1394, line: 228, baseType: !1426, size: 64, offset: 224)
!1516 = !DIDerivedType(tag: DW_TAG_member, name: "unk24", scope: !1507, file: !1394, line: 229, baseType: !1426, size: 64, offset: 288)
!1517 = !DIDerivedType(tag: DW_TAG_member, name: "health", scope: !1507, file: !1394, line: 230, baseType: !100, size: 64, offset: 352)
!1518 = !DIDerivedType(tag: DW_TAG_member, name: "clock", scope: !1507, file: !1394, line: 231, baseType: !1519, size: 128, offset: 416)
!1519 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlClock", file: !1394, line: 124, baseType: !1520)
!1520 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlClock", file: !1394, line: 116, size: 128, elements: !1521)
!1521 = !{!1522, !1523, !1526, !1527, !1528, !1529, !1530}
!1522 = !DIDerivedType(tag: DW_TAG_member, name: "ticks", scope: !1520, file: !1394, line: 117, baseType: !62, size: 32)
!1523 = !DIDerivedType(tag: DW_TAG_member, name: "hours", scope: !1520, file: !1394, line: 118, baseType: !1524, size: 16, offset: 32)
!1524 = !DIDerivedType(tag: DW_TAG_typedef, name: "s16", file: !22, line: 15, baseType: !1525)
!1525 = !DIBasicType(name: "short", size: 16, encoding: DW_ATE_signed)
!1526 = !DIDerivedType(tag: DW_TAG_member, name: "minutes", scope: !1520, file: !1394, line: 119, baseType: !1524, size: 16, offset: 48)
!1527 = !DIDerivedType(tag: DW_TAG_member, name: "seconds", scope: !1520, file: !1394, line: 120, baseType: !1524, size: 16, offset: 64)
!1528 = !DIDerivedType(tag: DW_TAG_member, name: "ms", scope: !1520, file: !1394, line: 121, baseType: !1524, size: 16, offset: 80)
!1529 = !DIDerivedType(tag: DW_TAG_member, name: "timeLeft", scope: !1520, file: !1394, line: 122, baseType: !1524, size: 16, offset: 96)
!1530 = !DIDerivedType(tag: DW_TAG_member, name: "unkE", scope: !1520, file: !1394, line: 123, baseType: !1524, size: 16, offset: 112)
!1531 = !DIDerivedType(tag: DW_TAG_member, name: "unk44", scope: !1507, file: !1394, line: 232, baseType: !29, size: 32, offset: 544)
!1532 = !DIDerivedType(tag: DW_TAG_member, name: "events", scope: !1399, file: !1394, line: 256, baseType: !1533, size: 896, offset: 52224)
!1533 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleEvents", file: !1394, line: 249, baseType: !1534)
!1534 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleEvents", file: !1394, line: 243, size: 896, elements: !1535)
!1535 = !{!1536, !1537, !1538, !1547, !1548}
!1536 = !DIDerivedType(tag: DW_TAG_member, name: "script", scope: !1534, file: !1394, line: 244, baseType: !29, size: 32)
!1537 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !1534, file: !1394, line: 245, baseType: !29, size: 32, offset: 32)
!1538 = !DIDerivedType(tag: DW_TAG_member, name: "set", scope: !1534, file: !1394, line: 246, baseType: !1539, size: 768, offset: 64)
!1539 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1540, size: 768, elements: !101)
!1540 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleEventSet", file: !1394, line: 240, baseType: !1541)
!1541 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleEventSet", file: !1394, line: 236, size: 384, elements: !1542)
!1542 = !{!1543, !1545, !1546}
!1543 = !DIDerivedType(tag: DW_TAG_member, name: "now", scope: !1541, file: !1394, line: 237, baseType: !1544, size: 128)
!1544 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1481, size: 128, elements: !101)
!1545 = !DIDerivedType(tag: DW_TAG_member, name: "prev", scope: !1541, file: !1394, line: 238, baseType: !1544, size: 128, offset: 128)
!1546 = !DIDerivedType(tag: DW_TAG_member, name: "held", scope: !1541, file: !1394, line: 239, baseType: !1544, size: 128, offset: 256)
!1547 = !DIDerivedType(tag: DW_TAG_member, name: "interrupt", scope: !1534, file: !1394, line: 247, baseType: !29, size: 32, offset: 832)
!1548 = !DIDerivedType(tag: DW_TAG_member, name: "waitFlag", scope: !1534, file: !1394, line: 248, baseType: !29, size: 32, offset: 864)
!1549 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !1399, file: !1394, line: 257, baseType: !1481, size: 64, offset: 53120)
!1550 = !DIDerivedType(tag: DW_TAG_member, name: "running", scope: !1399, file: !1394, line: 258, baseType: !29, size: 32, offset: 53184)
!1551 = !DIDerivedType(tag: DW_TAG_member, name: "unk19FC", scope: !1399, file: !1394, line: 259, baseType: !29, size: 32, offset: 53216)
!1552 = !DISubprogram(name: "BtlChar_IsStage4Or27", scope: !2, file: !2, line: 44, type: !1168, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1553 = !DISubprogram(name: "BtlChar_IsDead", scope: !2, file: !2, line: 498, type: !1554, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1554 = !DISubroutineType(types: !1555)
!1555 = !{!29, !1556}
!1556 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!1557 = !DISubprogram(name: "Port_B1Log", scope: !2, file: !2, line: 497, type: !1558, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1558 = !DISubroutineType(types: !1559)
!1559 = !{null, !30}
!1560 = distinct !DISubprogram(name: "BtlInput_GetKeyMask", scope: !2, file: !2, line: 526, type: !1561, scopeLine: 526, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !1563, keyInstructions: true)
!1561 = !DISubroutineType(types: !1562)
!1562 = !{!62, !139, !29}
!1563 = !{!1564, !1565, !1566, !1567}
!1564 = !DILocalVariable(name: "chr", arg: 1, scope: !1560, file: !2, line: 526, type: !139)
!1565 = !DILocalVariable(name: "action", arg: 2, scope: !1560, file: !2, line: 526, type: !29)
!1566 = !DILocalVariable(name: "padBit", scope: !1560, file: !2, line: 527, type: !1459)
!1567 = !DILocalVariable(name: "i", scope: !1560, file: !2, line: 528, type: !29)
!1568 = !DILocation(line: 0, scope: !1560)
!1569 = !DILocation(line: 534, column: 13, scope: !1570)
!1570 = distinct !DILexicalBlock(scope: !1571, file: !2, line: 534, column: 13)
!1571 = distinct !DILexicalBlock(scope: !1572, file: !2, line: 530, column: 29)
!1572 = distinct !DILexicalBlock(scope: !1560, file: !2, line: 530, column: 5)
!1573 = !DILocation(line: 534, column: 66, scope: !1570, atomGroup: 6, atomRank: 2)
!1574 = !DILocation(line: 534, column: 66, scope: !1570, atomGroup: 6, atomRank: 1)
!1575 = !DILocation(line: 535, column: 20, scope: !1576)
!1576 = distinct !DILexicalBlock(scope: !1570, file: !2, line: 534, column: 77)
!1577 = !DILocation(line: 535, column: 20, scope: !1576, atomGroup: 7, atomRank: 2)
!1578 = !DILocation(line: 535, column: 13, scope: !1576, atomGroup: 7, atomRank: 1)
!1579 = !DILocation(line: 534, column: 66, scope: !1570, atomGroup: 380, atomRank: 2)
!1580 = !DILocation(line: 534, column: 66, scope: !1570, atomGroup: 380, atomRank: 1)
!1581 = !DILocation(line: 534, column: 66, scope: !1570, atomGroup: 384, atomRank: 2)
!1582 = !DILocation(line: 534, column: 66, scope: !1570, atomGroup: 384, atomRank: 1)
!1583 = !DILocation(line: 534, column: 66, scope: !1570, atomGroup: 388, atomRank: 2)
!1584 = !DILocation(line: 534, column: 66, scope: !1570, atomGroup: 388, atomRank: 1)
!1585 = !DILocation(line: 534, column: 66, scope: !1570, atomGroup: 392, atomRank: 2)
!1586 = !DILocation(line: 534, column: 66, scope: !1570, atomGroup: 392, atomRank: 1)
!1587 = !DILocation(line: 534, column: 66, scope: !1570, atomGroup: 396, atomRank: 2)
!1588 = !DILocation(line: 534, column: 66, scope: !1570, atomGroup: 396, atomRank: 1)
!1589 = !DILocation(line: 534, column: 66, scope: !1570, atomGroup: 400, atomRank: 2)
!1590 = !DILocation(line: 534, column: 66, scope: !1570, atomGroup: 400, atomRank: 1)
!1591 = !DILocation(line: 534, column: 66, scope: !1570, atomGroup: 404, atomRank: 2)
!1592 = !DILocation(line: 534, column: 66, scope: !1570, atomGroup: 404, atomRank: 1)
!1593 = !DILocation(line: 544, column: 1, scope: !1560, atomGroup: 11, atomRank: 1)
!1594 = distinct !DISubprogram(name: "BtlInput_BuildMaskTable", scope: !2, file: !2, line: 547, type: !759, scopeLine: 547, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !1595, keyInstructions: true)
!1595 = !{!1596, !1597}
!1596 = !DILocalVariable(name: "chr", arg: 1, scope: !1594, file: !2, line: 547, type: !139)
!1597 = !DILocalVariable(name: "in", scope: !1594, file: !2, line: 548, type: !310)
!1598 = !DILocation(line: 0, scope: !1594)
!1599 = !DILocation(line: 548, column: 46, scope: !1594, atomGroup: 1, atomRank: 3)
!1600 = !DILocation(line: 548, column: 40, scope: !1594, atomGroup: 1, atomRank: 2)
!1601 = !DILocation(line: 0, scope: !1560, inlinedAt: !1602)
!1602 = distinct !DILocation(line: 550, column: 19, scope: !1594)
!1603 = !DILocation(line: 534, column: 13, scope: !1570, inlinedAt: !1602)
!1604 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1602, atomGroup: 6, atomRank: 2)
!1605 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1602, atomGroup: 6, atomRank: 1)
!1606 = !DILocation(line: 535, column: 20, scope: !1576, inlinedAt: !1602)
!1607 = !DILocation(line: 535, column: 20, scope: !1576, inlinedAt: !1602, atomGroup: 7, atomRank: 2)
!1608 = !DILocation(line: 535, column: 13, scope: !1576, inlinedAt: !1602, atomGroup: 7, atomRank: 1)
!1609 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1602, atomGroup: 380, atomRank: 2)
!1610 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1602, atomGroup: 380, atomRank: 1)
!1611 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1602, atomGroup: 384, atomRank: 2)
!1612 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1602, atomGroup: 384, atomRank: 1)
!1613 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1602, atomGroup: 388, atomRank: 2)
!1614 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1602, atomGroup: 388, atomRank: 1)
!1615 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1602, atomGroup: 392, atomRank: 2)
!1616 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1602, atomGroup: 392, atomRank: 1)
!1617 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1602, atomGroup: 396, atomRank: 2)
!1618 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1602, atomGroup: 396, atomRank: 1)
!1619 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1602, atomGroup: 400, atomRank: 2)
!1620 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1602, atomGroup: 400, atomRank: 1)
!1621 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1602, atomGroup: 404, atomRank: 2)
!1622 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1602, atomGroup: 404, atomRank: 1)
!1623 = !DILocation(line: 550, column: 9, scope: !1594)
!1624 = !DILocation(line: 550, column: 5, scope: !1594)
!1625 = !DILocation(line: 550, column: 17, scope: !1594, atomGroup: 2, atomRank: 1)
!1626 = !DILocation(line: 0, scope: !1560, inlinedAt: !1627)
!1627 = distinct !DILocation(line: 551, column: 19, scope: !1594)
!1628 = !DILocation(line: 534, column: 13, scope: !1570, inlinedAt: !1627)
!1629 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1627, atomGroup: 6, atomRank: 2)
!1630 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1627, atomGroup: 6, atomRank: 1)
!1631 = !DILocation(line: 535, column: 20, scope: !1576, inlinedAt: !1627)
!1632 = !DILocation(line: 535, column: 20, scope: !1576, inlinedAt: !1627, atomGroup: 7, atomRank: 2)
!1633 = !DILocation(line: 535, column: 13, scope: !1576, inlinedAt: !1627, atomGroup: 7, atomRank: 1)
!1634 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1627, atomGroup: 380, atomRank: 2)
!1635 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1627, atomGroup: 380, atomRank: 1)
!1636 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1627, atomGroup: 384, atomRank: 2)
!1637 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1627, atomGroup: 384, atomRank: 1)
!1638 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1627, atomGroup: 388, atomRank: 2)
!1639 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1627, atomGroup: 388, atomRank: 1)
!1640 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1627, atomGroup: 392, atomRank: 2)
!1641 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1627, atomGroup: 392, atomRank: 1)
!1642 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1627, atomGroup: 396, atomRank: 2)
!1643 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1627, atomGroup: 396, atomRank: 1)
!1644 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1627, atomGroup: 400, atomRank: 2)
!1645 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1627, atomGroup: 400, atomRank: 1)
!1646 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1627, atomGroup: 404, atomRank: 2)
!1647 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1627, atomGroup: 404, atomRank: 1)
!1648 = !DILocation(line: 551, column: 5, scope: !1594)
!1649 = !DILocation(line: 551, column: 17, scope: !1594, atomGroup: 3, atomRank: 1)
!1650 = !DILocation(line: 0, scope: !1560, inlinedAt: !1651)
!1651 = distinct !DILocation(line: 552, column: 19, scope: !1594)
!1652 = !DILocation(line: 534, column: 13, scope: !1570, inlinedAt: !1651)
!1653 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1651, atomGroup: 6, atomRank: 2)
!1654 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1651, atomGroup: 6, atomRank: 1)
!1655 = !DILocation(line: 535, column: 20, scope: !1576, inlinedAt: !1651)
!1656 = !DILocation(line: 535, column: 20, scope: !1576, inlinedAt: !1651, atomGroup: 7, atomRank: 2)
!1657 = !DILocation(line: 535, column: 13, scope: !1576, inlinedAt: !1651, atomGroup: 7, atomRank: 1)
!1658 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1651, atomGroup: 380, atomRank: 2)
!1659 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1651, atomGroup: 380, atomRank: 1)
!1660 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1651, atomGroup: 384, atomRank: 2)
!1661 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1651, atomGroup: 384, atomRank: 1)
!1662 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1651, atomGroup: 388, atomRank: 2)
!1663 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1651, atomGroup: 388, atomRank: 1)
!1664 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1651, atomGroup: 392, atomRank: 2)
!1665 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1651, atomGroup: 392, atomRank: 1)
!1666 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1651, atomGroup: 396, atomRank: 2)
!1667 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1651, atomGroup: 396, atomRank: 1)
!1668 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1651, atomGroup: 400, atomRank: 2)
!1669 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1651, atomGroup: 400, atomRank: 1)
!1670 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1651, atomGroup: 404, atomRank: 2)
!1671 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1651, atomGroup: 404, atomRank: 1)
!1672 = !DILocation(line: 552, column: 17, scope: !1594, atomGroup: 4, atomRank: 1)
!1673 = !DILocation(line: 0, scope: !1560, inlinedAt: !1674)
!1674 = distinct !DILocation(line: 553, column: 19, scope: !1594)
!1675 = !DILocation(line: 534, column: 13, scope: !1570, inlinedAt: !1674)
!1676 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1674, atomGroup: 6, atomRank: 2)
!1677 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1674, atomGroup: 6, atomRank: 1)
!1678 = !DILocation(line: 535, column: 20, scope: !1576, inlinedAt: !1674)
!1679 = !DILocation(line: 535, column: 20, scope: !1576, inlinedAt: !1674, atomGroup: 7, atomRank: 2)
!1680 = !DILocation(line: 535, column: 13, scope: !1576, inlinedAt: !1674, atomGroup: 7, atomRank: 1)
!1681 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1674, atomGroup: 380, atomRank: 2)
!1682 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1674, atomGroup: 380, atomRank: 1)
!1683 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1674, atomGroup: 384, atomRank: 2)
!1684 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1674, atomGroup: 384, atomRank: 1)
!1685 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1674, atomGroup: 388, atomRank: 2)
!1686 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1674, atomGroup: 388, atomRank: 1)
!1687 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1674, atomGroup: 392, atomRank: 2)
!1688 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1674, atomGroup: 392, atomRank: 1)
!1689 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1674, atomGroup: 396, atomRank: 2)
!1690 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1674, atomGroup: 396, atomRank: 1)
!1691 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1674, atomGroup: 400, atomRank: 2)
!1692 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1674, atomGroup: 400, atomRank: 1)
!1693 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1674, atomGroup: 404, atomRank: 2)
!1694 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1674, atomGroup: 404, atomRank: 1)
!1695 = !DILocation(line: 553, column: 5, scope: !1594)
!1696 = !DILocation(line: 553, column: 17, scope: !1594, atomGroup: 5, atomRank: 1)
!1697 = !DILocation(line: 0, scope: !1560, inlinedAt: !1698)
!1698 = distinct !DILocation(line: 554, column: 20, scope: !1594)
!1699 = !DILocation(line: 534, column: 13, scope: !1570, inlinedAt: !1698)
!1700 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1698, atomGroup: 6, atomRank: 2)
!1701 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1698, atomGroup: 6, atomRank: 1)
!1702 = !DILocation(line: 535, column: 20, scope: !1576, inlinedAt: !1698)
!1703 = !DILocation(line: 535, column: 20, scope: !1576, inlinedAt: !1698, atomGroup: 7, atomRank: 2)
!1704 = !DILocation(line: 535, column: 13, scope: !1576, inlinedAt: !1698, atomGroup: 7, atomRank: 1)
!1705 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1698, atomGroup: 380, atomRank: 2)
!1706 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1698, atomGroup: 380, atomRank: 1)
!1707 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1698, atomGroup: 384, atomRank: 2)
!1708 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1698, atomGroup: 384, atomRank: 1)
!1709 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1698, atomGroup: 388, atomRank: 2)
!1710 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1698, atomGroup: 388, atomRank: 1)
!1711 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1698, atomGroup: 392, atomRank: 2)
!1712 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1698, atomGroup: 392, atomRank: 1)
!1713 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1698, atomGroup: 396, atomRank: 2)
!1714 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1698, atomGroup: 396, atomRank: 1)
!1715 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1698, atomGroup: 400, atomRank: 2)
!1716 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1698, atomGroup: 400, atomRank: 1)
!1717 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1698, atomGroup: 404, atomRank: 2)
!1718 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1698, atomGroup: 404, atomRank: 1)
!1719 = !DILocation(line: 554, column: 5, scope: !1594)
!1720 = !DILocation(line: 554, column: 18, scope: !1594, atomGroup: 6, atomRank: 1)
!1721 = !DILocation(line: 0, scope: !1560, inlinedAt: !1722)
!1722 = distinct !DILocation(line: 555, column: 20, scope: !1594)
!1723 = !DILocation(line: 534, column: 13, scope: !1570, inlinedAt: !1722)
!1724 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1722, atomGroup: 6, atomRank: 2)
!1725 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1722, atomGroup: 6, atomRank: 1)
!1726 = !DILocation(line: 535, column: 20, scope: !1576, inlinedAt: !1722)
!1727 = !DILocation(line: 535, column: 20, scope: !1576, inlinedAt: !1722, atomGroup: 7, atomRank: 2)
!1728 = !DILocation(line: 535, column: 13, scope: !1576, inlinedAt: !1722, atomGroup: 7, atomRank: 1)
!1729 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1722, atomGroup: 380, atomRank: 2)
!1730 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1722, atomGroup: 380, atomRank: 1)
!1731 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1722, atomGroup: 384, atomRank: 2)
!1732 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1722, atomGroup: 384, atomRank: 1)
!1733 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1722, atomGroup: 388, atomRank: 2)
!1734 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1722, atomGroup: 388, atomRank: 1)
!1735 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1722, atomGroup: 392, atomRank: 2)
!1736 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1722, atomGroup: 392, atomRank: 1)
!1737 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1722, atomGroup: 396, atomRank: 2)
!1738 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1722, atomGroup: 396, atomRank: 1)
!1739 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1722, atomGroup: 400, atomRank: 2)
!1740 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1722, atomGroup: 400, atomRank: 1)
!1741 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1722, atomGroup: 404, atomRank: 2)
!1742 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1722, atomGroup: 404, atomRank: 1)
!1743 = !DILocation(line: 555, column: 5, scope: !1594)
!1744 = !DILocation(line: 555, column: 18, scope: !1594, atomGroup: 7, atomRank: 1)
!1745 = !DILocation(line: 0, scope: !1560, inlinedAt: !1746)
!1746 = distinct !DILocation(line: 556, column: 19, scope: !1594)
!1747 = !DILocation(line: 534, column: 13, scope: !1570, inlinedAt: !1746)
!1748 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1746, atomGroup: 6, atomRank: 2)
!1749 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1746, atomGroup: 6, atomRank: 1)
!1750 = !DILocation(line: 535, column: 20, scope: !1576, inlinedAt: !1746)
!1751 = !DILocation(line: 535, column: 20, scope: !1576, inlinedAt: !1746, atomGroup: 7, atomRank: 2)
!1752 = !DILocation(line: 535, column: 13, scope: !1576, inlinedAt: !1746, atomGroup: 7, atomRank: 1)
!1753 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1746, atomGroup: 380, atomRank: 2)
!1754 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1746, atomGroup: 380, atomRank: 1)
!1755 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1746, atomGroup: 384, atomRank: 2)
!1756 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1746, atomGroup: 384, atomRank: 1)
!1757 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1746, atomGroup: 388, atomRank: 2)
!1758 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1746, atomGroup: 388, atomRank: 1)
!1759 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1746, atomGroup: 392, atomRank: 2)
!1760 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1746, atomGroup: 392, atomRank: 1)
!1761 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1746, atomGroup: 396, atomRank: 2)
!1762 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1746, atomGroup: 396, atomRank: 1)
!1763 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1746, atomGroup: 400, atomRank: 2)
!1764 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1746, atomGroup: 400, atomRank: 1)
!1765 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1746, atomGroup: 404, atomRank: 2)
!1766 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1746, atomGroup: 404, atomRank: 1)
!1767 = !DILocation(line: 556, column: 5, scope: !1594)
!1768 = !DILocation(line: 556, column: 17, scope: !1594, atomGroup: 8, atomRank: 1)
!1769 = !DILocation(line: 0, scope: !1560, inlinedAt: !1770)
!1770 = distinct !DILocation(line: 557, column: 20, scope: !1594)
!1771 = !DILocation(line: 534, column: 13, scope: !1570, inlinedAt: !1770)
!1772 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1770, atomGroup: 6, atomRank: 2)
!1773 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1770, atomGroup: 6, atomRank: 1)
!1774 = !DILocation(line: 535, column: 20, scope: !1576, inlinedAt: !1770)
!1775 = !DILocation(line: 535, column: 20, scope: !1576, inlinedAt: !1770, atomGroup: 7, atomRank: 2)
!1776 = !DILocation(line: 535, column: 13, scope: !1576, inlinedAt: !1770, atomGroup: 7, atomRank: 1)
!1777 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1770, atomGroup: 380, atomRank: 2)
!1778 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1770, atomGroup: 380, atomRank: 1)
!1779 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1770, atomGroup: 384, atomRank: 2)
!1780 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1770, atomGroup: 384, atomRank: 1)
!1781 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1770, atomGroup: 388, atomRank: 2)
!1782 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1770, atomGroup: 388, atomRank: 1)
!1783 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1770, atomGroup: 392, atomRank: 2)
!1784 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1770, atomGroup: 392, atomRank: 1)
!1785 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1770, atomGroup: 396, atomRank: 2)
!1786 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1770, atomGroup: 396, atomRank: 1)
!1787 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1770, atomGroup: 400, atomRank: 2)
!1788 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1770, atomGroup: 400, atomRank: 1)
!1789 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1770, atomGroup: 404, atomRank: 2)
!1790 = !DILocation(line: 534, column: 66, scope: !1570, inlinedAt: !1770, atomGroup: 404, atomRank: 1)
!1791 = !DILocation(line: 557, column: 5, scope: !1594)
!1792 = !DILocation(line: 557, column: 18, scope: !1594, atomGroup: 9, atomRank: 1)
!1793 = !DILocation(line: 558, column: 5, scope: !1594)
!1794 = !DILocation(line: 558, column: 18, scope: !1594, atomGroup: 10, atomRank: 1)
!1795 = !DILocation(line: 559, column: 5, scope: !1594)
!1796 = !DILocation(line: 559, column: 18, scope: !1594, atomGroup: 11, atomRank: 1)
!1797 = !DILocation(line: 560, column: 5, scope: !1594)
!1798 = !DILocation(line: 560, column: 17, scope: !1594, atomGroup: 12, atomRank: 1)
!1799 = !DILocation(line: 561, column: 5, scope: !1594)
!1800 = !DILocation(line: 561, column: 17, scope: !1594, atomGroup: 13, atomRank: 1)
!1801 = !DILocation(line: 562, column: 5, scope: !1594)
!1802 = !DILocation(line: 562, column: 17, scope: !1594, atomGroup: 14, atomRank: 1)
!1803 = !DILocation(line: 563, column: 5, scope: !1594)
!1804 = !DILocation(line: 563, column: 17, scope: !1594, atomGroup: 15, atomRank: 1)
!1805 = !DILocation(line: 564, column: 32, scope: !1594)
!1806 = !DILocation(line: 564, column: 46, scope: !1594)
!1807 = !DILocation(line: 564, column: 60, scope: !1594, atomGroup: 16, atomRank: 2)
!1808 = !DILocation(line: 564, column: 5, scope: !1594)
!1809 = !DILocation(line: 564, column: 18, scope: !1594, atomGroup: 16, atomRank: 1)
!1810 = !DILocation(line: 565, column: 5, scope: !1594)
!1811 = !DILocation(line: 565, column: 18, scope: !1594, atomGroup: 17, atomRank: 1)
!1812 = !DILocation(line: 566, column: 5, scope: !1594)
!1813 = !DILocation(line: 566, column: 18, scope: !1594, atomGroup: 18, atomRank: 1)
!1814 = !DILocation(line: 567, column: 5, scope: !1594)
!1815 = !DILocation(line: 567, column: 18, scope: !1594, atomGroup: 19, atomRank: 1)
!1816 = !DILocation(line: 568, column: 5, scope: !1594)
!1817 = !DILocation(line: 568, column: 18, scope: !1594, atomGroup: 20, atomRank: 1)
!1818 = !DILocation(line: 569, column: 5, scope: !1594)
!1819 = !DILocation(line: 569, column: 18, scope: !1594, atomGroup: 21, atomRank: 1)
!1820 = !DILocation(line: 570, column: 5, scope: !1594)
!1821 = !DILocation(line: 570, column: 18, scope: !1594, atomGroup: 22, atomRank: 1)
!1822 = !DILocation(line: 571, column: 5, scope: !1594)
!1823 = !DILocation(line: 571, column: 18, scope: !1594, atomGroup: 23, atomRank: 1)
!1824 = !DILocation(line: 572, column: 5, scope: !1594)
!1825 = !DILocation(line: 572, column: 17, scope: !1594, atomGroup: 24, atomRank: 1)
!1826 = !DILocation(line: 573, column: 5, scope: !1594)
!1827 = !DILocation(line: 573, column: 18, scope: !1594, atomGroup: 25, atomRank: 1)
!1828 = !DILocation(line: 574, column: 5, scope: !1594)
!1829 = !DILocation(line: 574, column: 18, scope: !1594, atomGroup: 26, atomRank: 1)
!1830 = !DILocation(line: 575, column: 5, scope: !1594)
!1831 = !DILocation(line: 575, column: 18, scope: !1594, atomGroup: 27, atomRank: 1)
!1832 = !DILocation(line: 576, column: 5, scope: !1594)
!1833 = !DILocation(line: 576, column: 18, scope: !1594, atomGroup: 28, atomRank: 1)
!1834 = !DILocation(line: 577, column: 5, scope: !1594)
!1835 = !DILocation(line: 577, column: 18, scope: !1594, atomGroup: 29, atomRank: 1)
!1836 = !DILocation(line: 578, column: 5, scope: !1594)
!1837 = !DILocation(line: 578, column: 18, scope: !1594, atomGroup: 30, atomRank: 1)
!1838 = !DILocation(line: 579, column: 5, scope: !1594)
!1839 = !DILocation(line: 579, column: 18, scope: !1594, atomGroup: 31, atomRank: 1)
!1840 = !DILocation(line: 580, column: 5, scope: !1594)
!1841 = !DILocation(line: 580, column: 18, scope: !1594, atomGroup: 32, atomRank: 1)
!1842 = !DILocation(line: 581, column: 1, scope: !1594, atomGroup: 33, atomRank: 1)
!1843 = distinct !DISubprogram(name: "BtlInput_Init", scope: !2, file: !2, line: 584, type: !759, scopeLine: 584, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !1844, keyInstructions: true)
!1844 = !{!1845}
!1845 = !DILocalVariable(name: "chr", arg: 1, scope: !1843, file: !2, line: 584, type: !139)
!1846 = !DILocation(line: 0, scope: !1843)
!1847 = !DILocation(line: 585, column: 5, scope: !1843)
!1848 = !DILocation(line: 586, column: 1, scope: !1843, atomGroup: 1, atomRank: 1)
!1849 = distinct !DISubprogram(name: "BtlInput_Sample", scope: !2, file: !2, line: 589, type: !759, scopeLine: 589, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !1850, keyInstructions: true)
!1850 = !{!1851, !1852, !1903, !1904, !1906, !1907, !1910, !1911, !1913}
!1851 = !DILocalVariable(name: "chr", arg: 1, scope: !1849, file: !2, line: 589, type: !139)
!1852 = !DILocalVariable(name: "pad", scope: !1849, file: !2, line: 590, type: !1853)
!1853 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1854, size: 32)
!1854 = !DIDerivedType(tag: DW_TAG_typedef, name: "Pad", file: !1855, line: 129, baseType: !1856)
!1855 = !DIFile(filename: "include/sys/pad.h", directory: "/src")
!1856 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Pad", file: !1855, line: 93, size: 3584, align: 128, elements: !1857)
!1857 = !{!1858, !1862, !1863, !1864, !1865, !1866, !1867, !1869, !1870, !1871, !1872, !1873, !1874, !1875, !1876, !1877, !1878, !1879, !1880, !1881, !1882, !1883, !1884, !1888, !1889, !1890, !1891, !1892, !1893, !1894, !1895, !1896, !1897, !1898, !1899}
!1858 = !DIDerivedType(tag: DW_TAG_member, name: "work", scope: !1856, file: !1855, line: 94, baseType: !1859, size: 2048)
!1859 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 2048, elements: !1860)
!1860 = !{!1861}
!1861 = !DISubrange(count: 256)
!1862 = !DIDerivedType(tag: DW_TAG_member, name: "socket", scope: !1856, file: !1855, line: 95, baseType: !29, size: 32, offset: 2048)
!1863 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !1856, file: !1855, line: 96, baseType: !29, size: 32, offset: 2080)
!1864 = !DIDerivedType(tag: DW_TAG_member, name: "phase", scope: !1856, file: !1855, line: 97, baseType: !29, size: 32, offset: 2112)
!1865 = !DIDerivedType(tag: DW_TAG_member, name: "profile", scope: !1856, file: !1855, line: 98, baseType: !130, size: 32, offset: 2144)
!1866 = !DIDerivedType(tag: DW_TAG_member, name: "profileSize", scope: !1856, file: !1855, line: 99, baseType: !29, size: 32, offset: 2176)
!1867 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !1856, file: !1855, line: 100, baseType: !1868, size: 144, offset: 2208)
!1868 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 144, elements: !5)
!1869 = !DIDerivedType(tag: DW_TAG_member, name: "dataSize", scope: !1856, file: !1855, line: 101, baseType: !29, size: 32, offset: 2368)
!1870 = !DIDerivedType(tag: DW_TAG_member, name: "vibData", scope: !1856, file: !1855, line: 102, baseType: !1456, size: 16, offset: 2400)
!1871 = !DIDerivedType(tag: DW_TAG_member, name: "vibProfile", scope: !1856, file: !1855, line: 103, baseType: !124, size: 16, offset: 2416)
!1872 = !DIDerivedType(tag: DW_TAG_member, name: "left", scope: !1856, file: !1855, line: 104, baseType: !100, size: 64, offset: 2432)
!1873 = !DIDerivedType(tag: DW_TAG_member, name: "right", scope: !1856, file: !1855, line: 105, baseType: !100, size: 64, offset: 2496)
!1874 = !DIDerivedType(tag: DW_TAG_member, name: "unk140", scope: !1856, file: !1855, line: 106, baseType: !29, size: 32, offset: 2560)
!1875 = !DIDerivedType(tag: DW_TAG_member, name: "unk144", scope: !1856, file: !1855, line: 107, baseType: !29, size: 32, offset: 2592)
!1876 = !DIDerivedType(tag: DW_TAG_member, name: "held", scope: !1856, file: !1855, line: 108, baseType: !62, size: 32, offset: 2624)
!1877 = !DIDerivedType(tag: DW_TAG_member, name: "prev", scope: !1856, file: !1855, line: 109, baseType: !62, size: 32, offset: 2656)
!1878 = !DIDerivedType(tag: DW_TAG_member, name: "pressed", scope: !1856, file: !1855, line: 110, baseType: !62, size: 32, offset: 2688)
!1879 = !DIDerivedType(tag: DW_TAG_member, name: "repeat", scope: !1856, file: !1855, line: 111, baseType: !62, size: 32, offset: 2720)
!1880 = !DIDerivedType(tag: DW_TAG_member, name: "repeatTimer", scope: !1856, file: !1855, line: 112, baseType: !29, size: 32, offset: 2752)
!1881 = !DIDerivedType(tag: DW_TAG_member, name: "repeatLast", scope: !1856, file: !1855, line: 113, baseType: !62, size: 32, offset: 2784)
!1882 = !DIDerivedType(tag: DW_TAG_member, name: "vibPower", scope: !1856, file: !1855, line: 114, baseType: !24, size: 32, offset: 2816)
!1883 = !DIDerivedType(tag: DW_TAG_member, name: "vibSmall", scope: !1856, file: !1855, line: 115, baseType: !29, size: 32, offset: 2848)
!1884 = !DIDerivedType(tag: DW_TAG_member, name: "unk168", scope: !1856, file: !1855, line: 116, baseType: !1885, size: 192, offset: 2880)
!1885 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 192, elements: !1886)
!1886 = !{!1887}
!1887 = !DISubrange(count: 24)
!1888 = !DIDerivedType(tag: DW_TAG_member, name: "status", scope: !1856, file: !1855, line: 117, baseType: !29, size: 32, offset: 3072)
!1889 = !DIDerivedType(tag: DW_TAG_member, name: "lastStatus", scope: !1856, file: !1855, line: 118, baseType: !29, size: 32, offset: 3104)
!1890 = !DIDerivedType(tag: DW_TAG_member, name: "gameHeld", scope: !1856, file: !1855, line: 119, baseType: !62, size: 32, offset: 3136)
!1891 = !DIDerivedType(tag: DW_TAG_member, name: "gamePressed", scope: !1856, file: !1855, line: 120, baseType: !62, size: 32, offset: 3168)
!1892 = !DIDerivedType(tag: DW_TAG_member, name: "gameRepeat", scope: !1856, file: !1855, line: 121, baseType: !62, size: 32, offset: 3200)
!1893 = !DIDerivedType(tag: DW_TAG_member, name: "gameRepeatTimer", scope: !1856, file: !1855, line: 122, baseType: !29, size: 32, offset: 3232)
!1894 = !DIDerivedType(tag: DW_TAG_member, name: "gameRepeatLast", scope: !1856, file: !1855, line: 123, baseType: !62, size: 32, offset: 3264)
!1895 = !DIDerivedType(tag: DW_TAG_member, name: "repeatDelay", scope: !1856, file: !1855, line: 124, baseType: !29, size: 32, offset: 3296)
!1896 = !DIDerivedType(tag: DW_TAG_member, name: "repeatInterval", scope: !1856, file: !1855, line: 125, baseType: !29, size: 32, offset: 3328)
!1897 = !DIDerivedType(tag: DW_TAG_member, name: "gameLeft", scope: !1856, file: !1855, line: 126, baseType: !100, size: 64, offset: 3360)
!1898 = !DIDerivedType(tag: DW_TAG_member, name: "gameRight", scope: !1856, file: !1855, line: 127, baseType: !100, size: 64, offset: 3424)
!1899 = !DIDerivedType(tag: DW_TAG_member, name: "unk1B4", scope: !1856, file: !1855, line: 128, baseType: !1900, size: 96, offset: 3488)
!1900 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 96, elements: !1901)
!1901 = !{!1902}
!1902 = !DISubrange(count: 12)
!1903 = !DILocalVariable(name: "in", scope: !1849, file: !2, line: 591, type: !310)
!1904 = !DILocalVariable(name: "move", scope: !1905, file: !2, line: 599, type: !30)
!1905 = distinct !DILexicalBlock(scope: !1849, file: !2, line: 599, column: 5)
!1906 = !DILocalVariable(name: "attack", scope: !1905, file: !2, line: 599, type: !30)
!1907 = !DILocalVariable(name: "m", scope: !1908, file: !2, line: 601, type: !1853)
!1908 = distinct !DILexicalBlock(scope: !1909, file: !2, line: 600, column: 75)
!1909 = distinct !DILexicalBlock(scope: !1905, file: !2, line: 600, column: 9)
!1910 = !DILocalVariable(name: "a", scope: !1908, file: !2, line: 601, type: !1853)
!1911 = !DILocalVariable(name: "movement", scope: !1908, file: !2, line: 603, type: !1912)
!1912 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !62)
!1913 = !DILocalVariable(name: "act", scope: !1914, file: !2, line: 606, type: !30)
!1914 = distinct !DILexicalBlock(scope: !1908, file: !2, line: 606, column: 7)
!1915 = distinct !DIAssignID()
!1916 = !DILocation(line: 0, scope: !1905)
!1917 = distinct !DIAssignID()
!1918 = !DILocation(line: 0, scope: !1849)
!1919 = !DILocation(line: 590, column: 32, scope: !1849, atomGroup: 1, atomRank: 3)
!1920 = !DILocation(line: 590, column: 32, scope: !1849, atomGroup: 1, atomRank: 2)
!1921 = !DILocation(line: 591, column: 46, scope: !1849, atomGroup: 2, atomRank: 3)
!1922 = !DILocation(line: 591, column: 40, scope: !1849, atomGroup: 2, atomRank: 2)
!1923 = !DILocation(line: 593, column: 26, scope: !1849)
!1924 = !DILocation(line: 593, column: 26, scope: !1849, atomGroup: 3, atomRank: 2)
!1925 = !DILocation(line: 593, column: 9, scope: !1849)
!1926 = !DILocation(line: 593, column: 19, scope: !1849, atomGroup: 3, atomRank: 1)
!1927 = !DILocation(line: 594, column: 30, scope: !1849)
!1928 = !DILocation(line: 594, column: 30, scope: !1849, atomGroup: 4, atomRank: 2)
!1929 = !DILocation(line: 594, column: 9, scope: !1849)
!1930 = !DILocation(line: 594, column: 23, scope: !1849, atomGroup: 4, atomRank: 1)
!1931 = !DILocation(line: 595, column: 24, scope: !1849)
!1932 = !DILocation(line: 595, column: 24, scope: !1849, atomGroup: 5, atomRank: 2)
!1933 = !DILocation(line: 595, column: 17, scope: !1849, atomGroup: 5, atomRank: 1)
!1934 = !DILocation(line: 596, column: 47, scope: !1849)
!1935 = !DILocation(line: 596, column: 42, scope: !1849)
!1936 = !DILocation(line: 0, scope: !18, inlinedAt: !1937)
!1937 = distinct !DILocation(line: 596, column: 21, scope: !1849)
!1938 = !DILocation(line: 50, column: 16, scope: !18, inlinedAt: !1937)
!1939 = !DILocation(line: 50, column: 32, scope: !18, inlinedAt: !1937)
!1940 = !DILocation(line: 50, column: 49, scope: !18, inlinedAt: !1937, atomGroup: 1, atomRank: 3)
!1941 = !DILocation(line: 50, column: 13, scope: !18, inlinedAt: !1937, atomGroup: 1, atomRank: 2)
!1942 = !DILocation(line: 52, column: 11, scope: !37, inlinedAt: !1937, atomGroup: 2, atomRank: 1)
!1943 = !DILocation(line: 55, column: 11, scope: !39, inlinedAt: !1937, atomGroup: 4, atomRank: 1)
!1944 = !DILocation(line: 58, column: 12, scope: !18, inlinedAt: !1937, atomGroup: 7, atomRank: 2)
!1945 = !DILocation(line: 596, column: 9, scope: !1849)
!1946 = !DILocation(line: 596, column: 19, scope: !1849, atomGroup: 6, atomRank: 1)
!1947 = !DILocation(line: 597, column: 42, scope: !1849)
!1948 = !DILocation(line: 0, scope: !18, inlinedAt: !1949)
!1949 = distinct !DILocation(line: 597, column: 21, scope: !1849)
!1950 = !DILocation(line: 50, column: 16, scope: !18, inlinedAt: !1949)
!1951 = !DILocation(line: 50, column: 32, scope: !18, inlinedAt: !1949)
!1952 = !DILocation(line: 50, column: 49, scope: !18, inlinedAt: !1949, atomGroup: 1, atomRank: 3)
!1953 = !DILocation(line: 50, column: 13, scope: !18, inlinedAt: !1949, atomGroup: 1, atomRank: 2)
!1954 = !DILocation(line: 52, column: 11, scope: !37, inlinedAt: !1949, atomGroup: 2, atomRank: 1)
!1955 = !DILocation(line: 55, column: 11, scope: !39, inlinedAt: !1949, atomGroup: 4, atomRank: 1)
!1956 = !DILocation(line: 58, column: 12, scope: !18, inlinedAt: !1949, atomGroup: 7, atomRank: 2)
!1957 = !DILocation(line: 597, column: 9, scope: !1849)
!1958 = !DILocation(line: 597, column: 19, scope: !1849, atomGroup: 7, atomRank: 1)
!1959 = !DILocation(line: 599, column: 81, scope: !1905)
!1960 = !DILocation(line: 600, column: 15, scope: !1909)
!1961 = !DILocation(line: 600, column: 10, scope: !1909, atomGroup: 8, atomRank: 2)
!1962 = !DILocation(line: 600, column: 23, scope: !1909, atomGroup: 8, atomRank: 1)
!1963 = !DILocation(line: 600, column: 53, scope: !1909)
!1964 = !DILocation(line: 600, column: 25, scope: !1909)
!1965 = !DILocation(line: 600, column: 25, scope: !1909, atomGroup: 9, atomRank: 2)
!1966 = !DILocation(line: 600, column: 23, scope: !1909, atomGroup: 9, atomRank: 1)
!1967 = !DILocation(line: 601, column: 39, scope: !1908)
!1968 = !DILocation(line: 601, column: 30, scope: !1908, atomGroup: 10, atomRank: 3)
!1969 = !DILocation(line: 601, column: 30, scope: !1908, atomGroup: 10, atomRank: 2)
!1970 = !DILocation(line: 0, scope: !1908)
!1971 = !DILocation(line: 601, column: 73, scope: !1908)
!1972 = !DILocation(line: 601, column: 64, scope: !1908, atomGroup: 11, atomRank: 3)
!1973 = !DILocation(line: 601, column: 64, scope: !1908, atomGroup: 11, atomRank: 2)
!1974 = !DILocation(line: 604, column: 23, scope: !1908)
!1975 = !DILocation(line: 604, column: 27, scope: !1908)
!1976 = !DILocation(line: 604, column: 42, scope: !1908)
!1977 = !DILocation(line: 604, column: 46, scope: !1908)
!1978 = !DILocation(line: 604, column: 37, scope: !1908, atomGroup: 13, atomRank: 2)
!1979 = !DILocation(line: 604, column: 18, scope: !1908, atomGroup: 13, atomRank: 1)
!1980 = !DILocation(line: 604, column: 96, scope: !1908)
!1981 = !DILocation(line: 604, column: 93, scope: !1908)
!1982 = !DILocation(line: 0, scope: !18, inlinedAt: !1983)
!1983 = distinct !DILocation(line: 604, column: 72, scope: !1908)
!1984 = !DILocation(line: 50, column: 16, scope: !18, inlinedAt: !1983)
!1985 = !DILocation(line: 50, column: 32, scope: !18, inlinedAt: !1983)
!1986 = !DILocation(line: 50, column: 49, scope: !18, inlinedAt: !1983, atomGroup: 1, atomRank: 3)
!1987 = !DILocation(line: 50, column: 13, scope: !18, inlinedAt: !1983, atomGroup: 1, atomRank: 2)
!1988 = !DILocation(line: 52, column: 11, scope: !37, inlinedAt: !1983, atomGroup: 2, atomRank: 1)
!1989 = !DILocation(line: 55, column: 11, scope: !39, inlinedAt: !1983, atomGroup: 4, atomRank: 1)
!1990 = !DILocation(line: 58, column: 12, scope: !18, inlinedAt: !1983, atomGroup: 7, atomRank: 2)
!1991 = !DILocation(line: 604, column: 71, scope: !1908, atomGroup: 14, atomRank: 1)
!1992 = !DILocation(line: 604, column: 140, scope: !1908)
!1993 = !DILocation(line: 0, scope: !18, inlinedAt: !1994)
!1994 = distinct !DILocation(line: 604, column: 119, scope: !1908)
!1995 = !DILocation(line: 50, column: 16, scope: !18, inlinedAt: !1994)
!1996 = !DILocation(line: 50, column: 32, scope: !18, inlinedAt: !1994)
!1997 = !DILocation(line: 50, column: 49, scope: !18, inlinedAt: !1994, atomGroup: 1, atomRank: 3)
!1998 = !DILocation(line: 50, column: 13, scope: !18, inlinedAt: !1994, atomGroup: 1, atomRank: 2)
!1999 = !DILocation(line: 52, column: 11, scope: !37, inlinedAt: !1994, atomGroup: 2, atomRank: 1)
!2000 = !DILocation(line: 55, column: 11, scope: !39, inlinedAt: !1994, atomGroup: 4, atomRank: 1)
!2001 = !DILocation(line: 58, column: 12, scope: !18, inlinedAt: !1994, atomGroup: 7, atomRank: 2)
!2002 = !DILocation(line: 604, column: 118, scope: !1908, atomGroup: 15, atomRank: 1)
!2003 = !DILocation(line: 605, column: 24, scope: !1908)
!2004 = !DILocation(line: 605, column: 24, scope: !1908, atomGroup: 16, atomRank: 2)
!2005 = !DILocation(line: 605, column: 20, scope: !1908, atomGroup: 16, atomRank: 1)
!2006 = !DILocation(line: 605, column: 52, scope: !1908)
!2007 = !DILocation(line: 605, column: 52, scope: !1908, atomGroup: 17, atomRank: 2)
!2008 = !DILocation(line: 605, column: 48, scope: !1908, atomGroup: 17, atomRank: 1)
!2009 = !DILocation(line: 606, column: 82, scope: !1914, atomGroup: 18, atomRank: 2)
!2010 = !DILocation(line: 0, scope: !1914)
!2011 = !DILocation(line: 607, column: 11, scope: !2012)
!2012 = distinct !DILexicalBlock(scope: !1914, file: !2, line: 607, column: 11)
!2013 = !DILocation(line: 607, column: 11, scope: !2012, atomGroup: 19, atomRank: 2)
!2014 = !DILocation(line: 607, column: 46, scope: !2012, atomGroup: 19, atomRank: 1)
!2015 = !DILocation(line: 607, column: 58, scope: !2012, atomGroup: 20, atomRank: 1)
!2016 = !DILocation(line: 607, column: 125, scope: !2017)
!2017 = distinct !DILexicalBlock(scope: !2012, file: !2, line: 607, column: 86)
!2018 = !DILocation(line: 607, column: 122, scope: !2017)
!2019 = !DILocation(line: 0, scope: !18, inlinedAt: !2020)
!2020 = distinct !DILocation(line: 607, column: 101, scope: !2017)
!2021 = !DILocation(line: 50, column: 16, scope: !18, inlinedAt: !2020)
!2022 = !DILocation(line: 50, column: 32, scope: !18, inlinedAt: !2020)
!2023 = !DILocation(line: 50, column: 49, scope: !18, inlinedAt: !2020, atomGroup: 1, atomRank: 3)
!2024 = !DILocation(line: 50, column: 13, scope: !18, inlinedAt: !2020, atomGroup: 1, atomRank: 2)
!2025 = !DILocation(line: 52, column: 11, scope: !37, inlinedAt: !2020, atomGroup: 2, atomRank: 1)
!2026 = !DILocation(line: 55, column: 11, scope: !39, inlinedAt: !2020, atomGroup: 4, atomRank: 1)
!2027 = !DILocation(line: 58, column: 12, scope: !18, inlinedAt: !2020, atomGroup: 7, atomRank: 2)
!2028 = !DILocation(line: 607, column: 100, scope: !2017, atomGroup: 23, atomRank: 1)
!2029 = !DILocation(line: 607, column: 169, scope: !2017)
!2030 = !DILocation(line: 0, scope: !18, inlinedAt: !2031)
!2031 = distinct !DILocation(line: 607, column: 148, scope: !2017)
!2032 = !DILocation(line: 50, column: 16, scope: !18, inlinedAt: !2031)
!2033 = !DILocation(line: 50, column: 32, scope: !18, inlinedAt: !2031)
!2034 = !DILocation(line: 50, column: 49, scope: !18, inlinedAt: !2031, atomGroup: 1, atomRank: 3)
!2035 = !DILocation(line: 50, column: 13, scope: !18, inlinedAt: !2031, atomGroup: 1, atomRank: 2)
!2036 = !DILocation(line: 52, column: 11, scope: !37, inlinedAt: !2031, atomGroup: 2, atomRank: 1)
!2037 = !DILocation(line: 55, column: 11, scope: !39, inlinedAt: !2031, atomGroup: 4, atomRank: 1)
!2038 = !DILocation(line: 58, column: 12, scope: !18, inlinedAt: !2031, atomGroup: 7, atomRank: 2)
!2039 = !DILocation(line: 607, column: 147, scope: !2017, atomGroup: 24, atomRank: 1)
!2040 = !DILocation(line: 607, column: 181, scope: !2017)
!2041 = !DILocation(line: 609, column: 5, scope: !1849)
!2042 = !DILocation(line: 618, column: 13, scope: !2043)
!2043 = distinct !DILexicalBlock(scope: !2044, file: !2, line: 618, column: 13)
!2044 = distinct !DILexicalBlock(scope: !1849, file: !2, line: 613, column: 5)
!2045 = !DILocation(line: 618, column: 13, scope: !2043, atomGroup: 25, atomRank: 2)
!2046 = !DILocation(line: 618, column: 30, scope: !2043, atomGroup: 25, atomRank: 1)
!2047 = !DILocation(line: 618, column: 34, scope: !2043)
!2048 = !DILocation(line: 618, column: 52, scope: !2043)
!2049 = !DILocation(line: 618, column: 58, scope: !2043)
!2050 = !DILocation(line: 618, column: 58, scope: !2043, atomGroup: 26, atomRank: 2)
!2051 = !DILocation(line: 618, column: 68, scope: !2043, atomGroup: 26, atomRank: 1)
!2052 = !DILocation(line: 618, column: 84, scope: !2043)
!2053 = !DILocation(line: 618, column: 79, scope: !2043)
!2054 = !DILocation(line: 618, column: 78, scope: !2043)
!2055 = !DILocation(line: 618, column: 75, scope: !2043, atomGroup: 27, atomRank: 2)
!2056 = !DILocation(line: 618, column: 68, scope: !2043, atomGroup: 27, atomRank: 1)
!2057 = !DILocation(line: 619, column: 25, scope: !2058, atomGroup: 28, atomRank: 1)
!2058 = distinct !DILexicalBlock(scope: !2043, file: !2, line: 618, column: 108)
!2059 = !DILocation(line: 620, column: 27, scope: !2058, atomGroup: 29, atomRank: 1)
!2060 = !DILocation(line: 621, column: 27, scope: !2058, atomGroup: 30, atomRank: 1)
!2061 = !DILocation(line: 622, column: 9, scope: !2058)
!2062 = !DILocation(line: 626, column: 150, scope: !2063)
!2063 = distinct !DILexicalBlock(scope: !1849, file: !2, line: 626, column: 5)
!2064 = !DILocation(line: 626, column: 161, scope: !2063)
!2065 = !DILocation(line: 626, column: 121, scope: !2063, atomGroup: 31, atomRank: 2)
!2066 = !DILocation(line: 626, column: 120, scope: !2063, atomGroup: 31, atomRank: 1)
!2067 = !DILocation(line: 626, column: 215, scope: !2063)
!2068 = !DILocation(line: 626, column: 193, scope: !2063, atomGroup: 32, atomRank: 2)
!2069 = !DILocation(line: 626, column: 192, scope: !2063, atomGroup: 32, atomRank: 1)
!2070 = !DILocation(line: 628, column: 5, scope: !1849)
!2071 = !DILocation(line: 629, column: 1, scope: !1849, atomGroup: 33, atomRank: 1)
!2072 = !DISubprogram(name: "BtlChar_GetPad", scope: !2, file: !2, line: 45, type: !2073, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2073 = !DISubroutineType(types: !2074)
!2074 = !{!2075, !139}
!2075 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1854, size: 64)
!2076 = !DISubprogram(name: "Port_FusionControlPads", scope: !2, file: !2, line: 599, type: !2077, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2077 = !DISubroutineType(types: !2078)
!2078 = !{!30, !30, !2079, !2079}
!2079 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !30, size: 64)
!2080 = !DISubprogram(name: "Port_Pad", scope: !2, file: !2, line: 599, type: !2081, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2081 = !DISubroutineType(types: !2082)
!2082 = !{!2075, !30}
!2083 = !DISubprogram(name: "BtlAct_GetCurrent", scope: !2, file: !2, line: 606, type: !2084, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2084 = !DISubroutineType(types: !2085)
!2085 = !{!30, !1556}
!2086 = !DISubprogram(name: "Port_Setting", scope: !2, file: !2, line: 606, type: !2087, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2087 = !DISubroutineType(types: !2088)
!2088 = !{!30, !2089, !30}
!2089 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2090, size: 64)
!2090 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !4)
!2091 = !DISubprogram(name: "Port_NetActive", scope: !2, file: !2, line: 616, type: !2092, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2092 = !DISubroutineType(types: !2093)
!2093 = !{!30}
!2094 = !DISubprogram(name: "BtlPause_GetMenuPad", scope: !2, file: !2, line: 617, type: !1168, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2095 = !DISubprogram(name: "Port_FusionConsentInput", scope: !2, file: !2, line: 626, type: !2096, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2096 = !DISubroutineType(types: !2097)
!2097 = !{!63, !30, !63, !63}
!2098 = !DISubprogram(name: "Port_AssistInput", scope: !2, file: !2, line: 626, type: !2096, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2099 = distinct !DISubprogram(name: "BtlInput_Update", scope: !2, file: !2, line: 653, type: !759, scopeLine: 653, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !2100, keyInstructions: true)
!2100 = !{!2101, !2102, !2103, !2104, !2105, !2106, !2107, !2108, !2109, !2110, !2111, !2112, !2113, !2114, !2115}
!2101 = !DILocalVariable(name: "chr", arg: 1, scope: !2099, file: !2, line: 653, type: !139)
!2102 = !DILocalVariable(name: "stick", scope: !2099, file: !2, line: 654, type: !124)
!2103 = !DILocalVariable(name: "buttons", scope: !2099, file: !2, line: 655, type: !62)
!2104 = !DILocalVariable(name: "commands", scope: !2099, file: !2, line: 656, type: !62)
!2105 = !DILocalVariable(name: "in", scope: !2099, file: !2, line: 657, type: !310)
!2106 = !DILocalVariable(name: "len", scope: !2099, file: !2, line: 658, type: !24)
!2107 = !DILocalVariable(name: "rawX", scope: !2099, file: !2, line: 659, type: !24)
!2108 = !DILocalVariable(name: "rawY", scope: !2099, file: !2, line: 660, type: !24)
!2109 = !DILocalVariable(name: "stickX", scope: !2099, file: !2, line: 661, type: !24)
!2110 = !DILocalVariable(name: "stickY", scope: !2099, file: !2, line: 662, type: !24)
!2111 = !DILocalVariable(name: "pressed", scope: !2099, file: !2, line: 663, type: !62)
!2112 = !DILocalVariable(name: "released", scope: !2099, file: !2, line: 664, type: !62)
!2113 = !DILocalVariable(name: "cmdPressed", scope: !2099, file: !2, line: 665, type: !62)
!2114 = !DILocalVariable(name: "cmdReleased", scope: !2099, file: !2, line: 666, type: !62)
!2115 = !DILocalVariable(name: "inv", scope: !2116, file: !2, line: 702, type: !24)
!2116 = distinct !DILexicalBlock(scope: !2117, file: !2, line: 701, column: 30)
!2117 = distinct !DILexicalBlock(scope: !2099, file: !2, line: 701, column: 9)
!2118 = distinct !DIAssignID()
!2119 = !DILocation(line: 0, scope: !2099)
!2120 = distinct !DIAssignID()
!2121 = distinct !DIAssignID()
!2122 = !DILocation(line: 654, column: 5, scope: !2099)
!2123 = !DILocation(line: 655, column: 5, scope: !2099)
!2124 = !DILocation(line: 656, column: 5, scope: !2099)
!2125 = !DILocation(line: 657, column: 46, scope: !2099, atomGroup: 1, atomRank: 3)
!2126 = !DILocation(line: 657, column: 40, scope: !2099, atomGroup: 1, atomRank: 2)
!2127 = !DILocation(line: 668, column: 5, scope: !2099)
!2128 = !DILocation(line: 669, column: 5, scope: !2099)
!2129 = !DILocation(line: 670, column: 20, scope: !2099)
!2130 = !DILocation(line: 670, column: 28, scope: !2099)
!2131 = !DILocation(line: 670, column: 27, scope: !2099)
!2132 = !DILocation(line: 670, column: 25, scope: !2099, atomGroup: 2, atomRank: 2)
!2133 = !DILocation(line: 671, column: 16, scope: !2099)
!2134 = !DILocation(line: 671, column: 12, scope: !2099, atomGroup: 3, atomRank: 2)
!2135 = !DILocation(line: 672, column: 12, scope: !2099)
!2136 = !DILocation(line: 672, column: 12, scope: !2099, atomGroup: 4, atomRank: 2)
!2137 = !DILocation(line: 673, column: 18, scope: !2099)
!2138 = !DILocation(line: 673, column: 14, scope: !2099, atomGroup: 5, atomRank: 2)
!2139 = !DILocation(line: 674, column: 14, scope: !2099)
!2140 = !DILocation(line: 674, column: 14, scope: !2099, atomGroup: 6, atomRank: 2)
!2141 = !DILocation(line: 675, column: 23, scope: !2099)
!2142 = !DILocation(line: 675, column: 34, scope: !2099)
!2143 = !DILocation(line: 675, column: 33, scope: !2099)
!2144 = !DILocation(line: 675, column: 31, scope: !2099, atomGroup: 7, atomRank: 2)
!2145 = !DILocation(line: 676, column: 25, scope: !2099)
!2146 = !DILocation(line: 676, column: 23, scope: !2099, atomGroup: 8, atomRank: 2)
!2147 = !DILocation(line: 677, column: 5, scope: !2099, atomGroup: 9, atomRank: 1)
!2148 = !{i64 41825}
!2149 = !DILocation(line: 678, column: 29, scope: !2099)
!2150 = !DILocation(line: 678, column: 27, scope: !2099, atomGroup: 11, atomRank: 2)
!2151 = !DILocation(line: 679, column: 9, scope: !2099)
!2152 = !DILocation(line: 679, column: 22, scope: !2099, atomGroup: 12, atomRank: 1)
!2153 = !DILocation(line: 680, column: 5, scope: !2099)
!2154 = !DILocation(line: 680, column: 22, scope: !2099, atomGroup: 13, atomRank: 1)
!2155 = !DILocation(line: 681, column: 9, scope: !2099)
!2156 = !DILocation(line: 681, column: 25, scope: !2099, atomGroup: 14, atomRank: 1)
!2157 = !DILocation(line: 682, column: 5, scope: !2099)
!2158 = !DILocation(line: 682, column: 25, scope: !2099, atomGroup: 15, atomRank: 1)
!2159 = !DILocation(line: 683, column: 9, scope: !2099)
!2160 = !DILocation(line: 683, column: 17, scope: !2099, atomGroup: 16, atomRank: 1)
!2161 = !DILocation(line: 684, column: 9, scope: !2099)
!2162 = !DILocation(line: 684, column: 18, scope: !2099, atomGroup: 17, atomRank: 1)
!2163 = !DILocation(line: 685, column: 9, scope: !2099)
!2164 = !DILocation(line: 685, column: 20, scope: !2099, atomGroup: 18, atomRank: 1)
!2165 = !DILocation(line: 686, column: 9, scope: !2099)
!2166 = !DILocation(line: 686, column: 21, scope: !2099, atomGroup: 19, atomRank: 1)
!2167 = !DILocation(line: 687, column: 9, scope: !2099)
!2168 = !DILocation(line: 687, column: 14, scope: !2099, atomGroup: 20, atomRank: 1)
!2169 = !DILocation(line: 688, column: 9, scope: !2099)
!2170 = !DILocation(line: 688, column: 17, scope: !2099, atomGroup: 21, atomRank: 1)
!2171 = !DILocation(line: 689, column: 14, scope: !2099, atomGroup: 22, atomRank: 1)
!2172 = !DILocation(line: 690, column: 17, scope: !2099, atomGroup: 23, atomRank: 1)
!2173 = !DILocation(line: 691, column: 44, scope: !2099)
!2174 = !DILocation(line: 0, scope: !42, inlinedAt: !2175)
!2175 = distinct !DILocation(line: 691, column: 23, scope: !2099)
!2176 = !DILocation(line: 63, column: 12, scope: !42, inlinedAt: !2175)
!2177 = !DILocation(line: 63, column: 14, scope: !42, inlinedAt: !2175)
!2178 = !DILocation(line: 63, column: 30, scope: !42, inlinedAt: !2175)
!2179 = !DILocation(line: 63, column: 46, scope: !42, inlinedAt: !2175, atomGroup: 1, atomRank: 2)
!2180 = !DILocation(line: 691, column: 21, scope: !2099, atomGroup: 24, atomRank: 1)
!2181 = !DILocation(line: 692, column: 44, scope: !2099)
!2182 = !DILocation(line: 0, scope: !42, inlinedAt: !2183)
!2183 = distinct !DILocation(line: 692, column: 23, scope: !2099)
!2184 = !DILocation(line: 63, column: 12, scope: !42, inlinedAt: !2183)
!2185 = !DILocation(line: 63, column: 14, scope: !42, inlinedAt: !2183)
!2186 = !DILocation(line: 63, column: 30, scope: !42, inlinedAt: !2183)
!2187 = !DILocation(line: 63, column: 46, scope: !42, inlinedAt: !2183, atomGroup: 1, atomRank: 2)
!2188 = !DILocation(line: 692, column: 21, scope: !2099, atomGroup: 25, atomRank: 1)
!2189 = !DILocation(line: 693, column: 9, scope: !2190)
!2190 = distinct !DILexicalBlock(scope: !2099, file: !2, line: 693, column: 9)
!2191 = !DILocation(line: 693, column: 9, scope: !2190, atomGroup: 26, atomRank: 2)
!2192 = !DILocation(line: 0, scope: !2190)
!2193 = !DILocation(line: 693, column: 9, scope: !2190, atomGroup: 26, atomRank: 1)
!2194 = !DILocation(line: 695, column: 24, scope: !2195, atomGroup: 28, atomRank: 2)
!2195 = distinct !DILexicalBlock(scope: !2190, file: !2, line: 693, column: 35)
!2196 = !DILocation(line: 696, column: 5, scope: !2195)
!2197 = !DILocation(line: 697, column: 44, scope: !2198)
!2198 = distinct !DILexicalBlock(scope: !2190, file: !2, line: 696, column: 12)
!2199 = !DILocation(line: 697, column: 42, scope: !2198)
!2200 = !DILocation(line: 697, column: 58, scope: !2198)
!2201 = !DILocation(line: 697, column: 22, scope: !2198, atomGroup: 29, atomRank: 2)
!2202 = !DILocation(line: 698, column: 26, scope: !2198)
!2203 = !DILocation(line: 698, column: 44, scope: !2198)
!2204 = !DILocation(line: 698, column: 42, scope: !2198)
!2205 = !DILocation(line: 698, column: 58, scope: !2198)
!2206 = !DILocation(line: 698, column: 22, scope: !2198, atomGroup: 30, atomRank: 2)
!2207 = !DILocation(line: 700, column: 35, scope: !2099)
!2208 = !DILocation(line: 700, column: 65, scope: !2099)
!2209 = !DILocation(line: 700, column: 50, scope: !2099)
!2210 = !DILocation(line: 700, column: 11, scope: !2099, atomGroup: 31, atomRank: 2)
!2211 = !DILocation(line: 701, column: 13, scope: !2117, atomGroup: 32, atomRank: 2)
!2212 = !DILocation(line: 701, column: 13, scope: !2117, atomGroup: 32, atomRank: 1)
!2213 = !DILocation(line: 702, column: 33, scope: !2116, atomGroup: 33, atomRank: 2)
!2214 = !DILocation(line: 0, scope: !2116)
!2215 = !DILocation(line: 704, column: 22, scope: !2116)
!2216 = !DILocation(line: 704, column: 22, scope: !2116, atomGroup: 34, atomRank: 2)
!2217 = !DILocation(line: 704, column: 22, scope: !2116, atomGroup: 34, atomRank: 1)
!2218 = !DILocation(line: 705, column: 22, scope: !2116)
!2219 = !DILocation(line: 705, column: 22, scope: !2116, atomGroup: 35, atomRank: 2)
!2220 = !DILocation(line: 705, column: 22, scope: !2116, atomGroup: 35, atomRank: 1)
!2221 = !DILocation(line: 706, column: 5, scope: !2116)
!2222 = !DILocation(line: 707, column: 26, scope: !2223)
!2223 = distinct !DILexicalBlock(scope: !2099, file: !2, line: 707, column: 9)
!2224 = !DILocation(line: 707, column: 10, scope: !2223)
!2225 = !DILocation(line: 707, column: 43, scope: !2223, atomGroup: 36, atomRank: 2)
!2226 = !DILocation(line: 707, column: 59, scope: !2223, atomGroup: 36, atomRank: 1)
!2227 = !DILocation(line: 707, column: 78, scope: !2223)
!2228 = !DILocation(line: 707, column: 62, scope: !2223)
!2229 = !DILocation(line: 707, column: 95, scope: !2223, atomGroup: 37, atomRank: 2)
!2230 = !DILocation(line: 707, column: 112, scope: !2223, atomGroup: 37, atomRank: 1)
!2231 = !DILocation(line: 708, column: 26, scope: !2223)
!2232 = !DILocation(line: 708, column: 10, scope: !2223)
!2233 = !DILocation(line: 708, column: 47, scope: !2223, atomGroup: 38, atomRank: 2)
!2234 = !DILocation(line: 708, column: 63, scope: !2223, atomGroup: 38, atomRank: 1)
!2235 = !DILocation(line: 708, column: 82, scope: !2223)
!2236 = !DILocation(line: 708, column: 66, scope: !2223)
!2237 = !DILocation(line: 708, column: 103, scope: !2223, atomGroup: 39, atomRank: 2)
!2238 = !DILocation(line: 707, column: 112, scope: !2223, atomGroup: 39, atomRank: 1)
!2239 = !DILocation(line: 709, column: 72, scope: !2240)
!2240 = distinct !DILexicalBlock(scope: !2223, file: !2, line: 708, column: 121)
!2241 = !DILocation(line: 709, column: 43, scope: !2240)
!2242 = !DILocation(line: 709, column: 103, scope: !2240)
!2243 = !DILocation(line: 709, column: 124, scope: !2240)
!2244 = !DILocation(line: 709, column: 91, scope: !2240)
!2245 = !DILocation(line: 709, column: 89, scope: !2240)
!2246 = !DILocation(line: 709, column: 25, scope: !2240, atomGroup: 40, atomRank: 2)
!2247 = !DILocation(line: 710, column: 5, scope: !2240)
!2248 = !DILocation(line: 0, scope: !2223)
!2249 = !DILocation(line: 713, column: 10, scope: !2250)
!2250 = distinct !DILexicalBlock(scope: !2099, file: !2, line: 713, column: 9)
!2251 = !DILocation(line: 713, column: 10, scope: !2250, atomGroup: 42, atomRank: 2)
!2252 = !DILocation(line: 713, column: 9, scope: !2250, atomGroup: 42, atomRank: 1)
!2253 = !DILocation(line: 714, column: 36, scope: !2254)
!2254 = distinct !DILexicalBlock(scope: !2250, file: !2, line: 713, column: 36)
!2255 = !DILocation(line: 714, column: 31, scope: !2254)
!2256 = !DILocation(line: 714, column: 47, scope: !2254)
!2257 = !DILocation(line: 714, column: 57, scope: !2254)
!2258 = !DILocation(line: 714, column: 70, scope: !2254)
!2259 = !DILocation(line: 0, scope: !226, inlinedAt: !2260)
!2260 = distinct !DILocation(line: 714, column: 9, scope: !2254)
!2261 = !DILocation(line: 108, column: 8, scope: !226, inlinedAt: !2260)
!2262 = !DILocation(line: 108, column: 28, scope: !226, inlinedAt: !2260)
!2263 = !DILocation(line: 108, column: 28, scope: !226, inlinedAt: !2260, atomGroup: 1, atomRank: 1)
!2264 = !DILocation(line: 109, column: 5, scope: !226, inlinedAt: !2260, atomGroup: 370, atomRank: 1)
!2265 = !DILocation(line: 110, column: 21, scope: !237, inlinedAt: !2260, atomGroup: 5, atomRank: 2)
!2266 = !DILocation(line: 0, scope: !237, inlinedAt: !2260)
!2267 = !DILocation(line: 112, column: 35, scope: !237, inlinedAt: !2260)
!2268 = !DILocation(line: 112, column: 43, scope: !237, inlinedAt: !2260)
!2269 = !DILocation(line: 0, scope: !205, inlinedAt: !2270)
!2270 = distinct !DILocation(line: 112, column: 9, scope: !237, inlinedAt: !2260)
!2271 = !DILocation(line: 95, column: 9, scope: !214, inlinedAt: !2270, atomGroup: 1, atomRank: 2)
!2272 = !DILocation(line: 95, column: 9, scope: !214, inlinedAt: !2270, atomGroup: 1, atomRank: 1)
!2273 = !DILocation(line: 96, column: 13, scope: !217, inlinedAt: !2270)
!2274 = !DILocation(line: 96, column: 20, scope: !217, inlinedAt: !2270, atomGroup: 2, atomRank: 2)
!2275 = !DILocation(line: 96, column: 20, scope: !217, inlinedAt: !2270, atomGroup: 2, atomRank: 1)
!2276 = !DILocation(line: 113, column: 50, scope: !237, inlinedAt: !2260)
!2277 = !DILocation(line: 0, scope: !205, inlinedAt: !2278)
!2278 = distinct !DILocation(line: 113, column: 9, scope: !237, inlinedAt: !2260)
!2279 = !DILocation(line: 95, column: 9, scope: !214, inlinedAt: !2278, atomGroup: 367, atomRank: 1)
!2280 = !DILocation(line: 97, column: 21, scope: !222, inlinedAt: !2270, atomGroup: 3, atomRank: 2)
!2281 = !DILocation(line: 0, scope: !214, inlinedAt: !2270)
!2282 = !DILocation(line: 95, column: 9, scope: !214, inlinedAt: !2278, atomGroup: 368, atomRank: 1)
!2283 = !DILocation(line: 96, column: 13, scope: !217, inlinedAt: !2278)
!2284 = !DILocation(line: 96, column: 20, scope: !217, inlinedAt: !2278, atomGroup: 2, atomRank: 2)
!2285 = !DILocation(line: 96, column: 20, scope: !217, inlinedAt: !2278, atomGroup: 2, atomRank: 1)
!2286 = !DILocation(line: 97, column: 21, scope: !222, inlinedAt: !2278, atomGroup: 3, atomRank: 2)
!2287 = !DILocation(line: 98, column: 9, scope: !222, inlinedAt: !2278)
!2288 = !DILocation(line: 0, scope: !214, inlinedAt: !2278)
!2289 = !DILocation(line: 102, column: 1, scope: !205, inlinedAt: !2278, atomGroup: 5, atomRank: 1)
!2290 = !DILocation(line: 114, column: 53, scope: !237, inlinedAt: !2260)
!2291 = !DILocation(line: 0, scope: !205, inlinedAt: !2292)
!2292 = distinct !DILocation(line: 114, column: 9, scope: !237, inlinedAt: !2260)
!2293 = !DILocation(line: 95, column: 9, scope: !214, inlinedAt: !2292, atomGroup: 1, atomRank: 2)
!2294 = !DILocation(line: 95, column: 9, scope: !214, inlinedAt: !2292, atomGroup: 1, atomRank: 1)
!2295 = !DILocation(line: 96, column: 13, scope: !217, inlinedAt: !2292)
!2296 = !DILocation(line: 96, column: 20, scope: !217, inlinedAt: !2292, atomGroup: 2, atomRank: 2)
!2297 = !DILocation(line: 96, column: 20, scope: !217, inlinedAt: !2292, atomGroup: 2, atomRank: 1)
!2298 = !DILocation(line: 97, column: 21, scope: !222, inlinedAt: !2292, atomGroup: 3, atomRank: 2)
!2299 = !DILocation(line: 98, column: 9, scope: !222, inlinedAt: !2292)
!2300 = !DILocation(line: 0, scope: !214, inlinedAt: !2292)
!2301 = !DILocation(line: 102, column: 1, scope: !205, inlinedAt: !2292, atomGroup: 5, atomRank: 1)
!2302 = !DILocation(line: 115, column: 54, scope: !237, inlinedAt: !2260)
!2303 = !DILocation(line: 0, scope: !205, inlinedAt: !2304)
!2304 = distinct !DILocation(line: 115, column: 9, scope: !237, inlinedAt: !2260)
!2305 = !DILocation(line: 95, column: 9, scope: !214, inlinedAt: !2304, atomGroup: 1, atomRank: 2)
!2306 = !DILocation(line: 95, column: 9, scope: !214, inlinedAt: !2304, atomGroup: 1, atomRank: 1)
!2307 = !DILocation(line: 96, column: 13, scope: !217, inlinedAt: !2304)
!2308 = !DILocation(line: 96, column: 20, scope: !217, inlinedAt: !2304, atomGroup: 2, atomRank: 2)
!2309 = !DILocation(line: 96, column: 20, scope: !217, inlinedAt: !2304, atomGroup: 2, atomRank: 1)
!2310 = !DILocation(line: 97, column: 21, scope: !222, inlinedAt: !2304, atomGroup: 3, atomRank: 2)
!2311 = !DILocation(line: 98, column: 9, scope: !222, inlinedAt: !2304)
!2312 = !DILocation(line: 0, scope: !214, inlinedAt: !2304)
!2313 = !DILocation(line: 102, column: 1, scope: !205, inlinedAt: !2304, atomGroup: 5, atomRank: 1)
!2314 = !DILocation(line: 109, column: 26, scope: !238, inlinedAt: !2260, atomGroup: 6, atomRank: 2)
!2315 = !DILocation(line: 109, column: 19, scope: !238, inlinedAt: !2260, atomGroup: 3, atomRank: 1)
!2316 = !DILocation(line: 109, column: 5, scope: !226, inlinedAt: !2260, atomGroup: 4, atomRank: 1)
!2317 = distinct !{!2317, !2318, !2319}
!2318 = !DILocation(line: 109, column: 5, scope: !226, inlinedAt: !2260)
!2319 = !DILocation(line: 116, column: 5, scope: !226, inlinedAt: !2260)
!2320 = !DILocation(line: 715, column: 36, scope: !2254)
!2321 = !DILocation(line: 715, column: 31, scope: !2254)
!2322 = !DILocation(line: 715, column: 50, scope: !2254)
!2323 = !DILocation(line: 715, column: 63, scope: !2254)
!2324 = !DILocation(line: 715, column: 79, scope: !2254)
!2325 = !DILocation(line: 0, scope: !226, inlinedAt: !2326)
!2326 = distinct !DILocation(line: 715, column: 9, scope: !2254)
!2327 = !DILocation(line: 108, column: 8, scope: !226, inlinedAt: !2326)
!2328 = !DILocation(line: 108, column: 28, scope: !226, inlinedAt: !2326)
!2329 = !DILocation(line: 108, column: 28, scope: !226, inlinedAt: !2326, atomGroup: 1, atomRank: 1)
!2330 = !DILocation(line: 109, column: 5, scope: !226, inlinedAt: !2326, atomGroup: 370, atomRank: 1)
!2331 = !DILocation(line: 110, column: 21, scope: !237, inlinedAt: !2326, atomGroup: 5, atomRank: 2)
!2332 = !DILocation(line: 0, scope: !237, inlinedAt: !2326)
!2333 = !DILocation(line: 112, column: 35, scope: !237, inlinedAt: !2326)
!2334 = !DILocation(line: 112, column: 43, scope: !237, inlinedAt: !2326)
!2335 = !DILocation(line: 0, scope: !205, inlinedAt: !2336)
!2336 = distinct !DILocation(line: 112, column: 9, scope: !237, inlinedAt: !2326)
!2337 = !DILocation(line: 95, column: 9, scope: !214, inlinedAt: !2336, atomGroup: 1, atomRank: 2)
!2338 = !DILocation(line: 95, column: 9, scope: !214, inlinedAt: !2336, atomGroup: 1, atomRank: 1)
!2339 = !DILocation(line: 96, column: 13, scope: !217, inlinedAt: !2336)
!2340 = !DILocation(line: 96, column: 20, scope: !217, inlinedAt: !2336, atomGroup: 2, atomRank: 2)
!2341 = !DILocation(line: 96, column: 20, scope: !217, inlinedAt: !2336, atomGroup: 2, atomRank: 1)
!2342 = !DILocation(line: 113, column: 50, scope: !237, inlinedAt: !2326)
!2343 = !DILocation(line: 0, scope: !205, inlinedAt: !2344)
!2344 = distinct !DILocation(line: 113, column: 9, scope: !237, inlinedAt: !2326)
!2345 = !DILocation(line: 95, column: 9, scope: !214, inlinedAt: !2344, atomGroup: 367, atomRank: 1)
!2346 = !DILocation(line: 97, column: 21, scope: !222, inlinedAt: !2336, atomGroup: 3, atomRank: 2)
!2347 = !DILocation(line: 0, scope: !214, inlinedAt: !2336)
!2348 = !DILocation(line: 95, column: 9, scope: !214, inlinedAt: !2344, atomGroup: 368, atomRank: 1)
!2349 = !DILocation(line: 96, column: 13, scope: !217, inlinedAt: !2344)
!2350 = !DILocation(line: 96, column: 20, scope: !217, inlinedAt: !2344, atomGroup: 2, atomRank: 2)
!2351 = !DILocation(line: 96, column: 20, scope: !217, inlinedAt: !2344, atomGroup: 2, atomRank: 1)
!2352 = !DILocation(line: 97, column: 21, scope: !222, inlinedAt: !2344, atomGroup: 3, atomRank: 2)
!2353 = !DILocation(line: 98, column: 9, scope: !222, inlinedAt: !2344)
!2354 = !DILocation(line: 0, scope: !214, inlinedAt: !2344)
!2355 = !DILocation(line: 102, column: 1, scope: !205, inlinedAt: !2344, atomGroup: 5, atomRank: 1)
!2356 = !DILocation(line: 114, column: 53, scope: !237, inlinedAt: !2326)
!2357 = !DILocation(line: 0, scope: !205, inlinedAt: !2358)
!2358 = distinct !DILocation(line: 114, column: 9, scope: !237, inlinedAt: !2326)
!2359 = !DILocation(line: 95, column: 9, scope: !214, inlinedAt: !2358, atomGroup: 1, atomRank: 2)
!2360 = !DILocation(line: 95, column: 9, scope: !214, inlinedAt: !2358, atomGroup: 1, atomRank: 1)
!2361 = !DILocation(line: 96, column: 13, scope: !217, inlinedAt: !2358)
!2362 = !DILocation(line: 96, column: 20, scope: !217, inlinedAt: !2358, atomGroup: 2, atomRank: 2)
!2363 = !DILocation(line: 96, column: 20, scope: !217, inlinedAt: !2358, atomGroup: 2, atomRank: 1)
!2364 = !DILocation(line: 97, column: 21, scope: !222, inlinedAt: !2358, atomGroup: 3, atomRank: 2)
!2365 = !DILocation(line: 98, column: 9, scope: !222, inlinedAt: !2358)
!2366 = !DILocation(line: 0, scope: !214, inlinedAt: !2358)
!2367 = !DILocation(line: 102, column: 1, scope: !205, inlinedAt: !2358, atomGroup: 5, atomRank: 1)
!2368 = !DILocation(line: 115, column: 54, scope: !237, inlinedAt: !2326)
!2369 = !DILocation(line: 0, scope: !205, inlinedAt: !2370)
!2370 = distinct !DILocation(line: 115, column: 9, scope: !237, inlinedAt: !2326)
!2371 = !DILocation(line: 95, column: 9, scope: !214, inlinedAt: !2370, atomGroup: 1, atomRank: 2)
!2372 = !DILocation(line: 95, column: 9, scope: !214, inlinedAt: !2370, atomGroup: 1, atomRank: 1)
!2373 = !DILocation(line: 96, column: 13, scope: !217, inlinedAt: !2370)
!2374 = !DILocation(line: 96, column: 20, scope: !217, inlinedAt: !2370, atomGroup: 2, atomRank: 2)
!2375 = !DILocation(line: 96, column: 20, scope: !217, inlinedAt: !2370, atomGroup: 2, atomRank: 1)
!2376 = !DILocation(line: 97, column: 21, scope: !222, inlinedAt: !2370, atomGroup: 3, atomRank: 2)
!2377 = !DILocation(line: 98, column: 9, scope: !222, inlinedAt: !2370)
!2378 = !DILocation(line: 0, scope: !214, inlinedAt: !2370)
!2379 = !DILocation(line: 102, column: 1, scope: !205, inlinedAt: !2370, atomGroup: 5, atomRank: 1)
!2380 = !DILocation(line: 109, column: 26, scope: !238, inlinedAt: !2326, atomGroup: 6, atomRank: 2)
!2381 = !DILocation(line: 109, column: 19, scope: !238, inlinedAt: !2326, atomGroup: 3, atomRank: 1)
!2382 = !DILocation(line: 109, column: 5, scope: !226, inlinedAt: !2326, atomGroup: 4, atomRank: 1)
!2383 = distinct !{!2383, !2384, !2385}
!2384 = !DILocation(line: 109, column: 5, scope: !226, inlinedAt: !2326)
!2385 = !DILocation(line: 116, column: 5, scope: !226, inlinedAt: !2326)
!2386 = !DILocalVariable(name: "chr", arg: 1, scope: !2387, file: !2, line: 854, type: !139)
!2387 = distinct !DISubprogram(name: "BtlInput_ClearFrameBits", scope: !2, file: !2, line: 854, type: !759, scopeLine: 854, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !2388, keyInstructions: true)
!2388 = !{!2386}
!2389 = !DILocation(line: 0, scope: !2387, inlinedAt: !2390)
!2390 = distinct !DILocation(line: 717, column: 5, scope: !2099)
!2391 = !DILocation(line: 855, column: 23, scope: !2387, inlinedAt: !2390)
!2392 = !DILocation(line: 855, column: 5, scope: !2387, inlinedAt: !2390)
!2393 = !DILocation(line: 718, column: 1, scope: !2099)
!2394 = !DILocation(line: 718, column: 1, scope: !2099, atomGroup: 43, atomRank: 1)
!2395 = !DISubprogram(name: "Port_sqrtf", scope: !2, file: !2, line: 31, type: !2396, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2396 = !DISubroutineType(types: !2397)
!2397 = !{!25, !24}
!2398 = !DISubprogram(name: "BtlUtil_WrapAngle", scope: !2, file: !2, line: 46, type: !2399, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2399 = !DISubroutineType(types: !2400)
!2400 = !{!24, !24}
!2401 = !DISubprogram(name: "Port_atan2f", scope: !2, file: !2, line: 32, type: !2402, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2402 = !DISubroutineType(types: !2403)
!2403 = !{!25, !24, !24}
!2404 = !DILocation(line: 0, scope: !2387)
!2405 = !DILocation(line: 855, column: 23, scope: !2387)
!2406 = !DILocation(line: 855, column: 5, scope: !2387)
!2407 = !DILocation(line: 856, column: 1, scope: !2387, atomGroup: 1, atomRank: 1)
!2408 = distinct !DISubprogram(name: "BtlInput_Stub", scope: !2, file: !2, line: 721, type: !2409, scopeLine: 721, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, keyInstructions: true)
!2409 = !DISubroutineType(types: !2410)
!2410 = !{null}
!2411 = !DILocation(line: 722, column: 1, scope: !2408, atomGroup: 1, atomRank: 1)
!2412 = distinct !DISubprogram(name: "BtlInput_Push", scope: !2, file: !2, line: 725, type: !301, scopeLine: 725, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !2413, keyInstructions: true)
!2413 = !{!2414, !2415, !2416, !2417}
!2414 = !DILocalVariable(name: "chr", arg: 1, scope: !2412, file: !2, line: 725, type: !139)
!2415 = !DILocalVariable(name: "buttons", arg: 2, scope: !2412, file: !2, line: 725, type: !62)
!2416 = !DILocalVariable(name: "commands", arg: 3, scope: !2412, file: !2, line: 725, type: !62)
!2417 = !DILocalVariable(name: "stick", arg: 4, scope: !2412, file: !2, line: 725, type: !303)
!2418 = !DILocation(line: 0, scope: !2412)
!2419 = !DILocation(line: 0, scope: !300, inlinedAt: !2420)
!2420 = distinct !DILocation(line: 726, column: 5, scope: !2412)
!2421 = !DILocation(line: 121, column: 46, scope: !300, inlinedAt: !2420, atomGroup: 1, atomRank: 3)
!2422 = !DILocation(line: 121, column: 40, scope: !300, inlinedAt: !2420, atomGroup: 1, atomRank: 2)
!2423 = !DILocation(line: 123, column: 14, scope: !315, inlinedAt: !2420)
!2424 = !DILocation(line: 123, column: 24, scope: !315, inlinedAt: !2420)
!2425 = !DILocation(line: 123, column: 29, scope: !315, inlinedAt: !2420)
!2426 = !DILocation(line: 123, column: 40, scope: !315, inlinedAt: !2420)
!2427 = !DILocation(line: 123, column: 33, scope: !315, inlinedAt: !2420, atomGroup: 2, atomRank: 2)
!2428 = !DILocation(line: 123, column: 33, scope: !315, inlinedAt: !2420, atomGroup: 2, atomRank: 1)
!2429 = !DILocation(line: 124, column: 13, scope: !322, inlinedAt: !2420)
!2430 = !DILocation(line: 124, column: 9, scope: !322, inlinedAt: !2420)
!2431 = !DILocation(line: 124, column: 40, scope: !322, inlinedAt: !2420, atomGroup: 3, atomRank: 1)
!2432 = !DILocation(line: 125, column: 13, scope: !322, inlinedAt: !2420)
!2433 = !DILocation(line: 125, column: 30, scope: !322, inlinedAt: !2420)
!2434 = !DILocation(line: 125, column: 9, scope: !322, inlinedAt: !2420)
!2435 = !DILocation(line: 125, column: 41, scope: !322, inlinedAt: !2420, atomGroup: 4, atomRank: 1)
!2436 = !DILocation(line: 126, column: 43, scope: !322, inlinedAt: !2420, atomGroup: 5, atomRank: 2)
!2437 = !DILocation(line: 126, column: 13, scope: !322, inlinedAt: !2420)
!2438 = !DILocation(line: 126, column: 27, scope: !322, inlinedAt: !2420)
!2439 = !DILocation(line: 126, column: 9, scope: !322, inlinedAt: !2420)
!2440 = !DILocation(line: 126, column: 41, scope: !322, inlinedAt: !2420, atomGroup: 5, atomRank: 1)
!2441 = !DILocation(line: 127, column: 43, scope: !322, inlinedAt: !2420)
!2442 = !DILocation(line: 127, column: 43, scope: !322, inlinedAt: !2420, atomGroup: 6, atomRank: 2)
!2443 = !DILocation(line: 127, column: 27, scope: !322, inlinedAt: !2420)
!2444 = !DILocation(line: 127, column: 9, scope: !322, inlinedAt: !2420)
!2445 = !DILocation(line: 127, column: 41, scope: !322, inlinedAt: !2420, atomGroup: 6, atomRank: 1)
!2446 = !DILocation(line: 128, column: 30, scope: !322, inlinedAt: !2420)
!2447 = !DILocation(line: 128, column: 40, scope: !322, inlinedAt: !2420)
!2448 = !DILocation(line: 128, column: 45, scope: !322, inlinedAt: !2420, atomGroup: 7, atomRank: 2)
!2449 = !DILocation(line: 128, column: 23, scope: !322, inlinedAt: !2420, atomGroup: 7, atomRank: 1)
!2450 = !DILocation(line: 129, column: 5, scope: !322, inlinedAt: !2420)
!2451 = !DILocation(line: 727, column: 1, scope: !2412, atomGroup: 1, atomRank: 1)
!2452 = distinct !DISubprogram(name: "BtlInput_Pop", scope: !2, file: !2, line: 730, type: !346, scopeLine: 730, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !2453, keyInstructions: true)
!2453 = !{!2454, !2455, !2456, !2457, !2458, !2459, !2460}
!2454 = !DILocalVariable(name: "chr", arg: 1, scope: !2452, file: !2, line: 730, type: !139)
!2455 = !DILocalVariable(name: "buttons", arg: 2, scope: !2452, file: !2, line: 730, type: !175)
!2456 = !DILocalVariable(name: "commands", arg: 3, scope: !2452, file: !2, line: 730, type: !175)
!2457 = !DILocalVariable(name: "stick", arg: 4, scope: !2452, file: !2, line: 730, type: !303)
!2458 = !DILocalVariable(name: "s", scope: !2452, file: !2, line: 731, type: !124)
!2459 = !DILocalVariable(name: "b", scope: !2452, file: !2, line: 732, type: !62)
!2460 = !DILocalVariable(name: "c", scope: !2452, file: !2, line: 733, type: !62)
!2461 = !DILocation(line: 0, scope: !345, inlinedAt: !2462)
!2462 = distinct !DILocation(line: 735, column: 5, scope: !2452)
!2463 = !DILocation(line: 0, scope: !2452)
!2464 = !DILocation(line: 134, column: 46, scope: !345, inlinedAt: !2462, atomGroup: 1, atomRank: 3)
!2465 = !DILocation(line: 134, column: 40, scope: !345, inlinedAt: !2462, atomGroup: 1, atomRank: 2)
!2466 = !DILocation(line: 138, column: 13, scope: !360, inlinedAt: !2462)
!2467 = !DILocation(line: 138, column: 30, scope: !360, inlinedAt: !2462)
!2468 = !DILocation(line: 138, column: 23, scope: !360, inlinedAt: !2462, atomGroup: 2, atomRank: 2)
!2469 = !DILocation(line: 138, column: 23, scope: !360, inlinedAt: !2462, atomGroup: 2, atomRank: 1)
!2470 = !DILocation(line: 148, column: 13, scope: !345, inlinedAt: !2462)
!2471 = !DILocation(line: 148, column: 9, scope: !345, inlinedAt: !2462)
!2472 = !DILocation(line: 148, column: 9, scope: !345, inlinedAt: !2462, atomGroup: 10, atomRank: 2)
!2473 = !DILocation(line: 149, column: 13, scope: !345, inlinedAt: !2462)
!2474 = !DILocation(line: 149, column: 9, scope: !345, inlinedAt: !2462)
!2475 = !DILocation(line: 149, column: 9, scope: !345, inlinedAt: !2462, atomGroup: 11, atomRank: 2)
!2476 = !DILocation(line: 150, column: 20, scope: !345, inlinedAt: !2462)
!2477 = !DILocation(line: 150, column: 16, scope: !345, inlinedAt: !2462)
!2478 = !DILocation(line: 150, column: 16, scope: !345, inlinedAt: !2462, atomGroup: 12, atomRank: 2)
!2479 = !DILocation(line: 151, column: 16, scope: !345, inlinedAt: !2462)
!2480 = !DILocation(line: 151, column: 16, scope: !345, inlinedAt: !2462, atomGroup: 13, atomRank: 2)
!2481 = !DILocation(line: 158, column: 34, scope: !345, inlinedAt: !2462)
!2482 = !DILocation(line: 158, column: 39, scope: !345, inlinedAt: !2462, atomGroup: 18, atomRank: 2)
!2483 = !DILocation(line: 158, column: 18, scope: !345, inlinedAt: !2462, atomGroup: 18, atomRank: 1)
!2484 = !DILocation(line: 159, column: 1, scope: !345, inlinedAt: !2462)
!2485 = !DILocation(line: 736, column: 17, scope: !2486, atomGroup: 1, atomRank: 2)
!2486 = distinct !DILexicalBlock(scope: !2452, file: !2, line: 736, column: 9)
!2487 = !DILocation(line: 736, column: 17, scope: !2486, atomGroup: 1, atomRank: 1)
!2488 = !DILocation(line: 737, column: 18, scope: !2489, atomGroup: 2, atomRank: 1)
!2489 = distinct !DILexicalBlock(scope: !2486, file: !2, line: 736, column: 23)
!2490 = !DILocation(line: 738, column: 5, scope: !2489)
!2491 = !DILocation(line: 739, column: 18, scope: !2492, atomGroup: 3, atomRank: 2)
!2492 = distinct !DILexicalBlock(scope: !2452, file: !2, line: 739, column: 9)
!2493 = !DILocation(line: 739, column: 18, scope: !2492, atomGroup: 3, atomRank: 1)
!2494 = !DILocation(line: 740, column: 19, scope: !2495, atomGroup: 4, atomRank: 1)
!2495 = distinct !DILexicalBlock(scope: !2492, file: !2, line: 739, column: 24)
!2496 = !DILocation(line: 741, column: 5, scope: !2495)
!2497 = !DILocation(line: 742, column: 15, scope: !2498, atomGroup: 5, atomRank: 2)
!2498 = distinct !DILexicalBlock(scope: !2452, file: !2, line: 742, column: 9)
!2499 = !DILocation(line: 742, column: 15, scope: !2498, atomGroup: 5, atomRank: 1)
!2500 = !DILocation(line: 743, column: 18, scope: !2501, atomGroup: 6, atomRank: 1)
!2501 = distinct !DILexicalBlock(scope: !2498, file: !2, line: 742, column: 21)
!2502 = !DILocation(line: 744, column: 9, scope: !2501)
!2503 = !DILocation(line: 744, column: 18, scope: !2501, atomGroup: 7, atomRank: 1)
!2504 = !DILocation(line: 745, column: 5, scope: !2501)
!2505 = !DILocation(line: 746, column: 1, scope: !2452, atomGroup: 8, atomRank: 1)
!2506 = distinct !DISubprogram(name: "BtlInput_GetQueued", scope: !2, file: !2, line: 749, type: !2507, scopeLine: 749, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !2509, keyInstructions: true)
!2507 = !DISubroutineType(types: !2508)
!2508 = !{!29, !139}
!2509 = !{!2510, !2511}
!2510 = !DILocalVariable(name: "chr", arg: 1, scope: !2506, file: !2, line: 749, type: !139)
!2511 = !DILocalVariable(name: "in", scope: !2506, file: !2, line: 750, type: !310)
!2512 = !DILocation(line: 0, scope: !2506)
!2513 = !DILocation(line: 750, column: 46, scope: !2506, atomGroup: 1, atomRank: 3)
!2514 = !DILocation(line: 750, column: 40, scope: !2506, atomGroup: 1, atomRank: 2)
!2515 = !DILocation(line: 752, column: 17, scope: !2506)
!2516 = !DILocation(line: 752, column: 33, scope: !2506)
!2517 = !DILocation(line: 752, column: 27, scope: !2506)
!2518 = !DILocation(line: 752, column: 42, scope: !2506)
!2519 = !DILocation(line: 752, column: 47, scope: !2506, atomGroup: 3, atomRank: 2)
!2520 = !DILocation(line: 752, column: 5, scope: !2506, atomGroup: 3, atomRank: 1)
!2521 = distinct !DISubprogram(name: "BtlInput_IsPressed", scope: !2, file: !2, line: 756, type: !2522, scopeLine: 756, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !2524, keyInstructions: true)
!2522 = !DISubroutineType(types: !2523)
!2523 = !{!29, !139, !62}
!2524 = !{!2525, !2526}
!2525 = !DILocalVariable(name: "chr", arg: 1, scope: !2521, file: !2, line: 756, type: !139)
!2526 = !DILocalVariable(name: "mask", arg: 2, scope: !2521, file: !2, line: 756, type: !62)
!2527 = !DILocation(line: 0, scope: !2521)
!2528 = !DILocation(line: 757, column: 24, scope: !2521)
!2529 = !DILocation(line: 757, column: 32, scope: !2521)
!2530 = !DILocation(line: 757, column: 40, scope: !2521, atomGroup: 1, atomRank: 3)
!2531 = !DILocation(line: 757, column: 40, scope: !2521, atomGroup: 1, atomRank: 2)
!2532 = !DILocation(line: 757, column: 5, scope: !2521, atomGroup: 1, atomRank: 1)
!2533 = distinct !DISubprogram(name: "BtlInput_IsHeldNotPrev", scope: !2, file: !2, line: 761, type: !2522, scopeLine: 761, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !2534, keyInstructions: true)
!2534 = !{!2535, !2536}
!2535 = !DILocalVariable(name: "chr", arg: 1, scope: !2533, file: !2, line: 761, type: !139)
!2536 = !DILocalVariable(name: "mask", arg: 2, scope: !2533, file: !2, line: 761, type: !62)
!2537 = !DILocation(line: 0, scope: !2533)
!2538 = !DILocation(line: 762, column: 20, scope: !2539)
!2539 = distinct !DILexicalBlock(scope: !2533, file: !2, line: 762, column: 9)
!2540 = !DILocation(line: 762, column: 25, scope: !2539)
!2541 = !DILocation(line: 762, column: 25, scope: !2539, atomGroup: 1, atomRank: 2)
!2542 = !DILocation(line: 762, column: 25, scope: !2539, atomGroup: 1, atomRank: 1)
!2543 = !DILocation(line: 765, column: 24, scope: !2533)
!2544 = !DILocation(line: 765, column: 29, scope: !2533)
!2545 = !DILocation(line: 765, column: 37, scope: !2533, atomGroup: 3, atomRank: 3)
!2546 = !DILocation(line: 765, column: 37, scope: !2533, atomGroup: 3, atomRank: 2)
!2547 = !DILocation(line: 765, column: 5, scope: !2533, atomGroup: 3, atomRank: 1)
!2548 = !DILocation(line: 766, column: 1, scope: !2533, atomGroup: 4, atomRank: 1)
!2549 = distinct !DISubprogram(name: "BtlInput_IsHeld", scope: !2, file: !2, line: 769, type: !2522, scopeLine: 769, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !2550, keyInstructions: true)
!2550 = !{!2551, !2552}
!2551 = !DILocalVariable(name: "chr", arg: 1, scope: !2549, file: !2, line: 769, type: !139)
!2552 = !DILocalVariable(name: "mask", arg: 2, scope: !2549, file: !2, line: 769, type: !62)
!2553 = !DILocation(line: 0, scope: !2549)
!2554 = !DILocation(line: 770, column: 24, scope: !2549)
!2555 = !DILocation(line: 770, column: 29, scope: !2549)
!2556 = !DILocation(line: 770, column: 37, scope: !2549, atomGroup: 1, atomRank: 3)
!2557 = !DILocation(line: 770, column: 37, scope: !2549, atomGroup: 1, atomRank: 2)
!2558 = !DILocation(line: 770, column: 5, scope: !2549, atomGroup: 1, atomRank: 1)
!2559 = distinct !DISubprogram(name: "BtlInput_IsReleased", scope: !2, file: !2, line: 774, type: !2522, scopeLine: 774, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !2560, keyInstructions: true)
!2560 = !{!2561, !2562}
!2561 = !DILocalVariable(name: "chr", arg: 1, scope: !2559, file: !2, line: 774, type: !139)
!2562 = !DILocalVariable(name: "mask", arg: 2, scope: !2559, file: !2, line: 774, type: !62)
!2563 = !DILocation(line: 0, scope: !2559)
!2564 = !DILocation(line: 775, column: 24, scope: !2559)
!2565 = !DILocation(line: 775, column: 33, scope: !2559)
!2566 = !DILocation(line: 775, column: 41, scope: !2559, atomGroup: 1, atomRank: 3)
!2567 = !DILocation(line: 775, column: 41, scope: !2559, atomGroup: 1, atomRank: 2)
!2568 = !DILocation(line: 775, column: 5, scope: !2559, atomGroup: 1, atomRank: 1)
!2569 = distinct !DISubprogram(name: "BtlInput_GetHeldFrames", scope: !2, file: !2, line: 779, type: !498, scopeLine: 779, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !2570, keyInstructions: true)
!2570 = !{!2571, !2572}
!2571 = !DILocalVariable(name: "chr", arg: 1, scope: !2569, file: !2, line: 779, type: !139)
!2572 = !DILocalVariable(name: "bit", arg: 2, scope: !2569, file: !2, line: 779, type: !29)
!2573 = !DILocation(line: 0, scope: !2569)
!2574 = !DILocation(line: 780, column: 23, scope: !2569)
!2575 = !DILocation(line: 780, column: 12, scope: !2569)
!2576 = !DILocation(line: 780, column: 12, scope: !2569, atomGroup: 1, atomRank: 3)
!2577 = !DILocation(line: 780, column: 12, scope: !2569, atomGroup: 1, atomRank: 2)
!2578 = !DILocation(line: 780, column: 5, scope: !2569, atomGroup: 1, atomRank: 1)
!2579 = distinct !DISubprogram(name: "BtlInput_GetNotHeldFrames", scope: !2, file: !2, line: 784, type: !498, scopeLine: 784, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !2580, keyInstructions: true)
!2580 = !{!2581, !2582}
!2581 = !DILocalVariable(name: "chr", arg: 1, scope: !2579, file: !2, line: 784, type: !139)
!2582 = !DILocalVariable(name: "bit", arg: 2, scope: !2579, file: !2, line: 784, type: !29)
!2583 = !DILocation(line: 0, scope: !2579)
!2584 = !DILocation(line: 785, column: 29, scope: !2579)
!2585 = !DILocation(line: 785, column: 12, scope: !2579)
!2586 = !DILocation(line: 785, column: 12, scope: !2579, atomGroup: 1, atomRank: 3)
!2587 = !DILocation(line: 785, column: 12, scope: !2579, atomGroup: 1, atomRank: 2)
!2588 = !DILocation(line: 785, column: 5, scope: !2579, atomGroup: 1, atomRank: 1)
!2589 = distinct !DISubprogram(name: "BtlInput_GetFramesSincePress", scope: !2, file: !2, line: 789, type: !498, scopeLine: 789, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !2590, keyInstructions: true)
!2590 = !{!2591, !2592}
!2591 = !DILocalVariable(name: "chr", arg: 1, scope: !2589, file: !2, line: 789, type: !139)
!2592 = !DILocalVariable(name: "bit", arg: 2, scope: !2589, file: !2, line: 789, type: !29)
!2593 = !DILocation(line: 0, scope: !2589)
!2594 = !DILocation(line: 790, column: 29, scope: !2589)
!2595 = !DILocation(line: 790, column: 12, scope: !2589)
!2596 = !DILocation(line: 790, column: 12, scope: !2589, atomGroup: 1, atomRank: 3)
!2597 = !DILocation(line: 790, column: 12, scope: !2589, atomGroup: 1, atomRank: 2)
!2598 = !DILocation(line: 790, column: 5, scope: !2589, atomGroup: 1, atomRank: 1)
!2599 = distinct !DISubprogram(name: "BtlInput_GetFramesSinceRelease", scope: !2, file: !2, line: 794, type: !498, scopeLine: 794, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !2600, keyInstructions: true)
!2600 = !{!2601, !2602}
!2601 = !DILocalVariable(name: "chr", arg: 1, scope: !2599, file: !2, line: 794, type: !139)
!2602 = !DILocalVariable(name: "bit", arg: 2, scope: !2599, file: !2, line: 794, type: !29)
!2603 = !DILocation(line: 0, scope: !2599)
!2604 = !DILocation(line: 795, column: 29, scope: !2599)
!2605 = !DILocation(line: 795, column: 12, scope: !2599)
!2606 = !DILocation(line: 795, column: 12, scope: !2599, atomGroup: 1, atomRank: 3)
!2607 = !DILocation(line: 795, column: 12, scope: !2599, atomGroup: 1, atomRank: 2)
!2608 = !DILocation(line: 795, column: 5, scope: !2599, atomGroup: 1, atomRank: 1)
!2609 = distinct !DISubprogram(name: "BtlInput_GetPrevFramesSincePress", scope: !2, file: !2, line: 799, type: !498, scopeLine: 799, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !2610, keyInstructions: true)
!2610 = !{!2611, !2612}
!2611 = !DILocalVariable(name: "chr", arg: 1, scope: !2609, file: !2, line: 799, type: !139)
!2612 = !DILocalVariable(name: "bit", arg: 2, scope: !2609, file: !2, line: 799, type: !29)
!2613 = !DILocation(line: 0, scope: !2609)
!2614 = !DILocation(line: 800, column: 29, scope: !2609)
!2615 = !DILocation(line: 800, column: 12, scope: !2609)
!2616 = !DILocation(line: 800, column: 12, scope: !2609, atomGroup: 1, atomRank: 3)
!2617 = !DILocation(line: 800, column: 12, scope: !2609, atomGroup: 1, atomRank: 2)
!2618 = !DILocation(line: 800, column: 5, scope: !2609, atomGroup: 1, atomRank: 1)
!2619 = distinct !DISubprogram(name: "BtlInput_IsCmdPressed", scope: !2, file: !2, line: 804, type: !2522, scopeLine: 804, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !2620, keyInstructions: true)
!2620 = !{!2621, !2622}
!2621 = !DILocalVariable(name: "chr", arg: 1, scope: !2619, file: !2, line: 804, type: !139)
!2622 = !DILocalVariable(name: "mask", arg: 2, scope: !2619, file: !2, line: 804, type: !62)
!2623 = !DILocation(line: 0, scope: !2619)
!2624 = !DILocation(line: 805, column: 24, scope: !2619)
!2625 = !DILocation(line: 805, column: 35, scope: !2619)
!2626 = !DILocation(line: 805, column: 43, scope: !2619, atomGroup: 1, atomRank: 3)
!2627 = !DILocation(line: 805, column: 43, scope: !2619, atomGroup: 1, atomRank: 2)
!2628 = !DILocation(line: 805, column: 5, scope: !2619, atomGroup: 1, atomRank: 1)
!2629 = distinct !DISubprogram(name: "BtlInput_IsCmdHeld", scope: !2, file: !2, line: 809, type: !2522, scopeLine: 809, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !2630, keyInstructions: true)
!2630 = !{!2631, !2632}
!2631 = !DILocalVariable(name: "chr", arg: 1, scope: !2629, file: !2, line: 809, type: !139)
!2632 = !DILocalVariable(name: "mask", arg: 2, scope: !2629, file: !2, line: 809, type: !62)
!2633 = !DILocation(line: 0, scope: !2629)
!2634 = !DILocation(line: 810, column: 24, scope: !2629)
!2635 = !DILocation(line: 810, column: 32, scope: !2629)
!2636 = !DILocation(line: 810, column: 40, scope: !2629, atomGroup: 1, atomRank: 3)
!2637 = !DILocation(line: 810, column: 40, scope: !2629, atomGroup: 1, atomRank: 2)
!2638 = !DILocation(line: 810, column: 5, scope: !2629, atomGroup: 1, atomRank: 1)
!2639 = distinct !DISubprogram(name: "BtlInput_IsCmdReleased", scope: !2, file: !2, line: 814, type: !2522, scopeLine: 814, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !2640, keyInstructions: true)
!2640 = !{!2641, !2642}
!2641 = !DILocalVariable(name: "chr", arg: 1, scope: !2639, file: !2, line: 814, type: !139)
!2642 = !DILocalVariable(name: "mask", arg: 2, scope: !2639, file: !2, line: 814, type: !62)
!2643 = !DILocation(line: 0, scope: !2639)
!2644 = !DILocation(line: 815, column: 24, scope: !2639)
!2645 = !DILocation(line: 815, column: 36, scope: !2639)
!2646 = !DILocation(line: 815, column: 44, scope: !2639, atomGroup: 1, atomRank: 3)
!2647 = !DILocation(line: 815, column: 44, scope: !2639, atomGroup: 1, atomRank: 2)
!2648 = !DILocation(line: 815, column: 5, scope: !2639, atomGroup: 1, atomRank: 1)
!2649 = distinct !DISubprogram(name: "BtlInput_GetCmdHeldFrames", scope: !2, file: !2, line: 819, type: !498, scopeLine: 819, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !2650, keyInstructions: true)
!2650 = !{!2651, !2652}
!2651 = !DILocalVariable(name: "chr", arg: 1, scope: !2649, file: !2, line: 819, type: !139)
!2652 = !DILocalVariable(name: "bit", arg: 2, scope: !2649, file: !2, line: 819, type: !29)
!2653 = !DILocation(line: 0, scope: !2649)
!2654 = !DILocation(line: 820, column: 23, scope: !2649)
!2655 = !DILocation(line: 820, column: 12, scope: !2649)
!2656 = !DILocation(line: 820, column: 12, scope: !2649, atomGroup: 1, atomRank: 3)
!2657 = !DILocation(line: 820, column: 12, scope: !2649, atomGroup: 1, atomRank: 2)
!2658 = !DILocation(line: 820, column: 5, scope: !2649, atomGroup: 1, atomRank: 1)
!2659 = distinct !DISubprogram(name: "BtlInput_GetCmdNotHeldFrames", scope: !2, file: !2, line: 824, type: !498, scopeLine: 824, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !2660, keyInstructions: true)
!2660 = !{!2661, !2662}
!2661 = !DILocalVariable(name: "chr", arg: 1, scope: !2659, file: !2, line: 824, type: !139)
!2662 = !DILocalVariable(name: "bit", arg: 2, scope: !2659, file: !2, line: 824, type: !29)
!2663 = !DILocation(line: 0, scope: !2659)
!2664 = !DILocation(line: 825, column: 32, scope: !2659)
!2665 = !DILocation(line: 825, column: 12, scope: !2659)
!2666 = !DILocation(line: 825, column: 12, scope: !2659, atomGroup: 1, atomRank: 3)
!2667 = !DILocation(line: 825, column: 12, scope: !2659, atomGroup: 1, atomRank: 2)
!2668 = !DILocation(line: 825, column: 5, scope: !2659, atomGroup: 1, atomRank: 1)
!2669 = distinct !DISubprogram(name: "BtlInput_GetCmdPrevFramesSincePress", scope: !2, file: !2, line: 829, type: !498, scopeLine: 829, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !2670, keyInstructions: true)
!2670 = !{!2671, !2672}
!2671 = !DILocalVariable(name: "chr", arg: 1, scope: !2669, file: !2, line: 829, type: !139)
!2672 = !DILocalVariable(name: "bit", arg: 2, scope: !2669, file: !2, line: 829, type: !29)
!2673 = !DILocation(line: 0, scope: !2669)
!2674 = !DILocation(line: 830, column: 32, scope: !2669)
!2675 = !DILocation(line: 830, column: 12, scope: !2669)
!2676 = !DILocation(line: 830, column: 12, scope: !2669, atomGroup: 1, atomRank: 3)
!2677 = !DILocation(line: 830, column: 12, scope: !2669, atomGroup: 1, atomRank: 2)
!2678 = !DILocation(line: 830, column: 5, scope: !2669, atomGroup: 1, atomRank: 1)
!2679 = distinct !DISubprogram(name: "BtlInput_SetFrameBit", scope: !2, file: !2, line: 834, type: !2680, scopeLine: 834, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !2682, keyInstructions: true)
!2680 = !DISubroutineType(types: !2681)
!2681 = !{null, !139, !29, !29}
!2682 = !{!2683, !2684, !2685, !2686, !2687}
!2683 = !DILocalVariable(name: "chr", arg: 1, scope: !2679, file: !2, line: 834, type: !139)
!2684 = !DILocalVariable(name: "bit", arg: 2, scope: !2679, file: !2, line: 834, type: !29)
!2685 = !DILocalVariable(name: "set", arg: 3, scope: !2679, file: !2, line: 834, type: !29)
!2686 = !DILocalVariable(name: "byte", scope: !2679, file: !2, line: 835, type: !29)
!2687 = !DILocalVariable(name: "n", scope: !2679, file: !2, line: 836, type: !29)
!2688 = !DILocation(line: 0, scope: !2679)
!2689 = !DILocation(line: 836, column: 17, scope: !2679, atomGroup: 2, atomRank: 2)
!2690 = !DILocation(line: 838, column: 15, scope: !2679, atomGroup: 3, atomRank: 3)
!2691 = !DILocation(line: 838, column: 15, scope: !2679, atomGroup: 3, atomRank: 2)
!2692 = !DILocation(line: 839, column: 47, scope: !2679)
!2693 = !DILocation(line: 839, column: 16, scope: !2679)
!2694 = !DILocation(line: 839, column: 37, scope: !2679)
!2695 = !DILocation(line: 839, column: 30, scope: !2679)
!2696 = !DILocation(line: 839, column: 5, scope: !2679)
!2697 = !DILocation(line: 839, column: 42, scope: !2679)
!2698 = !DILocation(line: 839, column: 42, scope: !2679, atomGroup: 4, atomRank: 2)
!2699 = !DILocation(line: 839, column: 42, scope: !2679, atomGroup: 4, atomRank: 1)
!2700 = !DILocation(line: 840, column: 1, scope: !2679, atomGroup: 5, atomRank: 1)
!2701 = distinct !DISubprogram(name: "BtlInput_TestFrameBit", scope: !2, file: !2, line: 843, type: !2702, scopeLine: 843, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !2704, keyInstructions: true)
!2702 = !DISubroutineType(types: !2703)
!2703 = !{!29, !139, !29, !29}
!2704 = !{!2705, !2706, !2707, !2708, !2709, !2710}
!2705 = !DILocalVariable(name: "chr", arg: 1, scope: !2701, file: !2, line: 843, type: !139)
!2706 = !DILocalVariable(name: "bit", arg: 2, scope: !2701, file: !2, line: 843, type: !29)
!2707 = !DILocalVariable(name: "set", arg: 3, scope: !2701, file: !2, line: 843, type: !29)
!2708 = !DILocalVariable(name: "byte", scope: !2701, file: !2, line: 844, type: !29)
!2709 = !DILocalVariable(name: "n", scope: !2701, file: !2, line: 845, type: !29)
!2710 = !DILocalVariable(name: "mask", scope: !2701, file: !2, line: 846, type: !21)
!2711 = !DILocation(line: 0, scope: !2701)
!2712 = !DILocation(line: 845, column: 17, scope: !2701, atomGroup: 2, atomRank: 2)
!2713 = !DILocation(line: 848, column: 15, scope: !2701, atomGroup: 3, atomRank: 3)
!2714 = !DILocation(line: 848, column: 15, scope: !2701, atomGroup: 3, atomRank: 2)
!2715 = !DILocation(line: 850, column: 24, scope: !2701)
!2716 = !DILocation(line: 850, column: 45, scope: !2701)
!2717 = !DILocation(line: 850, column: 38, scope: !2701)
!2718 = !DILocation(line: 850, column: 13, scope: !2701)
!2719 = !DILocation(line: 850, column: 58, scope: !2701, atomGroup: 6, atomRank: 2)
!2720 = !DILocation(line: 850, column: 5, scope: !2701, atomGroup: 6, atomRank: 1)
!2721 = !DISubprogram(name: "memset", scope: !2, file: !2, line: 30, type: !2722, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2722 = !DISubroutineType(types: !2723)
!2723 = !{!1556, !1556, !29, !62}
!2724 = distinct !DISubprogram(name: "BtlInput_TestAction", scope: !2, file: !2, line: 874, type: !2702, scopeLine: 874, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !2725, keyInstructions: true)
!2725 = !{!2726, !2727, !2728, !2729, !2730}
!2726 = !DILocalVariable(name: "chr", arg: 1, scope: !2724, file: !2, line: 874, type: !139)
!2727 = !DILocalVariable(name: "id", arg: 2, scope: !2724, file: !2, line: 874, type: !29)
!2728 = !DILocalVariable(name: "want", arg: 3, scope: !2724, file: !2, line: 874, type: !29)
!2729 = !DILocalVariable(name: "invert", scope: !2724, file: !2, line: 875, type: !29)
!2730 = !DILocalVariable(name: "result", scope: !2724, file: !2, line: 876, type: !29)
!2731 = !DILocation(line: 0, scope: !2724)
!2732 = !DILocation(line: 0, scope: !2679, inlinedAt: !2733)
!2733 = distinct !DILocation(line: 878, column: 5, scope: !2724)
!2734 = !DILocation(line: 836, column: 17, scope: !2679, inlinedAt: !2733, atomGroup: 2, atomRank: 2)
!2735 = !DILocation(line: 838, column: 15, scope: !2679, inlinedAt: !2733, atomGroup: 3, atomRank: 3)
!2736 = !DILocation(line: 838, column: 15, scope: !2679, inlinedAt: !2733, atomGroup: 3, atomRank: 2)
!2737 = !DILocation(line: 839, column: 47, scope: !2679, inlinedAt: !2733)
!2738 = !DILocation(line: 839, column: 16, scope: !2679, inlinedAt: !2733)
!2739 = !DILocation(line: 839, column: 37, scope: !2679, inlinedAt: !2733)
!2740 = !DILocation(line: 839, column: 30, scope: !2679, inlinedAt: !2733)
!2741 = !DILocation(line: 839, column: 5, scope: !2679, inlinedAt: !2733)
!2742 = !DILocation(line: 839, column: 42, scope: !2679, inlinedAt: !2733)
!2743 = !DILocation(line: 839, column: 42, scope: !2679, inlinedAt: !2733, atomGroup: 4, atomRank: 2)
!2744 = !DILocation(line: 839, column: 42, scope: !2679, inlinedAt: !2733, atomGroup: 4, atomRank: 1)
!2745 = !DILocation(line: 880, column: 5, scope: !2724, atomGroup: 3, atomRank: 1)
!2746 = !DILocation(line: 0, scope: !2549, inlinedAt: !2747)
!2747 = distinct !DILocation(line: 882, column: 14, scope: !2748)
!2748 = distinct !DILexicalBlock(scope: !2749, file: !2, line: 882, column: 13)
!2749 = distinct !DILexicalBlock(scope: !2724, file: !2, line: 880, column: 17)
!2750 = !DILocation(line: 770, column: 24, scope: !2549, inlinedAt: !2747)
!2751 = !DILocation(line: 882, column: 14, scope: !2748, atomGroup: 4, atomRank: 2)
!2752 = !DILocation(line: 882, column: 13, scope: !2748, atomGroup: 4, atomRank: 1)
!2753 = !DILocation(line: 0, scope: !2549, inlinedAt: !2754)
!2754 = distinct !DILocation(line: 883, column: 22, scope: !2755)
!2755 = distinct !DILexicalBlock(scope: !2748, file: !2, line: 882, column: 48)
!2756 = !DILocation(line: 770, column: 29, scope: !2549, inlinedAt: !2754)
!2757 = !DILocation(line: 770, column: 37, scope: !2549, inlinedAt: !2754, atomGroup: 1, atomRank: 3)
!2758 = !DILocation(line: 770, column: 37, scope: !2549, inlinedAt: !2754, atomGroup: 1, atomRank: 2)
!2759 = !DILocation(line: 884, column: 9, scope: !2755)
!2760 = !DILocation(line: 0, scope: !2579, inlinedAt: !2761)
!2761 = distinct !DILocation(line: 887, column: 13, scope: !2762)
!2762 = distinct !DILexicalBlock(scope: !2749, file: !2, line: 887, column: 13)
!2763 = !DILocation(line: 785, column: 12, scope: !2579, inlinedAt: !2761)
!2764 = !DILocation(line: 785, column: 12, scope: !2579, inlinedAt: !2761, atomGroup: 1, atomRank: 3)
!2765 = !DILocation(line: 887, column: 47, scope: !2762, atomGroup: 7, atomRank: 2)
!2766 = !DILocation(line: 887, column: 47, scope: !2762, atomGroup: 7, atomRank: 1)
!2767 = !DILocation(line: 0, scope: !2579, inlinedAt: !2768)
!2768 = distinct !DILocation(line: 890, column: 13, scope: !2769)
!2769 = distinct !DILexicalBlock(scope: !2749, file: !2, line: 890, column: 13)
!2770 = !DILocation(line: 785, column: 12, scope: !2579, inlinedAt: !2768)
!2771 = !DILocation(line: 785, column: 12, scope: !2579, inlinedAt: !2768, atomGroup: 1, atomRank: 3)
!2772 = !DILocation(line: 890, column: 47, scope: !2769, atomGroup: 9, atomRank: 2)
!2773 = !DILocation(line: 890, column: 47, scope: !2769, atomGroup: 9, atomRank: 1)
!2774 = !DILocation(line: 0, scope: !2579, inlinedAt: !2775)
!2775 = distinct !DILocation(line: 893, column: 13, scope: !2776)
!2776 = distinct !DILexicalBlock(scope: !2749, file: !2, line: 893, column: 13)
!2777 = !DILocation(line: 785, column: 12, scope: !2579, inlinedAt: !2775)
!2778 = !DILocation(line: 785, column: 12, scope: !2579, inlinedAt: !2775, atomGroup: 1, atomRank: 3)
!2779 = !DILocation(line: 893, column: 47, scope: !2776, atomGroup: 11, atomRank: 2)
!2780 = !DILocation(line: 893, column: 52, scope: !2776, atomGroup: 11, atomRank: 1)
!2781 = !DILocation(line: 0, scope: !2579, inlinedAt: !2782)
!2782 = distinct !DILocation(line: 893, column: 55, scope: !2776)
!2783 = !DILocation(line: 785, column: 12, scope: !2579, inlinedAt: !2782)
!2784 = !DILocation(line: 785, column: 12, scope: !2579, inlinedAt: !2782, atomGroup: 1, atomRank: 3)
!2785 = !DILocation(line: 893, column: 89, scope: !2776, atomGroup: 12, atomRank: 2)
!2786 = !DILocation(line: 893, column: 52, scope: !2776, atomGroup: 12, atomRank: 1)
!2787 = !DILocation(line: 0, scope: !2549, inlinedAt: !2788)
!2788 = distinct !DILocation(line: 898, column: 14, scope: !2789)
!2789 = distinct !DILexicalBlock(scope: !2749, file: !2, line: 898, column: 13)
!2790 = !DILocation(line: 770, column: 24, scope: !2549, inlinedAt: !2788)
!2791 = !DILocation(line: 898, column: 14, scope: !2789, atomGroup: 15, atomRank: 2)
!2792 = !DILocation(line: 898, column: 13, scope: !2789, atomGroup: 15, atomRank: 1)
!2793 = !DILocation(line: 0, scope: !2629, inlinedAt: !2794)
!2794 = distinct !DILocation(line: 899, column: 22, scope: !2795)
!2795 = distinct !DILexicalBlock(scope: !2789, file: !2, line: 898, column: 48)
!2796 = !DILocation(line: 810, column: 24, scope: !2629, inlinedAt: !2794)
!2797 = !DILocation(line: 810, column: 32, scope: !2629, inlinedAt: !2794)
!2798 = !DILocation(line: 900, column: 9, scope: !2795)
!2799 = !DILocation(line: 0, scope: !2549, inlinedAt: !2800)
!2800 = distinct !DILocation(line: 903, column: 13, scope: !2801)
!2801 = distinct !DILexicalBlock(scope: !2749, file: !2, line: 903, column: 13)
!2802 = !DILocation(line: 770, column: 24, scope: !2549, inlinedAt: !2800)
!2803 = !DILocation(line: 770, column: 29, scope: !2549, inlinedAt: !2800)
!2804 = !DILocation(line: 770, column: 37, scope: !2549, inlinedAt: !2800, atomGroup: 1, atomRank: 3)
!2805 = !DILocation(line: 903, column: 13, scope: !2801, atomGroup: 18, atomRank: 1)
!2806 = !DILocation(line: 904, column: 28, scope: !2807)
!2807 = distinct !DILexicalBlock(scope: !2808, file: !2, line: 904, column: 17)
!2808 = distinct !DILexicalBlock(scope: !2801, file: !2, line: 903, column: 47)
!2809 = !DILocation(line: 904, column: 17, scope: !2807)
!2810 = !DILocation(line: 904, column: 66, scope: !2807, atomGroup: 19, atomRank: 2)
!2811 = !DILocation(line: 904, column: 66, scope: !2807, atomGroup: 19, atomRank: 1)
!2812 = !DILocation(line: 0, scope: !2533, inlinedAt: !2813)
!2813 = distinct !DILocation(line: 905, column: 26, scope: !2814)
!2814 = distinct !DILexicalBlock(scope: !2807, file: !2, line: 904, column: 83)
!2815 = !DILocation(line: 762, column: 20, scope: !2539, inlinedAt: !2813)
!2816 = !DILocation(line: 762, column: 25, scope: !2539, inlinedAt: !2813)
!2817 = !DILocation(line: 762, column: 25, scope: !2539, inlinedAt: !2813, atomGroup: 1, atomRank: 2)
!2818 = !DILocation(line: 762, column: 25, scope: !2539, inlinedAt: !2813, atomGroup: 1, atomRank: 1)
!2819 = !DILocation(line: 765, column: 24, scope: !2533, inlinedAt: !2813)
!2820 = !DILocation(line: 765, column: 29, scope: !2533, inlinedAt: !2813)
!2821 = !DILocation(line: 765, column: 37, scope: !2533, inlinedAt: !2813, atomGroup: 3, atomRank: 3)
!2822 = !DILocation(line: 765, column: 37, scope: !2533, inlinedAt: !2813, atomGroup: 3, atomRank: 2)
!2823 = !DILocation(line: 765, column: 5, scope: !2533, inlinedAt: !2813, atomGroup: 3, atomRank: 1)
!2824 = !DILocation(line: 907, column: 39, scope: !2825)
!2825 = distinct !DILexicalBlock(scope: !2808, file: !2, line: 907, column: 17)
!2826 = !DILocation(line: 907, column: 17, scope: !2825)
!2827 = !DILocation(line: 907, column: 50, scope: !2825, atomGroup: 21, atomRank: 2)
!2828 = !DILocation(line: 907, column: 50, scope: !2825, atomGroup: 21, atomRank: 1)
!2829 = !DILocation(line: 909, column: 13, scope: !2830)
!2830 = distinct !DILexicalBlock(scope: !2825, file: !2, line: 907, column: 67)
!2831 = !DILocation(line: 0, scope: !2549, inlinedAt: !2832)
!2832 = distinct !DILocation(line: 913, column: 13, scope: !2833)
!2833 = distinct !DILexicalBlock(scope: !2749, file: !2, line: 913, column: 13)
!2834 = !DILocation(line: 770, column: 24, scope: !2549, inlinedAt: !2832)
!2835 = !DILocation(line: 770, column: 29, scope: !2549, inlinedAt: !2832)
!2836 = !DILocation(line: 770, column: 37, scope: !2549, inlinedAt: !2832, atomGroup: 1, atomRank: 3)
!2837 = !DILocation(line: 913, column: 13, scope: !2833, atomGroup: 24, atomRank: 1)
!2838 = !DILocation(line: 914, column: 28, scope: !2839)
!2839 = distinct !DILexicalBlock(scope: !2840, file: !2, line: 914, column: 17)
!2840 = distinct !DILexicalBlock(scope: !2833, file: !2, line: 913, column: 47)
!2841 = !DILocation(line: 914, column: 17, scope: !2839)
!2842 = !DILocation(line: 914, column: 66, scope: !2839, atomGroup: 25, atomRank: 2)
!2843 = !DILocation(line: 914, column: 66, scope: !2839, atomGroup: 25, atomRank: 1)
!2844 = !DILocation(line: 0, scope: !2629, inlinedAt: !2845)
!2845 = distinct !DILocation(line: 915, column: 26, scope: !2846)
!2846 = distinct !DILexicalBlock(scope: !2839, file: !2, line: 914, column: 83)
!2847 = !DILocation(line: 810, column: 24, scope: !2629, inlinedAt: !2845)
!2848 = !DILocation(line: 810, column: 32, scope: !2629, inlinedAt: !2845)
!2849 = !DILocation(line: 916, column: 13, scope: !2846)
!2850 = !DILocation(line: 0, scope: !2659, inlinedAt: !2851)
!2851 = distinct !DILocation(line: 920, column: 13, scope: !2852)
!2852 = distinct !DILexicalBlock(scope: !2749, file: !2, line: 920, column: 13)
!2853 = !DILocation(line: 825, column: 32, scope: !2659, inlinedAt: !2851)
!2854 = !DILocation(line: 825, column: 12, scope: !2659, inlinedAt: !2851, atomGroup: 1, atomRank: 3)
!2855 = !DILocation(line: 920, column: 50, scope: !2852, atomGroup: 28, atomRank: 2)
!2856 = !DILocation(line: 770, column: 24, scope: !2549, inlinedAt: !2857)
!2857 = !DILocation(line: 0, scope: !2749)
!2858 = !DILocation(line: 920, column: 50, scope: !2852, atomGroup: 28, atomRank: 1)
!2859 = !DILocation(line: 0, scope: !2549, inlinedAt: !2860)
!2860 = distinct !DILocation(line: 923, column: 13, scope: !2861)
!2861 = distinct !DILexicalBlock(scope: !2749, file: !2, line: 923, column: 13)
!2862 = !DILocation(line: 923, column: 13, scope: !2861, atomGroup: 30, atomRank: 2)
!2863 = !DILocation(line: 923, column: 13, scope: !2861, atomGroup: 30, atomRank: 1)
!2864 = !DILocation(line: 0, scope: !2549, inlinedAt: !2865)
!2865 = distinct !DILocation(line: 928, column: 14, scope: !2866)
!2866 = distinct !DILexicalBlock(scope: !2749, file: !2, line: 928, column: 13)
!2867 = !DILocation(line: 770, column: 24, scope: !2549, inlinedAt: !2865)
!2868 = !DILocation(line: 928, column: 14, scope: !2866, atomGroup: 33, atomRank: 2)
!2869 = !DILocation(line: 928, column: 13, scope: !2866, atomGroup: 33, atomRank: 1)
!2870 = !DILocation(line: 0, scope: !2521, inlinedAt: !2871)
!2871 = distinct !DILocation(line: 929, column: 22, scope: !2872)
!2872 = distinct !DILexicalBlock(scope: !2866, file: !2, line: 928, column: 48)
!2873 = !DILocation(line: 757, column: 24, scope: !2521, inlinedAt: !2871)
!2874 = !DILocation(line: 757, column: 40, scope: !2521, inlinedAt: !2871, atomGroup: 1, atomRank: 2)
!2875 = !DILocation(line: 930, column: 9, scope: !2872)
!2876 = !DILocation(line: 0, scope: !2521, inlinedAt: !2877)
!2877 = distinct !DILocation(line: 933, column: 18, scope: !2749)
!2878 = !DILocation(line: 757, column: 24, scope: !2521, inlinedAt: !2877)
!2879 = !DILocation(line: 757, column: 40, scope: !2521, inlinedAt: !2877, atomGroup: 1, atomRank: 2)
!2880 = !DILocation(line: 934, column: 9, scope: !2749, atomGroup: 37, atomRank: 1)
!2881 = !DILocation(line: 0, scope: !2521, inlinedAt: !2882)
!2882 = distinct !DILocation(line: 936, column: 18, scope: !2749)
!2883 = !DILocation(line: 757, column: 24, scope: !2521, inlinedAt: !2882)
!2884 = !DILocation(line: 757, column: 40, scope: !2521, inlinedAt: !2882, atomGroup: 1, atomRank: 2)
!2885 = !DILocation(line: 937, column: 9, scope: !2749, atomGroup: 39, atomRank: 1)
!2886 = !DILocation(line: 0, scope: !2549, inlinedAt: !2887)
!2887 = distinct !DILocation(line: 939, column: 14, scope: !2888)
!2888 = distinct !DILexicalBlock(scope: !2749, file: !2, line: 939, column: 13)
!2889 = !DILocation(line: 770, column: 24, scope: !2549, inlinedAt: !2887)
!2890 = !DILocation(line: 939, column: 14, scope: !2888, atomGroup: 40, atomRank: 2)
!2891 = !DILocation(line: 939, column: 13, scope: !2888, atomGroup: 40, atomRank: 1)
!2892 = !DILocation(line: 0, scope: !2549, inlinedAt: !2893)
!2893 = distinct !DILocation(line: 940, column: 22, scope: !2894)
!2894 = distinct !DILexicalBlock(scope: !2888, file: !2, line: 939, column: 48)
!2895 = !DILocation(line: 770, column: 37, scope: !2549, inlinedAt: !2893, atomGroup: 1, atomRank: 2)
!2896 = !DILocation(line: 941, column: 9, scope: !2894)
!2897 = !DILocation(line: 0, scope: !2549, inlinedAt: !2898)
!2898 = distinct !DILocation(line: 944, column: 14, scope: !2899)
!2899 = distinct !DILexicalBlock(scope: !2749, file: !2, line: 944, column: 13)
!2900 = !DILocation(line: 770, column: 24, scope: !2549, inlinedAt: !2898)
!2901 = !DILocation(line: 944, column: 14, scope: !2899, atomGroup: 43, atomRank: 2)
!2902 = !DILocation(line: 944, column: 13, scope: !2899, atomGroup: 43, atomRank: 1)
!2903 = !DILocation(line: 0, scope: !2549, inlinedAt: !2904)
!2904 = distinct !DILocation(line: 945, column: 22, scope: !2905)
!2905 = distinct !DILexicalBlock(scope: !2899, file: !2, line: 944, column: 48)
!2906 = !DILocation(line: 770, column: 37, scope: !2549, inlinedAt: !2904, atomGroup: 1, atomRank: 2)
!2907 = !DILocation(line: 946, column: 9, scope: !2905)
!2908 = !DILocation(line: 0, scope: !2549, inlinedAt: !2909)
!2909 = distinct !DILocation(line: 949, column: 14, scope: !2910)
!2910 = distinct !DILexicalBlock(scope: !2749, file: !2, line: 949, column: 13)
!2911 = !DILocation(line: 770, column: 24, scope: !2549, inlinedAt: !2909)
!2912 = !DILocation(line: 949, column: 14, scope: !2910, atomGroup: 46, atomRank: 2)
!2913 = !DILocation(line: 949, column: 13, scope: !2910, atomGroup: 46, atomRank: 1)
!2914 = !DILocation(line: 0, scope: !2521, inlinedAt: !2915)
!2915 = distinct !DILocation(line: 950, column: 22, scope: !2916)
!2916 = distinct !DILexicalBlock(scope: !2910, file: !2, line: 949, column: 48)
!2917 = !DILocation(line: 757, column: 24, scope: !2521, inlinedAt: !2915)
!2918 = !DILocation(line: 757, column: 40, scope: !2521, inlinedAt: !2915, atomGroup: 1, atomRank: 2)
!2919 = !DILocation(line: 951, column: 9, scope: !2916)
!2920 = !DILocation(line: 0, scope: !2549, inlinedAt: !2921)
!2921 = distinct !DILocation(line: 954, column: 19, scope: !2749)
!2922 = !DILocation(line: 770, column: 24, scope: !2549, inlinedAt: !2921)
!2923 = !DILocation(line: 954, column: 19, scope: !2749, atomGroup: 50, atomRank: 2)
!2924 = !DILocation(line: 954, column: 52, scope: !2749, atomGroup: 50, atomRank: 1)
!2925 = !DILocation(line: 0, scope: !2549, inlinedAt: !2926)
!2926 = distinct !DILocation(line: 954, column: 55, scope: !2749)
!2927 = !DILocation(line: 770, column: 37, scope: !2549, inlinedAt: !2926, atomGroup: 1, atomRank: 2)
!2928 = !DILocation(line: 954, column: 52, scope: !2749)
!2929 = !DILocation(line: 0, scope: !2549, inlinedAt: !2930)
!2930 = distinct !DILocation(line: 957, column: 19, scope: !2749)
!2931 = !DILocation(line: 770, column: 24, scope: !2549, inlinedAt: !2930)
!2932 = !DILocation(line: 957, column: 19, scope: !2749, atomGroup: 53, atomRank: 2)
!2933 = !DILocation(line: 957, column: 52, scope: !2749, atomGroup: 53, atomRank: 1)
!2934 = !DILocation(line: 0, scope: !2549, inlinedAt: !2935)
!2935 = distinct !DILocation(line: 957, column: 55, scope: !2749)
!2936 = !DILocation(line: 770, column: 37, scope: !2549, inlinedAt: !2935, atomGroup: 1, atomRank: 2)
!2937 = !DILocation(line: 957, column: 52, scope: !2749)
!2938 = !DILocation(line: 0, scope: !2521, inlinedAt: !2939)
!2939 = distinct !DILocation(line: 960, column: 18, scope: !2749)
!2940 = !DILocation(line: 757, column: 24, scope: !2521, inlinedAt: !2939)
!2941 = !DILocation(line: 757, column: 40, scope: !2521, inlinedAt: !2939, atomGroup: 1, atomRank: 2)
!2942 = !DILocation(line: 961, column: 9, scope: !2749, atomGroup: 56, atomRank: 1)
!2943 = !DILocation(line: 0, scope: !2549, inlinedAt: !2944)
!2944 = distinct !DILocation(line: 963, column: 19, scope: !2749)
!2945 = !DILocation(line: 770, column: 24, scope: !2549, inlinedAt: !2944)
!2946 = !DILocation(line: 770, column: 37, scope: !2549, inlinedAt: !2944, atomGroup: 1, atomRank: 2)
!2947 = !DILocation(line: 963, column: 18, scope: !2749, atomGroup: 57, atomRank: 2)
!2948 = !DILocation(line: 964, column: 9, scope: !2749, atomGroup: 58, atomRank: 1)
!2949 = !DILocation(line: 0, scope: !2521, inlinedAt: !2950)
!2950 = distinct !DILocation(line: 966, column: 18, scope: !2749)
!2951 = !DILocation(line: 757, column: 24, scope: !2521, inlinedAt: !2950)
!2952 = !DILocation(line: 757, column: 40, scope: !2521, inlinedAt: !2950, atomGroup: 1, atomRank: 2)
!2953 = !DILocation(line: 967, column: 9, scope: !2749, atomGroup: 60, atomRank: 1)
!2954 = !DILocation(line: 0, scope: !2549, inlinedAt: !2955)
!2955 = distinct !DILocation(line: 969, column: 19, scope: !2749)
!2956 = !DILocation(line: 770, column: 24, scope: !2549, inlinedAt: !2955)
!2957 = !DILocation(line: 770, column: 37, scope: !2549, inlinedAt: !2955, atomGroup: 1, atomRank: 2)
!2958 = !DILocation(line: 969, column: 18, scope: !2749, atomGroup: 61, atomRank: 2)
!2959 = !DILocation(line: 970, column: 9, scope: !2749, atomGroup: 62, atomRank: 1)
!2960 = !DILocation(line: 0, scope: !2549, inlinedAt: !2961)
!2961 = distinct !DILocation(line: 972, column: 14, scope: !2962)
!2962 = distinct !DILexicalBlock(scope: !2749, file: !2, line: 972, column: 13)
!2963 = !DILocation(line: 770, column: 24, scope: !2549, inlinedAt: !2961)
!2964 = !DILocation(line: 770, column: 29, scope: !2549, inlinedAt: !2961)
!2965 = !DILocation(line: 770, column: 37, scope: !2549, inlinedAt: !2961, atomGroup: 1, atomRank: 3)
!2966 = !DILocation(line: 972, column: 13, scope: !2962, atomGroup: 63, atomRank: 1)
!2967 = !DILocation(line: 0, scope: !2619, inlinedAt: !2968)
!2968 = distinct !DILocation(line: 973, column: 22, scope: !2969)
!2969 = distinct !DILexicalBlock(scope: !2962, file: !2, line: 972, column: 48)
!2970 = !DILocation(line: 805, column: 24, scope: !2619, inlinedAt: !2968)
!2971 = !DILocation(line: 805, column: 43, scope: !2619, inlinedAt: !2968, atomGroup: 1, atomRank: 2)
!2972 = !DILocation(line: 974, column: 9, scope: !2969)
!2973 = !DILocation(line: 0, scope: !2549, inlinedAt: !2974)
!2974 = distinct !DILocation(line: 977, column: 13, scope: !2975)
!2975 = distinct !DILexicalBlock(scope: !2749, file: !2, line: 977, column: 13)
!2976 = !DILocation(line: 770, column: 24, scope: !2549, inlinedAt: !2974)
!2977 = !DILocation(line: 770, column: 29, scope: !2549, inlinedAt: !2974)
!2978 = !DILocation(line: 770, column: 37, scope: !2549, inlinedAt: !2974, atomGroup: 1, atomRank: 3)
!2979 = !DILocation(line: 977, column: 13, scope: !2975, atomGroup: 66, atomRank: 1)
!2980 = !DILocation(line: 0, scope: !2619, inlinedAt: !2981)
!2981 = distinct !DILocation(line: 978, column: 22, scope: !2982)
!2982 = distinct !DILexicalBlock(scope: !2975, file: !2, line: 977, column: 47)
!2983 = !DILocation(line: 805, column: 24, scope: !2619, inlinedAt: !2981)
!2984 = !DILocation(line: 805, column: 43, scope: !2619, inlinedAt: !2981, atomGroup: 1, atomRank: 2)
!2985 = !DILocation(line: 979, column: 9, scope: !2982)
!2986 = !DILocation(line: 0, scope: !2619, inlinedAt: !2987)
!2987 = distinct !DILocation(line: 982, column: 18, scope: !2749)
!2988 = !DILocation(line: 805, column: 24, scope: !2619, inlinedAt: !2987)
!2989 = !DILocation(line: 805, column: 43, scope: !2619, inlinedAt: !2987, atomGroup: 1, atomRank: 2)
!2990 = !DILocation(line: 983, column: 9, scope: !2749, atomGroup: 70, atomRank: 1)
!2991 = !DILocation(line: 0, scope: !2549, inlinedAt: !2992)
!2992 = distinct !DILocation(line: 985, column: 14, scope: !2993)
!2993 = distinct !DILexicalBlock(scope: !2749, file: !2, line: 985, column: 13)
!2994 = !DILocation(line: 770, column: 24, scope: !2549, inlinedAt: !2992)
!2995 = !DILocation(line: 770, column: 29, scope: !2549, inlinedAt: !2992)
!2996 = !DILocation(line: 770, column: 37, scope: !2549, inlinedAt: !2992, atomGroup: 1, atomRank: 3)
!2997 = !DILocation(line: 985, column: 13, scope: !2993, atomGroup: 71, atomRank: 1)
!2998 = !DILocation(line: 0, scope: !2629, inlinedAt: !2999)
!2999 = distinct !DILocation(line: 986, column: 22, scope: !3000)
!3000 = distinct !DILexicalBlock(scope: !2993, file: !2, line: 985, column: 48)
!3001 = !DILocation(line: 810, column: 24, scope: !2629, inlinedAt: !2999)
!3002 = !DILocation(line: 810, column: 40, scope: !2629, inlinedAt: !2999, atomGroup: 1, atomRank: 2)
!3003 = !DILocation(line: 987, column: 9, scope: !3000)
!3004 = !DILocation(line: 0, scope: !2549, inlinedAt: !3005)
!3005 = distinct !DILocation(line: 990, column: 13, scope: !3006)
!3006 = distinct !DILexicalBlock(scope: !2749, file: !2, line: 990, column: 13)
!3007 = !DILocation(line: 770, column: 24, scope: !2549, inlinedAt: !3005)
!3008 = !DILocation(line: 770, column: 29, scope: !2549, inlinedAt: !3005)
!3009 = !DILocation(line: 770, column: 37, scope: !2549, inlinedAt: !3005, atomGroup: 1, atomRank: 3)
!3010 = !DILocation(line: 990, column: 13, scope: !3006, atomGroup: 74, atomRank: 1)
!3011 = !DILocation(line: 0, scope: !2629, inlinedAt: !3012)
!3012 = distinct !DILocation(line: 991, column: 22, scope: !3013)
!3013 = distinct !DILexicalBlock(scope: !3006, file: !2, line: 990, column: 47)
!3014 = !DILocation(line: 810, column: 24, scope: !2629, inlinedAt: !3012)
!3015 = !DILocation(line: 810, column: 40, scope: !2629, inlinedAt: !3012, atomGroup: 1, atomRank: 2)
!3016 = !DILocation(line: 992, column: 9, scope: !3013)
!3017 = !DILocation(line: 0, scope: !2619, inlinedAt: !3018)
!3018 = distinct !DILocation(line: 995, column: 18, scope: !2749)
!3019 = !DILocation(line: 805, column: 24, scope: !2619, inlinedAt: !3018)
!3020 = !DILocation(line: 995, column: 18, scope: !2749, atomGroup: 78, atomRank: 2)
!3021 = !DILocation(line: 995, column: 57, scope: !2749, atomGroup: 78, atomRank: 1)
!3022 = !DILocation(line: 0, scope: !2619, inlinedAt: !3023)
!3023 = distinct !DILocation(line: 995, column: 60, scope: !2749)
!3024 = !DILocation(line: 805, column: 43, scope: !2619, inlinedAt: !3023, atomGroup: 1, atomRank: 2)
!3025 = !DILocation(line: 0, scope: !2619, inlinedAt: !3026)
!3026 = distinct !DILocation(line: 998, column: 18, scope: !2749)
!3027 = !DILocation(line: 805, column: 24, scope: !2619, inlinedAt: !3026)
!3028 = !DILocation(line: 998, column: 18, scope: !2749, atomGroup: 81, atomRank: 2)
!3029 = !DILocation(line: 998, column: 57, scope: !2749, atomGroup: 81, atomRank: 1)
!3030 = !DILocation(line: 0, scope: !2619, inlinedAt: !3031)
!3031 = distinct !DILocation(line: 998, column: 60, scope: !2749)
!3032 = !DILocation(line: 805, column: 43, scope: !2619, inlinedAt: !3031, atomGroup: 1, atomRank: 2)
!3033 = !DILocation(line: 0, scope: !2619, inlinedAt: !3034)
!3034 = distinct !DILocation(line: 1001, column: 18, scope: !2749)
!3035 = !DILocation(line: 805, column: 24, scope: !2619, inlinedAt: !3034)
!3036 = !DILocation(line: 1001, column: 18, scope: !2749, atomGroup: 84, atomRank: 2)
!3037 = !DILocation(line: 1001, column: 57, scope: !2749, atomGroup: 84, atomRank: 1)
!3038 = !DILocation(line: 0, scope: !2619, inlinedAt: !3039)
!3039 = distinct !DILocation(line: 1001, column: 60, scope: !2749)
!3040 = !DILocation(line: 805, column: 43, scope: !2619, inlinedAt: !3039, atomGroup: 1, atomRank: 2)
!3041 = !DILocation(line: 0, scope: !2619, inlinedAt: !3042)
!3042 = distinct !DILocation(line: 1004, column: 18, scope: !2749)
!3043 = !DILocation(line: 805, column: 24, scope: !2619, inlinedAt: !3042)
!3044 = !DILocation(line: 1004, column: 18, scope: !2749, atomGroup: 87, atomRank: 2)
!3045 = !DILocation(line: 1004, column: 57, scope: !2749, atomGroup: 87, atomRank: 1)
!3046 = !DILocation(line: 0, scope: !2619, inlinedAt: !3047)
!3047 = distinct !DILocation(line: 1004, column: 60, scope: !2749)
!3048 = !DILocation(line: 805, column: 43, scope: !2619, inlinedAt: !3047, atomGroup: 1, atomRank: 2)
!3049 = !DILocation(line: 0, scope: !2619, inlinedAt: !3050)
!3050 = distinct !DILocation(line: 1007, column: 18, scope: !2749)
!3051 = !DILocation(line: 805, column: 24, scope: !2619, inlinedAt: !3050)
!3052 = !DILocation(line: 1007, column: 18, scope: !2749, atomGroup: 90, atomRank: 2)
!3053 = !DILocation(line: 1007, column: 57, scope: !2749, atomGroup: 90, atomRank: 1)
!3054 = !DILocation(line: 0, scope: !2549, inlinedAt: !3055)
!3055 = distinct !DILocation(line: 1007, column: 60, scope: !2749)
!3056 = !DILocation(line: 770, column: 24, scope: !2549, inlinedAt: !3055)
!3057 = !DILocation(line: 770, column: 37, scope: !2549, inlinedAt: !3055, atomGroup: 1, atomRank: 2)
!3058 = !DILocation(line: 0, scope: !2619, inlinedAt: !3059)
!3059 = distinct !DILocation(line: 1010, column: 18, scope: !2749)
!3060 = !DILocation(line: 805, column: 24, scope: !2619, inlinedAt: !3059)
!3061 = !DILocation(line: 1010, column: 18, scope: !2749, atomGroup: 93, atomRank: 2)
!3062 = !DILocation(line: 1010, column: 57, scope: !2749, atomGroup: 93, atomRank: 1)
!3063 = !DILocation(line: 0, scope: !2549, inlinedAt: !3064)
!3064 = distinct !DILocation(line: 1010, column: 60, scope: !2749)
!3065 = !DILocation(line: 770, column: 24, scope: !2549, inlinedAt: !3064)
!3066 = !DILocation(line: 770, column: 37, scope: !2549, inlinedAt: !3064, atomGroup: 1, atomRank: 2)
!3067 = !DILocation(line: 0, scope: !2619, inlinedAt: !3068)
!3068 = distinct !DILocation(line: 1013, column: 18, scope: !2749)
!3069 = !DILocation(line: 805, column: 24, scope: !2619, inlinedAt: !3068)
!3070 = !DILocation(line: 1013, column: 18, scope: !2749, atomGroup: 96, atomRank: 2)
!3071 = !DILocation(line: 1013, column: 57, scope: !2749, atomGroup: 96, atomRank: 1)
!3072 = !DILocation(line: 0, scope: !2549, inlinedAt: !3073)
!3073 = distinct !DILocation(line: 1013, column: 60, scope: !2749)
!3074 = !DILocation(line: 770, column: 24, scope: !2549, inlinedAt: !3073)
!3075 = !DILocation(line: 770, column: 37, scope: !2549, inlinedAt: !3073, atomGroup: 1, atomRank: 2)
!3076 = !DILocation(line: 0, scope: !2619, inlinedAt: !3077)
!3077 = distinct !DILocation(line: 1016, column: 18, scope: !2749)
!3078 = !DILocation(line: 805, column: 24, scope: !2619, inlinedAt: !3077)
!3079 = !DILocation(line: 1016, column: 18, scope: !2749, atomGroup: 99, atomRank: 2)
!3080 = !DILocation(line: 1016, column: 57, scope: !2749, atomGroup: 99, atomRank: 1)
!3081 = !DILocation(line: 0, scope: !2549, inlinedAt: !3082)
!3082 = distinct !DILocation(line: 1016, column: 60, scope: !2749)
!3083 = !DILocation(line: 770, column: 24, scope: !2549, inlinedAt: !3082)
!3084 = !DILocation(line: 770, column: 37, scope: !2549, inlinedAt: !3082, atomGroup: 1, atomRank: 2)
!3085 = !DILocation(line: 0, scope: !2549, inlinedAt: !3086)
!3086 = distinct !DILocation(line: 1019, column: 13, scope: !3087)
!3087 = distinct !DILexicalBlock(scope: !2749, file: !2, line: 1019, column: 13)
!3088 = !DILocation(line: 770, column: 24, scope: !2549, inlinedAt: !3086)
!3089 = !DILocation(line: 770, column: 29, scope: !2549, inlinedAt: !3086)
!3090 = !DILocation(line: 770, column: 37, scope: !2549, inlinedAt: !3086, atomGroup: 1, atomRank: 3)
!3091 = !DILocation(line: 0, scope: !2549, inlinedAt: !3092)
!3092 = distinct !DILocation(line: 1020, column: 18, scope: !3093)
!3093 = distinct !DILexicalBlock(scope: !3094, file: !2, line: 1020, column: 17)
!3094 = distinct !DILexicalBlock(scope: !3087, file: !2, line: 1019, column: 47)
!3095 = !DILocation(line: 1019, column: 13, scope: !3087, atomGroup: 101, atomRank: 1)
!3096 = !DILocation(line: 0, scope: !2619, inlinedAt: !3097)
!3097 = distinct !DILocation(line: 1021, column: 26, scope: !3098)
!3098 = distinct !DILexicalBlock(scope: !3093, file: !2, line: 1020, column: 52)
!3099 = !DILocation(line: 805, column: 24, scope: !2619, inlinedAt: !3097)
!3100 = !DILocation(line: 805, column: 43, scope: !2619, inlinedAt: !3097, atomGroup: 1, atomRank: 2)
!3101 = !DILocation(line: 1022, column: 13, scope: !3098)
!3102 = !DILocation(line: 0, scope: !2629, inlinedAt: !3103)
!3103 = distinct !DILocation(line: 1026, column: 19, scope: !2749)
!3104 = !DILocation(line: 810, column: 24, scope: !2629, inlinedAt: !3103)
!3105 = !DILocation(line: 810, column: 40, scope: !2629, inlinedAt: !3103, atomGroup: 1, atomRank: 2)
!3106 = !DILocation(line: 1026, column: 18, scope: !2749, atomGroup: 105, atomRank: 2)
!3107 = !DILocation(line: 1027, column: 9, scope: !2749, atomGroup: 106, atomRank: 1)
!3108 = !DILocation(line: 0, scope: !2629, inlinedAt: !3109)
!3109 = distinct !DILocation(line: 1029, column: 18, scope: !2749)
!3110 = !DILocation(line: 810, column: 24, scope: !2629, inlinedAt: !3109)
!3111 = !DILocation(line: 810, column: 40, scope: !2629, inlinedAt: !3109, atomGroup: 1, atomRank: 2)
!3112 = !DILocation(line: 1030, column: 9, scope: !2749, atomGroup: 108, atomRank: 1)
!3113 = !DILocation(line: 0, scope: !2549, inlinedAt: !3114)
!3114 = distinct !DILocation(line: 1032, column: 18, scope: !2749)
!3115 = !DILocation(line: 770, column: 24, scope: !2549, inlinedAt: !3114)
!3116 = !DILocation(line: 770, column: 37, scope: !2549, inlinedAt: !3114, atomGroup: 1, atomRank: 2)
!3117 = !DILocation(line: 1033, column: 9, scope: !2749, atomGroup: 110, atomRank: 1)
!3118 = !DILocation(line: 0, scope: !2549, inlinedAt: !3119)
!3119 = distinct !DILocation(line: 1035, column: 18, scope: !2749)
!3120 = !DILocation(line: 770, column: 24, scope: !2549, inlinedAt: !3119)
!3121 = !DILocation(line: 770, column: 37, scope: !2549, inlinedAt: !3119, atomGroup: 1, atomRank: 2)
!3122 = !DILocation(line: 1036, column: 9, scope: !2749, atomGroup: 112, atomRank: 1)
!3123 = !DILocation(line: 0, scope: !2549, inlinedAt: !3124)
!3124 = distinct !DILocation(line: 1038, column: 18, scope: !2749)
!3125 = !DILocation(line: 770, column: 24, scope: !2549, inlinedAt: !3124)
!3126 = !DILocation(line: 770, column: 37, scope: !2549, inlinedAt: !3124, atomGroup: 1, atomRank: 2)
!3127 = !DILocation(line: 1039, column: 9, scope: !2749, atomGroup: 114, atomRank: 1)
!3128 = !DILocation(line: 0, scope: !2629, inlinedAt: !3129)
!3129 = distinct !DILocation(line: 1041, column: 18, scope: !2749)
!3130 = !DILocation(line: 810, column: 24, scope: !2629, inlinedAt: !3129)
!3131 = !DILocation(line: 810, column: 40, scope: !2629, inlinedAt: !3129, atomGroup: 1, atomRank: 2)
!3132 = !DILocation(line: 1042, column: 9, scope: !2749, atomGroup: 116, atomRank: 1)
!3133 = !DILocation(line: 0, scope: !2629, inlinedAt: !3134)
!3134 = distinct !DILocation(line: 1044, column: 18, scope: !2749)
!3135 = !DILocation(line: 810, column: 24, scope: !2629, inlinedAt: !3134)
!3136 = !DILocation(line: 1044, column: 18, scope: !2749, atomGroup: 118, atomRank: 2)
!3137 = !DILocation(line: 1044, column: 54, scope: !2749, atomGroup: 118, atomRank: 1)
!3138 = !DILocation(line: 0, scope: !2549, inlinedAt: !3139)
!3139 = distinct !DILocation(line: 1044, column: 58, scope: !2749)
!3140 = !DILocation(line: 770, column: 24, scope: !2549, inlinedAt: !3139)
!3141 = !DILocation(line: 1044, column: 58, scope: !2749, atomGroup: 119, atomRank: 2)
!3142 = !DILocation(line: 1044, column: 91, scope: !2749, atomGroup: 119, atomRank: 1)
!3143 = !DILocation(line: 0, scope: !2549, inlinedAt: !3144)
!3144 = distinct !DILocation(line: 1044, column: 95, scope: !2749)
!3145 = !DILocation(line: 770, column: 37, scope: !2549, inlinedAt: !3144, atomGroup: 1, atomRank: 2)
!3146 = !DILocation(line: 1044, column: 91, scope: !2749, atomGroup: 117, atomRank: 2)
!3147 = !DILocation(line: 0, scope: !2629, inlinedAt: !3148)
!3148 = distinct !DILocation(line: 1047, column: 18, scope: !2749)
!3149 = !DILocation(line: 810, column: 24, scope: !2629, inlinedAt: !3148)
!3150 = !DILocation(line: 1047, column: 18, scope: !2749, atomGroup: 122, atomRank: 2)
!3151 = !DILocation(line: 1047, column: 54, scope: !2749, atomGroup: 122, atomRank: 1)
!3152 = !DILocation(line: 0, scope: !2549, inlinedAt: !3153)
!3153 = distinct !DILocation(line: 1047, column: 57, scope: !2749)
!3154 = !DILocation(line: 770, column: 24, scope: !2549, inlinedAt: !3153)
!3155 = !DILocation(line: 770, column: 37, scope: !2549, inlinedAt: !3153, atomGroup: 1, atomRank: 2)
!3156 = !DILocation(line: 0, scope: !2629, inlinedAt: !3157)
!3157 = distinct !DILocation(line: 1050, column: 18, scope: !2749)
!3158 = !DILocation(line: 810, column: 24, scope: !2629, inlinedAt: !3157)
!3159 = !DILocation(line: 1050, column: 18, scope: !2749, atomGroup: 125, atomRank: 2)
!3160 = !DILocation(line: 1050, column: 54, scope: !2749, atomGroup: 125, atomRank: 1)
!3161 = !DILocation(line: 0, scope: !2549, inlinedAt: !3162)
!3162 = distinct !DILocation(line: 1050, column: 57, scope: !2749)
!3163 = !DILocation(line: 770, column: 24, scope: !2549, inlinedAt: !3162)
!3164 = !DILocation(line: 770, column: 37, scope: !2549, inlinedAt: !3162, atomGroup: 1, atomRank: 2)
!3165 = !DILocation(line: 0, scope: !2521, inlinedAt: !3166)
!3166 = distinct !DILocation(line: 1053, column: 18, scope: !2749)
!3167 = !DILocation(line: 757, column: 24, scope: !2521, inlinedAt: !3166)
!3168 = !DILocation(line: 1053, column: 18, scope: !2749, atomGroup: 128, atomRank: 2)
!3169 = !DILocation(line: 1053, column: 54, scope: !2749, atomGroup: 128, atomRank: 1)
!3170 = !DILocation(line: 0, scope: !2521, inlinedAt: !3171)
!3171 = distinct !DILocation(line: 1053, column: 57, scope: !2749)
!3172 = !DILocation(line: 757, column: 40, scope: !2521, inlinedAt: !3171, atomGroup: 1, atomRank: 2)
!3173 = !DILocation(line: 0, scope: !2549, inlinedAt: !3174)
!3174 = distinct !DILocation(line: 1056, column: 18, scope: !2749)
!3175 = !DILocation(line: 770, column: 24, scope: !2549, inlinedAt: !3174)
!3176 = !DILocation(line: 770, column: 37, scope: !2549, inlinedAt: !3174, atomGroup: 1, atomRank: 2)
!3177 = !DILocation(line: 1057, column: 9, scope: !2749, atomGroup: 131, atomRank: 1)
!3178 = !DILocation(line: 0, scope: !2549, inlinedAt: !3179)
!3179 = distinct !DILocation(line: 1059, column: 18, scope: !2749)
!3180 = !DILocation(line: 770, column: 24, scope: !2549, inlinedAt: !3179)
!3181 = !DILocation(line: 770, column: 37, scope: !2549, inlinedAt: !3179, atomGroup: 1, atomRank: 2)
!3182 = !DILocation(line: 1060, column: 9, scope: !2749, atomGroup: 133, atomRank: 1)
!3183 = !DILocation(line: 0, scope: !2619, inlinedAt: !3184)
!3184 = distinct !DILocation(line: 1062, column: 18, scope: !2749)
!3185 = !DILocation(line: 805, column: 24, scope: !2619, inlinedAt: !3184)
!3186 = !DILocation(line: 805, column: 43, scope: !2619, inlinedAt: !3184, atomGroup: 1, atomRank: 2)
!3187 = !DILocation(line: 1063, column: 9, scope: !2749, atomGroup: 135, atomRank: 1)
!3188 = !DILocation(line: 0, scope: !2619, inlinedAt: !3189)
!3189 = distinct !DILocation(line: 1065, column: 18, scope: !2749)
!3190 = !DILocation(line: 805, column: 24, scope: !2619, inlinedAt: !3189)
!3191 = !DILocation(line: 805, column: 43, scope: !2619, inlinedAt: !3189, atomGroup: 1, atomRank: 2)
!3192 = !DILocation(line: 1066, column: 9, scope: !2749, atomGroup: 137, atomRank: 1)
!3193 = !DILocation(line: 0, scope: !2619, inlinedAt: !3194)
!3194 = distinct !DILocation(line: 1068, column: 18, scope: !2749)
!3195 = !DILocation(line: 805, column: 24, scope: !2619, inlinedAt: !3194)
!3196 = !DILocation(line: 805, column: 43, scope: !2619, inlinedAt: !3194, atomGroup: 1, atomRank: 2)
!3197 = !DILocation(line: 1069, column: 9, scope: !2749, atomGroup: 139, atomRank: 1)
!3198 = !DILocation(line: 0, scope: !2549, inlinedAt: !3199)
!3199 = distinct !DILocation(line: 1071, column: 13, scope: !3200)
!3200 = distinct !DILexicalBlock(scope: !2749, file: !2, line: 1071, column: 13)
!3201 = !DILocation(line: 770, column: 24, scope: !2549, inlinedAt: !3199)
!3202 = !DILocation(line: 1071, column: 13, scope: !3200, atomGroup: 140, atomRank: 2)
!3203 = !DILocation(line: 1071, column: 13, scope: !3200, atomGroup: 140, atomRank: 1)
!3204 = !DILocation(line: 0, scope: !2569, inlinedAt: !3205)
!3205 = distinct !DILocation(line: 1072, column: 17, scope: !3206)
!3206 = distinct !DILexicalBlock(scope: !3207, file: !2, line: 1072, column: 17)
!3207 = distinct !DILexicalBlock(scope: !3200, file: !2, line: 1071, column: 47)
!3208 = !DILocation(line: 780, column: 12, scope: !2569, inlinedAt: !3205)
!3209 = !DILocation(line: 780, column: 12, scope: !2569, inlinedAt: !3205, atomGroup: 1, atomRank: 3)
!3210 = !DILocation(line: 1072, column: 49, scope: !3206, atomGroup: 141, atomRank: 2)
!3211 = !DILocation(line: 1072, column: 54, scope: !3206, atomGroup: 141, atomRank: 1)
!3212 = !DILocation(line: 0, scope: !2569, inlinedAt: !3213)
!3213 = distinct !DILocation(line: 1072, column: 57, scope: !3206)
!3214 = !DILocation(line: 780, column: 12, scope: !2569, inlinedAt: !3213)
!3215 = !DILocation(line: 780, column: 12, scope: !2569, inlinedAt: !3213, atomGroup: 1, atomRank: 3)
!3216 = !DILocation(line: 1072, column: 89, scope: !3206, atomGroup: 142, atomRank: 2)
!3217 = !DILocation(line: 1072, column: 54, scope: !3206, atomGroup: 142, atomRank: 1)
!3218 = !DILocation(line: 0, scope: !2619, inlinedAt: !3219)
!3219 = distinct !DILocation(line: 1078, column: 13, scope: !3220)
!3220 = distinct !DILexicalBlock(scope: !2749, file: !2, line: 1078, column: 13)
!3221 = !DILocation(line: 805, column: 24, scope: !2619, inlinedAt: !3219)
!3222 = !DILocation(line: 1078, column: 13, scope: !3220, atomGroup: 145, atomRank: 2)
!3223 = !DILocation(line: 1078, column: 13, scope: !3220, atomGroup: 145, atomRank: 1)
!3224 = !DILocation(line: 0, scope: !2669, inlinedAt: !3225)
!3225 = distinct !DILocation(line: 1079, column: 17, scope: !3226)
!3226 = distinct !DILexicalBlock(scope: !3227, file: !2, line: 1079, column: 17)
!3227 = distinct !DILexicalBlock(scope: !3220, file: !2, line: 1078, column: 53)
!3228 = !DILocation(line: 830, column: 12, scope: !2669, inlinedAt: !3225)
!3229 = !DILocation(line: 830, column: 12, scope: !2669, inlinedAt: !3225, atomGroup: 1, atomRank: 3)
!3230 = !DILocation(line: 1079, column: 62, scope: !3226, atomGroup: 146, atomRank: 2)
!3231 = !DILocation(line: 1079, column: 62, scope: !3226, atomGroup: 146, atomRank: 1)
!3232 = !DILocation(line: 0, scope: !2549, inlinedAt: !3233)
!3233 = distinct !DILocation(line: 1085, column: 13, scope: !3234)
!3234 = distinct !DILexicalBlock(scope: !2749, file: !2, line: 1085, column: 13)
!3235 = !DILocation(line: 770, column: 24, scope: !2549, inlinedAt: !3233)
!3236 = !DILocation(line: 1085, column: 13, scope: !3234, atomGroup: 149, atomRank: 2)
!3237 = !DILocation(line: 1085, column: 13, scope: !3234, atomGroup: 149, atomRank: 1)
!3238 = !DILocation(line: 0, scope: !2521, inlinedAt: !3239)
!3239 = distinct !DILocation(line: 1086, column: 22, scope: !3240)
!3240 = distinct !DILexicalBlock(scope: !3234, file: !2, line: 1085, column: 47)
!3241 = !DILocation(line: 757, column: 24, scope: !2521, inlinedAt: !3239)
!3242 = !DILocation(line: 757, column: 40, scope: !2521, inlinedAt: !3239, atomGroup: 1, atomRank: 2)
!3243 = !DILocation(line: 1087, column: 9, scope: !3240)
!3244 = !DILocation(line: 0, scope: !2549, inlinedAt: !3245)
!3245 = distinct !DILocation(line: 1090, column: 13, scope: !3246)
!3246 = distinct !DILexicalBlock(scope: !2749, file: !2, line: 1090, column: 13)
!3247 = !DILocation(line: 770, column: 24, scope: !2549, inlinedAt: !3245)
!3248 = !DILocation(line: 1090, column: 13, scope: !3246, atomGroup: 152, atomRank: 2)
!3249 = !DILocation(line: 1090, column: 13, scope: !3246, atomGroup: 152, atomRank: 1)
!3250 = !DILocation(line: 0, scope: !2521, inlinedAt: !3251)
!3251 = distinct !DILocation(line: 1091, column: 22, scope: !3252)
!3252 = distinct !DILexicalBlock(scope: !3246, file: !2, line: 1090, column: 47)
!3253 = !DILocation(line: 757, column: 24, scope: !2521, inlinedAt: !3251)
!3254 = !DILocation(line: 757, column: 40, scope: !2521, inlinedAt: !3251, atomGroup: 1, atomRank: 2)
!3255 = !DILocation(line: 1092, column: 9, scope: !3252)
!3256 = !DILocation(line: 0, scope: !2629, inlinedAt: !3257)
!3257 = distinct !DILocation(line: 1095, column: 18, scope: !2749)
!3258 = !DILocation(line: 810, column: 24, scope: !2629, inlinedAt: !3257)
!3259 = !DILocation(line: 810, column: 40, scope: !2629, inlinedAt: !3257, atomGroup: 1, atomRank: 2)
!3260 = !DILocation(line: 1096, column: 9, scope: !2749, atomGroup: 156, atomRank: 1)
!3261 = !DILocation(line: 0, scope: !2619, inlinedAt: !3262)
!3262 = distinct !DILocation(line: 1098, column: 18, scope: !2749)
!3263 = !DILocation(line: 805, column: 24, scope: !2619, inlinedAt: !3262)
!3264 = !DILocation(line: 1098, column: 18, scope: !2749, atomGroup: 158, atomRank: 2)
!3265 = !DILocation(line: 1098, column: 57, scope: !2749, atomGroup: 158, atomRank: 1)
!3266 = !DILocation(line: 0, scope: !2629, inlinedAt: !3267)
!3267 = distinct !DILocation(line: 1098, column: 60, scope: !2749)
!3268 = !DILocation(line: 810, column: 24, scope: !2629, inlinedAt: !3267)
!3269 = !DILocation(line: 810, column: 40, scope: !2629, inlinedAt: !3267, atomGroup: 1, atomRank: 2)
!3270 = !DILocation(line: 0, scope: !2619, inlinedAt: !3271)
!3271 = distinct !DILocation(line: 1101, column: 18, scope: !2749)
!3272 = !DILocation(line: 805, column: 24, scope: !2619, inlinedAt: !3271)
!3273 = !DILocation(line: 1101, column: 18, scope: !2749, atomGroup: 161, atomRank: 2)
!3274 = !DILocation(line: 1101, column: 57, scope: !2749, atomGroup: 161, atomRank: 1)
!3275 = !DILocation(line: 0, scope: !2629, inlinedAt: !3276)
!3276 = distinct !DILocation(line: 1101, column: 60, scope: !2749)
!3277 = !DILocation(line: 810, column: 24, scope: !2629, inlinedAt: !3276)
!3278 = !DILocation(line: 810, column: 40, scope: !2629, inlinedAt: !3276, atomGroup: 1, atomRank: 2)
!3279 = !DILocation(line: 0, scope: !2619, inlinedAt: !3280)
!3280 = distinct !DILocation(line: 1104, column: 18, scope: !2749)
!3281 = !DILocation(line: 805, column: 24, scope: !2619, inlinedAt: !3280)
!3282 = !DILocation(line: 1104, column: 18, scope: !2749, atomGroup: 164, atomRank: 2)
!3283 = !DILocation(line: 1104, column: 57, scope: !2749, atomGroup: 164, atomRank: 1)
!3284 = !DILocation(line: 0, scope: !2629, inlinedAt: !3285)
!3285 = distinct !DILocation(line: 1104, column: 60, scope: !2749)
!3286 = !DILocation(line: 810, column: 24, scope: !2629, inlinedAt: !3285)
!3287 = !DILocation(line: 810, column: 40, scope: !2629, inlinedAt: !3285, atomGroup: 1, atomRank: 2)
!3288 = !DILocation(line: 0, scope: !2619, inlinedAt: !3289)
!3289 = distinct !DILocation(line: 1107, column: 18, scope: !2749)
!3290 = !DILocation(line: 805, column: 24, scope: !2619, inlinedAt: !3289)
!3291 = !DILocation(line: 1107, column: 18, scope: !2749, atomGroup: 167, atomRank: 2)
!3292 = !DILocation(line: 1107, column: 57, scope: !2749, atomGroup: 167, atomRank: 1)
!3293 = !DILocation(line: 0, scope: !2629, inlinedAt: !3294)
!3294 = distinct !DILocation(line: 1107, column: 60, scope: !2749)
!3295 = !DILocation(line: 810, column: 24, scope: !2629, inlinedAt: !3294)
!3296 = !DILocation(line: 810, column: 40, scope: !2629, inlinedAt: !3294, atomGroup: 1, atomRank: 2)
!3297 = !DILocation(line: 0, scope: !2619, inlinedAt: !3298)
!3298 = distinct !DILocation(line: 1110, column: 18, scope: !2749)
!3299 = !DILocation(line: 805, column: 24, scope: !2619, inlinedAt: !3298)
!3300 = !DILocation(line: 1110, column: 18, scope: !2749, atomGroup: 170, atomRank: 2)
!3301 = !DILocation(line: 1110, column: 57, scope: !2749, atomGroup: 170, atomRank: 1)
!3302 = !DILocation(line: 0, scope: !2629, inlinedAt: !3303)
!3303 = distinct !DILocation(line: 1110, column: 61, scope: !2749)
!3304 = !DILocation(line: 810, column: 24, scope: !2629, inlinedAt: !3303)
!3305 = !DILocation(line: 810, column: 32, scope: !2629, inlinedAt: !3303)
!3306 = !DILocation(line: 810, column: 40, scope: !2629, inlinedAt: !3303, atomGroup: 1, atomRank: 3)
!3307 = !DILocation(line: 1110, column: 57, scope: !2749, atomGroup: 169, atomRank: 2)
!3308 = !DILocation(line: 0, scope: !2629, inlinedAt: !3309)
!3309 = distinct !DILocation(line: 1113, column: 18, scope: !2749)
!3310 = !DILocation(line: 810, column: 24, scope: !2629, inlinedAt: !3309)
!3311 = !DILocation(line: 1113, column: 18, scope: !2749, atomGroup: 173, atomRank: 2)
!3312 = !DILocation(line: 1113, column: 54, scope: !2749, atomGroup: 173, atomRank: 1)
!3313 = !DILocation(line: 0, scope: !2629, inlinedAt: !3314)
!3314 = distinct !DILocation(line: 1113, column: 57, scope: !2749)
!3315 = !DILocation(line: 810, column: 40, scope: !2629, inlinedAt: !3314, atomGroup: 1, atomRank: 2)
!3316 = !DILocation(line: 0, scope: !2629, inlinedAt: !3317)
!3317 = distinct !DILocation(line: 1116, column: 18, scope: !2749)
!3318 = !DILocation(line: 810, column: 24, scope: !2629, inlinedAt: !3317)
!3319 = !DILocation(line: 1116, column: 18, scope: !2749, atomGroup: 176, atomRank: 2)
!3320 = !DILocation(line: 1116, column: 54, scope: !2749, atomGroup: 176, atomRank: 1)
!3321 = !DILocation(line: 0, scope: !2629, inlinedAt: !3322)
!3322 = distinct !DILocation(line: 1116, column: 57, scope: !2749)
!3323 = !DILocation(line: 810, column: 40, scope: !2629, inlinedAt: !3322, atomGroup: 1, atomRank: 2)
!3324 = !DILocation(line: 0, scope: !2629, inlinedAt: !3325)
!3325 = distinct !DILocation(line: 1119, column: 18, scope: !2749)
!3326 = !DILocation(line: 810, column: 24, scope: !2629, inlinedAt: !3325)
!3327 = !DILocation(line: 1119, column: 18, scope: !2749, atomGroup: 179, atomRank: 2)
!3328 = !DILocation(line: 1119, column: 54, scope: !2749, atomGroup: 179, atomRank: 1)
!3329 = !DILocation(line: 0, scope: !2629, inlinedAt: !3330)
!3330 = distinct !DILocation(line: 1119, column: 57, scope: !2749)
!3331 = !DILocation(line: 810, column: 40, scope: !2629, inlinedAt: !3330, atomGroup: 1, atomRank: 2)
!3332 = !DILocation(line: 0, scope: !2629, inlinedAt: !3333)
!3333 = distinct !DILocation(line: 1122, column: 18, scope: !2749)
!3334 = !DILocation(line: 810, column: 24, scope: !2629, inlinedAt: !3333)
!3335 = !DILocation(line: 1122, column: 18, scope: !2749, atomGroup: 182, atomRank: 2)
!3336 = !DILocation(line: 1122, column: 54, scope: !2749, atomGroup: 182, atomRank: 1)
!3337 = !DILocation(line: 0, scope: !2629, inlinedAt: !3338)
!3338 = distinct !DILocation(line: 1122, column: 57, scope: !2749)
!3339 = !DILocation(line: 810, column: 40, scope: !2629, inlinedAt: !3338, atomGroup: 1, atomRank: 2)
!3340 = !DILocation(line: 0, scope: !2629, inlinedAt: !3341)
!3341 = distinct !DILocation(line: 1125, column: 18, scope: !2749)
!3342 = !DILocation(line: 810, column: 24, scope: !2629, inlinedAt: !3341)
!3343 = !DILocation(line: 1125, column: 18, scope: !2749, atomGroup: 185, atomRank: 2)
!3344 = !DILocation(line: 1125, column: 54, scope: !2749, atomGroup: 185, atomRank: 1)
!3345 = !DILocation(line: 0, scope: !2629, inlinedAt: !3346)
!3346 = distinct !DILocation(line: 1125, column: 58, scope: !2749)
!3347 = !DILocation(line: 810, column: 32, scope: !2629, inlinedAt: !3346)
!3348 = !DILocation(line: 810, column: 40, scope: !2629, inlinedAt: !3346, atomGroup: 1, atomRank: 3)
!3349 = !DILocation(line: 1125, column: 54, scope: !2749, atomGroup: 184, atomRank: 2)
!3350 = !DILocation(line: 0, scope: !2629, inlinedAt: !3351)
!3351 = distinct !DILocation(line: 1128, column: 18, scope: !2749)
!3352 = !DILocation(line: 810, column: 24, scope: !2629, inlinedAt: !3351)
!3353 = !DILocation(line: 810, column: 40, scope: !2629, inlinedAt: !3351, atomGroup: 1, atomRank: 2)
!3354 = !DILocation(line: 1129, column: 9, scope: !2749, atomGroup: 188, atomRank: 1)
!3355 = !DILocation(line: 0, scope: !2549, inlinedAt: !3356)
!3356 = distinct !DILocation(line: 1131, column: 14, scope: !3357)
!3357 = distinct !DILexicalBlock(scope: !2749, file: !2, line: 1131, column: 13)
!3358 = !DILocation(line: 770, column: 24, scope: !2549, inlinedAt: !3356)
!3359 = !DILocation(line: 1131, column: 14, scope: !3357, atomGroup: 189, atomRank: 2)
!3360 = !DILocation(line: 1131, column: 13, scope: !3357, atomGroup: 189, atomRank: 1)
!3361 = !DILocation(line: 0, scope: !2521, inlinedAt: !3362)
!3362 = distinct !DILocation(line: 1132, column: 22, scope: !3363)
!3363 = distinct !DILexicalBlock(scope: !3357, file: !2, line: 1131, column: 48)
!3364 = !DILocation(line: 757, column: 24, scope: !2521, inlinedAt: !3362)
!3365 = !DILocation(line: 757, column: 40, scope: !2521, inlinedAt: !3362, atomGroup: 1, atomRank: 2)
!3366 = !DILocation(line: 1133, column: 9, scope: !3363)
!3367 = !DILocation(line: 0, scope: !2549, inlinedAt: !3368)
!3368 = distinct !DILocation(line: 1136, column: 19, scope: !2749)
!3369 = !DILocation(line: 770, column: 24, scope: !2549, inlinedAt: !3368)
!3370 = !DILocation(line: 770, column: 37, scope: !2549, inlinedAt: !3368, atomGroup: 1, atomRank: 2)
!3371 = !DILocation(line: 1136, column: 18, scope: !2749, atomGroup: 192, atomRank: 2)
!3372 = !DILocation(line: 1137, column: 9, scope: !2749, atomGroup: 193, atomRank: 1)
!3373 = !DILocation(line: 0, scope: !2549, inlinedAt: !3374)
!3374 = distinct !DILocation(line: 1139, column: 14, scope: !3375)
!3375 = distinct !DILexicalBlock(scope: !2749, file: !2, line: 1139, column: 13)
!3376 = !DILocation(line: 770, column: 24, scope: !2549, inlinedAt: !3374)
!3377 = !DILocation(line: 770, column: 29, scope: !2549, inlinedAt: !3374)
!3378 = !DILocation(line: 770, column: 37, scope: !2549, inlinedAt: !3374, atomGroup: 1, atomRank: 3)
!3379 = !DILocation(line: 1139, column: 13, scope: !3375, atomGroup: 194, atomRank: 1)
!3380 = !DILocation(line: 0, scope: !2521, inlinedAt: !3381)
!3381 = distinct !DILocation(line: 1140, column: 22, scope: !3382)
!3382 = distinct !DILexicalBlock(scope: !3375, file: !2, line: 1139, column: 61)
!3383 = !DILocation(line: 757, column: 24, scope: !2521, inlinedAt: !3381)
!3384 = !DILocation(line: 757, column: 40, scope: !2521, inlinedAt: !3381, atomGroup: 1, atomRank: 2)
!3385 = !DILocation(line: 1141, column: 9, scope: !3382)
!3386 = !DILocation(line: 0, scope: !2549, inlinedAt: !3387)
!3387 = distinct !DILocation(line: 1144, column: 13, scope: !3388)
!3388 = distinct !DILexicalBlock(scope: !2749, file: !2, line: 1144, column: 13)
!3389 = !DILocation(line: 770, column: 24, scope: !2549, inlinedAt: !3387)
!3390 = !DILocation(line: 0, scope: !2549, inlinedAt: !3391)
!3391 = distinct !DILocation(line: 1147, column: 18, scope: !2749)
!3392 = !DILocation(line: 1144, column: 13, scope: !3388, atomGroup: 197, atomRank: 1)
!3393 = !DILocation(line: 0, scope: !2521, inlinedAt: !3394)
!3394 = distinct !DILocation(line: 1147, column: 54, scope: !2749)
!3395 = !DILocation(line: 757, column: 24, scope: !2521, inlinedAt: !3394)
!3396 = !DILocation(line: 757, column: 40, scope: !2521, inlinedAt: !3394, atomGroup: 1, atomRank: 2)
!3397 = !DILocation(line: 0, scope: !2549, inlinedAt: !3398)
!3398 = distinct !DILocation(line: 1150, column: 13, scope: !3399)
!3399 = distinct !DILexicalBlock(scope: !2749, file: !2, line: 1150, column: 13)
!3400 = !DILocation(line: 770, column: 24, scope: !2549, inlinedAt: !3398)
!3401 = !DILocation(line: 0, scope: !2549, inlinedAt: !3402)
!3402 = distinct !DILocation(line: 1153, column: 18, scope: !2749)
!3403 = !DILocation(line: 1150, column: 13, scope: !3399, atomGroup: 202, atomRank: 1)
!3404 = !DILocation(line: 0, scope: !2521, inlinedAt: !3405)
!3405 = distinct !DILocation(line: 1153, column: 54, scope: !2749)
!3406 = !DILocation(line: 757, column: 24, scope: !2521, inlinedAt: !3405)
!3407 = !DILocation(line: 757, column: 40, scope: !2521, inlinedAt: !3405, atomGroup: 1, atomRank: 2)
!3408 = !DILocation(line: 0, scope: !2521, inlinedAt: !3409)
!3409 = distinct !DILocation(line: 1156, column: 18, scope: !2749)
!3410 = !DILocation(line: 757, column: 24, scope: !2521, inlinedAt: !3409)
!3411 = !DILocation(line: 757, column: 40, scope: !2521, inlinedAt: !3409, atomGroup: 1, atomRank: 2)
!3412 = !DILocation(line: 1157, column: 9, scope: !2749, atomGroup: 208, atomRank: 1)
!3413 = !DILocation(line: 0, scope: !2521, inlinedAt: !3414)
!3414 = distinct !DILocation(line: 1159, column: 18, scope: !2749)
!3415 = !DILocation(line: 757, column: 24, scope: !2521, inlinedAt: !3414)
!3416 = !DILocation(line: 757, column: 40, scope: !2521, inlinedAt: !3414, atomGroup: 1, atomRank: 2)
!3417 = !DILocation(line: 1160, column: 9, scope: !2749, atomGroup: 210, atomRank: 1)
!3418 = !DILocation(line: 0, scope: !2549, inlinedAt: !3419)
!3419 = distinct !DILocation(line: 1162, column: 18, scope: !2749)
!3420 = !DILocation(line: 770, column: 24, scope: !2549, inlinedAt: !3419)
!3421 = !DILocation(line: 1162, column: 18, scope: !2749, atomGroup: 212, atomRank: 2)
!3422 = !DILocation(line: 1162, column: 51, scope: !2749, atomGroup: 212, atomRank: 1)
!3423 = !DILocation(line: 0, scope: !2521, inlinedAt: !3424)
!3424 = distinct !DILocation(line: 1162, column: 54, scope: !2749)
!3425 = !DILocation(line: 757, column: 24, scope: !2521, inlinedAt: !3424)
!3426 = !DILocation(line: 757, column: 40, scope: !2521, inlinedAt: !3424, atomGroup: 1, atomRank: 2)
!3427 = !DILocation(line: 0, scope: !2549, inlinedAt: !3428)
!3428 = distinct !DILocation(line: 1165, column: 18, scope: !2749)
!3429 = !DILocation(line: 770, column: 24, scope: !2549, inlinedAt: !3428)
!3430 = !DILocation(line: 1165, column: 18, scope: !2749, atomGroup: 215, atomRank: 2)
!3431 = !DILocation(line: 1165, column: 51, scope: !2749, atomGroup: 215, atomRank: 1)
!3432 = !DILocation(line: 0, scope: !2521, inlinedAt: !3433)
!3433 = distinct !DILocation(line: 1165, column: 54, scope: !2749)
!3434 = !DILocation(line: 757, column: 24, scope: !2521, inlinedAt: !3433)
!3435 = !DILocation(line: 757, column: 40, scope: !2521, inlinedAt: !3433, atomGroup: 1, atomRank: 2)
!3436 = !DILocation(line: 0, scope: !2549, inlinedAt: !3437)
!3437 = distinct !DILocation(line: 1168, column: 18, scope: !2749)
!3438 = !DILocation(line: 770, column: 24, scope: !2549, inlinedAt: !3437)
!3439 = !DILocation(line: 1168, column: 18, scope: !2749, atomGroup: 218, atomRank: 2)
!3440 = !DILocation(line: 1168, column: 51, scope: !2749, atomGroup: 218, atomRank: 1)
!3441 = !DILocation(line: 0, scope: !2619, inlinedAt: !3442)
!3442 = distinct !DILocation(line: 1168, column: 54, scope: !2749)
!3443 = !DILocation(line: 805, column: 24, scope: !2619, inlinedAt: !3442)
!3444 = !DILocation(line: 805, column: 43, scope: !2619, inlinedAt: !3442, atomGroup: 1, atomRank: 2)
!3445 = !DILocation(line: 0, scope: !2549, inlinedAt: !3446)
!3446 = distinct !DILocation(line: 1171, column: 18, scope: !2749)
!3447 = !DILocation(line: 770, column: 24, scope: !2549, inlinedAt: !3446)
!3448 = !DILocation(line: 1171, column: 18, scope: !2749, atomGroup: 221, atomRank: 2)
!3449 = !DILocation(line: 1171, column: 51, scope: !2749, atomGroup: 221, atomRank: 1)
!3450 = !DILocation(line: 0, scope: !2521, inlinedAt: !3451)
!3451 = distinct !DILocation(line: 1171, column: 54, scope: !2749)
!3452 = !DILocation(line: 757, column: 24, scope: !2521, inlinedAt: !3451)
!3453 = !DILocation(line: 757, column: 40, scope: !2521, inlinedAt: !3451, atomGroup: 1, atomRank: 2)
!3454 = !DILocation(line: 0, scope: !2549, inlinedAt: !3455)
!3455 = distinct !DILocation(line: 1174, column: 18, scope: !2749)
!3456 = !DILocation(line: 770, column: 24, scope: !2549, inlinedAt: !3455)
!3457 = !DILocation(line: 1174, column: 18, scope: !2749, atomGroup: 224, atomRank: 2)
!3458 = !DILocation(line: 1174, column: 51, scope: !2749, atomGroup: 224, atomRank: 1)
!3459 = !DILocation(line: 0, scope: !2521, inlinedAt: !3460)
!3460 = distinct !DILocation(line: 1174, column: 54, scope: !2749)
!3461 = !DILocation(line: 757, column: 24, scope: !2521, inlinedAt: !3460)
!3462 = !DILocation(line: 757, column: 40, scope: !2521, inlinedAt: !3460, atomGroup: 1, atomRank: 2)
!3463 = !DILocation(line: 0, scope: !2549, inlinedAt: !3464)
!3464 = distinct !DILocation(line: 1177, column: 18, scope: !2749)
!3465 = !DILocation(line: 770, column: 24, scope: !2549, inlinedAt: !3464)
!3466 = !DILocation(line: 1177, column: 18, scope: !2749, atomGroup: 227, atomRank: 2)
!3467 = !DILocation(line: 1177, column: 51, scope: !2749, atomGroup: 227, atomRank: 1)
!3468 = !DILocation(line: 0, scope: !2619, inlinedAt: !3469)
!3469 = distinct !DILocation(line: 1177, column: 54, scope: !2749)
!3470 = !DILocation(line: 805, column: 24, scope: !2619, inlinedAt: !3469)
!3471 = !DILocation(line: 805, column: 43, scope: !2619, inlinedAt: !3469, atomGroup: 1, atomRank: 2)
!3472 = !DILocation(line: 0, scope: !2629, inlinedAt: !3473)
!3473 = distinct !DILocation(line: 1180, column: 18, scope: !2749)
!3474 = !DILocation(line: 810, column: 24, scope: !2629, inlinedAt: !3473)
!3475 = !DILocation(line: 1180, column: 18, scope: !2749, atomGroup: 230, atomRank: 2)
!3476 = !DILocation(line: 1180, column: 54, scope: !2749, atomGroup: 230, atomRank: 1)
!3477 = !DILocation(line: 0, scope: !2629, inlinedAt: !3478)
!3478 = distinct !DILocation(line: 1180, column: 57, scope: !2749)
!3479 = !DILocation(line: 810, column: 40, scope: !2629, inlinedAt: !3478, atomGroup: 1, atomRank: 2)
!3480 = !DILocation(line: 0, scope: !2629, inlinedAt: !3481)
!3481 = distinct !DILocation(line: 1183, column: 18, scope: !2749)
!3482 = !DILocation(line: 810, column: 24, scope: !2629, inlinedAt: !3481)
!3483 = !DILocation(line: 1183, column: 18, scope: !2749, atomGroup: 233, atomRank: 2)
!3484 = !DILocation(line: 1183, column: 54, scope: !2749, atomGroup: 233, atomRank: 1)
!3485 = !DILocation(line: 0, scope: !2629, inlinedAt: !3486)
!3486 = distinct !DILocation(line: 1183, column: 57, scope: !2749)
!3487 = !DILocation(line: 810, column: 40, scope: !2629, inlinedAt: !3486, atomGroup: 1, atomRank: 2)
!3488 = !DILocation(line: 0, scope: !2629, inlinedAt: !3489)
!3489 = distinct !DILocation(line: 1186, column: 18, scope: !2749)
!3490 = !DILocation(line: 810, column: 24, scope: !2629, inlinedAt: !3489)
!3491 = !DILocation(line: 1186, column: 18, scope: !2749, atomGroup: 236, atomRank: 2)
!3492 = !DILocation(line: 1186, column: 54, scope: !2749, atomGroup: 236, atomRank: 1)
!3493 = !DILocation(line: 0, scope: !2629, inlinedAt: !3494)
!3494 = distinct !DILocation(line: 1186, column: 57, scope: !2749)
!3495 = !DILocation(line: 810, column: 40, scope: !2629, inlinedAt: !3494, atomGroup: 1, atomRank: 2)
!3496 = !DILocation(line: 0, scope: !2629, inlinedAt: !3497)
!3497 = distinct !DILocation(line: 1189, column: 18, scope: !2749)
!3498 = !DILocation(line: 810, column: 24, scope: !2629, inlinedAt: !3497)
!3499 = !DILocation(line: 1189, column: 18, scope: !2749, atomGroup: 239, atomRank: 2)
!3500 = !DILocation(line: 1189, column: 54, scope: !2749, atomGroup: 239, atomRank: 1)
!3501 = !DILocation(line: 0, scope: !2629, inlinedAt: !3502)
!3502 = distinct !DILocation(line: 1189, column: 57, scope: !2749)
!3503 = !DILocation(line: 810, column: 40, scope: !2629, inlinedAt: !3502, atomGroup: 1, atomRank: 2)
!3504 = !DILocation(line: 0, scope: !2629, inlinedAt: !3505)
!3505 = distinct !DILocation(line: 1192, column: 18, scope: !2749)
!3506 = !DILocation(line: 810, column: 24, scope: !2629, inlinedAt: !3505)
!3507 = !DILocation(line: 1192, column: 18, scope: !2749, atomGroup: 242, atomRank: 2)
!3508 = !DILocation(line: 1192, column: 54, scope: !2749, atomGroup: 242, atomRank: 1)
!3509 = !DILocation(line: 0, scope: !2629, inlinedAt: !3510)
!3510 = distinct !DILocation(line: 1192, column: 57, scope: !2749)
!3511 = !DILocation(line: 810, column: 40, scope: !2629, inlinedAt: !3510, atomGroup: 1, atomRank: 2)
!3512 = !DILocation(line: 0, scope: !2629, inlinedAt: !3513)
!3513 = distinct !DILocation(line: 1195, column: 18, scope: !2749)
!3514 = !DILocation(line: 810, column: 24, scope: !2629, inlinedAt: !3513)
!3515 = !DILocation(line: 1195, column: 18, scope: !2749, atomGroup: 245, atomRank: 2)
!3516 = !DILocation(line: 1195, column: 54, scope: !2749, atomGroup: 245, atomRank: 1)
!3517 = !DILocation(line: 0, scope: !2629, inlinedAt: !3518)
!3518 = distinct !DILocation(line: 1195, column: 57, scope: !2749)
!3519 = !DILocation(line: 810, column: 40, scope: !2629, inlinedAt: !3518, atomGroup: 1, atomRank: 2)
!3520 = !DILocation(line: 0, scope: !2629, inlinedAt: !3521)
!3521 = distinct !DILocation(line: 1198, column: 18, scope: !2749)
!3522 = !DILocation(line: 810, column: 24, scope: !2629, inlinedAt: !3521)
!3523 = !DILocation(line: 1198, column: 18, scope: !2749, atomGroup: 248, atomRank: 2)
!3524 = !DILocation(line: 1198, column: 54, scope: !2749, atomGroup: 248, atomRank: 1)
!3525 = !DILocation(line: 0, scope: !2629, inlinedAt: !3526)
!3526 = distinct !DILocation(line: 1198, column: 57, scope: !2749)
!3527 = !DILocation(line: 810, column: 40, scope: !2629, inlinedAt: !3526, atomGroup: 1, atomRank: 2)
!3528 = !DILocation(line: 0, scope: !2629, inlinedAt: !3529)
!3529 = distinct !DILocation(line: 1201, column: 18, scope: !2749)
!3530 = !DILocation(line: 810, column: 24, scope: !2629, inlinedAt: !3529)
!3531 = !DILocation(line: 1201, column: 18, scope: !2749, atomGroup: 251, atomRank: 2)
!3532 = !DILocation(line: 1201, column: 54, scope: !2749, atomGroup: 251, atomRank: 1)
!3533 = !DILocation(line: 0, scope: !2629, inlinedAt: !3534)
!3534 = distinct !DILocation(line: 1201, column: 57, scope: !2749)
!3535 = !DILocation(line: 810, column: 40, scope: !2629, inlinedAt: !3534, atomGroup: 1, atomRank: 2)
!3536 = !DILocation(line: 0, scope: !2629, inlinedAt: !3537)
!3537 = distinct !DILocation(line: 1204, column: 18, scope: !2749)
!3538 = !DILocation(line: 810, column: 24, scope: !2629, inlinedAt: !3537)
!3539 = !DILocation(line: 1204, column: 18, scope: !2749, atomGroup: 254, atomRank: 2)
!3540 = !DILocation(line: 1204, column: 54, scope: !2749, atomGroup: 254, atomRank: 1)
!3541 = !DILocation(line: 0, scope: !2629, inlinedAt: !3542)
!3542 = distinct !DILocation(line: 1204, column: 58, scope: !2749)
!3543 = !DILocation(line: 810, column: 32, scope: !2629, inlinedAt: !3542)
!3544 = !DILocation(line: 810, column: 40, scope: !2629, inlinedAt: !3542, atomGroup: 1, atomRank: 3)
!3545 = !DILocation(line: 1204, column: 54, scope: !2749, atomGroup: 253, atomRank: 2)
!3546 = !DILocation(line: 0, scope: !2549, inlinedAt: !3547)
!3547 = distinct !DILocation(line: 1207, column: 14, scope: !3548)
!3548 = distinct !DILexicalBlock(scope: !2749, file: !2, line: 1207, column: 13)
!3549 = !DILocation(line: 770, column: 24, scope: !2549, inlinedAt: !3547)
!3550 = !DILocation(line: 1207, column: 14, scope: !3548, atomGroup: 256, atomRank: 2)
!3551 = !DILocation(line: 1207, column: 13, scope: !3548, atomGroup: 256, atomRank: 1)
!3552 = !DILocation(line: 0, scope: !2619, inlinedAt: !3553)
!3553 = distinct !DILocation(line: 1208, column: 22, scope: !3554)
!3554 = distinct !DILexicalBlock(scope: !3548, file: !2, line: 1207, column: 48)
!3555 = !DILocation(line: 805, column: 24, scope: !2619, inlinedAt: !3553)
!3556 = !DILocation(line: 805, column: 43, scope: !2619, inlinedAt: !3553, atomGroup: 1, atomRank: 2)
!3557 = !DILocation(line: 1209, column: 9, scope: !3554)
!3558 = !DILocation(line: 0, scope: !2619, inlinedAt: !3559)
!3559 = distinct !DILocation(line: 1212, column: 18, scope: !2749)
!3560 = !DILocation(line: 805, column: 24, scope: !2619, inlinedAt: !3559)
!3561 = !DILocation(line: 805, column: 43, scope: !2619, inlinedAt: !3559, atomGroup: 1, atomRank: 2)
!3562 = !DILocation(line: 1213, column: 9, scope: !2749, atomGroup: 260, atomRank: 1)
!3563 = !DILocation(line: 0, scope: !2549, inlinedAt: !3564)
!3564 = distinct !DILocation(line: 1215, column: 13, scope: !3565)
!3565 = distinct !DILexicalBlock(scope: !2749, file: !2, line: 1215, column: 13)
!3566 = !DILocation(line: 770, column: 24, scope: !2549, inlinedAt: !3564)
!3567 = !DILocation(line: 0, scope: !2549, inlinedAt: !3568)
!3568 = distinct !DILocation(line: 1218, column: 13, scope: !3569)
!3569 = distinct !DILexicalBlock(scope: !2749, file: !2, line: 1218, column: 13)
!3570 = !DILocation(line: 1215, column: 13, scope: !3565, atomGroup: 261, atomRank: 1)
!3571 = !DILocation(line: 0, scope: !2521, inlinedAt: !3572)
!3572 = distinct !DILocation(line: 1219, column: 22, scope: !3573)
!3573 = distinct !DILexicalBlock(scope: !3569, file: !2, line: 1218, column: 47)
!3574 = !DILocation(line: 757, column: 24, scope: !2521, inlinedAt: !3572)
!3575 = !DILocation(line: 757, column: 40, scope: !2521, inlinedAt: !3572, atomGroup: 1, atomRank: 2)
!3576 = !DILocation(line: 1220, column: 9, scope: !3573)
!3577 = !DILocation(line: 0, scope: !2629, inlinedAt: !3578)
!3578 = distinct !DILocation(line: 1223, column: 13, scope: !3579)
!3579 = distinct !DILexicalBlock(scope: !2749, file: !2, line: 1223, column: 13)
!3580 = !DILocation(line: 810, column: 24, scope: !2629, inlinedAt: !3578)
!3581 = !DILocation(line: 1223, column: 13, scope: !3579, atomGroup: 266, atomRank: 2)
!3582 = !DILocation(line: 1223, column: 13, scope: !3579, atomGroup: 266, atomRank: 1)
!3583 = !DILocation(line: 0, scope: !2521, inlinedAt: !3584)
!3584 = distinct !DILocation(line: 1224, column: 22, scope: !3585)
!3585 = distinct !DILexicalBlock(scope: !3579, file: !2, line: 1223, column: 50)
!3586 = !DILocation(line: 757, column: 24, scope: !2521, inlinedAt: !3584)
!3587 = !DILocation(line: 757, column: 40, scope: !2521, inlinedAt: !3584, atomGroup: 1, atomRank: 2)
!3588 = !DILocation(line: 1225, column: 9, scope: !3585)
!3589 = !DILocation(line: 0, scope: !2549, inlinedAt: !3590)
!3590 = distinct !DILocation(line: 1228, column: 14, scope: !3591)
!3591 = distinct !DILexicalBlock(scope: !2749, file: !2, line: 1228, column: 13)
!3592 = !DILocation(line: 770, column: 24, scope: !2549, inlinedAt: !3590)
!3593 = !DILocation(line: 770, column: 29, scope: !2549, inlinedAt: !3590)
!3594 = !DILocation(line: 770, column: 37, scope: !2549, inlinedAt: !3590, atomGroup: 1, atomRank: 3)
!3595 = !DILocation(line: 1228, column: 13, scope: !3591, atomGroup: 269, atomRank: 1)
!3596 = !DILocation(line: 0, scope: !2619, inlinedAt: !3597)
!3597 = distinct !DILocation(line: 1229, column: 22, scope: !3598)
!3598 = distinct !DILexicalBlock(scope: !3591, file: !2, line: 1228, column: 48)
!3599 = !DILocation(line: 805, column: 24, scope: !2619, inlinedAt: !3597)
!3600 = !DILocation(line: 805, column: 43, scope: !2619, inlinedAt: !3597, atomGroup: 1, atomRank: 2)
!3601 = !DILocation(line: 1230, column: 9, scope: !3598)
!3602 = !DILocation(line: 0, scope: !2619, inlinedAt: !3603)
!3603 = distinct !DILocation(line: 1235, column: 18, scope: !2749)
!3604 = !DILocation(line: 805, column: 24, scope: !2619, inlinedAt: !3603)
!3605 = !DILocation(line: 805, column: 43, scope: !2619, inlinedAt: !3603, atomGroup: 1, atomRank: 2)
!3606 = !DILocation(line: 1236, column: 9, scope: !2749, atomGroup: 273, atomRank: 1)
!3607 = !DILocation(line: 0, scope: !2549, inlinedAt: !3608)
!3608 = distinct !DILocation(line: 1238, column: 13, scope: !3609)
!3609 = distinct !DILexicalBlock(scope: !2749, file: !2, line: 1238, column: 13)
!3610 = !DILocation(line: 770, column: 24, scope: !2549, inlinedAt: !3608)
!3611 = !DILocation(line: 770, column: 29, scope: !2549, inlinedAt: !3608)
!3612 = !DILocation(line: 770, column: 37, scope: !2549, inlinedAt: !3608, atomGroup: 1, atomRank: 3)
!3613 = !DILocation(line: 1238, column: 13, scope: !3609, atomGroup: 274, atomRank: 1)
!3614 = !DILocation(line: 0, scope: !2559, inlinedAt: !3615)
!3615 = distinct !DILocation(line: 1241, column: 13, scope: !3616)
!3616 = distinct !DILexicalBlock(scope: !2749, file: !2, line: 1241, column: 13)
!3617 = !DILocation(line: 775, column: 24, scope: !2559, inlinedAt: !3615)
!3618 = !DILocation(line: 1241, column: 13, scope: !3616, atomGroup: 276, atomRank: 2)
!3619 = !DILocation(line: 1241, column: 13, scope: !3616, atomGroup: 276, atomRank: 1)
!3620 = !DILocation(line: 0, scope: !2589, inlinedAt: !3621)
!3621 = distinct !DILocation(line: 1242, column: 22, scope: !3622)
!3622 = distinct !DILexicalBlock(scope: !3616, file: !2, line: 1241, column: 51)
!3623 = !DILocation(line: 790, column: 12, scope: !2589, inlinedAt: !3621)
!3624 = !DILocation(line: 790, column: 12, scope: !2589, inlinedAt: !3621, atomGroup: 1, atomRank: 3)
!3625 = !DILocation(line: 1242, column: 59, scope: !3622, atomGroup: 277, atomRank: 3)
!3626 = !DILocation(line: 1242, column: 59, scope: !3622, atomGroup: 277, atomRank: 2)
!3627 = !DILocation(line: 1243, column: 9, scope: !3622)
!3628 = !DILocation(line: 0, scope: !2549, inlinedAt: !3629)
!3629 = distinct !DILocation(line: 1244, column: 13, scope: !3630)
!3630 = distinct !DILexicalBlock(scope: !2749, file: !2, line: 1244, column: 13)
!3631 = !DILocation(line: 1244, column: 13, scope: !3630, atomGroup: 278, atomRank: 2)
!3632 = !DILocation(line: 1244, column: 13, scope: !3630, atomGroup: 278, atomRank: 1)
!3633 = !DILocation(line: 0, scope: !2589, inlinedAt: !3634)
!3634 = distinct !DILocation(line: 1245, column: 22, scope: !3635)
!3635 = distinct !DILexicalBlock(scope: !3630, file: !2, line: 1244, column: 47)
!3636 = !DILocation(line: 790, column: 12, scope: !2589, inlinedAt: !3634)
!3637 = !DILocation(line: 790, column: 12, scope: !2589, inlinedAt: !3634, atomGroup: 1, atomRank: 3)
!3638 = !DILocation(line: 1245, column: 59, scope: !3635, atomGroup: 279, atomRank: 3)
!3639 = !DILocation(line: 1245, column: 59, scope: !3635, atomGroup: 279, atomRank: 2)
!3640 = !DILocation(line: 1246, column: 9, scope: !3635)
!3641 = !DILocation(line: 0, scope: !2549, inlinedAt: !3642)
!3642 = distinct !DILocation(line: 1249, column: 13, scope: !3643)
!3643 = distinct !DILexicalBlock(scope: !2749, file: !2, line: 1249, column: 13)
!3644 = !DILocation(line: 770, column: 24, scope: !2549, inlinedAt: !3642)
!3645 = !DILocation(line: 770, column: 29, scope: !2549, inlinedAt: !3642)
!3646 = !DILocation(line: 770, column: 37, scope: !2549, inlinedAt: !3642, atomGroup: 1, atomRank: 3)
!3647 = !DILocation(line: 1249, column: 13, scope: !3643, atomGroup: 281, atomRank: 1)
!3648 = !DILocation(line: 0, scope: !2559, inlinedAt: !3649)
!3649 = distinct !DILocation(line: 1252, column: 13, scope: !3650)
!3650 = distinct !DILexicalBlock(scope: !2749, file: !2, line: 1252, column: 13)
!3651 = !DILocation(line: 775, column: 24, scope: !2559, inlinedAt: !3649)
!3652 = !DILocation(line: 1252, column: 13, scope: !3650, atomGroup: 283, atomRank: 2)
!3653 = !DILocation(line: 1252, column: 13, scope: !3650, atomGroup: 283, atomRank: 1)
!3654 = !DILocation(line: 0, scope: !2589, inlinedAt: !3655)
!3655 = distinct !DILocation(line: 1253, column: 22, scope: !3656)
!3656 = distinct !DILexicalBlock(scope: !3650, file: !2, line: 1252, column: 51)
!3657 = !DILocation(line: 790, column: 12, scope: !2589, inlinedAt: !3655)
!3658 = !DILocation(line: 790, column: 12, scope: !2589, inlinedAt: !3655, atomGroup: 1, atomRank: 3)
!3659 = !DILocation(line: 1253, column: 59, scope: !3656, atomGroup: 284, atomRank: 3)
!3660 = !DILocation(line: 1253, column: 59, scope: !3656, atomGroup: 284, atomRank: 2)
!3661 = !DILocation(line: 1254, column: 9, scope: !3656)
!3662 = !DILocation(line: 0, scope: !2549, inlinedAt: !3663)
!3663 = distinct !DILocation(line: 1257, column: 14, scope: !3664)
!3664 = distinct !DILexicalBlock(scope: !2749, file: !2, line: 1257, column: 13)
!3665 = !DILocation(line: 770, column: 24, scope: !2549, inlinedAt: !3663)
!3666 = !DILocation(line: 0, scope: !2549, inlinedAt: !3667)
!3667 = distinct !DILocation(line: 1258, column: 17, scope: !3668)
!3668 = distinct !DILexicalBlock(scope: !3669, file: !2, line: 1258, column: 17)
!3669 = distinct !DILexicalBlock(scope: !3664, file: !2, line: 1257, column: 61)
!3670 = !DILocation(line: 1257, column: 13, scope: !3664, atomGroup: 286, atomRank: 1)
!3671 = !DILocation(line: 0, scope: !2589, inlinedAt: !3672)
!3672 = distinct !DILocation(line: 1259, column: 26, scope: !3673)
!3673 = distinct !DILexicalBlock(scope: !3668, file: !2, line: 1258, column: 51)
!3674 = !DILocation(line: 790, column: 12, scope: !2589, inlinedAt: !3672)
!3675 = !DILocation(line: 790, column: 12, scope: !2589, inlinedAt: !3672, atomGroup: 1, atomRank: 3)
!3676 = !DILocation(line: 1259, column: 63, scope: !3673, atomGroup: 288, atomRank: 3)
!3677 = !DILocation(line: 1259, column: 63, scope: !3673, atomGroup: 288, atomRank: 2)
!3678 = !DILocation(line: 1260, column: 13, scope: !3673)
!3679 = !DILocation(line: 0, scope: !2549, inlinedAt: !3680)
!3680 = distinct !DILocation(line: 1265, column: 19, scope: !2749)
!3681 = !DILocation(line: 770, column: 24, scope: !2549, inlinedAt: !3680)
!3682 = !DILocation(line: 770, column: 37, scope: !2549, inlinedAt: !3680, atomGroup: 1, atomRank: 2)
!3683 = !DILocation(line: 1265, column: 18, scope: !2749, atomGroup: 290, atomRank: 2)
!3684 = !DILocation(line: 1266, column: 9, scope: !2749, atomGroup: 291, atomRank: 1)
!3685 = !DILocation(line: 0, scope: !2579, inlinedAt: !3686)
!3686 = distinct !DILocation(line: 1268, column: 13, scope: !3687)
!3687 = distinct !DILexicalBlock(scope: !2749, file: !2, line: 1268, column: 13)
!3688 = !DILocation(line: 785, column: 12, scope: !2579, inlinedAt: !3686)
!3689 = !DILocation(line: 785, column: 12, scope: !2579, inlinedAt: !3686, atomGroup: 1, atomRank: 3)
!3690 = !DILocation(line: 1268, column: 48, scope: !3687, atomGroup: 292, atomRank: 2)
!3691 = !DILocation(line: 1268, column: 48, scope: !3687, atomGroup: 292, atomRank: 1)
!3692 = !DILocation(line: 0, scope: !2549, inlinedAt: !3693)
!3693 = distinct !DILocation(line: 1271, column: 14, scope: !3694)
!3694 = distinct !DILexicalBlock(scope: !2749, file: !2, line: 1271, column: 13)
!3695 = !DILocation(line: 770, column: 24, scope: !2549, inlinedAt: !3693)
!3696 = !DILocation(line: 770, column: 29, scope: !2549, inlinedAt: !3693)
!3697 = !DILocation(line: 770, column: 37, scope: !2549, inlinedAt: !3693, atomGroup: 1, atomRank: 3)
!3698 = !DILocation(line: 1271, column: 13, scope: !3694, atomGroup: 294, atomRank: 1)
!3699 = !DILocation(line: 0, scope: !2559, inlinedAt: !3700)
!3700 = distinct !DILocation(line: 1272, column: 17, scope: !3701)
!3701 = distinct !DILexicalBlock(scope: !3702, file: !2, line: 1272, column: 17)
!3702 = distinct !DILexicalBlock(scope: !3694, file: !2, line: 1271, column: 48)
!3703 = !DILocation(line: 775, column: 24, scope: !2559, inlinedAt: !3700)
!3704 = !DILocation(line: 1272, column: 17, scope: !3701, atomGroup: 295, atomRank: 2)
!3705 = !DILocation(line: 1272, column: 17, scope: !3701, atomGroup: 295, atomRank: 1)
!3706 = !DILocation(line: 0, scope: !2589, inlinedAt: !3707)
!3707 = distinct !DILocation(line: 1273, column: 26, scope: !3708)
!3708 = distinct !DILexicalBlock(scope: !3701, file: !2, line: 1272, column: 55)
!3709 = !DILocation(line: 790, column: 12, scope: !2589, inlinedAt: !3707)
!3710 = !DILocation(line: 790, column: 12, scope: !2589, inlinedAt: !3707, atomGroup: 1, atomRank: 3)
!3711 = !DILocation(line: 1273, column: 64, scope: !3708, atomGroup: 296, atomRank: 3)
!3712 = !DILocation(line: 1273, column: 64, scope: !3708, atomGroup: 296, atomRank: 2)
!3713 = !DILocation(line: 1274, column: 13, scope: !3708)
!3714 = !DILocation(line: 0, scope: !2579, inlinedAt: !3715)
!3715 = distinct !DILocation(line: 1278, column: 13, scope: !3716)
!3716 = distinct !DILexicalBlock(scope: !2749, file: !2, line: 1278, column: 13)
!3717 = !DILocation(line: 785, column: 12, scope: !2579, inlinedAt: !3715)
!3718 = !DILocation(line: 785, column: 12, scope: !2579, inlinedAt: !3715, atomGroup: 1, atomRank: 3)
!3719 = !DILocation(line: 1278, column: 48, scope: !3716, atomGroup: 298, atomRank: 2)
!3720 = !DILocation(line: 1278, column: 48, scope: !3716, atomGroup: 298, atomRank: 1)
!3721 = !DILocation(line: 0, scope: !2549, inlinedAt: !3722)
!3722 = distinct !DILocation(line: 1279, column: 17, scope: !3723)
!3723 = distinct !DILexicalBlock(scope: !3724, file: !2, line: 1279, column: 17)
!3724 = distinct !DILexicalBlock(scope: !3716, file: !2, line: 1278, column: 55)
!3725 = !DILocation(line: 770, column: 24, scope: !2549, inlinedAt: !3722)
!3726 = !DILocation(line: 1279, column: 17, scope: !3723, atomGroup: 299, atomRank: 2)
!3727 = !DILocation(line: 1279, column: 17, scope: !3723, atomGroup: 299, atomRank: 1)
!3728 = !DILocation(line: 0, scope: !2559, inlinedAt: !3729)
!3729 = distinct !DILocation(line: 1280, column: 21, scope: !3730)
!3730 = distinct !DILexicalBlock(scope: !3731, file: !2, line: 1280, column: 21)
!3731 = distinct !DILexicalBlock(scope: !3723, file: !2, line: 1279, column: 51)
!3732 = !DILocation(line: 775, column: 24, scope: !2559, inlinedAt: !3729)
!3733 = !DILocation(line: 1280, column: 21, scope: !3730, atomGroup: 300, atomRank: 2)
!3734 = !DILocation(line: 1280, column: 21, scope: !3730, atomGroup: 300, atomRank: 1)
!3735 = !DILocation(line: 0, scope: !2589, inlinedAt: !3736)
!3736 = distinct !DILocation(line: 1281, column: 30, scope: !3737)
!3737 = distinct !DILexicalBlock(scope: !3730, file: !2, line: 1280, column: 59)
!3738 = !DILocation(line: 790, column: 12, scope: !2589, inlinedAt: !3736)
!3739 = !DILocation(line: 790, column: 12, scope: !2589, inlinedAt: !3736, atomGroup: 1, atomRank: 3)
!3740 = !DILocation(line: 1281, column: 68, scope: !3737, atomGroup: 301, atomRank: 3)
!3741 = !DILocation(line: 1281, column: 68, scope: !3737, atomGroup: 301, atomRank: 2)
!3742 = !DILocation(line: 1282, column: 17, scope: !3737)
!3743 = !DILocation(line: 0, scope: !2579, inlinedAt: !3744)
!3744 = distinct !DILocation(line: 1287, column: 13, scope: !3745)
!3745 = distinct !DILexicalBlock(scope: !2749, file: !2, line: 1287, column: 13)
!3746 = !DILocation(line: 785, column: 12, scope: !2579, inlinedAt: !3744)
!3747 = !DILocation(line: 785, column: 12, scope: !2579, inlinedAt: !3744, atomGroup: 1, atomRank: 3)
!3748 = !DILocation(line: 1287, column: 48, scope: !3745, atomGroup: 303, atomRank: 2)
!3749 = !DILocation(line: 1287, column: 48, scope: !3745, atomGroup: 303, atomRank: 1)
!3750 = !DILocation(line: 0, scope: !2549, inlinedAt: !3751)
!3751 = distinct !DILocation(line: 1288, column: 17, scope: !3752)
!3752 = distinct !DILexicalBlock(scope: !3753, file: !2, line: 1288, column: 17)
!3753 = distinct !DILexicalBlock(scope: !3745, file: !2, line: 1287, column: 55)
!3754 = !DILocation(line: 770, column: 24, scope: !2549, inlinedAt: !3751)
!3755 = !DILocation(line: 1288, column: 17, scope: !3752, atomGroup: 304, atomRank: 2)
!3756 = !DILocation(line: 1288, column: 17, scope: !3752, atomGroup: 304, atomRank: 1)
!3757 = !DILocation(line: 0, scope: !2559, inlinedAt: !3758)
!3758 = distinct !DILocation(line: 1289, column: 21, scope: !3759)
!3759 = distinct !DILexicalBlock(scope: !3760, file: !2, line: 1289, column: 21)
!3760 = distinct !DILexicalBlock(scope: !3752, file: !2, line: 1288, column: 51)
!3761 = !DILocation(line: 775, column: 24, scope: !2559, inlinedAt: !3758)
!3762 = !DILocation(line: 1289, column: 21, scope: !3759, atomGroup: 305, atomRank: 2)
!3763 = !DILocation(line: 1289, column: 21, scope: !3759, atomGroup: 305, atomRank: 1)
!3764 = !DILocation(line: 0, scope: !2589, inlinedAt: !3765)
!3765 = distinct !DILocation(line: 1290, column: 30, scope: !3766)
!3766 = distinct !DILexicalBlock(scope: !3759, file: !2, line: 1289, column: 59)
!3767 = !DILocation(line: 790, column: 12, scope: !2589, inlinedAt: !3765)
!3768 = !DILocation(line: 790, column: 12, scope: !2589, inlinedAt: !3765, atomGroup: 1, atomRank: 3)
!3769 = !DILocation(line: 1290, column: 68, scope: !3766, atomGroup: 306, atomRank: 3)
!3770 = !DILocation(line: 1290, column: 68, scope: !3766, atomGroup: 306, atomRank: 2)
!3771 = !DILocation(line: 1291, column: 17, scope: !3766)
!3772 = !DILocation(line: 0, scope: !2579, inlinedAt: !3773)
!3773 = distinct !DILocation(line: 1296, column: 13, scope: !3774)
!3774 = distinct !DILexicalBlock(scope: !2749, file: !2, line: 1296, column: 13)
!3775 = !DILocation(line: 785, column: 12, scope: !2579, inlinedAt: !3773)
!3776 = !DILocation(line: 785, column: 12, scope: !2579, inlinedAt: !3773, atomGroup: 1, atomRank: 3)
!3777 = !DILocation(line: 1296, column: 48, scope: !3774, atomGroup: 308, atomRank: 2)
!3778 = !DILocation(line: 1296, column: 48, scope: !3774, atomGroup: 308, atomRank: 1)
!3779 = !DILocation(line: 0, scope: !2549, inlinedAt: !3780)
!3780 = distinct !DILocation(line: 1297, column: 17, scope: !3781)
!3781 = distinct !DILexicalBlock(scope: !3782, file: !2, line: 1297, column: 17)
!3782 = distinct !DILexicalBlock(scope: !3774, file: !2, line: 1296, column: 55)
!3783 = !DILocation(line: 770, column: 24, scope: !2549, inlinedAt: !3780)
!3784 = !DILocation(line: 1297, column: 17, scope: !3781, atomGroup: 309, atomRank: 2)
!3785 = !DILocation(line: 1297, column: 17, scope: !3781, atomGroup: 309, atomRank: 1)
!3786 = !DILocation(line: 0, scope: !2559, inlinedAt: !3787)
!3787 = distinct !DILocation(line: 1298, column: 21, scope: !3788)
!3788 = distinct !DILexicalBlock(scope: !3789, file: !2, line: 1298, column: 21)
!3789 = distinct !DILexicalBlock(scope: !3781, file: !2, line: 1297, column: 51)
!3790 = !DILocation(line: 775, column: 24, scope: !2559, inlinedAt: !3787)
!3791 = !DILocation(line: 1298, column: 21, scope: !3788, atomGroup: 310, atomRank: 2)
!3792 = !DILocation(line: 1298, column: 21, scope: !3788, atomGroup: 310, atomRank: 1)
!3793 = !DILocation(line: 0, scope: !2589, inlinedAt: !3794)
!3794 = distinct !DILocation(line: 1299, column: 30, scope: !3795)
!3795 = distinct !DILexicalBlock(scope: !3788, file: !2, line: 1298, column: 59)
!3796 = !DILocation(line: 790, column: 12, scope: !2589, inlinedAt: !3794)
!3797 = !DILocation(line: 790, column: 12, scope: !2589, inlinedAt: !3794, atomGroup: 1, atomRank: 3)
!3798 = !DILocation(line: 1299, column: 68, scope: !3795, atomGroup: 311, atomRank: 3)
!3799 = !DILocation(line: 1299, column: 68, scope: !3795, atomGroup: 311, atomRank: 2)
!3800 = !DILocation(line: 1300, column: 17, scope: !3795)
!3801 = !DILocation(line: 0, scope: !2579, inlinedAt: !3802)
!3802 = distinct !DILocation(line: 1305, column: 13, scope: !3803)
!3803 = distinct !DILexicalBlock(scope: !2749, file: !2, line: 1305, column: 13)
!3804 = !DILocation(line: 785, column: 12, scope: !2579, inlinedAt: !3802)
!3805 = !DILocation(line: 785, column: 12, scope: !2579, inlinedAt: !3802, atomGroup: 1, atomRank: 3)
!3806 = !DILocation(line: 1305, column: 48, scope: !3803, atomGroup: 313, atomRank: 2)
!3807 = !DILocation(line: 1305, column: 48, scope: !3803, atomGroup: 313, atomRank: 1)
!3808 = !DILocation(line: 0, scope: !2549, inlinedAt: !3809)
!3809 = distinct !DILocation(line: 1306, column: 17, scope: !3810)
!3810 = distinct !DILexicalBlock(scope: !3811, file: !2, line: 1306, column: 17)
!3811 = distinct !DILexicalBlock(scope: !3803, file: !2, line: 1305, column: 55)
!3812 = !DILocation(line: 770, column: 24, scope: !2549, inlinedAt: !3809)
!3813 = !DILocation(line: 1306, column: 17, scope: !3810, atomGroup: 314, atomRank: 2)
!3814 = !DILocation(line: 1306, column: 17, scope: !3810, atomGroup: 314, atomRank: 1)
!3815 = !DILocation(line: 0, scope: !2559, inlinedAt: !3816)
!3816 = distinct !DILocation(line: 1307, column: 21, scope: !3817)
!3817 = distinct !DILexicalBlock(scope: !3818, file: !2, line: 1307, column: 21)
!3818 = distinct !DILexicalBlock(scope: !3810, file: !2, line: 1306, column: 51)
!3819 = !DILocation(line: 775, column: 24, scope: !2559, inlinedAt: !3816)
!3820 = !DILocation(line: 1307, column: 21, scope: !3817, atomGroup: 315, atomRank: 2)
!3821 = !DILocation(line: 1307, column: 21, scope: !3817, atomGroup: 315, atomRank: 1)
!3822 = !DILocation(line: 0, scope: !2589, inlinedAt: !3823)
!3823 = distinct !DILocation(line: 1308, column: 30, scope: !3824)
!3824 = distinct !DILexicalBlock(scope: !3817, file: !2, line: 1307, column: 59)
!3825 = !DILocation(line: 790, column: 12, scope: !2589, inlinedAt: !3823)
!3826 = !DILocation(line: 790, column: 12, scope: !2589, inlinedAt: !3823, atomGroup: 1, atomRank: 3)
!3827 = !DILocation(line: 1308, column: 68, scope: !3824, atomGroup: 316, atomRank: 3)
!3828 = !DILocation(line: 1308, column: 68, scope: !3824, atomGroup: 316, atomRank: 2)
!3829 = !DILocation(line: 1309, column: 17, scope: !3824)
!3830 = !DILocation(line: 0, scope: !2579, inlinedAt: !3831)
!3831 = distinct !DILocation(line: 1314, column: 13, scope: !3832)
!3832 = distinct !DILexicalBlock(scope: !2749, file: !2, line: 1314, column: 13)
!3833 = !DILocation(line: 785, column: 12, scope: !2579, inlinedAt: !3831)
!3834 = !DILocation(line: 785, column: 12, scope: !2579, inlinedAt: !3831, atomGroup: 1, atomRank: 3)
!3835 = !DILocation(line: 1314, column: 48, scope: !3832, atomGroup: 318, atomRank: 2)
!3836 = !DILocation(line: 1314, column: 48, scope: !3832, atomGroup: 318, atomRank: 1)
!3837 = !DILocation(line: 0, scope: !2549, inlinedAt: !3838)
!3838 = distinct !DILocation(line: 1315, column: 17, scope: !3839)
!3839 = distinct !DILexicalBlock(scope: !3840, file: !2, line: 1315, column: 17)
!3840 = distinct !DILexicalBlock(scope: !3832, file: !2, line: 1314, column: 55)
!3841 = !DILocation(line: 770, column: 24, scope: !2549, inlinedAt: !3838)
!3842 = !DILocation(line: 0, scope: !2549, inlinedAt: !3843)
!3843 = distinct !DILocation(line: 1316, column: 21, scope: !3844)
!3844 = distinct !DILexicalBlock(scope: !3845, file: !2, line: 1316, column: 21)
!3845 = distinct !DILexicalBlock(scope: !3839, file: !2, line: 1315, column: 51)
!3846 = !DILocation(line: 1315, column: 17, scope: !3839, atomGroup: 319, atomRank: 1)
!3847 = !DILocation(line: 0, scope: !2589, inlinedAt: !3848)
!3848 = distinct !DILocation(line: 1317, column: 30, scope: !3849)
!3849 = distinct !DILexicalBlock(scope: !3844, file: !2, line: 1316, column: 55)
!3850 = !DILocation(line: 790, column: 12, scope: !2589, inlinedAt: !3848)
!3851 = !DILocation(line: 790, column: 12, scope: !2589, inlinedAt: !3848, atomGroup: 1, atomRank: 3)
!3852 = !DILocation(line: 1317, column: 68, scope: !3849, atomGroup: 321, atomRank: 3)
!3853 = !DILocation(line: 1317, column: 68, scope: !3849, atomGroup: 321, atomRank: 2)
!3854 = !DILocation(line: 1318, column: 17, scope: !3849)
!3855 = !DILocation(line: 0, scope: !2579, inlinedAt: !3856)
!3856 = distinct !DILocation(line: 1323, column: 13, scope: !3857)
!3857 = distinct !DILexicalBlock(scope: !2749, file: !2, line: 1323, column: 13)
!3858 = !DILocation(line: 785, column: 12, scope: !2579, inlinedAt: !3856)
!3859 = !DILocation(line: 785, column: 12, scope: !2579, inlinedAt: !3856, atomGroup: 1, atomRank: 3)
!3860 = !DILocation(line: 1323, column: 48, scope: !3857, atomGroup: 323, atomRank: 2)
!3861 = !DILocation(line: 1323, column: 48, scope: !3857, atomGroup: 323, atomRank: 1)
!3862 = !DILocation(line: 0, scope: !2549, inlinedAt: !3863)
!3863 = distinct !DILocation(line: 1324, column: 17, scope: !3864)
!3864 = distinct !DILexicalBlock(scope: !3865, file: !2, line: 1324, column: 17)
!3865 = distinct !DILexicalBlock(scope: !3857, file: !2, line: 1323, column: 55)
!3866 = !DILocation(line: 770, column: 24, scope: !2549, inlinedAt: !3863)
!3867 = !DILocation(line: 0, scope: !2549, inlinedAt: !3868)
!3868 = distinct !DILocation(line: 1325, column: 21, scope: !3869)
!3869 = distinct !DILexicalBlock(scope: !3870, file: !2, line: 1325, column: 21)
!3870 = distinct !DILexicalBlock(scope: !3864, file: !2, line: 1324, column: 51)
!3871 = !DILocation(line: 1324, column: 17, scope: !3864, atomGroup: 324, atomRank: 1)
!3872 = !DILocation(line: 0, scope: !2589, inlinedAt: !3873)
!3873 = distinct !DILocation(line: 1326, column: 30, scope: !3874)
!3874 = distinct !DILexicalBlock(scope: !3869, file: !2, line: 1325, column: 55)
!3875 = !DILocation(line: 790, column: 12, scope: !2589, inlinedAt: !3873)
!3876 = !DILocation(line: 790, column: 12, scope: !2589, inlinedAt: !3873, atomGroup: 1, atomRank: 3)
!3877 = !DILocation(line: 1326, column: 68, scope: !3874, atomGroup: 326, atomRank: 3)
!3878 = !DILocation(line: 1326, column: 68, scope: !3874, atomGroup: 326, atomRank: 2)
!3879 = !DILocation(line: 1327, column: 17, scope: !3874)
!3880 = !DILocation(line: 0, scope: !2579, inlinedAt: !3881)
!3881 = distinct !DILocation(line: 1332, column: 13, scope: !3882)
!3882 = distinct !DILexicalBlock(scope: !2749, file: !2, line: 1332, column: 13)
!3883 = !DILocation(line: 785, column: 12, scope: !2579, inlinedAt: !3881)
!3884 = !DILocation(line: 785, column: 12, scope: !2579, inlinedAt: !3881, atomGroup: 1, atomRank: 3)
!3885 = !DILocation(line: 1332, column: 48, scope: !3882, atomGroup: 328, atomRank: 2)
!3886 = !DILocation(line: 1332, column: 48, scope: !3882, atomGroup: 328, atomRank: 1)
!3887 = !DILocation(line: 0, scope: !2549, inlinedAt: !3888)
!3888 = distinct !DILocation(line: 1333, column: 17, scope: !3889)
!3889 = distinct !DILexicalBlock(scope: !3890, file: !2, line: 1333, column: 17)
!3890 = distinct !DILexicalBlock(scope: !3882, file: !2, line: 1332, column: 55)
!3891 = !DILocation(line: 770, column: 24, scope: !2549, inlinedAt: !3888)
!3892 = !DILocation(line: 0, scope: !2549, inlinedAt: !3893)
!3893 = distinct !DILocation(line: 1334, column: 21, scope: !3894)
!3894 = distinct !DILexicalBlock(scope: !3895, file: !2, line: 1334, column: 21)
!3895 = distinct !DILexicalBlock(scope: !3889, file: !2, line: 1333, column: 51)
!3896 = !DILocation(line: 1333, column: 17, scope: !3889, atomGroup: 329, atomRank: 1)
!3897 = !DILocation(line: 0, scope: !2589, inlinedAt: !3898)
!3898 = distinct !DILocation(line: 1335, column: 30, scope: !3899)
!3899 = distinct !DILexicalBlock(scope: !3894, file: !2, line: 1334, column: 55)
!3900 = !DILocation(line: 790, column: 12, scope: !2589, inlinedAt: !3898)
!3901 = !DILocation(line: 790, column: 12, scope: !2589, inlinedAt: !3898, atomGroup: 1, atomRank: 3)
!3902 = !DILocation(line: 1335, column: 68, scope: !3899, atomGroup: 331, atomRank: 3)
!3903 = !DILocation(line: 1335, column: 68, scope: !3899, atomGroup: 331, atomRank: 2)
!3904 = !DILocation(line: 1336, column: 17, scope: !3899)
!3905 = !DILocation(line: 0, scope: !2521, inlinedAt: !3906)
!3906 = distinct !DILocation(line: 1341, column: 18, scope: !2749)
!3907 = !DILocation(line: 757, column: 24, scope: !2521, inlinedAt: !3906)
!3908 = !DILocation(line: 757, column: 40, scope: !2521, inlinedAt: !3906, atomGroup: 1, atomRank: 2)
!3909 = !DILocation(line: 1342, column: 9, scope: !2749, atomGroup: 334, atomRank: 1)
!3910 = !DILocation(line: 0, scope: !2629, inlinedAt: !3911)
!3911 = distinct !DILocation(line: 1344, column: 18, scope: !2749)
!3912 = !DILocation(line: 810, column: 24, scope: !2629, inlinedAt: !3911)
!3913 = !DILocation(line: 810, column: 40, scope: !2629, inlinedAt: !3911, atomGroup: 1, atomRank: 2)
!3914 = !DILocation(line: 1345, column: 13, scope: !3915)
!3915 = distinct !DILexicalBlock(scope: !2749, file: !2, line: 1345, column: 13)
!3916 = !DILocation(line: 1345, column: 13, scope: !3915, atomGroup: 336, atomRank: 2)
!3917 = !DILocation(line: 1345, column: 13, scope: !3915, atomGroup: 336, atomRank: 1)
!3918 = !DILocation(line: 1346, column: 13, scope: !3919)
!3919 = distinct !DILexicalBlock(scope: !3915, file: !2, line: 1345, column: 43)
!3920 = !DILocation(line: 1347, column: 13, scope: !3919)
!3921 = !DILocation(line: 1349, column: 9, scope: !3919)
!3922 = !DILocation(line: 0, scope: !2629, inlinedAt: !3923)
!3923 = distinct !DILocation(line: 1352, column: 18, scope: !2749)
!3924 = !DILocation(line: 810, column: 24, scope: !2629, inlinedAt: !3923)
!3925 = !DILocation(line: 810, column: 40, scope: !2629, inlinedAt: !3923, atomGroup: 1, atomRank: 2)
!3926 = !DILocation(line: 1353, column: 13, scope: !3927)
!3927 = distinct !DILexicalBlock(scope: !2749, file: !2, line: 1353, column: 13)
!3928 = !DILocation(line: 1353, column: 13, scope: !3927, atomGroup: 340, atomRank: 2)
!3929 = !DILocation(line: 1353, column: 13, scope: !3927, atomGroup: 340, atomRank: 1)
!3930 = !DILocation(line: 1354, column: 13, scope: !3931)
!3931 = distinct !DILexicalBlock(scope: !3927, file: !2, line: 1353, column: 43)
!3932 = !DILocation(line: 1355, column: 13, scope: !3931)
!3933 = !DILocation(line: 1357, column: 9, scope: !3931)
!3934 = !DILocation(line: 0, scope: !2629, inlinedAt: !3935)
!3935 = distinct !DILocation(line: 1360, column: 18, scope: !2749)
!3936 = !DILocation(line: 810, column: 24, scope: !2629, inlinedAt: !3935)
!3937 = !DILocation(line: 810, column: 40, scope: !2629, inlinedAt: !3935, atomGroup: 1, atomRank: 2)
!3938 = !DILocation(line: 1361, column: 13, scope: !3939)
!3939 = distinct !DILexicalBlock(scope: !2749, file: !2, line: 1361, column: 13)
!3940 = !DILocation(line: 1361, column: 13, scope: !3939, atomGroup: 344, atomRank: 2)
!3941 = !DILocation(line: 1361, column: 13, scope: !3939, atomGroup: 344, atomRank: 1)
!3942 = !DILocation(line: 1362, column: 13, scope: !3943)
!3943 = distinct !DILexicalBlock(scope: !3939, file: !2, line: 1361, column: 43)
!3944 = !DILocation(line: 1363, column: 13, scope: !3943)
!3945 = !DILocation(line: 1365, column: 9, scope: !3943)
!3946 = !DILocation(line: 0, scope: !2629, inlinedAt: !3947)
!3947 = distinct !DILocation(line: 1368, column: 18, scope: !2749)
!3948 = !DILocation(line: 810, column: 24, scope: !2629, inlinedAt: !3947)
!3949 = !DILocation(line: 810, column: 40, scope: !2629, inlinedAt: !3947, atomGroup: 1, atomRank: 2)
!3950 = !DILocation(line: 1369, column: 13, scope: !3951)
!3951 = distinct !DILexicalBlock(scope: !2749, file: !2, line: 1369, column: 13)
!3952 = !DILocation(line: 1369, column: 13, scope: !3951, atomGroup: 348, atomRank: 2)
!3953 = !DILocation(line: 1369, column: 13, scope: !3951, atomGroup: 348, atomRank: 1)
!3954 = !DILocation(line: 0, scope: !2629, inlinedAt: !3955)
!3955 = distinct !DILocation(line: 1374, column: 18, scope: !2749)
!3956 = !DILocation(line: 810, column: 24, scope: !2629, inlinedAt: !3955)
!3957 = !DILocation(line: 810, column: 40, scope: !2629, inlinedAt: !3955, atomGroup: 1, atomRank: 2)
!3958 = !DILocation(line: 1375, column: 13, scope: !3959)
!3959 = distinct !DILexicalBlock(scope: !2749, file: !2, line: 1375, column: 13)
!3960 = !DILocation(line: 1375, column: 13, scope: !3959, atomGroup: 352, atomRank: 2)
!3961 = !DILocation(line: 1375, column: 13, scope: !3959, atomGroup: 352, atomRank: 1)
!3962 = !DILocation(line: 0, scope: !2629, inlinedAt: !3963)
!3963 = distinct !DILocation(line: 1380, column: 18, scope: !2749)
!3964 = !DILocation(line: 810, column: 24, scope: !2629, inlinedAt: !3963)
!3965 = !DILocation(line: 810, column: 40, scope: !2629, inlinedAt: !3963, atomGroup: 1, atomRank: 2)
!3966 = !DILocation(line: 1381, column: 13, scope: !3967)
!3967 = distinct !DILexicalBlock(scope: !2749, file: !2, line: 1381, column: 13)
!3968 = !DILocation(line: 1381, column: 13, scope: !3967, atomGroup: 356, atomRank: 2)
!3969 = !DILocation(line: 1381, column: 13, scope: !3967, atomGroup: 356, atomRank: 1)
!3970 = !DILocation(line: 1382, column: 13, scope: !3971)
!3971 = distinct !DILexicalBlock(scope: !3967, file: !2, line: 1381, column: 43)
!3972 = !DILocation(line: 1383, column: 13, scope: !3971)
!3973 = !DILocation(line: 1385, column: 9, scope: !3971)
!3974 = !DILocation(line: 0, scope: !2629, inlinedAt: !3975)
!3975 = distinct !DILocation(line: 1388, column: 18, scope: !2749)
!3976 = !DILocation(line: 810, column: 24, scope: !2629, inlinedAt: !3975)
!3977 = !DILocation(line: 810, column: 40, scope: !2629, inlinedAt: !3975, atomGroup: 1, atomRank: 2)
!3978 = !DILocation(line: 1389, column: 13, scope: !3979)
!3979 = distinct !DILexicalBlock(scope: !2749, file: !2, line: 1389, column: 13)
!3980 = !DILocation(line: 1389, column: 13, scope: !3979, atomGroup: 360, atomRank: 2)
!3981 = !DILocation(line: 1389, column: 13, scope: !3979, atomGroup: 360, atomRank: 1)
!3982 = !DILocation(line: 1390, column: 13, scope: !3983)
!3983 = distinct !DILexicalBlock(scope: !3979, file: !2, line: 1389, column: 43)
!3984 = !DILocation(line: 1391, column: 13, scope: !3983)
!3985 = !DILocation(line: 1393, column: 9, scope: !3983)
!3986 = !DILocation(line: 875, column: 23, scope: !2724, atomGroup: 1, atomRank: 3)
!3987 = !DILocation(line: 875, column: 23, scope: !2724, atomGroup: 1, atomRank: 2)
!3988 = !DILocation(line: 1396, column: 19, scope: !2724, atomGroup: 364, atomRank: 2)
!3989 = !DILocation(line: 1396, column: 5, scope: !2724, atomGroup: 364, atomRank: 1)
!3990 = !DISubprogram(name: "Port_fabsf", scope: !2, file: !2, line: 33, type: !2396, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3991 = distinct !DISubprogram(name: "BtlInput_GetStickTurnFromFacing", scope: !2, file: !2, line: 1426, type: !3992, scopeLine: 1426, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !3994, keyInstructions: true)
!3992 = !DISubroutineType(types: !3993)
!3993 = !{!24, !139}
!3994 = !{!3995}
!3995 = !DILocalVariable(name: "chr", arg: 1, scope: !3991, file: !2, line: 1426, type: !139)
!3996 = !DILocation(line: 0, scope: !3991)
!3997 = !DILocalVariable(name: "chr", arg: 1, scope: !3998, file: !2, line: 1415, type: !139)
!3998 = distinct !DISubprogram(name: "BtlInput_GetStickAngle", scope: !2, file: !2, line: 1415, type: !3992, scopeLine: 1415, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !3999, keyInstructions: true)
!3999 = !{!3997, !4000, !4001}
!4000 = !DILocalVariable(name: "x", scope: !3998, file: !2, line: 1416, type: !24)
!4001 = !DILocalVariable(name: "y", scope: !3998, file: !2, line: 1417, type: !24)
!4002 = !DILocation(line: 0, scope: !3998, inlinedAt: !4003)
!4003 = distinct !DILocation(line: 1427, column: 30, scope: !3991)
!4004 = !DILocation(line: 1416, column: 24, scope: !3998, inlinedAt: !4003)
!4005 = !DILocation(line: 1416, column: 13, scope: !3998, inlinedAt: !4003, atomGroup: 1, atomRank: 2)
!4006 = !DILocation(line: 1417, column: 13, scope: !3998, inlinedAt: !4003)
!4007 = !DILocation(line: 1417, column: 13, scope: !3998, inlinedAt: !4003, atomGroup: 2, atomRank: 2)
!4008 = !DILocation(line: 1419, column: 9, scope: !4009, inlinedAt: !4003)
!4009 = distinct !DILexicalBlock(scope: !3998, file: !2, line: 1419, column: 9)
!4010 = !DILocation(line: 1419, column: 23, scope: !4009, inlinedAt: !4003, atomGroup: 3, atomRank: 2)
!4011 = !DILocation(line: 1419, column: 39, scope: !4009, inlinedAt: !4003, atomGroup: 3, atomRank: 1)
!4012 = !DILocation(line: 1419, column: 42, scope: !4009, inlinedAt: !4003)
!4013 = !DILocation(line: 1419, column: 56, scope: !4009, inlinedAt: !4003, atomGroup: 4, atomRank: 2)
!4014 = !DILocation(line: 1419, column: 39, scope: !4009, inlinedAt: !4003, atomGroup: 4, atomRank: 1)
!4015 = !DILocation(line: 1422, column: 27, scope: !3998, inlinedAt: !4003)
!4016 = !DILocation(line: 1422, column: 12, scope: !3998, inlinedAt: !4003, atomGroup: 6, atomRank: 2)
!4017 = !DILocation(line: 1422, column: 5, scope: !3998, inlinedAt: !4003, atomGroup: 6, atomRank: 1)
!4018 = !DILocation(line: 1427, column: 60, scope: !3991)
!4019 = !DILocation(line: 1427, column: 58, scope: !3991)
!4020 = !DILocation(line: 1427, column: 12, scope: !3991, atomGroup: 1, atomRank: 2)
!4021 = !DILocation(line: 1427, column: 5, scope: !3991, atomGroup: 1, atomRank: 1)
!4022 = !DISubprogram(name: "BtlChar_ClearFlag", scope: !2, file: !2, line: 37, type: !4023, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4023 = !DISubroutineType(types: !4024)
!4024 = !{null, !139, !29}
!4025 = distinct !DISubprogram(name: "BtlInput_GetStickX", scope: !2, file: !2, line: 1400, type: !3992, scopeLine: 1400, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !4026, keyInstructions: true)
!4026 = !{!4027}
!4027 = !DILocalVariable(name: "chr", arg: 1, scope: !4025, file: !2, line: 1400, type: !139)
!4028 = !DILocation(line: 0, scope: !4025)
!4029 = !DILocation(line: 1401, column: 23, scope: !4025)
!4030 = !DILocation(line: 1401, column: 12, scope: !4025, atomGroup: 1, atomRank: 2)
!4031 = !DILocation(line: 1401, column: 5, scope: !4025, atomGroup: 1, atomRank: 1)
!4032 = distinct !DISubprogram(name: "BtlInput_GetStickY", scope: !2, file: !2, line: 1405, type: !3992, scopeLine: 1405, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !4033, keyInstructions: true)
!4033 = !{!4034}
!4034 = !DILocalVariable(name: "chr", arg: 1, scope: !4032, file: !2, line: 1405, type: !139)
!4035 = !DILocation(line: 0, scope: !4032)
!4036 = !DILocation(line: 1406, column: 12, scope: !4032)
!4037 = !DILocation(line: 1406, column: 12, scope: !4032, atomGroup: 1, atomRank: 2)
!4038 = !DILocation(line: 1406, column: 5, scope: !4032, atomGroup: 1, atomRank: 1)
!4039 = distinct !DISubprogram(name: "BtlInput_GetStickLength", scope: !2, file: !2, line: 1410, type: !3992, scopeLine: 1410, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !4040, keyInstructions: true)
!4040 = !{!4041}
!4041 = !DILocalVariable(name: "chr", arg: 1, scope: !4039, file: !2, line: 1410, type: !139)
!4042 = !DILocation(line: 0, scope: !4039)
!4043 = !DILocation(line: 1411, column: 34, scope: !4039)
!4044 = !DILocation(line: 1411, column: 23, scope: !4039)
!4045 = !DILocation(line: 1411, column: 43, scope: !4039)
!4046 = !DILocation(line: 1411, column: 67, scope: !4039)
!4047 = !DILocation(line: 1411, column: 87, scope: !4039)
!4048 = !DILocation(line: 1411, column: 65, scope: !4039)
!4049 = !DILocation(line: 1411, column: 12, scope: !4039, atomGroup: 1, atomRank: 2)
!4050 = !DILocation(line: 1411, column: 5, scope: !4039, atomGroup: 1, atomRank: 1)
!4051 = !DILocation(line: 0, scope: !3998)
!4052 = !DILocation(line: 1416, column: 24, scope: !3998)
!4053 = !DILocation(line: 1416, column: 13, scope: !3998, atomGroup: 1, atomRank: 2)
!4054 = !DILocation(line: 1417, column: 13, scope: !3998)
!4055 = !DILocation(line: 1417, column: 13, scope: !3998, atomGroup: 2, atomRank: 2)
!4056 = !DILocation(line: 1419, column: 9, scope: !4009)
!4057 = !DILocation(line: 1419, column: 23, scope: !4009, atomGroup: 3, atomRank: 2)
!4058 = !DILocation(line: 1419, column: 39, scope: !4009, atomGroup: 3, atomRank: 1)
!4059 = !DILocation(line: 1419, column: 42, scope: !4009)
!4060 = !DILocation(line: 1419, column: 56, scope: !4009, atomGroup: 4, atomRank: 2)
!4061 = !DILocation(line: 1419, column: 39, scope: !4009, atomGroup: 4, atomRank: 1)
!4062 = !DILocation(line: 1422, column: 27, scope: !3998)
!4063 = !DILocation(line: 1422, column: 12, scope: !3998, atomGroup: 6, atomRank: 2)
!4064 = !DILocation(line: 1422, column: 5, scope: !3998, atomGroup: 6, atomRank: 1)
!4065 = !DILocation(line: 1423, column: 1, scope: !3998, atomGroup: 7, atomRank: 1)
!4066 = !DISubprogram(name: "BtlAct_GetFacingRelCam", scope: !2, file: !2, line: 38, type: !3992, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4067 = !DISubprogram(name: "BtlChar_GetCount", scope: !2, file: !2, line: 454, type: !1168, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
