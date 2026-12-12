; ModuleID = '/src/src/sys/heap_info.c'
source_filename = "/src/src/sys/heap_info.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

@gHeapStart = external local_unnamed_addr global [2 x i32], align 4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @Heap_CountBlocks(i32 noundef %0) local_unnamed_addr #0 !dbg !10 {
    #dbg_value(i32 %0, !18, !DIExpression(), !19)
    #dbg_value(i32 %0, !20, !DIExpression(), !40)
    #dbg_value(i32 0, !23, !DIExpression(), !40)
  %2 = sext i32 %0 to i64, !dbg !42
  %3 = getelementptr inbounds ptr addrspace(271), ptr @gHeapStart, i64 %2, !dbg !42
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !43
    #dbg_value(ptr addrspace(271) %4, !24, !DIExpression(), !40)
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !44
  br i1 %5, label %33, label %6, !dbg !46

6:                                                ; preds = %1, %6
  %7 = phi ptr addrspace(271) [ %16, %6 ], [ %4, %1 ]
  %8 = phi i32 [ %13, %6 ], [ 0, %1 ]
    #dbg_value(ptr addrspace(271) %7, !24, !DIExpression(), !40)
    #dbg_value(i32 %8, !23, !DIExpression(), !40)
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 4, !dbg !47
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !47
  %11 = icmp eq i32 %10, 0, !dbg !50
  %12 = zext i1 %11 to i32, !dbg !51
  %13 = add nuw nsw i32 %8, %12, !dbg !51
    #dbg_value(i32 %13, !23, !DIExpression(), !40)
  %14 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !52
  %15 = tail call ptr @Heap_NextBlock(ptr noundef %14) #2, !dbg !53
  %16 = addrspacecast ptr %15 to ptr addrspace(271), !dbg !54
    #dbg_value(ptr addrspace(271) %16, !24, !DIExpression(), !40)
  %17 = icmp eq ptr addrspace(271) %16, null, !dbg !55
  br i1 %17, label %18, label %6, !dbg !56, !llvm.loop !57

18:                                               ; preds = %6
  %19 = load ptr addrspace(271), ptr %3, align 4, !dbg !60
    #dbg_value(i32 %0, !63, !DIExpression(), !67)
    #dbg_value(i32 0, !64, !DIExpression(), !67)
    #dbg_value(ptr addrspace(271) %19, !65, !DIExpression(), !67)
  %20 = icmp eq ptr addrspace(271) %19, null, !dbg !68
  br i1 %20, label %33, label %21, !dbg !70

21:                                               ; preds = %18, %21
  %22 = phi ptr addrspace(271) [ %31, %21 ], [ %19, %18 ]
  %23 = phi i32 [ %28, %21 ], [ 0, %18 ]
    #dbg_value(ptr addrspace(271) %22, !65, !DIExpression(), !67)
    #dbg_value(i32 %23, !64, !DIExpression(), !67)
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 4, !dbg !71
  %25 = load i32, ptr addrspace(271) %24, align 4, !dbg !71
  %26 = icmp eq i32 %25, 1, !dbg !74
  %27 = zext i1 %26 to i32, !dbg !75
  %28 = add nuw nsw i32 %23, %27, !dbg !75
    #dbg_value(i32 %28, !64, !DIExpression(), !67)
  %29 = addrspacecast ptr addrspace(271) %22 to ptr, !dbg !76
  %30 = tail call ptr @Heap_NextBlock(ptr noundef %29) #2, !dbg !77
  %31 = addrspacecast ptr %30 to ptr addrspace(271), !dbg !78
    #dbg_value(ptr addrspace(271) %31, !65, !DIExpression(), !67)
  %32 = icmp eq ptr addrspace(271) %31, null, !dbg !79
  br i1 %32, label %33, label %21, !dbg !80, !llvm.loop !81

33:                                               ; preds = %21, %1, %18
  %34 = phi i32 [ %13, %18 ], [ 0, %1 ], [ %13, %21 ]
  %35 = phi i32 [ 0, %18 ], [ 0, %1 ], [ %28, %21 ], !dbg !67
  %36 = add nsw i32 %35, %34, !dbg !84
  ret i32 %36, !dbg !85
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @Heap_CountFreeBlocks(i32 noundef %0) local_unnamed_addr #0 !dbg !21 {
    #dbg_value(i32 %0, !20, !DIExpression(), !86)
    #dbg_value(i32 0, !23, !DIExpression(), !86)
  %2 = sext i32 %0 to i64, !dbg !87
  %3 = getelementptr inbounds ptr addrspace(271), ptr @gHeapStart, i64 %2, !dbg !87
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !88
    #dbg_value(ptr addrspace(271) %4, !24, !DIExpression(), !86)
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !89
  br i1 %5, label %18, label %6, !dbg !90

6:                                                ; preds = %1, %6
  %7 = phi ptr addrspace(271) [ %16, %6 ], [ %4, %1 ]
  %8 = phi i32 [ %13, %6 ], [ 0, %1 ]
    #dbg_value(ptr addrspace(271) %7, !24, !DIExpression(), !86)
    #dbg_value(i32 %8, !23, !DIExpression(), !86)
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 4, !dbg !91
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !91
  %11 = icmp eq i32 %10, 0, !dbg !92
  %12 = zext i1 %11 to i32, !dbg !93
  %13 = add nuw nsw i32 %8, %12, !dbg !93
    #dbg_value(i32 %13, !23, !DIExpression(), !86)
  %14 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !94
  %15 = tail call ptr @Heap_NextBlock(ptr noundef %14) #2, !dbg !95
  %16 = addrspacecast ptr %15 to ptr addrspace(271), !dbg !96
    #dbg_value(ptr addrspace(271) %16, !24, !DIExpression(), !86)
  %17 = icmp eq ptr addrspace(271) %16, null, !dbg !97
  br i1 %17, label %18, label %6, !dbg !98, !llvm.loop !99

18:                                               ; preds = %6, %1
  %19 = phi i32 [ 0, %1 ], [ %13, %6 ], !dbg !86
  ret i32 %19, !dbg !102
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @Heap_CountUsedBlocks(i32 noundef %0) local_unnamed_addr #0 !dbg !61 {
    #dbg_value(i32 %0, !63, !DIExpression(), !103)
    #dbg_value(i32 0, !64, !DIExpression(), !103)
  %2 = sext i32 %0 to i64, !dbg !104
  %3 = getelementptr inbounds ptr addrspace(271), ptr @gHeapStart, i64 %2, !dbg !104
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !105
    #dbg_value(ptr addrspace(271) %4, !65, !DIExpression(), !103)
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !106
  br i1 %5, label %18, label %6, !dbg !107

6:                                                ; preds = %1, %6
  %7 = phi ptr addrspace(271) [ %16, %6 ], [ %4, %1 ]
  %8 = phi i32 [ %13, %6 ], [ 0, %1 ]
    #dbg_value(ptr addrspace(271) %7, !65, !DIExpression(), !103)
    #dbg_value(i32 %8, !64, !DIExpression(), !103)
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 4, !dbg !108
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !108
  %11 = icmp eq i32 %10, 1, !dbg !109
  %12 = zext i1 %11 to i32, !dbg !110
  %13 = add nuw nsw i32 %8, %12, !dbg !110
    #dbg_value(i32 %13, !64, !DIExpression(), !103)
  %14 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !111
  %15 = tail call ptr @Heap_NextBlock(ptr noundef %14) #2, !dbg !112
  %16 = addrspacecast ptr %15 to ptr addrspace(271), !dbg !113
    #dbg_value(ptr addrspace(271) %16, !65, !DIExpression(), !103)
  %17 = icmp eq ptr addrspace(271) %16, null, !dbg !114
  br i1 %17, label %18, label %6, !dbg !115, !llvm.loop !116

18:                                               ; preds = %6, %1
  %19 = phi i32 [ 0, %1 ], [ %13, %6 ], !dbg !103
  ret i32 %19, !dbg !119
}

; Function Attrs: noimplicitfloat
declare !dbg !120 dso_local ptr @Heap_NextBlock(ptr noundef) local_unnamed_addr #1

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { nobuiltin noimplicitfloat nounwind "no-builtins" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6, !7, !8}
!llvm.ident = !{!9}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/src/sys/heap_info.c", directory: "/src")
!2 = !{i32 7, !"Dwarf Version", i32 4}
!3 = !{i32 2, !"Debug Info Version", i32 3}
!4 = !{i32 1, !"wchar_size", i32 2}
!5 = !{i32 8, !"PIC Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{i32 1, !"MaxTLSAlign", i32 65536}
!8 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!9 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!10 = distinct !DISubprogram(name: "Heap_CountBlocks", scope: !11, file: !11, line: 10, type: !12, scopeLine: 10, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !17, keyInstructions: true)
!11 = !DIFile(filename: "src/sys/heap_info.c", directory: "/src")
!12 = !DISubroutineType(types: !13)
!13 = !{!14, !14}
!14 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !15, line: 17, baseType: !16)
!15 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!16 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!17 = !{!18}
!18 = !DILocalVariable(name: "heap", arg: 1, scope: !10, file: !11, line: 10, type: !14)
!19 = !DILocation(line: 0, scope: !10)
!20 = !DILocalVariable(name: "heap", arg: 1, scope: !21, file: !11, line: 15, type: !14)
!21 = distinct !DISubprogram(name: "Heap_CountFreeBlocks", scope: !11, file: !11, line: 15, type: !12, scopeLine: 15, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !22, keyInstructions: true)
!22 = !{!20, !23, !24}
!23 = !DILocalVariable(name: "count", scope: !21, file: !11, line: 16, type: !14)
!24 = !DILocalVariable(name: "block", scope: !21, file: !11, line: 17, type: !25)
!25 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !26, size: 32)
!26 = !DIDerivedType(tag: DW_TAG_typedef, name: "HeapBlock", file: !27, line: 20, baseType: !28)
!27 = !DIFile(filename: "include/sys/heap.h", directory: "/src")
!28 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "HeapBlock", file: !27, line: 11, size: 256, elements: !29)
!29 = !{!30, !33, !34, !35, !36, !37, !38, !39}
!30 = !DIDerivedType(tag: DW_TAG_member, name: "magic", scope: !28, file: !27, line: 12, baseType: !31, size: 32)
!31 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !15, line: 18, baseType: !32)
!32 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!33 = !DIDerivedType(tag: DW_TAG_member, name: "used", scope: !28, file: !27, line: 13, baseType: !14, size: 32, offset: 32)
!34 = !DIDerivedType(tag: DW_TAG_member, name: "fromTail", scope: !28, file: !27, line: 14, baseType: !14, size: 32, offset: 64)
!35 = !DIDerivedType(tag: DW_TAG_member, name: "align", scope: !28, file: !27, line: 15, baseType: !31, size: 32, offset: 96)
!36 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !28, file: !27, line: 16, baseType: !14, size: 32, offset: 128)
!37 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !28, file: !27, line: 17, baseType: !31, size: 32, offset: 160)
!38 = !DIDerivedType(tag: DW_TAG_member, name: "dataSize", scope: !28, file: !27, line: 18, baseType: !14, size: 32, offset: 192)
!39 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C", scope: !28, file: !27, line: 19, baseType: !14, size: 32, offset: 224)
!40 = !DILocation(line: 0, scope: !21, inlinedAt: !41)
!41 = distinct !DILocation(line: 11, column: 12, scope: !10)
!42 = !DILocation(line: 19, column: 18, scope: !21, inlinedAt: !41)
!43 = !DILocation(line: 19, column: 18, scope: !21, inlinedAt: !41, atomGroup: 2, atomRank: 2)
!44 = !DILocation(line: 19, column: 42, scope: !45, inlinedAt: !41, atomGroup: 11, atomRank: 1)
!45 = distinct !DILexicalBlock(scope: !21, file: !11, line: 19, column: 5)
!46 = !DILocation(line: 19, column: 5, scope: !21, inlinedAt: !41, atomGroup: 12, atomRank: 1)
!47 = !DILocation(line: 20, column: 20, scope: !48, inlinedAt: !41)
!48 = distinct !DILexicalBlock(scope: !49, file: !11, line: 20, column: 13)
!49 = distinct !DILexicalBlock(scope: !45, file: !11, line: 19, column: 79)
!50 = !DILocation(line: 20, column: 25, scope: !48, inlinedAt: !41, atomGroup: 5, atomRank: 2)
!51 = !DILocation(line: 20, column: 25, scope: !48, inlinedAt: !41, atomGroup: 5, atomRank: 1)
!52 = !DILocation(line: 19, column: 71, scope: !45, inlinedAt: !41)
!53 = !DILocation(line: 19, column: 56, scope: !45, inlinedAt: !41, atomGroup: 7, atomRank: 3)
!54 = !DILocation(line: 19, column: 56, scope: !45, inlinedAt: !41, atomGroup: 7, atomRank: 2)
!55 = !DILocation(line: 19, column: 42, scope: !45, inlinedAt: !41, atomGroup: 3, atomRank: 1)
!56 = !DILocation(line: 19, column: 5, scope: !21, inlinedAt: !41, atomGroup: 4, atomRank: 1)
!57 = distinct !{!57, !58, !59}
!58 = !DILocation(line: 19, column: 5, scope: !21, inlinedAt: !41)
!59 = !DILocation(line: 23, column: 5, scope: !21, inlinedAt: !41)
!60 = !DILocation(line: 32, column: 18, scope: !61, inlinedAt: !66, atomGroup: 2, atomRank: 2)
!61 = distinct !DISubprogram(name: "Heap_CountUsedBlocks", scope: !11, file: !11, line: 28, type: !12, scopeLine: 28, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !62, keyInstructions: true)
!62 = !{!63, !64, !65}
!63 = !DILocalVariable(name: "heap", arg: 1, scope: !61, file: !11, line: 28, type: !14)
!64 = !DILocalVariable(name: "count", scope: !61, file: !11, line: 29, type: !14)
!65 = !DILocalVariable(name: "block", scope: !61, file: !11, line: 30, type: !25)
!66 = distinct !DILocation(line: 11, column: 41, scope: !10)
!67 = !DILocation(line: 0, scope: !61, inlinedAt: !66)
!68 = !DILocation(line: 32, column: 42, scope: !69, inlinedAt: !66, atomGroup: 13, atomRank: 1)
!69 = distinct !DILexicalBlock(scope: !61, file: !11, line: 32, column: 5)
!70 = !DILocation(line: 32, column: 5, scope: !61, inlinedAt: !66, atomGroup: 14, atomRank: 1)
!71 = !DILocation(line: 33, column: 20, scope: !72, inlinedAt: !66)
!72 = distinct !DILexicalBlock(scope: !73, file: !11, line: 33, column: 13)
!73 = distinct !DILexicalBlock(scope: !69, file: !11, line: 32, column: 79)
!74 = !DILocation(line: 33, column: 25, scope: !72, inlinedAt: !66, atomGroup: 5, atomRank: 2)
!75 = !DILocation(line: 33, column: 25, scope: !72, inlinedAt: !66, atomGroup: 5, atomRank: 1)
!76 = !DILocation(line: 32, column: 71, scope: !69, inlinedAt: !66)
!77 = !DILocation(line: 32, column: 56, scope: !69, inlinedAt: !66, atomGroup: 7, atomRank: 3)
!78 = !DILocation(line: 32, column: 56, scope: !69, inlinedAt: !66, atomGroup: 7, atomRank: 2)
!79 = !DILocation(line: 32, column: 42, scope: !69, inlinedAt: !66, atomGroup: 3, atomRank: 1)
!80 = !DILocation(line: 32, column: 5, scope: !61, inlinedAt: !66, atomGroup: 4, atomRank: 1)
!81 = distinct !{!81, !82, !83}
!82 = !DILocation(line: 32, column: 5, scope: !61, inlinedAt: !66)
!83 = !DILocation(line: 36, column: 5, scope: !61, inlinedAt: !66)
!84 = !DILocation(line: 11, column: 39, scope: !10, atomGroup: 1, atomRank: 2)
!85 = !DILocation(line: 11, column: 5, scope: !10, atomGroup: 1, atomRank: 1)
!86 = !DILocation(line: 0, scope: !21)
!87 = !DILocation(line: 19, column: 18, scope: !21)
!88 = !DILocation(line: 19, column: 18, scope: !21, atomGroup: 2, atomRank: 2)
!89 = !DILocation(line: 19, column: 42, scope: !45, atomGroup: 11, atomRank: 1)
!90 = !DILocation(line: 19, column: 5, scope: !21, atomGroup: 12, atomRank: 1)
!91 = !DILocation(line: 20, column: 20, scope: !48)
!92 = !DILocation(line: 20, column: 25, scope: !48, atomGroup: 5, atomRank: 2)
!93 = !DILocation(line: 20, column: 25, scope: !48, atomGroup: 5, atomRank: 1)
!94 = !DILocation(line: 19, column: 71, scope: !45)
!95 = !DILocation(line: 19, column: 56, scope: !45, atomGroup: 7, atomRank: 3)
!96 = !DILocation(line: 19, column: 56, scope: !45, atomGroup: 7, atomRank: 2)
!97 = !DILocation(line: 19, column: 42, scope: !45, atomGroup: 3, atomRank: 1)
!98 = !DILocation(line: 19, column: 5, scope: !21, atomGroup: 4, atomRank: 1)
!99 = distinct !{!99, !100, !101}
!100 = !DILocation(line: 19, column: 5, scope: !21)
!101 = !DILocation(line: 23, column: 5, scope: !21)
!102 = !DILocation(line: 24, column: 5, scope: !21, atomGroup: 10, atomRank: 1)
!103 = !DILocation(line: 0, scope: !61)
!104 = !DILocation(line: 32, column: 18, scope: !61)
!105 = !DILocation(line: 32, column: 18, scope: !61, atomGroup: 2, atomRank: 2)
!106 = !DILocation(line: 32, column: 42, scope: !69, atomGroup: 13, atomRank: 1)
!107 = !DILocation(line: 32, column: 5, scope: !61, atomGroup: 14, atomRank: 1)
!108 = !DILocation(line: 33, column: 20, scope: !72)
!109 = !DILocation(line: 33, column: 25, scope: !72, atomGroup: 5, atomRank: 2)
!110 = !DILocation(line: 33, column: 25, scope: !72, atomGroup: 5, atomRank: 1)
!111 = !DILocation(line: 32, column: 71, scope: !69)
!112 = !DILocation(line: 32, column: 56, scope: !69, atomGroup: 7, atomRank: 3)
!113 = !DILocation(line: 32, column: 56, scope: !69, atomGroup: 7, atomRank: 2)
!114 = !DILocation(line: 32, column: 42, scope: !69, atomGroup: 3, atomRank: 1)
!115 = !DILocation(line: 32, column: 5, scope: !61, atomGroup: 4, atomRank: 1)
!116 = distinct !{!116, !117, !118}
!117 = !DILocation(line: 32, column: 5, scope: !61)
!118 = !DILocation(line: 36, column: 5, scope: !61)
!119 = !DILocation(line: 37, column: 5, scope: !61, atomGroup: 10, atomRank: 1)
!120 = !DISubprogram(name: "Heap_NextBlock", scope: !11, file: !11, line: 7, type: !121, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!121 = !DISubroutineType(types: !122)
!122 = !{!123, !123}
!123 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !26, size: 64)
