; ModuleID = '/src/src/sys/common.c'
source_filename = "/src/src/sys/common.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

@gCommonRes = external local_unnamed_addr global i32, align 4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Common_LoadBoot() local_unnamed_addr #0 !dbg !19 {
  %1 = load ptr addrspace(271), ptr @gCommonRes, align 4, !dbg !44
    #dbg_value(ptr addrspace(271) %1, !24, !DIExpression(), !45)
  %2 = addrspacecast ptr addrspace(271) %1 to ptr, !dbg !46
  %3 = tail call ptr @memset(ptr noundef %2, i32 noundef 0, i32 noundef 32) #2, !dbg !47
  %4 = tail call ptr @File_LoadSync(i32 noundef 5, ptr noundef null, i32 noundef 0) #2, !dbg !48
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !49
  store ptr addrspace(271) %5, ptr addrspace(271) %1, align 4, !dbg !50
  %6 = tail call i32 @File_GetSize(i32 noundef 2) #2, !dbg !51
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 20, !dbg !52
  store i32 %6, ptr addrspace(271) %7, align 4, !dbg !53
  %8 = tail call ptr @Heap_Alloc(i32 noundef %6, i32 noundef 64, i32 noundef 0, i32 noundef 2) #2, !dbg !54
  %9 = addrspacecast ptr %8 to ptr addrspace(271), !dbg !55
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 4, !dbg !56
  store ptr addrspace(271) %9, ptr addrspace(271) %10, align 4, !dbg !57
  %11 = tail call i32 @File_GetSize(i32 noundef 3) #2, !dbg !58
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 24, !dbg !59
  store i32 %11, ptr addrspace(271) %12, align 4, !dbg !60
  %13 = tail call ptr @Heap_Alloc(i32 noundef %11, i32 noundef 64, i32 noundef 0, i32 noundef 2) #2, !dbg !61
  %14 = addrspacecast ptr %13 to ptr addrspace(271), !dbg !62
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 8, !dbg !63
  store ptr addrspace(271) %14, ptr addrspace(271) %15, align 4, !dbg !64
  %16 = tail call i32 @File_GetSize(i32 noundef 4) #2, !dbg !65
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 28, !dbg !66
  store i32 %16, ptr addrspace(271) %17, align 4, !dbg !67
  %18 = tail call ptr @Heap_Alloc(i32 noundef %16, i32 noundef 64, i32 noundef 0, i32 noundef 2) #2, !dbg !68
  %19 = addrspacecast ptr %18 to ptr addrspace(271), !dbg !69
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 12, !dbg !70
  store ptr addrspace(271) %19, ptr addrspace(271) %20, align 4, !dbg !71
  ret void, !dbg !72
}

; Function Attrs: noimplicitfloat
declare !dbg !73 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !78 dso_local ptr @File_LoadSync(i32 noundef, ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !82 dso_local i32 @File_GetSize(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !85 dso_local ptr @Heap_Alloc(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Common_Reload() local_unnamed_addr #0 !dbg !89 {
  %1 = load ptr addrspace(271), ptr @gCommonRes, align 4, !dbg !93
    #dbg_value(ptr addrspace(271) %1, !91, !DIExpression(), !94)
  tail call void @File_CancelRequests() #2, !dbg !95
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 4, !dbg !96
  %3 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !97
  %4 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !97
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 20, !dbg !98
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !99
  %7 = tail call ptr addrspace(271) @File_Request(i32 noundef 2, ptr noundef %4, i32 noundef %6) #2, !dbg !100
  store ptr addrspace(271) %7, ptr addrspace(271) %2, align 4, !dbg !101
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 8, !dbg !102
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !102
  %10 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !102
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 24, !dbg !103
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !103
  %13 = tail call ptr addrspace(271) @File_Request(i32 noundef 3, ptr noundef %10, i32 noundef %12) #2, !dbg !104
  store ptr addrspace(271) %13, ptr addrspace(271) %8, align 4, !dbg !105
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 12, !dbg !106
  %15 = load ptr addrspace(271), ptr addrspace(271) %14, align 4, !dbg !106
  %16 = addrspacecast ptr addrspace(271) %15 to ptr, !dbg !106
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 28, !dbg !107
  %18 = load i32, ptr addrspace(271) %17, align 4, !dbg !107
  %19 = tail call ptr addrspace(271) @File_Request(i32 noundef 4, ptr noundef %16, i32 noundef %18) #2, !dbg !108
  store ptr addrspace(271) %19, ptr addrspace(271) %14, align 4, !dbg !109
  %20 = tail call ptr addrspace(271) @File_Request(i32 noundef 331, ptr noundef null, i32 noundef 0) #2, !dbg !110
    #dbg_value(ptr addrspace(271) %20, !92, !DIExpression(), !94)
  br label %21, !dbg !111

21:                                               ; preds = %21, %0
  %22 = tail call i32 @File_UpdateRequests() #2, !dbg !112
  %23 = icmp eq i32 %22, 0, !dbg !113
  br i1 %23, label %21, label %24, !dbg !114

24:                                               ; preds = %21
  tail call void @File_CancelRequests() #2, !dbg !115
  %25 = addrspacecast ptr addrspace(271) %20 to ptr, !dbg !116
  tail call void @Snd_LoadBank(i32 noundef 1, ptr noundef %25, i32 noundef 1) #2, !dbg !117
  tail call void @Heap_Free(ptr noundef %25) #2, !dbg !118
  ret void, !dbg !119
}

; Function Attrs: noimplicitfloat
declare !dbg !120 dso_local void @File_CancelRequests() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare dso_local ptr @File_Request(i32 noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !121 dso_local i32 @File_UpdateRequests() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !124 dso_local void @Snd_LoadBank(i32 noundef, ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !127 dso_local void @Heap_Free(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Common_Init() local_unnamed_addr #0 !dbg !130 {
  %1 = tail call ptr @Heap_Alloc(i32 noundef 112, i32 noundef 32, i32 noundef 0, i32 noundef 2) #2, !dbg !131
  %2 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !132
  store ptr addrspace(271) %2, ptr @gCommonRes, align 4, !dbg !133
  %3 = tail call ptr @memset(ptr noundef %1, i32 noundef 0, i32 noundef 112) #2, !dbg !134
  ret void, !dbg !135
}

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { nobuiltin noimplicitfloat nounwind "no-builtins" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!11, !12, !13, !14, !15, !16, !17}
!llvm.ident = !{!18}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !2, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/src/sys/common.c", directory: "/src")
!2 = !{!3}
!3 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 32)
!4 = !DISubroutineType(types: !5)
!5 = !{!6, !7, !10, !7}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!7 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !8, line: 17, baseType: !9)
!8 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!9 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!10 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!11 = !{i32 7, !"Dwarf Version", i32 4}
!12 = !{i32 2, !"Debug Info Version", i32 3}
!13 = !{i32 1, !"wchar_size", i32 2}
!14 = !{i32 8, !"PIC Level", i32 2}
!15 = !{i32 7, !"uwtable", i32 2}
!16 = !{i32 1, !"MaxTLSAlign", i32 65536}
!17 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!18 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!19 = distinct !DISubprogram(name: "Common_LoadBoot", scope: !20, file: !20, line: 15, type: !21, scopeLine: 15, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !23, keyInstructions: true)
!20 = !DIFile(filename: "src/sys/common.c", directory: "/src")
!21 = !DISubroutineType(types: !22)
!22 = !{null}
!23 = !{!24}
!24 = !DILocalVariable(name: "res", scope: !19, file: !20, line: 16, type: !25)
!25 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !26, size: 32)
!26 = !DIDerivedType(tag: DW_TAG_typedef, name: "CommonRes", file: !27, line: 20, baseType: !28)
!27 = !DIFile(filename: "include/sys/common.h", directory: "/src")
!28 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "CommonRes", file: !27, line: 14, size: 896, elements: !29)
!29 = !{!30, !31, !35, !36, !38}
!30 = !DIDerivedType(tag: DW_TAG_member, name: "boot", scope: !28, file: !27, line: 15, baseType: !6, size: 32)
!31 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !28, file: !27, line: 16, baseType: !32, size: 96, offset: 32)
!32 = !DICompositeType(tag: DW_TAG_array_type, baseType: !6, size: 96, elements: !33)
!33 = !{!34}
!34 = !DISubrange(count: 3)
!35 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !28, file: !27, line: 17, baseType: !7, size: 32, offset: 128)
!36 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !28, file: !27, line: 18, baseType: !37, size: 96, offset: 160)
!37 = !DICompositeType(tag: DW_TAG_array_type, baseType: !7, size: 96, elements: !33)
!38 = !DIDerivedType(tag: DW_TAG_member, name: "unk20", scope: !28, file: !27, line: 19, baseType: !39, size: 640, offset: 256)
!39 = !DICompositeType(tag: DW_TAG_array_type, baseType: !40, size: 640, elements: !42)
!40 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !8, line: 14, baseType: !41)
!41 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!42 = !{!43}
!43 = !DISubrange(count: 80)
!44 = !DILocation(line: 16, column: 38, scope: !19, atomGroup: 1, atomRank: 2)
!45 = !DILocation(line: 0, scope: !19)
!46 = !DILocation(line: 18, column: 12, scope: !19)
!47 = !DILocation(line: 18, column: 5, scope: !19)
!48 = !DILocation(line: 19, column: 17, scope: !19, atomGroup: 2, atomRank: 3)
!49 = !DILocation(line: 19, column: 17, scope: !19, atomGroup: 2, atomRank: 2)
!50 = !DILocation(line: 19, column: 15, scope: !19, atomGroup: 2, atomRank: 1)
!51 = !DILocation(line: 20, column: 20, scope: !19, atomGroup: 3, atomRank: 2)
!52 = !DILocation(line: 20, column: 10, scope: !19)
!53 = !DILocation(line: 20, column: 18, scope: !19, atomGroup: 3, atomRank: 1)
!54 = !DILocation(line: 21, column: 20, scope: !19, atomGroup: 4, atomRank: 3)
!55 = !DILocation(line: 21, column: 20, scope: !19, atomGroup: 4, atomRank: 2)
!56 = !DILocation(line: 21, column: 10, scope: !19)
!57 = !DILocation(line: 21, column: 18, scope: !19, atomGroup: 4, atomRank: 1)
!58 = !DILocation(line: 22, column: 20, scope: !19, atomGroup: 5, atomRank: 2)
!59 = !DILocation(line: 22, column: 5, scope: !19)
!60 = !DILocation(line: 22, column: 18, scope: !19, atomGroup: 5, atomRank: 1)
!61 = !DILocation(line: 23, column: 20, scope: !19, atomGroup: 6, atomRank: 3)
!62 = !DILocation(line: 23, column: 20, scope: !19, atomGroup: 6, atomRank: 2)
!63 = !DILocation(line: 23, column: 5, scope: !19)
!64 = !DILocation(line: 23, column: 18, scope: !19, atomGroup: 6, atomRank: 1)
!65 = !DILocation(line: 24, column: 20, scope: !19, atomGroup: 7, atomRank: 2)
!66 = !DILocation(line: 24, column: 5, scope: !19)
!67 = !DILocation(line: 24, column: 18, scope: !19, atomGroup: 7, atomRank: 1)
!68 = !DILocation(line: 25, column: 20, scope: !19, atomGroup: 8, atomRank: 3)
!69 = !DILocation(line: 25, column: 20, scope: !19, atomGroup: 8, atomRank: 2)
!70 = !DILocation(line: 25, column: 5, scope: !19)
!71 = !DILocation(line: 25, column: 18, scope: !19, atomGroup: 8, atomRank: 1)
!72 = !DILocation(line: 26, column: 1, scope: !19, atomGroup: 9, atomRank: 1)
!73 = !DISubprogram(name: "memset", scope: !20, file: !20, line: 7, type: !74, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!74 = !DISubroutineType(types: !75)
!75 = !{!10, !10, !7, !76}
!76 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !8, line: 18, baseType: !77)
!77 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!78 = !DISubprogram(name: "File_LoadSync", scope: !79, file: !79, line: 113, type: !80, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!79 = !DIFile(filename: "include/sys/file.h", directory: "/src")
!80 = !DISubroutineType(types: !81)
!81 = !{!10, !7, !10, !7}
!82 = !DISubprogram(name: "File_GetSize", scope: !79, file: !79, line: 114, type: !83, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!83 = !DISubroutineType(types: !84)
!84 = !{!7, !7}
!85 = !DISubprogram(name: "Heap_Alloc", scope: !86, file: !86, line: 23, type: !87, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!86 = !DIFile(filename: "include/sys/heap.h", directory: "/src")
!87 = !DISubroutineType(types: !88)
!88 = !{!10, !7, !76, !7, !7}
!89 = distinct !DISubprogram(name: "Common_Reload", scope: !20, file: !20, line: 29, type: !21, scopeLine: 29, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !90, keyInstructions: true)
!90 = !{!91, !92}
!91 = !DILocalVariable(name: "res", scope: !89, file: !20, line: 30, type: !25)
!92 = !DILocalVariable(name: "bank", scope: !89, file: !20, line: 31, type: !6)
!93 = !DILocation(line: 30, column: 38, scope: !89, atomGroup: 1, atomRank: 2)
!94 = !DILocation(line: 0, scope: !89)
!95 = !DILocation(line: 33, column: 5, scope: !89)
!96 = !DILocation(line: 34, column: 202, scope: !89)
!97 = !DILocation(line: 34, column: 197, scope: !89)
!98 = !DILocation(line: 34, column: 216, scope: !89)
!99 = !DILocation(line: 34, column: 211, scope: !89)
!100 = !DILocation(line: 34, column: 20, scope: !89, atomGroup: 2, atomRank: 2)
!101 = !DILocation(line: 34, column: 18, scope: !89, atomGroup: 2, atomRank: 1)
!102 = !DILocation(line: 35, column: 197, scope: !89)
!103 = !DILocation(line: 35, column: 211, scope: !89)
!104 = !DILocation(line: 35, column: 20, scope: !89, atomGroup: 3, atomRank: 2)
!105 = !DILocation(line: 35, column: 18, scope: !89, atomGroup: 3, atomRank: 1)
!106 = !DILocation(line: 36, column: 197, scope: !89)
!107 = !DILocation(line: 36, column: 211, scope: !89)
!108 = !DILocation(line: 36, column: 20, scope: !89, atomGroup: 4, atomRank: 2)
!109 = !DILocation(line: 36, column: 18, scope: !89, atomGroup: 4, atomRank: 1)
!110 = !DILocation(line: 37, column: 12, scope: !89, atomGroup: 5, atomRank: 2)
!111 = !DILocation(line: 38, column: 5, scope: !89)
!112 = !DILocation(line: 38, column: 13, scope: !89)
!113 = !DILocation(line: 38, column: 12, scope: !89)
!114 = !DILocation(line: 38, column: 5, scope: !89, atomGroup: 7, atomRank: 1)
!115 = !DILocation(line: 40, column: 5, scope: !89)
!116 = !DILocation(line: 41, column: 21, scope: !89)
!117 = !DILocation(line: 41, column: 5, scope: !89)
!118 = !DILocation(line: 42, column: 5, scope: !89)
!119 = !DILocation(line: 43, column: 1, scope: !89, atomGroup: 8, atomRank: 1)
!120 = !DISubprogram(name: "File_CancelRequests", scope: !79, file: !79, line: 103, type: !21, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!121 = !DISubprogram(name: "File_UpdateRequests", scope: !79, file: !79, line: 108, type: !122, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!122 = !DISubroutineType(types: !123)
!123 = !{!7}
!124 = !DISubprogram(name: "Snd_LoadBank", scope: !20, file: !20, line: 9, type: !125, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!125 = !DISubroutineType(types: !126)
!126 = !{null, !7, !10, !7}
!127 = !DISubprogram(name: "Heap_Free", scope: !86, file: !86, line: 24, type: !128, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!128 = !DISubroutineType(types: !129)
!129 = !{null, !10}
!130 = distinct !DISubprogram(name: "Common_Init", scope: !20, file: !20, line: 46, type: !21, scopeLine: 46, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!131 = !DILocation(line: 47, column: 18, scope: !130, atomGroup: 1, atomRank: 3)
!132 = !DILocation(line: 47, column: 18, scope: !130, atomGroup: 1, atomRank: 2)
!133 = !DILocation(line: 47, column: 16, scope: !130, atomGroup: 1, atomRank: 1)
!134 = !DILocation(line: 48, column: 5, scope: !130)
!135 = !DILocation(line: 49, column: 1, scope: !130, atomGroup: 2, atomRank: 1)
