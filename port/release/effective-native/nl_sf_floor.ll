; ModuleID = '/src/port/third_party/newlib_libm/sf_floor.c'
source_filename = "/src/port/third_party/newlib_libm/sf_floor.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local float @Port_floorf(float noundef %0) local_unnamed_addr #0 !dbg !16 {
    #dbg_value(float %0, !20, !DIExpression(), !40)
    #dbg_value(float %0, !30, !DIExpression(), !41)
  %2 = bitcast float %0 to i32, !dbg !42
    #dbg_value(i32 %2, !21, !DIExpression(), !40)
  %3 = and i32 %2, 2147483647, !dbg !43
    #dbg_value(i32 %3, !29, !DIExpression(), !40)
  %4 = lshr i32 %3, 23, !dbg !44
  %5 = add nsw i32 %4, -127, !dbg !45
    #dbg_value(i32 %5, !25, !DIExpression(), !40)
  %6 = icmp samesign ult i32 %3, 1258291200, !dbg !46
  br i1 %6, label %7, label %32, !dbg !48

7:                                                ; preds = %1
  %8 = icmp samesign ult i32 %3, 1065353216, !dbg !49
  br i1 %8, label %9, label %17, !dbg !52

9:                                                ; preds = %7
  %10 = fadd float %0, 0x46293E5920000000, !dbg !53
  %11 = fcmp ogt float %10, 0.000000e+00, !dbg !56
  br i1 %11, label %12, label %36, !dbg !57

12:                                               ; preds = %9
  %13 = icmp sgt i32 %2, -1, !dbg !58
  br i1 %13, label %36, label %14, !dbg !61

14:                                               ; preds = %12
  %15 = icmp eq i32 %3, 0, !dbg !62
  %16 = select i1 %15, float %0, float -1.000000e+00, !dbg !64
  br label %36, !dbg !64

17:                                               ; preds = %7
  %18 = lshr i32 8388607, %5, !dbg !65
    #dbg_value(i32 %18, !26, !DIExpression(), !40)
  %19 = and i32 %18, %2, !dbg !67
  %20 = icmp ne i32 %19, 0, !dbg !69
  %21 = fadd float %0, 0x46293E5920000000
  %22 = fcmp ogt float %21, 0.000000e+00
  %23 = and i1 %22, %20, !dbg !70
  br i1 %23, label %24, label %36, !dbg !70

24:                                               ; preds = %17
  %25 = icmp slt i32 %2, 0, !dbg !71
  %26 = lshr i32 8388608, %5, !dbg !75
  %27 = select i1 %25, i32 %26, i32 0, !dbg !75
  %28 = add nsw i32 %27, %2, !dbg !75
    #dbg_value(i32 %28, !21, !DIExpression(), !40)
  %29 = ashr i32 -8388608, %5, !dbg !76
  %30 = and i32 %28, %29, !dbg !77
    #dbg_value(i32 %30, !21, !DIExpression(), !40)
  %31 = bitcast i32 %30 to float, !dbg !78
  br label %36, !dbg !79

32:                                               ; preds = %1
  %33 = icmp samesign ult i32 %3, 2139095040, !dbg !80
  %34 = fadd float %0, %0
  %35 = select i1 %33, float %0, float %34, !dbg !83
  br label %36, !dbg !83

36:                                               ; preds = %32, %14, %9, %24, %12, %17
  %37 = phi float [ %35, %32 ], [ %0, %9 ], [ %0, %17 ], [ %31, %24 ], [ %16, %14 ], [ 0.000000e+00, %12 ], !dbg !40
  ret float %37, !dbg !84
}

attributes #0 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!8, !9, !10, !11, !12, !13, !14}
!llvm.ident = !{!15}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, globals: !2, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/port/third_party/newlib_libm/sf_floor.c", directory: "/src")
!2 = !{!3}
!3 = !DIGlobalVariableExpression(var: !4, expr: !DIExpression(DW_OP_constu, 1900671689, DW_OP_stack_value))
!4 = distinct !DIGlobalVariable(name: "huge", scope: !0, file: !5, line: 28, type: !6, isLocal: true, isDefinition: true)
!5 = !DIFile(filename: "port/third_party/newlib_libm/sf_floor.c", directory: "/src")
!6 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !7)
!7 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 2}
!11 = !{i32 8, !"PIC Level", i32 2}
!12 = !{i32 7, !"uwtable", i32 2}
!13 = !{i32 1, !"MaxTLSAlign", i32 65536}
!14 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!15 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!16 = distinct !DISubprogram(name: "Port_floorf", scope: !5, file: !5, line: 34, type: !17, scopeLine: 39, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !19, keyInstructions: true)
!17 = !DISubroutineType(types: !18)
!18 = !{!7, !7}
!19 = !{!20, !21, !25, !26, !29, !30, !38}
!20 = !DILocalVariable(name: "x", arg: 1, scope: !16, file: !5, line: 34, type: !7)
!21 = !DILocalVariable(name: "i0", scope: !16, file: !5, line: 40, type: !22)
!22 = !DIDerivedType(tag: DW_TAG_typedef, name: "int32_t", file: !23, line: 39, baseType: !24)
!23 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/stdint.h", directory: "")
!24 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!25 = !DILocalVariable(name: "j0", scope: !16, file: !5, line: 40, type: !22)
!26 = !DILocalVariable(name: "i", scope: !16, file: !5, line: 41, type: !27)
!27 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint32_t", file: !23, line: 40, baseType: !28)
!28 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!29 = !DILocalVariable(name: "ix", scope: !16, file: !5, line: 41, type: !27)
!30 = !DILocalVariable(name: "gf_u", scope: !31, file: !5, line: 42, type: !32)
!31 = distinct !DILexicalBlock(scope: !16, file: !5, line: 42, column: 5)
!32 = !DIDerivedType(tag: DW_TAG_typedef, name: "ieee_float_shape_type", file: !33, line: 345, baseType: !34)
!33 = !DIFile(filename: "port/third_party/newlib_libm/fdlibm.h", directory: "/src")
!34 = distinct !DICompositeType(tag: DW_TAG_union_type, file: !33, line: 341, size: 32, elements: !35)
!35 = !{!36, !37}
!36 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !34, file: !33, line: 343, baseType: !7, size: 32)
!37 = !DIDerivedType(tag: DW_TAG_member, name: "word", scope: !34, file: !33, line: 344, baseType: !27, size: 32)
!38 = !DILocalVariable(name: "sf_u", scope: !39, file: !5, line: 64, type: !32)
!39 = distinct !DILexicalBlock(scope: !16, file: !5, line: 64, column: 5)
!40 = !DILocation(line: 0, scope: !16)
!41 = !DILocation(line: 0, scope: !31)
!42 = !DILocation(line: 42, column: 65, scope: !31, atomGroup: 2, atomRank: 2)
!43 = !DILocation(line: 43, column: 10, scope: !16, atomGroup: 3, atomRank: 2)
!44 = !DILocation(line: 44, column: 10, scope: !16)
!45 = !DILocation(line: 44, column: 15, scope: !16, atomGroup: 4, atomRank: 2)
!46 = !DILocation(line: 45, column: 7, scope: !47, atomGroup: 5, atomRank: 2)
!47 = distinct !DILexicalBlock(scope: !16, file: !5, line: 45, column: 5)
!48 = !DILocation(line: 45, column: 7, scope: !47, atomGroup: 5, atomRank: 1)
!49 = !DILocation(line: 46, column: 11, scope: !50, atomGroup: 6, atomRank: 2)
!50 = distinct !DILexicalBlock(scope: !51, file: !5, line: 46, column: 9)
!51 = distinct !DILexicalBlock(scope: !47, file: !5, line: 45, column: 12)
!52 = !DILocation(line: 46, column: 11, scope: !50, atomGroup: 6, atomRank: 1)
!53 = !DILocation(line: 47, column: 10, scope: !54)
!54 = distinct !DILexicalBlock(scope: !55, file: !5, line: 47, column: 6)
!55 = distinct !DILexicalBlock(scope: !50, file: !5, line: 46, column: 15)
!56 = !DILocation(line: 47, column: 12, scope: !54, atomGroup: 7, atomRank: 2)
!57 = !DILocation(line: 47, column: 12, scope: !54, atomGroup: 7, atomRank: 1)
!58 = !DILocation(line: 48, column: 12, scope: !59, atomGroup: 8, atomRank: 2)
!59 = distinct !DILexicalBlock(scope: !60, file: !5, line: 48, column: 10)
!60 = distinct !DILexicalBlock(scope: !54, file: !5, line: 47, column: 21)
!61 = !DILocation(line: 48, column: 12, scope: !59, atomGroup: 8, atomRank: 1)
!62 = !DILocation(line: 49, column: 21, scope: !63, atomGroup: 10, atomRank: 2)
!63 = distinct !DILexicalBlock(scope: !59, file: !5, line: 49, column: 15)
!64 = !DILocation(line: 49, column: 15, scope: !63, atomGroup: 10, atomRank: 1)
!65 = !DILocation(line: 53, column: 19, scope: !66, atomGroup: 12, atomRank: 2)
!66 = distinct !DILexicalBlock(scope: !50, file: !5, line: 52, column: 13)
!67 = !DILocation(line: 54, column: 9, scope: !68)
!68 = distinct !DILexicalBlock(scope: !66, file: !5, line: 54, column: 6)
!69 = !DILocation(line: 54, column: 12, scope: !68, atomGroup: 13, atomRank: 2)
!70 = !DILocation(line: 54, column: 12, scope: !68, atomGroup: 13, atomRank: 1)
!71 = !DILocation(line: 56, column: 12, scope: !72, atomGroup: 16, atomRank: 2)
!72 = distinct !DILexicalBlock(scope: !73, file: !5, line: 56, column: 10)
!73 = distinct !DILexicalBlock(scope: !74, file: !5, line: 55, column: 21)
!74 = distinct !DILexicalBlock(scope: !66, file: !5, line: 55, column: 6)
!75 = !DILocation(line: 56, column: 12, scope: !72, atomGroup: 16, atomRank: 1)
!76 = !DILocation(line: 57, column: 14, scope: !73)
!77 = !DILocation(line: 57, column: 10, scope: !73, atomGroup: 18, atomRank: 2)
!78 = !DILocation(line: 64, column: 45, scope: !39, atomGroup: 22, atomRank: 1)
!79 = !DILocation(line: 58, column: 3, scope: !73)
!80 = !DILocation(line: 61, column: 15, scope: !81, atomGroup: 19, atomRank: 2)
!81 = distinct !DILexicalBlock(scope: !82, file: !5, line: 61, column: 9)
!82 = distinct !DILexicalBlock(scope: !47, file: !5, line: 60, column: 9)
!83 = !DILocation(line: 61, column: 9, scope: !81, atomGroup: 19, atomRank: 1)
!84 = !DILocation(line: 66, column: 1, scope: !16, atomGroup: 25, atomRank: 1)
