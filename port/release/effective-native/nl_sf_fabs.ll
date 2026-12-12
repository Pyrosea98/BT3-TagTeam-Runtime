; ModuleID = '/src/port/third_party/newlib_libm/sf_fabs.c'
source_filename = "/src/port/third_party/newlib_libm/sf_fabs.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef float @Port_fabsf(float noundef %0) local_unnamed_addr #0 !dbg !10 {
    #dbg_value(float %0, !16, !DIExpression(), !31)
    #dbg_value(float %0, !21, !DIExpression(), !32)
  %2 = bitcast float %0 to i32, !dbg !33
    #dbg_value(i32 %2, !17, !DIExpression(), !31)
  %3 = and i32 %2, 2147483647, !dbg !34
  %4 = bitcast i32 %3 to float, !dbg !35
    #dbg_value(float %4, !29, !DIExpression(), !36)
    #dbg_value(float %4, !16, !DIExpression(), !31)
  ret float %4, !dbg !37
}

attributes #0 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6, !7, !8}
!llvm.ident = !{!9}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/port/third_party/newlib_libm/sf_fabs.c", directory: "/src")
!2 = !{i32 7, !"Dwarf Version", i32 4}
!3 = !{i32 2, !"Debug Info Version", i32 3}
!4 = !{i32 1, !"wchar_size", i32 2}
!5 = !{i32 8, !"PIC Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{i32 1, !"MaxTLSAlign", i32 65536}
!8 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!9 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!10 = distinct !DISubprogram(name: "Port_fabsf", scope: !11, file: !11, line: 23, type: !12, scopeLine: 28, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !15, keyInstructions: true)
!11 = !DIFile(filename: "port/third_party/newlib_libm/sf_fabs.c", directory: "/src")
!12 = !DISubroutineType(types: !13)
!13 = !{!14, !14}
!14 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!15 = !{!16, !17, !21, !29}
!16 = !DILocalVariable(name: "x", arg: 1, scope: !10, file: !11, line: 23, type: !14)
!17 = !DILocalVariable(name: "ix", scope: !10, file: !11, line: 29, type: !18)
!18 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint32_t", file: !19, line: 40, baseType: !20)
!19 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/stdint.h", directory: "")
!20 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!21 = !DILocalVariable(name: "gf_u", scope: !22, file: !11, line: 30, type: !23)
!22 = distinct !DILexicalBlock(scope: !10, file: !11, line: 30, column: 5)
!23 = !DIDerivedType(tag: DW_TAG_typedef, name: "ieee_float_shape_type", file: !24, line: 345, baseType: !25)
!24 = !DIFile(filename: "port/third_party/newlib_libm/fdlibm.h", directory: "/src")
!25 = distinct !DICompositeType(tag: DW_TAG_union_type, file: !24, line: 341, size: 32, elements: !26)
!26 = !{!27, !28}
!27 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !25, file: !24, line: 343, baseType: !14, size: 32)
!28 = !DIDerivedType(tag: DW_TAG_member, name: "word", scope: !25, file: !24, line: 344, baseType: !18, size: 32)
!29 = !DILocalVariable(name: "sf_u", scope: !30, file: !11, line: 31, type: !23)
!30 = distinct !DILexicalBlock(scope: !10, file: !11, line: 31, column: 5)
!31 = !DILocation(line: 0, scope: !10)
!32 = !DILocation(line: 0, scope: !22)
!33 = !DILocation(line: 30, column: 65, scope: !22, atomGroup: 2, atomRank: 2)
!34 = !DILocation(line: 31, column: 50, scope: !30, atomGroup: 3, atomRank: 2)
!35 = !DILocation(line: 31, column: 45, scope: !30, atomGroup: 3, atomRank: 1)
!36 = !DILocation(line: 0, scope: !30)
!37 = !DILocation(line: 32, column: 9, scope: !10, atomGroup: 6, atomRank: 1)
