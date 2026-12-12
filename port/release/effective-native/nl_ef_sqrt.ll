; ModuleID = '/src/port/third_party/newlib_libm/ef_sqrt.c'
source_filename = "/src/port/third_party/newlib_libm/ef_sqrt.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(none) uwtable
define dso_local float @__ieee754_sqrtf(float noundef %0) local_unnamed_addr #0 !dbg !22 {
    #dbg_value(float %0, !26, !DIExpression(), !49)
    #dbg_value(i32 -2147483648, !28, !DIExpression(), !49)
    #dbg_value(float %0, !39, !DIExpression(), !50)
  %2 = bitcast float %0 to i32, !dbg !51
    #dbg_value(i32 %2, !33, !DIExpression(), !49)
  %3 = and i32 %2, 2147483647, !dbg !52
    #dbg_value(i32 %3, !32, !DIExpression(), !49)
  %4 = icmp samesign ult i32 %3, 2139095040, !dbg !53
  br i1 %4, label %8, label %5, !dbg !55

5:                                                ; preds = %1
  %6 = fmul float %0, %0, !dbg !56
  %7 = fadd float %0, %6, !dbg !57
  br label %81, !dbg !58

8:                                                ; preds = %1
  %9 = icmp eq i32 %3, 0, !dbg !59
  br i1 %9, label %81, label %10, !dbg !61

10:                                               ; preds = %8
  %11 = icmp slt i32 %2, 0, !dbg !62
  br i1 %11, label %12, label %15, !dbg !64

12:                                               ; preds = %10
  %13 = fsub float %0, %0, !dbg !65
  %14 = fdiv float %13, %13, !dbg !66
  br label %81, !dbg !67

15:                                               ; preds = %10
  %16 = lshr i32 %2, 23, !dbg !68
    #dbg_value(i32 %16, !36, !DIExpression(), !49)
  %17 = icmp samesign ult i32 %3, 8388608, !dbg !69
  br i1 %17, label %18, label %35, !dbg !71

18:                                               ; preds = %15
    #dbg_value(i32 0, !38, !DIExpression(), !49)
    #dbg_value(i32 %2, !33, !DIExpression(), !49)
  %19 = and i32 %2, 8388608, !dbg !72
  %20 = icmp eq i32 %19, 0, !dbg !75
  br i1 %20, label %21, label %30, !dbg !76

21:                                               ; preds = %18, %21
  %22 = phi i32 [ %25, %21 ], [ 0, %18 ]
  %23 = phi i32 [ %24, %21 ], [ %2, %18 ]
    #dbg_value(i32 %22, !38, !DIExpression(), !49)
    #dbg_value(i32 %23, !33, !DIExpression(), !49)
  %24 = shl i32 %23, 1, !dbg !77
    #dbg_value(i32 %24, !33, !DIExpression(), !49)
  %25 = add nuw nsw i32 %22, 1, !dbg !78
    #dbg_value(i32 %25, !38, !DIExpression(), !49)
  %26 = and i32 %23, 4194304, !dbg !79
  %27 = icmp eq i32 %26, 0, !dbg !79
  br i1 %27, label %21, label %28, !dbg !80, !llvm.loop !81

28:                                               ; preds = %21
  %29 = xor i32 %22, -1, !dbg !78
  br label %30, !dbg !84

30:                                               ; preds = %28, %18
  %31 = phi i32 [ %2, %18 ], [ %24, %28 ], !dbg !49
  %32 = phi i32 [ 0, %18 ], [ %29, %28 ], !dbg !85
  %33 = add nuw nsw i32 %16, 1, !dbg !84
  %34 = add i32 %33, %32, !dbg !86
    #dbg_value(i32 %34, !36, !DIExpression(), !49)
  br label %35, !dbg !87

35:                                               ; preds = %30, %15
  %36 = phi i32 [ %31, %30 ], [ %2, %15 ], !dbg !88
  %37 = phi i32 [ %34, %30 ], [ %16, %15 ], !dbg !49
    #dbg_value(i32 %37, !36, !DIExpression(), !49)
    #dbg_value(i32 %36, !33, !DIExpression(), !49)
  %38 = add nsw i32 %37, -127, !dbg !89
    #dbg_value(i32 %38, !36, !DIExpression(), !49)
  %39 = and i32 %36, 8388607, !dbg !90
  %40 = or disjoint i32 %39, 8388608, !dbg !91
    #dbg_value(i32 %40, !33, !DIExpression(), !49)
  %41 = and i32 %38, 1, !dbg !92
  %42 = shl nuw nsw i32 %40, %41, !dbg !94
    #dbg_value(i32 %42, !33, !DIExpression(), !49)
    #dbg_value(i32 %38, !36, !DIExpression(DW_OP_constu, 1, DW_OP_shra, DW_OP_stack_value), !49)
    #dbg_value(i32 %42, !33, !DIExpression(DW_OP_constu, 1, DW_OP_shl, DW_OP_stack_value), !49)
    #dbg_value(i32 0, !34, !DIExpression(), !49)
    #dbg_value(i32 0, !35, !DIExpression(), !49)
    #dbg_value(i32 16777216, !29, !DIExpression(), !49)
  br label %43, !dbg !95

43:                                               ; preds = %56, %35
  %44 = phi i32 [ 16777216, %35 ], [ %69, %56 ]
  %45 = phi i32 [ 0, %35 ], [ %68, %56 ]
  %46 = phi i32 [ 0, %35 ], [ %66, %56 ]
  %47 = phi i32 [ %42, %35 ], [ %65, %56 ]
    #dbg_value(i32 %44, !29, !DIExpression(), !49)
    #dbg_value(i32 %45, !35, !DIExpression(), !49)
    #dbg_value(i32 %46, !34, !DIExpression(), !49)
    #dbg_value(i32 %47, !33, !DIExpression(DW_OP_constu, 1, DW_OP_shl, DW_OP_stack_value), !49)
  %48 = shl nsw i32 %47, 1, !dbg !49
    #dbg_value(i32 %48, !33, !DIExpression(), !49)
  %49 = add i32 %44, %46, !dbg !96
    #dbg_value(i32 %49, !37, !DIExpression(), !49)
  %50 = icmp sgt i32 %49, %48, !dbg !98
  %51 = select i1 %50, i32 0, i32 %49, !dbg !100
  %52 = select i1 %50, i32 0, i32 %44, !dbg !100
  %53 = add i32 %52, %45, !dbg !100
    #dbg_value(i32 %53, !35, !DIExpression(), !49)
    #dbg_value(i32 poison, !34, !DIExpression(), !49)
    #dbg_value(!DIArgList(i32 %48, i32 %51), !33, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_minus, DW_OP_constu, 1, DW_OP_shl, DW_OP_stack_value), !49)
  %54 = lshr i32 %44, 1, !dbg !101
    #dbg_value(i32 %54, !29, !DIExpression(), !49)
  %55 = icmp eq i32 %54, 0, !dbg !102
  br i1 %55, label %70, label %56, !dbg !103, !llvm.loop !104

56:                                               ; preds = %43
  %57 = sub nsw i32 %48, %51, !dbg !100
    #dbg_value(i32 %57, !33, !DIExpression(DW_OP_constu, 1, DW_OP_shl, DW_OP_stack_value), !49)
  %58 = add i32 %49, %44, !dbg !100
  %59 = select i1 %50, i32 %46, i32 %58, !dbg !100
    #dbg_value(i32 %59, !34, !DIExpression(), !49)
    #dbg_value(i32 %54, !29, !DIExpression(), !49)
    #dbg_value(i32 %53, !35, !DIExpression(), !49)
    #dbg_value(i32 %59, !34, !DIExpression(), !49)
    #dbg_value(i32 %57, !33, !DIExpression(DW_OP_constu, 1, DW_OP_shl, DW_OP_stack_value), !49)
  %60 = shl nsw i32 %57, 1, !dbg !49
    #dbg_value(i32 %60, !33, !DIExpression(), !49)
  %61 = add i32 %54, %59, !dbg !107
    #dbg_value(i32 %61, !37, !DIExpression(), !49)
  %62 = icmp sgt i32 %61, %60, !dbg !108
  %63 = add i32 %61, %54, !dbg !109
  %64 = select i1 %62, i32 0, i32 %61, !dbg !109
  %65 = sub nsw i32 %60, %64, !dbg !109
  %66 = select i1 %62, i32 %59, i32 %63, !dbg !109
  %67 = select i1 %62, i32 0, i32 %54, !dbg !109
  %68 = add i32 %67, %53, !dbg !109
    #dbg_value(i32 %68, !35, !DIExpression(), !49)
    #dbg_value(i32 %66, !34, !DIExpression(), !49)
    #dbg_value(i32 %65, !33, !DIExpression(DW_OP_constu, 1, DW_OP_shl, DW_OP_stack_value), !49)
  %69 = lshr i32 %44, 2, !dbg !110
    #dbg_value(i32 %69, !29, !DIExpression(), !49)
  br label %43, !dbg !111

70:                                               ; preds = %43
  %71 = icmp eq i32 %48, %51, !dbg !112
  %72 = and i32 %53, 1, !dbg !114
  %73 = select i1 %71, i32 0, i32 %72, !dbg !114
  %74 = add nsw i32 %73, %53, !dbg !114
    #dbg_value(i32 %74, !35, !DIExpression(), !49)
  %75 = ashr i32 %74, 1, !dbg !115
    #dbg_value(i32 poison, !33, !DIExpression(), !49)
  %76 = shl i32 %38, 22, !dbg !116
  %77 = and i32 %76, -8388608, !dbg !116
  %78 = add i32 %77, 1056964608, !dbg !117
  %79 = add i32 %78, %75, !dbg !118
    #dbg_value(i32 %79, !33, !DIExpression(), !49)
  %80 = bitcast i32 %79 to float, !dbg !119
    #dbg_value(float %80, !47, !DIExpression(), !120)
    #dbg_value(float %80, !27, !DIExpression(), !49)
  br label %81, !dbg !121

81:                                               ; preds = %8, %70, %12, %5
  %82 = phi float [ %7, %5 ], [ %14, %12 ], [ %80, %70 ], [ %0, %8 ], !dbg !49
  ret float %82, !dbg !122
}

attributes #0 = { nofree noimplicitfloat norecurse nosync nounwind memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!14, !15, !16, !17, !18, !19, !20}
!llvm.ident = !{!21}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !2, globals: !6, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/port/third_party/newlib_libm/ef_sqrt.c", directory: "/src")
!2 = !{!3}
!3 = !DIDerivedType(tag: DW_TAG_typedef, name: "int32_t", file: !4, line: 39, baseType: !5)
!4 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/stdint.h", directory: "")
!5 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!6 = !{!7, !12}
!7 = !DIGlobalVariableExpression(var: !8, expr: !DIExpression(DW_OP_constu, 1065353216, DW_OP_stack_value))
!8 = distinct !DIGlobalVariable(name: "one", scope: !0, file: !9, line: 19, type: !10, isLocal: true, isDefinition: true)
!9 = !DIFile(filename: "port/third_party/newlib_libm/ef_sqrt.c", directory: "/src")
!10 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !11)
!11 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!12 = !DIGlobalVariableExpression(var: !13, expr: !DIExpression(DW_OP_constu, 228737631, DW_OP_stack_value))
!13 = distinct !DIGlobalVariable(name: "tiny", scope: !0, file: !9, line: 19, type: !10, isLocal: true, isDefinition: true)
!14 = !{i32 7, !"Dwarf Version", i32 4}
!15 = !{i32 2, !"Debug Info Version", i32 3}
!16 = !{i32 1, !"wchar_size", i32 2}
!17 = !{i32 8, !"PIC Level", i32 2}
!18 = !{i32 7, !"uwtable", i32 2}
!19 = !{i32 1, !"MaxTLSAlign", i32 65536}
!20 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!21 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!22 = distinct !DISubprogram(name: "__ieee754_sqrtf", scope: !9, file: !9, line: 25, type: !23, scopeLine: 30, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !25, keyInstructions: true)
!23 = !DISubroutineType(types: !24)
!24 = !{!11, !11}
!25 = !{!26, !27, !28, !29, !32, !33, !34, !35, !36, !37, !38, !39, !47}
!26 = !DILocalVariable(name: "x", arg: 1, scope: !22, file: !9, line: 25, type: !11)
!27 = !DILocalVariable(name: "z", scope: !22, file: !9, line: 31, type: !11)
!28 = !DILocalVariable(name: "sign", scope: !22, file: !9, line: 32, type: !3)
!29 = !DILocalVariable(name: "r", scope: !22, file: !9, line: 33, type: !30)
!30 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint32_t", file: !4, line: 40, baseType: !31)
!31 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!32 = !DILocalVariable(name: "hx", scope: !22, file: !9, line: 33, type: !30)
!33 = !DILocalVariable(name: "ix", scope: !22, file: !9, line: 34, type: !3)
!34 = !DILocalVariable(name: "s", scope: !22, file: !9, line: 34, type: !3)
!35 = !DILocalVariable(name: "q", scope: !22, file: !9, line: 34, type: !3)
!36 = !DILocalVariable(name: "m", scope: !22, file: !9, line: 34, type: !3)
!37 = !DILocalVariable(name: "t", scope: !22, file: !9, line: 34, type: !3)
!38 = !DILocalVariable(name: "i", scope: !22, file: !9, line: 34, type: !3)
!39 = !DILocalVariable(name: "gf_u", scope: !40, file: !9, line: 36, type: !41)
!40 = distinct !DILexicalBlock(scope: !22, file: !9, line: 36, column: 5)
!41 = !DIDerivedType(tag: DW_TAG_typedef, name: "ieee_float_shape_type", file: !42, line: 345, baseType: !43)
!42 = !DIFile(filename: "port/third_party/newlib_libm/fdlibm.h", directory: "/src")
!43 = distinct !DICompositeType(tag: DW_TAG_union_type, file: !42, line: 341, size: 32, elements: !44)
!44 = !{!45, !46}
!45 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !43, file: !42, line: 343, baseType: !11, size: 32)
!46 = !DIDerivedType(tag: DW_TAG_member, name: "word", scope: !43, file: !42, line: 344, baseType: !30, size: 32)
!47 = !DILocalVariable(name: "sf_u", scope: !48, file: !9, line: 88, type: !41)
!48 = distinct !DILexicalBlock(scope: !22, file: !9, line: 88, column: 5)
!49 = !DILocation(line: 0, scope: !22)
!50 = !DILocation(line: 0, scope: !40)
!51 = !DILocation(line: 36, column: 65, scope: !40, atomGroup: 3, atomRank: 2)
!52 = !DILocation(line: 37, column: 9, scope: !22, atomGroup: 4, atomRank: 2)
!53 = !DILocation(line: 40, column: 11, scope: !54, atomGroup: 5, atomRank: 2)
!54 = distinct !DILexicalBlock(scope: !22, file: !9, line: 40, column: 5)
!55 = !DILocation(line: 40, column: 5, scope: !54, atomGroup: 5, atomRank: 1)
!56 = !DILocation(line: 41, column: 14, scope: !54)
!57 = !DILocation(line: 41, column: 16, scope: !54, atomGroup: 6, atomRank: 2)
!58 = !DILocation(line: 41, column: 6, scope: !54, atomGroup: 6, atomRank: 1)
!59 = !DILocation(line: 44, column: 10, scope: !60, atomGroup: 7, atomRank: 2)
!60 = distinct !DILexicalBlock(scope: !22, file: !9, line: 44, column: 5)
!61 = !DILocation(line: 44, column: 5, scope: !60, atomGroup: 7, atomRank: 1)
!62 = !DILocation(line: 45, column: 7, scope: !63, atomGroup: 9, atomRank: 2)
!63 = distinct !DILexicalBlock(scope: !22, file: !9, line: 45, column: 5)
!64 = !DILocation(line: 45, column: 7, scope: !63, atomGroup: 9, atomRank: 1)
!65 = !DILocation(line: 45, column: 20, scope: !63)
!66 = !DILocation(line: 45, column: 23, scope: !63, atomGroup: 10, atomRank: 2)
!67 = !DILocation(line: 45, column: 11, scope: !63, atomGroup: 10, atomRank: 1)
!68 = !DILocation(line: 48, column: 9, scope: !22, atomGroup: 11, atomRank: 2)
!69 = !DILocation(line: 49, column: 10, scope: !70, atomGroup: 12, atomRank: 2)
!70 = distinct !DILexicalBlock(scope: !22, file: !9, line: 49, column: 5)
!71 = !DILocation(line: 49, column: 5, scope: !70, atomGroup: 12, atomRank: 1)
!72 = !DILocation(line: 50, column: 17, scope: !73)
!73 = distinct !DILexicalBlock(scope: !74, file: !9, line: 50, column: 6)
!74 = distinct !DILexicalBlock(scope: !70, file: !9, line: 49, column: 25)
!75 = !DILocation(line: 50, column: 30, scope: !73, atomGroup: 51, atomRank: 1)
!76 = !DILocation(line: 50, column: 6, scope: !74, atomGroup: 52, atomRank: 1)
!77 = !DILocation(line: 50, column: 41, scope: !73, atomGroup: 16, atomRank: 2)
!78 = !DILocation(line: 50, column: 35, scope: !73, atomGroup: 17, atomRank: 2)
!79 = !DILocation(line: 50, column: 30, scope: !73, atomGroup: 14, atomRank: 1)
!80 = !DILocation(line: 50, column: 6, scope: !74, atomGroup: 15, atomRank: 1)
!81 = distinct !{!81, !82, !83}
!82 = !DILocation(line: 50, column: 6, scope: !74)
!83 = !DILocation(line: 50, column: 44, scope: !74)
!84 = !DILocation(line: 51, column: 12, scope: !74)
!85 = !DILocation(line: 50, scope: !74, atomGroup: 13, atomRank: 1)
!86 = !DILocation(line: 51, column: 8, scope: !74, atomGroup: 19, atomRank: 2)
!87 = !DILocation(line: 52, column: 2, scope: !74)
!88 = !DILocation(line: 36, column: 58, scope: !40, atomGroup: 3, atomRank: 1)
!89 = !DILocation(line: 53, column: 4, scope: !22, atomGroup: 20, atomRank: 2)
!90 = !DILocation(line: 54, column: 10, scope: !22)
!91 = !DILocation(line: 54, column: 23, scope: !22, atomGroup: 21, atomRank: 2)
!92 = !DILocation(line: 55, column: 6, scope: !93)
!93 = distinct !DILexicalBlock(scope: !22, file: !9, line: 55, column: 5)
!94 = !DILocation(line: 55, column: 6, scope: !93, atomGroup: 22, atomRank: 1)
!95 = !DILocation(line: 64, column: 2, scope: !22, atomGroup: 54, atomRank: 1)
!96 = !DILocation(line: 65, column: 11, scope: !97, atomGroup: 31, atomRank: 2)
!97 = distinct !DILexicalBlock(scope: !22, file: !9, line: 64, column: 14)
!98 = !DILocation(line: 66, column: 10, scope: !99, atomGroup: 32, atomRank: 2)
!99 = distinct !DILexicalBlock(scope: !97, file: !9, line: 66, column: 9)
!100 = !DILocation(line: 66, column: 10, scope: !99, atomGroup: 32, atomRank: 1)
!101 = !DILocation(line: 72, column: 7, scope: !97, atomGroup: 37, atomRank: 2)
!102 = !DILocation(line: 64, column: 9, scope: !22, atomGroup: 29, atomRank: 1)
!103 = !DILocation(line: 64, column: 2, scope: !22, atomGroup: 30, atomRank: 1)
!104 = distinct !{!104, !105, !106}
!105 = !DILocation(line: 64, column: 2, scope: !22)
!106 = !DILocation(line: 73, column: 2, scope: !22)
!107 = !DILocation(line: 65, column: 11, scope: !97, atomGroup: 55, atomRank: 2)
!108 = !DILocation(line: 66, column: 10, scope: !99, atomGroup: 56, atomRank: 2)
!109 = !DILocation(line: 66, column: 10, scope: !99, atomGroup: 56, atomRank: 1)
!110 = !DILocation(line: 72, column: 7, scope: !97, atomGroup: 57, atomRank: 2)
!111 = !DILocation(line: 64, column: 2, scope: !22, atomGroup: 59, atomRank: 1)
!112 = !DILocation(line: 76, column: 7, scope: !113, atomGroup: 38, atomRank: 2)
!113 = distinct !DILexicalBlock(scope: !22, file: !9, line: 76, column: 5)
!114 = !DILocation(line: 76, column: 7, scope: !113, atomGroup: 38, atomRank: 1)
!115 = !DILocation(line: 86, column: 9, scope: !22)
!116 = !DILocation(line: 87, column: 11, scope: !22)
!117 = !DILocation(line: 86, column: 13, scope: !22, atomGroup: 45, atomRank: 2)
!118 = !DILocation(line: 87, column: 5, scope: !22, atomGroup: 46, atomRank: 2)
!119 = !DILocation(line: 88, column: 45, scope: !48, atomGroup: 47, atomRank: 1)
!120 = !DILocation(line: 0, scope: !48)
!121 = !DILocation(line: 89, column: 2, scope: !22, atomGroup: 49, atomRank: 1)
!122 = !DILocation(line: 90, column: 1, scope: !22, atomGroup: 50, atomRank: 1)
