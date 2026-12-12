; ModuleID = '/src/src/battle/btl_script.c'
source_filename = "/src/src/battle/btl_script.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BtlScriptWork = type { i32, i32, i32, [320 x i8], [52 x %struct.BtlScriptEvent], %struct.BtlScriptStart, i16, i16, float, %struct.BtlScriptCam, i32, %struct.BtlScriptTalk, [4 x i32], [8 x i8] }
%struct.BtlScriptEvent = type { i8 }
%struct.BtlScriptStart = type { i32, i32 }
%struct.BtlScriptCam = type { i32, i32, i32, i32, [9 x %struct.BtlScriptCamKey] }
%struct.BtlScriptCamKey = type { i32, float, [2 x i32], %struct.Vec4, %struct.Vec4 }
%struct.Vec4 = type { float, float, float, float }
%struct.BtlScriptTalk = type { [2 x %struct.BtlScriptWindow], [300 x %struct.BtlScriptSpeaker], [50 x %struct.BtlScriptRequest], i32 }
%struct.BtlScriptWindow = type { [72 x i8], i32, i32 }
%struct.BtlScriptSpeaker = type { i16, i16 }
%struct.BtlScriptRequest = type { i32, i32, %union.anon }
%union.anon = type { %struct.BtlScriptLine }
%struct.BtlScriptLine = type { i8, i8, i16, i32 }
%struct.List = type { i32, i32, %union.anon.0 }
%union.anon.0 = type { i32 }

@gBtlScript = external global %struct.BtlScriptWork, align 4
@gGscTaskList = external global %struct.List, align 4
@gSaveData = external local_unnamed_addr global i32, align 4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlScript_InitWork() local_unnamed_addr #0 !dbg !191 {
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), !196, !DIExpression(), !198)
  %1 = tail call ptr @memset(ptr noundef nonnull @gBtlScript, i32 noundef 0, i32 noundef 3040) #8, !dbg !199
  store i32 -1, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), align 4, !dbg !200
  store i16 -1, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 394), align 2, !dbg !201
  store i16 0, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 392), align 4, !dbg !202
    #dbg_value(i32 0, !197, !DIExpression(), !198)
  br label %2, !dbg !203

2:                                                ; preds = %2, %0
  %3 = phi i32 [ 0, %0 ], [ %21, %2 ]
    #dbg_value(i32 %3, !197, !DIExpression(), !198)
  %4 = getelementptr inbounds nuw %struct.BtlScriptSpeaker, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 1012), i32 %3, !dbg !204
  store i16 0, ptr addrspace(271) %4, align 4, !dbg !207
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 2, !dbg !208
  store i16 32767, ptr addrspace(271) %5, align 2, !dbg !209
    #dbg_value(i32 %3, !197, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !198)
  %6 = getelementptr inbounds nuw %struct.BtlScriptSpeaker, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 1012), i32 %3, !dbg !204
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 4, !dbg !204
  store i16 0, ptr addrspace(271) %7, align 4, !dbg !210
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 6, !dbg !208
  store i16 32767, ptr addrspace(271) %8, align 2, !dbg !211
    #dbg_value(i32 %3, !197, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !198)
  %9 = getelementptr inbounds nuw %struct.BtlScriptSpeaker, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 1012), i32 %3, !dbg !204
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 8, !dbg !204
  store i16 0, ptr addrspace(271) %10, align 4, !dbg !212
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 10, !dbg !208
  store i16 32767, ptr addrspace(271) %11, align 2, !dbg !213
    #dbg_value(i32 %3, !197, !DIExpression(DW_OP_plus_uconst, 3, DW_OP_stack_value), !198)
  %12 = getelementptr inbounds nuw %struct.BtlScriptSpeaker, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 1012), i32 %3, !dbg !204
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 12, !dbg !204
  store i16 0, ptr addrspace(271) %13, align 4, !dbg !214
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 14, !dbg !208
  store i16 32767, ptr addrspace(271) %14, align 2, !dbg !215
    #dbg_value(i32 %3, !197, !DIExpression(DW_OP_plus_uconst, 4, DW_OP_stack_value), !198)
  %15 = getelementptr inbounds nuw %struct.BtlScriptSpeaker, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 1012), i32 %3, !dbg !204
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 16, !dbg !204
  store i16 0, ptr addrspace(271) %16, align 4, !dbg !216
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 18, !dbg !208
  store i16 32767, ptr addrspace(271) %17, align 2, !dbg !217
    #dbg_value(i32 %3, !197, !DIExpression(DW_OP_plus_uconst, 5, DW_OP_stack_value), !198)
  %18 = getelementptr inbounds nuw %struct.BtlScriptSpeaker, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 1012), i32 %3, !dbg !204
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 20, !dbg !204
  store i16 0, ptr addrspace(271) %19, align 4, !dbg !218
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 22, !dbg !208
  store i16 32767, ptr addrspace(271) %20, align 2, !dbg !219
  %21 = add nuw nsw i32 %3, 6, !dbg !220
    #dbg_value(i32 %21, !197, !DIExpression(), !198)
  %22 = icmp eq i32 %21, 300, !dbg !221
  br i1 %22, label %23, label %2, !dbg !222, !llvm.loop !223

23:                                               ; preds = %2
  ret void, !dbg !226
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !227 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlScript_Init() local_unnamed_addr #0 !dbg !230 {
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), !196, !DIExpression(), !231)
  %1 = tail call ptr @memset(ptr noundef nonnull @gBtlScript, i32 noundef 0, i32 noundef 3040) #8, !dbg !233
  store i32 -1, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), align 4, !dbg !234
  store i16 -1, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 394), align 2, !dbg !235
  store i16 0, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 392), align 4, !dbg !236
    #dbg_value(i32 0, !197, !DIExpression(), !231)
  br label %2, !dbg !237

2:                                                ; preds = %2, %0
  %3 = phi i32 [ 0, %0 ], [ %21, %2 ]
    #dbg_value(i32 %3, !197, !DIExpression(), !231)
  %4 = getelementptr inbounds nuw %struct.BtlScriptSpeaker, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 1012), i32 %3, !dbg !238
  store i16 0, ptr addrspace(271) %4, align 4, !dbg !239
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 2, !dbg !240
  store i16 32767, ptr addrspace(271) %5, align 2, !dbg !241
    #dbg_value(i32 %3, !197, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !231)
  %6 = getelementptr inbounds nuw %struct.BtlScriptSpeaker, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 1012), i32 %3, !dbg !238
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 4, !dbg !238
  store i16 0, ptr addrspace(271) %7, align 4, !dbg !242
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 6, !dbg !240
  store i16 32767, ptr addrspace(271) %8, align 2, !dbg !243
    #dbg_value(i32 %3, !197, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !231)
  %9 = getelementptr inbounds nuw %struct.BtlScriptSpeaker, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 1012), i32 %3, !dbg !238
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 8, !dbg !238
  store i16 0, ptr addrspace(271) %10, align 4, !dbg !244
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 10, !dbg !240
  store i16 32767, ptr addrspace(271) %11, align 2, !dbg !245
    #dbg_value(i32 %3, !197, !DIExpression(DW_OP_plus_uconst, 3, DW_OP_stack_value), !231)
  %12 = getelementptr inbounds nuw %struct.BtlScriptSpeaker, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 1012), i32 %3, !dbg !238
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 12, !dbg !238
  store i16 0, ptr addrspace(271) %13, align 4, !dbg !246
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 14, !dbg !240
  store i16 32767, ptr addrspace(271) %14, align 2, !dbg !247
    #dbg_value(i32 %3, !197, !DIExpression(DW_OP_plus_uconst, 4, DW_OP_stack_value), !231)
  %15 = getelementptr inbounds nuw %struct.BtlScriptSpeaker, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 1012), i32 %3, !dbg !238
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 16, !dbg !238
  store i16 0, ptr addrspace(271) %16, align 4, !dbg !248
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 18, !dbg !240
  store i16 32767, ptr addrspace(271) %17, align 2, !dbg !249
    #dbg_value(i32 %3, !197, !DIExpression(DW_OP_plus_uconst, 5, DW_OP_stack_value), !231)
  %18 = getelementptr inbounds nuw %struct.BtlScriptSpeaker, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 1012), i32 %3, !dbg !238
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 20, !dbg !238
  store i16 0, ptr addrspace(271) %19, align 4, !dbg !250
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 22, !dbg !240
  store i16 32767, ptr addrspace(271) %20, align 2, !dbg !251
  %21 = add nuw nsw i32 %3, 6, !dbg !252
    #dbg_value(i32 %21, !197, !DIExpression(), !231)
  %22 = icmp eq i32 %21, 300, !dbg !253
  br i1 %22, label %23, label %2, !dbg !254, !llvm.loop !255

23:                                               ; preds = %2
  ret void, !dbg !258
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @BtlScript_Nop() local_unnamed_addr #3 !dbg !259 {
  ret void, !dbg !260
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlScript_ScanEvents(i32 noundef %0) local_unnamed_addr #0 !dbg !261 {
    #dbg_value(i32 %0, !265, !DIExpression(), !287)
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), !266, !DIExpression(), !287)
  %2 = tail call ptr @Gsc_FindFile(i32 noundef %0) #8, !dbg !288
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !289
    #dbg_value(ptr addrspace(271) %3, !267, !DIExpression(), !287)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 28, !dbg !290
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !290
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 4, !dbg !291
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !291
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 %7, !dbg !292
    #dbg_value(ptr addrspace(271) %8, !280, !DIExpression(), !287)
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 32, !dbg !293
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !293
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 4, !dbg !294
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !294
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 %12, !dbg !295
    #dbg_value(ptr addrspace(271) %13, !281, !DIExpression(), !287)
  %14 = load i32, ptr addrspace(271) %8, align 4, !dbg !296
  %15 = icmp eq i32 %14, 1128354631, !dbg !297
  br i1 %15, label %16, label %98, !dbg !298

16:                                               ; preds = %1, %89
  %17 = phi ptr addrspace(271) [ %95, %89 ], [ %8, %1 ]
    #dbg_value(ptr addrspace(271) %17, !280, !DIExpression(), !287)
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 12, !dbg !299
  %19 = load i32, ptr addrspace(271) %18, align 4, !dbg !301
    #dbg_value(i32 %19, !284, !DIExpression(), !287)
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 4, !dbg !302
  %21 = load i32, ptr addrspace(271) %20, align 4, !dbg !302
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 %21, !dbg !303
    #dbg_value(ptr addrspace(271) %22, !282, !DIExpression(), !287)
  %23 = icmp sgt i32 %19, 9999, !dbg !304
  br i1 %23, label %24, label %89, !dbg !306

24:                                               ; preds = %16
  %25 = getelementptr %struct.BtlScriptEvent, ptr addrspace(271) getelementptr (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 -9668), i32 %19, !dbg !307
    #dbg_value(ptr addrspace(271) %25, !283, !DIExpression(), !287)
  %26 = load i8, ptr addrspace(271) %25, align 1, !dbg !309
    #dbg_value(i32 4, !285, !DIExpression(), !287)
  %27 = icmp samesign ult i32 %19, 10051, !dbg !310
  br i1 %27, label %28, label %35, !dbg !312

28:                                               ; preds = %24
    #dbg_value(i32 3, !285, !DIExpression(), !287)
  %29 = icmp eq i32 %19, 10050, !dbg !313
  br i1 %29, label %35, label %30, !dbg !316

30:                                               ; preds = %28
  %31 = icmp samesign ult i32 %19, 10040, !dbg !317
  br i1 %31, label %32, label %35, !dbg !320

32:                                               ; preds = %30
  %33 = icmp samesign ugt i32 %19, 10029, !dbg !321
    #dbg_value(i1 %33, !285, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !287)
  %34 = select i1 %33, i8 2, i8 0, !dbg !323
  br label %35, !dbg !324

35:                                               ; preds = %30, %28, %32, %24
  %36 = phi i8 [ %34, %32 ], [ 8, %24 ], [ 6, %28 ], [ 4, %30 ], !dbg !325
    #dbg_value(i32 poison, !285, !DIExpression(), !287)
  %37 = and i8 %26, 32, !dbg !323
  %38 = or disjoint i8 %37, 1, !dbg !323
  %39 = or disjoint i8 %36, %38, !dbg !326
  store i8 %39, ptr addrspace(271) %25, align 1, !dbg !327
  br label %40, !dbg !328

40:                                               ; preds = %83, %35
  %41 = phi ptr addrspace(271) [ %22, %35 ], [ %86, %83 ], !dbg !329
    #dbg_value(ptr addrspace(271) %41, !282, !DIExpression(), !287)
  %42 = load i32, ptr addrspace(271) %41, align 4, !dbg !330
  %43 = and i32 %42, 15, !dbg !331
  switch i32 %43, label %83 [
    i32 0, label %87
    i32 1, label %44
  ], !dbg !332

44:                                               ; preds = %40
  %45 = lshr i32 %42, 16, !dbg !332
  %46 = trunc nuw i32 %45 to i16, !dbg !332
  switch i16 %46, label %83 [
    i16 1201, label %47
    i16 8, label %50
  ], !dbg !333

47:                                               ; preds = %44
  %48 = load i8, ptr addrspace(271) %25, align 1, !dbg !337
  %49 = or i8 %48, 16, !dbg !339
  br label %81, !dbg !340

50:                                               ; preds = %44
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 4, !dbg !341
  %52 = load i32, ptr addrspace(271) %51, align 4, !dbg !341
  %53 = lshr i32 %52, 8, !dbg !342
  %54 = getelementptr inbounds nuw i32, ptr addrspace(271) %13, i32 %53, !dbg !343
  %55 = load i32, ptr addrspace(271) %54, align 4, !dbg !344
    #dbg_value(i32 %55, !286, !DIExpression(), !287)
  %56 = load i8, ptr addrspace(271) %25, align 1, !dbg !345
  %57 = lshr i32 %55, 10, !dbg !345
  %58 = trunc i32 %57 to i8, !dbg !345
  %59 = and i8 %58, 32, !dbg !345
  %60 = and i8 %56, -33, !dbg !345
  %61 = or disjoint i8 %59, %60, !dbg !346
  store i8 %61, ptr addrspace(271) %25, align 1, !dbg !347
  %62 = and i32 %55, 4095, !dbg !348
  switch i32 %62, label %83 [
    i32 16, label %63
    i32 17, label %66
    i32 18, label %69
    i32 19, label %72
    i32 20, label %75
    i32 21, label %78
    i32 22, label %78
    i32 23, label %78
  ], !dbg !349

63:                                               ; preds = %50
  %64 = and i8 %61, 63, !dbg !350
  %65 = or disjoint i8 %64, 64, !dbg !352
  br label %81, !dbg !353

66:                                               ; preds = %50
  %67 = and i8 %61, 63, !dbg !354
  %68 = or disjoint i8 %67, 64, !dbg !355
  br label %81, !dbg !356

69:                                               ; preds = %50
  %70 = and i8 %61, 63, !dbg !357
  %71 = or disjoint i8 %70, 64, !dbg !358
  br label %81, !dbg !359

72:                                               ; preds = %50
  %73 = and i8 %61, 63, !dbg !360
  %74 = or disjoint i8 %73, 64, !dbg !361
  br label %81, !dbg !362

75:                                               ; preds = %50
  %76 = and i8 %61, 63, !dbg !363
  %77 = or disjoint i8 %76, 64, !dbg !364
  br label %81, !dbg !365

78:                                               ; preds = %50, %50, %50
  %79 = and i8 %61, 63, !dbg !366
  %80 = or disjoint i8 %79, -128, !dbg !367
  br label %81, !dbg !368

81:                                               ; preds = %63, %66, %69, %72, %75, %78, %47
  %82 = phi i8 [ %49, %47 ], [ %80, %78 ], [ %77, %75 ], [ %74, %72 ], [ %71, %69 ], [ %68, %66 ], [ %65, %63 ]
  store i8 %82, ptr addrspace(271) %25, align 1, !dbg !369
  br label %83, !dbg !370

83:                                               ; preds = %81, %40, %44, %50
  %84 = addrspacecast ptr addrspace(271) %41 to ptr, !dbg !370
  %85 = tail call ptr @Gsc_NextCommand(ptr noundef %84) #8, !dbg !371
  %86 = addrspacecast ptr %85 to ptr addrspace(271), !dbg !372
    #dbg_value(ptr addrspace(271) %86, !282, !DIExpression(), !287)
  br label %40, !dbg !328, !llvm.loop !373

87:                                               ; preds = %40
  %88 = load i32, ptr addrspace(271) %20, align 4, !dbg !375
  br label %89, !dbg !376

89:                                               ; preds = %87, %16
  %90 = phi i32 [ %88, %87 ], [ %21, %16 ], !dbg !375
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 16, !dbg !376
  %92 = getelementptr inbounds nuw i8, ptr addrspace(271) %91, i32 %90, !dbg !377
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 8, !dbg !378
  %94 = load i32, ptr addrspace(271) %93, align 4, !dbg !378
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %92, i32 %94, !dbg !379
    #dbg_value(ptr addrspace(271) %95, !280, !DIExpression(), !287)
  %96 = load i32, ptr addrspace(271) %95, align 4, !dbg !296
  %97 = icmp eq i32 %96, 1128354631, !dbg !380
  br i1 %97, label %16, label %98, !dbg !381, !llvm.loop !382

98:                                               ; preds = %89, %1
  ret void, !dbg !385
}

; Function Attrs: noimplicitfloat
declare !dbg !386 dso_local ptr @Gsc_FindFile(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !390 dso_local ptr @Gsc_NextCommand(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlScript_Restart() local_unnamed_addr #0 !dbg !394 {
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), !396, !DIExpression(), !397)
  store i32 0, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 384), align 4, !dbg !398
  store ptr addrspace(271) null, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 388), align 4, !dbg !399
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), !400, !DIExpression(), !403)
  store i32 0, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 3012), align 4, !dbg !405
  store ptr addrspace(271) null, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 848), align 4, !dbg !406
  store i16 0, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 392), align 4, !dbg !407
  store float 0.000000e+00, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 396), align 4, !dbg !408
  store i32 0, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 400), align 4, !dbg !409
  store i16 -1, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 394), align 2, !dbg !410
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), !411, !DIExpression(), !414)
  store ptr addrspace(271) null, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 3016), align 4, !dbg !416
  store ptr addrspace(271) null, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 3020), align 4, !dbg !417
  store ptr addrspace(271) null, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 3024), align 4, !dbg !418
  store ptr addrspace(271) null, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 3028), align 4, !dbg !419
  tail call void @Voice_Stop(i32 noundef 0) #8, !dbg !420
  tail call void @Voice_Stop(i32 noundef 1) #8, !dbg !421
  tail call void @StreamSe_Stop(i32 noundef 0) #8, !dbg !422
  tail call void @StreamSe_Stop(i32 noundef 1) #8, !dbg !423
  ret void, !dbg !424
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlScript_ResetView() local_unnamed_addr #0 !dbg !401 {
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), !400, !DIExpression(), !425)
  store i32 0, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 3012), align 4, !dbg !426
  store ptr addrspace(271) null, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 848), align 4, !dbg !427
  store i16 0, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 392), align 4, !dbg !428
  store float 0.000000e+00, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 396), align 4, !dbg !429
  store i32 0, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 400), align 4, !dbg !430
  store i16 -1, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 394), align 2, !dbg !431
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), !411, !DIExpression(), !432)
  store ptr addrspace(271) null, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 3016), align 4, !dbg !434
  store ptr addrspace(271) null, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 3020), align 4, !dbg !435
  store ptr addrspace(271) null, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 3024), align 4, !dbg !436
  store ptr addrspace(271) null, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 3028), align 4, !dbg !437
  tail call void @Voice_Stop(i32 noundef 0) #8, !dbg !438
  tail call void @Voice_Stop(i32 noundef 1) #8, !dbg !439
  tail call void @StreamSe_Stop(i32 noundef 0) #8, !dbg !440
  tail call void @StreamSe_Stop(i32 noundef 1) #8, !dbg !441
  ret void, !dbg !442
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlScript_Update() local_unnamed_addr #0 !dbg !443 {
  %1 = tail call i32 @BtlSeq_GetState() #8, !dbg !444
  %2 = icmp eq i32 %1, 3, !dbg !446
  br i1 %2, label %6, label %3, !dbg !447

3:                                                ; preds = %0
  %4 = tail call i32 @BtlSeq_GetState() #8, !dbg !448
  %5 = icmp eq i32 %4, 5, !dbg !449
  br i1 %5, label %6, label %7, !dbg !450

6:                                                ; preds = %3, %0
  tail call void @BtlScript_UpdateEvents() #9, !dbg !451
  br label %7, !dbg !453

7:                                                ; preds = %6, %3
  ret void, !dbg !454
}

; Function Attrs: noimplicitfloat
declare !dbg !455 dso_local i32 @BtlSeq_GetState() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlScript_UpdateEvents() local_unnamed_addr #0 !dbg !459 {
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), !460, !DIExpression(), !465)
    #dbg_value(i32 0, !464, !DIExpression(), !465)
  br label %1, !dbg !467

1:                                                ; preds = %40, %0
  %2 = phi i32 [ 0, %0 ], [ %41, %40 ]
    #dbg_value(i32 %2, !464, !DIExpression(), !465)
  %3 = getelementptr inbounds nuw ptr addrspace(271), ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 3016), i32 %2, !dbg !468
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 4, !dbg !471
    #dbg_value(ptr addrspace(271) %4, !463, !DIExpression(), !465)
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !472
  br i1 %5, label %40, label %6, !dbg !474

6:                                                ; preds = %1
  %7 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !475
    #dbg_value(ptr %7, !476, !DIExpression(), !490)
  %8 = getelementptr inbounds nuw i8, ptr %7, i64 4, !dbg !492
  %9 = load i32, ptr %8, align 4, !dbg !492
    #dbg_value(i32 %9, !493, !DIExpression(), !498)
  %10 = sext i32 %9 to i64, !dbg !500
  %11 = getelementptr inbounds %struct.BtlScriptSpeaker, ptr getelementptr inbounds nuw (i8, ptr @gBtlScript, i64 1012), i64 %10, !dbg !501
    #dbg_value(ptr %11, !484, !DIExpression(), !502)
    #dbg_value(ptr poison, !487, !DIExpression(), !502)
    #dbg_value(ptr poison, !489, !DIExpression(), !502)
    #dbg_value(ptr poison, !503, !DIExpression(), !510)
    #dbg_value(ptr poison, !508, !DIExpression(), !510)
    #dbg_value(ptr %11, !509, !DIExpression(), !510)
  %12 = load i16, ptr %11, align 4, !dbg !512
  %13 = sext i16 %12 to i32, !dbg !513
    #dbg_value(i32 %13, !482, !DIExpression(), !490)
  %14 = getelementptr inbounds nuw i8, ptr %11, i64 2, !dbg !514
  %15 = load i16, ptr %14, align 2, !dbg !514
  %16 = icmp eq i16 %15, 32767, !dbg !516
  br i1 %16, label %19, label %17, !dbg !517

17:                                               ; preds = %6
  %18 = tail call i32 @BtlCtrl_GetActiveMember(i32 noundef %13) #8, !dbg !518
  br label %19, !dbg !519

19:                                               ; preds = %17, %6
    #dbg_value(i32 poison, !483, !DIExpression(), !490)
  %20 = tail call i32 @Voice_IsStopped(i32 noundef %13) #8, !dbg !520
  %21 = icmp eq i32 %20, 0, !dbg !521
  br i1 %21, label %40, label %22, !dbg !522

22:                                               ; preds = %19
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 2, !dbg !523
  %24 = load i16, ptr addrspace(271) %23, align 2, !dbg !525
  %25 = add i16 %24, 10, !dbg !526
  store i16 %25, ptr addrspace(271) %23, align 2, !dbg !527
  %26 = icmp sgt i16 %25, 600, !dbg !528
  br i1 %26, label %27, label %40, !dbg !530

27:                                               ; preds = %22
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4, !dbg !531
  %29 = load i32, ptr addrspace(271) %28, align 4, !dbg !531
    #dbg_value(i32 %29, !533, !DIExpression(), !537)
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), !536, !DIExpression(), !537)
  %30 = load i16, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 394), align 2, !dbg !539
  %31 = sext i16 %30 to i32, !dbg !541
  %32 = icmp eq i32 %29, %31, !dbg !542
  br i1 %32, label %33, label %34, !dbg !543

33:                                               ; preds = %27
  store i16 -1, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 394), align 2, !dbg !544
  br label %34, !dbg !546

34:                                               ; preds = %33, %27
  store i16 0, ptr addrspace(271) %23, align 2, !dbg !547
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1, !dbg !548
  %36 = load i8, ptr addrspace(271) %35, align 1, !dbg !548
  %37 = icmp eq i8 %36, 0, !dbg !550
  br i1 %37, label %39, label %38, !dbg !551

38:                                               ; preds = %34
  store i8 0, ptr addrspace(271) %4, align 4, !dbg !552
  br label %39, !dbg !554

39:                                               ; preds = %38, %34
  store ptr addrspace(271) null, ptr addrspace(271) %3, align 4, !dbg !555
  br label %40, !dbg !556

40:                                               ; preds = %39, %22, %19, %1
  %41 = add nuw nsw i32 %2, 1, !dbg !557
    #dbg_value(i32 %41, !464, !DIExpression(), !465)
  %42 = icmp eq i32 %41, 4, !dbg !558
  br i1 %42, label %43, label %1, !dbg !559, !llvm.loop !560

43:                                               ; preds = %40
  tail call void @BtlScript_UpdateRequests() #9, !dbg !563
  tail call void @BtlScript_StartPending() #9, !dbg !564
  tail call void @BtlScript_UpdateHud() #9, !dbg !565
  ret void, !dbg !566
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlScript_UpdateView() local_unnamed_addr #0 !dbg !567 {
  %1 = alloca %struct.Vec4, align 4, !DIAssignID !589
    #dbg_assign(i1 poison, !575, !DIExpression(), !589, ptr %1, !DIExpression(), !590)
  %2 = alloca %struct.Vec4, align 4, !DIAssignID !591
    #dbg_assign(i1 poison, !576, !DIExpression(), !591, ptr %2, !DIExpression(), !590)
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), !569, !DIExpression(), !590)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 400), !570, !DIExpression(), !590)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #10, !dbg !592
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #10, !dbg !593
  %3 = load float, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 396), align 4, !dbg !594
  %4 = fcmp une float %3, 0.000000e+00, !dbg !596
  br i1 %4, label %5, label %7, !dbg !597

5:                                                ; preds = %0
  %6 = tail call i32 @BtlFacade_ShakeCamera(float noundef %3) #8, !dbg !598
  br label %7, !dbg !600

7:                                                ; preds = %5, %0
  %8 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 400), align 4, !dbg !601
  %9 = icmp eq i32 %8, 0, !dbg !603
  br i1 %9, label %47, label %10, !dbg !604

10:                                               ; preds = %7
  %11 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 408), align 4, !dbg !605
  %12 = getelementptr %struct.BtlScriptCamKey, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 416), i32 %11, !dbg !607
    #dbg_value(ptr addrspace(271) %12, !572, !DIExpression(), !590)
    #dbg_value(ptr addrspace(271) %12, !574, !DIExpression(DW_OP_plus_uconst, 48, DW_OP_stack_value), !590)
  %13 = icmp slt i32 %11, 8, !dbg !608
  br i1 %13, label %14, label %44, !dbg !610

14:                                               ; preds = %10
  %15 = getelementptr i8, ptr addrspace(271) %12, i32 48, !dbg !611
    #dbg_value(ptr addrspace(271) %15, !574, !DIExpression(), !590)
  %16 = load i32, ptr addrspace(271) %15, align 4, !dbg !612
  %17 = and i32 %16, 1, !dbg !613
  %18 = icmp eq i32 %17, 0, !dbg !614
  br i1 %18, label %44, label %19, !dbg !615

19:                                               ; preds = %14
  %20 = getelementptr i8, ptr addrspace(271) %12, i32 52, !dbg !616
  %21 = load float, ptr addrspace(271) %20, align 4, !dbg !616
  %22 = fmul float %21, 3.000000e+02, !dbg !618
  %23 = fptosi float %22 to i32, !dbg !619
    #dbg_value(i32 %23, !577, !DIExpression(), !590)
  %24 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 404), align 4, !dbg !620
  %25 = add nsw i32 %24, 10, !dbg !621
  store i32 %25, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 404), align 4, !dbg !622
  %26 = sitofp i32 %25 to float, !dbg !623
  %27 = sitofp i32 %23 to float, !dbg !624
  %28 = fdiv float %26, %27, !dbg !625
    #dbg_value(float %28, !578, !DIExpression(), !590)
  %29 = fcmp ogt float %28, 1.000000e+00, !dbg !626
  %30 = select i1 %29, float 1.000000e+00, float %28, !dbg !628
    #dbg_value(float %30, !578, !DIExpression(), !590)
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 64, !dbg !629
  %32 = addrspacecast ptr addrspace(271) %31 to ptr, !dbg !630
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 16, !dbg !631
  %34 = addrspacecast ptr addrspace(271) %33 to ptr, !dbg !632
  call void @Vec4_Sub(ptr noundef nonnull %1, ptr noundef %32, ptr noundef %34) #8, !dbg !633
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 80, !dbg !634
  %36 = addrspacecast ptr addrspace(271) %35 to ptr, !dbg !635
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 32, !dbg !636
  %38 = addrspacecast ptr addrspace(271) %37 to ptr, !dbg !637
  call void @Vec4_Sub(ptr noundef nonnull %2, ptr noundef %36, ptr noundef %38) #8, !dbg !638
  call void @Vec4_Scale(ptr noundef nonnull %1, ptr noundef nonnull %1, float noundef %30) #8, !dbg !639
  call void @Vec4_Scale(ptr noundef nonnull %2, ptr noundef nonnull %2, float noundef %30) #8, !dbg !640
  call void @Vec4_Add(ptr noundef nonnull %1, ptr noundef nonnull %1, ptr noundef %34) #8, !dbg !641
  call void @Vec4_Add(ptr noundef nonnull %2, ptr noundef nonnull %2, ptr noundef %38) #8, !dbg !642
  call void @BtlFacade_SetFixedCamera(ptr noundef nonnull %1, ptr noundef nonnull %2) #8, !dbg !643
  %39 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 404), align 4, !dbg !644
  %40 = icmp sgt i32 %39, %23, !dbg !646
  br i1 %40, label %41, label %47, !dbg !647

41:                                               ; preds = %19
  store i32 0, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 404), align 4, !dbg !648
  %42 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 408), align 4, !dbg !650
  %43 = add nsw i32 %42, 1, !dbg !651
  br label %45, !dbg !652

44:                                               ; preds = %14, %10
  store i32 0, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 400), align 4, !dbg !653
  store i32 0, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 404), align 4, !dbg !655
  br label %45

45:                                               ; preds = %41, %44
  %46 = phi i32 [ 0, %44 ], [ %43, %41 ]
  store i32 %46, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 408), align 4, !dbg !656
  br label %47, !dbg !657

47:                                               ; preds = %45, %19, %7
  %48 = load i16, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 394), align 2, !dbg !657
  %49 = icmp sgt i16 %48, -1, !dbg !658
  br i1 %49, label %50, label %71, !dbg !659

50:                                               ; preds = %47
  %51 = call i32 @Font_GetCmdCount() #8, !dbg !660
    #dbg_value(i32 %51, !579, !DIExpression(), !590)
  %52 = load i16, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 392), align 4, !dbg !661
  %53 = sext i16 %52 to i64, !dbg !662
    #dbg_value(i64 %53, !668, !DIExpression(), !670)
  %54 = getelementptr inbounds %struct.BtlScriptWindow, ptr getelementptr inbounds nuw (i8, ptr @gBtlScript, i64 852), i64 %53, !dbg !671
  %55 = addrspacecast ptr %54 to ptr addrspace(271), !dbg !672
    #dbg_value(ptr addrspace(271) %55, !580, !DIExpression(), !590)
  call void @Font_PushStyle() #8, !dbg !673
  call void @Font_SetStyle(ptr noundef nonnull %54) #8, !dbg !674
  %56 = load i16, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 394), align 2, !dbg !675
  %57 = sext i16 %56 to i32, !dbg !676
    #dbg_value(i32 %57, !677, !DIExpression(), !683)
  %58 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gBtlScript, i64 4), align 4, !dbg !685
    #dbg_value(ptr addrspace(271) %58, !682, !DIExpression(), !683)
  %59 = getelementptr i32, ptr addrspace(271) %58, i32 %57, !dbg !686
  %60 = getelementptr i8, ptr addrspace(271) %59, i32 4, !dbg !686
  %61 = load i32, ptr addrspace(271) %60, align 4, !dbg !686
  %62 = and i32 %61, -4, !dbg !687
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 %62, !dbg !688
  %64 = addrspacecast ptr addrspace(271) %63 to ptr, !dbg !689
    #dbg_value(ptr addrspace(271) poison, !582, !DIExpression(), !590)
    #dbg_value(ptr addrspace(271) poison, !583, !DIExpression(), !690)
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %55, i32 76, !dbg !691
  %66 = load i32, ptr addrspace(271) %65, align 4, !dbg !691
  %67 = call i32 @Font_GetHeight(ptr noundef %64) #8, !dbg !692
  %68 = sub nsw i32 %66, %67, !dbg !693
    #dbg_value(i32 %68, !587, !DIExpression(), !690)
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %55, i32 72, !dbg !694
  %70 = load i32, ptr addrspace(271) %69, align 4, !dbg !695
    #dbg_value(i32 %70, !588, !DIExpression(), !690)
  call void @Font_PrintAt(i32 noundef %70, i32 noundef %68, ptr noundef %64) #8, !dbg !696
  call void @Font_PopStyle() #8, !dbg !697
  call void @Font_Flush(i32 noundef %51) #8, !dbg !698
  br label %71, !dbg !699

71:                                               ; preds = %50, %47
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #10, !dbg !700
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #10, !dbg !700
  ret void, !dbg !701
}

; Function Attrs: noimplicitfloat
declare !dbg !702 dso_local i32 @BtlFacade_ShakeCamera(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !706 dso_local void @Vec4_Sub(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !710 dso_local void @Vec4_Scale(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !713 dso_local void @Vec4_Add(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !714 dso_local void @BtlFacade_SetFixedCamera(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !718 dso_local i32 @Font_GetCmdCount() local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local nonnull ptr @BtlScript_GetWindow(i32 noundef %0) local_unnamed_addr #3 !dbg !663 {
    #dbg_value(i32 %0, !668, !DIExpression(), !719)
  %2 = sext i32 %0 to i64, !dbg !720
  %3 = getelementptr inbounds %struct.BtlScriptWindow, ptr getelementptr inbounds nuw (i8, ptr @gBtlScript, i64 852), i64 %2, !dbg !721
  ret ptr %3, !dbg !722
}

; Function Attrs: noimplicitfloat
declare !dbg !723 dso_local void @Font_PushStyle() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !724 dso_local void @Font_SetStyle(ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @BtlScript_GetText(i32 noundef %0) local_unnamed_addr #4 !dbg !678 {
    #dbg_value(i32 %0, !677, !DIExpression(), !727)
  %2 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gBtlScript, i64 4), align 4, !dbg !728
    #dbg_value(ptr addrspace(271) %2, !682, !DIExpression(), !727)
  %3 = getelementptr i32, ptr addrspace(271) %2, i32 %0, !dbg !729
  %4 = getelementptr i8, ptr addrspace(271) %3, i32 4, !dbg !729
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !729
  %6 = and i32 %5, -4, !dbg !730
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 %6, !dbg !731
  %8 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !732
  ret ptr %8, !dbg !733
}

; Function Attrs: noimplicitfloat
declare !dbg !734 dso_local i32 @Font_GetHeight(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !737 dso_local void @Font_PrintAt(i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !740 dso_local void @Font_PopStyle() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !741 dso_local void @Font_Flush(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlScript_Free() local_unnamed_addr #0 !dbg !742 {
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), !744, !DIExpression(), !745)
  %1 = load ptr addrspace(271), ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 4), align 4, !dbg !746
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !748
  br i1 %2, label %5, label %3, !dbg !749

3:                                                ; preds = %0
  %4 = addrspacecast ptr addrspace(271) %1 to ptr, !dbg !750
  tail call void @Heap_Free(ptr noundef %4) #8, !dbg !752
  br label %5, !dbg !753

5:                                                ; preds = %3, %0
  %6 = load ptr addrspace(271), ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 8), align 4, !dbg !754
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !756
  br i1 %7, label %10, label %8, !dbg !757

8:                                                ; preds = %5
  %9 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !758
  tail call void @Heap_Free(ptr noundef %9) #8, !dbg !760
  br label %10, !dbg !761

10:                                               ; preds = %8, %5
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), !196, !DIExpression(), !762)
  %11 = tail call ptr @memset(ptr noundef nonnull @gBtlScript, i32 noundef 0, i32 noundef 3040) #8, !dbg !764
  store i32 -1, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), align 4, !dbg !765
  store i16 -1, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 394), align 2, !dbg !766
  store i16 0, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 392), align 4, !dbg !767
    #dbg_value(i32 0, !197, !DIExpression(), !762)
  br label %12, !dbg !768

12:                                               ; preds = %12, %10
  %13 = phi i32 [ 0, %10 ], [ %31, %12 ]
    #dbg_value(i32 %13, !197, !DIExpression(), !762)
  %14 = getelementptr inbounds nuw %struct.BtlScriptSpeaker, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 1012), i32 %13, !dbg !769
  store i16 0, ptr addrspace(271) %14, align 4, !dbg !770
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 2, !dbg !771
  store i16 32767, ptr addrspace(271) %15, align 2, !dbg !772
    #dbg_value(i32 %13, !197, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !762)
  %16 = getelementptr inbounds nuw %struct.BtlScriptSpeaker, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 1012), i32 %13, !dbg !769
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 4, !dbg !769
  store i16 0, ptr addrspace(271) %17, align 4, !dbg !773
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 6, !dbg !771
  store i16 32767, ptr addrspace(271) %18, align 2, !dbg !774
    #dbg_value(i32 %13, !197, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !762)
  %19 = getelementptr inbounds nuw %struct.BtlScriptSpeaker, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 1012), i32 %13, !dbg !769
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 8, !dbg !769
  store i16 0, ptr addrspace(271) %20, align 4, !dbg !775
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 10, !dbg !771
  store i16 32767, ptr addrspace(271) %21, align 2, !dbg !776
    #dbg_value(i32 %13, !197, !DIExpression(DW_OP_plus_uconst, 3, DW_OP_stack_value), !762)
  %22 = getelementptr inbounds nuw %struct.BtlScriptSpeaker, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 1012), i32 %13, !dbg !769
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 12, !dbg !769
  store i16 0, ptr addrspace(271) %23, align 4, !dbg !777
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 14, !dbg !771
  store i16 32767, ptr addrspace(271) %24, align 2, !dbg !778
    #dbg_value(i32 %13, !197, !DIExpression(DW_OP_plus_uconst, 4, DW_OP_stack_value), !762)
  %25 = getelementptr inbounds nuw %struct.BtlScriptSpeaker, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 1012), i32 %13, !dbg !769
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 16, !dbg !769
  store i16 0, ptr addrspace(271) %26, align 4, !dbg !779
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 18, !dbg !771
  store i16 32767, ptr addrspace(271) %27, align 2, !dbg !780
    #dbg_value(i32 %13, !197, !DIExpression(DW_OP_plus_uconst, 5, DW_OP_stack_value), !762)
  %28 = getelementptr inbounds nuw %struct.BtlScriptSpeaker, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 1012), i32 %13, !dbg !769
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 20, !dbg !769
  store i16 0, ptr addrspace(271) %29, align 4, !dbg !781
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 22, !dbg !771
  store i16 32767, ptr addrspace(271) %30, align 2, !dbg !782
  %31 = add nuw nsw i32 %13, 6, !dbg !783
    #dbg_value(i32 %31, !197, !DIExpression(), !762)
  %32 = icmp eq i32 %31, 300, !dbg !784
  br i1 %32, label %33, label %12, !dbg !785, !llvm.loop !786

33:                                               ; preds = %12
  ret void, !dbg !789
}

; Function Attrs: noimplicitfloat
declare !dbg !790 dso_local void @Heap_Free(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlScript_IsEventRunning() local_unnamed_addr #0 !dbg !792 {
    #dbg_value(i32 0, !795, !DIExpression(), !796)
  %1 = tail call ptr @List_GetHead(ptr noundef nonnull @gGscTaskList) #8, !dbg !797
    #dbg_value(ptr addrspace(271) poison, !794, !DIExpression(), !796)
  %2 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !798
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !799
  br i1 %3, label %15, label %4, !dbg !801

4:                                                ; preds = %0, %11
  %5 = phi ptr addrspace(271) [ %13, %11 ], [ %2, %0 ]
  %6 = phi ptr [ %12, %11 ], [ %1, %0 ]
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 16, !dbg !802
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !802
  %9 = add i32 %8, -10000, !dbg !805
  %10 = icmp ult i32 %9, 52, !dbg !805
  br i1 %10, label %15, label %11, !dbg !805

11:                                               ; preds = %4
  %12 = tail call ptr @List_GetNext(ptr noundef %6) #8, !dbg !806
    #dbg_value(ptr addrspace(271) poison, !794, !DIExpression(), !796)
  %13 = addrspacecast ptr %12 to ptr addrspace(271), !dbg !807
    #dbg_value(ptr addrspace(271) %13, !794, !DIExpression(), !796)
  %14 = icmp eq ptr addrspace(271) %13, null, !dbg !808
  br i1 %14, label %15, label %4, !dbg !809, !llvm.loop !810

15:                                               ; preds = %11, %4, %0
  %16 = phi i32 [ 0, %0 ], [ 1, %4 ], [ 0, %11 ], !dbg !796
    #dbg_value(i32 %16, !795, !DIExpression(), !796)
  ret i32 %16, !dbg !813
}

; Function Attrs: noimplicitfloat
declare !dbg !814 dso_local ptr @List_GetHead(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !830 dso_local ptr @List_GetNext(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlScript_AbortEvents() local_unnamed_addr #0 !dbg !833 {
  %1 = tail call ptr @List_GetHead(ptr noundef nonnull @gGscTaskList) #8, !dbg !836
    #dbg_value(ptr addrspace(271) poison, !835, !DIExpression(), !837)
  %2 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !838
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !839
  br i1 %3, label %18, label %4, !dbg !841

4:                                                ; preds = %0, %14
  %5 = phi ptr addrspace(271) [ %16, %14 ], [ %2, %0 ]
  %6 = phi ptr [ %15, %14 ], [ %1, %0 ]
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 16, !dbg !842
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !842
  %9 = add i32 %8, -10000, !dbg !845
  %10 = icmp ult i32 %9, 52, !dbg !845
  br i1 %10, label %11, label %14, !dbg !845

11:                                               ; preds = %4
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 12, !dbg !846
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !846
  tail call void @Gsc_AbortTask(i32 noundef %13) #8, !dbg !848
  br label %14, !dbg !849

14:                                               ; preds = %11, %4
  %15 = tail call ptr @List_GetNext(ptr noundef %6) #8, !dbg !850
    #dbg_value(ptr addrspace(271) poison, !835, !DIExpression(), !837)
  %16 = addrspacecast ptr %15 to ptr addrspace(271), !dbg !851
    #dbg_value(ptr addrspace(271) %16, !835, !DIExpression(), !837)
  %17 = icmp eq ptr addrspace(271) %16, null, !dbg !852
  br i1 %17, label %18, label %4, !dbg !853, !llvm.loop !854

18:                                               ; preds = %14, %0
  ret void, !dbg !857
}

; Function Attrs: noimplicitfloat
declare !dbg !858 dso_local void @Gsc_AbortTask(i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @BtlScript_SetStory(i32 noundef %0) local_unnamed_addr #5 !dbg !859 {
    #dbg_value(i32 %0, !861, !DIExpression(), !862)
  store i32 %0, ptr @gBtlScript, align 4, !dbg !863
  ret void, !dbg !864
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @BtlScript_GetStory() local_unnamed_addr #6 !dbg !865 {
  %1 = load i32, ptr @gBtlScript, align 4, !dbg !866
  ret i32 %1, !dbg !867
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlScript_RequestTextFile(i32 noundef %0) local_unnamed_addr #0 !dbg !868 {
    #dbg_value(i32 %0, !870, !DIExpression(), !871)
  %2 = tail call ptr addrspace(271) @File_Request(i32 noundef %0, ptr noundef null, i32 noundef 0) #8, !dbg !872
  store ptr addrspace(271) %2, ptr getelementptr inbounds nuw (i8, ptr @gBtlScript, i64 4), align 4, !dbg !873
  ret void, !dbg !874
}

; Function Attrs: noimplicitfloat
declare dso_local ptr @File_Request(i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlScript_RequestFile8(i32 noundef %0) local_unnamed_addr #0 !dbg !875 {
    #dbg_value(i32 %0, !877, !DIExpression(), !878)
  %2 = tail call ptr addrspace(271) @File_Request(i32 noundef %0, ptr noundef null, i32 noundef 0) #8, !dbg !879
  store ptr addrspace(271) %2, ptr getelementptr inbounds nuw (i8, ptr @gBtlScript, i64 8), align 4, !dbg !880
  ret void, !dbg !881
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @BtlScript_GetFile8Entry(i32 noundef %0) local_unnamed_addr #4 !dbg !882 {
    #dbg_value(i32 %0, !884, !DIExpression(), !886)
  %2 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gBtlScript, i64 8), align 4, !dbg !887
    #dbg_value(ptr addrspace(271) %2, !885, !DIExpression(), !886)
  %3 = getelementptr i32, ptr addrspace(271) %2, i32 %0, !dbg !888
  %4 = getelementptr i8, ptr addrspace(271) %3, i32 4, !dbg !888
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !888
  %6 = and i32 %5, -4, !dbg !889
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 %6, !dbg !890
  %8 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !891
  ret ptr %8, !dbg !892
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @BtlScript_SetText(i32 noundef %0, i32 noundef %1) local_unnamed_addr #5 !dbg !893 {
    #dbg_value(i32 %0, !897, !DIExpression(), !900)
    #dbg_value(i32 %1, !898, !DIExpression(), !900)
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), !899, !DIExpression(), !900)
  %3 = trunc i32 %0 to i16, !dbg !901
  store i16 %3, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 392), align 4, !dbg !902
  %4 = trunc i32 %1 to i16, !dbg !903
  store i16 %4, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 394), align 2, !dbg !904
  ret void, !dbg !905
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @BtlScript_ClearText(i32 noundef %0) local_unnamed_addr #7 !dbg !534 {
    #dbg_value(i32 %0, !533, !DIExpression(), !906)
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), !536, !DIExpression(), !906)
  %2 = load i16, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 394), align 2, !dbg !907
  %3 = sext i16 %2 to i32, !dbg !908
  %4 = icmp eq i32 %0, %3, !dbg !909
  br i1 %4, label %5, label %6, !dbg !910

5:                                                ; preds = %1
  store i16 -1, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 394), align 2, !dbg !911
  br label %6, !dbg !912

6:                                                ; preds = %5, %1
  ret void, !dbg !913
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @BtlScript_SetSpeaker(i32 noundef %0, i32 noundef %1) local_unnamed_addr #5 !dbg !914 {
    #dbg_value(i32 %0, !916, !DIExpression(), !921)
    #dbg_value(i32 %1, !917, !DIExpression(), !921)
  %3 = sext i32 %0 to i64, !dbg !922
  %4 = getelementptr inbounds %struct.BtlScriptSpeaker, ptr getelementptr inbounds nuw (i8, ptr @gBtlScript, i64 1012), i64 %3, !dbg !923
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !924
    #dbg_value(ptr addrspace(271) %5, !918, !DIExpression(), !921)
    #dbg_value(i32 %1, !920, !DIExpression(DW_OP_constu, 15, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !921)
  %6 = trunc i32 %1 to i16, !dbg !925
  %7 = lshr i16 %6, 15, !dbg !925
  store i16 %7, ptr addrspace(271) %5, align 2, !dbg !926
  %8 = and i16 %6, 4095, !dbg !927
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 2, !dbg !928
  store i16 %8, ptr addrspace(271) %9, align 2, !dbg !929
  ret void, !dbg !930
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local nonnull ptr @BtlScript_GetSpeaker(i32 noundef %0) local_unnamed_addr #3 !dbg !494 {
    #dbg_value(i32 %0, !493, !DIExpression(), !931)
  %2 = sext i32 %0 to i64, !dbg !932
  %3 = getelementptr inbounds %struct.BtlScriptSpeaker, ptr getelementptr inbounds nuw (i8, ptr @gBtlScript, i64 1012), i64 %2, !dbg !933
  ret ptr %3, !dbg !934
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @BtlScript_GetCurrentEvent() local_unnamed_addr #6 !dbg !935 {
  %1 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gBtlScript, i64 388), align 4, !dbg !939
  %2 = addrspacecast ptr addrspace(271) %1 to ptr, !dbg !940
  ret ptr %2, !dbg !941
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlScript_StopVoices() local_unnamed_addr #0 !dbg !412 {
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), !411, !DIExpression(), !942)
  store ptr addrspace(271) null, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 3016), align 4, !dbg !943
  store ptr addrspace(271) null, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 3020), align 4, !dbg !944
  store ptr addrspace(271) null, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 3024), align 4, !dbg !945
  store ptr addrspace(271) null, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 3028), align 4, !dbg !946
  tail call void @Voice_Stop(i32 noundef 0) #8, !dbg !947
  tail call void @Voice_Stop(i32 noundef 1) #8, !dbg !948
  tail call void @StreamSe_Stop(i32 noundef 0) #8, !dbg !949
  tail call void @StreamSe_Stop(i32 noundef 1) #8, !dbg !950
  ret void, !dbg !951
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlScript_IsTriggered(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !952 {
    #dbg_value(i32 %0, !956, !DIExpression(), !965)
    #dbg_value(i32 %1, !957, !DIExpression(), !965)
  %3 = lshr i32 %0, 15, !dbg !966
  %4 = and i32 %3, 1, !dbg !967
    #dbg_value(i32 %4, !958, !DIExpression(), !965)
    #dbg_value(i32 0, !959, !DIExpression(), !965)
  %5 = and i32 %0, 4095, !dbg !968
    #dbg_value(i32 %5, !960, !DIExpression(), !965)
  %6 = icmp eq i32 %0, 65535, !dbg !969
  br i1 %6, label %7, label %11, !dbg !970

7:                                                ; preds = %2
  %8 = tail call i32 @BtlFacade_IsWaitOff() #8, !dbg !971
  %9 = icmp ne i32 %8, 0, !dbg !974
  %10 = zext i1 %9 to i32, !dbg !975
  br label %42, !dbg !975

11:                                               ; preds = %2
  %12 = icmp eq i32 %1, 0, !dbg !976
  br i1 %12, label %40, label %13, !dbg !978

13:                                               ; preds = %11
  switch i32 %5, label %40 [
    i32 22, label %14
    i32 23, label %16
    i32 24, label %20
    i32 25, label %24
    i32 26, label %28
    i32 27, label %32
    i32 28, label %36
  ], !dbg !979

14:                                               ; preds = %13
  %15 = tail call i32 @BtlEvent_IsNew(i32 noundef %4, i32 noundef 22) #8, !dbg !980
    #dbg_value(i32 %15, !959, !DIExpression(), !965)
  br label %16, !dbg !981

16:                                               ; preds = %13, %14
  %17 = phi i32 [ %15, %14 ], [ 0, %13 ], !dbg !965
    #dbg_value(i32 %17, !959, !DIExpression(), !965)
  %18 = tail call i32 @BtlEvent_IsNew(i32 noundef %4, i32 noundef 23) #8, !dbg !982
  %19 = or i32 %18, %17, !dbg !983
    #dbg_value(i32 %19, !959, !DIExpression(), !965)
  br label %20, !dbg !984

20:                                               ; preds = %13, %16
  %21 = phi i32 [ %19, %16 ], [ 0, %13 ], !dbg !965
    #dbg_value(i32 %21, !959, !DIExpression(), !965)
  %22 = tail call i32 @BtlEvent_IsNew(i32 noundef %4, i32 noundef 24) #8, !dbg !985
  %23 = or i32 %22, %21, !dbg !986
    #dbg_value(i32 %23, !959, !DIExpression(), !965)
  br label %24, !dbg !987

24:                                               ; preds = %13, %20
  %25 = phi i32 [ %23, %20 ], [ 0, %13 ], !dbg !965
    #dbg_value(i32 %25, !959, !DIExpression(), !965)
  %26 = tail call i32 @BtlEvent_IsNew(i32 noundef %4, i32 noundef 25) #8, !dbg !988
  %27 = or i32 %26, %25, !dbg !989
    #dbg_value(i32 %27, !959, !DIExpression(), !965)
  br label %28, !dbg !990

28:                                               ; preds = %13, %24
  %29 = phi i32 [ %27, %24 ], [ 0, %13 ], !dbg !965
    #dbg_value(i32 %29, !959, !DIExpression(), !965)
  %30 = tail call i32 @BtlEvent_IsNew(i32 noundef %4, i32 noundef 26) #8, !dbg !991
  %31 = or i32 %30, %29, !dbg !992
    #dbg_value(i32 %31, !959, !DIExpression(), !965)
  br label %32, !dbg !993

32:                                               ; preds = %13, %28
  %33 = phi i32 [ %31, %28 ], [ 0, %13 ], !dbg !965
    #dbg_value(i32 %33, !959, !DIExpression(), !965)
  %34 = tail call i32 @BtlEvent_IsNew(i32 noundef %4, i32 noundef 27) #8, !dbg !994
  %35 = or i32 %34, %33, !dbg !995
    #dbg_value(i32 %35, !959, !DIExpression(), !965)
  br label %36, !dbg !996

36:                                               ; preds = %13, %32
  %37 = phi i32 [ %35, %32 ], [ 0, %13 ], !dbg !965
    #dbg_value(i32 %37, !959, !DIExpression(), !965)
  %38 = tail call i32 @BtlEvent_IsNew(i32 noundef %4, i32 noundef 28) #8, !dbg !997
  %39 = or i32 %38, %37, !dbg !998
    #dbg_value(i32 %39, !959, !DIExpression(), !965)
  br label %42, !dbg !999

40:                                               ; preds = %13, %11
    #dbg_label(!961, !1000)
  %41 = tail call i32 @BtlEvent_IsNew(i32 noundef %4, i32 noundef %5) #8, !dbg !1001
    #dbg_value(i32 %41, !959, !DIExpression(), !965)
  br label %42, !dbg !1002

42:                                               ; preds = %7, %36, %40
  %43 = phi i32 [ %39, %36 ], [ %10, %7 ], [ %41, %40 ], !dbg !965
    #dbg_value(i32 %43, !959, !DIExpression(), !965)
  ret i32 %43, !dbg !1003
}

; Function Attrs: noimplicitfloat
declare !dbg !1004 dso_local i32 @BtlFacade_IsWaitOff() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1005 dso_local i32 @BtlEvent_IsNew(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @BtlScript_GetVoiceFile(i32 noundef %0) local_unnamed_addr #4 !dbg !1007 {
    #dbg_value(i32 %0, !1011, !DIExpression(), !1013)
    #dbg_value(i32 3400, !1012, !DIExpression(), !1013)
  %2 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !1014
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 5640, !dbg !1016
  %4 = load i32, ptr addrspace(271) %3, align 8, !dbg !1016
  %5 = and i32 %4, 1, !dbg !1017
  %6 = icmp eq i32 %5, 0, !dbg !1018
  %7 = select i1 %6, i32 3400, i32 18400, !dbg !1019
    #dbg_value(i32 %7, !1012, !DIExpression(), !1013)
  %8 = load i32, ptr @gBtlScript, align 4, !dbg !1020
  %9 = mul nsw i32 %8, 300, !dbg !1022
  %10 = add i32 %9, %0, !dbg !1023
  %11 = add i32 %10, %7, !dbg !1024
  ret i32 %11, !dbg !1025
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @BtlScript_AddLine(i32 noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #7 !dbg !1026 {
    #dbg_value(i32 %0, !1030, !DIExpression(), !1037)
    #dbg_value(i32 %1, !1031, !DIExpression(), !1037)
    #dbg_value(i32 %2, !1032, !DIExpression(), !1037)
    #dbg_value(ptr addrspace(271) poison, !1033, !DIExpression(), !1037)
  %4 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @gBtlScript, i64 852) to ptr addrspace(271)), i32 2160), align 4, !dbg !1038
  %5 = getelementptr inbounds %struct.BtlScriptRequest, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @gBtlScript, i64 852) to ptr addrspace(271)), i32 1360), i32 %4, !dbg !1039
    #dbg_value(ptr addrspace(271) %5, !1035, !DIExpression(), !1037)
    #dbg_value(i32 1, !1036, !DIExpression(), !1037)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 4, !dbg !1040
  store i32 %0, ptr addrspace(271) %6, align 4, !dbg !1041
  store i32 1, ptr addrspace(271) %5, align 4, !dbg !1042
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 8, !dbg !1043
  store i8 1, ptr addrspace(271) %7, align 4, !dbg !1044
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 12, !dbg !1045
  store i32 %1, ptr addrspace(271) %8, align 4, !dbg !1046
  %9 = trunc i32 %2 to i8, !dbg !1047
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 9, !dbg !1048
  store i8 %9, ptr addrspace(271) %10, align 1, !dbg !1049
  %11 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @gBtlScript, i64 852) to ptr addrspace(271)), i32 2160), align 4, !dbg !1050
  %12 = add nsw i32 %11, 1, !dbg !1051
  store i32 %12, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @gBtlScript, i64 852) to ptr addrspace(271)), i32 2160), align 4, !dbg !1052
  ret void, !dbg !1053
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @BtlScript_AddEvent(i32 noundef %0, i32 noundef %1) local_unnamed_addr #7 !dbg !1054 {
    #dbg_value(i32 %0, !1056, !DIExpression(), !1061)
    #dbg_value(i32 %1, !1057, !DIExpression(), !1061)
    #dbg_value(ptr addrspace(271) poison, !1058, !DIExpression(), !1061)
  %3 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @gBtlScript, i64 852) to ptr addrspace(271)), i32 2160), align 4, !dbg !1062
  %4 = getelementptr inbounds %struct.BtlScriptRequest, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @gBtlScript, i64 852) to ptr addrspace(271)), i32 1360), i32 %3, !dbg !1063
    #dbg_value(ptr addrspace(271) %4, !1059, !DIExpression(), !1061)
    #dbg_value(ptr addrspace(271) getelementptr inbounds (i8, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @gBtlScript, i64 852) to ptr addrspace(271)), i32 -852), !1060, !DIExpression(), !1061)
  store i32 2, ptr addrspace(271) %4, align 4, !dbg !1064
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4, !dbg !1065
  store i32 %0, ptr addrspace(271) %5, align 4, !dbg !1066
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 8, !dbg !1067
  store i32 %1, ptr addrspace(271) %6, align 4, !dbg !1068
  %7 = getelementptr %struct.BtlScriptEvent, ptr addrspace(271) getelementptr (i8, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @gBtlScript, i64 852) to ptr addrspace(271)), i32 -10520), i32 %1, !dbg !1069
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 12, !dbg !1070
  store ptr addrspace(271) %7, ptr addrspace(271) %8, align 4, !dbg !1071
  %9 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @gBtlScript, i64 852) to ptr addrspace(271)), i32 2160), align 4, !dbg !1072
  %10 = add nsw i32 %9, 1, !dbg !1073
  store i32 %10, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @gBtlScript, i64 852) to ptr addrspace(271)), i32 2160), align 4, !dbg !1074
  ret void, !dbg !1075
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlScript_IsLineVoiceStopped(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !477 {
    #dbg_value(ptr %0, !476, !DIExpression(), !1076)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !1077
  %3 = load i32, ptr %2, align 4, !dbg !1077
    #dbg_value(i32 %3, !493, !DIExpression(), !1078)
  %4 = sext i32 %3 to i64, !dbg !1080
  %5 = getelementptr inbounds %struct.BtlScriptSpeaker, ptr getelementptr inbounds nuw (i8, ptr @gBtlScript, i64 1012), i64 %4, !dbg !1081
    #dbg_value(ptr %5, !484, !DIExpression(), !1082)
    #dbg_value(ptr poison, !487, !DIExpression(), !1082)
    #dbg_value(ptr poison, !489, !DIExpression(), !1082)
    #dbg_value(ptr poison, !503, !DIExpression(), !1083)
    #dbg_value(ptr poison, !508, !DIExpression(), !1083)
    #dbg_value(ptr %5, !509, !DIExpression(), !1083)
  %6 = load i16, ptr %5, align 4, !dbg !1085
  %7 = sext i16 %6 to i32, !dbg !1086
    #dbg_value(i32 %7, !482, !DIExpression(), !1076)
  %8 = getelementptr inbounds nuw i8, ptr %5, i64 2, !dbg !1087
  %9 = load i16, ptr %8, align 2, !dbg !1087
  %10 = icmp eq i16 %9, 32767, !dbg !1088
  br i1 %10, label %13, label %11, !dbg !1089

11:                                               ; preds = %1
  %12 = tail call i32 @BtlCtrl_GetActiveMember(i32 noundef %7) #8, !dbg !1090
  br label %13, !dbg !1091

13:                                               ; preds = %11, %1
    #dbg_value(i32 poison, !483, !DIExpression(), !1076)
  %14 = tail call i32 @Voice_IsStopped(i32 noundef %7) #8, !dbg !1092
  %15 = icmp ne i32 %14, 0, !dbg !1093
  %16 = zext i1 %15 to i32, !dbg !1094
  ret i32 %16, !dbg !1095
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlScript_GetSpeakerSlot(ptr noundef writeonly captures(none) initializes((0, 4)) %0, ptr noundef writeonly captures(none) initializes((0, 4)) %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #0 !dbg !504 {
    #dbg_value(ptr %0, !503, !DIExpression(), !1096)
    #dbg_value(ptr %1, !508, !DIExpression(), !1096)
    #dbg_value(ptr %2, !509, !DIExpression(), !1096)
  %4 = load i16, ptr %2, align 2, !dbg !1097
  %5 = sext i16 %4 to i32, !dbg !1098
  store i32 %5, ptr %0, align 4, !dbg !1099
  %6 = getelementptr inbounds nuw i8, ptr %2, i64 2, !dbg !1100
  %7 = load i16, ptr %6, align 2, !dbg !1100
  %8 = icmp eq i16 %7, 32767, !dbg !1101
  br i1 %8, label %16, label %9, !dbg !1102

9:                                                ; preds = %3
  %10 = load i16, ptr %2, align 2, !dbg !1103
  %11 = sext i16 %10 to i32, !dbg !1104
  %12 = tail call i32 @BtlCtrl_GetActiveMember(i32 noundef %11) #8, !dbg !1105
  %13 = load i16, ptr %6, align 2, !dbg !1106
  %14 = sext i16 %13 to i32, !dbg !1107
  %15 = icmp eq i32 %12, %14, !dbg !1108
  br i1 %15, label %17, label %16, !dbg !1109

16:                                               ; preds = %9, %3
  br label %17

17:                                               ; preds = %9, %16
  %18 = phi i32 [ 1, %16 ], [ 0, %9 ], !dbg !1110
  store i32 %18, ptr %1, align 4, !dbg !1110
  ret void, !dbg !1111
}

; Function Attrs: noimplicitfloat
declare !dbg !1112 dso_local i32 @Voice_IsStopped(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlScript_PlayLine(ptr noundef %0) local_unnamed_addr #0 !dbg !1114 {
    #dbg_value(ptr %0, !1118, !DIExpression(), !1124)
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), !1119, !DIExpression(), !1124)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !1125
  %3 = load i32, ptr %2, align 4, !dbg !1125
    #dbg_value(i32 %3, !493, !DIExpression(), !1126)
  %4 = sext i32 %3 to i64, !dbg !1128
  %5 = getelementptr inbounds %struct.BtlScriptSpeaker, ptr getelementptr inbounds nuw (i8, ptr @gBtlScript, i64 1012), i64 %4, !dbg !1129
    #dbg_value(ptr addrspace(271) poison, !1120, !DIExpression(), !1124)
    #dbg_value(i32 %3, !1011, !DIExpression(), !1130)
    #dbg_value(i32 3400, !1012, !DIExpression(), !1130)
  %6 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !1132
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 5640, !dbg !1133
  %8 = load i32, ptr addrspace(271) %7, align 8, !dbg !1133
  %9 = and i32 %8, 1, !dbg !1134
  %10 = icmp eq i32 %9, 0, !dbg !1135
  %11 = select i1 %10, i32 3400, i32 18400, !dbg !1136
    #dbg_value(i32 %11, !1012, !DIExpression(), !1130)
  %12 = load i32, ptr @gBtlScript, align 4, !dbg !1137
  %13 = mul nsw i32 %12, 300, !dbg !1139
  %14 = add i32 %13, %3, !dbg !1140
  %15 = add i32 %14, %11, !dbg !1141
    #dbg_value(i32 %15, !1121, !DIExpression(), !1124)
    #dbg_value(ptr poison, !503, !DIExpression(), !1142)
    #dbg_value(ptr poison, !508, !DIExpression(), !1142)
    #dbg_value(ptr %5, !509, !DIExpression(), !1142)
  %16 = load i16, ptr %5, align 4, !dbg !1144
  %17 = sext i16 %16 to i32, !dbg !1145
    #dbg_value(i32 %17, !1122, !DIExpression(), !1124)
  %18 = getelementptr inbounds nuw i8, ptr %5, i64 2, !dbg !1146
  %19 = load i16, ptr %18, align 2, !dbg !1146
  %20 = icmp eq i16 %19, 32767, !dbg !1147
  br i1 %20, label %26, label %21, !dbg !1148

21:                                               ; preds = %1
  %22 = tail call i32 @BtlCtrl_GetActiveMember(i32 noundef %17) #8, !dbg !1149
  %23 = load i16, ptr %18, align 2, !dbg !1150
  %24 = sext i16 %23 to i32, !dbg !1151
  %25 = icmp eq i32 %22, %24, !dbg !1152
  br i1 %25, label %27, label %26, !dbg !1153

26:                                               ; preds = %21, %1
  br label %27

27:                                               ; preds = %21, %26
  %28 = phi i32 [ 1, %26 ], [ 0, %21 ], !dbg !1154
    #dbg_value(i32 %28, !1123, !DIExpression(), !1124)
  %29 = shl nsw i32 %17, 3, !dbg !1155
  %30 = getelementptr i8, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 3016), i32 %29, !dbg !1155
  %31 = getelementptr ptr addrspace(271), ptr addrspace(271) %30, i32 %28, !dbg !1155
  %32 = load ptr addrspace(271), ptr addrspace(271) %31, align 4, !dbg !1155
  %33 = icmp eq ptr addrspace(271) %32, null, !dbg !1157
  br i1 %33, label %34, label %39, !dbg !1158

34:                                               ; preds = %27
  tail call void @Voice_PlayDefault(i32 noundef %17, i32 noundef %15) #8, !dbg !1159
  %35 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !1161
  store ptr addrspace(271) %35, ptr addrspace(271) %31, align 4, !dbg !1162
  %36 = load i32, ptr %2, align 4, !dbg !1163
    #dbg_value(i32 %28, !897, !DIExpression(), !1164)
    #dbg_value(i32 %36, !898, !DIExpression(), !1164)
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), !899, !DIExpression(), !1164)
  %37 = trunc nuw nsw i32 %28 to i16, !dbg !1166
  store i16 %37, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 392), align 4, !dbg !1167
  %38 = trunc i32 %36 to i16, !dbg !1168
  store i16 %38, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 394), align 2, !dbg !1169
  br label %39, !dbg !1170

39:                                               ; preds = %34, %27
  ret void, !dbg !1171
}

; Function Attrs: noimplicitfloat
declare !dbg !1172 dso_local void @Voice_PlayDefault(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1173 dso_local i32 @BtlCtrl_GetActiveMember(i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @BtlScript_IsLinePlaying(ptr noundef readnone captures(none) %0) local_unnamed_addr #6 !dbg !1174 {
    #dbg_value(ptr %0, !1176, !DIExpression(), !1179)
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), !1177, !DIExpression(), !1179)
    #dbg_value(i32 0, !1178, !DIExpression(), !1179)
  %2 = load ptr addrspace(271), ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 3016), align 4, !dbg !1180
  %3 = icmp ne ptr addrspace(271) %2, null, !dbg !1182
  %4 = load ptr addrspace(271), ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 3020), align 4
  %5 = icmp ne ptr addrspace(271) %4, null
  %6 = select i1 %3, i1 true, i1 %5
  %7 = load ptr addrspace(271), ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 3024), align 4
  %8 = icmp ne ptr addrspace(271) %7, null
  %9 = select i1 %6, i1 true, i1 %8
  %10 = load ptr addrspace(271), ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 3028), align 4
  %11 = icmp ne ptr addrspace(271) %10, null
  %12 = select i1 %9, i1 true, i1 %11, !dbg !1183
  %13 = zext i1 %12 to i32, !dbg !1183
    #dbg_value(i32 %13, !1178, !DIExpression(), !1179)
  ret i32 %13, !dbg !1184
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlScript_StartWaitEvents() local_unnamed_addr #0 !dbg !1185 {
    #dbg_value(i32 0, !1187, !DIExpression(), !1214)
  %1 = tail call ptr @Battle_GetEventWork() #8, !dbg !1215
  %2 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !1216
    #dbg_value(ptr addrspace(271) %2, !1188, !DIExpression(), !1214)
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), !1209, !DIExpression(), !1214)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 852), !1210, !DIExpression(), !1214)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 2212), !1211, !DIExpression(), !1214)
  %3 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 3012), align 4, !dbg !1217
  %4 = icmp sgt i32 %3, 0, !dbg !1219
  br i1 %4, label %5, label %30, !dbg !1220

5:                                                ; preds = %0
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 4
  br label %7, !dbg !1220

7:                                                ; preds = %5, %25
  %8 = phi i32 [ %3, %5 ], [ %26, %25 ]
  %9 = phi i32 [ 0, %5 ], [ %27, %25 ]
  %10 = phi ptr addrspace(271) [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 2212), %5 ], [ %28, %25 ]
    #dbg_value(i32 %9, !1187, !DIExpression(), !1214)
    #dbg_value(ptr addrspace(271) %10, !1211, !DIExpression(), !1214)
  %11 = load i32, ptr addrspace(271) %10, align 4, !dbg !1221
  %12 = icmp eq i32 %11, 2, !dbg !1224
  br i1 %12, label %13, label %25, !dbg !1225

13:                                               ; preds = %7
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 4, !dbg !1226
  %15 = load i32, ptr addrspace(271) %14, align 4, !dbg !1226
  %16 = icmp eq i32 %15, 65535, !dbg !1227
  br i1 %16, label %17, label %25, !dbg !1228

17:                                               ; preds = %13
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 384), !1212, !DIExpression(), !1214)
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 8, !dbg !1229
  %19 = load i64, ptr addrspace(271) %18, align 4, !dbg !1231
  store i64 %19, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 384), align 4, !dbg !1231
  %20 = load i32, ptr addrspace(271) %6, align 4, !dbg !1232
  tail call void @Gsc_KillTask(i32 noundef %20) #8, !dbg !1233
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), !400, !DIExpression(), !1234)
  store i32 0, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 3012), align 4, !dbg !1236
  store ptr addrspace(271) null, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 848), align 4, !dbg !1237
  store i16 0, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 392), align 4, !dbg !1238
  store float 0.000000e+00, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 396), align 4, !dbg !1239
  store i32 0, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 400), align 4, !dbg !1240
  store i16 -1, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 394), align 2, !dbg !1241
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), !411, !DIExpression(), !1242)
  store ptr addrspace(271) null, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 3016), align 4, !dbg !1244
  store ptr addrspace(271) null, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 3020), align 4, !dbg !1245
  store ptr addrspace(271) null, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 3024), align 4, !dbg !1246
  store ptr addrspace(271) null, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 3028), align 4, !dbg !1247
  tail call void @Voice_Stop(i32 noundef 0) #8, !dbg !1248
  tail call void @Voice_Stop(i32 noundef 1) #8, !dbg !1249
  tail call void @StreamSe_Stop(i32 noundef 0) #8, !dbg !1250
  tail call void @StreamSe_Stop(i32 noundef 1) #8, !dbg !1251
  %21 = load i32, ptr addrspace(271) %2, align 8, !dbg !1252
  %22 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 384), align 4, !dbg !1253
  %23 = tail call i32 @Gsc_StartAction(i32 noundef %21, i32 noundef %22) #8, !dbg !1254
  store i32 %23, ptr addrspace(271) %6, align 4, !dbg !1255
  %24 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 3012), align 4, !dbg !1217
  br label %25, !dbg !1256

25:                                               ; preds = %7, %13, %17
  %26 = phi i32 [ %8, %7 ], [ %8, %13 ], [ %24, %17 ], !dbg !1217
  %27 = add nuw nsw i32 %9, 1, !dbg !1257
    #dbg_value(i32 %27, !1187, !DIExpression(), !1214)
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 16, !dbg !1258
    #dbg_value(ptr addrspace(271) %28, !1211, !DIExpression(), !1214)
  %29 = icmp slt i32 %27, %26, !dbg !1259
  br i1 %29, label %7, label %30, !dbg !1260, !llvm.loop !1261

30:                                               ; preds = %25, %0
  ret void, !dbg !1264
}

; Function Attrs: noimplicitfloat
declare !dbg !1265 dso_local ptr @Battle_GetEventWork() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1269 dso_local void @Gsc_KillTask(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1270 dso_local i32 @Gsc_StartAction(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlScript_UpdateLines() local_unnamed_addr #0 !dbg !461 {
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), !460, !DIExpression(), !1271)
    #dbg_value(i32 0, !464, !DIExpression(), !1271)
  br label %1, !dbg !1272

1:                                                ; preds = %0, %40
  %2 = phi i32 [ 0, %0 ], [ %41, %40 ]
    #dbg_value(i32 %2, !464, !DIExpression(), !1271)
  %3 = getelementptr inbounds nuw ptr addrspace(271), ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 3016), i32 %2, !dbg !1273
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 4, !dbg !1274
    #dbg_value(ptr addrspace(271) %4, !463, !DIExpression(), !1271)
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !1275
  br i1 %5, label %40, label %6, !dbg !1276

6:                                                ; preds = %1
  %7 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !1277
    #dbg_value(ptr %7, !476, !DIExpression(), !1278)
  %8 = getelementptr inbounds nuw i8, ptr %7, i64 4, !dbg !1280
  %9 = load i32, ptr %8, align 4, !dbg !1280
    #dbg_value(i32 %9, !493, !DIExpression(), !1281)
  %10 = sext i32 %9 to i64, !dbg !1283
  %11 = getelementptr inbounds %struct.BtlScriptSpeaker, ptr getelementptr inbounds nuw (i8, ptr @gBtlScript, i64 1012), i64 %10, !dbg !1284
    #dbg_value(ptr %11, !484, !DIExpression(), !1285)
    #dbg_value(ptr poison, !487, !DIExpression(), !1285)
    #dbg_value(ptr poison, !489, !DIExpression(), !1285)
    #dbg_value(ptr poison, !503, !DIExpression(), !1286)
    #dbg_value(ptr poison, !508, !DIExpression(), !1286)
    #dbg_value(ptr %11, !509, !DIExpression(), !1286)
  %12 = load i16, ptr %11, align 4, !dbg !1288
  %13 = sext i16 %12 to i32, !dbg !1289
    #dbg_value(i32 %13, !482, !DIExpression(), !1278)
  %14 = getelementptr inbounds nuw i8, ptr %11, i64 2, !dbg !1290
  %15 = load i16, ptr %14, align 2, !dbg !1290
  %16 = icmp eq i16 %15, 32767, !dbg !1291
  br i1 %16, label %19, label %17, !dbg !1292

17:                                               ; preds = %6
  %18 = tail call i32 @BtlCtrl_GetActiveMember(i32 noundef %13) #8, !dbg !1293
  br label %19, !dbg !1294

19:                                               ; preds = %6, %17
    #dbg_value(i32 poison, !483, !DIExpression(), !1278)
  %20 = tail call i32 @Voice_IsStopped(i32 noundef %13) #8, !dbg !1295
  %21 = icmp eq i32 %20, 0, !dbg !1296
  br i1 %21, label %40, label %22, !dbg !1297

22:                                               ; preds = %19
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 2, !dbg !1298
  %24 = load i16, ptr addrspace(271) %23, align 2, !dbg !1299
  %25 = add i16 %24, 10, !dbg !1300
  store i16 %25, ptr addrspace(271) %23, align 2, !dbg !1301
  %26 = icmp sgt i16 %25, 600, !dbg !1302
  br i1 %26, label %27, label %40, !dbg !1303

27:                                               ; preds = %22
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4, !dbg !1304
  %29 = load i32, ptr addrspace(271) %28, align 4, !dbg !1304
    #dbg_value(i32 %29, !533, !DIExpression(), !1305)
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), !536, !DIExpression(), !1305)
  %30 = load i16, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 394), align 2, !dbg !1307
  %31 = sext i16 %30 to i32, !dbg !1308
  %32 = icmp eq i32 %29, %31, !dbg !1309
  br i1 %32, label %33, label %34, !dbg !1310

33:                                               ; preds = %27
  store i16 -1, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 394), align 2, !dbg !1311
  br label %34, !dbg !1312

34:                                               ; preds = %27, %33
  store i16 0, ptr addrspace(271) %23, align 2, !dbg !1313
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1, !dbg !1314
  %36 = load i8, ptr addrspace(271) %35, align 1, !dbg !1314
  %37 = icmp eq i8 %36, 0, !dbg !1315
  br i1 %37, label %39, label %38, !dbg !1316

38:                                               ; preds = %34
  store i8 0, ptr addrspace(271) %4, align 4, !dbg !1317
  br label %39, !dbg !1318

39:                                               ; preds = %38, %34
  store ptr addrspace(271) null, ptr addrspace(271) %3, align 4, !dbg !1319
  br label %40, !dbg !1320

40:                                               ; preds = %1, %19, %39, %22
  %41 = add nuw nsw i32 %2, 1, !dbg !1321
    #dbg_value(i32 %41, !464, !DIExpression(), !1271)
  %42 = icmp eq i32 %41, 4, !dbg !1322
  br i1 %42, label %43, label %1, !dbg !1323, !llvm.loop !1324

43:                                               ; preds = %40
  ret void, !dbg !1327
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlScript_UpdateRequests() local_unnamed_addr #0 !dbg !1328 {
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), !1330, !DIExpression(), !1337)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 852), !1331, !DIExpression(), !1337)
    #dbg_value(i32 0, !1335, !DIExpression(), !1337)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 2212), !1332, !DIExpression(), !1337)
  %1 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 3012), align 4, !dbg !1338
  %2 = icmp sgt i32 %1, 0, !dbg !1340
  br i1 %2, label %3, label %103, !dbg !1341

3:                                                ; preds = %0, %98
  %4 = phi ptr addrspace(271) [ %100, %98 ], [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 2212), %0 ]
  %5 = phi i32 [ %99, %98 ], [ 0, %0 ]
    #dbg_value(ptr addrspace(271) %4, !1332, !DIExpression(), !1337)
    #dbg_value(i32 %5, !1335, !DIExpression(), !1337)
  %6 = load i32, ptr addrspace(271) %4, align 4, !dbg !1342
    #dbg_value(i32 %6, !1336, !DIExpression(), !1337)
  switch i32 %6, label %98 [
    i32 1, label %7
    i32 2, label %75
  ], !dbg !1344

7:                                                ; preds = %3
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 8, !dbg !1345
    #dbg_value(ptr addrspace(271) %8, !1333, !DIExpression(), !1337)
  %9 = load i8, ptr addrspace(271) %8, align 4, !dbg !1347
  %10 = icmp eq i8 %9, 0, !dbg !1349
  br i1 %10, label %98, label %11, !dbg !1350

11:                                               ; preds = %7
  %12 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !1351
    #dbg_value(ptr %12, !1176, !DIExpression(), !1354)
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), !1177, !DIExpression(), !1354)
    #dbg_value(i32 0, !1178, !DIExpression(), !1354)
  %13 = load ptr addrspace(271), ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 3016), align 4, !dbg !1356
  %14 = icmp eq ptr addrspace(271) %13, null, !dbg !1357
  %15 = load ptr addrspace(271), ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 3020), align 4
  %16 = icmp eq ptr addrspace(271) %15, null
  %17 = select i1 %14, i1 %16, i1 false
  %18 = load ptr addrspace(271), ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 3024), align 4
  %19 = icmp eq ptr addrspace(271) %18, null
  %20 = select i1 %17, i1 %19, i1 false
  %21 = load ptr addrspace(271), ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 3028), align 4
  %22 = icmp eq ptr addrspace(271) %21, null
  %23 = select i1 %20, i1 %22, i1 false, !dbg !1358
    #dbg_value(i1 %23, !1178, !DIExpression(DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1354)
  br i1 %23, label %24, label %98, !dbg !1359

24:                                               ; preds = %11
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4, !dbg !1360
  %26 = load i32, ptr addrspace(271) %25, align 4, !dbg !1360
    #dbg_value(i32 %26, !956, !DIExpression(), !1361)
    #dbg_value(i32 0, !957, !DIExpression(), !1361)
    #dbg_value(i32 %26, !958, !DIExpression(DW_OP_constu, 15, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !1361)
    #dbg_value(i32 0, !959, !DIExpression(), !1361)
    #dbg_value(i32 %26, !960, !DIExpression(DW_OP_constu, 4095, DW_OP_and, DW_OP_stack_value), !1361)
  %27 = icmp eq i32 %26, 65535, !dbg !1363
  br i1 %27, label %28, label %30, !dbg !1364

28:                                               ; preds = %24
  %29 = tail call i32 @BtlFacade_IsWaitOff() #8, !dbg !1365
  br label %35, !dbg !1366

30:                                               ; preds = %24
  %31 = and i32 %26, 4095, !dbg !1367
    #dbg_value(i32 %31, !960, !DIExpression(), !1361)
  %32 = lshr i32 %26, 15, !dbg !1368
    #dbg_value(i32 %32, !958, !DIExpression(DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !1361)
  %33 = and i32 %32, 1, !dbg !1369
    #dbg_value(i32 %33, !958, !DIExpression(), !1361)
    #dbg_label(!961, !1370)
  %34 = tail call i32 @BtlEvent_IsNew(i32 noundef %33, i32 noundef %31) #8, !dbg !1371
    #dbg_value(i32 %34, !959, !DIExpression(), !1361)
  br label %35, !dbg !1372

35:                                               ; preds = %28, %30
  %36 = phi i32 [ %34, %30 ], [ %29, %28 ]
  %37 = icmp eq i32 %36, 0, !dbg !1373
    #dbg_value(i32 poison, !959, !DIExpression(), !1361)
  br i1 %37, label %98, label %38, !dbg !1374

38:                                               ; preds = %35
    #dbg_value(ptr %12, !1118, !DIExpression(), !1375)
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), !1119, !DIExpression(), !1375)
  %39 = getelementptr inbounds nuw i8, ptr %12, i64 4, !dbg !1378
  %40 = load i32, ptr %39, align 4, !dbg !1378
    #dbg_value(i32 %40, !493, !DIExpression(), !1379)
  %41 = sext i32 %40 to i64, !dbg !1381
  %42 = getelementptr inbounds %struct.BtlScriptSpeaker, ptr getelementptr inbounds nuw (i8, ptr @gBtlScript, i64 1012), i64 %41, !dbg !1382
    #dbg_value(ptr addrspace(271) poison, !1120, !DIExpression(), !1375)
    #dbg_value(i32 %40, !1011, !DIExpression(), !1383)
    #dbg_value(i32 3400, !1012, !DIExpression(), !1383)
  %43 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !1385
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 5640, !dbg !1386
  %45 = load i32, ptr addrspace(271) %44, align 8, !dbg !1386
  %46 = and i32 %45, 1, !dbg !1387
  %47 = icmp eq i32 %46, 0, !dbg !1388
  %48 = select i1 %47, i32 3400, i32 18400, !dbg !1389
    #dbg_value(i32 %48, !1012, !DIExpression(), !1383)
  %49 = load i32, ptr @gBtlScript, align 4, !dbg !1390
  %50 = mul nsw i32 %49, 300, !dbg !1392
  %51 = add i32 %50, %40, !dbg !1393
  %52 = add i32 %51, %48, !dbg !1394
    #dbg_value(i32 %52, !1121, !DIExpression(), !1375)
    #dbg_value(ptr poison, !503, !DIExpression(), !1395)
    #dbg_value(ptr poison, !508, !DIExpression(), !1395)
    #dbg_value(ptr %42, !509, !DIExpression(), !1395)
  %53 = load i16, ptr %42, align 4, !dbg !1397
  %54 = sext i16 %53 to i32, !dbg !1398
    #dbg_value(i32 %54, !1122, !DIExpression(), !1375)
  %55 = getelementptr inbounds nuw i8, ptr %42, i64 2, !dbg !1399
  %56 = load i16, ptr %55, align 2, !dbg !1399
  %57 = icmp eq i16 %56, 32767, !dbg !1400
  br i1 %57, label %63, label %58, !dbg !1401

58:                                               ; preds = %38
  %59 = tail call i32 @BtlCtrl_GetActiveMember(i32 noundef %54) #8, !dbg !1402
  %60 = load i16, ptr %55, align 2, !dbg !1403
  %61 = sext i16 %60 to i32, !dbg !1404
  %62 = icmp eq i32 %59, %61, !dbg !1405
  br i1 %62, label %64, label %63, !dbg !1406

63:                                               ; preds = %58, %38
  br label %64

64:                                               ; preds = %63, %58
  %65 = phi i32 [ 1, %63 ], [ 0, %58 ], !dbg !1407
    #dbg_value(i32 %65, !1123, !DIExpression(), !1375)
  %66 = shl nsw i32 %54, 3, !dbg !1408
  %67 = getelementptr i8, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 3016), i32 %66, !dbg !1408
  %68 = getelementptr ptr addrspace(271), ptr addrspace(271) %67, i32 %65, !dbg !1408
  %69 = load ptr addrspace(271), ptr addrspace(271) %68, align 4, !dbg !1408
  %70 = icmp eq ptr addrspace(271) %69, null, !dbg !1409
  br i1 %70, label %71, label %98, !dbg !1410

71:                                               ; preds = %64
  tail call void @Voice_PlayDefault(i32 noundef %54, i32 noundef %52) #8, !dbg !1411
  store ptr addrspace(271) %8, ptr addrspace(271) %68, align 4, !dbg !1412
  %72 = load i32, ptr %39, align 4, !dbg !1413
    #dbg_value(i32 %65, !897, !DIExpression(), !1414)
    #dbg_value(i32 %72, !898, !DIExpression(), !1414)
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), !899, !DIExpression(), !1414)
  %73 = trunc nuw nsw i32 %65 to i16, !dbg !1416
  store i16 %73, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 392), align 4, !dbg !1417
  %74 = trunc i32 %72 to i16, !dbg !1418
  store i16 %74, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 394), align 2, !dbg !1419
  br label %98, !dbg !1420

75:                                               ; preds = %3
    #dbg_value(ptr addrspace(271) %4, !1334, !DIExpression(DW_OP_plus_uconst, 8, DW_OP_stack_value), !1337)
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4, !dbg !1421
  %77 = load i32, ptr addrspace(271) %76, align 4, !dbg !1421
  %78 = tail call i32 @BtlScript_IsTriggered(i32 noundef %77, i32 noundef 1) #9, !dbg !1423
  %79 = icmp eq i32 %78, 0, !dbg !1424
  br i1 %79, label %98, label %80, !dbg !1425

80:                                               ; preds = %75
  %81 = load ptr addrspace(271), ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 848), align 4, !dbg !1426
  %82 = icmp eq ptr addrspace(271) %81, null, !dbg !1429
  br i1 %82, label %83, label %84, !dbg !1430

83:                                               ; preds = %80
  store ptr addrspace(271) %4, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 848), align 4, !dbg !1431
  br label %98, !dbg !1433

84:                                               ; preds = %80
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 12, !dbg !1434
  %86 = load ptr addrspace(271), ptr addrspace(271) %85, align 4, !dbg !1434
  %87 = load i8, ptr addrspace(271) %86, align 1, !dbg !1437
  %88 = lshr i8 %87, 1, !dbg !1437
  %89 = and i8 %88, 7, !dbg !1437
  %90 = add nsw i8 %89, -1, !dbg !1438
  %91 = icmp ult i8 %90, 4, !dbg !1438
  br i1 %91, label %92, label %93, !dbg !1438

92:                                               ; preds = %84
  store ptr addrspace(271) %4, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 848), align 4, !dbg !1439
  br label %93, !dbg !1441

93:                                               ; preds = %84, %92
  %94 = load i32, ptr addrspace(271) %76, align 4, !dbg !1442
  %95 = and i32 %94, 4095, !dbg !1443
  switch i32 %95, label %98 [
    i32 72, label %96
    i32 74, label %97
  ], !dbg !1444

96:                                               ; preds = %93
  store ptr addrspace(271) %4, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 848), align 4, !dbg !1445
  br label %98, !dbg !1447

97:                                               ; preds = %93
  store ptr addrspace(271) %4, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 848), align 4, !dbg !1448
  br label %98, !dbg !1449

98:                                               ; preds = %71, %64, %3, %11, %35, %7, %83, %93, %97, %96, %75
  %99 = add nuw nsw i32 %5, 1, !dbg !1450
    #dbg_value(i32 %99, !1335, !DIExpression(), !1337)
  %100 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 16, !dbg !1451
    #dbg_value(ptr addrspace(271) %100, !1332, !DIExpression(), !1337)
  %101 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 3012), align 4, !dbg !1338
  %102 = icmp slt i32 %99, %101, !dbg !1452
  br i1 %102, label %3, label %103, !dbg !1453, !llvm.loop !1454

103:                                              ; preds = %98, %0
  ret void, !dbg !1457
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlScript_StartPending() local_unnamed_addr #0 !dbg !1458 {
    #dbg_value(i32 0, !1460, !DIExpression(), !1473)
  %1 = tail call ptr @Battle_GetEventWork() #8, !dbg !1474
  %2 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !1475
    #dbg_value(ptr addrspace(271) %2, !1461, !DIExpression(), !1473)
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), !1462, !DIExpression(), !1473)
  %3 = load ptr addrspace(271), ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 848), align 4, !dbg !1476
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !1477
  br i1 %4, label %60, label %5, !dbg !1478

5:                                                ; preds = %0
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 12, !dbg !1479
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !1480
    #dbg_value(ptr addrspace(271) %7, !1463, !DIExpression(), !1473)
  %8 = load i8, ptr addrspace(271) %7, align 1, !dbg !1481
  %9 = and i8 %8, 16, !dbg !1482
  %10 = icmp eq i8 %9, 0, !dbg !1482
  br i1 %10, label %32, label %11, !dbg !1483

11:                                               ; preds = %5
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4, !dbg !1484
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !1484
  %14 = icmp eq i32 %13, 65535, !dbg !1485
  br i1 %14, label %51, label %15, !dbg !1486

15:                                               ; preds = %11
  %16 = and i32 %13, 4095, !dbg !1487
  switch i32 %16, label %17 [
    i32 34, label %51
    i32 73, label %51
  ], !dbg !1488

17:                                               ; preds = %15
  %18 = tail call i32 @BtlFacade_AreBothInterruptible() #8, !dbg !1489
    #dbg_value(i32 %18, !1465, !DIExpression(), !1473)
  br label %19, !dbg !1490

19:                                               ; preds = %34, %17
  %20 = phi i32 [ %18, %17 ], [ %38, %34 ], !dbg !1491
    #dbg_value(i32 %20, !1465, !DIExpression(), !1473)
    #dbg_label(!1466, !1492)
  %21 = icmp eq i32 %20, 0, !dbg !1493
  br i1 %21, label %60, label %22, !dbg !1495

22:                                               ; preds = %19
  %23 = tail call i32 @BtlCtrl_IsActiveDead(i32 noundef 0) #8, !dbg !1496
  %24 = icmp eq i32 %23, 0, !dbg !1499
  br i1 %24, label %25, label %51, !dbg !1500

25:                                               ; preds = %22
  %26 = tail call i32 @BtlCtrl_IsActiveDead(i32 noundef 1) #8, !dbg !1501
  %27 = icmp eq i32 %26, 0, !dbg !1503
  br i1 %27, label %28, label %51, !dbg !1504

28:                                               ; preds = %25
  %29 = load i8, ptr addrspace(271) %7, align 1, !dbg !1505
  %30 = and i8 %29, 32, !dbg !1507
  %31 = icmp eq i8 %30, 0, !dbg !1507
  br i1 %31, label %48, label %51, !dbg !1508

32:                                               ; preds = %5
  %33 = icmp ult i8 %8, 64, !dbg !1509
  br i1 %33, label %39, label %34, !dbg !1511

34:                                               ; preds = %32
  %35 = lshr i8 %8, 5, !dbg !1512
  %36 = and i8 %35, 1, !dbg !1512
  %37 = zext nneg i8 %36 to i32, !dbg !1514
  %38 = tail call i32 @BtlFacade_CanCharAct(i32 noundef %37) #8, !dbg !1515
    #dbg_value(i32 %38, !1465, !DIExpression(), !1473)
  br label %19, !dbg !1516

39:                                               ; preds = %32
  %40 = tail call i32 @BtlCtrl_IsActiveDead(i32 noundef 0) #8, !dbg !1517
  %41 = icmp eq i32 %40, 0, !dbg !1520
  br i1 %41, label %42, label %45, !dbg !1521

42:                                               ; preds = %39
  %43 = tail call i32 @BtlCtrl_IsActiveDead(i32 noundef 1) #8, !dbg !1522
  %44 = icmp eq i32 %43, 0, !dbg !1523
  br i1 %44, label %51, label %45, !dbg !1524

45:                                               ; preds = %42, %39
  %46 = tail call i32 @BtlFacade_AreBothInterruptible() #8, !dbg !1525
  %47 = icmp eq i32 %46, 0, !dbg !1528
    #dbg_value(i32 poison, !1460, !DIExpression(), !1473)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 384), !1464, !DIExpression(), !1473)
  br i1 %47, label %60, label %51, !dbg !1529

48:                                               ; preds = %28
  %49 = tail call i32 @BtlEvent_IsNew(i32 noundef 0, i32 noundef 80) #8, !dbg !1531
  %50 = icmp eq i32 %49, 0, !dbg !1533
    #dbg_value(i32 poison, !1460, !DIExpression(), !1473)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 384), !1464, !DIExpression(), !1473)
  br i1 %50, label %60, label %51, !dbg !1534

51:                                               ; preds = %45, %11, %22, %25, %28, %15, %15, %42, %48
  %52 = load ptr addrspace(271), ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 848), align 4, !dbg !1535
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 8, !dbg !1537
  %54 = load i64, ptr addrspace(271) %53, align 4, !dbg !1538
  store i64 %54, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 384), align 4, !dbg !1538
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 4, !dbg !1539
  %56 = load i32, ptr addrspace(271) %55, align 4, !dbg !1539
  tail call void @Gsc_KillTask(i32 noundef %56) #8, !dbg !1540
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), !400, !DIExpression(), !1541)
  store i32 0, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 3012), align 4, !dbg !1543
  store ptr addrspace(271) null, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 848), align 4, !dbg !1544
  store i16 0, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 392), align 4, !dbg !1545
  store float 0.000000e+00, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 396), align 4, !dbg !1546
  store i32 0, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 400), align 4, !dbg !1547
  store i16 -1, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 394), align 2, !dbg !1548
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), !411, !DIExpression(), !1549)
  store ptr addrspace(271) null, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 3016), align 4, !dbg !1551
  store ptr addrspace(271) null, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 3020), align 4, !dbg !1552
  store ptr addrspace(271) null, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 3024), align 4, !dbg !1553
  store ptr addrspace(271) null, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 3028), align 4, !dbg !1554
  tail call void @Voice_Stop(i32 noundef 0) #8, !dbg !1555
  tail call void @Voice_Stop(i32 noundef 1) #8, !dbg !1556
  tail call void @StreamSe_Stop(i32 noundef 0) #8, !dbg !1557
  tail call void @StreamSe_Stop(i32 noundef 1) #8, !dbg !1558
  %57 = load i32, ptr addrspace(271) %2, align 8, !dbg !1559
  %58 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 384), align 4, !dbg !1560
  %59 = tail call i32 @Gsc_StartAction(i32 noundef %57, i32 noundef %58) #8, !dbg !1561
  store i32 %59, ptr addrspace(271) %55, align 4, !dbg !1562
  br label %60, !dbg !1563

60:                                               ; preds = %45, %19, %48, %51, %0
  ret void, !dbg !1564
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlScript_UpdateHud() local_unnamed_addr #0 !dbg !1565 {
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), !1567, !DIExpression(), !1568)
  %1 = tail call i32 @Port_StoryActive() #8, !dbg !1569
  %2 = icmp eq i32 %1, 0, !dbg !1572
  br i1 %2, label %6, label %3, !dbg !1573

3:                                                ; preds = %0
  %4 = tail call i32 @Port_StoryR3Pressed() #8, !dbg !1574
  %5 = tail call i32 @Port_StoryEventCue(i32 noundef %4) #8, !dbg !1576
  tail call void @HudPrompt_HideCue() #8, !dbg !1577
  br label %31, !dbg !1578

6:                                                ; preds = %0
  %7 = tail call i32 @BtlEvent_IsNew(i32 noundef 0, i32 noundef 80) #8, !dbg !1579
  %8 = tail call i32 @Port_StoryEventCue(i32 noundef %7) #8, !dbg !1581
  %9 = icmp eq i32 %8, 0, !dbg !1582
  br i1 %9, label %12, label %10, !dbg !1583

10:                                               ; preds = %6
  tail call void @HudPrompt_ShowCue() #8, !dbg !1584
  %11 = tail call i32 @BtlFacade_CanCharAct(i32 noundef 0) #8, !dbg !1586
  tail call void @HudPrompt_SetCueDim(i32 noundef %11) #8, !dbg !1587
  br label %31, !dbg !1588

12:                                               ; preds = %6
  %13 = load ptr addrspace(271), ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 848), align 4, !dbg !1589
  %14 = icmp eq ptr addrspace(271) %13, null, !dbg !1591
  br i1 %14, label %30, label %15, !dbg !1592

15:                                               ; preds = %12
  %16 = tail call i32 @BtlCtrl_IsActiveDead(i32 noundef 0) #8, !dbg !1593
  %17 = icmp eq i32 %16, 0, !dbg !1596
  br i1 %17, label %18, label %30, !dbg !1597

18:                                               ; preds = %15
  %19 = tail call i32 @BtlCtrl_IsActiveDead(i32 noundef 1) #8, !dbg !1598
  %20 = icmp eq i32 %19, 0, !dbg !1599
  br i1 %20, label %21, label %30, !dbg !1600

21:                                               ; preds = %18
  %22 = load ptr addrspace(271), ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 848), align 4, !dbg !1601
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 12, !dbg !1604
  %24 = load ptr addrspace(271), ptr addrspace(271) %23, align 4, !dbg !1604
  %25 = load i8, ptr addrspace(271) %24, align 1, !dbg !1605
  %26 = and i8 %25, 32, !dbg !1606
  %27 = icmp eq i8 %26, 0, !dbg !1606
  br i1 %27, label %28, label %30, !dbg !1607

28:                                               ; preds = %21
  tail call void @HudPrompt_ShowCue() #8, !dbg !1608
  %29 = tail call i32 @BtlFacade_CanCharAct(i32 noundef 0) #8, !dbg !1610
  tail call void @HudPrompt_SetCueDim(i32 noundef %29) #8, !dbg !1611
  br label %31, !dbg !1612

30:                                               ; preds = %15, %18, %21, %12
  tail call void @HudPrompt_HideCue() #8, !dbg !1613
  br label %31, !dbg !1614

31:                                               ; preds = %30, %28, %10, %3
  ret void, !dbg !1615
}

; Function Attrs: noimplicitfloat
declare !dbg !1616 dso_local i32 @BtlFacade_AreBothInterruptible() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1617 dso_local i32 @BtlCtrl_IsActiveDead(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1618 dso_local i32 @BtlFacade_CanCharAct(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1619 dso_local i32 @Port_StoryActive() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1622 dso_local i32 @Port_StoryEventCue(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1623 dso_local i32 @Port_StoryR3Pressed() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1624 dso_local void @HudPrompt_HideCue() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1625 dso_local void @HudPrompt_ShowCue() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1626 dso_local void @HudPrompt_SetCueDim(i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @BtlScript_IsSlotBusy(i32 noundef %0, i32 noundef %1) local_unnamed_addr #6 !dbg !1627 {
    #dbg_value(i32 %0, !1629, !DIExpression(), !1631)
    #dbg_value(i32 %1, !1630, !DIExpression(), !1631)
  %3 = shl nsw i32 %0, 1, !dbg !1632
  %4 = add nsw i32 %3, %1, !dbg !1633
  %5 = sext i32 %4 to i64, !dbg !1634
  %6 = getelementptr inbounds ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gBtlScript, i64 3016), i64 %5, !dbg !1634
  %7 = load ptr addrspace(271), ptr %6, align 4, !dbg !1634
  %8 = icmp ne ptr addrspace(271) %7, null, !dbg !1635
  %9 = zext i1 %8 to i32, !dbg !1636
  ret i32 %9, !dbg !1637
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlScript_StopVoice(i32 noundef %0) local_unnamed_addr #0 !dbg !1638 {
    #dbg_value(i32 %0, !1640, !DIExpression(), !1641)
  %2 = shl nsw i32 %0, 1, !dbg !1642
  %3 = sext i32 %2 to i64, !dbg !1643
  %4 = getelementptr inbounds ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gBtlScript, i64 3016), i64 %3, !dbg !1643
  store ptr addrspace(271) null, ptr %4, align 4, !dbg !1644
  tail call void @Voice_Stop(i32 noundef %0) #8, !dbg !1645
  ret void, !dbg !1646
}

; Function Attrs: noimplicitfloat
declare !dbg !1647 dso_local void @Voice_Stop(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1648 dso_local void @StreamSe_Stop(i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @BtlScript_IsTextShown() local_unnamed_addr #6 !dbg !1649 {
  %1 = load i16, ptr getelementptr inbounds nuw (i8, ptr @gBtlScript, i64 394), align 2, !dbg !1650
  %2 = icmp sgt i16 %1, -1, !dbg !1651
  %3 = zext i1 %2 to i32, !dbg !1652
  ret i32 %3, !dbg !1653
}

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #6 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #7 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #8 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #9 = { nobuiltin noimplicitfloat "no-builtins" }
attributes #10 = { nounwind }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!183, !184, !185, !186, !187, !188, !189}
!llvm.ident = !{!190}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !2, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/src/battle/btl_script.c", directory: "/src")
!2 = !{!3, !17, !20, !21, !24, !26, !52, !57}
!3 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 32)
!4 = !DIDerivedType(tag: DW_TAG_typedef, name: "GscChunk", file: !5, line: 39, baseType: !6)
!5 = !DIFile(filename: "include/sys/gsc.h", directory: "/src")
!6 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "GscChunk", file: !5, line: 34, size: 128, elements: !7)
!7 = !{!8, !12, !13, !14}
!8 = !DIDerivedType(tag: DW_TAG_member, name: "tag", scope: !6, file: !5, line: 35, baseType: !9, size: 32)
!9 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !10, line: 18, baseType: !11)
!10 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!11 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!12 = !DIDerivedType(tag: DW_TAG_member, name: "headSize", scope: !6, file: !5, line: 36, baseType: !9, size: 32, offset: 32)
!13 = !DIDerivedType(tag: DW_TAG_member, name: "dataSize", scope: !6, file: !5, line: 37, baseType: !9, size: 32, offset: 64)
!14 = !DIDerivedType(tag: DW_TAG_member, name: "arg", scope: !6, file: !5, line: 38, baseType: !15, size: 32, offset: 96)
!15 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !10, line: 17, baseType: !16)
!16 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!17 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !18, size: 32)
!18 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !10, line: 14, baseType: !19)
!19 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!20 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !9, size: 32)
!21 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !22, size: 32)
!22 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !10, line: 16, baseType: !23)
!23 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!24 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !10, line: 21, baseType: !25)
!25 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!26 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !27, size: 32)
!27 = !DIDerivedType(tag: DW_TAG_typedef, name: "GscTask", file: !5, line: 80, baseType: !28)
!28 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "GscTask", file: !5, line: 67, size: 640, elements: !29)
!29 = !{!30, !38, !39, !40, !41, !42, !43, !44, !45, !46, !47, !48}
!30 = !DIDerivedType(tag: DW_TAG_member, name: "link", scope: !28, file: !5, line: 68, baseType: !31, size: 64)
!31 = !DIDerivedType(tag: DW_TAG_typedef, name: "ListNode", file: !32, line: 10, baseType: !33)
!32 = !DIFile(filename: "include/sys/list.h", directory: "/src")
!33 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ListNode", file: !32, line: 7, size: 64, elements: !34)
!34 = !{!35, !37}
!35 = !DIDerivedType(tag: DW_TAG_member, name: "prev", scope: !33, file: !32, line: 8, baseType: !36, size: 32)
!36 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !33, size: 32)
!37 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !33, file: !32, line: 9, baseType: !36, size: 32, offset: 32)
!38 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !28, file: !5, line: 69, baseType: !15, size: 32, offset: 64)
!39 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !28, file: !5, line: 70, baseType: !15, size: 32, offset: 96)
!40 = !DIDerivedType(tag: DW_TAG_member, name: "action", scope: !28, file: !5, line: 71, baseType: !15, size: 32, offset: 128)
!41 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !28, file: !5, line: 72, baseType: !3, size: 32, offset: 160)
!42 = !DIDerivedType(tag: DW_TAG_member, name: "pc", scope: !28, file: !5, line: 73, baseType: !20, size: 32, offset: 192)
!43 = !DIDerivedType(tag: DW_TAG_member, name: "operand", scope: !28, file: !5, line: 74, baseType: !20, size: 32, offset: 224)
!44 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !28, file: !5, line: 75, baseType: !15, size: 32, offset: 256)
!45 = !DIDerivedType(tag: DW_TAG_member, name: "time", scope: !28, file: !5, line: 76, baseType: !15, size: 32, offset: 288)
!46 = !DIDerivedType(tag: DW_TAG_member, name: "child", scope: !28, file: !5, line: 77, baseType: !15, size: 32, offset: 320)
!47 = !DIDerivedType(tag: DW_TAG_member, name: "abort", scope: !28, file: !5, line: 78, baseType: !15, size: 32, offset: 352)
!48 = !DIDerivedType(tag: DW_TAG_member, name: "work", scope: !28, file: !5, line: 79, baseType: !49, size: 256, offset: 384)
!49 = !DICompositeType(tag: DW_TAG_array_type, baseType: !18, size: 256, elements: !50)
!50 = !{!51}
!51 = !DISubrange(count: 32)
!52 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !53, size: 32)
!53 = !DISubroutineType(types: !54)
!54 = !{!55, !15, !56, !15}
!55 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!56 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!57 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !58, size: 32)
!58 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlScriptWork", file: !59, line: 111, baseType: !60)
!59 = !DIFile(filename: "include/battle/btl_script.h", directory: "/src")
!60 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlScriptWork", file: !59, line: 96, size: 24320, elements: !61)
!61 = !{!62, !63, !64, !65, !69, !81, !88, !91, !92, !93, !124, !145, !174, !179}
!62 = !DIDerivedType(tag: DW_TAG_member, name: "story", scope: !60, file: !59, line: 97, baseType: !15, size: 32)
!63 = !DIDerivedType(tag: DW_TAG_member, name: "textFile", scope: !60, file: !59, line: 98, baseType: !55, size: 32, offset: 32)
!64 = !DIDerivedType(tag: DW_TAG_member, name: "file8", scope: !60, file: !59, line: 99, baseType: !55, size: 32, offset: 64)
!65 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !60, file: !59, line: 100, baseType: !66, size: 2560, offset: 96)
!66 = !DICompositeType(tag: DW_TAG_array_type, baseType: !18, size: 2560, elements: !67)
!67 = !{!68}
!68 = !DISubrange(count: 320)
!69 = !DIDerivedType(tag: DW_TAG_member, name: "events", scope: !60, file: !59, line: 101, baseType: !70, size: 416, offset: 2656)
!70 = !DICompositeType(tag: DW_TAG_array_type, baseType: !71, size: 416, elements: !79)
!71 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlScriptEvent", file: !59, line: 25, baseType: !72)
!72 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlScriptEvent", file: !59, line: 19, size: 8, elements: !73)
!73 = !{!74, !75, !76, !77, !78}
!74 = !DIDerivedType(tag: DW_TAG_member, name: "present", scope: !72, file: !59, line: 20, baseType: !18, size: 1, flags: DIFlagBitField, extraData: i64 0)
!75 = !DIDerivedType(tag: DW_TAG_member, name: "group", scope: !72, file: !59, line: 21, baseType: !18, size: 3, offset: 1, flags: DIFlagBitField, extraData: i64 0)
!76 = !DIDerivedType(tag: DW_TAG_member, name: "cmd4B1", scope: !72, file: !59, line: 22, baseType: !18, size: 1, offset: 4, flags: DIFlagBitField, extraData: i64 0)
!77 = !DIDerivedType(tag: DW_TAG_member, name: "side", scope: !72, file: !59, line: 23, baseType: !18, size: 1, offset: 5, flags: DIFlagBitField, extraData: i64 0)
!78 = !DIDerivedType(tag: DW_TAG_member, name: "kind", scope: !72, file: !59, line: 24, baseType: !18, size: 2, offset: 6, flags: DIFlagBitField, extraData: i64 0)
!79 = !{!80}
!80 = !DISubrange(count: 52)
!81 = !DIDerivedType(tag: DW_TAG_member, name: "cur", scope: !60, file: !59, line: 102, baseType: !82, size: 64, offset: 3072)
!82 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlScriptStart", file: !59, line: 75, baseType: !83)
!83 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlScriptStart", file: !59, line: 72, size: 64, elements: !84)
!84 = !{!85, !86}
!85 = !DIDerivedType(tag: DW_TAG_member, name: "action", scope: !83, file: !59, line: 73, baseType: !15, size: 32)
!86 = !DIDerivedType(tag: DW_TAG_member, name: "event", scope: !83, file: !59, line: 74, baseType: !87, size: 32, offset: 32)
!87 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !71, size: 32)
!88 = !DIDerivedType(tag: DW_TAG_member, name: "textWindow", scope: !60, file: !59, line: 103, baseType: !89, size: 16, offset: 3136)
!89 = !DIDerivedType(tag: DW_TAG_typedef, name: "s16", file: !10, line: 15, baseType: !90)
!90 = !DIBasicType(name: "short", size: 16, encoding: DW_ATE_signed)
!91 = !DIDerivedType(tag: DW_TAG_member, name: "textId", scope: !60, file: !59, line: 104, baseType: !89, size: 16, offset: 3152)
!92 = !DIDerivedType(tag: DW_TAG_member, name: "shakeTime", scope: !60, file: !59, line: 105, baseType: !24, size: 32, offset: 3168)
!93 = !DIDerivedType(tag: DW_TAG_member, name: "cam", scope: !60, file: !59, line: 106, baseType: !94, size: 3584, offset: 3200)
!94 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlScriptCam", file: !59, line: 43, baseType: !95)
!95 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlScriptCam", file: !59, line: 37, size: 3584, elements: !96)
!96 = !{!97, !98, !99, !100, !101}
!97 = !DIDerivedType(tag: DW_TAG_member, name: "active", scope: !95, file: !59, line: 38, baseType: !15, size: 32)
!98 = !DIDerivedType(tag: DW_TAG_member, name: "time", scope: !95, file: !59, line: 39, baseType: !15, size: 32, offset: 32)
!99 = !DIDerivedType(tag: DW_TAG_member, name: "index", scope: !95, file: !59, line: 40, baseType: !15, size: 32, offset: 64)
!100 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !95, file: !59, line: 41, baseType: !15, size: 32, offset: 96)
!101 = !DIDerivedType(tag: DW_TAG_member, name: "key", scope: !95, file: !59, line: 42, baseType: !102, size: 3456, offset: 128)
!102 = !DICompositeType(tag: DW_TAG_array_type, baseType: !103, size: 3456, elements: !122)
!103 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlScriptCamKey", file: !59, line: 34, baseType: !104)
!104 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlScriptCamKey", file: !59, line: 28, size: 384, elements: !105)
!105 = !{!106, !107, !108, !112, !121}
!106 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !104, file: !59, line: 29, baseType: !15, size: 32)
!107 = !DIDerivedType(tag: DW_TAG_member, name: "time", scope: !104, file: !59, line: 30, baseType: !24, size: 32, offset: 32)
!108 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !104, file: !59, line: 31, baseType: !109, size: 64, offset: 64)
!109 = !DICompositeType(tag: DW_TAG_array_type, baseType: !15, size: 64, elements: !110)
!110 = !{!111}
!111 = !DISubrange(count: 2)
!112 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !104, file: !59, line: 32, baseType: !113, size: 128, offset: 128)
!113 = !DIDerivedType(tag: DW_TAG_typedef, name: "Vec4", file: !114, line: 13, baseType: !115)
!114 = !DIFile(filename: "include/sys/math3d.h", directory: "/src")
!115 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Vec4", file: !114, line: 8, size: 128, elements: !116)
!116 = !{!117, !118, !119, !120}
!117 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !115, file: !114, line: 9, baseType: !25, size: 32)
!118 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !115, file: !114, line: 10, baseType: !25, size: 32, offset: 32)
!119 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !115, file: !114, line: 11, baseType: !25, size: 32, offset: 64)
!120 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !115, file: !114, line: 12, baseType: !25, size: 32, offset: 96)
!121 = !DIDerivedType(tag: DW_TAG_member, name: "rot", scope: !104, file: !59, line: 33, baseType: !113, size: 128, offset: 256)
!122 = !{!123}
!123 = !DISubrange(count: 9)
!124 = !DIDerivedType(tag: DW_TAG_member, name: "pending", scope: !60, file: !59, line: 107, baseType: !125, size: 32, offset: 6784)
!125 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !126, size: 32)
!126 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlScriptRequest", file: !59, line: 85, baseType: !127)
!127 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlScriptRequest", file: !59, line: 78, size: 128, elements: !128)
!128 = !{!129, !130, !131}
!129 = !DIDerivedType(tag: DW_TAG_member, name: "kind", scope: !127, file: !59, line: 79, baseType: !15, size: 32)
!130 = !DIDerivedType(tag: DW_TAG_member, name: "trigger", scope: !127, file: !59, line: 80, baseType: !15, size: 32, offset: 32)
!131 = !DIDerivedType(tag: DW_TAG_member, name: "u", scope: !127, file: !59, line: 84, baseType: !132, size: 64, offset: 64)
!132 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !127, file: !59, line: 81, size: 64, elements: !133)
!133 = !{!134, !144}
!134 = !DIDerivedType(tag: DW_TAG_member, name: "line", scope: !132, file: !59, line: 82, baseType: !135, size: 64)
!135 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlScriptLine", file: !59, line: 69, baseType: !136)
!136 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlScriptLine", file: !59, line: 64, size: 64, elements: !137)
!137 = !{!138, !141, !142, !143}
!138 = !DIDerivedType(tag: DW_TAG_member, name: "enabled", scope: !136, file: !59, line: 65, baseType: !139, size: 8)
!139 = !DIDerivedType(tag: DW_TAG_typedef, name: "s8", file: !10, line: 13, baseType: !140)
!140 = !DIBasicType(name: "signed char", size: 8, encoding: DW_ATE_signed_char)
!141 = !DIDerivedType(tag: DW_TAG_member, name: "once", scope: !136, file: !59, line: 66, baseType: !139, size: 8, offset: 8)
!142 = !DIDerivedType(tag: DW_TAG_member, name: "timer", scope: !136, file: !59, line: 67, baseType: !89, size: 16, offset: 16)
!143 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !136, file: !59, line: 68, baseType: !15, size: 32, offset: 32)
!144 = !DIDerivedType(tag: DW_TAG_member, name: "start", scope: !132, file: !59, line: 83, baseType: !82, size: 64)
!145 = !DIDerivedType(tag: DW_TAG_member, name: "talk", scope: !60, file: !59, line: 108, baseType: !146, size: 17312, offset: 6816)
!146 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlScriptTalk", file: !59, line: 93, baseType: !147)
!147 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlScriptTalk", file: !59, line: 88, size: 17312, elements: !148)
!148 = !{!149, !160, !169, !173}
!149 = !DIDerivedType(tag: DW_TAG_member, name: "windows", scope: !147, file: !59, line: 89, baseType: !150, size: 1280)
!150 = !DICompositeType(tag: DW_TAG_array_type, baseType: !151, size: 1280, elements: !110)
!151 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlScriptWindow", file: !59, line: 50, baseType: !152)
!152 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlScriptWindow", file: !59, line: 46, size: 640, elements: !153)
!153 = !{!154, !158, !159}
!154 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !152, file: !59, line: 47, baseType: !155, size: 576)
!155 = !DICompositeType(tag: DW_TAG_array_type, baseType: !18, size: 576, elements: !156)
!156 = !{!157}
!157 = !DISubrange(count: 72)
!158 = !DIDerivedType(tag: DW_TAG_member, name: "unk48", scope: !152, file: !59, line: 48, baseType: !15, size: 32, offset: 576)
!159 = !DIDerivedType(tag: DW_TAG_member, name: "unk4C", scope: !152, file: !59, line: 49, baseType: !15, size: 32, offset: 608)
!160 = !DIDerivedType(tag: DW_TAG_member, name: "speakers", scope: !147, file: !59, line: 90, baseType: !161, size: 9600, offset: 1280)
!161 = !DICompositeType(tag: DW_TAG_array_type, baseType: !162, size: 9600, elements: !167)
!162 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlScriptSpeaker", file: !59, line: 61, baseType: !163)
!163 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlScriptSpeaker", file: !59, line: 58, size: 32, elements: !164)
!164 = !{!165, !166}
!165 = !DIDerivedType(tag: DW_TAG_member, name: "side", scope: !163, file: !59, line: 59, baseType: !89, size: 16)
!166 = !DIDerivedType(tag: DW_TAG_member, name: "member", scope: !163, file: !59, line: 60, baseType: !89, size: 16, offset: 16)
!167 = !{!168}
!168 = !DISubrange(count: 300)
!169 = !DIDerivedType(tag: DW_TAG_member, name: "requests", scope: !147, file: !59, line: 91, baseType: !170, size: 6400, offset: 10880)
!170 = !DICompositeType(tag: DW_TAG_array_type, baseType: !126, size: 6400, elements: !171)
!171 = !{!172}
!172 = !DISubrange(count: 50)
!173 = !DIDerivedType(tag: DW_TAG_member, name: "requestCount", scope: !147, file: !59, line: 92, baseType: !15, size: 32, offset: 17280)
!174 = !DIDerivedType(tag: DW_TAG_member, name: "voice", scope: !60, file: !59, line: 109, baseType: !175, size: 128, offset: 24128)
!175 = !DICompositeType(tag: DW_TAG_array_type, baseType: !176, size: 128, elements: !177)
!176 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !135, size: 32)
!177 = !{!178}
!178 = !DISubrange(count: 4)
!179 = !DIDerivedType(tag: DW_TAG_member, name: "unkBD8", scope: !60, file: !59, line: 110, baseType: !180, size: 64, offset: 24256)
!180 = !DICompositeType(tag: DW_TAG_array_type, baseType: !18, size: 64, elements: !181)
!181 = !{!182}
!182 = !DISubrange(count: 8)
!183 = !{i32 7, !"Dwarf Version", i32 4}
!184 = !{i32 2, !"Debug Info Version", i32 3}
!185 = !{i32 1, !"wchar_size", i32 2}
!186 = !{i32 8, !"PIC Level", i32 2}
!187 = !{i32 7, !"uwtable", i32 2}
!188 = !{i32 1, !"MaxTLSAlign", i32 65536}
!189 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!190 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!191 = distinct !DISubprogram(name: "BtlScript_InitWork", scope: !192, file: !192, line: 60, type: !193, scopeLine: 60, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !195, keyInstructions: true)
!192 = !DIFile(filename: "src/battle/btl_script.c", directory: "/src")
!193 = !DISubroutineType(types: !194)
!194 = !{null}
!195 = !{!196, !197}
!196 = !DILocalVariable(name: "work", scope: !191, file: !192, line: 61, type: !57)
!197 = !DILocalVariable(name: "i", scope: !191, file: !192, line: 62, type: !15)
!198 = !DILocation(line: 0, scope: !191)
!199 = !DILocation(line: 64, column: 5, scope: !191)
!200 = !DILocation(line: 65, column: 17, scope: !191, atomGroup: 2, atomRank: 1)
!201 = !DILocation(line: 66, column: 18, scope: !191, atomGroup: 3, atomRank: 1)
!202 = !DILocation(line: 67, column: 22, scope: !191, atomGroup: 4, atomRank: 1)
!203 = !DILocation(line: 68, column: 5, scope: !191, atomGroup: 48, atomRank: 1)
!204 = !DILocation(line: 69, column: 9, scope: !205)
!205 = distinct !DILexicalBlock(scope: !206, file: !192, line: 68, column: 31)
!206 = distinct !DILexicalBlock(scope: !191, file: !192, line: 68, column: 5)
!207 = !DILocation(line: 69, column: 37, scope: !205, atomGroup: 8, atomRank: 1)
!208 = !DILocation(line: 70, column: 32, scope: !205)
!209 = !DILocation(line: 70, column: 39, scope: !205, atomGroup: 9, atomRank: 1)
!210 = !DILocation(line: 69, column: 37, scope: !205, atomGroup: 65, atomRank: 1)
!211 = !DILocation(line: 70, column: 39, scope: !205, atomGroup: 66, atomRank: 1)
!212 = !DILocation(line: 69, column: 37, scope: !205, atomGroup: 70, atomRank: 1)
!213 = !DILocation(line: 70, column: 39, scope: !205, atomGroup: 71, atomRank: 1)
!214 = !DILocation(line: 69, column: 37, scope: !205, atomGroup: 75, atomRank: 1)
!215 = !DILocation(line: 70, column: 39, scope: !205, atomGroup: 76, atomRank: 1)
!216 = !DILocation(line: 69, column: 37, scope: !205, atomGroup: 80, atomRank: 1)
!217 = !DILocation(line: 70, column: 39, scope: !205, atomGroup: 81, atomRank: 1)
!218 = !DILocation(line: 69, column: 37, scope: !205, atomGroup: 85, atomRank: 1)
!219 = !DILocation(line: 70, column: 39, scope: !205, atomGroup: 86, atomRank: 1)
!220 = !DILocation(line: 68, column: 27, scope: !206, atomGroup: 87, atomRank: 2)
!221 = !DILocation(line: 68, column: 19, scope: !206, atomGroup: 88, atomRank: 1)
!222 = !DILocation(line: 68, column: 5, scope: !191, atomGroup: 89, atomRank: 1)
!223 = distinct !{!223, !224, !225}
!224 = !DILocation(line: 68, column: 5, scope: !191)
!225 = !DILocation(line: 71, column: 5, scope: !191)
!226 = !DILocation(line: 72, column: 1, scope: !191, atomGroup: 12, atomRank: 1)
!227 = !DISubprogram(name: "memset", scope: !192, file: !192, line: 34, type: !228, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!228 = !DISubroutineType(types: !229)
!229 = !{!56, !56, !15, !9}
!230 = distinct !DISubprogram(name: "BtlScript_Init", scope: !192, file: !192, line: 75, type: !193, scopeLine: 75, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!231 = !DILocation(line: 0, scope: !191, inlinedAt: !232)
!232 = distinct !DILocation(line: 76, column: 5, scope: !230)
!233 = !DILocation(line: 64, column: 5, scope: !191, inlinedAt: !232)
!234 = !DILocation(line: 65, column: 17, scope: !191, inlinedAt: !232, atomGroup: 2, atomRank: 1)
!235 = !DILocation(line: 66, column: 18, scope: !191, inlinedAt: !232, atomGroup: 3, atomRank: 1)
!236 = !DILocation(line: 67, column: 22, scope: !191, inlinedAt: !232, atomGroup: 4, atomRank: 1)
!237 = !DILocation(line: 68, column: 5, scope: !191, inlinedAt: !232, atomGroup: 48, atomRank: 1)
!238 = !DILocation(line: 69, column: 9, scope: !205, inlinedAt: !232)
!239 = !DILocation(line: 69, column: 37, scope: !205, inlinedAt: !232, atomGroup: 8, atomRank: 1)
!240 = !DILocation(line: 70, column: 32, scope: !205, inlinedAt: !232)
!241 = !DILocation(line: 70, column: 39, scope: !205, inlinedAt: !232, atomGroup: 9, atomRank: 1)
!242 = !DILocation(line: 69, column: 37, scope: !205, inlinedAt: !232, atomGroup: 90, atomRank: 1)
!243 = !DILocation(line: 70, column: 39, scope: !205, inlinedAt: !232, atomGroup: 91, atomRank: 1)
!244 = !DILocation(line: 69, column: 37, scope: !205, inlinedAt: !232, atomGroup: 95, atomRank: 1)
!245 = !DILocation(line: 70, column: 39, scope: !205, inlinedAt: !232, atomGroup: 96, atomRank: 1)
!246 = !DILocation(line: 69, column: 37, scope: !205, inlinedAt: !232, atomGroup: 100, atomRank: 1)
!247 = !DILocation(line: 70, column: 39, scope: !205, inlinedAt: !232, atomGroup: 101, atomRank: 1)
!248 = !DILocation(line: 69, column: 37, scope: !205, inlinedAt: !232, atomGroup: 105, atomRank: 1)
!249 = !DILocation(line: 70, column: 39, scope: !205, inlinedAt: !232, atomGroup: 106, atomRank: 1)
!250 = !DILocation(line: 69, column: 37, scope: !205, inlinedAt: !232, atomGroup: 110, atomRank: 1)
!251 = !DILocation(line: 70, column: 39, scope: !205, inlinedAt: !232, atomGroup: 111, atomRank: 1)
!252 = !DILocation(line: 68, column: 27, scope: !206, inlinedAt: !232, atomGroup: 112, atomRank: 2)
!253 = !DILocation(line: 68, column: 19, scope: !206, inlinedAt: !232, atomGroup: 113, atomRank: 1)
!254 = !DILocation(line: 68, column: 5, scope: !191, inlinedAt: !232, atomGroup: 114, atomRank: 1)
!255 = distinct !{!255, !256, !257}
!256 = !DILocation(line: 68, column: 5, scope: !191, inlinedAt: !232)
!257 = !DILocation(line: 71, column: 5, scope: !191, inlinedAt: !232)
!258 = !DILocation(line: 77, column: 1, scope: !230, atomGroup: 1, atomRank: 1)
!259 = distinct !DISubprogram(name: "BtlScript_Nop", scope: !192, file: !192, line: 80, type: !193, scopeLine: 80, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!260 = !DILocation(line: 81, column: 1, scope: !259, atomGroup: 1, atomRank: 1)
!261 = distinct !DISubprogram(name: "BtlScript_ScanEvents", scope: !192, file: !192, line: 84, type: !262, scopeLine: 84, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !264, keyInstructions: true)
!262 = !DISubroutineType(types: !263)
!263 = !{null, !15}
!264 = !{!265, !266, !267, !280, !281, !282, !283, !284, !285, !286}
!265 = !DILocalVariable(name: "script", arg: 1, scope: !261, file: !192, line: 84, type: !15)
!266 = !DILocalVariable(name: "work", scope: !261, file: !192, line: 85, type: !57)
!267 = !DILocalVariable(name: "file", scope: !261, file: !192, line: 86, type: !268)
!268 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !269, size: 32)
!269 = !DIDerivedType(tag: DW_TAG_typedef, name: "GscFile", file: !5, line: 64, baseType: !270)
!270 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "GscFile", file: !5, line: 55, size: 288, elements: !271)
!271 = !{!272, !273, !274, !275, !276, !277, !278, !279}
!272 = !DIDerivedType(tag: DW_TAG_member, name: "link", scope: !270, file: !5, line: 56, baseType: !31, size: 64)
!273 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !270, file: !5, line: 57, baseType: !15, size: 32, offset: 64)
!274 = !DIDerivedType(tag: DW_TAG_member, name: "handle", scope: !270, file: !5, line: 58, baseType: !15, size: 32, offset: 96)
!275 = !DIDerivedType(tag: DW_TAG_member, name: "taskSerial", scope: !270, file: !5, line: 59, baseType: !15, size: 32, offset: 128)
!276 = !DIDerivedType(tag: DW_TAG_member, name: "file", scope: !270, file: !5, line: 60, baseType: !3, size: 32, offset: 160)
!277 = !DIDerivedType(tag: DW_TAG_member, name: "head", scope: !270, file: !5, line: 61, baseType: !3, size: 32, offset: 192)
!278 = !DIDerivedType(tag: DW_TAG_member, name: "code", scope: !270, file: !5, line: 62, baseType: !3, size: 32, offset: 224)
!279 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !270, file: !5, line: 63, baseType: !3, size: 32, offset: 256)
!280 = !DILocalVariable(name: "action", scope: !261, file: !192, line: 87, type: !3)
!281 = !DILocalVariable(name: "values", scope: !261, file: !192, line: 88, type: !20)
!282 = !DILocalVariable(name: "cmd", scope: !261, file: !192, line: 89, type: !20)
!283 = !DILocalVariable(name: "ev", scope: !261, file: !192, line: 90, type: !87)
!284 = !DILocalVariable(name: "id", scope: !261, file: !192, line: 91, type: !15)
!285 = !DILocalVariable(name: "group", scope: !261, file: !192, line: 92, type: !15)
!286 = !DILocalVariable(name: "value", scope: !261, file: !192, line: 93, type: !15)
!287 = !DILocation(line: 0, scope: !261)
!288 = !DILocation(line: 86, column: 37, scope: !261, atomGroup: 2, atomRank: 3)
!289 = !DILocation(line: 86, column: 37, scope: !261, atomGroup: 2, atomRank: 2)
!290 = !DILocation(line: 95, column: 71, scope: !261)
!291 = !DILocation(line: 95, column: 90, scope: !261)
!292 = !DILocation(line: 95, column: 76, scope: !261, atomGroup: 3, atomRank: 2)
!293 = !DILocation(line: 96, column: 66, scope: !261)
!294 = !DILocation(line: 96, column: 85, scope: !261)
!295 = !DILocation(line: 96, column: 71, scope: !261, atomGroup: 4, atomRank: 2)
!296 = !DILocation(line: 97, column: 24, scope: !261)
!297 = !DILocation(line: 97, column: 154, scope: !261, atomGroup: 49, atomRank: 1)
!298 = !DILocation(line: 97, column: 5, scope: !261, atomGroup: 50, atomRank: 1)
!299 = !DILocation(line: 98, column: 22, scope: !300)
!300 = distinct !DILexicalBlock(scope: !261, file: !192, line: 97, column: 169)
!301 = !DILocation(line: 98, column: 22, scope: !300, atomGroup: 7, atomRank: 2)
!302 = !DILocation(line: 99, column: 78, scope: !300)
!303 = !DILocation(line: 99, column: 68, scope: !300, atomGroup: 8, atomRank: 2)
!304 = !DILocation(line: 100, column: 16, scope: !305, atomGroup: 9, atomRank: 2)
!305 = distinct !DILexicalBlock(scope: !300, file: !192, line: 100, column: 13)
!306 = !DILocation(line: 100, column: 16, scope: !305, atomGroup: 9, atomRank: 1)
!307 = !DILocation(line: 101, column: 19, scope: !308, atomGroup: 10, atomRank: 2)
!308 = distinct !DILexicalBlock(scope: !305, file: !192, line: 100, column: 26)
!309 = !DILocation(line: 102, column: 25, scope: !308)
!310 = !DILocation(line: 104, column: 20, scope: !311, atomGroup: 13, atomRank: 2)
!311 = distinct !DILexicalBlock(scope: !308, file: !192, line: 104, column: 17)
!312 = !DILocation(line: 104, column: 20, scope: !311, atomGroup: 13, atomRank: 1)
!313 = !DILocation(line: 106, column: 24, scope: !314, atomGroup: 15, atomRank: 2)
!314 = distinct !DILexicalBlock(scope: !315, file: !192, line: 106, column: 21)
!315 = distinct !DILexicalBlock(scope: !311, file: !192, line: 104, column: 29)
!316 = !DILocation(line: 106, column: 24, scope: !314, atomGroup: 15, atomRank: 1)
!317 = !DILocation(line: 107, column: 28, scope: !318, atomGroup: 16, atomRank: 2)
!318 = distinct !DILexicalBlock(scope: !319, file: !192, line: 107, column: 25)
!319 = distinct !DILexicalBlock(scope: !314, file: !192, line: 106, column: 33)
!320 = !DILocation(line: 107, column: 28, scope: !318, atomGroup: 16, atomRank: 1)
!321 = !DILocation(line: 108, column: 36, scope: !322, atomGroup: 17, atomRank: 3)
!322 = distinct !DILexicalBlock(scope: !318, file: !192, line: 107, column: 37)
!323 = !DILocation(line: 114, column: 23, scope: !308)
!324 = !DILocation(line: 109, column: 21, scope: !322)
!325 = !DILocation(line: 0, scope: !308)
!326 = !DILocation(line: 114, column: 23, scope: !308, atomGroup: 19, atomRank: 2)
!327 = !DILocation(line: 116, column: 22, scope: !308, atomGroup: 21, atomRank: 1)
!328 = !DILocation(line: 117, column: 13, scope: !308)
!329 = !DILocation(line: 0, scope: !300)
!330 = !DILocation(line: 117, column: 21, scope: !308)
!331 = !DILocation(line: 117, column: 26, scope: !308)
!332 = !DILocation(line: 117, column: 13, scope: !308, atomGroup: 23, atomRank: 1)
!333 = !DILocation(line: 119, column: 21, scope: !334, atomGroup: 25, atomRank: 1)
!334 = distinct !DILexicalBlock(scope: !335, file: !192, line: 118, column: 40)
!335 = distinct !DILexicalBlock(scope: !336, file: !192, line: 118, column: 21)
!336 = distinct !DILexicalBlock(scope: !308, file: !192, line: 117, column: 39)
!337 = !DILocation(line: 121, column: 36, scope: !338)
!338 = distinct !DILexicalBlock(scope: !334, file: !192, line: 119, column: 62)
!339 = !DILocation(line: 121, column: 36, scope: !338, atomGroup: 26, atomRank: 2)
!340 = !DILocation(line: 122, column: 25, scope: !338, atomGroup: 27, atomRank: 1)
!341 = !DILocation(line: 124, column: 40, scope: !338)
!342 = !DILocation(line: 124, column: 47, scope: !338)
!343 = !DILocation(line: 124, column: 33, scope: !338)
!344 = !DILocation(line: 124, column: 33, scope: !338, atomGroup: 28, atomRank: 2)
!345 = !DILocation(line: 125, column: 34, scope: !338)
!346 = !DILocation(line: 125, column: 34, scope: !338, atomGroup: 29, atomRank: 2)
!347 = !DILocation(line: 125, column: 34, scope: !338, atomGroup: 29, atomRank: 1)
!348 = !DILocation(line: 126, column: 39, scope: !338, atomGroup: 30, atomRank: 2)
!349 = !DILocation(line: 126, column: 25, scope: !338, atomGroup: 30, atomRank: 1)
!350 = !DILocation(line: 128, column: 38, scope: !351)
!351 = distinct !DILexicalBlock(scope: !338, file: !192, line: 126, column: 48)
!352 = !DILocation(line: 128, column: 38, scope: !351, atomGroup: 31, atomRank: 2)
!353 = !DILocation(line: 129, column: 29, scope: !351, atomGroup: 32, atomRank: 1)
!354 = !DILocation(line: 131, column: 38, scope: !351)
!355 = !DILocation(line: 131, column: 38, scope: !351, atomGroup: 33, atomRank: 2)
!356 = !DILocation(line: 132, column: 29, scope: !351, atomGroup: 34, atomRank: 1)
!357 = !DILocation(line: 134, column: 38, scope: !351)
!358 = !DILocation(line: 134, column: 38, scope: !351, atomGroup: 35, atomRank: 2)
!359 = !DILocation(line: 135, column: 29, scope: !351, atomGroup: 36, atomRank: 1)
!360 = !DILocation(line: 137, column: 38, scope: !351)
!361 = !DILocation(line: 137, column: 38, scope: !351, atomGroup: 37, atomRank: 2)
!362 = !DILocation(line: 138, column: 29, scope: !351, atomGroup: 38, atomRank: 1)
!363 = !DILocation(line: 140, column: 38, scope: !351)
!364 = !DILocation(line: 140, column: 38, scope: !351, atomGroup: 39, atomRank: 2)
!365 = !DILocation(line: 141, column: 29, scope: !351, atomGroup: 40, atomRank: 1)
!366 = !DILocation(line: 145, column: 38, scope: !351)
!367 = !DILocation(line: 145, column: 38, scope: !351, atomGroup: 41, atomRank: 2)
!368 = !DILocation(line: 146, column: 29, scope: !351, atomGroup: 42, atomRank: 1)
!369 = !DILocation(line: 0, scope: !338)
!370 = !DILocation(line: 151, column: 39, scope: !336)
!371 = !DILocation(line: 151, column: 23, scope: !336, atomGroup: 44, atomRank: 3)
!372 = !DILocation(line: 151, column: 23, scope: !336, atomGroup: 44, atomRank: 2)
!373 = distinct !{!373, !328, !374}
!374 = !DILocation(line: 152, column: 13, scope: !308)
!375 = !DILocation(line: 154, column: 97, scope: !300)
!376 = !DILocation(line: 154, column: 80, scope: !300)
!377 = !DILocation(line: 154, column: 85, scope: !300)
!378 = !DILocation(line: 154, column: 118, scope: !300)
!379 = !DILocation(line: 154, column: 106, scope: !300, atomGroup: 45, atomRank: 2)
!380 = !DILocation(line: 97, column: 154, scope: !261, atomGroup: 5, atomRank: 1)
!381 = !DILocation(line: 97, column: 5, scope: !261, atomGroup: 6, atomRank: 1)
!382 = distinct !{!382, !383, !384}
!383 = !DILocation(line: 97, column: 5, scope: !261)
!384 = !DILocation(line: 155, column: 5, scope: !261)
!385 = !DILocation(line: 156, column: 1, scope: !261, atomGroup: 46, atomRank: 1)
!386 = !DISubprogram(name: "Gsc_FindFile", scope: !5, file: !5, line: 93, type: !387, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!387 = !DISubroutineType(types: !388)
!388 = !{!389, !15}
!389 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !269, size: 64)
!390 = !DISubprogram(name: "Gsc_NextCommand", scope: !5, file: !5, line: 132, type: !391, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!391 = !DISubroutineType(types: !392)
!392 = !{!393, !393}
!393 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !9, size: 64)
!394 = distinct !DISubprogram(name: "BtlScript_Restart", scope: !192, file: !192, line: 159, type: !193, scopeLine: 159, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !395, keyInstructions: true)
!395 = !{!396}
!396 = !DILocalVariable(name: "work", scope: !394, file: !192, line: 160, type: !57)
!397 = !DILocation(line: 0, scope: !394)
!398 = !DILocation(line: 162, column: 22, scope: !394, atomGroup: 2, atomRank: 1)
!399 = !DILocation(line: 163, column: 21, scope: !394, atomGroup: 3, atomRank: 1)
!400 = !DILocalVariable(name: "work", scope: !401, file: !192, line: 347, type: !57)
!401 = distinct !DISubprogram(name: "BtlScript_ResetView", scope: !192, file: !192, line: 346, type: !193, scopeLine: 346, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !402, keyInstructions: true)
!402 = !{!400}
!403 = !DILocation(line: 0, scope: !401, inlinedAt: !404)
!404 = distinct !DILocation(line: 164, column: 5, scope: !394)
!405 = !DILocation(line: 349, column: 29, scope: !401, inlinedAt: !404, atomGroup: 2, atomRank: 1)
!406 = !DILocation(line: 350, column: 19, scope: !401, inlinedAt: !404, atomGroup: 3, atomRank: 1)
!407 = !DILocation(line: 351, column: 22, scope: !401, inlinedAt: !404, atomGroup: 4, atomRank: 1)
!408 = !DILocation(line: 352, column: 21, scope: !401, inlinedAt: !404, atomGroup: 5, atomRank: 1)
!409 = !DILocation(line: 353, column: 22, scope: !401, inlinedAt: !404, atomGroup: 6, atomRank: 1)
!410 = !DILocation(line: 354, column: 18, scope: !401, inlinedAt: !404, atomGroup: 7, atomRank: 1)
!411 = !DILocalVariable(name: "work", scope: !412, file: !192, line: 684, type: !57)
!412 = distinct !DISubprogram(name: "BtlScript_StopVoices", scope: !192, file: !192, line: 683, type: !193, scopeLine: 683, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !413, keyInstructions: true)
!413 = !{!411}
!414 = !DILocation(line: 0, scope: !412, inlinedAt: !415)
!415 = distinct !DILocation(line: 355, column: 5, scope: !401, inlinedAt: !404)
!416 = !DILocation(line: 686, column: 20, scope: !412, inlinedAt: !415, atomGroup: 2, atomRank: 1)
!417 = !DILocation(line: 687, column: 20, scope: !412, inlinedAt: !415, atomGroup: 3, atomRank: 1)
!418 = !DILocation(line: 688, column: 20, scope: !412, inlinedAt: !415, atomGroup: 4, atomRank: 1)
!419 = !DILocation(line: 689, column: 20, scope: !412, inlinedAt: !415, atomGroup: 5, atomRank: 1)
!420 = !DILocation(line: 690, column: 5, scope: !412, inlinedAt: !415)
!421 = !DILocation(line: 691, column: 5, scope: !412, inlinedAt: !415)
!422 = !DILocation(line: 692, column: 5, scope: !412, inlinedAt: !415)
!423 = !DILocation(line: 693, column: 5, scope: !412, inlinedAt: !415)
!424 = !DILocation(line: 165, column: 1, scope: !394, atomGroup: 4, atomRank: 1)
!425 = !DILocation(line: 0, scope: !401)
!426 = !DILocation(line: 349, column: 29, scope: !401, atomGroup: 2, atomRank: 1)
!427 = !DILocation(line: 350, column: 19, scope: !401, atomGroup: 3, atomRank: 1)
!428 = !DILocation(line: 351, column: 22, scope: !401, atomGroup: 4, atomRank: 1)
!429 = !DILocation(line: 352, column: 21, scope: !401, atomGroup: 5, atomRank: 1)
!430 = !DILocation(line: 353, column: 22, scope: !401, atomGroup: 6, atomRank: 1)
!431 = !DILocation(line: 354, column: 18, scope: !401, atomGroup: 7, atomRank: 1)
!432 = !DILocation(line: 0, scope: !412, inlinedAt: !433)
!433 = distinct !DILocation(line: 355, column: 5, scope: !401)
!434 = !DILocation(line: 686, column: 20, scope: !412, inlinedAt: !433, atomGroup: 2, atomRank: 1)
!435 = !DILocation(line: 687, column: 20, scope: !412, inlinedAt: !433, atomGroup: 3, atomRank: 1)
!436 = !DILocation(line: 688, column: 20, scope: !412, inlinedAt: !433, atomGroup: 4, atomRank: 1)
!437 = !DILocation(line: 689, column: 20, scope: !412, inlinedAt: !433, atomGroup: 5, atomRank: 1)
!438 = !DILocation(line: 690, column: 5, scope: !412, inlinedAt: !433)
!439 = !DILocation(line: 691, column: 5, scope: !412, inlinedAt: !433)
!440 = !DILocation(line: 692, column: 5, scope: !412, inlinedAt: !433)
!441 = !DILocation(line: 693, column: 5, scope: !412, inlinedAt: !433)
!442 = !DILocation(line: 356, column: 1, scope: !401, atomGroup: 8, atomRank: 1)
!443 = distinct !DISubprogram(name: "BtlScript_Update", scope: !192, file: !192, line: 168, type: !193, scopeLine: 168, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!444 = !DILocation(line: 169, column: 9, scope: !445)
!445 = distinct !DILexicalBlock(scope: !443, file: !192, line: 169, column: 9)
!446 = !DILocation(line: 169, column: 27, scope: !445, atomGroup: 1, atomRank: 2)
!447 = !DILocation(line: 169, column: 32, scope: !445, atomGroup: 1, atomRank: 1)
!448 = !DILocation(line: 169, column: 35, scope: !445)
!449 = !DILocation(line: 169, column: 53, scope: !445, atomGroup: 2, atomRank: 2)
!450 = !DILocation(line: 169, column: 32, scope: !445, atomGroup: 2, atomRank: 1)
!451 = !DILocation(line: 170, column: 9, scope: !452)
!452 = distinct !DILexicalBlock(scope: !445, file: !192, line: 169, column: 59)
!453 = !DILocation(line: 171, column: 5, scope: !452)
!454 = !DILocation(line: 172, column: 1, scope: !443, atomGroup: 3, atomRank: 1)
!455 = !DISubprogram(name: "BtlSeq_GetState", scope: !456, file: !456, line: 120, type: !457, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!456 = !DIFile(filename: "include/battle/btl_seq.h", directory: "/src")
!457 = !DISubroutineType(types: !458)
!458 = !{!15}
!459 = distinct !DISubprogram(name: "BtlScript_UpdateEvents", scope: !192, file: !192, line: 507, type: !193, scopeLine: 507, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!460 = !DILocalVariable(name: "work", scope: !461, file: !192, line: 516, type: !57)
!461 = distinct !DISubprogram(name: "BtlScript_UpdateLines", scope: !192, file: !192, line: 515, type: !193, scopeLine: 515, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !462, keyInstructions: true)
!462 = !{!460, !463, !464}
!463 = !DILocalVariable(name: "line", scope: !461, file: !192, line: 517, type: !176)
!464 = !DILocalVariable(name: "i", scope: !461, file: !192, line: 518, type: !15)
!465 = !DILocation(line: 0, scope: !461, inlinedAt: !466)
!466 = distinct !DILocation(line: 508, column: 5, scope: !459)
!467 = !DILocation(line: 523, column: 5, scope: !461, inlinedAt: !466, atomGroup: 52, atomRank: 1)
!468 = !DILocation(line: 524, column: 16, scope: !469, inlinedAt: !466)
!469 = distinct !DILexicalBlock(scope: !470, file: !192, line: 523, column: 33)
!470 = distinct !DILexicalBlock(scope: !461, file: !192, line: 523, column: 5)
!471 = !DILocation(line: 524, column: 16, scope: !469, inlinedAt: !466, atomGroup: 5, atomRank: 2)
!472 = !DILocation(line: 525, column: 18, scope: !473, inlinedAt: !466, atomGroup: 6, atomRank: 2)
!473 = distinct !DILexicalBlock(scope: !469, file: !192, line: 525, column: 13)
!474 = !DILocation(line: 525, column: 23, scope: !473, inlinedAt: !466, atomGroup: 6, atomRank: 1)
!475 = !DILocation(line: 525, column: 55, scope: !473, inlinedAt: !466)
!476 = !DILocalVariable(name: "line", arg: 1, scope: !477, file: !192, line: 437, type: !480)
!477 = distinct !DISubprogram(name: "BtlScript_IsLineVoiceStopped", scope: !192, file: !192, line: 437, type: !478, scopeLine: 437, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !481, keyInstructions: true)
!478 = !DISubroutineType(types: !479)
!479 = !{!15, !480}
!480 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !135, size: 64)
!481 = !{!476, !482, !483, !484, !487, !489}
!482 = !DILocalVariable(name: "side", scope: !477, file: !192, line: 438, type: !15)
!483 = !DILocalVariable(name: "window", scope: !477, file: !192, line: 439, type: !15)
!484 = !DILocalVariable(name: "__r2l4", scope: !485, file: !192, line: 441, type: !486)
!485 = distinct !DILexicalBlock(scope: !477, file: !192, line: 441, column: 6)
!486 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !162, size: 64)
!487 = !DILocalVariable(name: "__r2l5", scope: !485, file: !192, line: 441, type: !488)
!488 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !15, size: 64)
!489 = !DILocalVariable(name: "__r2l6", scope: !485, file: !192, line: 441, type: !488)
!490 = !DILocation(line: 0, scope: !477, inlinedAt: !491)
!491 = distinct !DILocation(line: 525, column: 26, scope: !473, inlinedAt: !466)
!492 = !DILocation(line: 441, column: 57, scope: !485, inlinedAt: !491)
!493 = !DILocalVariable(name: "n", arg: 1, scope: !494, file: !192, line: 336, type: !15)
!494 = distinct !DISubprogram(name: "BtlScript_GetSpeaker", scope: !192, file: !192, line: 336, type: !495, scopeLine: 336, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !497, keyInstructions: true)
!495 = !DISubroutineType(types: !496)
!496 = !{!486, !15}
!497 = !{!493}
!498 = !DILocation(line: 0, scope: !494, inlinedAt: !499)
!499 = distinct !DILocation(line: 441, column: 30, scope: !485, inlinedAt: !491)
!500 = !DILocation(line: 337, column: 13, scope: !494, inlinedAt: !499)
!501 = !DILocation(line: 337, column: 13, scope: !494, inlinedAt: !499, atomGroup: 1, atomRank: 2)
!502 = !DILocation(line: 0, scope: !485, inlinedAt: !491)
!503 = !DILocalVariable(name: "side", arg: 1, scope: !504, file: !192, line: 465, type: !488)
!504 = distinct !DISubprogram(name: "BtlScript_GetSpeakerSlot", scope: !192, file: !192, line: 465, type: !505, scopeLine: 465, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !507, keyInstructions: true)
!505 = !DISubroutineType(types: !506)
!506 = !{null, !488, !488, !486}
!507 = !{!503, !508, !509}
!508 = !DILocalVariable(name: "window", arg: 2, scope: !504, file: !192, line: 465, type: !488)
!509 = !DILocalVariable(name: "speaker", arg: 3, scope: !504, file: !192, line: 465, type: !486)
!510 = !DILocation(line: 0, scope: !504, inlinedAt: !511)
!511 = distinct !DILocation(line: 441, column: 125, scope: !485, inlinedAt: !491)
!512 = !DILocation(line: 466, column: 22, scope: !504, inlinedAt: !511, atomGroup: 1, atomRank: 3)
!513 = !DILocation(line: 466, column: 13, scope: !504, inlinedAt: !511, atomGroup: 1, atomRank: 2)
!514 = !DILocation(line: 467, column: 18, scope: !515, inlinedAt: !511)
!515 = distinct !DILexicalBlock(scope: !504, file: !192, line: 467, column: 9)
!516 = !DILocation(line: 467, column: 25, scope: !515, inlinedAt: !511, atomGroup: 2, atomRank: 2)
!517 = !DILocation(line: 467, column: 35, scope: !515, inlinedAt: !511, atomGroup: 2, atomRank: 1)
!518 = !DILocation(line: 467, column: 38, scope: !515, inlinedAt: !511)
!519 = !DILocation(line: 467, column: 35, scope: !515, inlinedAt: !511, atomGroup: 3, atomRank: 1)
!520 = !DILocation(line: 442, column: 12, scope: !477, inlinedAt: !491)
!521 = !DILocation(line: 442, column: 34, scope: !477, inlinedAt: !491, atomGroup: 5, atomRank: 3)
!522 = !DILocation(line: 525, column: 23, scope: !473, inlinedAt: !466, atomGroup: 7, atomRank: 1)
!523 = !DILocation(line: 526, column: 19, scope: !524, inlinedAt: !466)
!524 = distinct !DILexicalBlock(scope: !473, file: !192, line: 525, column: 62)
!525 = !DILocation(line: 526, column: 25, scope: !524, inlinedAt: !466)
!526 = !DILocation(line: 526, column: 25, scope: !524, inlinedAt: !466, atomGroup: 8, atomRank: 3)
!527 = !DILocation(line: 526, column: 25, scope: !524, inlinedAt: !466, atomGroup: 8, atomRank: 1)
!528 = !DILocation(line: 527, column: 29, scope: !529, inlinedAt: !466, atomGroup: 9, atomRank: 2)
!529 = distinct !DILexicalBlock(scope: !524, file: !192, line: 527, column: 17)
!530 = !DILocation(line: 527, column: 29, scope: !529, inlinedAt: !466, atomGroup: 9, atomRank: 1)
!531 = !DILocation(line: 528, column: 43, scope: !532, inlinedAt: !466)
!532 = distinct !DILexicalBlock(scope: !529, file: !192, line: 527, column: 36)
!533 = !DILocalVariable(name: "text", arg: 1, scope: !534, file: !192, line: 318, type: !15)
!534 = distinct !DISubprogram(name: "BtlScript_ClearText", scope: !192, file: !192, line: 318, type: !262, scopeLine: 318, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !535, keyInstructions: true)
!535 = !{!533, !536}
!536 = !DILocalVariable(name: "work", scope: !534, file: !192, line: 319, type: !57)
!537 = !DILocation(line: 0, scope: !534, inlinedAt: !538)
!538 = distinct !DILocation(line: 528, column: 17, scope: !532, inlinedAt: !466)
!539 = !DILocation(line: 321, column: 15, scope: !540, inlinedAt: !538)
!540 = distinct !DILexicalBlock(scope: !534, file: !192, line: 321, column: 9)
!541 = !DILocation(line: 321, column: 9, scope: !540, inlinedAt: !538)
!542 = !DILocation(line: 321, column: 22, scope: !540, inlinedAt: !538, atomGroup: 2, atomRank: 2)
!543 = !DILocation(line: 321, column: 22, scope: !540, inlinedAt: !538, atomGroup: 2, atomRank: 1)
!544 = !DILocation(line: 322, column: 22, scope: !545, inlinedAt: !538, atomGroup: 3, atomRank: 1)
!545 = distinct !DILexicalBlock(scope: !540, file: !192, line: 321, column: 31)
!546 = !DILocation(line: 323, column: 5, scope: !545, inlinedAt: !538)
!547 = !DILocation(line: 529, column: 29, scope: !532, inlinedAt: !466, atomGroup: 10, atomRank: 1)
!548 = !DILocation(line: 530, column: 27, scope: !549, inlinedAt: !466)
!549 = distinct !DILexicalBlock(scope: !532, file: !192, line: 530, column: 21)
!550 = !DILocation(line: 530, column: 21, scope: !549, inlinedAt: !466, atomGroup: 11, atomRank: 2)
!551 = !DILocation(line: 530, column: 21, scope: !549, inlinedAt: !466, atomGroup: 11, atomRank: 1)
!552 = !DILocation(line: 531, column: 35, scope: !553, inlinedAt: !466, atomGroup: 12, atomRank: 1)
!553 = distinct !DILexicalBlock(scope: !549, file: !192, line: 530, column: 33)
!554 = !DILocation(line: 532, column: 17, scope: !553, inlinedAt: !466)
!555 = !DILocation(line: 533, column: 32, scope: !532, inlinedAt: !466, atomGroup: 13, atomRank: 1)
!556 = !DILocation(line: 534, column: 13, scope: !532, inlinedAt: !466)
!557 = !DILocation(line: 523, column: 29, scope: !470, inlinedAt: !466)
!558 = !DILocation(line: 523, column: 19, scope: !470, inlinedAt: !466, atomGroup: 3, atomRank: 1)
!559 = !DILocation(line: 523, column: 5, scope: !461, inlinedAt: !466, atomGroup: 4, atomRank: 1)
!560 = distinct !{!560, !561, !562}
!561 = !DILocation(line: 523, column: 5, scope: !461, inlinedAt: !466)
!562 = !DILocation(line: 536, column: 5, scope: !461, inlinedAt: !466)
!563 = !DILocation(line: 509, column: 5, scope: !459)
!564 = !DILocation(line: 510, column: 5, scope: !459)
!565 = !DILocation(line: 511, column: 5, scope: !459)
!566 = !DILocation(line: 512, column: 1, scope: !459, atomGroup: 1, atomRank: 1)
!567 = distinct !DISubprogram(name: "BtlScript_UpdateView", scope: !192, file: !192, line: 175, type: !193, scopeLine: 175, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !568, keyInstructions: true)
!568 = !{!569, !570, !572, !574, !575, !576, !577, !578, !579, !580, !582, !583, !587, !588}
!569 = !DILocalVariable(name: "work", scope: !567, file: !192, line: 176, type: !57)
!570 = !DILocalVariable(name: "cam", scope: !567, file: !192, line: 177, type: !571)
!571 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !94, size: 32)
!572 = !DILocalVariable(name: "key", scope: !567, file: !192, line: 178, type: !573)
!573 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !103, size: 32)
!574 = !DILocalVariable(name: "next", scope: !567, file: !192, line: 179, type: !573)
!575 = !DILocalVariable(name: "pos", scope: !567, file: !192, line: 180, type: !113)
!576 = !DILocalVariable(name: "rot", scope: !567, file: !192, line: 181, type: !113)
!577 = !DILocalVariable(name: "total", scope: !567, file: !192, line: 182, type: !15)
!578 = !DILocalVariable(name: "t", scope: !567, file: !192, line: 183, type: !24)
!579 = !DILocalVariable(name: "state", scope: !567, file: !192, line: 184, type: !15)
!580 = !DILocalVariable(name: "window", scope: !567, file: !192, line: 185, type: !581)
!581 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !151, size: 32)
!582 = !DILocalVariable(name: "text", scope: !567, file: !192, line: 186, type: !55)
!583 = !DILocalVariable(name: "__r2l1", scope: !584, file: !192, line: 224, type: !55)
!584 = distinct !DILexicalBlock(scope: !585, file: !192, line: 224, column: 10)
!585 = distinct !DILexicalBlock(scope: !586, file: !192, line: 218, column: 28)
!586 = distinct !DILexicalBlock(scope: !567, file: !192, line: 218, column: 9)
!587 = !DILocalVariable(name: "__r2l2", scope: !584, file: !192, line: 224, type: !15)
!588 = !DILocalVariable(name: "__r2l3", scope: !584, file: !192, line: 224, type: !15)
!589 = distinct !DIAssignID()
!590 = !DILocation(line: 0, scope: !567)
!591 = distinct !DIAssignID()
!592 = !DILocation(line: 180, column: 5, scope: !567)
!593 = !DILocation(line: 181, column: 5, scope: !567)
!594 = !DILocation(line: 188, column: 15, scope: !595)
!595 = distinct !DILexicalBlock(scope: !567, file: !192, line: 188, column: 9)
!596 = !DILocation(line: 188, column: 25, scope: !595, atomGroup: 3, atomRank: 2)
!597 = !DILocation(line: 188, column: 25, scope: !595, atomGroup: 3, atomRank: 1)
!598 = !DILocation(line: 189, column: 9, scope: !599)
!599 = distinct !DILexicalBlock(scope: !595, file: !192, line: 188, column: 36)
!600 = !DILocation(line: 190, column: 5, scope: !599)
!601 = !DILocation(line: 191, column: 14, scope: !602)
!602 = distinct !DILexicalBlock(scope: !567, file: !192, line: 191, column: 9)
!603 = !DILocation(line: 191, column: 9, scope: !602, atomGroup: 4, atomRank: 2)
!604 = !DILocation(line: 191, column: 9, scope: !602, atomGroup: 4, atomRank: 1)
!605 = !DILocation(line: 192, column: 30, scope: !606)
!606 = distinct !DILexicalBlock(scope: !602, file: !192, line: 191, column: 22)
!607 = !DILocation(line: 192, column: 16, scope: !606, atomGroup: 5, atomRank: 2)
!608 = !DILocation(line: 194, column: 24, scope: !609, atomGroup: 7, atomRank: 2)
!609 = distinct !DILexicalBlock(scope: !606, file: !192, line: 194, column: 13)
!610 = !DILocation(line: 194, column: 28, scope: !609, atomGroup: 7, atomRank: 1)
!611 = !DILocation(line: 193, column: 17, scope: !606, atomGroup: 6, atomRank: 2)
!612 = !DILocation(line: 194, column: 38, scope: !609)
!613 = !DILocation(line: 194, column: 44, scope: !609)
!614 = !DILocation(line: 194, column: 44, scope: !609, atomGroup: 8, atomRank: 2)
!615 = !DILocation(line: 194, column: 28, scope: !609, atomGroup: 8, atomRank: 1)
!616 = !DILocation(line: 195, column: 27, scope: !617)
!617 = distinct !DILexicalBlock(scope: !609, file: !192, line: 194, column: 50)
!618 = !DILocation(line: 195, column: 32, scope: !617, atomGroup: 9, atomRank: 3)
!619 = !DILocation(line: 195, column: 21, scope: !617, atomGroup: 9, atomRank: 2)
!620 = !DILocation(line: 196, column: 23, scope: !617)
!621 = !DILocation(line: 196, column: 23, scope: !617, atomGroup: 10, atomRank: 2)
!622 = !DILocation(line: 196, column: 23, scope: !617, atomGroup: 10, atomRank: 1)
!623 = !DILocation(line: 197, column: 17, scope: !617)
!624 = !DILocation(line: 197, column: 34, scope: !617)
!625 = !DILocation(line: 197, column: 32, scope: !617, atomGroup: 11, atomRank: 2)
!626 = !DILocation(line: 198, column: 19, scope: !627, atomGroup: 12, atomRank: 2)
!627 = distinct !DILexicalBlock(scope: !617, file: !192, line: 198, column: 17)
!628 = !DILocation(line: 198, column: 19, scope: !627, atomGroup: 12, atomRank: 1)
!629 = !DILocation(line: 201, column: 36, scope: !617)
!630 = !DILocation(line: 201, column: 28, scope: !617)
!631 = !DILocation(line: 201, column: 47, scope: !617)
!632 = !DILocation(line: 201, column: 41, scope: !617)
!633 = !DILocation(line: 201, column: 13, scope: !617)
!634 = !DILocation(line: 202, column: 36, scope: !617)
!635 = !DILocation(line: 202, column: 28, scope: !617)
!636 = !DILocation(line: 202, column: 47, scope: !617)
!637 = !DILocation(line: 202, column: 41, scope: !617)
!638 = !DILocation(line: 202, column: 13, scope: !617)
!639 = !DILocation(line: 203, column: 13, scope: !617)
!640 = !DILocation(line: 204, column: 13, scope: !617)
!641 = !DILocation(line: 205, column: 13, scope: !617)
!642 = !DILocation(line: 206, column: 13, scope: !617)
!643 = !DILocation(line: 207, column: 13, scope: !617)
!644 = !DILocation(line: 208, column: 30, scope: !645)
!645 = distinct !DILexicalBlock(scope: !617, file: !192, line: 208, column: 17)
!646 = !DILocation(line: 208, column: 23, scope: !645, atomGroup: 14, atomRank: 2)
!647 = !DILocation(line: 208, column: 23, scope: !645, atomGroup: 14, atomRank: 1)
!648 = !DILocation(line: 209, column: 27, scope: !649, atomGroup: 15, atomRank: 1)
!649 = distinct !DILexicalBlock(scope: !645, file: !192, line: 208, column: 36)
!650 = !DILocation(line: 210, column: 27, scope: !649)
!651 = !DILocation(line: 210, column: 27, scope: !649, atomGroup: 16, atomRank: 2)
!652 = !DILocation(line: 211, column: 13, scope: !649)
!653 = !DILocation(line: 213, column: 25, scope: !654, atomGroup: 17, atomRank: 1)
!654 = distinct !DILexicalBlock(scope: !609, file: !192, line: 212, column: 16)
!655 = !DILocation(line: 214, column: 23, scope: !654, atomGroup: 18, atomRank: 1)
!656 = !DILocation(line: 0, scope: !609)
!657 = !DILocation(line: 218, column: 15, scope: !586)
!658 = !DILocation(line: 218, column: 22, scope: !586, atomGroup: 20, atomRank: 2)
!659 = !DILocation(line: 218, column: 22, scope: !586, atomGroup: 20, atomRank: 1)
!660 = !DILocation(line: 219, column: 17, scope: !585, atomGroup: 21, atomRank: 2)
!661 = !DILocation(line: 220, column: 44, scope: !585)
!662 = !DILocation(line: 306, column: 13, scope: !663, inlinedAt: !669)
!663 = distinct !DISubprogram(name: "BtlScript_GetWindow", scope: !192, file: !192, line: 305, type: !664, scopeLine: 305, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !667, keyInstructions: true)
!664 = !DISubroutineType(types: !665)
!665 = !{!666, !15}
!666 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !151, size: 64)
!667 = !{!668}
!668 = !DILocalVariable(name: "n", arg: 1, scope: !663, file: !192, line: 305, type: !15)
!669 = distinct !DILocation(line: 220, column: 18, scope: !585)
!670 = !DILocation(line: 0, scope: !663, inlinedAt: !669)
!671 = !DILocation(line: 306, column: 13, scope: !663, inlinedAt: !669, atomGroup: 1, atomRank: 2)
!672 = !DILocation(line: 220, column: 18, scope: !585, atomGroup: 22, atomRank: 2)
!673 = !DILocation(line: 221, column: 9, scope: !585)
!674 = !DILocation(line: 222, column: 9, scope: !585)
!675 = !DILocation(line: 223, column: 40, scope: !585)
!676 = !DILocation(line: 223, column: 34, scope: !585)
!677 = !DILocalVariable(name: "n", arg: 1, scope: !678, file: !192, line: 286, type: !15)
!678 = distinct !DISubprogram(name: "BtlScript_GetText", scope: !192, file: !192, line: 286, type: !679, scopeLine: 286, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !681, keyInstructions: true)
!679 = !DISubroutineType(types: !680)
!680 = !{!56, !15}
!681 = !{!677, !682}
!682 = !DILocalVariable(name: "file", scope: !678, file: !192, line: 287, type: !20)
!683 = !DILocation(line: 0, scope: !678, inlinedAt: !684)
!684 = distinct !DILocation(line: 223, column: 16, scope: !585)
!685 = !DILocation(line: 287, column: 44, scope: !678, inlinedAt: !684, atomGroup: 1, atomRank: 2)
!686 = !DILocation(line: 289, column: 42, scope: !678, inlinedAt: !684)
!687 = !DILocation(line: 289, column: 59, scope: !678, inlinedAt: !684)
!688 = !DILocation(line: 289, column: 39, scope: !678, inlinedAt: !684, atomGroup: 3, atomRank: 3)
!689 = !DILocation(line: 289, column: 12, scope: !678, inlinedAt: !684, atomGroup: 3, atomRank: 2)
!690 = !DILocation(line: 0, scope: !584)
!691 = !DILocation(line: 224, column: 71, scope: !584)
!692 = !DILocation(line: 224, column: 79, scope: !584)
!693 = !DILocation(line: 224, column: 77, scope: !584, atomGroup: 25, atomRank: 2)
!694 = !DILocation(line: 224, column: 132, scope: !584)
!695 = !DILocation(line: 224, column: 132, scope: !584, atomGroup: 26, atomRank: 2)
!696 = !DILocation(line: 224, column: 140, scope: !584)
!697 = !DILocation(line: 225, column: 9, scope: !585)
!698 = !DILocation(line: 226, column: 9, scope: !585)
!699 = !DILocation(line: 227, column: 5, scope: !585)
!700 = !DILocation(line: 228, column: 1, scope: !567)
!701 = !DILocation(line: 228, column: 1, scope: !567, atomGroup: 27, atomRank: 1)
!702 = !DISubprogram(name: "BtlFacade_ShakeCamera", scope: !703, file: !703, line: 57, type: !704, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!703 = !DIFile(filename: "include/battle/btl_facade.h", directory: "/src")
!704 = !DISubroutineType(types: !705)
!705 = !{!15, !24}
!706 = !DISubprogram(name: "Vec4_Sub", scope: !192, file: !192, line: 38, type: !707, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!707 = !DISubroutineType(types: !708)
!708 = !{null, !709, !709, !709}
!709 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !113, size: 64)
!710 = !DISubprogram(name: "Vec4_Scale", scope: !192, file: !192, line: 39, type: !711, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!711 = !DISubroutineType(types: !712)
!712 = !{null, !709, !709, !24}
!713 = !DISubprogram(name: "Vec4_Add", scope: !192, file: !192, line: 37, type: !707, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!714 = !DISubprogram(name: "BtlFacade_SetFixedCamera", scope: !703, file: !703, line: 58, type: !715, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!715 = !DISubroutineType(types: !716)
!716 = !{null, !717, !717}
!717 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !115, size: 64)
!718 = !DISubprogram(name: "Font_GetCmdCount", scope: !192, file: !192, line: 41, type: !457, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!719 = !DILocation(line: 0, scope: !663)
!720 = !DILocation(line: 306, column: 13, scope: !663)
!721 = !DILocation(line: 306, column: 13, scope: !663, atomGroup: 1, atomRank: 2)
!722 = !DILocation(line: 306, column: 5, scope: !663, atomGroup: 1, atomRank: 1)
!723 = !DISubprogram(name: "Font_PushStyle", scope: !192, file: !192, line: 42, type: !193, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!724 = !DISubprogram(name: "Font_SetStyle", scope: !192, file: !192, line: 43, type: !725, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!725 = !DISubroutineType(types: !726)
!726 = !{null, !56}
!727 = !DILocation(line: 0, scope: !678)
!728 = !DILocation(line: 287, column: 44, scope: !678, atomGroup: 1, atomRank: 2)
!729 = !DILocation(line: 289, column: 42, scope: !678)
!730 = !DILocation(line: 289, column: 59, scope: !678)
!731 = !DILocation(line: 289, column: 39, scope: !678, atomGroup: 3, atomRank: 3)
!732 = !DILocation(line: 289, column: 12, scope: !678, atomGroup: 3, atomRank: 2)
!733 = !DILocation(line: 289, column: 5, scope: !678, atomGroup: 3, atomRank: 1)
!734 = !DISubprogram(name: "Font_GetHeight", scope: !192, file: !192, line: 44, type: !735, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!735 = !DISubroutineType(types: !736)
!736 = !{!15, !56}
!737 = !DISubprogram(name: "Font_PrintAt", scope: !192, file: !192, line: 45, type: !738, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!738 = !DISubroutineType(types: !739)
!739 = !{null, !15, !15, !56}
!740 = !DISubprogram(name: "Font_PopStyle", scope: !192, file: !192, line: 46, type: !193, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!741 = !DISubprogram(name: "Font_Flush", scope: !192, file: !192, line: 47, type: !262, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!742 = distinct !DISubprogram(name: "BtlScript_Free", scope: !192, file: !192, line: 231, type: !193, scopeLine: 231, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !743, keyInstructions: true)
!743 = !{!744}
!744 = !DILocalVariable(name: "work", scope: !742, file: !192, line: 232, type: !57)
!745 = !DILocation(line: 0, scope: !742)
!746 = !DILocation(line: 234, column: 15, scope: !747)
!747 = distinct !DILexicalBlock(scope: !742, file: !192, line: 234, column: 9)
!748 = !DILocation(line: 234, column: 24, scope: !747, atomGroup: 2, atomRank: 2)
!749 = !DILocation(line: 234, column: 24, scope: !747, atomGroup: 2, atomRank: 1)
!750 = !DILocation(line: 235, column: 19, scope: !751)
!751 = distinct !DILexicalBlock(scope: !747, file: !192, line: 234, column: 30)
!752 = !DILocation(line: 235, column: 9, scope: !751)
!753 = !DILocation(line: 236, column: 5, scope: !751)
!754 = !DILocation(line: 237, column: 15, scope: !755)
!755 = distinct !DILexicalBlock(scope: !742, file: !192, line: 237, column: 9)
!756 = !DILocation(line: 237, column: 21, scope: !755, atomGroup: 3, atomRank: 2)
!757 = !DILocation(line: 237, column: 21, scope: !755, atomGroup: 3, atomRank: 1)
!758 = !DILocation(line: 238, column: 19, scope: !759)
!759 = distinct !DILexicalBlock(scope: !755, file: !192, line: 237, column: 27)
!760 = !DILocation(line: 238, column: 9, scope: !759)
!761 = !DILocation(line: 239, column: 5, scope: !759)
!762 = !DILocation(line: 0, scope: !191, inlinedAt: !763)
!763 = distinct !DILocation(line: 240, column: 5, scope: !742)
!764 = !DILocation(line: 64, column: 5, scope: !191, inlinedAt: !763)
!765 = !DILocation(line: 65, column: 17, scope: !191, inlinedAt: !763, atomGroup: 2, atomRank: 1)
!766 = !DILocation(line: 66, column: 18, scope: !191, inlinedAt: !763, atomGroup: 3, atomRank: 1)
!767 = !DILocation(line: 67, column: 22, scope: !191, inlinedAt: !763, atomGroup: 4, atomRank: 1)
!768 = !DILocation(line: 68, column: 5, scope: !191, inlinedAt: !763, atomGroup: 48, atomRank: 1)
!769 = !DILocation(line: 69, column: 9, scope: !205, inlinedAt: !763)
!770 = !DILocation(line: 69, column: 37, scope: !205, inlinedAt: !763, atomGroup: 8, atomRank: 1)
!771 = !DILocation(line: 70, column: 32, scope: !205, inlinedAt: !763)
!772 = !DILocation(line: 70, column: 39, scope: !205, inlinedAt: !763, atomGroup: 9, atomRank: 1)
!773 = !DILocation(line: 69, column: 37, scope: !205, inlinedAt: !763, atomGroup: 115, atomRank: 1)
!774 = !DILocation(line: 70, column: 39, scope: !205, inlinedAt: !763, atomGroup: 116, atomRank: 1)
!775 = !DILocation(line: 69, column: 37, scope: !205, inlinedAt: !763, atomGroup: 120, atomRank: 1)
!776 = !DILocation(line: 70, column: 39, scope: !205, inlinedAt: !763, atomGroup: 121, atomRank: 1)
!777 = !DILocation(line: 69, column: 37, scope: !205, inlinedAt: !763, atomGroup: 125, atomRank: 1)
!778 = !DILocation(line: 70, column: 39, scope: !205, inlinedAt: !763, atomGroup: 126, atomRank: 1)
!779 = !DILocation(line: 69, column: 37, scope: !205, inlinedAt: !763, atomGroup: 130, atomRank: 1)
!780 = !DILocation(line: 70, column: 39, scope: !205, inlinedAt: !763, atomGroup: 131, atomRank: 1)
!781 = !DILocation(line: 69, column: 37, scope: !205, inlinedAt: !763, atomGroup: 135, atomRank: 1)
!782 = !DILocation(line: 70, column: 39, scope: !205, inlinedAt: !763, atomGroup: 136, atomRank: 1)
!783 = !DILocation(line: 68, column: 27, scope: !206, inlinedAt: !763, atomGroup: 137, atomRank: 2)
!784 = !DILocation(line: 68, column: 19, scope: !206, inlinedAt: !763, atomGroup: 138, atomRank: 1)
!785 = !DILocation(line: 68, column: 5, scope: !191, inlinedAt: !763, atomGroup: 139, atomRank: 1)
!786 = distinct !{!786, !787, !788}
!787 = !DILocation(line: 68, column: 5, scope: !191, inlinedAt: !763)
!788 = !DILocation(line: 71, column: 5, scope: !191, inlinedAt: !763)
!789 = !DILocation(line: 241, column: 1, scope: !742, atomGroup: 4, atomRank: 1)
!790 = !DISubprogram(name: "Heap_Free", scope: !791, file: !791, line: 24, type: !725, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!791 = !DIFile(filename: "include/sys/heap.h", directory: "/src")
!792 = distinct !DISubprogram(name: "BtlScript_IsEventRunning", scope: !192, file: !192, line: 246, type: !457, scopeLine: 246, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !793, keyInstructions: true)
!793 = !{!794, !795}
!794 = !DILocalVariable(name: "task", scope: !792, file: !192, line: 247, type: !26)
!795 = !DILocalVariable(name: "found", scope: !792, file: !192, line: 248, type: !15)
!796 = !DILocation(line: 0, scope: !792)
!797 = !DILocation(line: 250, column: 44, scope: !792, atomGroup: 2, atomRank: 3)
!798 = !DILocation(line: 250, scope: !792, atomGroup: 57, atomRank: 2)
!799 = !DILocation(line: 250, column: 78, scope: !800, atomGroup: 58, atomRank: 1)
!800 = distinct !DILexicalBlock(scope: !792, file: !192, line: 250, column: 5)
!801 = !DILocation(line: 250, column: 5, scope: !792, atomGroup: 59, atomRank: 1)
!802 = !DILocation(line: 251, column: 22, scope: !803)
!803 = distinct !DILexicalBlock(scope: !804, file: !192, line: 251, column: 13)
!804 = distinct !DILexicalBlock(scope: !800, file: !192, line: 250, column: 145)
!805 = !DILocation(line: 251, column: 13, scope: !803, atomGroup: 5, atomRank: 1)
!806 = !DILocation(line: 250, column: 118, scope: !800, atomGroup: 10, atomRank: 3)
!807 = !DILocation(line: 250, scope: !792, atomGroup: 2, atomRank: 2)
!808 = !DILocation(line: 250, column: 78, scope: !800, atomGroup: 3, atomRank: 1)
!809 = !DILocation(line: 250, column: 5, scope: !792, atomGroup: 4, atomRank: 1)
!810 = distinct !{!810, !811, !812}
!811 = !DILocation(line: 250, column: 5, scope: !792)
!812 = !DILocation(line: 255, column: 5, scope: !792)
!813 = !DILocation(line: 256, column: 5, scope: !792, atomGroup: 13, atomRank: 1)
!814 = !DISubprogram(name: "List_GetHead", scope: !32, file: !32, line: 38, type: !815, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!815 = !DISubroutineType(types: !816)
!816 = !{!817, !818}
!817 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !31, size: 64)
!818 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !819, size: 64)
!819 = !DIDerivedType(tag: DW_TAG_typedef, name: "List", file: !32, line: 20, baseType: !820)
!820 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "List", file: !32, line: 16, size: 96, elements: !821)
!821 = !{!822, !824, !825}
!822 = !DIDerivedType(tag: DW_TAG_member, name: "head", scope: !820, file: !32, line: 17, baseType: !823, size: 32)
!823 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !31, size: 32)
!824 = !DIDerivedType(tag: DW_TAG_member, name: "tail", scope: !820, file: !32, line: 18, baseType: !823, size: 32, offset: 32)
!825 = !DIDerivedType(tag: DW_TAG_member, scope: !820, file: !32, line: 19, baseType: !826, size: 32, offset: 64)
!826 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !820, file: !32, line: 19, size: 32, elements: !827)
!827 = !{!828, !829}
!828 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !826, file: !32, line: 19, baseType: !15, size: 32)
!829 = !DIDerivedType(tag: DW_TAG_member, name: "countAlias", scope: !826, file: !32, line: 19, baseType: !823, size: 32)
!830 = !DISubprogram(name: "List_GetNext", scope: !32, file: !32, line: 51, type: !831, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!831 = !DISubroutineType(types: !832)
!832 = !{!817, !817}
!833 = distinct !DISubprogram(name: "BtlScript_AbortEvents", scope: !192, file: !192, line: 260, type: !193, scopeLine: 260, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !834, keyInstructions: true)
!834 = !{!835}
!835 = !DILocalVariable(name: "task", scope: !833, file: !192, line: 261, type: !26)
!836 = !DILocation(line: 263, column: 44, scope: !833, atomGroup: 1, atomRank: 3)
!837 = !DILocation(line: 0, scope: !833)
!838 = !DILocation(line: 263, scope: !833, atomGroup: 60, atomRank: 2)
!839 = !DILocation(line: 263, column: 78, scope: !840, atomGroup: 61, atomRank: 1)
!840 = distinct !DILexicalBlock(scope: !833, file: !192, line: 263, column: 5)
!841 = !DILocation(line: 263, column: 5, scope: !833, atomGroup: 62, atomRank: 1)
!842 = !DILocation(line: 264, column: 22, scope: !843)
!843 = distinct !DILexicalBlock(scope: !844, file: !192, line: 264, column: 13)
!844 = distinct !DILexicalBlock(scope: !840, file: !192, line: 263, column: 145)
!845 = !DILocation(line: 264, column: 13, scope: !843, atomGroup: 4, atomRank: 1)
!846 = !DILocation(line: 265, column: 33, scope: !847)
!847 = distinct !DILexicalBlock(scope: !843, file: !192, line: 264, column: 72)
!848 = !DILocation(line: 265, column: 13, scope: !847)
!849 = !DILocation(line: 266, column: 9, scope: !847)
!850 = !DILocation(line: 263, column: 118, scope: !840, atomGroup: 7, atomRank: 3)
!851 = !DILocation(line: 263, scope: !833, atomGroup: 1, atomRank: 2)
!852 = !DILocation(line: 263, column: 78, scope: !840, atomGroup: 2, atomRank: 1)
!853 = !DILocation(line: 263, column: 5, scope: !833, atomGroup: 3, atomRank: 1)
!854 = distinct !{!854, !855, !856}
!855 = !DILocation(line: 263, column: 5, scope: !833)
!856 = !DILocation(line: 267, column: 5, scope: !833)
!857 = !DILocation(line: 268, column: 1, scope: !833, atomGroup: 9, atomRank: 1)
!858 = !DISubprogram(name: "Gsc_AbortTask", scope: !5, file: !5, line: 104, type: !262, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!859 = distinct !DISubprogram(name: "BtlScript_SetStory", scope: !192, file: !192, line: 271, type: !262, scopeLine: 271, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !860, keyInstructions: true)
!860 = !{!861}
!861 = !DILocalVariable(name: "story", arg: 1, scope: !859, file: !192, line: 271, type: !15)
!862 = !DILocation(line: 0, scope: !859)
!863 = !DILocation(line: 272, column: 22, scope: !859, atomGroup: 1, atomRank: 1)
!864 = !DILocation(line: 273, column: 1, scope: !859, atomGroup: 2, atomRank: 1)
!865 = distinct !DISubprogram(name: "BtlScript_GetStory", scope: !192, file: !192, line: 276, type: !457, scopeLine: 276, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!866 = !DILocation(line: 277, column: 23, scope: !865, atomGroup: 1, atomRank: 2)
!867 = !DILocation(line: 277, column: 5, scope: !865, atomGroup: 1, atomRank: 1)
!868 = distinct !DISubprogram(name: "BtlScript_RequestTextFile", scope: !192, file: !192, line: 281, type: !262, scopeLine: 281, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !869, keyInstructions: true)
!869 = !{!870}
!870 = !DILocalVariable(name: "id", arg: 1, scope: !868, file: !192, line: 281, type: !15)
!871 = !DILocation(line: 0, scope: !868)
!872 = !DILocation(line: 282, column: 27, scope: !868, atomGroup: 1, atomRank: 2)
!873 = !DILocation(line: 282, column: 25, scope: !868, atomGroup: 1, atomRank: 1)
!874 = !DILocation(line: 283, column: 1, scope: !868, atomGroup: 2, atomRank: 1)
!875 = distinct !DISubprogram(name: "BtlScript_RequestFile8", scope: !192, file: !192, line: 293, type: !262, scopeLine: 293, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !876, keyInstructions: true)
!876 = !{!877}
!877 = !DILocalVariable(name: "id", arg: 1, scope: !875, file: !192, line: 293, type: !15)
!878 = !DILocation(line: 0, scope: !875)
!879 = !DILocation(line: 294, column: 24, scope: !875, atomGroup: 1, atomRank: 2)
!880 = !DILocation(line: 294, column: 22, scope: !875, atomGroup: 1, atomRank: 1)
!881 = !DILocation(line: 295, column: 1, scope: !875, atomGroup: 2, atomRank: 1)
!882 = distinct !DISubprogram(name: "BtlScript_GetFile8Entry", scope: !192, file: !192, line: 298, type: !679, scopeLine: 298, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !883, keyInstructions: true)
!883 = !{!884, !885}
!884 = !DILocalVariable(name: "n", arg: 1, scope: !882, file: !192, line: 298, type: !15)
!885 = !DILocalVariable(name: "file", scope: !882, file: !192, line: 299, type: !20)
!886 = !DILocation(line: 0, scope: !882)
!887 = !DILocation(line: 299, column: 44, scope: !882, atomGroup: 1, atomRank: 2)
!888 = !DILocation(line: 301, column: 42, scope: !882)
!889 = !DILocation(line: 301, column: 59, scope: !882)
!890 = !DILocation(line: 301, column: 39, scope: !882, atomGroup: 3, atomRank: 3)
!891 = !DILocation(line: 301, column: 12, scope: !882, atomGroup: 3, atomRank: 2)
!892 = !DILocation(line: 301, column: 5, scope: !882, atomGroup: 3, atomRank: 1)
!893 = distinct !DISubprogram(name: "BtlScript_SetText", scope: !192, file: !192, line: 310, type: !894, scopeLine: 310, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !896, keyInstructions: true)
!894 = !DISubroutineType(types: !895)
!895 = !{null, !15, !15}
!896 = !{!897, !898, !899}
!897 = !DILocalVariable(name: "window", arg: 1, scope: !893, file: !192, line: 310, type: !15)
!898 = !DILocalVariable(name: "text", arg: 2, scope: !893, file: !192, line: 310, type: !15)
!899 = !DILocalVariable(name: "work", scope: !893, file: !192, line: 311, type: !57)
!900 = !DILocation(line: 0, scope: !893)
!901 = !DILocation(line: 313, column: 24, scope: !893, atomGroup: 2, atomRank: 2)
!902 = !DILocation(line: 313, column: 22, scope: !893, atomGroup: 2, atomRank: 1)
!903 = !DILocation(line: 314, column: 20, scope: !893, atomGroup: 3, atomRank: 2)
!904 = !DILocation(line: 314, column: 18, scope: !893, atomGroup: 3, atomRank: 1)
!905 = !DILocation(line: 315, column: 1, scope: !893, atomGroup: 4, atomRank: 1)
!906 = !DILocation(line: 0, scope: !534)
!907 = !DILocation(line: 321, column: 15, scope: !540)
!908 = !DILocation(line: 321, column: 9, scope: !540)
!909 = !DILocation(line: 321, column: 22, scope: !540, atomGroup: 2, atomRank: 2)
!910 = !DILocation(line: 321, column: 22, scope: !540, atomGroup: 2, atomRank: 1)
!911 = !DILocation(line: 322, column: 22, scope: !545, atomGroup: 3, atomRank: 1)
!912 = !DILocation(line: 323, column: 5, scope: !545)
!913 = !DILocation(line: 324, column: 1, scope: !534, atomGroup: 4, atomRank: 1)
!914 = distinct !DISubprogram(name: "BtlScript_SetSpeaker", scope: !192, file: !192, line: 327, type: !894, scopeLine: 327, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !915, keyInstructions: true)
!915 = !{!916, !917, !918, !920}
!916 = !DILocalVariable(name: "n", arg: 1, scope: !914, file: !192, line: 327, type: !15)
!917 = !DILocalVariable(name: "who", arg: 2, scope: !914, file: !192, line: 327, type: !15)
!918 = !DILocalVariable(name: "speaker", scope: !914, file: !192, line: 328, type: !919)
!919 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !162, size: 32)
!920 = !DILocalVariable(name: "side", scope: !914, file: !192, line: 329, type: !15)
!921 = !DILocation(line: 0, scope: !914)
!922 = !DILocation(line: 328, column: 50, scope: !914)
!923 = !DILocation(line: 328, column: 50, scope: !914, atomGroup: 1, atomRank: 3)
!924 = !DILocation(line: 328, column: 49, scope: !914, atomGroup: 1, atomRank: 2)
!925 = !DILocation(line: 331, column: 21, scope: !914, atomGroup: 3, atomRank: 2)
!926 = !DILocation(line: 331, column: 19, scope: !914, atomGroup: 3, atomRank: 1)
!927 = !DILocation(line: 332, column: 23, scope: !914, atomGroup: 4, atomRank: 2)
!928 = !DILocation(line: 332, column: 14, scope: !914)
!929 = !DILocation(line: 332, column: 21, scope: !914, atomGroup: 4, atomRank: 1)
!930 = !DILocation(line: 333, column: 1, scope: !914, atomGroup: 5, atomRank: 1)
!931 = !DILocation(line: 0, scope: !494)
!932 = !DILocation(line: 337, column: 13, scope: !494)
!933 = !DILocation(line: 337, column: 13, scope: !494, atomGroup: 1, atomRank: 2)
!934 = !DILocation(line: 337, column: 5, scope: !494, atomGroup: 1, atomRank: 1)
!935 = distinct !DISubprogram(name: "BtlScript_GetCurrentEvent", scope: !192, file: !192, line: 341, type: !936, scopeLine: 341, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!936 = !DISubroutineType(types: !937)
!937 = !{!938}
!938 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !71, size: 64)
!939 = !DILocation(line: 342, column: 27, scope: !935, atomGroup: 1, atomRank: 3)
!940 = !DILocation(line: 342, column: 12, scope: !935, atomGroup: 1, atomRank: 2)
!941 = !DILocation(line: 342, column: 5, scope: !935, atomGroup: 1, atomRank: 1)
!942 = !DILocation(line: 0, scope: !412)
!943 = !DILocation(line: 686, column: 20, scope: !412, atomGroup: 2, atomRank: 1)
!944 = !DILocation(line: 687, column: 20, scope: !412, atomGroup: 3, atomRank: 1)
!945 = !DILocation(line: 688, column: 20, scope: !412, atomGroup: 4, atomRank: 1)
!946 = !DILocation(line: 689, column: 20, scope: !412, atomGroup: 5, atomRank: 1)
!947 = !DILocation(line: 690, column: 5, scope: !412)
!948 = !DILocation(line: 691, column: 5, scope: !412)
!949 = !DILocation(line: 692, column: 5, scope: !412)
!950 = !DILocation(line: 693, column: 5, scope: !412)
!951 = !DILocation(line: 694, column: 1, scope: !412, atomGroup: 6, atomRank: 1)
!952 = distinct !DISubprogram(name: "BtlScript_IsTriggered", scope: !192, file: !192, line: 360, type: !953, scopeLine: 360, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !955, keyInstructions: true)
!953 = !DISubroutineType(types: !954)
!954 = !{!15, !15, !15}
!955 = !{!956, !957, !958, !959, !960, !961}
!956 = !DILocalVariable(name: "trigger", arg: 1, scope: !952, file: !192, line: 360, type: !15)
!957 = !DILocalVariable(name: "range", arg: 2, scope: !952, file: !192, line: 360, type: !15)
!958 = !DILocalVariable(name: "side", scope: !952, file: !192, line: 361, type: !15)
!959 = !DILocalVariable(name: "result", scope: !952, file: !192, line: 362, type: !15)
!960 = !DILocalVariable(name: "ev", scope: !952, file: !192, line: 363, type: !15)
!961 = !DILabel(scope: !962, name: "single", file: !192, line: 390, column: 9)
!962 = distinct !DILexicalBlock(scope: !963, file: !192, line: 373, column: 21)
!963 = distinct !DILexicalBlock(scope: !964, file: !192, line: 369, column: 12)
!964 = distinct !DILexicalBlock(scope: !952, file: !192, line: 365, column: 9)
!965 = !DILocation(line: 0, scope: !952)
!966 = !DILocation(line: 361, column: 25, scope: !952)
!967 = !DILocation(line: 361, column: 32, scope: !952, atomGroup: 1, atomRank: 2)
!968 = !DILocation(line: 363, column: 22, scope: !952, atomGroup: 3, atomRank: 2)
!969 = !DILocation(line: 365, column: 17, scope: !964, atomGroup: 4, atomRank: 2)
!970 = !DILocation(line: 365, column: 17, scope: !964, atomGroup: 4, atomRank: 1)
!971 = !DILocation(line: 366, column: 13, scope: !972)
!972 = distinct !DILexicalBlock(scope: !973, file: !192, line: 366, column: 13)
!973 = distinct !DILexicalBlock(scope: !964, file: !192, line: 365, column: 28)
!974 = !DILocation(line: 366, column: 13, scope: !972, atomGroup: 5, atomRank: 2)
!975 = !DILocation(line: 366, column: 13, scope: !972, atomGroup: 5, atomRank: 1)
!976 = !DILocation(line: 370, column: 14, scope: !977, atomGroup: 7, atomRank: 2)
!977 = distinct !DILexicalBlock(scope: !963, file: !192, line: 370, column: 13)
!978 = !DILocation(line: 370, column: 13, scope: !977, atomGroup: 7, atomRank: 1)
!979 = !DILocation(line: 373, column: 9, scope: !963, atomGroup: 9, atomRank: 1)
!980 = !DILocation(line: 375, column: 22, scope: !962, atomGroup: 10, atomRank: 2)
!981 = !DILocation(line: 375, column: 13, scope: !962)
!982 = !DILocation(line: 377, column: 23, scope: !962)
!983 = !DILocation(line: 377, column: 20, scope: !962, atomGroup: 11, atomRank: 2)
!984 = !DILocation(line: 377, column: 13, scope: !962)
!985 = !DILocation(line: 379, column: 23, scope: !962)
!986 = !DILocation(line: 379, column: 20, scope: !962, atomGroup: 12, atomRank: 2)
!987 = !DILocation(line: 379, column: 13, scope: !962)
!988 = !DILocation(line: 381, column: 23, scope: !962)
!989 = !DILocation(line: 381, column: 20, scope: !962, atomGroup: 13, atomRank: 2)
!990 = !DILocation(line: 381, column: 13, scope: !962)
!991 = !DILocation(line: 383, column: 23, scope: !962)
!992 = !DILocation(line: 383, column: 20, scope: !962, atomGroup: 14, atomRank: 2)
!993 = !DILocation(line: 383, column: 13, scope: !962)
!994 = !DILocation(line: 385, column: 23, scope: !962)
!995 = !DILocation(line: 385, column: 20, scope: !962, atomGroup: 15, atomRank: 2)
!996 = !DILocation(line: 385, column: 13, scope: !962)
!997 = !DILocation(line: 387, column: 23, scope: !962)
!998 = !DILocation(line: 387, column: 20, scope: !962, atomGroup: 16, atomRank: 2)
!999 = !DILocation(line: 388, column: 13, scope: !962, atomGroup: 17, atomRank: 1)
!1000 = !DILocation(line: 390, column: 9, scope: !962)
!1001 = !DILocation(line: 391, column: 22, scope: !962, atomGroup: 18, atomRank: 2)
!1002 = !DILocation(line: 392, column: 13, scope: !962, atomGroup: 19, atomRank: 1)
!1003 = !DILocation(line: 395, column: 5, scope: !952, atomGroup: 21, atomRank: 1)
!1004 = !DISubprogram(name: "BtlFacade_IsWaitOff", scope: !703, file: !703, line: 129, type: !457, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1005 = !DISubprogram(name: "BtlEvent_IsNew", scope: !1006, file: !1006, line: 113, type: !953, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1006 = !DIFile(filename: "include/battle/battle_setup.h", directory: "/src")
!1007 = distinct !DISubprogram(name: "BtlScript_GetVoiceFile", scope: !192, file: !192, line: 399, type: !1008, scopeLine: 399, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1010, keyInstructions: true)
!1008 = !DISubroutineType(types: !1009)
!1009 = !{!15, !15}
!1010 = !{!1011, !1012}
!1011 = !DILocalVariable(name: "line", arg: 1, scope: !1007, file: !192, line: 399, type: !15)
!1012 = !DILocalVariable(name: "base", scope: !1007, file: !192, line: 400, type: !15)
!1013 = !DILocation(line: 0, scope: !1007)
!1014 = !DILocation(line: 402, column: 9, scope: !1015)
!1015 = distinct !DILexicalBlock(scope: !1007, file: !192, line: 402, column: 9)
!1016 = !DILocation(line: 402, column: 20, scope: !1015)
!1017 = !DILocation(line: 402, column: 26, scope: !1015)
!1018 = !DILocation(line: 402, column: 26, scope: !1015, atomGroup: 2, atomRank: 2)
!1019 = !DILocation(line: 402, column: 26, scope: !1015, atomGroup: 2, atomRank: 1)
!1020 = !DILocation(line: 277, column: 23, scope: !865, inlinedAt: !1021, atomGroup: 1, atomRank: 2)
!1021 = distinct !DILocation(line: 405, column: 19, scope: !1007)
!1022 = !DILocation(line: 405, column: 40, scope: !1007)
!1023 = !DILocation(line: 405, column: 17, scope: !1007)
!1024 = !DILocation(line: 405, column: 46, scope: !1007, atomGroup: 5, atomRank: 2)
!1025 = !DILocation(line: 405, column: 5, scope: !1007, atomGroup: 5, atomRank: 1)
!1026 = distinct !DISubprogram(name: "BtlScript_AddLine", scope: !192, file: !192, line: 409, type: !1027, scopeLine: 409, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1029, keyInstructions: true)
!1027 = !DISubroutineType(types: !1028)
!1028 = !{null, !15, !15, !15}
!1029 = !{!1030, !1031, !1032, !1033, !1035, !1036}
!1030 = !DILocalVariable(name: "trigger", arg: 1, scope: !1026, file: !192, line: 409, type: !15)
!1031 = !DILocalVariable(name: "line", arg: 2, scope: !1026, file: !192, line: 409, type: !15)
!1032 = !DILocalVariable(name: "once", arg: 3, scope: !1026, file: !192, line: 409, type: !15)
!1033 = !DILocalVariable(name: "talk", scope: !1026, file: !192, line: 410, type: !1034)
!1034 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !146, size: 32)
!1035 = !DILocalVariable(name: "req", scope: !1026, file: !192, line: 411, type: !125)
!1036 = !DILocalVariable(name: "on", scope: !1026, file: !192, line: 412, type: !15)
!1037 = !DILocation(line: 0, scope: !1026)
!1038 = !DILocation(line: 411, column: 67, scope: !1026)
!1039 = !DILocation(line: 411, column: 46, scope: !1026, atomGroup: 2, atomRank: 2)
!1040 = !DILocation(line: 414, column: 10, scope: !1026)
!1041 = !DILocation(line: 414, column: 18, scope: !1026, atomGroup: 4, atomRank: 1)
!1042 = !DILocation(line: 415, column: 15, scope: !1026, atomGroup: 5, atomRank: 1)
!1043 = !DILocation(line: 416, column: 10, scope: !1026)
!1044 = !DILocation(line: 416, column: 25, scope: !1026, atomGroup: 6, atomRank: 1)
!1045 = !DILocation(line: 417, column: 17, scope: !1026)
!1046 = !DILocation(line: 417, column: 20, scope: !1026, atomGroup: 7, atomRank: 1)
!1047 = !DILocation(line: 418, column: 24, scope: !1026, atomGroup: 8, atomRank: 2)
!1048 = !DILocation(line: 418, column: 17, scope: !1026)
!1049 = !DILocation(line: 418, column: 22, scope: !1026, atomGroup: 8, atomRank: 1)
!1050 = !DILocation(line: 419, column: 23, scope: !1026)
!1051 = !DILocation(line: 419, column: 23, scope: !1026, atomGroup: 9, atomRank: 2)
!1052 = !DILocation(line: 419, column: 23, scope: !1026, atomGroup: 9, atomRank: 1)
!1053 = !DILocation(line: 420, column: 1, scope: !1026, atomGroup: 10, atomRank: 1)
!1054 = distinct !DISubprogram(name: "BtlScript_AddEvent", scope: !192, file: !192, line: 423, type: !894, scopeLine: 423, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1055, keyInstructions: true)
!1055 = !{!1056, !1057, !1058, !1059, !1060}
!1056 = !DILocalVariable(name: "trigger", arg: 1, scope: !1054, file: !192, line: 423, type: !15)
!1057 = !DILocalVariable(name: "action", arg: 2, scope: !1054, file: !192, line: 423, type: !15)
!1058 = !DILocalVariable(name: "talk", scope: !1054, file: !192, line: 424, type: !1034)
!1059 = !DILocalVariable(name: "req", scope: !1054, file: !192, line: 425, type: !125)
!1060 = !DILocalVariable(name: "work", scope: !1054, file: !192, line: 427, type: !57)
!1061 = !DILocation(line: 0, scope: !1054)
!1062 = !DILocation(line: 425, column: 67, scope: !1054)
!1063 = !DILocation(line: 425, column: 46, scope: !1054, atomGroup: 2, atomRank: 2)
!1064 = !DILocation(line: 429, column: 15, scope: !1054, atomGroup: 4, atomRank: 1)
!1065 = !DILocation(line: 430, column: 10, scope: !1054)
!1066 = !DILocation(line: 430, column: 18, scope: !1054, atomGroup: 5, atomRank: 1)
!1067 = !DILocation(line: 431, column: 10, scope: !1054)
!1068 = !DILocation(line: 431, column: 25, scope: !1054, atomGroup: 6, atomRank: 1)
!1069 = !DILocation(line: 432, column: 27, scope: !1054, atomGroup: 7, atomRank: 2)
!1070 = !DILocation(line: 432, column: 18, scope: !1054)
!1071 = !DILocation(line: 432, column: 24, scope: !1054, atomGroup: 7, atomRank: 1)
!1072 = !DILocation(line: 433, column: 23, scope: !1054)
!1073 = !DILocation(line: 433, column: 23, scope: !1054, atomGroup: 8, atomRank: 2)
!1074 = !DILocation(line: 433, column: 23, scope: !1054, atomGroup: 8, atomRank: 1)
!1075 = !DILocation(line: 434, column: 1, scope: !1054, atomGroup: 9, atomRank: 1)
!1076 = !DILocation(line: 0, scope: !477)
!1077 = !DILocation(line: 441, column: 57, scope: !485)
!1078 = !DILocation(line: 0, scope: !494, inlinedAt: !1079)
!1079 = distinct !DILocation(line: 441, column: 30, scope: !485)
!1080 = !DILocation(line: 337, column: 13, scope: !494, inlinedAt: !1079)
!1081 = !DILocation(line: 337, column: 13, scope: !494, inlinedAt: !1079, atomGroup: 1, atomRank: 2)
!1082 = !DILocation(line: 0, scope: !485)
!1083 = !DILocation(line: 0, scope: !504, inlinedAt: !1084)
!1084 = distinct !DILocation(line: 441, column: 125, scope: !485)
!1085 = !DILocation(line: 466, column: 22, scope: !504, inlinedAt: !1084, atomGroup: 1, atomRank: 3)
!1086 = !DILocation(line: 466, column: 13, scope: !504, inlinedAt: !1084, atomGroup: 1, atomRank: 2)
!1087 = !DILocation(line: 467, column: 18, scope: !515, inlinedAt: !1084)
!1088 = !DILocation(line: 467, column: 25, scope: !515, inlinedAt: !1084, atomGroup: 2, atomRank: 2)
!1089 = !DILocation(line: 467, column: 35, scope: !515, inlinedAt: !1084, atomGroup: 2, atomRank: 1)
!1090 = !DILocation(line: 467, column: 38, scope: !515, inlinedAt: !1084)
!1091 = !DILocation(line: 467, column: 35, scope: !515, inlinedAt: !1084, atomGroup: 3, atomRank: 1)
!1092 = !DILocation(line: 442, column: 12, scope: !477)
!1093 = !DILocation(line: 442, column: 34, scope: !477, atomGroup: 5, atomRank: 3)
!1094 = !DILocation(line: 442, column: 34, scope: !477, atomGroup: 5, atomRank: 2)
!1095 = !DILocation(line: 442, column: 5, scope: !477, atomGroup: 5, atomRank: 1)
!1096 = !DILocation(line: 0, scope: !504)
!1097 = !DILocation(line: 466, column: 22, scope: !504, atomGroup: 1, atomRank: 3)
!1098 = !DILocation(line: 466, column: 13, scope: !504, atomGroup: 1, atomRank: 2)
!1099 = !DILocation(line: 466, column: 11, scope: !504, atomGroup: 1, atomRank: 1)
!1100 = !DILocation(line: 467, column: 18, scope: !515)
!1101 = !DILocation(line: 467, column: 25, scope: !515, atomGroup: 2, atomRank: 2)
!1102 = !DILocation(line: 467, column: 35, scope: !515, atomGroup: 2, atomRank: 1)
!1103 = !DILocation(line: 467, column: 71, scope: !515)
!1104 = !DILocation(line: 467, column: 62, scope: !515)
!1105 = !DILocation(line: 467, column: 38, scope: !515)
!1106 = !DILocation(line: 467, column: 89, scope: !515)
!1107 = !DILocation(line: 467, column: 80, scope: !515)
!1108 = !DILocation(line: 467, column: 77, scope: !515, atomGroup: 3, atomRank: 2)
!1109 = !DILocation(line: 467, column: 35, scope: !515, atomGroup: 3, atomRank: 1)
!1110 = !DILocation(line: 0, scope: !515)
!1111 = !DILocation(line: 472, column: 1, scope: !504, atomGroup: 6, atomRank: 1)
!1112 = !DISubprogram(name: "Voice_IsStopped", scope: !1113, file: !1113, line: 90, type: !1008, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1113 = !DIFile(filename: "include/sys/adx.h", directory: "/src")
!1114 = distinct !DISubprogram(name: "BtlScript_PlayLine", scope: !192, file: !192, line: 446, type: !1115, scopeLine: 446, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1117, keyInstructions: true)
!1115 = !DISubroutineType(types: !1116)
!1116 = !{null, !480}
!1117 = !{!1118, !1119, !1120, !1121, !1122, !1123}
!1118 = !DILocalVariable(name: "line", arg: 1, scope: !1114, file: !192, line: 446, type: !480)
!1119 = !DILocalVariable(name: "work", scope: !1114, file: !192, line: 447, type: !57)
!1120 = !DILocalVariable(name: "speaker", scope: !1114, file: !192, line: 448, type: !919)
!1121 = !DILocalVariable(name: "file", scope: !1114, file: !192, line: 449, type: !15)
!1122 = !DILocalVariable(name: "side", scope: !1114, file: !192, line: 450, type: !15)
!1123 = !DILocalVariable(name: "window", scope: !1114, file: !192, line: 451, type: !15)
!1124 = !DILocation(line: 0, scope: !1114)
!1125 = !DILocation(line: 453, column: 42, scope: !1114)
!1126 = !DILocation(line: 0, scope: !494, inlinedAt: !1127)
!1127 = distinct !DILocation(line: 453, column: 15, scope: !1114)
!1128 = !DILocation(line: 337, column: 13, scope: !494, inlinedAt: !1127)
!1129 = !DILocation(line: 337, column: 13, scope: !494, inlinedAt: !1127, atomGroup: 1, atomRank: 2)
!1130 = !DILocation(line: 0, scope: !1007, inlinedAt: !1131)
!1131 = distinct !DILocation(line: 454, column: 12, scope: !1114)
!1132 = !DILocation(line: 402, column: 9, scope: !1015, inlinedAt: !1131)
!1133 = !DILocation(line: 402, column: 20, scope: !1015, inlinedAt: !1131)
!1134 = !DILocation(line: 402, column: 26, scope: !1015, inlinedAt: !1131)
!1135 = !DILocation(line: 402, column: 26, scope: !1015, inlinedAt: !1131, atomGroup: 2, atomRank: 2)
!1136 = !DILocation(line: 402, column: 26, scope: !1015, inlinedAt: !1131, atomGroup: 2, atomRank: 1)
!1137 = !DILocation(line: 277, column: 23, scope: !865, inlinedAt: !1138, atomGroup: 1, atomRank: 2)
!1138 = distinct !DILocation(line: 405, column: 19, scope: !1007, inlinedAt: !1131)
!1139 = !DILocation(line: 405, column: 40, scope: !1007, inlinedAt: !1131)
!1140 = !DILocation(line: 405, column: 17, scope: !1007, inlinedAt: !1131)
!1141 = !DILocation(line: 405, column: 46, scope: !1007, inlinedAt: !1131, atomGroup: 5, atomRank: 2)
!1142 = !DILocation(line: 0, scope: !504, inlinedAt: !1143)
!1143 = distinct !DILocation(line: 455, column: 5, scope: !1114)
!1144 = !DILocation(line: 466, column: 22, scope: !504, inlinedAt: !1143, atomGroup: 1, atomRank: 3)
!1145 = !DILocation(line: 466, column: 13, scope: !504, inlinedAt: !1143, atomGroup: 1, atomRank: 2)
!1146 = !DILocation(line: 467, column: 18, scope: !515, inlinedAt: !1143)
!1147 = !DILocation(line: 467, column: 25, scope: !515, inlinedAt: !1143, atomGroup: 2, atomRank: 2)
!1148 = !DILocation(line: 467, column: 35, scope: !515, inlinedAt: !1143, atomGroup: 2, atomRank: 1)
!1149 = !DILocation(line: 467, column: 38, scope: !515, inlinedAt: !1143)
!1150 = !DILocation(line: 467, column: 89, scope: !515, inlinedAt: !1143)
!1151 = !DILocation(line: 467, column: 80, scope: !515, inlinedAt: !1143)
!1152 = !DILocation(line: 467, column: 77, scope: !515, inlinedAt: !1143, atomGroup: 3, atomRank: 2)
!1153 = !DILocation(line: 467, column: 35, scope: !515, inlinedAt: !1143, atomGroup: 3, atomRank: 1)
!1154 = !DILocation(line: 0, scope: !515, inlinedAt: !1143)
!1155 = !DILocation(line: 456, column: 9, scope: !1156)
!1156 = distinct !DILexicalBlock(scope: !1114, file: !192, line: 456, column: 9)
!1157 = !DILocation(line: 456, column: 40, scope: !1156, atomGroup: 4, atomRank: 2)
!1158 = !DILocation(line: 456, column: 40, scope: !1156, atomGroup: 4, atomRank: 1)
!1159 = !DILocation(line: 457, column: 9, scope: !1160)
!1160 = distinct !DILexicalBlock(scope: !1156, file: !192, line: 456, column: 46)
!1161 = !DILocation(line: 458, column: 42, scope: !1160, atomGroup: 5, atomRank: 2)
!1162 = !DILocation(line: 458, column: 40, scope: !1160, atomGroup: 5, atomRank: 1)
!1163 = !DILocation(line: 459, column: 41, scope: !1160)
!1164 = !DILocation(line: 0, scope: !893, inlinedAt: !1165)
!1165 = distinct !DILocation(line: 459, column: 9, scope: !1160)
!1166 = !DILocation(line: 313, column: 24, scope: !893, inlinedAt: !1165, atomGroup: 2, atomRank: 2)
!1167 = !DILocation(line: 313, column: 22, scope: !893, inlinedAt: !1165, atomGroup: 2, atomRank: 1)
!1168 = !DILocation(line: 314, column: 20, scope: !893, inlinedAt: !1165, atomGroup: 3, atomRank: 2)
!1169 = !DILocation(line: 314, column: 18, scope: !893, inlinedAt: !1165, atomGroup: 3, atomRank: 1)
!1170 = !DILocation(line: 460, column: 5, scope: !1160)
!1171 = !DILocation(line: 461, column: 1, scope: !1114, atomGroup: 6, atomRank: 1)
!1172 = !DISubprogram(name: "Voice_PlayDefault", scope: !1113, file: !1113, line: 84, type: !894, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1173 = !DISubprogram(name: "BtlCtrl_GetActiveMember", scope: !192, file: !192, line: 53, type: !1008, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1174 = distinct !DISubprogram(name: "BtlScript_IsLinePlaying", scope: !192, file: !192, line: 475, type: !478, scopeLine: 475, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1175, keyInstructions: true)
!1175 = !{!1176, !1177, !1178}
!1176 = !DILocalVariable(name: "line", arg: 1, scope: !1174, file: !192, line: 475, type: !480)
!1177 = !DILocalVariable(name: "work", scope: !1174, file: !192, line: 476, type: !57)
!1178 = !DILocalVariable(name: "result", scope: !1174, file: !192, line: 477, type: !15)
!1179 = !DILocation(line: 0, scope: !1174)
!1180 = !DILocation(line: 479, column: 9, scope: !1181)
!1181 = distinct !DILexicalBlock(scope: !1174, file: !192, line: 479, column: 9)
!1182 = !DILocation(line: 479, column: 24, scope: !1181, atomGroup: 3, atomRank: 2)
!1183 = !DILocation(line: 479, column: 29, scope: !1181, atomGroup: 3, atomRank: 1)
!1184 = !DILocation(line: 482, column: 5, scope: !1174, atomGroup: 9, atomRank: 1)
!1185 = distinct !DISubprogram(name: "BtlScript_StartWaitEvents", scope: !192, file: !192, line: 487, type: !193, scopeLine: 487, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1186, keyInstructions: true)
!1186 = !{!1187, !1188, !1209, !1210, !1211, !1212}
!1187 = !DILocalVariable(name: "i", scope: !1185, file: !192, line: 488, type: !15)
!1188 = !DILocalVariable(name: "ev", scope: !1185, file: !192, line: 489, type: !1189)
!1189 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1190, size: 32)
!1190 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleEvents", file: !1191, line: 249, baseType: !1192)
!1191 = !DIFile(filename: "include/battle/battle.h", directory: "/src")
!1192 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleEvents", file: !1191, line: 243, size: 896, elements: !1193)
!1193 = !{!1194, !1195, !1196, !1207, !1208}
!1194 = !DIDerivedType(tag: DW_TAG_member, name: "script", scope: !1192, file: !1191, line: 244, baseType: !15, size: 32)
!1195 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !1192, file: !1191, line: 245, baseType: !15, size: 32, offset: 32)
!1196 = !DIDerivedType(tag: DW_TAG_member, name: "set", scope: !1192, file: !1191, line: 246, baseType: !1197, size: 768, offset: 64)
!1197 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1198, size: 768, elements: !110)
!1198 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleEventSet", file: !1191, line: 240, baseType: !1199)
!1199 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleEventSet", file: !1191, line: 236, size: 384, elements: !1200)
!1200 = !{!1201, !1205, !1206}
!1201 = !DIDerivedType(tag: DW_TAG_member, name: "now", scope: !1199, file: !1191, line: 237, baseType: !1202, size: 128)
!1202 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1203, size: 128, elements: !110)
!1203 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !10, line: 20, baseType: !1204)
!1204 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!1205 = !DIDerivedType(tag: DW_TAG_member, name: "prev", scope: !1199, file: !1191, line: 238, baseType: !1202, size: 128, offset: 128)
!1206 = !DIDerivedType(tag: DW_TAG_member, name: "held", scope: !1199, file: !1191, line: 239, baseType: !1202, size: 128, offset: 256)
!1207 = !DIDerivedType(tag: DW_TAG_member, name: "interrupt", scope: !1192, file: !1191, line: 247, baseType: !15, size: 32, offset: 832)
!1208 = !DIDerivedType(tag: DW_TAG_member, name: "waitFlag", scope: !1192, file: !1191, line: 248, baseType: !15, size: 32, offset: 864)
!1209 = !DILocalVariable(name: "work", scope: !1185, file: !192, line: 490, type: !57)
!1210 = !DILocalVariable(name: "talk", scope: !1185, file: !192, line: 491, type: !1034)
!1211 = !DILocalVariable(name: "req", scope: !1185, file: !192, line: 492, type: !125)
!1212 = !DILocalVariable(name: "cur", scope: !1185, file: !192, line: 493, type: !1213)
!1213 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !82, size: 32)
!1214 = !DILocation(line: 0, scope: !1185)
!1215 = !DILocation(line: 489, column: 40, scope: !1185, atomGroup: 2, atomRank: 3)
!1216 = !DILocation(line: 489, column: 40, scope: !1185, atomGroup: 2, atomRank: 2)
!1217 = !DILocation(line: 495, column: 42, scope: !1218)
!1218 = distinct !DILexicalBlock(scope: !1185, file: !192, line: 495, column: 5)
!1219 = !DILocation(line: 495, column: 34, scope: !1218, atomGroup: 63, atomRank: 1)
!1220 = !DILocation(line: 495, column: 5, scope: !1185, atomGroup: 64, atomRank: 1)
!1221 = !DILocation(line: 496, column: 18, scope: !1222)
!1222 = distinct !DILexicalBlock(scope: !1223, file: !192, line: 496, column: 13)
!1223 = distinct !DILexicalBlock(scope: !1218, file: !192, line: 495, column: 68)
!1224 = !DILocation(line: 496, column: 23, scope: !1222, atomGroup: 8, atomRank: 2)
!1225 = !DILocation(line: 496, column: 28, scope: !1222, atomGroup: 8, atomRank: 1)
!1226 = !DILocation(line: 496, column: 36, scope: !1222)
!1227 = !DILocation(line: 496, column: 44, scope: !1222, atomGroup: 9, atomRank: 2)
!1228 = !DILocation(line: 496, column: 28, scope: !1222, atomGroup: 9, atomRank: 1)
!1229 = !DILocation(line: 498, column: 25, scope: !1230)
!1230 = distinct !DILexicalBlock(scope: !1222, file: !192, line: 496, column: 55)
!1231 = !DILocation(line: 498, column: 27, scope: !1230, atomGroup: 11, atomRank: 1)
!1232 = !DILocation(line: 499, column: 30, scope: !1230)
!1233 = !DILocation(line: 499, column: 13, scope: !1230)
!1234 = !DILocation(line: 0, scope: !401, inlinedAt: !1235)
!1235 = distinct !DILocation(line: 500, column: 13, scope: !1230)
!1236 = !DILocation(line: 349, column: 29, scope: !401, inlinedAt: !1235, atomGroup: 2, atomRank: 1)
!1237 = !DILocation(line: 350, column: 19, scope: !401, inlinedAt: !1235, atomGroup: 3, atomRank: 1)
!1238 = !DILocation(line: 351, column: 22, scope: !401, inlinedAt: !1235, atomGroup: 4, atomRank: 1)
!1239 = !DILocation(line: 352, column: 21, scope: !401, inlinedAt: !1235, atomGroup: 5, atomRank: 1)
!1240 = !DILocation(line: 353, column: 22, scope: !401, inlinedAt: !1235, atomGroup: 6, atomRank: 1)
!1241 = !DILocation(line: 354, column: 18, scope: !401, inlinedAt: !1235, atomGroup: 7, atomRank: 1)
!1242 = !DILocation(line: 0, scope: !412, inlinedAt: !1243)
!1243 = distinct !DILocation(line: 355, column: 5, scope: !401, inlinedAt: !1235)
!1244 = !DILocation(line: 686, column: 20, scope: !412, inlinedAt: !1243, atomGroup: 2, atomRank: 1)
!1245 = !DILocation(line: 687, column: 20, scope: !412, inlinedAt: !1243, atomGroup: 3, atomRank: 1)
!1246 = !DILocation(line: 688, column: 20, scope: !412, inlinedAt: !1243, atomGroup: 4, atomRank: 1)
!1247 = !DILocation(line: 689, column: 20, scope: !412, inlinedAt: !1243, atomGroup: 5, atomRank: 1)
!1248 = !DILocation(line: 690, column: 5, scope: !412, inlinedAt: !1243)
!1249 = !DILocation(line: 691, column: 5, scope: !412, inlinedAt: !1243)
!1250 = !DILocation(line: 692, column: 5, scope: !412, inlinedAt: !1243)
!1251 = !DILocation(line: 693, column: 5, scope: !412, inlinedAt: !1243)
!1252 = !DILocation(line: 501, column: 44, scope: !1230)
!1253 = !DILocation(line: 501, column: 57, scope: !1230)
!1254 = !DILocation(line: 501, column: 24, scope: !1230, atomGroup: 12, atomRank: 2)
!1255 = !DILocation(line: 501, column: 22, scope: !1230, atomGroup: 12, atomRank: 1)
!1256 = !DILocation(line: 502, column: 9, scope: !1230)
!1257 = !DILocation(line: 495, column: 57, scope: !1218, atomGroup: 13, atomRank: 2)
!1258 = !DILocation(line: 495, column: 64, scope: !1218, atomGroup: 14, atomRank: 2)
!1259 = !DILocation(line: 495, column: 34, scope: !1218, atomGroup: 6, atomRank: 1)
!1260 = !DILocation(line: 495, column: 5, scope: !1185, atomGroup: 7, atomRank: 1)
!1261 = distinct !{!1261, !1262, !1263}
!1262 = !DILocation(line: 495, column: 5, scope: !1185)
!1263 = !DILocation(line: 503, column: 5, scope: !1185)
!1264 = !DILocation(line: 504, column: 1, scope: !1185, atomGroup: 16, atomRank: 1)
!1265 = !DISubprogram(name: "Battle_GetEventWork", scope: !1191, file: !1191, line: 266, type: !1266, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1266 = !DISubroutineType(types: !1267)
!1267 = !{!1268}
!1268 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1190, size: 64)
!1269 = !DISubprogram(name: "Gsc_KillTask", scope: !5, file: !5, line: 103, type: !262, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1270 = !DISubprogram(name: "Gsc_StartAction", scope: !5, file: !5, line: 102, type: !953, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1271 = !DILocation(line: 0, scope: !461)
!1272 = !DILocation(line: 523, column: 5, scope: !461, atomGroup: 52, atomRank: 1)
!1273 = !DILocation(line: 524, column: 16, scope: !469)
!1274 = !DILocation(line: 524, column: 16, scope: !469, atomGroup: 5, atomRank: 2)
!1275 = !DILocation(line: 525, column: 18, scope: !473, atomGroup: 6, atomRank: 2)
!1276 = !DILocation(line: 525, column: 23, scope: !473, atomGroup: 6, atomRank: 1)
!1277 = !DILocation(line: 525, column: 55, scope: !473)
!1278 = !DILocation(line: 0, scope: !477, inlinedAt: !1279)
!1279 = distinct !DILocation(line: 525, column: 26, scope: !473)
!1280 = !DILocation(line: 441, column: 57, scope: !485, inlinedAt: !1279)
!1281 = !DILocation(line: 0, scope: !494, inlinedAt: !1282)
!1282 = distinct !DILocation(line: 441, column: 30, scope: !485, inlinedAt: !1279)
!1283 = !DILocation(line: 337, column: 13, scope: !494, inlinedAt: !1282)
!1284 = !DILocation(line: 337, column: 13, scope: !494, inlinedAt: !1282, atomGroup: 1, atomRank: 2)
!1285 = !DILocation(line: 0, scope: !485, inlinedAt: !1279)
!1286 = !DILocation(line: 0, scope: !504, inlinedAt: !1287)
!1287 = distinct !DILocation(line: 441, column: 125, scope: !485, inlinedAt: !1279)
!1288 = !DILocation(line: 466, column: 22, scope: !504, inlinedAt: !1287, atomGroup: 1, atomRank: 3)
!1289 = !DILocation(line: 466, column: 13, scope: !504, inlinedAt: !1287, atomGroup: 1, atomRank: 2)
!1290 = !DILocation(line: 467, column: 18, scope: !515, inlinedAt: !1287)
!1291 = !DILocation(line: 467, column: 25, scope: !515, inlinedAt: !1287, atomGroup: 2, atomRank: 2)
!1292 = !DILocation(line: 467, column: 35, scope: !515, inlinedAt: !1287, atomGroup: 2, atomRank: 1)
!1293 = !DILocation(line: 467, column: 38, scope: !515, inlinedAt: !1287)
!1294 = !DILocation(line: 467, column: 35, scope: !515, inlinedAt: !1287, atomGroup: 3, atomRank: 1)
!1295 = !DILocation(line: 442, column: 12, scope: !477, inlinedAt: !1279)
!1296 = !DILocation(line: 442, column: 34, scope: !477, inlinedAt: !1279, atomGroup: 5, atomRank: 3)
!1297 = !DILocation(line: 525, column: 23, scope: !473, atomGroup: 7, atomRank: 1)
!1298 = !DILocation(line: 526, column: 19, scope: !524)
!1299 = !DILocation(line: 526, column: 25, scope: !524)
!1300 = !DILocation(line: 526, column: 25, scope: !524, atomGroup: 8, atomRank: 3)
!1301 = !DILocation(line: 526, column: 25, scope: !524, atomGroup: 8, atomRank: 1)
!1302 = !DILocation(line: 527, column: 29, scope: !529, atomGroup: 9, atomRank: 2)
!1303 = !DILocation(line: 527, column: 29, scope: !529, atomGroup: 9, atomRank: 1)
!1304 = !DILocation(line: 528, column: 43, scope: !532)
!1305 = !DILocation(line: 0, scope: !534, inlinedAt: !1306)
!1306 = distinct !DILocation(line: 528, column: 17, scope: !532)
!1307 = !DILocation(line: 321, column: 15, scope: !540, inlinedAt: !1306)
!1308 = !DILocation(line: 321, column: 9, scope: !540, inlinedAt: !1306)
!1309 = !DILocation(line: 321, column: 22, scope: !540, inlinedAt: !1306, atomGroup: 2, atomRank: 2)
!1310 = !DILocation(line: 321, column: 22, scope: !540, inlinedAt: !1306, atomGroup: 2, atomRank: 1)
!1311 = !DILocation(line: 322, column: 22, scope: !545, inlinedAt: !1306, atomGroup: 3, atomRank: 1)
!1312 = !DILocation(line: 323, column: 5, scope: !545, inlinedAt: !1306)
!1313 = !DILocation(line: 529, column: 29, scope: !532, atomGroup: 10, atomRank: 1)
!1314 = !DILocation(line: 530, column: 27, scope: !549)
!1315 = !DILocation(line: 530, column: 21, scope: !549, atomGroup: 11, atomRank: 2)
!1316 = !DILocation(line: 530, column: 21, scope: !549, atomGroup: 11, atomRank: 1)
!1317 = !DILocation(line: 531, column: 35, scope: !553, atomGroup: 12, atomRank: 1)
!1318 = !DILocation(line: 532, column: 17, scope: !553)
!1319 = !DILocation(line: 533, column: 32, scope: !532, atomGroup: 13, atomRank: 1)
!1320 = !DILocation(line: 534, column: 13, scope: !532)
!1321 = !DILocation(line: 523, column: 29, scope: !470)
!1322 = !DILocation(line: 523, column: 19, scope: !470, atomGroup: 3, atomRank: 1)
!1323 = !DILocation(line: 523, column: 5, scope: !461, atomGroup: 4, atomRank: 1)
!1324 = distinct !{!1324, !1325, !1326}
!1325 = !DILocation(line: 523, column: 5, scope: !461)
!1326 = !DILocation(line: 536, column: 5, scope: !461)
!1327 = !DILocation(line: 537, column: 1, scope: !461, atomGroup: 16, atomRank: 1)
!1328 = distinct !DISubprogram(name: "BtlScript_UpdateRequests", scope: !192, file: !192, line: 540, type: !193, scopeLine: 540, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1329, keyInstructions: true)
!1329 = !{!1330, !1331, !1332, !1333, !1334, !1335, !1336}
!1330 = !DILocalVariable(name: "work", scope: !1328, file: !192, line: 541, type: !57)
!1331 = !DILocalVariable(name: "talk", scope: !1328, file: !192, line: 542, type: !1034)
!1332 = !DILocalVariable(name: "req", scope: !1328, file: !192, line: 543, type: !125)
!1333 = !DILocalVariable(name: "line", scope: !1328, file: !192, line: 544, type: !176)
!1334 = !DILocalVariable(name: "start", scope: !1328, file: !192, line: 545, type: !1213)
!1335 = !DILocalVariable(name: "i", scope: !1328, file: !192, line: 546, type: !15)
!1336 = !DILocalVariable(name: "kind", scope: !1328, file: !192, line: 547, type: !15)
!1337 = !DILocation(line: 0, scope: !1328)
!1338 = !DILocation(line: 549, column: 49, scope: !1339)
!1339 = distinct !DILexicalBlock(scope: !1328, file: !192, line: 549, column: 5)
!1340 = !DILocation(line: 549, column: 41, scope: !1339, atomGroup: 54, atomRank: 1)
!1341 = !DILocation(line: 549, column: 5, scope: !1328, atomGroup: 55, atomRank: 1)
!1342 = !DILocation(line: 550, column: 21, scope: !1343, atomGroup: 7, atomRank: 2)
!1343 = distinct !DILexicalBlock(scope: !1339, file: !192, line: 549, column: 75)
!1344 = !DILocation(line: 551, column: 9, scope: !1343, atomGroup: 8, atomRank: 1)
!1345 = !DILocation(line: 553, column: 26, scope: !1346, atomGroup: 9, atomRank: 2)
!1346 = distinct !DILexicalBlock(scope: !1343, file: !192, line: 551, column: 23)
!1347 = !DILocation(line: 554, column: 23, scope: !1348)
!1348 = distinct !DILexicalBlock(scope: !1346, file: !192, line: 554, column: 17)
!1349 = !DILocation(line: 554, column: 17, scope: !1348, atomGroup: 10, atomRank: 2)
!1350 = !DILocation(line: 554, column: 17, scope: !1348, atomGroup: 10, atomRank: 1)
!1351 = !DILocation(line: 555, column: 46, scope: !1352)
!1352 = distinct !DILexicalBlock(scope: !1353, file: !192, line: 555, column: 21)
!1353 = distinct !DILexicalBlock(scope: !1348, file: !192, line: 554, column: 32)
!1354 = !DILocation(line: 0, scope: !1174, inlinedAt: !1355)
!1355 = distinct !DILocation(line: 555, column: 22, scope: !1352)
!1356 = !DILocation(line: 479, column: 9, scope: !1181, inlinedAt: !1355)
!1357 = !DILocation(line: 479, column: 24, scope: !1181, inlinedAt: !1355, atomGroup: 3, atomRank: 2)
!1358 = !DILocation(line: 555, column: 22, scope: !1352, atomGroup: 11, atomRank: 2)
!1359 = !DILocation(line: 555, column: 52, scope: !1352, atomGroup: 11, atomRank: 1)
!1360 = !DILocation(line: 555, column: 82, scope: !1352)
!1361 = !DILocation(line: 0, scope: !952, inlinedAt: !1362)
!1362 = distinct !DILocation(line: 555, column: 55, scope: !1352)
!1363 = !DILocation(line: 365, column: 17, scope: !964, inlinedAt: !1362, atomGroup: 4, atomRank: 2)
!1364 = !DILocation(line: 365, column: 17, scope: !964, inlinedAt: !1362, atomGroup: 4, atomRank: 1)
!1365 = !DILocation(line: 366, column: 13, scope: !972, inlinedAt: !1362)
!1366 = !DILocation(line: 366, column: 13, scope: !972, inlinedAt: !1362, atomGroup: 5, atomRank: 1)
!1367 = !DILocation(line: 363, column: 22, scope: !952, inlinedAt: !1362, atomGroup: 3, atomRank: 2)
!1368 = !DILocation(line: 361, column: 25, scope: !952, inlinedAt: !1362)
!1369 = !DILocation(line: 361, column: 32, scope: !952, inlinedAt: !1362, atomGroup: 1, atomRank: 2)
!1370 = !DILocation(line: 390, column: 9, scope: !962, inlinedAt: !1362)
!1371 = !DILocation(line: 391, column: 22, scope: !962, inlinedAt: !1362, atomGroup: 18, atomRank: 2)
!1372 = !DILocation(line: 392, column: 13, scope: !962, inlinedAt: !1362, atomGroup: 19, atomRank: 1)
!1373 = !DILocation(line: 555, column: 55, scope: !1352, atomGroup: 53, atomRank: 1)
!1374 = !DILocation(line: 555, column: 52, scope: !1352, atomGroup: 12, atomRank: 1)
!1375 = !DILocation(line: 0, scope: !1114, inlinedAt: !1376)
!1376 = distinct !DILocation(line: 556, column: 21, scope: !1377)
!1377 = distinct !DILexicalBlock(scope: !1352, file: !192, line: 555, column: 95)
!1378 = !DILocation(line: 453, column: 42, scope: !1114, inlinedAt: !1376)
!1379 = !DILocation(line: 0, scope: !494, inlinedAt: !1380)
!1380 = distinct !DILocation(line: 453, column: 15, scope: !1114, inlinedAt: !1376)
!1381 = !DILocation(line: 337, column: 13, scope: !494, inlinedAt: !1380)
!1382 = !DILocation(line: 337, column: 13, scope: !494, inlinedAt: !1380, atomGroup: 1, atomRank: 2)
!1383 = !DILocation(line: 0, scope: !1007, inlinedAt: !1384)
!1384 = distinct !DILocation(line: 454, column: 12, scope: !1114, inlinedAt: !1376)
!1385 = !DILocation(line: 402, column: 9, scope: !1015, inlinedAt: !1384)
!1386 = !DILocation(line: 402, column: 20, scope: !1015, inlinedAt: !1384)
!1387 = !DILocation(line: 402, column: 26, scope: !1015, inlinedAt: !1384)
!1388 = !DILocation(line: 402, column: 26, scope: !1015, inlinedAt: !1384, atomGroup: 2, atomRank: 2)
!1389 = !DILocation(line: 402, column: 26, scope: !1015, inlinedAt: !1384, atomGroup: 2, atomRank: 1)
!1390 = !DILocation(line: 277, column: 23, scope: !865, inlinedAt: !1391, atomGroup: 1, atomRank: 2)
!1391 = distinct !DILocation(line: 405, column: 19, scope: !1007, inlinedAt: !1384)
!1392 = !DILocation(line: 405, column: 40, scope: !1007, inlinedAt: !1384)
!1393 = !DILocation(line: 405, column: 17, scope: !1007, inlinedAt: !1384)
!1394 = !DILocation(line: 405, column: 46, scope: !1007, inlinedAt: !1384, atomGroup: 5, atomRank: 2)
!1395 = !DILocation(line: 0, scope: !504, inlinedAt: !1396)
!1396 = distinct !DILocation(line: 455, column: 5, scope: !1114, inlinedAt: !1376)
!1397 = !DILocation(line: 466, column: 22, scope: !504, inlinedAt: !1396, atomGroup: 1, atomRank: 3)
!1398 = !DILocation(line: 466, column: 13, scope: !504, inlinedAt: !1396, atomGroup: 1, atomRank: 2)
!1399 = !DILocation(line: 467, column: 18, scope: !515, inlinedAt: !1396)
!1400 = !DILocation(line: 467, column: 25, scope: !515, inlinedAt: !1396, atomGroup: 2, atomRank: 2)
!1401 = !DILocation(line: 467, column: 35, scope: !515, inlinedAt: !1396, atomGroup: 2, atomRank: 1)
!1402 = !DILocation(line: 467, column: 38, scope: !515, inlinedAt: !1396)
!1403 = !DILocation(line: 467, column: 89, scope: !515, inlinedAt: !1396)
!1404 = !DILocation(line: 467, column: 80, scope: !515, inlinedAt: !1396)
!1405 = !DILocation(line: 467, column: 77, scope: !515, inlinedAt: !1396, atomGroup: 3, atomRank: 2)
!1406 = !DILocation(line: 467, column: 35, scope: !515, inlinedAt: !1396, atomGroup: 3, atomRank: 1)
!1407 = !DILocation(line: 0, scope: !515, inlinedAt: !1396)
!1408 = !DILocation(line: 456, column: 9, scope: !1156, inlinedAt: !1376)
!1409 = !DILocation(line: 456, column: 40, scope: !1156, inlinedAt: !1376, atomGroup: 4, atomRank: 2)
!1410 = !DILocation(line: 456, column: 40, scope: !1156, inlinedAt: !1376, atomGroup: 4, atomRank: 1)
!1411 = !DILocation(line: 457, column: 9, scope: !1160, inlinedAt: !1376)
!1412 = !DILocation(line: 458, column: 40, scope: !1160, inlinedAt: !1376, atomGroup: 5, atomRank: 1)
!1413 = !DILocation(line: 459, column: 41, scope: !1160, inlinedAt: !1376)
!1414 = !DILocation(line: 0, scope: !893, inlinedAt: !1415)
!1415 = distinct !DILocation(line: 459, column: 9, scope: !1160, inlinedAt: !1376)
!1416 = !DILocation(line: 313, column: 24, scope: !893, inlinedAt: !1415, atomGroup: 2, atomRank: 2)
!1417 = !DILocation(line: 313, column: 22, scope: !893, inlinedAt: !1415, atomGroup: 2, atomRank: 1)
!1418 = !DILocation(line: 314, column: 20, scope: !893, inlinedAt: !1415, atomGroup: 3, atomRank: 2)
!1419 = !DILocation(line: 314, column: 18, scope: !893, inlinedAt: !1415, atomGroup: 3, atomRank: 1)
!1420 = !DILocation(line: 460, column: 5, scope: !1160, inlinedAt: !1376)
!1421 = !DILocation(line: 562, column: 44, scope: !1422)
!1422 = distinct !DILexicalBlock(scope: !1346, file: !192, line: 562, column: 17)
!1423 = !DILocation(line: 562, column: 17, scope: !1422)
!1424 = !DILocation(line: 562, column: 17, scope: !1422, atomGroup: 15, atomRank: 2)
!1425 = !DILocation(line: 562, column: 17, scope: !1422, atomGroup: 15, atomRank: 1)
!1426 = !DILocation(line: 563, column: 27, scope: !1427)
!1427 = distinct !DILexicalBlock(scope: !1428, file: !192, line: 563, column: 21)
!1428 = distinct !DILexicalBlock(scope: !1422, file: !192, line: 562, column: 57)
!1429 = !DILocation(line: 563, column: 35, scope: !1427, atomGroup: 16, atomRank: 2)
!1430 = !DILocation(line: 563, column: 35, scope: !1427, atomGroup: 16, atomRank: 1)
!1431 = !DILocation(line: 564, column: 35, scope: !1432, atomGroup: 17, atomRank: 1)
!1432 = distinct !DILexicalBlock(scope: !1427, file: !192, line: 563, column: 41)
!1433 = !DILocation(line: 565, column: 17, scope: !1432)
!1434 = !DILocation(line: 566, column: 32, scope: !1435)
!1435 = distinct !DILexicalBlock(scope: !1436, file: !192, line: 566, column: 25)
!1436 = distinct !DILexicalBlock(scope: !1427, file: !192, line: 565, column: 24)
!1437 = !DILocation(line: 566, column: 39, scope: !1435)
!1438 = !DILocation(line: 566, column: 50, scope: !1435, atomGroup: 18, atomRank: 1)
!1439 = !DILocation(line: 568, column: 39, scope: !1440, atomGroup: 22, atomRank: 1)
!1440 = distinct !DILexicalBlock(scope: !1435, file: !192, line: 567, column: 51)
!1441 = !DILocation(line: 569, column: 21, scope: !1440)
!1442 = !DILocation(line: 570, column: 34, scope: !1436)
!1443 = !DILocation(line: 570, column: 42, scope: !1436, atomGroup: 23, atomRank: 2)
!1444 = !DILocation(line: 570, column: 21, scope: !1436, atomGroup: 23, atomRank: 1)
!1445 = !DILocation(line: 572, column: 39, scope: !1446, atomGroup: 24, atomRank: 1)
!1446 = distinct !DILexicalBlock(scope: !1436, file: !192, line: 570, column: 51)
!1447 = !DILocation(line: 573, column: 25, scope: !1446, atomGroup: 25, atomRank: 1)
!1448 = !DILocation(line: 575, column: 39, scope: !1446, atomGroup: 26, atomRank: 1)
!1449 = !DILocation(line: 576, column: 25, scope: !1446, atomGroup: 27, atomRank: 1)
!1450 = !DILocation(line: 549, column: 64, scope: !1339, atomGroup: 29, atomRank: 2)
!1451 = !DILocation(line: 549, column: 71, scope: !1339, atomGroup: 30, atomRank: 2)
!1452 = !DILocation(line: 549, column: 41, scope: !1339, atomGroup: 5, atomRank: 1)
!1453 = !DILocation(line: 549, column: 5, scope: !1328, atomGroup: 6, atomRank: 1)
!1454 = distinct !{!1454, !1455, !1456}
!1455 = !DILocation(line: 549, column: 5, scope: !1328)
!1456 = !DILocation(line: 582, column: 5, scope: !1328)
!1457 = !DILocation(line: 583, column: 1, scope: !1328, atomGroup: 32, atomRank: 1)
!1458 = distinct !DISubprogram(name: "BtlScript_StartPending", scope: !192, file: !192, line: 591, type: !193, scopeLine: 591, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1459, keyInstructions: true)
!1459 = !{!1460, !1461, !1462, !1463, !1464, !1465, !1466}
!1460 = !DILocalVariable(name: "ok", scope: !1458, file: !192, line: 592, type: !15)
!1461 = !DILocalVariable(name: "ev", scope: !1458, file: !192, line: 593, type: !1189)
!1462 = !DILocalVariable(name: "work", scope: !1458, file: !192, line: 594, type: !57)
!1463 = !DILocalVariable(name: "info", scope: !1458, file: !192, line: 595, type: !87)
!1464 = !DILocalVariable(name: "cur", scope: !1458, file: !192, line: 596, type: !1213)
!1465 = !DILocalVariable(name: "ready", scope: !1458, file: !192, line: 597, type: !15)
!1466 = !DILabel(scope: !1467, name: "check", file: !192, line: 607, column: 13)
!1467 = distinct !DILexicalBlock(scope: !1468, file: !192, line: 605, column: 20)
!1468 = distinct !DILexicalBlock(scope: !1469, file: !192, line: 602, column: 17)
!1469 = distinct !DILexicalBlock(scope: !1470, file: !192, line: 601, column: 27)
!1470 = distinct !DILexicalBlock(scope: !1471, file: !192, line: 601, column: 13)
!1471 = distinct !DILexicalBlock(scope: !1472, file: !192, line: 599, column: 29)
!1472 = distinct !DILexicalBlock(scope: !1458, file: !192, line: 599, column: 9)
!1473 = !DILocation(line: 0, scope: !1458)
!1474 = !DILocation(line: 593, column: 40, scope: !1458, atomGroup: 2, atomRank: 3)
!1475 = !DILocation(line: 593, column: 40, scope: !1458, atomGroup: 2, atomRank: 2)
!1476 = !DILocation(line: 599, column: 15, scope: !1472)
!1477 = !DILocation(line: 599, column: 23, scope: !1472, atomGroup: 4, atomRank: 2)
!1478 = !DILocation(line: 599, column: 23, scope: !1472, atomGroup: 4, atomRank: 1)
!1479 = !DILocation(line: 600, column: 39, scope: !1471)
!1480 = !DILocation(line: 600, column: 39, scope: !1471, atomGroup: 5, atomRank: 2)
!1481 = !DILocation(line: 601, column: 19, scope: !1470)
!1482 = !DILocation(line: 601, column: 13, scope: !1470, atomGroup: 6, atomRank: 2)
!1483 = !DILocation(line: 601, column: 13, scope: !1470, atomGroup: 6, atomRank: 1)
!1484 = !DILocation(line: 602, column: 32, scope: !1468)
!1485 = !DILocation(line: 602, column: 40, scope: !1468, atomGroup: 7, atomRank: 2)
!1486 = !DILocation(line: 602, column: 50, scope: !1468, atomGroup: 7, atomRank: 1)
!1487 = !DILocation(line: 602, column: 77, scope: !1468)
!1488 = !DILocation(line: 602, column: 94, scope: !1468, atomGroup: 8, atomRank: 1)
!1489 = !DILocation(line: 606, column: 25, scope: !1467, atomGroup: 11, atomRank: 2)
!1490 = !DILocation(line: 606, column: 17, scope: !1467)
!1491 = !DILocation(line: 0, scope: !1470)
!1492 = !DILocation(line: 607, column: 13, scope: !1467)
!1493 = !DILocation(line: 608, column: 21, scope: !1494, atomGroup: 12, atomRank: 2)
!1494 = distinct !DILexicalBlock(scope: !1467, file: !192, line: 608, column: 21)
!1495 = !DILocation(line: 608, column: 21, scope: !1494, atomGroup: 12, atomRank: 1)
!1496 = !DILocation(line: 609, column: 25, scope: !1497)
!1497 = distinct !DILexicalBlock(scope: !1498, file: !192, line: 609, column: 25)
!1498 = distinct !DILexicalBlock(scope: !1494, file: !192, line: 608, column: 28)
!1499 = !DILocation(line: 609, column: 25, scope: !1497, atomGroup: 13, atomRank: 2)
!1500 = !DILocation(line: 609, column: 25, scope: !1497, atomGroup: 13, atomRank: 1)
!1501 = !DILocation(line: 611, column: 32, scope: !1502)
!1502 = distinct !DILexicalBlock(scope: !1497, file: !192, line: 611, column: 32)
!1503 = !DILocation(line: 611, column: 32, scope: !1502, atomGroup: 15, atomRank: 2)
!1504 = !DILocation(line: 611, column: 32, scope: !1502, atomGroup: 15, atomRank: 1)
!1505 = !DILocation(line: 613, column: 38, scope: !1506)
!1506 = distinct !DILexicalBlock(scope: !1502, file: !192, line: 613, column: 32)
!1507 = !DILocation(line: 613, column: 32, scope: !1506, atomGroup: 17, atomRank: 2)
!1508 = !DILocation(line: 613, column: 32, scope: !1506, atomGroup: 17, atomRank: 1)
!1509 = !DILocation(line: 620, column: 20, scope: !1510, atomGroup: 21, atomRank: 2)
!1510 = distinct !DILexicalBlock(scope: !1470, file: !192, line: 620, column: 20)
!1511 = !DILocation(line: 620, column: 20, scope: !1510, atomGroup: 21, atomRank: 1)
!1512 = !DILocation(line: 621, column: 48, scope: !1513)
!1513 = distinct !DILexicalBlock(scope: !1510, file: !192, line: 620, column: 32)
!1514 = !DILocation(line: 621, column: 42, scope: !1513)
!1515 = !DILocation(line: 621, column: 21, scope: !1513, atomGroup: 22, atomRank: 2)
!1516 = !DILocation(line: 622, column: 13, scope: !1513, atomGroup: 23, atomRank: 1)
!1517 = !DILocation(line: 624, column: 17, scope: !1518)
!1518 = distinct !DILexicalBlock(scope: !1519, file: !192, line: 624, column: 17)
!1519 = distinct !DILexicalBlock(scope: !1510, file: !192, line: 623, column: 16)
!1520 = !DILocation(line: 624, column: 17, scope: !1518, atomGroup: 24, atomRank: 2)
!1521 = !DILocation(line: 624, column: 41, scope: !1518, atomGroup: 24, atomRank: 1)
!1522 = !DILocation(line: 624, column: 44, scope: !1518)
!1523 = !DILocation(line: 624, column: 44, scope: !1518, atomGroup: 25, atomRank: 2)
!1524 = !DILocation(line: 624, column: 41, scope: !1518, atomGroup: 25, atomRank: 1)
!1525 = !DILocation(line: 625, column: 21, scope: !1526)
!1526 = distinct !DILexicalBlock(scope: !1527, file: !192, line: 625, column: 21)
!1527 = distinct !DILexicalBlock(scope: !1518, file: !192, line: 624, column: 69)
!1528 = !DILocation(line: 625, column: 21, scope: !1526, atomGroup: 26, atomRank: 2)
!1529 = !DILocation(line: 633, column: 13, scope: !1530, atomGroup: 56, atomRank: 1)
!1530 = distinct !DILexicalBlock(scope: !1471, file: !192, line: 633, column: 13)
!1531 = !DILocation(line: 615, column: 32, scope: !1532)
!1532 = distinct !DILexicalBlock(scope: !1506, file: !192, line: 615, column: 32)
!1533 = !DILocation(line: 615, column: 32, scope: !1532, atomGroup: 19, atomRank: 2)
!1534 = !DILocation(line: 633, column: 13, scope: !1530, atomGroup: 30, atomRank: 1)
!1535 = !DILocation(line: 634, column: 26, scope: !1536)
!1536 = distinct !DILexicalBlock(scope: !1530, file: !192, line: 633, column: 17)
!1537 = !DILocation(line: 634, column: 35, scope: !1536)
!1538 = !DILocation(line: 634, column: 37, scope: !1536, atomGroup: 31, atomRank: 1)
!1539 = !DILocation(line: 635, column: 30, scope: !1536)
!1540 = !DILocation(line: 635, column: 13, scope: !1536)
!1541 = !DILocation(line: 0, scope: !401, inlinedAt: !1542)
!1542 = distinct !DILocation(line: 636, column: 13, scope: !1536)
!1543 = !DILocation(line: 349, column: 29, scope: !401, inlinedAt: !1542, atomGroup: 2, atomRank: 1)
!1544 = !DILocation(line: 350, column: 19, scope: !401, inlinedAt: !1542, atomGroup: 3, atomRank: 1)
!1545 = !DILocation(line: 351, column: 22, scope: !401, inlinedAt: !1542, atomGroup: 4, atomRank: 1)
!1546 = !DILocation(line: 352, column: 21, scope: !401, inlinedAt: !1542, atomGroup: 5, atomRank: 1)
!1547 = !DILocation(line: 353, column: 22, scope: !401, inlinedAt: !1542, atomGroup: 6, atomRank: 1)
!1548 = !DILocation(line: 354, column: 18, scope: !401, inlinedAt: !1542, atomGroup: 7, atomRank: 1)
!1549 = !DILocation(line: 0, scope: !412, inlinedAt: !1550)
!1550 = distinct !DILocation(line: 355, column: 5, scope: !401, inlinedAt: !1542)
!1551 = !DILocation(line: 686, column: 20, scope: !412, inlinedAt: !1550, atomGroup: 2, atomRank: 1)
!1552 = !DILocation(line: 687, column: 20, scope: !412, inlinedAt: !1550, atomGroup: 3, atomRank: 1)
!1553 = !DILocation(line: 688, column: 20, scope: !412, inlinedAt: !1550, atomGroup: 4, atomRank: 1)
!1554 = !DILocation(line: 689, column: 20, scope: !412, inlinedAt: !1550, atomGroup: 5, atomRank: 1)
!1555 = !DILocation(line: 690, column: 5, scope: !412, inlinedAt: !1550)
!1556 = !DILocation(line: 691, column: 5, scope: !412, inlinedAt: !1550)
!1557 = !DILocation(line: 692, column: 5, scope: !412, inlinedAt: !1550)
!1558 = !DILocation(line: 693, column: 5, scope: !412, inlinedAt: !1550)
!1559 = !DILocation(line: 637, column: 44, scope: !1536)
!1560 = !DILocation(line: 637, column: 57, scope: !1536)
!1561 = !DILocation(line: 637, column: 24, scope: !1536, atomGroup: 32, atomRank: 2)
!1562 = !DILocation(line: 637, column: 22, scope: !1536, atomGroup: 32, atomRank: 1)
!1563 = !DILocation(line: 638, column: 9, scope: !1536)
!1564 = !DILocation(line: 640, column: 1, scope: !1458, atomGroup: 33, atomRank: 1)
!1565 = distinct !DISubprogram(name: "BtlScript_UpdateHud", scope: !192, file: !192, line: 644, type: !193, scopeLine: 644, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1566, keyInstructions: true)
!1566 = !{!1567}
!1567 = !DILocalVariable(name: "work", scope: !1565, file: !192, line: 645, type: !57)
!1568 = !DILocation(line: 0, scope: !1565)
!1569 = !DILocation(line: 651, column: 12, scope: !1570)
!1570 = distinct !DILexicalBlock(scope: !1571, file: !192, line: 651, column: 12)
!1571 = distinct !DILexicalBlock(scope: !1565, file: !192, line: 648, column: 5)
!1572 = !DILocation(line: 651, column: 12, scope: !1570, atomGroup: 2, atomRank: 2)
!1573 = !DILocation(line: 651, column: 12, scope: !1570, atomGroup: 2, atomRank: 1)
!1574 = !DILocation(line: 651, column: 88, scope: !1575)
!1575 = distinct !DILexicalBlock(scope: !1570, file: !192, line: 651, column: 31)
!1576 = !DILocation(line: 651, column: 69, scope: !1575)
!1577 = !DILocation(line: 651, column: 111, scope: !1575)
!1578 = !DILocation(line: 651, column: 131, scope: !1575, atomGroup: 3, atomRank: 1)
!1579 = !DILocation(line: 652, column: 32, scope: !1580)
!1580 = distinct !DILexicalBlock(scope: !1571, file: !192, line: 652, column: 13)
!1581 = !DILocation(line: 652, column: 13, scope: !1580)
!1582 = !DILocation(line: 652, column: 13, scope: !1580, atomGroup: 4, atomRank: 2)
!1583 = !DILocation(line: 652, column: 13, scope: !1580, atomGroup: 4, atomRank: 1)
!1584 = !DILocation(line: 653, column: 13, scope: !1585)
!1585 = distinct !DILexicalBlock(scope: !1580, file: !192, line: 652, column: 58)
!1586 = !DILocation(line: 654, column: 33, scope: !1585)
!1587 = !DILocation(line: 654, column: 13, scope: !1585)
!1588 = !DILocation(line: 655, column: 13, scope: !1585, atomGroup: 5, atomRank: 1)
!1589 = !DILocation(line: 659, column: 15, scope: !1590)
!1590 = distinct !DILexicalBlock(scope: !1565, file: !192, line: 659, column: 9)
!1591 = !DILocation(line: 659, column: 23, scope: !1590, atomGroup: 6, atomRank: 2)
!1592 = !DILocation(line: 659, column: 23, scope: !1590, atomGroup: 6, atomRank: 1)
!1593 = !DILocation(line: 660, column: 14, scope: !1594)
!1594 = distinct !DILexicalBlock(scope: !1595, file: !192, line: 660, column: 13)
!1595 = distinct !DILexicalBlock(scope: !1590, file: !192, line: 659, column: 29)
!1596 = !DILocation(line: 660, column: 14, scope: !1594, atomGroup: 7, atomRank: 2)
!1597 = !DILocation(line: 660, column: 38, scope: !1594, atomGroup: 7, atomRank: 1)
!1598 = !DILocation(line: 660, column: 42, scope: !1594)
!1599 = !DILocation(line: 660, column: 42, scope: !1594, atomGroup: 8, atomRank: 2)
!1600 = !DILocation(line: 660, column: 38, scope: !1594, atomGroup: 8, atomRank: 1)
!1601 = !DILocation(line: 661, column: 24, scope: !1602)
!1602 = distinct !DILexicalBlock(scope: !1603, file: !192, line: 661, column: 17)
!1603 = distinct !DILexicalBlock(scope: !1594, file: !192, line: 660, column: 67)
!1604 = !DILocation(line: 661, column: 41, scope: !1602)
!1605 = !DILocation(line: 661, column: 48, scope: !1602)
!1606 = !DILocation(line: 661, column: 18, scope: !1602, atomGroup: 9, atomRank: 2)
!1607 = !DILocation(line: 661, column: 17, scope: !1602, atomGroup: 9, atomRank: 1)
!1608 = !DILocation(line: 662, column: 17, scope: !1609)
!1609 = distinct !DILexicalBlock(scope: !1602, file: !192, line: 661, column: 54)
!1610 = !DILocation(line: 663, column: 37, scope: !1609)
!1611 = !DILocation(line: 663, column: 17, scope: !1609)
!1612 = !DILocation(line: 664, column: 17, scope: !1609, atomGroup: 10, atomRank: 1)
!1613 = !DILocation(line: 668, column: 5, scope: !1565)
!1614 = !DILocation(line: 669, column: 1, scope: !1565)
!1615 = !DILocation(line: 669, column: 1, scope: !1565, atomGroup: 11, atomRank: 1)
!1616 = !DISubprogram(name: "BtlFacade_AreBothInterruptible", scope: !703, file: !703, line: 105, type: !457, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1617 = !DISubprogram(name: "BtlCtrl_IsActiveDead", scope: !192, file: !192, line: 49, type: !1008, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1618 = !DISubprogram(name: "BtlFacade_CanCharAct", scope: !703, file: !703, line: 106, type: !1008, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1619 = !DISubprogram(name: "Port_StoryActive", scope: !192, file: !192, line: 650, type: !1620, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1620 = !DISubroutineType(types: !1621)
!1621 = !{!16}
!1622 = !DISubprogram(name: "Port_StoryEventCue", scope: !192, file: !192, line: 649, type: !1008, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1623 = !DISubprogram(name: "Port_StoryR3Pressed", scope: !192, file: !192, line: 651, type: !457, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1624 = !DISubprogram(name: "HudPrompt_HideCue", scope: !192, file: !192, line: 51, type: !193, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1625 = !DISubprogram(name: "HudPrompt_ShowCue", scope: !192, file: !192, line: 50, type: !193, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1626 = !DISubprogram(name: "HudPrompt_SetCueDim", scope: !192, file: !192, line: 52, type: !262, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1627 = distinct !DISubprogram(name: "BtlScript_IsSlotBusy", scope: !192, file: !192, line: 672, type: !953, scopeLine: 672, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1628, keyInstructions: true)
!1628 = !{!1629, !1630}
!1629 = !DILocalVariable(name: "side", arg: 1, scope: !1627, file: !192, line: 672, type: !15)
!1630 = !DILocalVariable(name: "window", arg: 2, scope: !1627, file: !192, line: 672, type: !15)
!1631 = !DILocation(line: 0, scope: !1627)
!1632 = !DILocation(line: 673, column: 34, scope: !1627)
!1633 = !DILocation(line: 673, column: 38, scope: !1627)
!1634 = !DILocation(line: 673, column: 12, scope: !1627)
!1635 = !DILocation(line: 673, column: 48, scope: !1627, atomGroup: 1, atomRank: 3)
!1636 = !DILocation(line: 673, column: 48, scope: !1627, atomGroup: 1, atomRank: 2)
!1637 = !DILocation(line: 673, column: 5, scope: !1627, atomGroup: 1, atomRank: 1)
!1638 = distinct !DISubprogram(name: "BtlScript_StopVoice", scope: !192, file: !192, line: 677, type: !262, scopeLine: 677, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1639, keyInstructions: true)
!1639 = !{!1640}
!1640 = !DILocalVariable(name: "side", arg: 1, scope: !1638, file: !192, line: 677, type: !15)
!1641 = !DILocation(line: 0, scope: !1638)
!1642 = !DILocation(line: 678, column: 27, scope: !1638)
!1643 = !DILocation(line: 678, column: 5, scope: !1638)
!1644 = !DILocation(line: 678, column: 32, scope: !1638, atomGroup: 1, atomRank: 1)
!1645 = !DILocation(line: 679, column: 5, scope: !1638)
!1646 = !DILocation(line: 680, column: 1, scope: !1638, atomGroup: 2, atomRank: 1)
!1647 = !DISubprogram(name: "Voice_Stop", scope: !1113, file: !1113, line: 88, type: !262, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1648 = !DISubprogram(name: "StreamSe_Stop", scope: !1113, file: !1113, line: 98, type: !262, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1649 = distinct !DISubprogram(name: "BtlScript_IsTextShown", scope: !192, file: !192, line: 697, type: !457, scopeLine: 697, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!1650 = !DILocation(line: 698, column: 23, scope: !1649)
!1651 = !DILocation(line: 698, column: 30, scope: !1649, atomGroup: 1, atomRank: 3)
!1652 = !DILocation(line: 698, column: 30, scope: !1649, atomGroup: 1, atomRank: 2)
!1653 = !DILocation(line: 698, column: 5, scope: !1649, atomGroup: 1, atomRank: 1)
