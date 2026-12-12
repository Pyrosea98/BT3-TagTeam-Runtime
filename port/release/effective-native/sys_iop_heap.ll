; ModuleID = '/src/src/sys/iop_heap.c'
source_filename = "/src/src/sys/iop_heap.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Sys_InitIopHeap() local_unnamed_addr #0 !dbg !10 {
  %1 = tail call i32 @sceSifInitIopHeap() #2, !dbg !14
  ret void, !dbg !15
}

; Function Attrs: noimplicitfloat
declare !dbg !16 dso_local i32 @sceSifInitIopHeap() local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local ptr @IopHeap_Alloc(i32 noundef %0) local_unnamed_addr #0 !dbg !23 {
    #dbg_value(i32 %0, !28, !DIExpression(), !29)
  %2 = tail call ptr @sceSifAllocIopHeap(i32 noundef %0) #2, !dbg !30
  ret ptr %2, !dbg !31
}

; Function Attrs: noimplicitfloat
declare !dbg !32 dso_local ptr @sceSifAllocIopHeap(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @IopHeap_Free(ptr noundef %0) local_unnamed_addr #0 !dbg !33 {
    #dbg_value(ptr %0, !37, !DIExpression(), !38)
  %2 = tail call i32 @sceSifFreeIopHeap(ptr noundef %0) #2, !dbg !39
  ret i32 %2, !dbg !40
}

; Function Attrs: noimplicitfloat
declare !dbg !41 dso_local i32 @sceSifFreeIopHeap(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @IopHeap_GetTotalFree() local_unnamed_addr #0 !dbg !42 {
  %1 = tail call i32 @sceSifQueryTotalFreeMemSize() #2, !dbg !43
  ret i32 %1, !dbg !44
}

; Function Attrs: noimplicitfloat
declare !dbg !45 dso_local i32 @sceSifQueryTotalFreeMemSize() local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @IopHeap_GetMaxFree() local_unnamed_addr #0 !dbg !46 {
  %1 = tail call i32 @sceSifQueryMaxFreeMemSize() #2, !dbg !47
  ret i32 %1, !dbg !48
}

; Function Attrs: noimplicitfloat
declare !dbg !49 dso_local i32 @sceSifQueryMaxFreeMemSize() local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @IopHeap_PrintFree() local_unnamed_addr #0 !dbg !50 {
  %1 = tail call i32 @sceSifQueryTotalFreeMemSize() #2, !dbg !54
    #dbg_value(i32 %1, !52, !DIExpression(), !56)
  %2 = tail call i32 @sceSifQueryMaxFreeMemSize() #2, !dbg !57
    #dbg_value(i32 poison, !53, !DIExpression(), !56)
  ret void, !dbg !59
}

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { nobuiltin noimplicitfloat nounwind "no-builtins" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6, !7, !8}
!llvm.ident = !{!9}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/src/sys/iop_heap.c", directory: "/src")
!2 = !{i32 7, !"Dwarf Version", i32 4}
!3 = !{i32 2, !"Debug Info Version", i32 3}
!4 = !{i32 1, !"wchar_size", i32 2}
!5 = !{i32 8, !"PIC Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{i32 1, !"MaxTLSAlign", i32 65536}
!8 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!9 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!10 = distinct !DISubprogram(name: "Sys_InitIopHeap", scope: !11, file: !11, line: 10, type: !12, scopeLine: 10, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!11 = !DIFile(filename: "src/sys/iop_heap.c", directory: "/src")
!12 = !DISubroutineType(types: !13)
!13 = !{null}
!14 = !DILocation(line: 11, column: 5, scope: !10)
!15 = !DILocation(line: 12, column: 1, scope: !10, atomGroup: 1, atomRank: 1)
!16 = !DISubprogram(name: "sceSifInitIopHeap", scope: !17, file: !17, line: 9, type: !18, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!17 = !DIFile(filename: "include/sys/iop_heap.h", directory: "/src")
!18 = !DISubroutineType(types: !19)
!19 = !{!20}
!20 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !21, line: 17, baseType: !22)
!21 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!22 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!23 = distinct !DISubprogram(name: "IopHeap_Alloc", scope: !11, file: !11, line: 15, type: !24, scopeLine: 15, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !27, keyInstructions: true)
!24 = !DISubroutineType(types: !25)
!25 = !{!26, !20}
!26 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!27 = !{!28}
!28 = !DILocalVariable(name: "size", arg: 1, scope: !23, file: !11, line: 15, type: !20)
!29 = !DILocation(line: 0, scope: !23)
!30 = !DILocation(line: 16, column: 12, scope: !23, atomGroup: 1, atomRank: 2)
!31 = !DILocation(line: 16, column: 5, scope: !23, atomGroup: 1, atomRank: 1)
!32 = !DISubprogram(name: "sceSifAllocIopHeap", scope: !17, file: !17, line: 10, type: !24, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!33 = distinct !DISubprogram(name: "IopHeap_Free", scope: !11, file: !11, line: 20, type: !34, scopeLine: 20, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !36, keyInstructions: true)
!34 = !DISubroutineType(types: !35)
!35 = !{!20, !26}
!36 = !{!37}
!37 = !DILocalVariable(name: "addr", arg: 1, scope: !33, file: !11, line: 20, type: !26)
!38 = !DILocation(line: 0, scope: !33)
!39 = !DILocation(line: 21, column: 12, scope: !33, atomGroup: 1, atomRank: 2)
!40 = !DILocation(line: 21, column: 5, scope: !33, atomGroup: 1, atomRank: 1)
!41 = !DISubprogram(name: "sceSifFreeIopHeap", scope: !17, file: !17, line: 11, type: !34, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!42 = distinct !DISubprogram(name: "IopHeap_GetTotalFree", scope: !11, file: !11, line: 25, type: !18, scopeLine: 25, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!43 = !DILocation(line: 26, column: 12, scope: !42, atomGroup: 1, atomRank: 2)
!44 = !DILocation(line: 26, column: 5, scope: !42, atomGroup: 1, atomRank: 1)
!45 = !DISubprogram(name: "sceSifQueryTotalFreeMemSize", scope: !17, file: !17, line: 13, type: !18, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!46 = distinct !DISubprogram(name: "IopHeap_GetMaxFree", scope: !11, file: !11, line: 30, type: !18, scopeLine: 30, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!47 = !DILocation(line: 31, column: 12, scope: !46, atomGroup: 1, atomRank: 2)
!48 = !DILocation(line: 31, column: 5, scope: !46, atomGroup: 1, atomRank: 1)
!49 = !DISubprogram(name: "sceSifQueryMaxFreeMemSize", scope: !17, file: !17, line: 12, type: !18, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!50 = distinct !DISubprogram(name: "IopHeap_PrintFree", scope: !11, file: !11, line: 40, type: !12, scopeLine: 40, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !51, keyInstructions: true)
!51 = !{!52, !53}
!52 = !DILocalVariable(name: "total", scope: !50, file: !11, line: 41, type: !20)
!53 = !DILocalVariable(name: "max", scope: !50, file: !11, line: 42, type: !20)
!54 = !DILocation(line: 26, column: 12, scope: !42, inlinedAt: !55, atomGroup: 1, atomRank: 2)
!55 = distinct !DILocation(line: 41, column: 17, scope: !50)
!56 = !DILocation(line: 0, scope: !50)
!57 = !DILocation(line: 31, column: 12, scope: !46, inlinedAt: !58, atomGroup: 1, atomRank: 2)
!58 = distinct !DILocation(line: 42, column: 15, scope: !50)
!59 = !DILocation(line: 48, column: 1, scope: !50, atomGroup: 6, atomRank: 1)
