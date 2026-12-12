; ModuleID = '/src/port/third_party/newlib_libm/wrappers.c'
source_filename = "/src/port/third_party/newlib_libm/wrappers.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @Port_acosf(float noundef %0) local_unnamed_addr #0 !dbg !10 {
    #dbg_value(float %0, !16, !DIExpression(), !17)
  %2 = tail call float @__ieee754_acosf(float noundef %0) #2, !dbg !18
  ret float %2, !dbg !19
}

; Function Attrs: noimplicitfloat
declare !dbg !20 dso_local float @__ieee754_acosf(float noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @Port_asinf(float noundef %0) local_unnamed_addr #0 !dbg !22 {
    #dbg_value(float %0, !24, !DIExpression(), !25)
  %2 = tail call float @__ieee754_asinf(float noundef %0) #2, !dbg !26
  ret float %2, !dbg !27
}

; Function Attrs: noimplicitfloat
declare !dbg !28 dso_local float @__ieee754_asinf(float noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @Port_atan2f(float noundef %0, float noundef %1) local_unnamed_addr #0 !dbg !29 {
    #dbg_value(float %0, !33, !DIExpression(), !35)
    #dbg_value(float %1, !34, !DIExpression(), !35)
  %3 = tail call float @__ieee754_atan2f(float noundef %0, float noundef %1) #2, !dbg !36
  ret float %3, !dbg !37
}

; Function Attrs: noimplicitfloat
declare !dbg !38 dso_local float @__ieee754_atan2f(float noundef, float noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @Port_powf(float noundef %0, float noundef %1) local_unnamed_addr #0 !dbg !39 {
    #dbg_value(float %0, !41, !DIExpression(), !43)
    #dbg_value(float %1, !42, !DIExpression(), !43)
  %3 = tail call float @__ieee754_powf(float noundef %0, float noundef %1) #2, !dbg !44
  ret float %3, !dbg !45
}

; Function Attrs: noimplicitfloat
declare !dbg !46 dso_local float @__ieee754_powf(float noundef, float noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @Port_sqrtf(float noundef %0) local_unnamed_addr #0 !dbg !47 {
    #dbg_value(float %0, !49, !DIExpression(), !50)
  %2 = tail call float @__ieee754_sqrtf(float noundef %0) #2, !dbg !51
  ret float %2, !dbg !52
}

; Function Attrs: noimplicitfloat
declare !dbg !53 dso_local float @__ieee754_sqrtf(float noundef) local_unnamed_addr #1

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { nobuiltin noimplicitfloat nounwind "no-builtins" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6, !7, !8}
!llvm.ident = !{!9}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/port/third_party/newlib_libm/wrappers.c", directory: "/src")
!2 = !{i32 7, !"Dwarf Version", i32 4}
!3 = !{i32 2, !"Debug Info Version", i32 3}
!4 = !{i32 1, !"wchar_size", i32 2}
!5 = !{i32 8, !"PIC Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{i32 1, !"MaxTLSAlign", i32 65536}
!8 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!9 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!10 = distinct !DISubprogram(name: "Port_acosf", scope: !11, file: !11, line: 4, type: !12, scopeLine: 4, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !15, keyInstructions: true)
!11 = !DIFile(filename: "port/third_party/newlib_libm/wrappers.c", directory: "/src")
!12 = !DISubroutineType(types: !13)
!13 = !{!14, !14}
!14 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!15 = !{!16}
!16 = !DILocalVariable(name: "x", arg: 1, scope: !10, file: !11, line: 4, type: !14)
!17 = !DILocation(line: 0, scope: !10)
!18 = !DILocation(line: 4, column: 36, scope: !10, atomGroup: 1, atomRank: 2)
!19 = !DILocation(line: 4, column: 29, scope: !10, atomGroup: 1, atomRank: 1)
!20 = !DISubprogram(name: "__ieee754_acosf", scope: !21, file: !21, line: 197, type: !12, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!21 = !DIFile(filename: "port/third_party/newlib_libm/fdlibm.h", directory: "/src")
!22 = distinct !DISubprogram(name: "Port_asinf", scope: !11, file: !11, line: 5, type: !12, scopeLine: 5, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !23, keyInstructions: true)
!23 = !{!24}
!24 = !DILocalVariable(name: "x", arg: 1, scope: !22, file: !11, line: 5, type: !14)
!25 = !DILocation(line: 0, scope: !22)
!26 = !DILocation(line: 5, column: 36, scope: !22, atomGroup: 1, atomRank: 2)
!27 = !DILocation(line: 5, column: 29, scope: !22, atomGroup: 1, atomRank: 1)
!28 = !DISubprogram(name: "__ieee754_asinf", scope: !21, file: !21, line: 201, type: !12, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!29 = distinct !DISubprogram(name: "Port_atan2f", scope: !11, file: !11, line: 6, type: !30, scopeLine: 6, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !32, keyInstructions: true)
!30 = !DISubroutineType(types: !31)
!31 = !{!14, !14, !14}
!32 = !{!33, !34}
!33 = !DILocalVariable(name: "y", arg: 1, scope: !29, file: !11, line: 6, type: !14)
!34 = !DILocalVariable(name: "x", arg: 2, scope: !29, file: !11, line: 6, type: !14)
!35 = !DILocation(line: 0, scope: !29)
!36 = !DILocation(line: 6, column: 46, scope: !29, atomGroup: 1, atomRank: 2)
!37 = !DILocation(line: 6, column: 39, scope: !29, atomGroup: 1, atomRank: 1)
!38 = !DISubprogram(name: "__ieee754_atan2f", scope: !21, file: !21, line: 202, type: !30, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!39 = distinct !DISubprogram(name: "Port_powf", scope: !11, file: !11, line: 7, type: !30, scopeLine: 7, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !40, keyInstructions: true)
!40 = !{!41, !42}
!41 = !DILocalVariable(name: "x", arg: 1, scope: !39, file: !11, line: 7, type: !14)
!42 = !DILocalVariable(name: "y", arg: 2, scope: !39, file: !11, line: 7, type: !14)
!43 = !DILocation(line: 0, scope: !39)
!44 = !DILocation(line: 7, column: 44, scope: !39, atomGroup: 1, atomRank: 2)
!45 = !DILocation(line: 7, column: 37, scope: !39, atomGroup: 1, atomRank: 1)
!46 = !DISubprogram(name: "__ieee754_powf", scope: !21, file: !21, line: 206, type: !30, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!47 = distinct !DISubprogram(name: "Port_sqrtf", scope: !11, file: !11, line: 8, type: !12, scopeLine: 8, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !48, keyInstructions: true)
!48 = !{!49}
!49 = !DILocalVariable(name: "x", arg: 1, scope: !47, file: !11, line: 8, type: !14)
!50 = !DILocation(line: 0, scope: !47)
!51 = !DILocation(line: 8, column: 36, scope: !47, atomGroup: 1, atomRank: 2)
!52 = !DILocation(line: 8, column: 29, scope: !47, atomGroup: 1, atomRank: 1)
!53 = !DISubprogram(name: "__ieee754_sqrtf", scope: !21, file: !21, line: 196, type: !12, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
