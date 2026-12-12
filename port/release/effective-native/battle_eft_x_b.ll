; ModuleID = '/src/src/battle/eft_x_b.c'
source_filename = "/src/src/battle/eft_x_b.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.EftLayer3Entry = type { i32, i32 }

@gEftLayer3 = external local_unnamed_addr global i32, align 4
@gEftLayer3Classes = external local_unnamed_addr global [31 x %struct.EftLayer3Entry], align 16

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftLayer3_Init(ptr noundef %0) local_unnamed_addr #0 !dbg !10 {
    #dbg_value(ptr %0, !36, !DIExpression(), !44)
  tail call void @BtlPool_SetCurrent(i32 noundef 1) #3, !dbg !45
    #dbg_value(i64 4, !40, !DIExpression(), !46)
  %2 = tail call i32 @BtlPool_GetCurrent() #3, !dbg !47
    #dbg_value(i32 %2, !43, !DIExpression(), !46)
  %3 = tail call ptr @BtlPool_Alloc(i32 noundef %2, i32 noundef 4) #3, !dbg !48
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !49
  store ptr addrspace(271) %4, ptr @gEftLayer3, align 4, !dbg !50
  store ptr addrspace(271) null, ptr addrspace(271) %4, align 4, !dbg !51
  %5 = tail call ptr @BtlTask_CreateChildList(ptr noundef %0, i32 noundef 31, i32 noundef 0) #3, !dbg !52
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !53
  %7 = load ptr addrspace(271), ptr @gEftLayer3, align 4, !dbg !54
  store ptr addrspace(271) %6, ptr addrspace(271) %7, align 4, !dbg !55
    #dbg_value(i32 0, !37, !DIExpression(), !44)
  br label %8, !dbg !56

8:                                                ; preds = %1, %22
  %9 = phi i64 [ 0, %1 ], [ %23, %22 ]
    #dbg_value(i64 %9, !37, !DIExpression(), !44)
  %10 = getelementptr inbounds nuw %struct.EftLayer3Entry, ptr @gEftLayer3Classes, i64 %9, !dbg !57
  %11 = getelementptr inbounds nuw i8, ptr %10, i64 4, !dbg !61
  %12 = load i32, ptr %11, align 4, !dbg !61
  %13 = and i32 %12, 1, !dbg !62
  %14 = icmp eq i32 %13, 0, !dbg !63
  br i1 %14, label %22, label %15, !dbg !64

15:                                               ; preds = %8
  %16 = load ptr addrspace(271), ptr @gEftLayer3, align 4, !dbg !65
  %17 = load ptr addrspace(271), ptr addrspace(271) %16, align 4, !dbg !67
  %18 = addrspacecast ptr addrspace(271) %17 to ptr, !dbg !65
  %19 = load ptr addrspace(271), ptr %10, align 8, !dbg !68
  %20 = addrspacecast ptr addrspace(271) %19 to ptr, !dbg !69
  %21 = tail call ptr @BtlTaskList_AddTail(ptr noundef %18, ptr noundef %20, ptr noundef null) #3, !dbg !70
  br label %22, !dbg !71

22:                                               ; preds = %8, %15
  %23 = add nuw nsw i64 %9, 1, !dbg !72
    #dbg_value(i64 %23, !37, !DIExpression(), !44)
  %24 = icmp eq i64 %23, 31, !dbg !73
  br i1 %24, label %25, label %8, !dbg !74, !llvm.loop !75

25:                                               ; preds = %22
  ret void, !dbg !78
}

; Function Attrs: noimplicitfloat
declare !dbg !79 dso_local void @BtlPool_SetCurrent(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !82 dso_local i32 @BtlPool_GetCurrent() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !85 dso_local ptr @BtlPool_Alloc(i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !89 dso_local ptr @BtlTask_CreateChildList(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !92 dso_local ptr @BtlTaskList_AddTail(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftLayer3_Term(ptr noundef readnone captures(none) %0) local_unnamed_addr #0 !dbg !95 {
    #dbg_value(ptr %0, !97, !DIExpression(), !106)
  tail call void @BtlPool_SetCurrent(i32 noundef 1) #3, !dbg !107
  %2 = load ptr addrspace(271), ptr @gEftLayer3, align 4, !dbg !108
    #dbg_value(ptr addrspace(271) %2, !98, !DIExpression(), !109)
  %3 = tail call i32 @BtlPool_GetCurrent() #3, !dbg !110
    #dbg_value(i32 %3, !105, !DIExpression(), !109)
  %4 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !111
  tail call void @BtlPool_Free(i32 noundef %3, ptr noundef %4) #3, !dbg !112
  store ptr addrspace(271) null, ptr @gEftLayer3, align 4, !dbg !113
  tail call void @BtlPool_Reset(i32 noundef 1) #3, !dbg !114
  ret void, !dbg !115
}

; Function Attrs: noimplicitfloat
declare !dbg !116 dso_local void @BtlPool_Free(i32 noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !119 dso_local void @BtlPool_Reset(i32 noundef) local_unnamed_addr #1

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftLayer3_Update(ptr noundef readnone captures(none) %0) local_unnamed_addr #2 !dbg !120 {
    #dbg_value(ptr %0, !122, !DIExpression(), !123)
  ret void, !dbg !124
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftLayer3_Reset(ptr noundef readnone captures(none) %0) local_unnamed_addr #2 !dbg !125 {
    #dbg_value(ptr %0, !127, !DIExpression(), !128)
  ret void, !dbg !129
}

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { nobuiltin noimplicitfloat nounwind "no-builtins" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6, !7, !8}
!llvm.ident = !{!9}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/src/battle/eft_x_b.c", directory: "/src")
!2 = !{i32 7, !"Dwarf Version", i32 4}
!3 = !{i32 2, !"Debug Info Version", i32 3}
!4 = !{i32 1, !"wchar_size", i32 2}
!5 = !{i32 8, !"PIC Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{i32 1, !"MaxTLSAlign", i32 65536}
!8 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!9 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!10 = distinct !DISubprogram(name: "EftLayer3_Init", scope: !11, file: !11, line: 33, type: !12, scopeLine: 33, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !35, keyInstructions: true)
!11 = !DIFile(filename: "src/battle/eft_x_b.c", directory: "/src")
!12 = !DISubroutineType(types: !13)
!13 = !{null, !14}
!14 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !15, size: 64)
!15 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftXTask", file: !16, line: 42, baseType: !17)
!16 = !DIFile(filename: "include/battle/eft_x.h", directory: "/src")
!17 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftXTask", file: !16, line: 36, size: 480, elements: !18)
!18 = !{!19, !23, !27, !30, !34}
!19 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !17, file: !16, line: 37, baseType: !20, size: 8)
!20 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !21, line: 14, baseType: !22)
!21 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!22 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!23 = !DIDerivedType(tag: DW_TAG_member, name: "unk1", scope: !17, file: !16, line: 38, baseType: !24, size: 312, offset: 8)
!24 = !DICompositeType(tag: DW_TAG_array_type, baseType: !20, size: 312, elements: !25)
!25 = !{!26}
!26 = !DISubrange(count: 39)
!27 = !DIDerivedType(tag: DW_TAG_member, name: "cls", scope: !17, file: !16, line: 39, baseType: !28, size: 32, offset: 320)
!28 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !29, size: 32)
!29 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!30 = !DIDerivedType(tag: DW_TAG_member, name: "unk2C", scope: !17, file: !16, line: 40, baseType: !31, size: 96, offset: 352)
!31 = !DICompositeType(tag: DW_TAG_array_type, baseType: !20, size: 96, elements: !32)
!32 = !{!33}
!33 = !DISubrange(count: 12)
!34 = !DIDerivedType(tag: DW_TAG_member, name: "work", scope: !17, file: !16, line: 41, baseType: !29, size: 32, offset: 448)
!35 = !{!36, !37, !40, !43}
!36 = !DILocalVariable(name: "task", arg: 1, scope: !10, file: !11, line: 33, type: !14)
!37 = !DILocalVariable(name: "i", scope: !10, file: !11, line: 34, type: !38)
!38 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !21, line: 17, baseType: !39)
!39 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!40 = !DILocalVariable(name: "__r2l1", scope: !41, file: !11, line: 37, type: !42)
!41 = distinct !DILexicalBlock(scope: !10, file: !11, line: 37, column: 19)
!42 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!43 = !DILocalVariable(name: "__r2l2", scope: !41, file: !11, line: 37, type: !38)
!44 = !DILocation(line: 0, scope: !10)
!45 = !DILocation(line: 36, column: 5, scope: !10)
!46 = !DILocation(line: 0, scope: !41)
!47 = !DILocation(line: 37, column: 89, scope: !41, atomGroup: 3, atomRank: 2)
!48 = !DILocation(line: 37, column: 112, scope: !41, atomGroup: 1, atomRank: 2)
!49 = !DILocation(line: 37, column: 18, scope: !10, atomGroup: 1, atomRank: 2)
!50 = !DILocation(line: 37, column: 16, scope: !10, atomGroup: 1, atomRank: 1)
!51 = !DILocation(line: 38, column: 22, scope: !10, atomGroup: 4, atomRank: 1)
!52 = !DILocation(line: 39, column: 24, scope: !10, atomGroup: 5, atomRank: 3)
!53 = !DILocation(line: 39, column: 24, scope: !10, atomGroup: 5, atomRank: 2)
!54 = !DILocation(line: 39, column: 5, scope: !10)
!55 = !DILocation(line: 39, column: 22, scope: !10, atomGroup: 5, atomRank: 1)
!56 = !DILocation(line: 40, column: 5, scope: !10, atomGroup: 14, atomRank: 1)
!57 = !DILocation(line: 41, column: 13, scope: !58)
!58 = distinct !DILexicalBlock(scope: !59, file: !11, line: 41, column: 13)
!59 = distinct !DILexicalBlock(scope: !60, file: !11, line: 40, column: 30)
!60 = distinct !DILexicalBlock(scope: !10, file: !11, line: 40, column: 5)
!61 = !DILocation(line: 41, column: 34, scope: !58)
!62 = !DILocation(line: 41, column: 40, scope: !58)
!63 = !DILocation(line: 41, column: 40, scope: !58, atomGroup: 9, atomRank: 2)
!64 = !DILocation(line: 41, column: 40, scope: !58, atomGroup: 9, atomRank: 1)
!65 = !DILocation(line: 42, column: 33, scope: !66)
!66 = distinct !DILexicalBlock(scope: !58, file: !11, line: 41, column: 45)
!67 = !DILocation(line: 42, column: 45, scope: !66)
!68 = !DILocation(line: 42, column: 72, scope: !66)
!69 = !DILocation(line: 42, column: 51, scope: !66)
!70 = !DILocation(line: 42, column: 13, scope: !66)
!71 = !DILocation(line: 43, column: 9, scope: !66)
!72 = !DILocation(line: 40, column: 26, scope: !60, atomGroup: 10, atomRank: 2)
!73 = !DILocation(line: 40, column: 19, scope: !60, atomGroup: 7, atomRank: 1)
!74 = !DILocation(line: 40, column: 5, scope: !10, atomGroup: 8, atomRank: 1)
!75 = distinct !{!75, !76, !77}
!76 = !DILocation(line: 40, column: 5, scope: !10)
!77 = !DILocation(line: 44, column: 5, scope: !10)
!78 = !DILocation(line: 45, column: 1, scope: !10, atomGroup: 12, atomRank: 1)
!79 = !DISubprogram(name: "BtlPool_SetCurrent", scope: !11, file: !11, line: 24, type: !80, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!80 = !DISubroutineType(types: !81)
!81 = !{null, !38}
!82 = !DISubprogram(name: "BtlPool_GetCurrent", scope: !11, file: !11, line: 25, type: !83, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!83 = !DISubroutineType(types: !84)
!84 = !{!38}
!85 = !DISubprogram(name: "BtlPool_Alloc", scope: !11, file: !11, line: 26, type: !86, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!86 = !DISubroutineType(types: !87)
!87 = !{!88, !38, !38}
!88 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!89 = !DISubprogram(name: "BtlTask_CreateChildList", scope: !11, file: !11, line: 29, type: !90, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!90 = !DISubroutineType(types: !91)
!91 = !{!88, !88, !38, !38}
!92 = !DISubprogram(name: "BtlTaskList_AddTail", scope: !11, file: !11, line: 30, type: !93, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!93 = !DISubroutineType(types: !94)
!94 = !{!88, !88, !88, !88}
!95 = distinct !DISubprogram(name: "EftLayer3_Term", scope: !11, file: !11, line: 48, type: !12, scopeLine: 48, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !96, keyInstructions: true)
!96 = !{!97, !98, !105}
!97 = !DILocalVariable(name: "task", arg: 1, scope: !95, file: !11, line: 48, type: !14)
!98 = !DILocalVariable(name: "__r2l3", scope: !99, file: !11, line: 50, type: !100)
!99 = distinct !DILexicalBlock(scope: !95, file: !11, line: 50, column: 6)
!100 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !101, size: 32)
!101 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftLayer3Work", file: !11, line: 19, baseType: !102)
!102 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftLayer3Work", file: !11, line: 17, size: 32, elements: !103)
!103 = !{!104}
!104 = !DIDerivedType(tag: DW_TAG_member, name: "list", scope: !102, file: !11, line: 18, baseType: !29, size: 32)
!105 = !DILocalVariable(name: "__r2l4", scope: !99, file: !11, line: 50, type: !38)
!106 = !DILocation(line: 0, scope: !95)
!107 = !DILocation(line: 49, column: 5, scope: !95)
!108 = !DILocation(line: 50, column: 30, scope: !99, atomGroup: 1, atomRank: 2)
!109 = !DILocation(line: 0, scope: !99)
!110 = !DILocation(line: 50, column: 65, scope: !99, atomGroup: 2, atomRank: 2)
!111 = !DILocation(line: 50, column: 109, scope: !99)
!112 = !DILocation(line: 50, column: 88, scope: !99)
!113 = !DILocation(line: 51, column: 16, scope: !95, atomGroup: 3, atomRank: 1)
!114 = !DILocation(line: 52, column: 5, scope: !95)
!115 = !DILocation(line: 53, column: 1, scope: !95, atomGroup: 4, atomRank: 1)
!116 = !DISubprogram(name: "BtlPool_Free", scope: !11, file: !11, line: 27, type: !117, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!117 = !DISubroutineType(types: !118)
!118 = !{null, !38, !88}
!119 = !DISubprogram(name: "BtlPool_Reset", scope: !11, file: !11, line: 28, type: !80, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!120 = distinct !DISubprogram(name: "EftLayer3_Update", scope: !11, file: !11, line: 56, type: !12, scopeLine: 56, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !121, keyInstructions: true)
!121 = !{!122}
!122 = !DILocalVariable(name: "task", arg: 1, scope: !120, file: !11, line: 56, type: !14)
!123 = !DILocation(line: 0, scope: !120)
!124 = !DILocation(line: 57, column: 1, scope: !120, atomGroup: 1, atomRank: 1)
!125 = distinct !DISubprogram(name: "EftLayer3_Reset", scope: !11, file: !11, line: 60, type: !12, scopeLine: 60, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !126, keyInstructions: true)
!126 = !{!127}
!127 = !DILocalVariable(name: "task", arg: 1, scope: !125, file: !11, line: 60, type: !14)
!128 = !DILocation(line: 0, scope: !125)
!129 = !DILocation(line: 61, column: 1, scope: !125, atomGroup: 1, atomRank: 1)
