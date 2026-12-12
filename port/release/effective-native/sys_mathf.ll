; ModuleID = '/src/src/sys/mathf.c'
source_filename = "/src/src/sys/mathf.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @Mathf_Sin(float noundef %0) local_unnamed_addr #0 !dbg !10 {
    #dbg_value(float %0, !18, !DIExpression(), !19)
  %2 = tail call float @Mathf_WrapAngle(float noundef %0, float noundef 0x400921FB40000000) #2, !dbg !20
  %3 = tail call float @Port_sinf(float noundef %2) #2, !dbg !21
  ret float %3, !dbg !22
}

; Function Attrs: noimplicitfloat
declare !dbg !23 dso_local float @Port_sinf(float noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !26 dso_local float @Mathf_WrapAngle(float noundef, float noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @Mathf_Cos(float noundef %0) local_unnamed_addr #0 !dbg !30 {
    #dbg_value(float %0, !32, !DIExpression(), !33)
  %2 = fadd float %0, 0x3FF921FB40000000, !dbg !34
    #dbg_value(float %2, !18, !DIExpression(), !35)
  %3 = tail call float @Mathf_WrapAngle(float noundef %2, float noundef 0x400921FB40000000) #2, !dbg !37
  %4 = tail call float @Port_sinf(float noundef %3) #2, !dbg !38
  ret float %4, !dbg !39
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @Mathf_CosFast(float noundef %0) local_unnamed_addr #0 !dbg !40 {
    #dbg_value(float %0, !42, !DIExpression(), !43)
  %2 = fadd float %0, 0x3FF921FB40000000, !dbg !44
  %3 = tail call float @Mathf_SinFast(float noundef %2) #2, !dbg !45
  ret float %3, !dbg !46
}

; Function Attrs: noimplicitfloat
declare !dbg !47 dso_local float @Mathf_SinFast(float noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @Mathf_Tan(float noundef %0) local_unnamed_addr #0 !dbg !48 {
    #dbg_value(float %0, !50, !DIExpression(), !51)
  %2 = fcmp olt float %0, 0xC00921FB40000000, !dbg !52
  br i1 %2, label %6, label %3, !dbg !53

3:                                                ; preds = %6, %1
  %4 = phi float [ %0, %1 ], [ %8, %6 ]
    #dbg_value(float %4, !50, !DIExpression(), !51)
  %5 = fcmp ogt float %4, 0x400921FB40000000, !dbg !54
  br i1 %5, label %10, label %14, !dbg !55

6:                                                ; preds = %1, %6
  %7 = phi float [ %8, %6 ], [ %0, %1 ]
    #dbg_value(float %7, !50, !DIExpression(), !51)
  %8 = fadd float %7, 0x401921FB40000000, !dbg !56
    #dbg_value(float %8, !50, !DIExpression(), !51)
  %9 = fcmp olt float %8, 0xC00921FB40000000, !dbg !58
  br i1 %9, label %6, label %3, !dbg !59, !llvm.loop !60

10:                                               ; preds = %3, %10
  %11 = phi float [ %12, %10 ], [ %4, %3 ]
    #dbg_value(float %11, !50, !DIExpression(), !51)
  %12 = fadd float %11, 0xC01921FB40000000, !dbg !63
    #dbg_value(float %12, !50, !DIExpression(), !51)
  %13 = fcmp ogt float %12, 0x400921FB40000000, !dbg !65
  br i1 %13, label %10, label %14, !dbg !66, !llvm.loop !67

14:                                               ; preds = %10, %3
  %15 = phi float [ %4, %3 ], [ %12, %10 ]
  %16 = tail call float @Port_tanf(float noundef %15) #2, !dbg !70
  ret float %16, !dbg !71
}

; Function Attrs: noimplicitfloat
declare !dbg !72 dso_local float @Port_tanf(float noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Mathf_SinCos(ptr noundef writeonly captures(none) initializes((0, 8)) %0, float noundef %1) local_unnamed_addr #0 !dbg !73 {
    #dbg_value(ptr %0, !78, !DIExpression(), !80)
    #dbg_value(float %1, !79, !DIExpression(), !80)
    #dbg_value(float %1, !18, !DIExpression(), !81)
  %3 = tail call float @Mathf_WrapAngle(float noundef %1, float noundef 0x400921FB40000000) #2, !dbg !83
  %4 = tail call float @Port_sinf(float noundef %3) #2, !dbg !84
  store float %4, ptr %0, align 4, !dbg !85
    #dbg_value(float %1, !32, !DIExpression(), !86)
  %5 = fadd float %1, 0x3FF921FB40000000, !dbg !88
    #dbg_value(float %5, !18, !DIExpression(), !89)
  %6 = tail call float @Mathf_WrapAngle(float noundef %5, float noundef 0x400921FB40000000) #2, !dbg !91
  %7 = tail call float @Port_sinf(float noundef %6) #2, !dbg !92
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !93
  store float %7, ptr %8, align 4, !dbg !94
  ret void, !dbg !95
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @Mathf_Asin(float noundef %0) local_unnamed_addr #0 !dbg !96 {
    #dbg_value(float %0, !98, !DIExpression(), !99)
  %2 = fcmp olt float %0, -1.000000e+00, !dbg !100
  %3 = fcmp ogt float %0, 1.000000e+00, !dbg !101
  %4 = select i1 %3, float 1.000000e+00, float %0, !dbg !101
  %5 = select i1 %2, float -1.000000e+00, float %4, !dbg !101
  %6 = tail call float @Port_asinf(float noundef %5) #2, !dbg !102
  ret float %6, !dbg !103
}

; Function Attrs: noimplicitfloat
declare !dbg !104 dso_local float @Port_asinf(float noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @Mathf_Acos(float noundef %0) local_unnamed_addr #0 !dbg !105 {
    #dbg_value(float %0, !107, !DIExpression(), !108)
  %2 = fcmp olt float %0, -1.000000e+00, !dbg !109
  %3 = fcmp ogt float %0, 1.000000e+00, !dbg !110
  %4 = select i1 %3, float 1.000000e+00, float %0, !dbg !110
  %5 = select i1 %2, float -1.000000e+00, float %4, !dbg !110
  %6 = tail call float @Port_acosf(float noundef %5) #2, !dbg !111
  ret float %6, !dbg !112
}

; Function Attrs: noimplicitfloat
declare !dbg !113 dso_local float @Port_acosf(float noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @Mathf_Atan(float noundef %0) local_unnamed_addr #0 !dbg !114 {
    #dbg_value(float %0, !116, !DIExpression(), !117)
  %2 = tail call float @Port_atanf(float noundef %0) #2, !dbg !118
  ret float %2, !dbg !119
}

; Function Attrs: noimplicitfloat
declare !dbg !120 dso_local float @Port_atanf(float noundef) local_unnamed_addr #1

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { nobuiltin noimplicitfloat nounwind "no-builtins" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6, !7, !8}
!llvm.ident = !{!9}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/src/sys/mathf.c", directory: "/src")
!2 = !{i32 7, !"Dwarf Version", i32 4}
!3 = !{i32 2, !"Debug Info Version", i32 3}
!4 = !{i32 1, !"wchar_size", i32 2}
!5 = !{i32 8, !"PIC Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{i32 1, !"MaxTLSAlign", i32 65536}
!8 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!9 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!10 = distinct !DISubprogram(name: "Mathf_Sin", scope: !11, file: !11, line: 67, type: !12, scopeLine: 67, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !17, keyInstructions: true)
!11 = !DIFile(filename: "src/sys/mathf.c", directory: "/src")
!12 = !DISubroutineType(types: !13)
!13 = !{!14, !14}
!14 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !15, line: 21, baseType: !16)
!15 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!16 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!17 = !{!18}
!18 = !DILocalVariable(name: "angle", arg: 1, scope: !10, file: !11, line: 67, type: !14)
!19 = !DILocation(line: 0, scope: !10)
!20 = !DILocation(line: 68, column: 22, scope: !10)
!21 = !DILocation(line: 68, column: 12, scope: !10, atomGroup: 1, atomRank: 2)
!22 = !DILocation(line: 68, column: 5, scope: !10, atomGroup: 1, atomRank: 1)
!23 = !DISubprogram(name: "Port_sinf", scope: !11, file: !11, line: 17, type: !24, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!24 = !DISubroutineType(types: !25)
!25 = !{!16, !14}
!26 = !DISubprogram(name: "Mathf_WrapAngle", scope: !27, file: !27, line: 12, type: !28, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!27 = !DIFile(filename: "include/sys/mathf.h", directory: "/src")
!28 = !DISubroutineType(types: !29)
!29 = !{!14, !14, !14}
!30 = distinct !DISubprogram(name: "Mathf_Cos", scope: !11, file: !11, line: 108, type: !12, scopeLine: 108, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !31, keyInstructions: true)
!31 = !{!32}
!32 = !DILocalVariable(name: "angle", arg: 1, scope: !30, file: !11, line: 108, type: !14)
!33 = !DILocation(line: 0, scope: !30)
!34 = !DILocation(line: 109, column: 28, scope: !30)
!35 = !DILocation(line: 0, scope: !10, inlinedAt: !36)
!36 = distinct !DILocation(line: 109, column: 12, scope: !30)
!37 = !DILocation(line: 68, column: 22, scope: !10, inlinedAt: !36)
!38 = !DILocation(line: 68, column: 12, scope: !10, inlinedAt: !36, atomGroup: 1, atomRank: 2)
!39 = !DILocation(line: 109, column: 5, scope: !30, atomGroup: 1, atomRank: 1)
!40 = distinct !DISubprogram(name: "Mathf_CosFast", scope: !11, file: !11, line: 113, type: !12, scopeLine: 113, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !41, keyInstructions: true)
!41 = !{!42}
!42 = !DILocalVariable(name: "angle", arg: 1, scope: !40, file: !11, line: 113, type: !14)
!43 = !DILocation(line: 0, scope: !40)
!44 = !DILocation(line: 114, column: 32, scope: !40)
!45 = !DILocation(line: 114, column: 12, scope: !40, atomGroup: 1, atomRank: 2)
!46 = !DILocation(line: 114, column: 5, scope: !40, atomGroup: 1, atomRank: 1)
!47 = !DISubprogram(name: "Mathf_SinFast", scope: !27, file: !27, line: 14, type: !12, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!48 = distinct !DISubprogram(name: "Mathf_Tan", scope: !11, file: !11, line: 118, type: !12, scopeLine: 118, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !49, keyInstructions: true)
!49 = !{!50}
!50 = !DILocalVariable(name: "angle", arg: 1, scope: !48, file: !11, line: 118, type: !14)
!51 = !DILocation(line: 0, scope: !48)
!52 = !DILocation(line: 119, column: 18, scope: !48, atomGroup: 8, atomRank: 1)
!53 = !DILocation(line: 119, column: 5, scope: !48, atomGroup: 9, atomRank: 1)
!54 = !DILocation(line: 122, column: 18, scope: !48, atomGroup: 10, atomRank: 1)
!55 = !DILocation(line: 122, column: 5, scope: !48, atomGroup: 11, atomRank: 1)
!56 = !DILocation(line: 120, column: 15, scope: !57, atomGroup: 3, atomRank: 2)
!57 = distinct !DILexicalBlock(scope: !48, file: !11, line: 119, column: 38)
!58 = !DILocation(line: 119, column: 18, scope: !48, atomGroup: 1, atomRank: 1)
!59 = !DILocation(line: 119, column: 5, scope: !48, atomGroup: 2, atomRank: 1)
!60 = distinct !{!60, !61, !62}
!61 = !DILocation(line: 119, column: 5, scope: !48)
!62 = !DILocation(line: 121, column: 5, scope: !48)
!63 = !DILocation(line: 123, column: 15, scope: !64, atomGroup: 6, atomRank: 2)
!64 = distinct !DILexicalBlock(scope: !48, file: !11, line: 122, column: 35)
!65 = !DILocation(line: 122, column: 18, scope: !48, atomGroup: 4, atomRank: 1)
!66 = !DILocation(line: 122, column: 5, scope: !48, atomGroup: 5, atomRank: 1)
!67 = distinct !{!67, !68, !69}
!68 = !DILocation(line: 122, column: 5, scope: !48)
!69 = !DILocation(line: 124, column: 5, scope: !48)
!70 = !DILocation(line: 125, column: 12, scope: !48, atomGroup: 7, atomRank: 2)
!71 = !DILocation(line: 125, column: 5, scope: !48, atomGroup: 7, atomRank: 1)
!72 = !DISubprogram(name: "Port_tanf", scope: !11, file: !11, line: 18, type: !24, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!73 = distinct !DISubprogram(name: "Mathf_SinCos", scope: !11, file: !11, line: 147, type: !74, scopeLine: 147, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !77, keyInstructions: true)
!74 = !DISubroutineType(types: !75)
!75 = !{null, !76, !14}
!76 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !14, size: 64)
!77 = !{!78, !79}
!78 = !DILocalVariable(name: "out", arg: 1, scope: !73, file: !11, line: 147, type: !76)
!79 = !DILocalVariable(name: "angle", arg: 2, scope: !73, file: !11, line: 147, type: !14)
!80 = !DILocation(line: 0, scope: !73)
!81 = !DILocation(line: 0, scope: !10, inlinedAt: !82)
!82 = distinct !DILocation(line: 148, column: 14, scope: !73)
!83 = !DILocation(line: 68, column: 22, scope: !10, inlinedAt: !82)
!84 = !DILocation(line: 68, column: 12, scope: !10, inlinedAt: !82, atomGroup: 1, atomRank: 2)
!85 = !DILocation(line: 148, column: 12, scope: !73, atomGroup: 1, atomRank: 1)
!86 = !DILocation(line: 0, scope: !30, inlinedAt: !87)
!87 = distinct !DILocation(line: 149, column: 14, scope: !73)
!88 = !DILocation(line: 109, column: 28, scope: !30, inlinedAt: !87)
!89 = !DILocation(line: 0, scope: !10, inlinedAt: !90)
!90 = distinct !DILocation(line: 109, column: 12, scope: !30, inlinedAt: !87)
!91 = !DILocation(line: 68, column: 22, scope: !10, inlinedAt: !90)
!92 = !DILocation(line: 68, column: 12, scope: !10, inlinedAt: !90, atomGroup: 1, atomRank: 2)
!93 = !DILocation(line: 149, column: 5, scope: !73)
!94 = !DILocation(line: 149, column: 12, scope: !73, atomGroup: 2, atomRank: 1)
!95 = !DILocation(line: 150, column: 1, scope: !73, atomGroup: 3, atomRank: 1)
!96 = distinct !DISubprogram(name: "Mathf_Asin", scope: !11, file: !11, line: 153, type: !12, scopeLine: 153, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !97, keyInstructions: true)
!97 = !{!98}
!98 = !DILocalVariable(name: "x", arg: 1, scope: !96, file: !11, line: 153, type: !14)
!99 = !DILocation(line: 0, scope: !96)
!100 = !DILocation(line: 154, column: 25, scope: !96, atomGroup: 2, atomRank: 2)
!101 = !DILocation(line: 154, column: 23, scope: !96, atomGroup: 2, atomRank: 1)
!102 = !DILocation(line: 154, column: 12, scope: !96, atomGroup: 1, atomRank: 2)
!103 = !DILocation(line: 154, column: 5, scope: !96, atomGroup: 1, atomRank: 1)
!104 = !DISubprogram(name: "Port_asinf", scope: !11, file: !11, line: 19, type: !24, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!105 = distinct !DISubprogram(name: "Mathf_Acos", scope: !11, file: !11, line: 158, type: !12, scopeLine: 158, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !106, keyInstructions: true)
!106 = !{!107}
!107 = !DILocalVariable(name: "x", arg: 1, scope: !105, file: !11, line: 158, type: !14)
!108 = !DILocation(line: 0, scope: !105)
!109 = !DILocation(line: 159, column: 25, scope: !105, atomGroup: 2, atomRank: 2)
!110 = !DILocation(line: 159, column: 23, scope: !105, atomGroup: 2, atomRank: 1)
!111 = !DILocation(line: 159, column: 12, scope: !105, atomGroup: 1, atomRank: 2)
!112 = !DILocation(line: 159, column: 5, scope: !105, atomGroup: 1, atomRank: 1)
!113 = !DISubprogram(name: "Port_acosf", scope: !11, file: !11, line: 20, type: !24, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!114 = distinct !DISubprogram(name: "Mathf_Atan", scope: !11, file: !11, line: 163, type: !12, scopeLine: 163, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !115, keyInstructions: true)
!115 = !{!116}
!116 = !DILocalVariable(name: "x", arg: 1, scope: !114, file: !11, line: 163, type: !14)
!117 = !DILocation(line: 0, scope: !114)
!118 = !DILocation(line: 164, column: 12, scope: !114, atomGroup: 1, atomRank: 2)
!119 = !DILocation(line: 164, column: 5, scope: !114, atomGroup: 1, atomRank: 1)
!120 = !DISubprogram(name: "Port_atanf", scope: !11, file: !11, line: 21, type: !24, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
