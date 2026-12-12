; ModuleID = '/src/src/menu/menu_h_c.c'
source_filename = "/src/src/menu/menu_h_c.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

@gProgress = external local_unnamed_addr global i32, align 4
@gMenuArc6 = external local_unnamed_addr global i32, align 4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef i32 @CharRefMode_Main() local_unnamed_addr #0 !dbg !10 {
  %1 = tail call i32 @Port_RosterBrowse(i32 noundef 5, ptr noundef null, i32 noundef 1, i32 noundef 0) #2, !dbg !17
  %2 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !18
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 24, !dbg !19
  store i32 4, ptr addrspace(271) %3, align 4, !dbg !20
  ret i32 0, !dbg !21
}

; Function Attrs: noimplicitfloat
declare !dbg !22 dso_local i32 @Port_RosterBrowse(i32 noundef, ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @TrainMode_Main() local_unnamed_addr #0 !dbg !38 {
    #dbg_value(i32 0, !40, !DIExpression(), !43)
    #dbg_value(i32 1, !41, !DIExpression(), !43)
  %1 = load ptr addrspace(271), ptr @gMenuArc6, align 4, !dbg !44
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !46
  br i1 %2, label %3, label %10, !dbg !47

3:                                                ; preds = %0
  %4 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !48
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4, !dbg !50
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !50
  %7 = add nsw i32 %6, 13, !dbg !51
  %8 = tail call ptr @File_LoadSync(i32 noundef %7, ptr noundef null, i32 noundef 0) #2, !dbg !52
  %9 = addrspacecast ptr %8 to ptr addrspace(271), !dbg !53
  store ptr addrspace(271) %9, ptr @gMenuArc6, align 4, !dbg !54
  br label %10, !dbg !55

10:                                               ; preds = %3, %0
  br label %14, !dbg !56

11:                                               ; preds = %14, %28, %13
  %12 = tail call i32 @sceGsSyncPath(i32 noundef 0, i16 noundef 0) #2, !dbg !58
  br label %14, !dbg !59

13:                                               ; preds = %18, %20
    #dbg_value(i32 poison, !40, !DIExpression(), !43)
  tail call void @Adx_StopAll() #2, !dbg !60
    #dbg_value(i32 poison, !40, !DIExpression(), !43)
    #dbg_value(i32 1, !41, !DIExpression(), !43)
  br label %11, !dbg !64

14:                                               ; preds = %10, %11
    #dbg_value(i32 0, !40, !DIExpression(), !43)
    #dbg_value(i32 1, !41, !DIExpression(), !43)
  %15 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !59
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 24, !dbg !65
  %17 = load i32, ptr addrspace(271) %16, align 4, !dbg !66
  switch i32 %17, label %11 [
    i32 44, label %18
    i32 45, label %25
  ], !dbg !56

18:                                               ; preds = %14
  tail call void @Bgm_Play(i32 noundef 68378) #2, !dbg !67
  %19 = tail call i32 @Train_Run(i32 noundef 1) #2, !dbg !68
    #dbg_value(i32 %19, !42, !DIExpression(), !43)
  switch i32 %19, label %13 [
    i32 0, label %24
    i32 1, label %23
    i32 45, label %20
  ], !dbg !69

20:                                               ; preds = %18
  %21 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !70
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 24, !dbg !75
  store i32 45, ptr addrspace(271) %22, align 4, !dbg !76
  br label %13, !dbg !77

23:                                               ; preds = %18
    #dbg_value(i32 1, !40, !DIExpression(), !43)
    #dbg_value(i32 poison, !40, !DIExpression(), !43)
  tail call void @Adx_StopAll() #2, !dbg !60
    #dbg_value(i32 poison, !40, !DIExpression(), !43)
    #dbg_value(i32 1, !41, !DIExpression(), !43)
  br label %36, !dbg !64, !llvm.loop !78

24:                                               ; preds = %18
  tail call void @Adx_StopAll() #2, !dbg !81
    #dbg_value(i32 0, !41, !DIExpression(), !43)
    #dbg_value(i32 1, !40, !DIExpression(), !43)
  br label %33

25:                                               ; preds = %14
  %26 = tail call i32 @CharSel_Run(i32 noundef 2) #2, !dbg !83
  %27 = icmp eq i32 %26, 0, !dbg !85
  tail call void @Adx_StopAll() #2, !dbg !86
  br i1 %27, label %28, label %36, !dbg !87

28:                                               ; preds = %25
  %29 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !88
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 24, !dbg !90
  store i32 44, ptr addrspace(271) %30, align 4, !dbg !91
  %31 = tail call i32 @Port_ModMenuReturnFromSelect() #2, !dbg !92
  %32 = icmp eq i32 %31, 0, !dbg !94
  br i1 %32, label %11, label %33, !dbg !95

33:                                               ; preds = %28, %24
  %34 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !96
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 24, !dbg !96
  store i32 4, ptr addrspace(271) %35, align 4, !dbg !96
  br label %36, !dbg !58

36:                                               ; preds = %25, %33, %23
  %37 = phi i32 [ 1, %23 ], [ 0, %33 ], [ 1, %25 ]
  %38 = tail call i32 @sceGsSyncPath(i32 noundef 0, i16 noundef 0) #2, !dbg !58
  %39 = load ptr addrspace(271), ptr @gMenuArc6, align 4, !dbg !97
  %40 = icmp eq ptr addrspace(271) %39, null, !dbg !99
  br i1 %40, label %43, label %41, !dbg !100

41:                                               ; preds = %36
  %42 = addrspacecast ptr addrspace(271) %39 to ptr, !dbg !101
  tail call void @Heap_Free(ptr noundef %42) #2, !dbg !103
  store ptr addrspace(271) null, ptr @gMenuArc6, align 4, !dbg !104
  br label %43, !dbg !105

43:                                               ; preds = %41, %36
  ret i32 %37, !dbg !106
}

; Function Attrs: noimplicitfloat
declare !dbg !107 dso_local ptr @File_LoadSync(i32 noundef, ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !112 dso_local void @Bgm_Play(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !115 dso_local i32 @Train_Run(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !118 dso_local void @Adx_StopAll() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !121 dso_local i32 @CharSel_Run(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !122 dso_local i32 @Port_ModMenuReturnFromSelect() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !125 dso_local i32 @sceGsSyncPath(i32 noundef, i16 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !130 dso_local void @Heap_Free(ptr noundef) local_unnamed_addr #1

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { nobuiltin noimplicitfloat nounwind "no-builtins" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6, !7, !8}
!llvm.ident = !{!9}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/src/menu/menu_h_c.c", directory: "/src")
!2 = !{i32 7, !"Dwarf Version", i32 4}
!3 = !{i32 2, !"Debug Info Version", i32 3}
!4 = !{i32 1, !"wchar_size", i32 2}
!5 = !{i32 8, !"PIC Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{i32 1, !"MaxTLSAlign", i32 65536}
!8 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!9 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!10 = distinct !DISubprogram(name: "CharRefMode_Main", scope: !11, file: !11, line: 29, type: !12, scopeLine: 29, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!11 = !DIFile(filename: "src/menu/menu_h_c.c", directory: "/src")
!12 = !DISubroutineType(types: !13)
!13 = !{!14}
!14 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !15, line: 17, baseType: !16)
!15 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!16 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!17 = !DILocation(line: 31, column: 2, scope: !10)
!18 = !DILocation(line: 31, column: 29, scope: !10)
!19 = !DILocation(line: 31, column: 40, scope: !10)
!20 = !DILocation(line: 31, column: 44, scope: !10, atomGroup: 1, atomRank: 1)
!21 = !DILocation(line: 31, column: 47, scope: !10, atomGroup: 2, atomRank: 1)
!22 = !DISubprogram(name: "Port_RosterBrowse", scope: !23, file: !23, line: 15, type: !24, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!23 = !DIFile(filename: "port/include/mod_select.h", directory: "/src")
!24 = !DISubroutineType(types: !25)
!25 = !{!16, !16, !26, !16, !16}
!26 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !27, size: 64)
!27 = !DIDerivedType(tag: DW_TAG_typedef, name: "MsPick", file: !23, line: 14, baseType: !28)
!28 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MsPick", file: !23, line: 14, size: 384, elements: !29)
!29 = !{!30, !31, !32, !33, !34}
!30 = !DIDerivedType(tag: DW_TAG_member, name: "chara", scope: !28, file: !23, line: 14, baseType: !16, size: 32)
!31 = !DIDerivedType(tag: DW_TAG_member, name: "costume", scope: !28, file: !23, line: 14, baseType: !16, size: 32, offset: 32)
!32 = !DIDerivedType(tag: DW_TAG_member, name: "team", scope: !28, file: !23, line: 14, baseType: !16, size: 32, offset: 64)
!33 = !DIDerivedType(tag: DW_TAG_member, name: "pad", scope: !28, file: !23, line: 14, baseType: !16, size: 32, offset: 96)
!34 = !DIDerivedType(tag: DW_TAG_member, name: "items", scope: !28, file: !23, line: 14, baseType: !35, size: 256, offset: 128)
!35 = !DICompositeType(tag: DW_TAG_array_type, baseType: !16, size: 256, elements: !36)
!36 = !{!37}
!37 = !DISubrange(count: 8)
!38 = distinct !DISubprogram(name: "TrainMode_Main", scope: !11, file: !11, line: 71, type: !12, scopeLine: 71, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !39, keyInstructions: true)
!39 = !{!40, !41, !42}
!40 = !DILocalVariable(name: "done", scope: !38, file: !11, line: 72, type: !14)
!41 = !DILocalVariable(name: "result", scope: !38, file: !11, line: 73, type: !14)
!42 = !DILocalVariable(name: "r", scope: !38, file: !11, line: 74, type: !14)
!43 = !DILocation(line: 0, scope: !38)
!44 = !DILocation(line: 76, column: 9, scope: !45)
!45 = distinct !DILexicalBlock(scope: !38, file: !11, line: 76, column: 9)
!46 = !DILocation(line: 76, column: 19, scope: !45, atomGroup: 3, atomRank: 2)
!47 = !DILocation(line: 76, column: 19, scope: !45, atomGroup: 3, atomRank: 1)
!48 = !DILocation(line: 77, column: 35, scope: !49)
!49 = distinct !DILexicalBlock(scope: !45, file: !11, line: 76, column: 25)
!50 = !DILocation(line: 77, column: 46, scope: !49)
!51 = !DILocation(line: 77, column: 55, scope: !49)
!52 = !DILocation(line: 77, column: 21, scope: !49, atomGroup: 4, atomRank: 3)
!53 = !DILocation(line: 77, column: 21, scope: !49, atomGroup: 4, atomRank: 2)
!54 = !DILocation(line: 77, column: 19, scope: !49, atomGroup: 4, atomRank: 1)
!55 = !DILocation(line: 78, column: 5, scope: !49)
!56 = !DILocation(line: 80, column: 9, scope: !57, atomGroup: 5, atomRank: 1)
!57 = distinct !DILexicalBlock(scope: !38, file: !11, line: 79, column: 8)
!58 = !DILocation(line: 115, column: 9, scope: !57)
!59 = !DILocation(line: 80, column: 17, scope: !57)
!60 = !DILocation(line: 92, column: 17, scope: !61)
!61 = distinct !DILexicalBlock(scope: !62, file: !11, line: 84, column: 25)
!62 = distinct !DILexicalBlock(scope: !63, file: !11, line: 84, column: 17)
!63 = distinct !DILexicalBlock(scope: !57, file: !11, line: 80, column: 34)
!64 = !DILocation(line: 116, column: 5, scope: !57, atomGroup: 25, atomRank: 1)
!65 = !DILocation(line: 80, column: 28, scope: !57)
!66 = !DILocation(line: 80, column: 28, scope: !57, atomGroup: 5, atomRank: 2)
!67 = !DILocation(line: 82, column: 13, scope: !63)
!68 = !DILocation(line: 83, column: 17, scope: !63, atomGroup: 6, atomRank: 2)
!69 = !DILocation(line: 84, column: 19, scope: !62, atomGroup: 7, atomRank: 1)
!70 = !DILocation(line: 87, column: 25, scope: !71)
!71 = distinct !DILexicalBlock(scope: !72, file: !11, line: 86, column: 34)
!72 = distinct !DILexicalBlock(scope: !73, file: !11, line: 86, column: 25)
!73 = distinct !DILexicalBlock(scope: !74, file: !11, line: 85, column: 29)
!74 = distinct !DILexicalBlock(scope: !61, file: !11, line: 85, column: 21)
!75 = !DILocation(line: 87, column: 36, scope: !71)
!76 = !DILocation(line: 87, column: 41, scope: !71, atomGroup: 10, atomRank: 1)
!77 = !DILocation(line: 88, column: 21, scope: !71)
!78 = distinct !{!78, !79, !80}
!79 = !DILocation(line: 79, column: 5, scope: !38)
!80 = !DILocation(line: 116, column: 19, scope: !38)
!81 = !DILocation(line: 94, column: 17, scope: !82)
!82 = distinct !DILexicalBlock(scope: !62, file: !11, line: 93, column: 20)
!83 = !DILocation(line: 101, column: 17, scope: !84)
!84 = distinct !DILexicalBlock(scope: !63, file: !11, line: 101, column: 17)
!85 = !DILocation(line: 101, column: 17, scope: !84, atomGroup: 16, atomRank: 2)
!86 = !DILocation(line: 0, scope: !84)
!87 = !DILocation(line: 101, column: 17, scope: !84, atomGroup: 16, atomRank: 1)
!88 = !DILocation(line: 106, column: 17, scope: !89)
!89 = distinct !DILexicalBlock(scope: !84, file: !11, line: 104, column: 20)
!90 = !DILocation(line: 106, column: 28, scope: !89)
!91 = !DILocation(line: 106, column: 33, scope: !89, atomGroup: 18, atomRank: 1)
!92 = !DILocation(line: 108, column: 21, scope: !93)
!93 = distinct !DILexicalBlock(scope: !89, file: !11, line: 108, column: 21)
!94 = !DILocation(line: 108, column: 21, scope: !93, atomGroup: 19, atomRank: 2)
!95 = !DILocation(line: 108, column: 21, scope: !93, atomGroup: 19, atomRank: 1)
!96 = !DILocation(line: 0, scope: !63)
!97 = !DILocation(line: 117, column: 9, scope: !98)
!98 = distinct !DILexicalBlock(scope: !38, file: !11, line: 117, column: 9)
!99 = !DILocation(line: 117, column: 19, scope: !98, atomGroup: 26, atomRank: 2)
!100 = !DILocation(line: 117, column: 19, scope: !98, atomGroup: 26, atomRank: 1)
!101 = !DILocation(line: 118, column: 19, scope: !102)
!102 = distinct !DILexicalBlock(scope: !98, file: !11, line: 117, column: 25)
!103 = !DILocation(line: 118, column: 9, scope: !102)
!104 = !DILocation(line: 119, column: 19, scope: !102, atomGroup: 27, atomRank: 1)
!105 = !DILocation(line: 120, column: 5, scope: !102)
!106 = !DILocation(line: 121, column: 5, scope: !38, atomGroup: 29, atomRank: 1)
!107 = !DISubprogram(name: "File_LoadSync", scope: !108, file: !108, line: 89, type: !109, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!108 = !DIFile(filename: "include/menu/menu_a.h", directory: "/src")
!109 = !DISubroutineType(types: !110)
!110 = !{!111, !14, !111, !14}
!111 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!112 = !DISubprogram(name: "Bgm_Play", scope: !108, file: !108, line: 163, type: !113, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!113 = !DISubroutineType(types: !114)
!114 = !{null, !14}
!115 = !DISubprogram(name: "Train_Run", scope: !11, file: !11, line: 17, type: !116, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!116 = !DISubroutineType(types: !117)
!117 = !{!14, !14}
!118 = !DISubprogram(name: "Adx_StopAll", scope: !108, file: !108, line: 164, type: !119, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!119 = !DISubroutineType(types: !120)
!120 = !{null}
!121 = !DISubprogram(name: "CharSel_Run", scope: !11, file: !11, line: 18, type: !116, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!122 = !DISubprogram(name: "Port_ModMenuReturnFromSelect", scope: !11, file: !11, line: 7, type: !123, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!123 = !DISubroutineType(types: !124)
!124 = !{!16}
!125 = !DISubprogram(name: "sceGsSyncPath", scope: !108, file: !108, line: 138, type: !126, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!126 = !DISubroutineType(types: !127)
!127 = !{!14, !14, !128}
!128 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !15, line: 16, baseType: !129)
!129 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!130 = !DISubprogram(name: "Heap_Free", scope: !108, file: !108, line: 91, type: !131, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!131 = !DISubroutineType(types: !132)
!132 = !{null, !111}
