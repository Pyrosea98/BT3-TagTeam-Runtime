; ModuleID = '/src/port/third_party/newlib_libm/sf_scalbn.c'
source_filename = "/src/port/third_party/newlib_libm/sf_scalbn.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @Port_scalbnf(float noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !22 {
    #dbg_value(float %0, !27, !DIExpression(), !54)
    #dbg_value(i32 %1, !28, !DIExpression(), !54)
    #dbg_value(float %0, !36, !DIExpression(), !55)
  %3 = bitcast float %0 to i32, !dbg !56
    #dbg_value(i32 %3, !32, !DIExpression(), !54)
  %4 = and i32 %3, 2147483647, !dbg !57
    #dbg_value(i32 %4, !33, !DIExpression(), !54)
  %5 = lshr i32 %4, 23, !dbg !58
    #dbg_value(i32 %5, !29, !DIExpression(), !54)
  %6 = icmp eq i32 %4, 0, !dbg !59
  br i1 %6, label %60, label %7, !dbg !61

7:                                                ; preds = %2
  %8 = icmp samesign ult i32 %4, 2139095040, !dbg !62
  br i1 %8, label %11, label %9, !dbg !64

9:                                                ; preds = %7
  %10 = fadd float %0, %0, !dbg !65
  br label %60, !dbg !66

11:                                               ; preds = %7
  %12 = icmp samesign ult i32 %4, 8388608, !dbg !67
  br i1 %12, label %13, label %22, !dbg !68

13:                                               ; preds = %11
  %14 = fmul float %0, 0x4180000000000000, !dbg !69
    #dbg_value(float %14, !27, !DIExpression(), !54)
    #dbg_value(float %14, !44, !DIExpression(), !70)
  %15 = bitcast float %14 to i32, !dbg !71
    #dbg_value(i32 %15, !32, !DIExpression(), !54)
  %16 = lshr i32 %15, 23, !dbg !72
  %17 = and i32 %16, 255, !dbg !72
  %18 = add nsw i32 %17, -25, !dbg !73
    #dbg_value(i32 %18, !29, !DIExpression(), !54)
  %19 = icmp slt i32 %1, -50000, !dbg !74
  br i1 %19, label %20, label %22, !dbg !76

20:                                               ; preds = %13
  %21 = fmul float %14, 0x39B4484BE0000000, !dbg !77
  br label %60, !dbg !78

22:                                               ; preds = %13, %11
  %23 = phi i32 [ %15, %13 ], [ %3, %11 ], !dbg !54
  %24 = phi i32 [ %18, %13 ], [ %5, %11 ], !dbg !54
  %25 = phi float [ %14, %13 ], [ %0, %11 ]
    #dbg_value(float %25, !27, !DIExpression(), !54)
    #dbg_value(i32 %24, !29, !DIExpression(), !54)
    #dbg_value(i32 %23, !32, !DIExpression(), !54)
  %26 = add nsw i32 %24, %1, !dbg !79
    #dbg_value(i32 %26, !29, !DIExpression(), !54)
  %27 = icmp sgt i32 %26, 254, !dbg !80
  br i1 %27, label %28, label %33, !dbg !82

28:                                               ; preds = %22
  %29 = fpext float %25 to double, !dbg !83
  %30 = tail call i32 @Port_copysignf(double noundef 0x46293E5920000000, double noundef %29) #2, !dbg !84
  %31 = sitofp i32 %30 to float, !dbg !84
  %32 = fmul float %31, 0x46293E5920000000, !dbg !85
  br label %60, !dbg !86

33:                                               ; preds = %22
  %34 = icmp sgt i32 %26, 0, !dbg !87
  br i1 %34, label %35, label %40, !dbg !88

35:                                               ; preds = %33
  %36 = and i32 %23, -2139095041, !dbg !89
  %37 = shl nuw nsw i32 %26, 23, !dbg !90
  %38 = or disjoint i32 %37, %36, !dbg !91
  %39 = bitcast i32 %38 to float, !dbg !92
    #dbg_value(float %39, !48, !DIExpression(), !93)
    #dbg_value(float %39, !27, !DIExpression(), !54)
  br label %60, !dbg !94

40:                                               ; preds = %33
  %41 = icmp slt i32 %26, -22, !dbg !95
  br i1 %41, label %42, label %53, !dbg !97

42:                                               ; preds = %40
  %43 = icmp sgt i32 %1, 50000, !dbg !98
  %44 = fpext float %25 to double, !dbg !101
  br i1 %43, label %45, label %49, !dbg !102

45:                                               ; preds = %42
  %46 = tail call i32 @Port_copysignf(double noundef 0x46293E5920000000, double noundef %44) #2, !dbg !103
  %47 = sitofp i32 %46 to float, !dbg !103
  %48 = fmul float %47, 0x46293E5920000000, !dbg !104
  br label %60, !dbg !105

49:                                               ; preds = %42
  %50 = tail call i32 @Port_copysignf(double noundef 0x39B4484BE0000000, double noundef %44) #2, !dbg !106
  %51 = sitofp i32 %50 to float, !dbg !106
  %52 = fmul float %51, 0x39B4484BE0000000, !dbg !107
  br label %60, !dbg !108

53:                                               ; preds = %40
    #dbg_value(i32 %26, !29, !DIExpression(DW_OP_plus_uconst, 25, DW_OP_stack_value), !54)
  %54 = and i32 %23, -2139095041, !dbg !109
  %55 = shl nsw i32 %26, 23, !dbg !110
  %56 = add nsw i32 %55, 209715200, !dbg !110
  %57 = or i32 %56, %54, !dbg !111
  %58 = bitcast i32 %57 to float, !dbg !112
    #dbg_value(float %58, !52, !DIExpression(), !113)
    #dbg_value(float %58, !27, !DIExpression(), !54)
  %59 = fmul float %58, 0x3E60000000000000, !dbg !114
  br label %60, !dbg !115

60:                                               ; preds = %2, %53, %49, %45, %35, %28, %20, %9
  %61 = phi float [ %10, %9 ], [ %21, %20 ], [ %32, %28 ], [ %39, %35 ], [ %48, %45 ], [ %52, %49 ], [ %59, %53 ], [ %0, %2 ], !dbg !54
  ret float %61, !dbg !116
}

; Function Attrs: noimplicitfloat
declare !dbg !117 dso_local i32 @Port_copysignf(...) local_unnamed_addr #1

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { nobuiltin noimplicitfloat nounwind "no-builtins" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!14, !15, !16, !17, !18, !19, !20}
!llvm.ident = !{!21}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, globals: !2, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/port/third_party/newlib_libm/sf_scalbn.c", directory: "/src")
!2 = !{!3, !8, !10, !12}
!3 = !DIGlobalVariableExpression(var: !4, expr: !DIExpression(DW_OP_constu, 1275068416, DW_OP_stack_value))
!4 = distinct !DIGlobalVariable(name: "two25", scope: !0, file: !5, line: 31, type: !6, isLocal: true, isDefinition: true)
!5 = !DIFile(filename: "port/third_party/newlib_libm/sf_scalbn.c", directory: "/src")
!6 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !7)
!7 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!8 = !DIGlobalVariableExpression(var: !9, expr: !DIExpression(DW_OP_constu, 228737631, DW_OP_stack_value))
!9 = distinct !DIGlobalVariable(name: "tiny", scope: !0, file: !5, line: 34, type: !6, isLocal: true, isDefinition: true)
!10 = !DIGlobalVariableExpression(var: !11, expr: !DIExpression(DW_OP_constu, 1900671689, DW_OP_stack_value))
!11 = distinct !DIGlobalVariable(name: "huge", scope: !0, file: !5, line: 33, type: !6, isLocal: true, isDefinition: true)
!12 = !DIGlobalVariableExpression(var: !13, expr: !DIExpression(DW_OP_constu, 855638016, DW_OP_stack_value))
!13 = distinct !DIGlobalVariable(name: "twom25", scope: !0, file: !5, line: 32, type: !6, isLocal: true, isDefinition: true)
!14 = !{i32 7, !"Dwarf Version", i32 4}
!15 = !{i32 2, !"Debug Info Version", i32 3}
!16 = !{i32 1, !"wchar_size", i32 2}
!17 = !{i32 8, !"PIC Level", i32 2}
!18 = !{i32 7, !"uwtable", i32 2}
!19 = !{i32 1, !"MaxTLSAlign", i32 65536}
!20 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!21 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!22 = distinct !DISubprogram(name: "Port_scalbnf", scope: !5, file: !5, line: 37, type: !23, scopeLine: 42, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !26, keyInstructions: true)
!23 = !DISubroutineType(types: !24)
!24 = !{!7, !7, !25}
!25 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!26 = !{!27, !28, !29, !32, !33, !36, !44, !48, !52}
!27 = !DILocalVariable(name: "x", arg: 1, scope: !22, file: !5, line: 37, type: !7)
!28 = !DILocalVariable(name: "n", arg: 2, scope: !22, file: !5, line: 37, type: !25)
!29 = !DILocalVariable(name: "k", scope: !22, file: !5, line: 43, type: !30)
!30 = !DIDerivedType(tag: DW_TAG_typedef, name: "int32_t", file: !31, line: 39, baseType: !25)
!31 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/stdint.h", directory: "")
!32 = !DILocalVariable(name: "ix", scope: !22, file: !5, line: 43, type: !30)
!33 = !DILocalVariable(name: "hx", scope: !22, file: !5, line: 44, type: !34)
!34 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint32_t", file: !31, line: 40, baseType: !35)
!35 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!36 = !DILocalVariable(name: "gf_u", scope: !37, file: !5, line: 46, type: !38)
!37 = distinct !DILexicalBlock(scope: !22, file: !5, line: 46, column: 5)
!38 = !DIDerivedType(tag: DW_TAG_typedef, name: "ieee_float_shape_type", file: !39, line: 345, baseType: !40)
!39 = !DIFile(filename: "port/third_party/newlib_libm/fdlibm.h", directory: "/src")
!40 = distinct !DICompositeType(tag: DW_TAG_union_type, file: !39, line: 341, size: 32, elements: !41)
!41 = !{!42, !43}
!42 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !40, file: !39, line: 343, baseType: !7, size: 32)
!43 = !DIDerivedType(tag: DW_TAG_member, name: "word", scope: !40, file: !39, line: 344, baseType: !34, size: 32)
!44 = !DILocalVariable(name: "gf_u", scope: !45, file: !5, line: 55, type: !38)
!45 = distinct !DILexicalBlock(scope: !46, file: !5, line: 55, column: 9)
!46 = distinct !DILexicalBlock(scope: !47, file: !5, line: 53, column: 33)
!47 = distinct !DILexicalBlock(scope: !22, file: !5, line: 53, column: 13)
!48 = !DILocalVariable(name: "sf_u", scope: !49, file: !5, line: 62, type: !38)
!49 = distinct !DILexicalBlock(scope: !50, file: !5, line: 62, column: 10)
!50 = distinct !DILexicalBlock(scope: !51, file: !5, line: 62, column: 6)
!51 = distinct !DILexicalBlock(scope: !22, file: !5, line: 61, column: 13)
!52 = !DILocalVariable(name: "sf_u", scope: !53, file: !5, line: 69, type: !38)
!53 = distinct !DILexicalBlock(scope: !22, file: !5, line: 69, column: 5)
!54 = !DILocation(line: 0, scope: !22)
!55 = !DILocation(line: 0, scope: !37)
!56 = !DILocation(line: 46, column: 65, scope: !37, atomGroup: 2, atomRank: 2)
!57 = !DILocation(line: 47, column: 9, scope: !22, atomGroup: 3, atomRank: 2)
!58 = !DILocation(line: 48, column: 15, scope: !22, atomGroup: 4, atomRank: 2)
!59 = !DILocation(line: 49, column: 11, scope: !60, atomGroup: 5, atomRank: 2)
!60 = distinct !DILexicalBlock(scope: !22, file: !5, line: 49, column: 6)
!61 = !DILocation(line: 49, column: 6, scope: !60, atomGroup: 5, atomRank: 1)
!62 = !DILocation(line: 51, column: 19, scope: !63, atomGroup: 7, atomRank: 2)
!63 = distinct !DILexicalBlock(scope: !22, file: !5, line: 51, column: 13)
!64 = !DILocation(line: 51, column: 13, scope: !63, atomGroup: 7, atomRank: 1)
!65 = !DILocation(line: 52, column: 14, scope: !63, atomGroup: 8, atomRank: 2)
!66 = !DILocation(line: 52, column: 6, scope: !63, atomGroup: 8, atomRank: 1)
!67 = !DILocation(line: 53, column: 18, scope: !47, atomGroup: 9, atomRank: 2)
!68 = !DILocation(line: 53, column: 13, scope: !47, atomGroup: 9, atomRank: 1)
!69 = !DILocation(line: 54, column: 8, scope: !46, atomGroup: 10, atomRank: 2)
!70 = !DILocation(line: 0, scope: !45)
!71 = !DILocation(line: 55, column: 69, scope: !45, atomGroup: 12, atomRank: 2)
!72 = !DILocation(line: 56, column: 26, scope: !46)
!73 = !DILocation(line: 56, column: 32, scope: !46, atomGroup: 13, atomRank: 2)
!74 = !DILocation(line: 57, column: 18, scope: !75, atomGroup: 14, atomRank: 2)
!75 = distinct !DILexicalBlock(scope: !46, file: !5, line: 57, column: 17)
!76 = !DILocation(line: 57, column: 18, scope: !75, atomGroup: 14, atomRank: 1)
!77 = !DILocation(line: 57, column: 39, scope: !75, atomGroup: 15, atomRank: 2)
!78 = !DILocation(line: 57, column: 28, scope: !75, atomGroup: 15, atomRank: 1)
!79 = !DILocation(line: 59, column: 14, scope: !22, atomGroup: 16, atomRank: 2)
!80 = !DILocation(line: 60, column: 15, scope: !81, atomGroup: 17, atomRank: 2)
!81 = distinct !DILexicalBlock(scope: !22, file: !5, line: 60, column: 13)
!82 = !DILocation(line: 60, column: 15, scope: !81, atomGroup: 17, atomRank: 1)
!83 = !DILocation(line: 60, column: 67, scope: !81)
!84 = !DILocation(line: 60, column: 47, scope: !81)
!85 = !DILocation(line: 60, column: 46, scope: !81, atomGroup: 18, atomRank: 2)
!86 = !DILocation(line: 60, column: 35, scope: !81, atomGroup: 18, atomRank: 1)
!87 = !DILocation(line: 61, column: 15, scope: !51, atomGroup: 19, atomRank: 2)
!88 = !DILocation(line: 61, column: 15, scope: !51, atomGroup: 19, atomRank: 1)
!89 = !DILocation(line: 62, column: 56, scope: !49)
!90 = !DILocation(line: 62, column: 71, scope: !49)
!91 = !DILocation(line: 62, column: 68, scope: !49, atomGroup: 20, atomRank: 2)
!92 = !DILocation(line: 62, column: 50, scope: !49, atomGroup: 20, atomRank: 1)
!93 = !DILocation(line: 0, scope: !49)
!94 = !DILocation(line: 62, column: 110, scope: !50, atomGroup: 22, atomRank: 1)
!95 = !DILocation(line: 63, column: 15, scope: !96, atomGroup: 23, atomRank: 2)
!96 = distinct !DILexicalBlock(scope: !22, file: !5, line: 63, column: 13)
!97 = !DILocation(line: 63, column: 15, scope: !96, atomGroup: 23, atomRank: 1)
!98 = !DILocation(line: 64, column: 19, scope: !99, atomGroup: 24, atomRank: 2)
!99 = distinct !DILexicalBlock(scope: !100, file: !5, line: 64, column: 17)
!100 = distinct !DILexicalBlock(scope: !96, file: !5, line: 63, column: 22)
!101 = !DILocation(line: 0, scope: !99)
!102 = !DILocation(line: 64, column: 19, scope: !99, atomGroup: 24, atomRank: 1)
!103 = !DILocation(line: 65, column: 15, scope: !99)
!104 = !DILocation(line: 65, column: 14, scope: !99, atomGroup: 25, atomRank: 2)
!105 = !DILocation(line: 65, column: 3, scope: !99, atomGroup: 25, atomRank: 1)
!106 = !DILocation(line: 66, column: 23, scope: !99)
!107 = !DILocation(line: 66, column: 22, scope: !99, atomGroup: 26, atomRank: 2)
!108 = !DILocation(line: 66, column: 11, scope: !99, atomGroup: 26, atomRank: 1)
!109 = !DILocation(line: 69, column: 51, scope: !53)
!110 = !DILocation(line: 69, column: 66, scope: !53)
!111 = !DILocation(line: 69, column: 63, scope: !53, atomGroup: 28, atomRank: 2)
!112 = !DILocation(line: 69, column: 45, scope: !53, atomGroup: 28, atomRank: 1)
!113 = !DILocation(line: 0, scope: !53)
!114 = !DILocation(line: 70, column: 17, scope: !22, atomGroup: 30, atomRank: 2)
!115 = !DILocation(line: 70, column: 9, scope: !22, atomGroup: 30, atomRank: 1)
!116 = !DILocation(line: 71, column: 1, scope: !22, atomGroup: 31, atomRank: 1)
!117 = !DISubprogram(name: "Port_copysignf", scope: !5, file: !5, line: 60, type: !118, flags: DIFlagArtificial, spFlags: DISPFlagOptimized)
!118 = !DISubroutineType(types: !119)
!119 = !{!25}
