; ModuleID = '/src/port/third_party/newlib_libm/sf_copysign.c'
source_filename = "/src/port/third_party/newlib_libm/sf_copysign.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef float @Port_copysignf(float noundef %0, float noundef %1) local_unnamed_addr #0 !dbg !10 {
    #dbg_value(float %0, !16, !DIExpression(), !35)
    #dbg_value(float %1, !17, !DIExpression(), !35)
    #dbg_value(float %0, !23, !DIExpression(), !36)
  %3 = bitcast float %0 to i32, !dbg !37
    #dbg_value(i32 %3, !18, !DIExpression(), !35)
    #dbg_value(float %1, !22, !DIExpression(), !35)
  %4 = and i32 %3, 2147483647, !dbg !38
  %5 = bitcast i32 %4 to float, !dbg !39
  %6 = tail call float @llvm.copysign.f32(float %5, float %1), !dbg !39
    #dbg_value(float %6, !33, !DIExpression(), !40)
    #dbg_value(float %6, !16, !DIExpression(), !35)
  ret float %6, !dbg !41
}

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.copysign.f32(float, float) #1

attributes #0 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6, !7, !8}
!llvm.ident = !{!9}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/port/third_party/newlib_libm/sf_copysign.c", directory: "/src")
!2 = !{i32 7, !"Dwarf Version", i32 4}
!3 = !{i32 2, !"Debug Info Version", i32 3}
!4 = !{i32 1, !"wchar_size", i32 2}
!5 = !{i32 8, !"PIC Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{i32 1, !"MaxTLSAlign", i32 65536}
!8 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!9 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!10 = distinct !DISubprogram(name: "Port_copysignf", scope: !11, file: !11, line: 25, type: !12, scopeLine: 30, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !15, keyInstructions: true)
!11 = !DIFile(filename: "port/third_party/newlib_libm/sf_copysign.c", directory: "/src")
!12 = !DISubroutineType(types: !13)
!13 = !{!14, !14, !14}
!14 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!15 = !{!16, !17, !18, !22, !23, !31, !33}
!16 = !DILocalVariable(name: "x", arg: 1, scope: !10, file: !11, line: 25, type: !14)
!17 = !DILocalVariable(name: "y", arg: 2, scope: !10, file: !11, line: 25, type: !14)
!18 = !DILocalVariable(name: "ix", scope: !10, file: !11, line: 31, type: !19)
!19 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint32_t", file: !20, line: 40, baseType: !21)
!20 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/stdint.h", directory: "")
!21 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!22 = !DILocalVariable(name: "iy", scope: !10, file: !11, line: 31, type: !19)
!23 = !DILocalVariable(name: "gf_u", scope: !24, file: !11, line: 32, type: !25)
!24 = distinct !DILexicalBlock(scope: !10, file: !11, line: 32, column: 5)
!25 = !DIDerivedType(tag: DW_TAG_typedef, name: "ieee_float_shape_type", file: !26, line: 345, baseType: !27)
!26 = !DIFile(filename: "port/third_party/newlib_libm/fdlibm.h", directory: "/src")
!27 = distinct !DICompositeType(tag: DW_TAG_union_type, file: !26, line: 341, size: 32, elements: !28)
!28 = !{!29, !30}
!29 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !27, file: !26, line: 343, baseType: !14, size: 32)
!30 = !DIDerivedType(tag: DW_TAG_member, name: "word", scope: !27, file: !26, line: 344, baseType: !19, size: 32)
!31 = !DILocalVariable(name: "gf_u", scope: !32, file: !11, line: 33, type: !25)
!32 = distinct !DILexicalBlock(scope: !10, file: !11, line: 33, column: 5)
!33 = !DILocalVariable(name: "sf_u", scope: !34, file: !11, line: 34, type: !25)
!34 = distinct !DILexicalBlock(scope: !10, file: !11, line: 34, column: 5)
!35 = !DILocation(line: 0, scope: !10)
!36 = !DILocation(line: 0, scope: !24)
!37 = !DILocation(line: 32, column: 65, scope: !24, atomGroup: 2, atomRank: 2)
!38 = !DILocation(line: 34, column: 51, scope: !34)
!39 = !DILocation(line: 34, column: 45, scope: !34, atomGroup: 5, atomRank: 1)
!40 = !DILocation(line: 0, scope: !34)
!41 = !DILocation(line: 35, column: 9, scope: !10, atomGroup: 8, atomRank: 1)
