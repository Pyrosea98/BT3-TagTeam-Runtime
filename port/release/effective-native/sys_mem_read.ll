; ModuleID = '/src/src/sys/mem_read.c'
source_filename = "/src/src/sys/mem_read.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i32 @Mem_LoadWord(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !24 {
    #dbg_value(ptr %0, !31, !DIExpression(), !32)
  %2 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !33
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !34
  ret i32 %3, !dbg !35
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local float @Mem_LoadFloat(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !36 {
    #dbg_value(ptr %0, !40, !DIExpression(), !41)
  %2 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !42
  %3 = load float, ptr addrspace(271) %2, align 4, !dbg !43
  ret float %3, !dbg !44
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i16 @Mem_LoadHalf(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !45 {
    #dbg_value(ptr %0, !49, !DIExpression(), !50)
  %2 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !51
  %3 = load i16, ptr addrspace(271) %2, align 2, !dbg !52
  ret i16 %3, !dbg !53
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i32 @Mem_ReadS32(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !54 {
    #dbg_value(ptr %0, !56, !DIExpression(), !57)
    #dbg_value(ptr %0, !31, !DIExpression(), !58)
  %2 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !60
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !61
  ret i32 %3, !dbg !62
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i32 @Mem_ReadU32(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !63 {
    #dbg_value(ptr %0, !69, !DIExpression(), !70)
    #dbg_value(ptr %0, !31, !DIExpression(), !71)
  %2 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !73
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !74
  ret i32 %3, !dbg !75
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local float @Mem_ReadF32(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !76 {
    #dbg_value(ptr %0, !78, !DIExpression(), !79)
    #dbg_value(ptr %0, !40, !DIExpression(), !80)
  %2 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !82
  %3 = load float, ptr addrspace(271) %2, align 4, !dbg !83
  ret float %3, !dbg !84
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i32 0, 65536) i32 @Mem_ReadU16(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !85 {
    #dbg_value(ptr %0, !87, !DIExpression(), !88)
    #dbg_value(ptr %0, !49, !DIExpression(), !89)
  %2 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !91
  %3 = load i16, ptr addrspace(271) %2, align 2, !dbg !92
  %4 = zext i16 %3 to i32, !dbg !93
  ret i32 %4, !dbg !94
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i16 @Mem_ReadS16(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !95 {
    #dbg_value(ptr %0, !101, !DIExpression(), !102)
    #dbg_value(ptr %0, !49, !DIExpression(), !103)
  %2 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !105
  %3 = load i16, ptr addrspace(271) %2, align 2, !dbg !106
  ret i16 %3, !dbg !107
}

attributes #0 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!16, !17, !18, !19, !20, !21, !22}
!llvm.ident = !{!23}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !2, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/src/sys/mem_read.c", directory: "/src")
!2 = !{!3, !8, !12}
!3 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 32)
!4 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !5)
!5 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !6, line: 17, baseType: !7)
!6 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !9, size: 32)
!9 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !10)
!10 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !6, line: 21, baseType: !11)
!11 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!12 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !13, size: 32)
!13 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !14)
!14 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !6, line: 16, baseType: !15)
!15 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!16 = !{i32 7, !"Dwarf Version", i32 4}
!17 = !{i32 2, !"Debug Info Version", i32 3}
!18 = !{i32 1, !"wchar_size", i32 2}
!19 = !{i32 8, !"PIC Level", i32 2}
!20 = !{i32 7, !"uwtable", i32 2}
!21 = !{i32 1, !"MaxTLSAlign", i32 65536}
!22 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!23 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!24 = distinct !DISubprogram(name: "Mem_LoadWord", scope: !25, file: !25, line: 11, type: !26, scopeLine: 11, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !30, keyInstructions: true)
!25 = !DIFile(filename: "src/sys/mem_read.c", directory: "/src")
!26 = !DISubroutineType(types: !27)
!27 = !{!5, !28}
!28 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !29, size: 64)
!29 = !DIDerivedType(tag: DW_TAG_const_type, baseType: null)
!30 = !{!31}
!31 = !DILocalVariable(name: "p", arg: 1, scope: !24, file: !25, line: 11, type: !28)
!32 = !DILocation(line: 0, scope: !24)
!33 = !DILocation(line: 12, column: 13, scope: !24)
!34 = !DILocation(line: 12, column: 12, scope: !24, atomGroup: 1, atomRank: 2)
!35 = !DILocation(line: 12, column: 5, scope: !24, atomGroup: 1, atomRank: 1)
!36 = distinct !DISubprogram(name: "Mem_LoadFloat", scope: !25, file: !25, line: 16, type: !37, scopeLine: 16, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !39, keyInstructions: true)
!37 = !DISubroutineType(types: !38)
!38 = !{!10, !28}
!39 = !{!40}
!40 = !DILocalVariable(name: "p", arg: 1, scope: !36, file: !25, line: 16, type: !28)
!41 = !DILocation(line: 0, scope: !36)
!42 = !DILocation(line: 17, column: 13, scope: !36)
!43 = !DILocation(line: 17, column: 12, scope: !36, atomGroup: 1, atomRank: 2)
!44 = !DILocation(line: 17, column: 5, scope: !36, atomGroup: 1, atomRank: 1)
!45 = distinct !DISubprogram(name: "Mem_LoadHalf", scope: !25, file: !25, line: 21, type: !46, scopeLine: 21, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !48, keyInstructions: true)
!46 = !DISubroutineType(types: !47)
!47 = !{!14, !28}
!48 = !{!49}
!49 = !DILocalVariable(name: "p", arg: 1, scope: !45, file: !25, line: 21, type: !28)
!50 = !DILocation(line: 0, scope: !45)
!51 = !DILocation(line: 22, column: 13, scope: !45)
!52 = !DILocation(line: 22, column: 12, scope: !45, atomGroup: 1, atomRank: 2)
!53 = !DILocation(line: 22, column: 5, scope: !45, atomGroup: 1, atomRank: 1)
!54 = distinct !DISubprogram(name: "Mem_ReadS32", scope: !25, file: !25, line: 26, type: !26, scopeLine: 26, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !55, keyInstructions: true)
!55 = !{!56}
!56 = !DILocalVariable(name: "p", arg: 1, scope: !54, file: !25, line: 26, type: !28)
!57 = !DILocation(line: 0, scope: !54)
!58 = !DILocation(line: 0, scope: !24, inlinedAt: !59)
!59 = distinct !DILocation(line: 27, column: 12, scope: !54)
!60 = !DILocation(line: 12, column: 13, scope: !24, inlinedAt: !59)
!61 = !DILocation(line: 12, column: 12, scope: !24, inlinedAt: !59, atomGroup: 1, atomRank: 2)
!62 = !DILocation(line: 27, column: 5, scope: !54, atomGroup: 1, atomRank: 1)
!63 = distinct !DISubprogram(name: "Mem_ReadU32", scope: !25, file: !25, line: 31, type: !64, scopeLine: 31, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !68, keyInstructions: true)
!64 = !DISubroutineType(types: !65)
!65 = !{!66, !28}
!66 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !6, line: 18, baseType: !67)
!67 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!68 = !{!69}
!69 = !DILocalVariable(name: "p", arg: 1, scope: !63, file: !25, line: 31, type: !28)
!70 = !DILocation(line: 0, scope: !63)
!71 = !DILocation(line: 0, scope: !24, inlinedAt: !72)
!72 = distinct !DILocation(line: 32, column: 12, scope: !63)
!73 = !DILocation(line: 12, column: 13, scope: !24, inlinedAt: !72)
!74 = !DILocation(line: 12, column: 12, scope: !24, inlinedAt: !72, atomGroup: 1, atomRank: 2)
!75 = !DILocation(line: 32, column: 5, scope: !63, atomGroup: 1, atomRank: 1)
!76 = distinct !DISubprogram(name: "Mem_ReadF32", scope: !25, file: !25, line: 36, type: !37, scopeLine: 36, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !77, keyInstructions: true)
!77 = !{!78}
!78 = !DILocalVariable(name: "p", arg: 1, scope: !76, file: !25, line: 36, type: !28)
!79 = !DILocation(line: 0, scope: !76)
!80 = !DILocation(line: 0, scope: !36, inlinedAt: !81)
!81 = distinct !DILocation(line: 37, column: 12, scope: !76)
!82 = !DILocation(line: 17, column: 13, scope: !36, inlinedAt: !81)
!83 = !DILocation(line: 17, column: 12, scope: !36, inlinedAt: !81, atomGroup: 1, atomRank: 2)
!84 = !DILocation(line: 37, column: 5, scope: !76, atomGroup: 1, atomRank: 1)
!85 = distinct !DISubprogram(name: "Mem_ReadU16", scope: !25, file: !25, line: 41, type: !26, scopeLine: 41, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !86, keyInstructions: true)
!86 = !{!87}
!87 = !DILocalVariable(name: "p", arg: 1, scope: !85, file: !25, line: 41, type: !28)
!88 = !DILocation(line: 0, scope: !85)
!89 = !DILocation(line: 0, scope: !45, inlinedAt: !90)
!90 = distinct !DILocation(line: 42, column: 12, scope: !85)
!91 = !DILocation(line: 22, column: 13, scope: !45, inlinedAt: !90)
!92 = !DILocation(line: 22, column: 12, scope: !45, inlinedAt: !90, atomGroup: 1, atomRank: 2)
!93 = !DILocation(line: 42, column: 12, scope: !85, atomGroup: 1, atomRank: 2)
!94 = !DILocation(line: 42, column: 5, scope: !85, atomGroup: 1, atomRank: 1)
!95 = distinct !DISubprogram(name: "Mem_ReadS16", scope: !25, file: !25, line: 46, type: !96, scopeLine: 46, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !100, keyInstructions: true)
!96 = !DISubroutineType(types: !97)
!97 = !{!98, !28}
!98 = !DIDerivedType(tag: DW_TAG_typedef, name: "s16", file: !6, line: 15, baseType: !99)
!99 = !DIBasicType(name: "short", size: 16, encoding: DW_ATE_signed)
!100 = !{!101}
!101 = !DILocalVariable(name: "p", arg: 1, scope: !95, file: !25, line: 46, type: !28)
!102 = !DILocation(line: 0, scope: !95)
!103 = !DILocation(line: 0, scope: !45, inlinedAt: !104)
!104 = distinct !DILocation(line: 47, column: 12, scope: !95)
!105 = !DILocation(line: 22, column: 13, scope: !45, inlinedAt: !104)
!106 = !DILocation(line: 22, column: 12, scope: !45, inlinedAt: !104, atomGroup: 1, atomRank: 2)
!107 = !DILocation(line: 47, column: 5, scope: !95, atomGroup: 1, atomRank: 1)
