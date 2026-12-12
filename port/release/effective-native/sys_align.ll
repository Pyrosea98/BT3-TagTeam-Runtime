; ModuleID = '/src/src/sys/align.c'
source_filename = "/src/src/sys/align.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef range(i32 0, 4) i32 @Mem_Align4Rem(i32 noundef %0) local_unnamed_addr #0 !dbg !10 {
    #dbg_value(i32 %0, !20, !DIExpression(), !21)
  %2 = and i32 %0, 3, !dbg !22
  ret i32 %2, !dbg !23
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef range(i32 0, 8) i32 @Mem_Align8Rem(i32 noundef %0) local_unnamed_addr #0 !dbg !24 {
    #dbg_value(i32 %0, !26, !DIExpression(), !27)
  %2 = and i32 %0, 7, !dbg !28
  ret i32 %2, !dbg !29
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef range(i32 0, 16) i32 @Mem_Align16Rem(i32 noundef %0) local_unnamed_addr #0 !dbg !30 {
    #dbg_value(i32 %0, !32, !DIExpression(), !33)
  %2 = and i32 %0, 15, !dbg !34
  ret i32 %2, !dbg !35
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef range(i32 0, 32) i32 @Mem_Align32Rem(i32 noundef %0) local_unnamed_addr #0 !dbg !36 {
    #dbg_value(i32 %0, !38, !DIExpression(), !39)
  %2 = and i32 %0, 31, !dbg !40
  ret i32 %2, !dbg !41
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef range(i32 0, 64) i32 @Mem_Align64Rem(i32 noundef %0) local_unnamed_addr #0 !dbg !42 {
    #dbg_value(i32 %0, !44, !DIExpression(), !45)
  %2 = and i32 %0, 63, !dbg !46
  ret i32 %2, !dbg !47
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef range(i32 0, 128) i32 @Mem_Align128Rem(i32 noundef %0) local_unnamed_addr #0 !dbg !48 {
    #dbg_value(i32 %0, !50, !DIExpression(), !51)
  %2 = and i32 %0, 127, !dbg !52
  ret i32 %2, !dbg !53
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef range(i32 0, 4) i32 @Mem_Align4Pad(i32 noundef %0) local_unnamed_addr #0 !dbg !54 {
    #dbg_value(i32 %0, !56, !DIExpression(), !57)
  %2 = sub i32 0, %0, !dbg !58
  %3 = and i32 %2, 3, !dbg !59
  ret i32 %3, !dbg !60
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef range(i32 0, 8) i32 @Mem_Align8Pad(i32 noundef %0) local_unnamed_addr #0 !dbg !61 {
    #dbg_value(i32 %0, !63, !DIExpression(), !64)
  %2 = sub i32 0, %0, !dbg !65
  %3 = and i32 %2, 7, !dbg !66
  ret i32 %3, !dbg !67
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef range(i32 0, 16) i32 @Mem_Align16Pad(i32 noundef %0) local_unnamed_addr #0 !dbg !68 {
    #dbg_value(i32 %0, !70, !DIExpression(), !71)
  %2 = sub i32 0, %0, !dbg !72
  %3 = and i32 %2, 15, !dbg !73
  ret i32 %3, !dbg !74
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef range(i32 0, 32) i32 @Mem_Align32Pad(i32 noundef %0) local_unnamed_addr #0 !dbg !75 {
    #dbg_value(i32 %0, !77, !DIExpression(), !78)
  %2 = sub i32 0, %0, !dbg !79
  %3 = and i32 %2, 31, !dbg !80
  ret i32 %3, !dbg !81
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef range(i32 0, 64) i32 @Mem_Align64Pad(i32 noundef %0) local_unnamed_addr #0 !dbg !82 {
    #dbg_value(i32 %0, !84, !DIExpression(), !85)
  %2 = sub i32 0, %0, !dbg !86
  %3 = and i32 %2, 63, !dbg !87
  ret i32 %3, !dbg !88
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef range(i32 0, 128) i32 @Mem_Align128Pad(i32 noundef %0) local_unnamed_addr #0 !dbg !89 {
    #dbg_value(i32 %0, !91, !DIExpression(), !92)
  %2 = sub i32 0, %0, !dbg !93
  %3 = and i32 %2, 127, !dbg !94
  ret i32 %3, !dbg !95
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @Mem_Align4Up(i32 noundef %0) local_unnamed_addr #0 !dbg !96 {
    #dbg_value(i32 %0, !100, !DIExpression(), !101)
    #dbg_value(i32 %0, !56, !DIExpression(), !102)
  %2 = sub i32 0, %0, !dbg !104
  %3 = and i32 %2, 3, !dbg !105
  %4 = add i32 %3, %0, !dbg !106
  ret i32 %4, !dbg !107
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @Mem_Align8Up(i32 noundef %0) local_unnamed_addr #0 !dbg !108 {
    #dbg_value(i32 %0, !110, !DIExpression(), !111)
    #dbg_value(i32 %0, !63, !DIExpression(), !112)
  %2 = sub i32 0, %0, !dbg !114
  %3 = and i32 %2, 7, !dbg !115
  %4 = add i32 %3, %0, !dbg !116
  ret i32 %4, !dbg !117
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @Mem_Align16Up(i32 noundef %0) local_unnamed_addr #0 !dbg !118 {
    #dbg_value(i32 %0, !120, !DIExpression(), !121)
    #dbg_value(i32 %0, !70, !DIExpression(), !122)
  %2 = sub i32 0, %0, !dbg !124
  %3 = and i32 %2, 15, !dbg !125
  %4 = add i32 %3, %0, !dbg !126
  ret i32 %4, !dbg !127
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @Mem_Align32Up(i32 noundef %0) local_unnamed_addr #0 !dbg !128 {
    #dbg_value(i32 %0, !130, !DIExpression(), !131)
    #dbg_value(i32 %0, !77, !DIExpression(), !132)
  %2 = sub i32 0, %0, !dbg !134
  %3 = and i32 %2, 31, !dbg !135
  %4 = add i32 %3, %0, !dbg !136
  ret i32 %4, !dbg !137
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @Mem_Align64Up(i32 noundef %0) local_unnamed_addr #0 !dbg !138 {
    #dbg_value(i32 %0, !140, !DIExpression(), !141)
    #dbg_value(i32 %0, !84, !DIExpression(), !142)
  %2 = sub i32 0, %0, !dbg !144
  %3 = and i32 %2, 63, !dbg !145
  %4 = add i32 %3, %0, !dbg !146
  ret i32 %4, !dbg !147
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @Mem_Align128Up(i32 noundef %0) local_unnamed_addr #0 !dbg !148 {
    #dbg_value(i32 %0, !150, !DIExpression(), !151)
    #dbg_value(i32 %0, !91, !DIExpression(), !152)
  %2 = sub i32 0, %0, !dbg !154
  %3 = and i32 %2, 127, !dbg !155
  %4 = add i32 %3, %0, !dbg !156
  ret i32 %4, !dbg !157
}

attributes #0 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6, !7, !8}
!llvm.ident = !{!9}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/src/sys/align.c", directory: "/src")
!2 = !{i32 7, !"Dwarf Version", i32 4}
!3 = !{i32 2, !"Debug Info Version", i32 3}
!4 = !{i32 1, !"wchar_size", i32 2}
!5 = !{i32 8, !"PIC Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{i32 1, !"MaxTLSAlign", i32 65536}
!8 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!9 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!10 = distinct !DISubprogram(name: "Mem_Align4Rem", scope: !11, file: !11, line: 5, type: !12, scopeLine: 5, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !19, keyInstructions: true)
!11 = !DIFile(filename: "src/sys/align.c", directory: "/src")
!12 = !DISubroutineType(types: !13)
!13 = !{!14, !17}
!14 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !15, line: 17, baseType: !16)
!15 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!16 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!17 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !15, line: 18, baseType: !18)
!18 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!19 = !{!20}
!20 = !DILocalVariable(name: "value", arg: 1, scope: !10, file: !11, line: 5, type: !17)
!21 = !DILocation(line: 0, scope: !10)
!22 = !DILocation(line: 6, column: 18, scope: !10, atomGroup: 1, atomRank: 2)
!23 = !DILocation(line: 6, column: 5, scope: !10, atomGroup: 1, atomRank: 1)
!24 = distinct !DISubprogram(name: "Mem_Align8Rem", scope: !11, file: !11, line: 10, type: !12, scopeLine: 10, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !25, keyInstructions: true)
!25 = !{!26}
!26 = !DILocalVariable(name: "value", arg: 1, scope: !24, file: !11, line: 10, type: !17)
!27 = !DILocation(line: 0, scope: !24)
!28 = !DILocation(line: 11, column: 18, scope: !24, atomGroup: 1, atomRank: 2)
!29 = !DILocation(line: 11, column: 5, scope: !24, atomGroup: 1, atomRank: 1)
!30 = distinct !DISubprogram(name: "Mem_Align16Rem", scope: !11, file: !11, line: 15, type: !12, scopeLine: 15, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !31, keyInstructions: true)
!31 = !{!32}
!32 = !DILocalVariable(name: "value", arg: 1, scope: !30, file: !11, line: 15, type: !17)
!33 = !DILocation(line: 0, scope: !30)
!34 = !DILocation(line: 16, column: 18, scope: !30, atomGroup: 1, atomRank: 2)
!35 = !DILocation(line: 16, column: 5, scope: !30, atomGroup: 1, atomRank: 1)
!36 = distinct !DISubprogram(name: "Mem_Align32Rem", scope: !11, file: !11, line: 20, type: !12, scopeLine: 20, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !37, keyInstructions: true)
!37 = !{!38}
!38 = !DILocalVariable(name: "value", arg: 1, scope: !36, file: !11, line: 20, type: !17)
!39 = !DILocation(line: 0, scope: !36)
!40 = !DILocation(line: 21, column: 18, scope: !36, atomGroup: 1, atomRank: 2)
!41 = !DILocation(line: 21, column: 5, scope: !36, atomGroup: 1, atomRank: 1)
!42 = distinct !DISubprogram(name: "Mem_Align64Rem", scope: !11, file: !11, line: 25, type: !12, scopeLine: 25, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !43, keyInstructions: true)
!43 = !{!44}
!44 = !DILocalVariable(name: "value", arg: 1, scope: !42, file: !11, line: 25, type: !17)
!45 = !DILocation(line: 0, scope: !42)
!46 = !DILocation(line: 26, column: 18, scope: !42, atomGroup: 1, atomRank: 2)
!47 = !DILocation(line: 26, column: 5, scope: !42, atomGroup: 1, atomRank: 1)
!48 = distinct !DISubprogram(name: "Mem_Align128Rem", scope: !11, file: !11, line: 30, type: !12, scopeLine: 30, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !49, keyInstructions: true)
!49 = !{!50}
!50 = !DILocalVariable(name: "value", arg: 1, scope: !48, file: !11, line: 30, type: !17)
!51 = !DILocation(line: 0, scope: !48)
!52 = !DILocation(line: 31, column: 18, scope: !48, atomGroup: 1, atomRank: 2)
!53 = !DILocation(line: 31, column: 5, scope: !48, atomGroup: 1, atomRank: 1)
!54 = distinct !DISubprogram(name: "Mem_Align4Pad", scope: !11, file: !11, line: 35, type: !12, scopeLine: 35, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !55, keyInstructions: true)
!55 = !{!56}
!56 = !DILocalVariable(name: "value", arg: 1, scope: !54, file: !11, line: 35, type: !17)
!57 = !DILocation(line: 0, scope: !54)
!58 = !DILocation(line: 36, column: 12, scope: !54)
!59 = !DILocation(line: 36, column: 25, scope: !54, atomGroup: 1, atomRank: 2)
!60 = !DILocation(line: 36, column: 5, scope: !54, atomGroup: 1, atomRank: 1)
!61 = distinct !DISubprogram(name: "Mem_Align8Pad", scope: !11, file: !11, line: 40, type: !12, scopeLine: 40, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !62, keyInstructions: true)
!62 = !{!63}
!63 = !DILocalVariable(name: "value", arg: 1, scope: !61, file: !11, line: 40, type: !17)
!64 = !DILocation(line: 0, scope: !61)
!65 = !DILocation(line: 41, column: 12, scope: !61)
!66 = !DILocation(line: 41, column: 25, scope: !61, atomGroup: 1, atomRank: 2)
!67 = !DILocation(line: 41, column: 5, scope: !61, atomGroup: 1, atomRank: 1)
!68 = distinct !DISubprogram(name: "Mem_Align16Pad", scope: !11, file: !11, line: 45, type: !12, scopeLine: 45, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !69, keyInstructions: true)
!69 = !{!70}
!70 = !DILocalVariable(name: "value", arg: 1, scope: !68, file: !11, line: 45, type: !17)
!71 = !DILocation(line: 0, scope: !68)
!72 = !DILocation(line: 46, column: 12, scope: !68)
!73 = !DILocation(line: 46, column: 26, scope: !68, atomGroup: 1, atomRank: 2)
!74 = !DILocation(line: 46, column: 5, scope: !68, atomGroup: 1, atomRank: 1)
!75 = distinct !DISubprogram(name: "Mem_Align32Pad", scope: !11, file: !11, line: 50, type: !12, scopeLine: 50, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !76, keyInstructions: true)
!76 = !{!77}
!77 = !DILocalVariable(name: "value", arg: 1, scope: !75, file: !11, line: 50, type: !17)
!78 = !DILocation(line: 0, scope: !75)
!79 = !DILocation(line: 51, column: 12, scope: !75)
!80 = !DILocation(line: 51, column: 26, scope: !75, atomGroup: 1, atomRank: 2)
!81 = !DILocation(line: 51, column: 5, scope: !75, atomGroup: 1, atomRank: 1)
!82 = distinct !DISubprogram(name: "Mem_Align64Pad", scope: !11, file: !11, line: 55, type: !12, scopeLine: 55, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !83, keyInstructions: true)
!83 = !{!84}
!84 = !DILocalVariable(name: "value", arg: 1, scope: !82, file: !11, line: 55, type: !17)
!85 = !DILocation(line: 0, scope: !82)
!86 = !DILocation(line: 56, column: 12, scope: !82)
!87 = !DILocation(line: 56, column: 26, scope: !82, atomGroup: 1, atomRank: 2)
!88 = !DILocation(line: 56, column: 5, scope: !82, atomGroup: 1, atomRank: 1)
!89 = distinct !DISubprogram(name: "Mem_Align128Pad", scope: !11, file: !11, line: 60, type: !12, scopeLine: 60, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !90, keyInstructions: true)
!90 = !{!91}
!91 = !DILocalVariable(name: "value", arg: 1, scope: !89, file: !11, line: 60, type: !17)
!92 = !DILocation(line: 0, scope: !89)
!93 = !DILocation(line: 61, column: 12, scope: !89)
!94 = !DILocation(line: 61, column: 27, scope: !89, atomGroup: 1, atomRank: 2)
!95 = !DILocation(line: 61, column: 5, scope: !89, atomGroup: 1, atomRank: 1)
!96 = distinct !DISubprogram(name: "Mem_Align4Up", scope: !11, file: !11, line: 65, type: !97, scopeLine: 65, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !99, keyInstructions: true)
!97 = !DISubroutineType(types: !98)
!98 = !{!17, !17}
!99 = !{!100}
!100 = !DILocalVariable(name: "value", arg: 1, scope: !96, file: !11, line: 65, type: !17)
!101 = !DILocation(line: 0, scope: !96)
!102 = !DILocation(line: 0, scope: !54, inlinedAt: !103)
!103 = distinct !DILocation(line: 66, column: 20, scope: !96)
!104 = !DILocation(line: 36, column: 12, scope: !54, inlinedAt: !103)
!105 = !DILocation(line: 36, column: 25, scope: !54, inlinedAt: !103, atomGroup: 1, atomRank: 2)
!106 = !DILocation(line: 66, column: 18, scope: !96, atomGroup: 1, atomRank: 2)
!107 = !DILocation(line: 66, column: 5, scope: !96, atomGroup: 1, atomRank: 1)
!108 = distinct !DISubprogram(name: "Mem_Align8Up", scope: !11, file: !11, line: 70, type: !97, scopeLine: 70, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !109, keyInstructions: true)
!109 = !{!110}
!110 = !DILocalVariable(name: "value", arg: 1, scope: !108, file: !11, line: 70, type: !17)
!111 = !DILocation(line: 0, scope: !108)
!112 = !DILocation(line: 0, scope: !61, inlinedAt: !113)
!113 = distinct !DILocation(line: 71, column: 20, scope: !108)
!114 = !DILocation(line: 41, column: 12, scope: !61, inlinedAt: !113)
!115 = !DILocation(line: 41, column: 25, scope: !61, inlinedAt: !113, atomGroup: 1, atomRank: 2)
!116 = !DILocation(line: 71, column: 18, scope: !108, atomGroup: 1, atomRank: 2)
!117 = !DILocation(line: 71, column: 5, scope: !108, atomGroup: 1, atomRank: 1)
!118 = distinct !DISubprogram(name: "Mem_Align16Up", scope: !11, file: !11, line: 75, type: !97, scopeLine: 75, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !119, keyInstructions: true)
!119 = !{!120}
!120 = !DILocalVariable(name: "value", arg: 1, scope: !118, file: !11, line: 75, type: !17)
!121 = !DILocation(line: 0, scope: !118)
!122 = !DILocation(line: 0, scope: !68, inlinedAt: !123)
!123 = distinct !DILocation(line: 76, column: 20, scope: !118)
!124 = !DILocation(line: 46, column: 12, scope: !68, inlinedAt: !123)
!125 = !DILocation(line: 46, column: 26, scope: !68, inlinedAt: !123, atomGroup: 1, atomRank: 2)
!126 = !DILocation(line: 76, column: 18, scope: !118, atomGroup: 1, atomRank: 2)
!127 = !DILocation(line: 76, column: 5, scope: !118, atomGroup: 1, atomRank: 1)
!128 = distinct !DISubprogram(name: "Mem_Align32Up", scope: !11, file: !11, line: 80, type: !97, scopeLine: 80, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !129, keyInstructions: true)
!129 = !{!130}
!130 = !DILocalVariable(name: "value", arg: 1, scope: !128, file: !11, line: 80, type: !17)
!131 = !DILocation(line: 0, scope: !128)
!132 = !DILocation(line: 0, scope: !75, inlinedAt: !133)
!133 = distinct !DILocation(line: 81, column: 20, scope: !128)
!134 = !DILocation(line: 51, column: 12, scope: !75, inlinedAt: !133)
!135 = !DILocation(line: 51, column: 26, scope: !75, inlinedAt: !133, atomGroup: 1, atomRank: 2)
!136 = !DILocation(line: 81, column: 18, scope: !128, atomGroup: 1, atomRank: 2)
!137 = !DILocation(line: 81, column: 5, scope: !128, atomGroup: 1, atomRank: 1)
!138 = distinct !DISubprogram(name: "Mem_Align64Up", scope: !11, file: !11, line: 85, type: !97, scopeLine: 85, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !139, keyInstructions: true)
!139 = !{!140}
!140 = !DILocalVariable(name: "value", arg: 1, scope: !138, file: !11, line: 85, type: !17)
!141 = !DILocation(line: 0, scope: !138)
!142 = !DILocation(line: 0, scope: !82, inlinedAt: !143)
!143 = distinct !DILocation(line: 86, column: 20, scope: !138)
!144 = !DILocation(line: 56, column: 12, scope: !82, inlinedAt: !143)
!145 = !DILocation(line: 56, column: 26, scope: !82, inlinedAt: !143, atomGroup: 1, atomRank: 2)
!146 = !DILocation(line: 86, column: 18, scope: !138, atomGroup: 1, atomRank: 2)
!147 = !DILocation(line: 86, column: 5, scope: !138, atomGroup: 1, atomRank: 1)
!148 = distinct !DISubprogram(name: "Mem_Align128Up", scope: !11, file: !11, line: 90, type: !97, scopeLine: 90, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !149, keyInstructions: true)
!149 = !{!150}
!150 = !DILocalVariable(name: "value", arg: 1, scope: !148, file: !11, line: 90, type: !17)
!151 = !DILocation(line: 0, scope: !148)
!152 = !DILocation(line: 0, scope: !89, inlinedAt: !153)
!153 = distinct !DILocation(line: 91, column: 20, scope: !148)
!154 = !DILocation(line: 61, column: 12, scope: !89, inlinedAt: !153)
!155 = !DILocation(line: 61, column: 27, scope: !89, inlinedAt: !153, atomGroup: 1, atomRank: 2)
!156 = !DILocation(line: 91, column: 18, scope: !148, atomGroup: 1, atomRank: 2)
!157 = !DILocation(line: 91, column: 5, scope: !148, atomGroup: 1, atomRank: 1)
