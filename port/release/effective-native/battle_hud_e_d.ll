; ModuleID = '/src/src/battle/hud_e_d.c'
source_filename = "/src/src/battle/hud_e_d.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BtlPause = type { i32, i32 }
%struct.Pad = type { [256 x i8], i32, i32, i32, [4 x i8], i32, [18 x i8], i32, i16, [2 x i8], [2 x float], [2 x float], i32, i32, i32, i32, i32, i32, i32, i32, float, i32, [24 x i8], i32, i32, i32, i32, i32, i32, i32, i32, i32, [2 x float], [2 x float], [12 x i8] }

@gBtlPause = external global %struct.BtlPause, align 4
@gPad = external local_unnamed_addr global [2 x %struct.Pad], align 16

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef nonnull ptr @BtlPause_GetWork() local_unnamed_addr #0 !dbg !10 {
  ret ptr @gBtlPause, !dbg !24
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @BtlPause_Reset() local_unnamed_addr #1 !dbg !25 {
  store i32 0, ptr getelementptr inbounds nuw (i8, ptr @gBtlPause, i64 4), align 4, !dbg !28
  ret void, !dbg !29
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @BtlPause_Init(i32 noundef %0) local_unnamed_addr #1 !dbg !30 {
    #dbg_value(i32 %0, !34, !DIExpression(), !35)
  store i32 %0, ptr @gBtlPause, align 4, !dbg !36
  store i32 0, ptr getelementptr inbounds nuw (i8, ptr @gBtlPause, i64 4), align 4, !dbg !37
  ret void, !dbg !39
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @BtlPause_Term() local_unnamed_addr #0 !dbg !40 {
  ret void, !dbg !41
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlPause_CheckOpen() local_unnamed_addr #2 !dbg !42 {
  %1 = alloca i32, align 4, !DIAssignID !50
    #dbg_assign(i1 poison, !48, !DIExpression(), !50, ptr %1, !DIExpression(), !51)
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @gBtlPause to ptr addrspace(271)), !46, !DIExpression(), !51)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #6, !dbg !52
    #dbg_value(i32 0, !49, !DIExpression(), !51)
  %2 = load i32, ptr addrspace(271) addrspacecast (ptr @gBtlPause to ptr addrspace(271)), align 4
  %3 = icmp sgt i32 %2, 0, !dbg !53
  br i1 %3, label %4, label %18, !dbg !55

4:                                                ; preds = %0
  %5 = zext nneg i32 %2 to i64, !dbg !56
  br label %6, !dbg !57

6:                                                ; preds = %4, %15
  %7 = phi i64 [ 0, %4 ], [ %16, %15 ]
    #dbg_value(i64 %7, !49, !DIExpression(), !51)
  %8 = getelementptr inbounds nuw %struct.Pad, ptr @gPad, i64 %7, !dbg !58
  %9 = getelementptr inbounds nuw i8, ptr %8, i64 396, !dbg !61
  %10 = load i32, ptr %9, align 4, !dbg !61
  %11 = and i32 %10, 4096, !dbg !62
  %12 = icmp eq i32 %11, 0, !dbg !63
  br i1 %12, label %15, label %13, !dbg !64

13:                                               ; preds = %6
  %14 = trunc nuw nsw i64 %7 to i32, !dbg !65
  store i32 %14, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlPause to ptr addrspace(271)), i32 4), align 4, !dbg !65
  br label %38, !dbg !67

15:                                               ; preds = %6
  %16 = add nuw nsw i64 %7, 1, !dbg !68
    #dbg_value(i64 %16, !49, !DIExpression(), !51)
  %17 = icmp eq i64 %16, %5, !dbg !56
  br i1 %17, label %18, label %6, !dbg !69, !llvm.loop !70

18:                                               ; preds = %15, %0
  %19 = tail call i32 @Battle_GetMode() #7, !dbg !72
  %20 = icmp eq i32 %19, 7, !dbg !74
  br i1 %20, label %33, label %21, !dbg !75

21:                                               ; preds = %18
  %22 = tail call i32 @Port_NetActive() #7, !dbg !76
  %23 = icmp eq i32 %22, 0, !dbg !79
  br i1 %23, label %24, label %38, !dbg !80

24:                                               ; preds = %21
  %25 = call i32 @PadWatch_GetMissing(ptr noundef nonnull %1) #7, !dbg !81
  %26 = icmp eq i32 %25, 0, !dbg !83
  br i1 %26, label %37, label %27, !dbg !84

27:                                               ; preds = %24
  %28 = load i32, ptr %1, align 4, !dbg !85
  store i32 %28, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlPause to ptr addrspace(271)), i32 4), align 4, !dbg !87
  %29 = call ptr @Battle_GetWork() #7, !dbg !88
  %30 = getelementptr inbounds nuw i8, ptr %29, i64 6640, !dbg !89
  %31 = load i64, ptr %30, align 8, !dbg !90
  %32 = or i64 %31, 16640, !dbg !91
  store i64 %32, ptr %30, align 8, !dbg !92
  call void @Adx_PauseSeVoice() #7, !dbg !93
  call void @Snd_SetPause(i32 noundef 4, i32 noundef 1) #7, !dbg !94
  br label %38, !dbg !95

33:                                               ; preds = %18
  %34 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !96
  %35 = and i32 %34, 4096, !dbg !98
  %36 = icmp eq i32 %35, 0, !dbg !99
  br i1 %36, label %37, label %38, !dbg !100

37:                                               ; preds = %33, %24
  br label %38, !dbg !101

38:                                               ; preds = %33, %21, %37, %27, %13
  %39 = phi i32 [ 1, %13 ], [ 0, %21 ], [ 0, %27 ], [ 0, %37 ], [ 1, %33 ], !dbg !51
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #6, !dbg !102
  ret i32 %39, !dbg !103
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #3

; Function Attrs: noimplicitfloat
declare !dbg !104 dso_local i32 @Battle_GetMode() local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !106 dso_local i32 @Port_NetActive() local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !109 dso_local i32 @PadWatch_GetMissing(ptr noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !114 dso_local ptr @Battle_GetWork() local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !286 dso_local void @Adx_PauseSeVoice() local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !288 dso_local void @Snd_SetPause(i32 noundef, i32 noundef) local_unnamed_addr #4

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlPause_CheckStart() local_unnamed_addr #2 !dbg !292 {
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @gBtlPause to ptr addrspace(271)), !294, !DIExpression(), !296)
  %1 = tail call i32 @BattleReplay_IsActive() #7, !dbg !297
  %2 = icmp eq i32 %1, 0, !dbg !299
  br i1 %2, label %10, label %3, !dbg !300

3:                                                ; preds = %0
  %4 = tail call i32 @BattleReplay_IsLoaded() #7, !dbg !301
  %5 = icmp eq i32 %4, 0, !dbg !302
  br i1 %5, label %10, label %6, !dbg !303

6:                                                ; preds = %3
  %7 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !304
  %8 = lshr i32 %7, 12, !dbg !307
  %9 = and i32 %8, 1, !dbg !307
  br label %25, !dbg !307

10:                                               ; preds = %3, %0
    #dbg_value(i32 0, !295, !DIExpression(), !296)
  %11 = load i32, ptr addrspace(271) addrspacecast (ptr @gBtlPause to ptr addrspace(271)), align 4
  %12 = icmp sgt i32 %11, 0, !dbg !308
  br i1 %12, label %13, label %25, !dbg !310

13:                                               ; preds = %10
  %14 = zext nneg i32 %11 to i64, !dbg !311
  br label %18, !dbg !312

15:                                               ; preds = %18
  %16 = add nuw nsw i64 %19, 1, !dbg !313
    #dbg_value(i64 %16, !295, !DIExpression(), !296)
  %17 = icmp eq i64 %16, %14, !dbg !311
  br i1 %17, label %25, label %18, !dbg !314, !llvm.loop !315

18:                                               ; preds = %13, %15
  %19 = phi i64 [ 0, %13 ], [ %16, %15 ]
    #dbg_value(i64 %19, !295, !DIExpression(), !296)
  %20 = getelementptr inbounds nuw %struct.Pad, ptr @gPad, i64 %19, !dbg !317
  %21 = getelementptr inbounds nuw i8, ptr %20, i64 396, !dbg !320
  %22 = load i32, ptr %21, align 4, !dbg !320
  %23 = and i32 %22, 4096, !dbg !321
  %24 = icmp eq i32 %23, 0, !dbg !322
    #dbg_value(i64 %19, !295, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !296)
  br i1 %24, label %15, label %25, !dbg !323

25:                                               ; preds = %18, %15, %10, %6
  %26 = phi i32 [ %9, %6 ], [ 0, %10 ], [ 1, %18 ], [ 0, %15 ], !dbg !296
  ret i32 %26, !dbg !324
}

; Function Attrs: noimplicitfloat
declare !dbg !325 dso_local i32 @BattleReplay_IsActive() local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !327 dso_local i32 @BattleReplay_IsLoaded() local_unnamed_addr #4

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @BtlPause_GetPadCount() local_unnamed_addr #5 !dbg !328 {
  %1 = load i32, ptr @gBtlPause, align 4, !dbg !329
  ret i32 %1, !dbg !330
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @BtlPause_SetPad(i32 noundef %0) local_unnamed_addr #1 !dbg !331 {
    #dbg_value(i32 %0, !333, !DIExpression(), !334)
  store i32 %0, ptr getelementptr inbounds nuw (i8, ptr @gBtlPause, i64 4), align 4, !dbg !335
  ret void, !dbg !336
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlPause_GetMenuPad() local_unnamed_addr #2 !dbg !337 {
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @gBtlPause to ptr addrspace(271)), !339, !DIExpression(), !340)
  %1 = tail call i32 @BattleReplay_IsActive() #7, !dbg !341
  %2 = icmp eq i32 %1, 0, !dbg !343
  br i1 %2, label %6, label %3, !dbg !344

3:                                                ; preds = %0
  %4 = tail call i32 @BattleReplay_IsLoaded() #7, !dbg !345
  %5 = icmp eq i32 %4, 0, !dbg !346
  br i1 %5, label %6, label %8, !dbg !347

6:                                                ; preds = %3, %0
  %7 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlPause to ptr addrspace(271)), i32 4), align 4, !dbg !348
  br label %8, !dbg !349

8:                                                ; preds = %3, %6
  %9 = phi i32 [ %7, %6 ], [ 0, %3 ], !dbg !340
  ret i32 %9, !dbg !350
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @BtlPause_GetPad() local_unnamed_addr #5 !dbg !351 {
  %1 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gBtlPause, i64 4), align 4, !dbg !352
  ret i32 %1, !dbg !353
}

attributes #0 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #4 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #6 = { nounwind }
attributes #7 = { nobuiltin noimplicitfloat nounwind "no-builtins" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6, !7, !8}
!llvm.ident = !{!9}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/src/battle/hud_e_d.c", directory: "/src")
!2 = !{i32 7, !"Dwarf Version", i32 4}
!3 = !{i32 2, !"Debug Info Version", i32 3}
!4 = !{i32 1, !"wchar_size", i32 2}
!5 = !{i32 8, !"PIC Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{i32 1, !"MaxTLSAlign", i32 65536}
!8 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!9 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!10 = distinct !DISubprogram(name: "BtlPause_GetWork", scope: !11, file: !11, line: 21, type: !12, scopeLine: 21, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!11 = !DIFile(filename: "src/battle/hud_e_d.c", directory: "/src")
!12 = !DISubroutineType(types: !13)
!13 = !{!14}
!14 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !15, size: 64)
!15 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlPause", file: !16, line: 179, baseType: !17)
!16 = !DIFile(filename: "include/battle/hud_e.h", directory: "/src")
!17 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlPause", file: !16, line: 176, size: 64, elements: !18)
!18 = !{!19, !23}
!19 = !DIDerivedType(tag: DW_TAG_member, name: "padCount", scope: !17, file: !16, line: 177, baseType: !20, size: 32)
!20 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !21, line: 17, baseType: !22)
!21 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!22 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!23 = !DIDerivedType(tag: DW_TAG_member, name: "pad", scope: !17, file: !16, line: 178, baseType: !20, size: 32, offset: 32)
!24 = !DILocation(line: 22, column: 5, scope: !10, atomGroup: 1, atomRank: 1)
!25 = distinct !DISubprogram(name: "BtlPause_Reset", scope: !11, file: !11, line: 26, type: !26, scopeLine: 26, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!26 = !DISubroutineType(types: !27)
!27 = !{null}
!28 = !DILocation(line: 27, column: 29, scope: !25, atomGroup: 1, atomRank: 1)
!29 = !DILocation(line: 28, column: 1, scope: !25, atomGroup: 2, atomRank: 1)
!30 = distinct !DISubprogram(name: "BtlPause_Init", scope: !11, file: !11, line: 31, type: !31, scopeLine: 31, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !33, keyInstructions: true)
!31 = !DISubroutineType(types: !32)
!32 = !{null, !20}
!33 = !{!34}
!34 = !DILocalVariable(name: "padCount", arg: 1, scope: !30, file: !11, line: 31, type: !20)
!35 = !DILocation(line: 0, scope: !30)
!36 = !DILocation(line: 32, column: 34, scope: !30, atomGroup: 1, atomRank: 1)
!37 = !DILocation(line: 27, column: 29, scope: !25, inlinedAt: !38, atomGroup: 1, atomRank: 1)
!38 = distinct !DILocation(line: 33, column: 5, scope: !30)
!39 = !DILocation(line: 34, column: 1, scope: !30, atomGroup: 2, atomRank: 1)
!40 = distinct !DISubprogram(name: "BtlPause_Term", scope: !11, file: !11, line: 37, type: !26, scopeLine: 37, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!41 = !DILocation(line: 38, column: 1, scope: !40, atomGroup: 1, atomRank: 1)
!42 = distinct !DISubprogram(name: "BtlPause_CheckOpen", scope: !11, file: !11, line: 45, type: !43, scopeLine: 45, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !45, keyInstructions: true)
!43 = !DISubroutineType(types: !44)
!44 = !{!20}
!45 = !{!46, !48, !49}
!46 = !DILocalVariable(name: "work", scope: !42, file: !11, line: 46, type: !47)
!47 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !15, size: 32)
!48 = !DILocalVariable(name: "port", scope: !42, file: !11, line: 47, type: !20)
!49 = !DILocalVariable(name: "i", scope: !42, file: !11, line: 48, type: !20)
!50 = distinct !DIAssignID()
!51 = !DILocation(line: 0, scope: !42)
!52 = !DILocation(line: 47, column: 5, scope: !42)
!53 = !DILocation(line: 50, column: 19, scope: !54, atomGroup: 21, atomRank: 1)
!54 = distinct !DILexicalBlock(scope: !42, file: !11, line: 50, column: 5)
!55 = !DILocation(line: 50, column: 5, scope: !42, atomGroup: 22, atomRank: 1)
!56 = !DILocation(line: 50, column: 19, scope: !54, atomGroup: 3, atomRank: 1)
!57 = !DILocation(line: 50, column: 5, scope: !42)
!58 = !DILocation(line: 51, column: 13, scope: !59)
!59 = distinct !DILexicalBlock(scope: !60, file: !11, line: 51, column: 13)
!60 = distinct !DILexicalBlock(scope: !54, file: !11, line: 50, column: 42)
!61 = !DILocation(line: 51, column: 21, scope: !59)
!62 = !DILocation(line: 51, column: 33, scope: !59)
!63 = !DILocation(line: 51, column: 33, scope: !59, atomGroup: 5, atomRank: 2)
!64 = !DILocation(line: 51, column: 33, scope: !59, atomGroup: 5, atomRank: 1)
!65 = !DILocation(line: 52, column: 23, scope: !66, atomGroup: 6, atomRank: 1)
!66 = distinct !DILexicalBlock(scope: !59, file: !11, line: 51, column: 43)
!67 = !DILocation(line: 53, column: 13, scope: !66, atomGroup: 7, atomRank: 1)
!68 = !DILocation(line: 50, column: 38, scope: !54, atomGroup: 8, atomRank: 2)
!69 = !DILocation(line: 50, column: 5, scope: !42, atomGroup: 4, atomRank: 1)
!70 = distinct !{!70, !57, !71}
!71 = !DILocation(line: 55, column: 5, scope: !42)
!72 = !DILocation(line: 56, column: 9, scope: !73)
!73 = distinct !DILexicalBlock(scope: !42, file: !11, line: 56, column: 9)
!74 = !DILocation(line: 56, column: 26, scope: !73, atomGroup: 10, atomRank: 2)
!75 = !DILocation(line: 56, column: 26, scope: !73, atomGroup: 10, atomRank: 1)
!76 = !DILocation(line: 60, column: 13, scope: !77)
!77 = distinct !DILexicalBlock(scope: !78, file: !11, line: 60, column: 13)
!78 = distinct !DILexicalBlock(scope: !73, file: !11, line: 56, column: 32)
!79 = !DILocation(line: 60, column: 13, scope: !77, atomGroup: 11, atomRank: 2)
!80 = !DILocation(line: 60, column: 13, scope: !77, atomGroup: 11, atomRank: 1)
!81 = !DILocation(line: 64, column: 13, scope: !82)
!82 = distinct !DILexicalBlock(scope: !78, file: !11, line: 64, column: 13)
!83 = !DILocation(line: 64, column: 13, scope: !82, atomGroup: 13, atomRank: 2)
!84 = !DILocation(line: 64, column: 13, scope: !82, atomGroup: 13, atomRank: 1)
!85 = !DILocation(line: 65, column: 25, scope: !86, atomGroup: 14, atomRank: 2)
!86 = distinct !DILexicalBlock(scope: !82, file: !11, line: 64, column: 41)
!87 = !DILocation(line: 65, column: 23, scope: !86, atomGroup: 14, atomRank: 1)
!88 = !DILocation(line: 66, column: 13, scope: !86)
!89 = !DILocation(line: 66, column: 31, scope: !86)
!90 = !DILocation(line: 66, column: 37, scope: !86)
!91 = !DILocation(line: 66, column: 37, scope: !86, atomGroup: 15, atomRank: 2)
!92 = !DILocation(line: 66, column: 37, scope: !86, atomGroup: 15, atomRank: 1)
!93 = !DILocation(line: 67, column: 13, scope: !86)
!94 = !DILocation(line: 68, column: 13, scope: !86)
!95 = !DILocation(line: 69, column: 13, scope: !86, atomGroup: 16, atomRank: 1)
!96 = !DILocation(line: 71, column: 24, scope: !97)
!97 = distinct !DILexicalBlock(scope: !73, file: !11, line: 71, column: 16)
!98 = !DILocation(line: 71, column: 36, scope: !97)
!99 = !DILocation(line: 71, column: 36, scope: !97, atomGroup: 17, atomRank: 2)
!100 = !DILocation(line: 71, column: 36, scope: !97, atomGroup: 17, atomRank: 1)
!101 = !DILocation(line: 74, column: 5, scope: !42, atomGroup: 19, atomRank: 1)
!102 = !DILocation(line: 75, column: 1, scope: !42)
!103 = !DILocation(line: 75, column: 1, scope: !42, atomGroup: 20, atomRank: 1)
!104 = !DISubprogram(name: "Battle_GetMode", scope: !105, file: !105, line: 270, type: !43, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!105 = !DIFile(filename: "include/battle/battle.h", directory: "/src")
!106 = !DISubprogram(name: "Port_NetActive", scope: !11, file: !11, line: 59, type: !107, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!107 = !DISubroutineType(types: !108)
!108 = !{!22}
!109 = !DISubprogram(name: "PadWatch_GetMissing", scope: !110, file: !110, line: 50, type: !111, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!110 = !DIFile(filename: "include/sys/pad_watch.h", directory: "/src")
!111 = !DISubroutineType(types: !112)
!112 = !{!20, !113}
!113 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !20, size: 64)
!114 = !DISubprogram(name: "Battle_GetWork", scope: !105, file: !105, line: 263, type: !115, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!115 = !DISubroutineType(types: !116)
!116 = !{!117}
!117 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !118, size: 64)
!118 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleWork", file: !105, line: 260, baseType: !119)
!119 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleWork", file: !105, line: 252, size: 53248, elements: !120)
!120 = !{!121, !226, !236, !266, !283, !284, !285}
!121 = !DIDerivedType(tag: DW_TAG_member, name: "setup", scope: !119, file: !105, line: 253, baseType: !122, size: 11584)
!122 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleSetup", file: !105, line: 210, baseType: !123)
!123 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleSetup", file: !105, line: 201, size: 11584, elements: !124)
!124 = !{!125, !131, !132, !145, !160, !161, !224, !225}
!125 = !DIDerivedType(tag: DW_TAG_member, name: "magic", scope: !123, file: !105, line: 202, baseType: !126, size: 32)
!126 = !DICompositeType(tag: DW_TAG_array_type, baseType: !127, size: 32, elements: !129)
!127 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !21, line: 14, baseType: !128)
!128 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!129 = !{!130}
!130 = !DISubrange(count: 4)
!131 = !DIDerivedType(tag: DW_TAG_member, name: "version", scope: !123, file: !105, line: 203, baseType: !20, size: 32, offset: 32)
!132 = !DIDerivedType(tag: DW_TAG_member, name: "rule", scope: !123, file: !105, line: 204, baseType: !133, size: 288, offset: 64)
!133 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleRule", file: !105, line: 189, baseType: !134)
!134 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleRule", file: !105, line: 179, size: 288, elements: !135)
!135 = !{!136, !137, !138, !139, !140, !141, !142, !143, !144}
!136 = !DIDerivedType(tag: DW_TAG_member, name: "mode", scope: !134, file: !105, line: 180, baseType: !20, size: 32)
!137 = !DIDerivedType(tag: DW_TAG_member, name: "bgm", scope: !134, file: !105, line: 181, baseType: !20, size: 32, offset: 32)
!138 = !DIDerivedType(tag: DW_TAG_member, name: "timeLimit", scope: !134, file: !105, line: 182, baseType: !20, size: 32, offset: 64)
!139 = !DIDerivedType(tag: DW_TAG_member, name: "announcer", scope: !134, file: !105, line: 183, baseType: !20, size: 32, offset: 96)
!140 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !134, file: !105, line: 184, baseType: !20, size: 32, offset: 128)
!141 = !DIDerivedType(tag: DW_TAG_member, name: "stage", scope: !134, file: !105, line: 185, baseType: !20, size: 32, offset: 160)
!142 = !DIDerivedType(tag: DW_TAG_member, name: "unk18", scope: !134, file: !105, line: 186, baseType: !20, size: 32, offset: 192)
!143 = !DIDerivedType(tag: DW_TAG_member, name: "screenMode", scope: !134, file: !105, line: 187, baseType: !20, size: 32, offset: 224)
!144 = !DIDerivedType(tag: DW_TAG_member, name: "curStage", scope: !134, file: !105, line: 188, baseType: !20, size: 32, offset: 256)
!145 = !DIDerivedType(tag: DW_TAG_member, name: "option", scope: !123, file: !105, line: 205, baseType: !146, size: 1152, offset: 352)
!146 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleOption", file: !105, line: 198, baseType: !147)
!147 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleOption", file: !105, line: 192, size: 1152, elements: !148)
!148 = !{!149, !150, !154, !155, !156}
!149 = !DIDerivedType(tag: DW_TAG_member, name: "isSet", scope: !147, file: !105, line: 193, baseType: !20, size: 32)
!150 = !DIDerivedType(tag: DW_TAG_member, name: "optA", scope: !147, file: !105, line: 194, baseType: !151, size: 64, offset: 32)
!151 = !DICompositeType(tag: DW_TAG_array_type, baseType: !20, size: 64, elements: !152)
!152 = !{!153}
!153 = !DISubrange(count: 2)
!154 = !DIDerivedType(tag: DW_TAG_member, name: "optB", scope: !147, file: !105, line: 195, baseType: !151, size: 64, offset: 96)
!155 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !147, file: !105, line: 196, baseType: !20, size: 32, offset: 160)
!156 = !DIDerivedType(tag: DW_TAG_member, name: "unk18", scope: !147, file: !105, line: 197, baseType: !157, size: 960, offset: 192)
!157 = !DICompositeType(tag: DW_TAG_array_type, baseType: !127, size: 960, elements: !158)
!158 = !{!159}
!159 = !DISubrange(count: 120)
!160 = !DIDerivedType(tag: DW_TAG_member, name: "script", scope: !123, file: !105, line: 206, baseType: !20, size: 32, offset: 1504)
!161 = !DIDerivedType(tag: DW_TAG_member, name: "sides", scope: !123, file: !105, line: 207, baseType: !162, size: 9984, offset: 1536)
!162 = !DICompositeType(tag: DW_TAG_array_type, baseType: !163, size: 9984, elements: !152)
!163 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleSide", file: !105, line: 176, baseType: !164)
!164 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleSide", file: !105, line: 162, size: 4992, elements: !165)
!165 = !{!166, !167, !200, !201, !202, !203, !204, !205, !206, !214, !221, !222, !223}
!166 = !DIDerivedType(tag: DW_TAG_member, name: "memberCount", scope: !164, file: !105, line: 163, baseType: !20, size: 32)
!167 = !DIDerivedType(tag: DW_TAG_member, name: "members", scope: !164, file: !105, line: 164, baseType: !168, size: 4000, offset: 32)
!168 = !DICompositeType(tag: DW_TAG_array_type, baseType: !169, size: 4000, elements: !198)
!169 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleMember", file: !105, line: 147, baseType: !170)
!170 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleMember", file: !105, line: 132, size: 800, elements: !171)
!171 = !{!172, !173, !174, !175, !176, !179, !189, !191, !192, !194, !196}
!172 = !DIDerivedType(tag: DW_TAG_member, name: "chara", scope: !170, file: !105, line: 133, baseType: !20, size: 32)
!173 = !DIDerivedType(tag: DW_TAG_member, name: "costume", scope: !170, file: !105, line: 134, baseType: !20, size: 32, offset: 32)
!174 = !DIDerivedType(tag: DW_TAG_member, name: "variant", scope: !170, file: !105, line: 135, baseType: !20, size: 32, offset: 64)
!175 = !DIDerivedType(tag: DW_TAG_member, name: "cpuLevel", scope: !170, file: !105, line: 136, baseType: !20, size: 32, offset: 96)
!176 = !DIDerivedType(tag: DW_TAG_member, name: "health", scope: !170, file: !105, line: 137, baseType: !177, size: 32, offset: 128)
!177 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !21, line: 21, baseType: !178)
!178 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!179 = !DIDerivedType(tag: DW_TAG_member, name: "items", scope: !170, file: !105, line: 138, baseType: !180, size: 128, offset: 160)
!180 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleItemSet", file: !105, line: 129, baseType: !181)
!181 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleItemSet", file: !105, line: 127, size: 128, elements: !182)
!182 = !{!183}
!183 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !181, file: !105, line: 128, baseType: !184, size: 128)
!184 = !DICompositeType(tag: DW_TAG_array_type, baseType: !185, size: 128, elements: !187)
!185 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !21, line: 16, baseType: !186)
!186 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!187 = !{!188}
!188 = !DISubrange(count: 8)
!189 = !DIDerivedType(tag: DW_TAG_member, name: "bonus", scope: !170, file: !105, line: 139, baseType: !190, size: 256, offset: 288)
!190 = !DICompositeType(tag: DW_TAG_array_type, baseType: !20, size: 256, elements: !187)
!191 = !DIDerivedType(tag: DW_TAG_member, name: "aiType", scope: !170, file: !105, line: 141, baseType: !20, size: 32, offset: 544)
!192 = !DIDerivedType(tag: DW_TAG_member, name: "ability", scope: !170, file: !105, line: 143, baseType: !193, size: 128, offset: 576)
!193 = !DICompositeType(tag: DW_TAG_array_type, baseType: !20, size: 128, elements: !129)
!194 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !170, file: !105, line: 144, baseType: !195, size: 32, offset: 704)
!195 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!196 = !DIDerivedType(tag: DW_TAG_member, name: "buf", scope: !170, file: !105, line: 146, baseType: !197, size: 64, offset: 736)
!197 = !DICompositeType(tag: DW_TAG_array_type, baseType: !195, size: 64, elements: !152)
!198 = !{!199}
!199 = !DISubrange(count: 5)
!200 = !DIDerivedType(tag: DW_TAG_member, name: "lead", scope: !164, file: !105, line: 165, baseType: !20, size: 32, offset: 4032)
!201 = !DIDerivedType(tag: DW_TAG_member, name: "unk1FC", scope: !164, file: !105, line: 166, baseType: !20, size: 32, offset: 4064)
!202 = !DIDerivedType(tag: DW_TAG_member, name: "unk200", scope: !164, file: !105, line: 167, baseType: !20, size: 32, offset: 4096)
!203 = !DIDerivedType(tag: DW_TAG_member, name: "pad", scope: !164, file: !105, line: 168, baseType: !20, size: 32, offset: 4128)
!204 = !DIDerivedType(tag: DW_TAG_member, name: "control", scope: !164, file: !105, line: 169, baseType: !20, size: 32, offset: 4160)
!205 = !DIDerivedType(tag: DW_TAG_member, name: "unk20C", scope: !164, file: !105, line: 170, baseType: !20, size: 32, offset: 4192)
!206 = !DIDerivedType(tag: DW_TAG_member, name: "charaBits", scope: !164, file: !105, line: 171, baseType: !207, size: 512, offset: 4224)
!207 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleCharaBits", file: !105, line: 159, baseType: !208)
!208 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleCharaBits", file: !105, line: 157, size: 512, elements: !209)
!209 = !{!210}
!210 = !DIDerivedType(tag: DW_TAG_member, name: "bits", scope: !208, file: !105, line: 158, baseType: !211, size: 512)
!211 = !DICompositeType(tag: DW_TAG_array_type, baseType: !212, size: 512, elements: !187)
!212 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !21, line: 20, baseType: !213)
!213 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!214 = !DIDerivedType(tag: DW_TAG_member, name: "startForm", scope: !164, file: !105, line: 172, baseType: !215, size: 96, offset: 4736)
!215 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleForm", file: !105, line: 154, baseType: !216)
!216 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleForm", file: !105, line: 150, size: 96, elements: !217)
!217 = !{!218, !219, !220}
!218 = !DIDerivedType(tag: DW_TAG_member, name: "chara", scope: !216, file: !105, line: 151, baseType: !20, size: 32)
!219 = !DIDerivedType(tag: DW_TAG_member, name: "costume", scope: !216, file: !105, line: 152, baseType: !20, size: 32, offset: 32)
!220 = !DIDerivedType(tag: DW_TAG_member, name: "variant", scope: !216, file: !105, line: 153, baseType: !20, size: 32, offset: 64)
!221 = !DIDerivedType(tag: DW_TAG_member, name: "form", scope: !164, file: !105, line: 173, baseType: !215, size: 96, offset: 4832)
!222 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !164, file: !105, line: 174, baseType: !20, size: 32, offset: 4928)
!223 = !DIDerivedType(tag: DW_TAG_member, name: "modelSlot", scope: !164, file: !105, line: 175, baseType: !20, size: 32, offset: 4960)
!224 = !DIDerivedType(tag: DW_TAG_member, name: "unk5A0", scope: !123, file: !105, line: 208, baseType: !20, size: 32, offset: 11520)
!225 = !DIDerivedType(tag: DW_TAG_member, name: "unk5A4", scope: !123, file: !105, line: 209, baseType: !20, size: 32, offset: 11552)
!226 = !DIDerivedType(tag: DW_TAG_member, name: "pool", scope: !119, file: !105, line: 254, baseType: !227, size: 40064, offset: 11584)
!227 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleMemberPool", file: !105, line: 217, baseType: !228)
!228 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleMemberPool", file: !105, line: 213, size: 40064, elements: !229)
!229 = !{!230, !231, !232}
!230 = !DIDerivedType(tag: DW_TAG_member, name: "cur", scope: !228, file: !105, line: 214, baseType: !20, size: 32)
!231 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !228, file: !105, line: 215, baseType: !20, size: 32, offset: 32)
!232 = !DIDerivedType(tag: DW_TAG_member, name: "members", scope: !228, file: !105, line: 216, baseType: !233, size: 40000, offset: 64)
!233 = !DICompositeType(tag: DW_TAG_array_type, baseType: !169, size: 40000, elements: !234)
!234 = !{!235}
!235 = !DISubrange(count: 50)
!236 = !DIDerivedType(tag: DW_TAG_member, name: "result", scope: !119, file: !105, line: 255, baseType: !237, size: 576, offset: 51648)
!237 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleResult", file: !105, line: 233, baseType: !238)
!238 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleResult", file: !105, line: 221, size: 576, elements: !239)
!239 = !{!240, !241, !242, !243, !244, !245, !246, !247, !248, !250, !265}
!240 = !DIDerivedType(tag: DW_TAG_member, name: "winner", scope: !238, file: !105, line: 222, baseType: !20, size: 32)
!241 = !DIDerivedType(tag: DW_TAG_member, name: "reason", scope: !238, file: !105, line: 223, baseType: !20, size: 32, offset: 32)
!242 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !238, file: !105, line: 224, baseType: !20, size: 32, offset: 64)
!243 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !238, file: !105, line: 225, baseType: !20, size: 32, offset: 96)
!244 = !DIDerivedType(tag: DW_TAG_member, name: "eventSummary", scope: !238, file: !105, line: 226, baseType: !212, size: 64, offset: 128)
!245 = !DIDerivedType(tag: DW_TAG_member, name: "frames", scope: !238, file: !105, line: 227, baseType: !20, size: 32, offset: 192)
!246 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C", scope: !238, file: !105, line: 228, baseType: !151, size: 64, offset: 224)
!247 = !DIDerivedType(tag: DW_TAG_member, name: "unk24", scope: !238, file: !105, line: 229, baseType: !151, size: 64, offset: 288)
!248 = !DIDerivedType(tag: DW_TAG_member, name: "health", scope: !238, file: !105, line: 230, baseType: !249, size: 64, offset: 352)
!249 = !DICompositeType(tag: DW_TAG_array_type, baseType: !177, size: 64, elements: !152)
!250 = !DIDerivedType(tag: DW_TAG_member, name: "clock", scope: !238, file: !105, line: 231, baseType: !251, size: 128, offset: 416)
!251 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlClock", file: !105, line: 124, baseType: !252)
!252 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlClock", file: !105, line: 116, size: 128, elements: !253)
!253 = !{!254, !257, !260, !261, !262, !263, !264}
!254 = !DIDerivedType(tag: DW_TAG_member, name: "ticks", scope: !252, file: !105, line: 117, baseType: !255, size: 32)
!255 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !21, line: 18, baseType: !256)
!256 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!257 = !DIDerivedType(tag: DW_TAG_member, name: "hours", scope: !252, file: !105, line: 118, baseType: !258, size: 16, offset: 32)
!258 = !DIDerivedType(tag: DW_TAG_typedef, name: "s16", file: !21, line: 15, baseType: !259)
!259 = !DIBasicType(name: "short", size: 16, encoding: DW_ATE_signed)
!260 = !DIDerivedType(tag: DW_TAG_member, name: "minutes", scope: !252, file: !105, line: 119, baseType: !258, size: 16, offset: 48)
!261 = !DIDerivedType(tag: DW_TAG_member, name: "seconds", scope: !252, file: !105, line: 120, baseType: !258, size: 16, offset: 64)
!262 = !DIDerivedType(tag: DW_TAG_member, name: "ms", scope: !252, file: !105, line: 121, baseType: !258, size: 16, offset: 80)
!263 = !DIDerivedType(tag: DW_TAG_member, name: "timeLeft", scope: !252, file: !105, line: 122, baseType: !258, size: 16, offset: 96)
!264 = !DIDerivedType(tag: DW_TAG_member, name: "unkE", scope: !252, file: !105, line: 123, baseType: !258, size: 16, offset: 112)
!265 = !DIDerivedType(tag: DW_TAG_member, name: "unk44", scope: !238, file: !105, line: 232, baseType: !20, size: 32, offset: 544)
!266 = !DIDerivedType(tag: DW_TAG_member, name: "events", scope: !119, file: !105, line: 256, baseType: !267, size: 896, offset: 52224)
!267 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleEvents", file: !105, line: 249, baseType: !268)
!268 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleEvents", file: !105, line: 243, size: 896, elements: !269)
!269 = !{!270, !271, !272, !281, !282}
!270 = !DIDerivedType(tag: DW_TAG_member, name: "script", scope: !268, file: !105, line: 244, baseType: !20, size: 32)
!271 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !268, file: !105, line: 245, baseType: !20, size: 32, offset: 32)
!272 = !DIDerivedType(tag: DW_TAG_member, name: "set", scope: !268, file: !105, line: 246, baseType: !273, size: 768, offset: 64)
!273 = !DICompositeType(tag: DW_TAG_array_type, baseType: !274, size: 768, elements: !152)
!274 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleEventSet", file: !105, line: 240, baseType: !275)
!275 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleEventSet", file: !105, line: 236, size: 384, elements: !276)
!276 = !{!277, !279, !280}
!277 = !DIDerivedType(tag: DW_TAG_member, name: "now", scope: !275, file: !105, line: 237, baseType: !278, size: 128)
!278 = !DICompositeType(tag: DW_TAG_array_type, baseType: !212, size: 128, elements: !152)
!279 = !DIDerivedType(tag: DW_TAG_member, name: "prev", scope: !275, file: !105, line: 238, baseType: !278, size: 128, offset: 128)
!280 = !DIDerivedType(tag: DW_TAG_member, name: "held", scope: !275, file: !105, line: 239, baseType: !278, size: 128, offset: 256)
!281 = !DIDerivedType(tag: DW_TAG_member, name: "interrupt", scope: !268, file: !105, line: 247, baseType: !20, size: 32, offset: 832)
!282 = !DIDerivedType(tag: DW_TAG_member, name: "waitFlag", scope: !268, file: !105, line: 248, baseType: !20, size: 32, offset: 864)
!283 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !119, file: !105, line: 257, baseType: !212, size: 64, offset: 53120)
!284 = !DIDerivedType(tag: DW_TAG_member, name: "running", scope: !119, file: !105, line: 258, baseType: !20, size: 32, offset: 53184)
!285 = !DIDerivedType(tag: DW_TAG_member, name: "unk19FC", scope: !119, file: !105, line: 259, baseType: !20, size: 32, offset: 53216)
!286 = !DISubprogram(name: "Adx_PauseSeVoice", scope: !287, file: !287, line: 51, type: !26, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!287 = !DIFile(filename: "include/sys/adx.h", directory: "/src")
!288 = !DISubprogram(name: "Snd_SetPause", scope: !289, file: !289, line: 205, type: !290, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!289 = !DIFile(filename: "include/sys/snd.h", directory: "/src")
!290 = !DISubroutineType(types: !291)
!291 = !{null, !20, !20}
!292 = distinct !DISubprogram(name: "BtlPause_CheckStart", scope: !11, file: !11, line: 78, type: !43, scopeLine: 78, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !293, keyInstructions: true)
!293 = !{!294, !295}
!294 = !DILocalVariable(name: "work", scope: !292, file: !11, line: 79, type: !47)
!295 = !DILocalVariable(name: "i", scope: !292, file: !11, line: 80, type: !20)
!296 = !DILocation(line: 0, scope: !292)
!297 = !DILocation(line: 82, column: 9, scope: !298)
!298 = distinct !DILexicalBlock(scope: !292, file: !11, line: 82, column: 9)
!299 = !DILocation(line: 82, column: 9, scope: !298, atomGroup: 2, atomRank: 2)
!300 = !DILocation(line: 82, column: 33, scope: !298, atomGroup: 2, atomRank: 1)
!301 = !DILocation(line: 82, column: 36, scope: !298)
!302 = !DILocation(line: 82, column: 36, scope: !298, atomGroup: 3, atomRank: 2)
!303 = !DILocation(line: 82, column: 33, scope: !298, atomGroup: 3, atomRank: 1)
!304 = !DILocation(line: 83, column: 21, scope: !305)
!305 = distinct !DILexicalBlock(scope: !306, file: !11, line: 83, column: 13)
!306 = distinct !DILexicalBlock(scope: !298, file: !11, line: 82, column: 61)
!307 = !DILocation(line: 0, scope: !306)
!308 = !DILocation(line: 88, column: 19, scope: !309, atomGroup: 23, atomRank: 1)
!309 = distinct !DILexicalBlock(scope: !292, file: !11, line: 88, column: 5)
!310 = !DILocation(line: 88, column: 5, scope: !292, atomGroup: 24, atomRank: 1)
!311 = !DILocation(line: 88, column: 19, scope: !309, atomGroup: 8, atomRank: 1)
!312 = !DILocation(line: 88, column: 5, scope: !292)
!313 = !DILocation(line: 88, column: 38, scope: !309, atomGroup: 12, atomRank: 2)
!314 = !DILocation(line: 88, column: 5, scope: !292, atomGroup: 9, atomRank: 1)
!315 = distinct !{!315, !312, !316}
!316 = !DILocation(line: 92, column: 5, scope: !292)
!317 = !DILocation(line: 89, column: 13, scope: !318)
!318 = distinct !DILexicalBlock(scope: !319, file: !11, line: 89, column: 13)
!319 = distinct !DILexicalBlock(scope: !309, file: !11, line: 88, column: 42)
!320 = !DILocation(line: 89, column: 21, scope: !318)
!321 = !DILocation(line: 89, column: 33, scope: !318)
!322 = !DILocation(line: 89, column: 33, scope: !318, atomGroup: 10, atomRank: 2)
!323 = !DILocation(line: 89, column: 33, scope: !318, atomGroup: 10, atomRank: 1)
!324 = !DILocation(line: 94, column: 1, scope: !292, atomGroup: 15, atomRank: 1)
!325 = !DISubprogram(name: "BattleReplay_IsActive", scope: !326, file: !326, line: 147, type: !43, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!326 = !DIFile(filename: "include/battle/battle_setup.h", directory: "/src")
!327 = !DISubprogram(name: "BattleReplay_IsLoaded", scope: !326, file: !326, line: 148, type: !43, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!328 = distinct !DISubprogram(name: "BtlPause_GetPadCount", scope: !11, file: !11, line: 97, type: !43, scopeLine: 97, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!329 = !DILocation(line: 98, column: 32, scope: !328, atomGroup: 1, atomRank: 2)
!330 = !DILocation(line: 98, column: 5, scope: !328, atomGroup: 1, atomRank: 1)
!331 = distinct !DISubprogram(name: "BtlPause_SetPad", scope: !11, file: !11, line: 102, type: !31, scopeLine: 102, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !332, keyInstructions: true)
!332 = !{!333}
!333 = !DILocalVariable(name: "pad", arg: 1, scope: !331, file: !11, line: 102, type: !20)
!334 = !DILocation(line: 0, scope: !331)
!335 = !DILocation(line: 103, column: 29, scope: !331, atomGroup: 1, atomRank: 1)
!336 = !DILocation(line: 104, column: 1, scope: !331, atomGroup: 2, atomRank: 1)
!337 = distinct !DISubprogram(name: "BtlPause_GetMenuPad", scope: !11, file: !11, line: 107, type: !43, scopeLine: 107, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !338, keyInstructions: true)
!338 = !{!339}
!339 = !DILocalVariable(name: "work", scope: !337, file: !11, line: 108, type: !47)
!340 = !DILocation(line: 0, scope: !337)
!341 = !DILocation(line: 110, column: 9, scope: !342)
!342 = distinct !DILexicalBlock(scope: !337, file: !11, line: 110, column: 9)
!343 = !DILocation(line: 110, column: 9, scope: !342, atomGroup: 2, atomRank: 2)
!344 = !DILocation(line: 110, column: 33, scope: !342, atomGroup: 2, atomRank: 1)
!345 = !DILocation(line: 110, column: 36, scope: !342)
!346 = !DILocation(line: 110, column: 36, scope: !342, atomGroup: 3, atomRank: 2)
!347 = !DILocation(line: 110, column: 33, scope: !342, atomGroup: 3, atomRank: 1)
!348 = !DILocation(line: 113, column: 18, scope: !337, atomGroup: 5, atomRank: 2)
!349 = !DILocation(line: 113, column: 5, scope: !337, atomGroup: 5, atomRank: 1)
!350 = !DILocation(line: 114, column: 1, scope: !337, atomGroup: 6, atomRank: 1)
!351 = distinct !DISubprogram(name: "BtlPause_GetPad", scope: !11, file: !11, line: 117, type: !43, scopeLine: 117, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!352 = !DILocation(line: 118, column: 32, scope: !351, atomGroup: 1, atomRank: 2)
!353 = !DILocation(line: 118, column: 5, scope: !351, atomGroup: 1, atomRank: 1)
