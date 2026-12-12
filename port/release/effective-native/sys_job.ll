; ModuleID = '/src/src/sys/job.c'
source_filename = "/src/src/sys/job.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

@gJobQueue = external local_unnamed_addr global i32, align 4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Job_Clear() local_unnamed_addr #0 !dbg !23 {
  %1 = load ptr addrspace(271), ptr @gJobQueue, align 4, !dbg !27
  %2 = addrspacecast ptr addrspace(271) %1 to ptr, !dbg !27
  tail call void @Queue_Clear(ptr noundef %2) #2, !dbg !28
  ret void, !dbg !29
}

; Function Attrs: noimplicitfloat
declare !dbg !30 dso_local void @Queue_Clear(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Job_Init() local_unnamed_addr #0 !dbg !51 {
  %1 = tail call ptr @Heap_Alloc(i32 noundef 20, i32 noundef 32, i32 noundef 0, i32 noundef 2) #2, !dbg !52
  %2 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !53
  store ptr addrspace(271) %2, ptr @gJobQueue, align 4, !dbg !54
  %3 = tail call ptr @memset(ptr noundef %1, i32 noundef 0, i32 noundef 20) #2, !dbg !55
  %4 = load ptr addrspace(271), ptr @gJobQueue, align 4, !dbg !56
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !56
  tail call void @Queue_Init(ptr noundef %5, i32 noundef 4) #2, !dbg !57
  %6 = load ptr addrspace(271), ptr @gJobQueue, align 4, !dbg !58
  %7 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !58
  tail call void @Queue_Clear(ptr noundef %7) #2, !dbg !60
  ret void, !dbg !61
}

; Function Attrs: noimplicitfloat
declare !dbg !62 dso_local ptr @Heap_Alloc(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !69 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !72 dso_local void @Queue_Init(ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Job_Destroy() local_unnamed_addr #0 !dbg !75 {
  %1 = load ptr addrspace(271), ptr @gJobQueue, align 4, !dbg !76
  %2 = addrspacecast ptr addrspace(271) %1 to ptr, !dbg !76
  tail call void @Queue_Destroy(ptr noundef %2) #2, !dbg !77
  %3 = load ptr addrspace(271), ptr @gJobQueue, align 4, !dbg !78
  %4 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !78
  tail call void @Heap_Free(ptr noundef %4) #2, !dbg !79
  store ptr addrspace(271) null, ptr @gJobQueue, align 4, !dbg !80
  ret void, !dbg !81
}

; Function Attrs: noimplicitfloat
declare !dbg !82 dso_local void @Queue_Destroy(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !83 dso_local void @Heap_Free(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @Job_Run() local_unnamed_addr #0 !dbg !86 {
  %1 = load ptr addrspace(271), ptr @gJobQueue, align 4, !dbg !93
  %2 = addrspacecast ptr addrspace(271) %1 to ptr, !dbg !93
  %3 = tail call ptr @Queue_Peek(ptr noundef %2) #2, !dbg !94
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !95
    #dbg_value(ptr addrspace(271) %4, !90, !DIExpression(), !96)
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !97
  br i1 %5, label %15, label %6, !dbg !99

6:                                                ; preds = %0
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4, !dbg !100
  %8 = load ptr addrspace(271), ptr addrspace(271) %7, align 4, !dbg !100
  %p32fix.1 = addrspacecast ptr addrspace(271) %8 to ptr
  %9 = tail call i32 %p32fix.1(ptr noundef %3) #2, !dbg !102
  %10 = icmp eq i32 %9, 1, !dbg !103
  br i1 %10, label %11, label %15, !dbg !104

11:                                               ; preds = %6
  %12 = load ptr addrspace(271), ptr @gJobQueue, align 4, !dbg !105
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !105
  %14 = tail call ptr @Queue_Pop(ptr noundef %13) #2, !dbg !107
  br label %15, !dbg !108

15:                                               ; preds = %6, %11, %0
  %16 = phi i32 [ 0, %0 ], [ 1, %11 ], [ 1, %6 ], !dbg !96
  ret i32 %16, !dbg !109
}

; Function Attrs: noimplicitfloat
declare !dbg !110 dso_local ptr @Queue_Peek(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !113 dso_local ptr @Queue_Pop(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @Job_Push(ptr noundef %0) local_unnamed_addr #0 !dbg !114 {
    #dbg_value(ptr %0, !119, !DIExpression(), !120)
  %2 = load ptr addrspace(271), ptr @gJobQueue, align 4, !dbg !121
  %3 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !121
  %4 = tail call ptr @Queue_Push(ptr noundef %3, ptr noundef %0) #2, !dbg !122
  %5 = load ptr addrspace(271), ptr @gJobQueue, align 4, !dbg !123
  %6 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !123
  %7 = tail call i32 @Queue_Count(ptr noundef %6) #2, !dbg !125
  %8 = icmp eq i32 %7, 1, !dbg !126
  br i1 %8, label %9, label %13, !dbg !127

9:                                                ; preds = %1
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !128
  %11 = load ptr addrspace(271), ptr %10, align 4, !dbg !128
  %p32fix.2 = addrspacecast ptr addrspace(271) %11 to ptr
  %12 = tail call i32 %p32fix.2(ptr noundef %0) #2, !dbg !129
  br label %13, !dbg !130

13:                                               ; preds = %1, %9
  %14 = phi i32 [ 1, %9 ], [ 0, %1 ], !dbg !120
  ret i32 %14, !dbg !131
}

; Function Attrs: noimplicitfloat
declare !dbg !132 dso_local ptr @Queue_Push(ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !135 dso_local i32 @Queue_Count(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @Job_GetCount() local_unnamed_addr #0 !dbg !138 {
  %1 = load ptr addrspace(271), ptr @gJobQueue, align 4, !dbg !139
  %2 = addrspacecast ptr addrspace(271) %1 to ptr, !dbg !139
  %3 = tail call i32 @Queue_Count(ptr noundef %2) #2, !dbg !140
  ret i32 %3, !dbg !141
}

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { nobuiltin noimplicitfloat nounwind "no-builtins" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!15, !16, !17, !18, !19, !20, !21}
!llvm.ident = !{!22}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !2, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/src/sys/job.c", directory: "/src")
!2 = !{!3}
!3 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 32)
!4 = !DISubroutineType(types: !5)
!5 = !{!6, !9}
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !7, line: 17, baseType: !8)
!7 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!8 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!9 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !10, size: 64)
!10 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Job", file: !11, line: 10, size: 64, elements: !12)
!11 = !DIFile(filename: "include/sys/job.h", directory: "/src")
!12 = !{!13, !14}
!13 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !10, file: !11, line: 11, baseType: !6, size: 32)
!14 = !DIDerivedType(tag: DW_TAG_member, name: "step", scope: !10, file: !11, line: 12, baseType: !3, size: 32, offset: 32)
!15 = !{i32 7, !"Dwarf Version", i32 4}
!16 = !{i32 2, !"Debug Info Version", i32 3}
!17 = !{i32 1, !"wchar_size", i32 2}
!18 = !{i32 8, !"PIC Level", i32 2}
!19 = !{i32 7, !"uwtable", i32 2}
!20 = !{i32 1, !"MaxTLSAlign", i32 65536}
!21 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!22 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!23 = distinct !DISubprogram(name: "Job_Clear", scope: !24, file: !24, line: 9, type: !25, scopeLine: 9, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!24 = !DIFile(filename: "src/sys/job.c", directory: "/src")
!25 = !DISubroutineType(types: !26)
!26 = !{null}
!27 = !DILocation(line: 10, column: 17, scope: !23)
!28 = !DILocation(line: 10, column: 5, scope: !23)
!29 = !DILocation(line: 11, column: 1, scope: !23, atomGroup: 1, atomRank: 1)
!30 = !DISubprogram(name: "Queue_Clear", scope: !31, file: !31, line: 25, type: !32, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!31 = !DIFile(filename: "include/sys/queue.h", directory: "/src")
!32 = !DISubroutineType(types: !33)
!33 = !{null, !34}
!34 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !35, size: 64)
!35 = !DIDerivedType(tag: DW_TAG_typedef, name: "Queue", file: !31, line: 19, baseType: !36)
!36 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Queue", file: !31, line: 13, size: 160, elements: !37)
!37 = !{!38, !39, !48, !49, !50}
!38 = !DIDerivedType(tag: DW_TAG_member, name: "capacity", scope: !36, file: !31, line: 14, baseType: !6, size: 32)
!39 = !DIDerivedType(tag: DW_TAG_member, name: "nodes", scope: !36, file: !31, line: 15, baseType: !40, size: 32, offset: 32)
!40 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !41, size: 32)
!41 = !DIDerivedType(tag: DW_TAG_typedef, name: "QueueNode", file: !31, line: 10, baseType: !42)
!42 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "QueueNode", file: !31, line: 7, size: 64, elements: !43)
!43 = !{!44, !46}
!44 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !42, file: !31, line: 8, baseType: !45, size: 32)
!45 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !42, size: 32)
!46 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !42, file: !31, line: 9, baseType: !47, size: 32, offset: 32)
!47 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!48 = !DIDerivedType(tag: DW_TAG_member, name: "freeList", scope: !36, file: !31, line: 16, baseType: !40, size: 32, offset: 64)
!49 = !DIDerivedType(tag: DW_TAG_member, name: "head", scope: !36, file: !31, line: 17, baseType: !40, size: 32, offset: 96)
!50 = !DIDerivedType(tag: DW_TAG_member, name: "used", scope: !36, file: !31, line: 18, baseType: !6, size: 32, offset: 128)
!51 = distinct !DISubprogram(name: "Job_Init", scope: !24, file: !24, line: 14, type: !25, scopeLine: 14, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!52 = !DILocation(line: 15, column: 17, scope: !51, atomGroup: 1, atomRank: 3)
!53 = !DILocation(line: 15, column: 17, scope: !51, atomGroup: 1, atomRank: 2)
!54 = !DILocation(line: 15, column: 15, scope: !51, atomGroup: 1, atomRank: 1)
!55 = !DILocation(line: 16, column: 5, scope: !51)
!56 = !DILocation(line: 17, column: 16, scope: !51)
!57 = !DILocation(line: 17, column: 5, scope: !51)
!58 = !DILocation(line: 10, column: 17, scope: !23, inlinedAt: !59)
!59 = distinct !DILocation(line: 18, column: 5, scope: !51)
!60 = !DILocation(line: 10, column: 5, scope: !23, inlinedAt: !59)
!61 = !DILocation(line: 19, column: 1, scope: !51, atomGroup: 2, atomRank: 1)
!62 = !DISubprogram(name: "Heap_Alloc", scope: !63, file: !63, line: 23, type: !64, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!63 = !DIFile(filename: "include/sys/heap.h", directory: "/src")
!64 = !DISubroutineType(types: !65)
!65 = !{!66, !6, !67, !6, !6}
!66 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!67 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !7, line: 18, baseType: !68)
!68 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!69 = !DISubprogram(name: "memset", scope: !24, file: !24, line: 6, type: !70, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!70 = !DISubroutineType(types: !71)
!71 = !{!66, !66, !6, !67}
!72 = !DISubprogram(name: "Queue_Init", scope: !31, file: !31, line: 23, type: !73, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!73 = !DISubroutineType(types: !74)
!74 = !{null, !34, !6}
!75 = distinct !DISubprogram(name: "Job_Destroy", scope: !24, file: !24, line: 22, type: !25, scopeLine: 22, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!76 = !DILocation(line: 23, column: 19, scope: !75)
!77 = !DILocation(line: 23, column: 5, scope: !75)
!78 = !DILocation(line: 24, column: 15, scope: !75)
!79 = !DILocation(line: 24, column: 5, scope: !75)
!80 = !DILocation(line: 25, column: 15, scope: !75, atomGroup: 1, atomRank: 1)
!81 = !DILocation(line: 26, column: 1, scope: !75, atomGroup: 2, atomRank: 1)
!82 = !DISubprogram(name: "Queue_Destroy", scope: !31, file: !31, line: 24, type: !32, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!83 = !DISubprogram(name: "Heap_Free", scope: !63, file: !63, line: 24, type: !84, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!84 = !DISubroutineType(types: !85)
!85 = !{null, !66}
!86 = distinct !DISubprogram(name: "Job_Run", scope: !24, file: !24, line: 29, type: !87, scopeLine: 29, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !89, keyInstructions: true)
!87 = !DISubroutineType(types: !88)
!88 = !{!6}
!89 = !{!90}
!90 = !DILocalVariable(name: "job", scope: !86, file: !24, line: 30, type: !91)
!91 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !92, size: 32)
!92 = !DIDerivedType(tag: DW_TAG_typedef, name: "Job", file: !11, line: 13, baseType: !10)
!93 = !DILocation(line: 30, column: 43, scope: !86)
!94 = !DILocation(line: 30, column: 32, scope: !86, atomGroup: 1, atomRank: 3)
!95 = !DILocation(line: 30, column: 32, scope: !86, atomGroup: 1, atomRank: 2)
!96 = !DILocation(line: 0, scope: !86)
!97 = !DILocation(line: 32, column: 13, scope: !98, atomGroup: 2, atomRank: 2)
!98 = distinct !DILexicalBlock(scope: !86, file: !24, line: 32, column: 9)
!99 = !DILocation(line: 32, column: 13, scope: !98, atomGroup: 2, atomRank: 1)
!100 = !DILocation(line: 35, column: 44, scope: !101)
!101 = distinct !DILexicalBlock(scope: !86, file: !24, line: 35, column: 9)
!102 = !DILocation(line: 35, column: 9, scope: !101)
!103 = !DILocation(line: 35, column: 56, scope: !101, atomGroup: 4, atomRank: 2)
!104 = !DILocation(line: 35, column: 56, scope: !101, atomGroup: 4, atomRank: 1)
!105 = !DILocation(line: 36, column: 19, scope: !106)
!106 = distinct !DILexicalBlock(scope: !101, file: !24, line: 35, column: 62)
!107 = !DILocation(line: 36, column: 9, scope: !106)
!108 = !DILocation(line: 37, column: 5, scope: !106)
!109 = !DILocation(line: 39, column: 1, scope: !86, atomGroup: 6, atomRank: 1)
!110 = !DISubprogram(name: "Queue_Peek", scope: !31, file: !31, line: 27, type: !111, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!111 = !DISubroutineType(types: !112)
!112 = !{!66, !34}
!113 = !DISubprogram(name: "Queue_Pop", scope: !31, file: !31, line: 28, type: !111, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!114 = distinct !DISubprogram(name: "Job_Push", scope: !24, file: !24, line: 42, type: !115, scopeLine: 42, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !118, keyInstructions: true)
!115 = !DISubroutineType(types: !116)
!116 = !{!6, !117}
!117 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !92, size: 64)
!118 = !{!119}
!119 = !DILocalVariable(name: "job", arg: 1, scope: !114, file: !24, line: 42, type: !117)
!120 = !DILocation(line: 0, scope: !114)
!121 = !DILocation(line: 43, column: 16, scope: !114)
!122 = !DILocation(line: 43, column: 5, scope: !114)
!123 = !DILocation(line: 44, column: 21, scope: !124)
!124 = distinct !DILexicalBlock(scope: !114, file: !24, line: 44, column: 9)
!125 = !DILocation(line: 44, column: 9, scope: !124)
!126 = !DILocation(line: 44, column: 32, scope: !124, atomGroup: 1, atomRank: 2)
!127 = !DILocation(line: 44, column: 32, scope: !124, atomGroup: 1, atomRank: 1)
!128 = !DILocation(line: 47, column: 40, scope: !114)
!129 = !DILocation(line: 47, column: 5, scope: !114)
!130 = !DILocation(line: 48, column: 5, scope: !114, atomGroup: 3, atomRank: 1)
!131 = !DILocation(line: 49, column: 1, scope: !114, atomGroup: 4, atomRank: 1)
!132 = !DISubprogram(name: "Queue_Push", scope: !31, file: !31, line: 26, type: !133, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!133 = !DISubroutineType(types: !134)
!134 = !{!66, !34, !66}
!135 = !DISubprogram(name: "Queue_Count", scope: !31, file: !31, line: 29, type: !136, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!136 = !DISubroutineType(types: !137)
!137 = !{!6, !34}
!138 = distinct !DISubprogram(name: "Job_GetCount", scope: !24, file: !24, line: 52, type: !87, scopeLine: 52, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!139 = !DILocation(line: 53, column: 24, scope: !138)
!140 = !DILocation(line: 53, column: 12, scope: !138, atomGroup: 1, atomRank: 2)
!141 = !DILocation(line: 53, column: 5, scope: !138, atomGroup: 1, atomRank: 1)
