; ModuleID = '/tmp/bt3-pc-duelo-579/src/menu/menu_g_b.c'
source_filename = "/tmp/bt3-pc-duelo-579/src/menu/menu_g_b.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

@gMenuArc5 = external local_unnamed_addr global i32, align 4
@gProgress = external local_unnamed_addr global i32, align 4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @Duel_Main() local_unnamed_addr #0 !dbg !10 {
    #dbg_value(i32 0, !18, !DIExpression(), !21)
    #dbg_value(i32 0, !19, !DIExpression(), !21)
    #dbg_value(i32 1, !20, !DIExpression(), !21)
  %1 = load ptr addrspace(271), ptr @gMenuArc5, align 4, !dbg !22
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !24
  br i1 %2, label %3, label %9, !dbg !25

3:                                                ; preds = %0
  %4 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !26
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4, !dbg !28
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !28
  %7 = tail call ptr @File_LoadSync(i32 noundef %6, ptr noundef null, i32 noundef 0) #3, !dbg !29
  %8 = addrspacecast ptr %7 to ptr addrspace(271), !dbg !30
  store ptr addrspace(271) %8, ptr @gMenuArc5, align 4, !dbg !31
  br label %9, !dbg !32

9:                                                ; preds = %3, %0
  br label %10, !dbg !33

10:                                               ; preds = %9, %38
    #dbg_value(i32 1, !20, !DIExpression(), !21)
    #dbg_value(i32 0, !19, !DIExpression(), !21)
  %11 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !34
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 24, !dbg !36
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !37
  switch i32 %13, label %38 [
    i32 38, label %14
    i32 39, label %16
    i32 40, label %27
    i32 41, label %40
  ], !dbg !38

14:                                               ; preds = %10
  %15 = tail call i32 @Port_ModMenuReturnFromSelect() #3, !dbg !39
    #dbg_value(i32 0, !20, !DIExpression(), !21)
    #dbg_value(i32 1, !19, !DIExpression(), !21)
  br label %40, !dbg !41

16:                                               ; preds = %10
  %17 = tail call i32 @CharSel_Run(i32 noundef 2) #3, !dbg !42
  %18 = icmp eq i32 %17, 0, !dbg !44
  tail call void @Adx_StopAll() #3, !dbg !45
    #dbg_value(i32 0, !18, !DIExpression(), !21)
    #dbg_value(i32 0, !18, !DIExpression(), !21)
  br i1 %18, label %19, label %48, !dbg !46

19:                                               ; preds = %16
  %20 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !47
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 24, !dbg !49
  store i32 38, ptr addrspace(271) %21, align 4, !dbg !50
  %22 = tail call i32 @Port_NetSession() #3, !dbg !51
  %23 = icmp eq i32 %22, 0, !dbg !53
  br i1 %23, label %24, label %43, !dbg !54

24:                                               ; preds = %19
  %25 = tail call i32 @Port_ModMenuReturnFromSelect() #3, !dbg !55
  %26 = icmp eq i32 %25, 0, !dbg !56
  br i1 %26, label %38, label %43, !dbg !57

27:                                               ; preds = %10
  %28 = tail call i32 @TeamSel_Run(i32 noundef 2) #3, !dbg !58
  %29 = icmp eq i32 %28, 0, !dbg !60
  tail call void @Adx_StopAll() #3, !dbg !61
    #dbg_value(i32 0, !18, !DIExpression(), !21)
    #dbg_value(i32 0, !18, !DIExpression(), !21)
  br i1 %29, label %30, label %48, !dbg !62

30:                                               ; preds = %27
  %31 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !63
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 24, !dbg !65
  store i32 38, ptr addrspace(271) %32, align 4, !dbg !66
  %33 = tail call i32 @Port_NetSession() #3, !dbg !67
  %34 = icmp eq i32 %33, 0, !dbg !69
  br i1 %34, label %35, label %43, !dbg !70

35:                                               ; preds = %30
  %36 = tail call i32 @Port_ModMenuReturnFromSelect() #3, !dbg !71
  %37 = icmp eq i32 %36, 0, !dbg !72
  br i1 %37, label %38, label %43, !dbg !73

38:                                               ; preds = %35, %24, %10
    #dbg_value(i32 1, !20, !DIExpression(), !21)
    #dbg_value(i32 0, !19, !DIExpression(), !21)
  %39 = tail call i32 @sceGsSyncPath(i32 noundef 0, i16 noundef 0) #3, !dbg !74
  br label %10, !dbg !75, !llvm.loop !76

40:                                               ; preds = %10, %14
  %41 = phi i32 [ 4, %14 ], [ 39, %10 ]
  %42 = phi i32 [ 0, %14 ], [ 1, %10 ]
  tail call void @Adx_StopAll() #3, !dbg !78
  br label %43, !dbg !78

43:                                               ; preds = %30, %35, %19, %24, %40
  %44 = phi i32 [ %41, %40 ], [ 4, %24 ], [ 4, %19 ], [ 4, %35 ], [ 4, %30 ]
  %45 = phi i32 [ %42, %40 ], [ 0, %24 ], [ 0, %19 ], [ 0, %35 ], [ 0, %30 ]
  %46 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !78
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 24, !dbg !78
  store i32 %44, ptr addrspace(271) %47, align 4, !dbg !78
  br label %48, !dbg !74

48:                                               ; preds = %27, %16, %43
  %49 = phi i32 [ %45, %43 ], [ 1, %16 ], [ 1, %27 ]
    #dbg_value(i32 %49, !20, !DIExpression(), !21)
    #dbg_value(i32 1, !19, !DIExpression(), !21)
  %50 = tail call i32 @sceGsSyncPath(i32 noundef 0, i16 noundef 0) #3, !dbg !74
  %51 = load ptr addrspace(271), ptr @gMenuArc5, align 4, !dbg !79
  %52 = icmp eq ptr addrspace(271) %51, null, !dbg !81
  br i1 %52, label %55, label %53, !dbg !82

53:                                               ; preds = %48
  %54 = addrspacecast ptr addrspace(271) %51 to ptr, !dbg !83
  tail call void @Heap_Free(ptr noundef %54) #3, !dbg !85
  store ptr addrspace(271) null, ptr @gMenuArc5, align 4, !dbg !86
  br label %55, !dbg !87

55:                                               ; preds = %53, %48
  ret i32 %49, !dbg !88
}

; Function Attrs: noimplicitfloat
declare !dbg !89 dso_local ptr @File_LoadSync(i32 noundef, ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !94 dso_local i32 @Port_ModMenuReturnFromSelect() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !97 dso_local void @Adx_StopAll() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !100 dso_local i32 @CharSel_Run(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !103 dso_local i32 @Port_NetSession() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !104 dso_local i32 @TeamSel_Run(i32 noundef) local_unnamed_addr #1

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @Duel_Mode41(i32 noundef %0) local_unnamed_addr #2 !dbg !105 {
    #dbg_value(i32 %0, !107, !DIExpression(), !108)
  ret i32 1, !dbg !109
}

; Function Attrs: noimplicitfloat
declare !dbg !110 dso_local i32 @sceGsSyncPath(i32 noundef, i16 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !115 dso_local void @Heap_Free(ptr noundef) local_unnamed_addr #1

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { nobuiltin noimplicitfloat nounwind "no-builtins" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6, !7, !8}
!llvm.ident = !{!9}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/tmp/bt3-pc-duelo-579/src/menu/menu_g_b.c", directory: "/tmp/bt3-pc-duelo-579")
!2 = !{i32 7, !"Dwarf Version", i32 4}
!3 = !{i32 2, !"Debug Info Version", i32 3}
!4 = !{i32 1, !"wchar_size", i32 2}
!5 = !{i32 8, !"PIC Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{i32 1, !"MaxTLSAlign", i32 65536}
!8 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!9 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!10 = distinct !DISubprogram(name: "Duel_Main", scope: !11, file: !11, line: 23, type: !12, scopeLine: 23, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !17, keyInstructions: true)
!11 = !DIFile(filename: "src/menu/menu_g_b.c", directory: "/tmp/bt3-pc-duelo-579")
!12 = !DISubroutineType(types: !13)
!13 = !{!14}
!14 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !15, line: 17, baseType: !16)
!15 = !DIFile(filename: "port/include/port_compat.h", directory: "/tmp/bt3-pc-duelo-579")
!16 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!17 = !{!18, !19, !20}
!18 = !DILocalVariable(name: "bgm", scope: !10, file: !11, line: 24, type: !14)
!19 = !DILocalVariable(name: "done", scope: !10, file: !11, line: 25, type: !14)
!20 = !DILocalVariable(name: "result", scope: !10, file: !11, line: 26, type: !14)
!21 = !DILocation(line: 0, scope: !10)
!22 = !DILocation(line: 28, column: 9, scope: !23)
!23 = distinct !DILexicalBlock(scope: !10, file: !11, line: 28, column: 9)
!24 = !DILocation(line: 28, column: 19, scope: !23, atomGroup: 4, atomRank: 2)
!25 = !DILocation(line: 28, column: 19, scope: !23, atomGroup: 4, atomRank: 1)
!26 = !DILocation(line: 29, column: 35, scope: !27)
!27 = distinct !DILexicalBlock(scope: !23, file: !11, line: 28, column: 25)
!28 = !DILocation(line: 29, column: 46, scope: !27)
!29 = !DILocation(line: 29, column: 21, scope: !27, atomGroup: 5, atomRank: 3)
!30 = !DILocation(line: 29, column: 21, scope: !27, atomGroup: 5, atomRank: 2)
!31 = !DILocation(line: 29, column: 19, scope: !27, atomGroup: 5, atomRank: 1)
!32 = !DILocation(line: 30, column: 5, scope: !27)
!33 = !DILocation(line: 31, column: 5, scope: !10)
!34 = !DILocation(line: 32, column: 17, scope: !35)
!35 = distinct !DILexicalBlock(scope: !10, file: !11, line: 31, column: 8)
!36 = !DILocation(line: 32, column: 28, scope: !35)
!37 = !DILocation(line: 32, column: 28, scope: !35, atomGroup: 6, atomRank: 2)
!38 = !DILocation(line: 32, column: 9, scope: !35, atomGroup: 6, atomRank: 1)
!39 = !DILocation(line: 35, column: 13, scope: !40)
!40 = distinct !DILexicalBlock(scope: !35, file: !11, line: 32, column: 34)
!41 = !DILocation(line: 40, column: 13, scope: !40, atomGroup: 10, atomRank: 1)
!42 = !DILocation(line: 59, column: 17, scope: !43)
!43 = distinct !DILexicalBlock(scope: !40, file: !11, line: 59, column: 17)
!44 = !DILocation(line: 59, column: 17, scope: !43, atomGroup: 11, atomRank: 2)
!45 = !DILocation(line: 0, scope: !43)
!46 = !DILocation(line: 59, column: 17, scope: !43, atomGroup: 11, atomRank: 1)
!47 = !DILocation(line: 66, column: 17, scope: !48)
!48 = distinct !DILexicalBlock(scope: !43, file: !11, line: 63, column: 20)
!49 = !DILocation(line: 66, column: 28, scope: !48)
!50 = !DILocation(line: 66, column: 33, scope: !48, atomGroup: 15, atomRank: 1)
!51 = !DILocation(line: 69, column: 21, scope: !52)
!52 = distinct !DILexicalBlock(scope: !48, file: !11, line: 69, column: 21)
!53 = !DILocation(line: 69, column: 21, scope: !52, atomGroup: 16, atomRank: 2)
!54 = !DILocation(line: 69, column: 39, scope: !52, atomGroup: 16, atomRank: 1)
!55 = !DILocation(line: 69, column: 42, scope: !52)
!56 = !DILocation(line: 69, column: 42, scope: !52, atomGroup: 17, atomRank: 2)
!57 = !DILocation(line: 69, column: 39, scope: !52, atomGroup: 17, atomRank: 1)
!58 = !DILocation(line: 78, column: 17, scope: !59)
!59 = distinct !DILexicalBlock(scope: !40, file: !11, line: 78, column: 17)
!60 = !DILocation(line: 78, column: 17, scope: !59, atomGroup: 22, atomRank: 2)
!61 = !DILocation(line: 0, scope: !59)
!62 = !DILocation(line: 78, column: 17, scope: !59, atomGroup: 22, atomRank: 1)
!63 = !DILocation(line: 85, column: 17, scope: !64)
!64 = distinct !DILexicalBlock(scope: !59, file: !11, line: 82, column: 20)
!65 = !DILocation(line: 85, column: 28, scope: !64)
!66 = !DILocation(line: 85, column: 33, scope: !64, atomGroup: 26, atomRank: 1)
!67 = !DILocation(line: 88, column: 21, scope: !68)
!68 = distinct !DILexicalBlock(scope: !64, file: !11, line: 88, column: 21)
!69 = !DILocation(line: 88, column: 21, scope: !68, atomGroup: 27, atomRank: 2)
!70 = !DILocation(line: 88, column: 39, scope: !68, atomGroup: 27, atomRank: 1)
!71 = !DILocation(line: 88, column: 42, scope: !68)
!72 = !DILocation(line: 88, column: 42, scope: !68, atomGroup: 28, atomRank: 2)
!73 = !DILocation(line: 88, column: 39, scope: !68, atomGroup: 28, atomRank: 1)
!74 = !DILocation(line: 109, column: 9, scope: !35)
!75 = !DILocation(line: 110, column: 5, scope: !35, atomGroup: 41, atomRank: 1)
!76 = distinct !{!76, !33, !77}
!77 = !DILocation(line: 110, column: 19, scope: !10)
!78 = !DILocation(line: 0, scope: !40)
!79 = !DILocation(line: 111, column: 9, scope: !80)
!80 = distinct !DILexicalBlock(scope: !10, file: !11, line: 111, column: 9)
!81 = !DILocation(line: 111, column: 19, scope: !80, atomGroup: 42, atomRank: 2)
!82 = !DILocation(line: 111, column: 19, scope: !80, atomGroup: 42, atomRank: 1)
!83 = !DILocation(line: 112, column: 19, scope: !84)
!84 = distinct !DILexicalBlock(scope: !80, file: !11, line: 111, column: 25)
!85 = !DILocation(line: 112, column: 9, scope: !84)
!86 = !DILocation(line: 113, column: 19, scope: !84, atomGroup: 43, atomRank: 1)
!87 = !DILocation(line: 114, column: 5, scope: !84)
!88 = !DILocation(line: 115, column: 5, scope: !10, atomGroup: 45, atomRank: 1)
!89 = !DISubprogram(name: "File_LoadSync", scope: !90, file: !90, line: 89, type: !91, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!90 = !DIFile(filename: "include/menu/menu_a.h", directory: "/tmp/bt3-pc-duelo-579")
!91 = !DISubroutineType(types: !92)
!92 = !{!93, !14, !93, !14}
!93 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!94 = !DISubprogram(name: "Port_ModMenuReturnFromSelect", scope: !11, file: !11, line: 4, type: !95, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!95 = !DISubroutineType(types: !96)
!96 = !{!16}
!97 = !DISubprogram(name: "Adx_StopAll", scope: !90, file: !90, line: 164, type: !98, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!98 = !DISubroutineType(types: !99)
!99 = !{null}
!100 = !DISubprogram(name: "CharSel_Run", scope: !11, file: !11, line: 17, type: !101, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!101 = !DISubroutineType(types: !102)
!102 = !{!14, !14}
!103 = !DISubprogram(name: "Port_NetSession", scope: !11, file: !11, line: 5, type: !95, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!104 = !DISubprogram(name: "TeamSel_Run", scope: !11, file: !11, line: 18, type: !101, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!105 = distinct !DISubprogram(name: "Duel_Mode41", scope: !11, file: !11, line: 119, type: !101, scopeLine: 119, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !106, keyInstructions: true)
!106 = !{!107}
!107 = !DILocalVariable(name: "arg", arg: 1, scope: !105, file: !11, line: 119, type: !14)
!108 = !DILocation(line: 0, scope: !105)
!109 = !DILocation(line: 120, column: 5, scope: !105, atomGroup: 1, atomRank: 1)
!110 = !DISubprogram(name: "sceGsSyncPath", scope: !90, file: !90, line: 138, type: !111, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!111 = !DISubroutineType(types: !112)
!112 = !{!14, !14, !113}
!113 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !15, line: 16, baseType: !114)
!114 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!115 = !DISubprogram(name: "Heap_Free", scope: !90, file: !90, line: 91, type: !116, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!116 = !DISubroutineType(types: !117)
!117 = !{null, !93}
