; ModuleID = '/src/port/third_party/newlib_libm/ef_atan2.c'
source_filename = "/src/port/third_party/newlib_libm/ef_atan2.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @__ieee754_atan2f(float noundef %0, float noundef %1) local_unnamed_addr #0 !dbg !27 {
    #dbg_value(float %0, !31, !DIExpression(), !62)
    #dbg_value(float %1, !32, !DIExpression(), !62)
    #dbg_value(float %1, !43, !DIExpression(), !63)
  %3 = bitcast float %1 to i32, !dbg !64
    #dbg_value(i32 %3, !39, !DIExpression(), !62)
  %4 = and i32 %3, 2147483647, !dbg !65
    #dbg_value(i32 %4, !41, !DIExpression(), !62)
    #dbg_value(float %0, !53, !DIExpression(), !66)
  %5 = bitcast float %0 to i32, !dbg !67
    #dbg_value(i32 %5, !40, !DIExpression(), !62)
  %6 = and i32 %5, 2147483647, !dbg !68
    #dbg_value(i32 %6, !42, !DIExpression(), !62)
  %7 = icmp samesign ugt i32 %4, 2139095040, !dbg !69
  %8 = icmp samesign ugt i32 %6, 2139095040
  %9 = select i1 %7, i1 true, i1 %8, !dbg !71
  br i1 %9, label %10, label %12, !dbg !71

10:                                               ; preds = %2
  %11 = fadd float %0, %1, !dbg !72
  br label %67, !dbg !73

12:                                               ; preds = %2
  %13 = icmp eq i32 %3, 1065353216, !dbg !74
  br i1 %13, label %14, label %16, !dbg !76

14:                                               ; preds = %12
  %15 = tail call float @Port_atanf(float noundef %0) #3, !dbg !77
  br label %67, !dbg !78

16:                                               ; preds = %12
  %17 = lshr i32 %5, 31, !dbg !79
  %18 = lshr i32 %3, 30, !dbg !80
  %19 = and i32 %18, 2, !dbg !81
  %20 = or disjoint i32 %19, %17, !dbg !82
    #dbg_value(i32 %20, !38, !DIExpression(), !62)
  %21 = icmp eq i32 %6, 0, !dbg !83
  br i1 %21, label %22, label %26, !dbg !85

22:                                               ; preds = %16
  switch i32 %20, label %25 [
    i32 0, label %67
    i32 1, label %67
    i32 2, label %23
    i32 3, label %24
  ], !dbg !86

23:                                               ; preds = %22
  br label %67, !dbg !88

24:                                               ; preds = %22
  br label %67, !dbg !90

25:                                               ; preds = %55, %35, %31, %22
  unreachable

26:                                               ; preds = %16
  switch i32 %4, label %39 [
    i32 0, label %27
    i32 2139095040, label %29
  ], !dbg !91

27:                                               ; preds = %26
  %28 = tail call float @llvm.copysign.f32(float 0x3FF921FB40000000, float %0), !dbg !93
  br label %67, !dbg !94

29:                                               ; preds = %26
  %30 = icmp eq i32 %6, 2139095040, !dbg !95
  br i1 %30, label %31, label %35, !dbg !99

31:                                               ; preds = %29
  switch i32 %20, label %25 [
    i32 0, label %67
    i32 1, label %32
    i32 2, label %33
    i32 3, label %34
  ], !dbg !100

32:                                               ; preds = %31
  br label %67, !dbg !102

33:                                               ; preds = %31
  br label %67, !dbg !104

34:                                               ; preds = %31
  br label %67, !dbg !105

35:                                               ; preds = %29
  switch i32 %20, label %25 [
    i32 0, label %67
    i32 1, label %36
    i32 2, label %37
    i32 3, label %38
  ], !dbg !106

36:                                               ; preds = %35
  br label %67, !dbg !108

37:                                               ; preds = %35
  br label %67, !dbg !110

38:                                               ; preds = %35
  br label %67, !dbg !111

39:                                               ; preds = %26
  %40 = icmp eq i32 %6, 2139095040, !dbg !112
  br i1 %40, label %41, label %43, !dbg !114

41:                                               ; preds = %39
  %42 = tail call float @llvm.copysign.f32(float 0x3FF921FB40000000, float %0), !dbg !115
  br label %67, !dbg !116

43:                                               ; preds = %39
  %44 = sub nsw i32 %6, %4, !dbg !117
  %45 = ashr i32 %44, 23, !dbg !118
    #dbg_value(i32 %45, !34, !DIExpression(), !62)
  %46 = icmp sgt i32 %45, 60, !dbg !119
  br i1 %46, label %55, label %47, !dbg !121

47:                                               ; preds = %43
  %48 = icmp slt i32 %3, 0, !dbg !122
  %49 = icmp slt i32 %45, -60
  %50 = and i1 %48, %49, !dbg !124
  br i1 %50, label %55, label %51, !dbg !124

51:                                               ; preds = %47
  %52 = fdiv float %0, %1, !dbg !125
  %53 = tail call float @Port_fabsf(float noundef %52) #3, !dbg !126
  %54 = tail call float @Port_atanf(float noundef %53) #3, !dbg !127
    #dbg_value(float %54, !33, !DIExpression(), !62)
  br label %55

55:                                               ; preds = %47, %43, %51
  %56 = phi float [ %54, %51 ], [ 0x3FF921FB60000000, %43 ], [ 0.000000e+00, %47 ], !dbg !128
    #dbg_value(float %56, !33, !DIExpression(), !62)
  switch i32 %20, label %25 [
    i32 0, label %67
    i32 1, label %57
    i32 2, label %61
    i32 3, label %64
  ], !dbg !129

57:                                               ; preds = %55
    #dbg_value(float %56, !58, !DIExpression(), !130)
  %58 = bitcast float %56 to i32, !dbg !131
    #dbg_value(i32 %58, !55, !DIExpression(), !132)
  %59 = xor i32 %58, -2147483648, !dbg !133
  %60 = bitcast i32 %59 to float, !dbg !134
    #dbg_value(float %60, !60, !DIExpression(), !135)
    #dbg_value(float %60, !33, !DIExpression(), !62)
  br label %67, !dbg !136

61:                                               ; preds = %55
  %62 = fadd float %56, 0xBE84442D00000000, !dbg !137
  %63 = fsub float 0x400921FB40000000, %62, !dbg !138
  br label %67, !dbg !139

64:                                               ; preds = %55
  %65 = fadd float %56, 0xBE84442D00000000, !dbg !140
  %66 = fadd float %65, 0xC00921FB40000000, !dbg !141
  br label %67, !dbg !142

67:                                               ; preds = %55, %35, %31, %22, %22, %64, %61, %57, %41, %38, %37, %36, %34, %33, %32, %27, %24, %23, %14, %10
  %68 = phi float [ %11, %10 ], [ %15, %14 ], [ %28, %27 ], [ %42, %41 ], [ %66, %64 ], [ 0.000000e+00, %35 ], [ %60, %57 ], [ %63, %61 ], [ %0, %22 ], [ 0xBFE921FB40000000, %32 ], [ 0x4002D97C80000000, %33 ], [ 0xC002D97C80000000, %34 ], [ 0x3FE921FB40000000, %31 ], [ -0.000000e+00, %36 ], [ 0x400921FB40000000, %37 ], [ 0xC00921FB40000000, %38 ], [ 0xC00921FB40000000, %24 ], [ 0x400921FB40000000, %23 ], [ %0, %22 ], [ %56, %55 ], !dbg !62
  ret float %68, !dbg !143
}

; Function Attrs: noimplicitfloat
declare !dbg !144 dso_local float @Port_atanf(float noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !148 dso_local float @Port_fabsf(float noundef) local_unnamed_addr #1

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.copysign.f32(float, float) #2

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #3 = { nobuiltin noimplicitfloat nounwind "no-builtins" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!19, !20, !21, !22, !23, !24, !25}
!llvm.ident = !{!26}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !2, globals: !4, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/port/third_party/newlib_libm/ef_atan2.c", directory: "/src")
!2 = !{!3}
!3 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!4 = !{!5, !9, !11, !13, !15, !17}
!5 = !DIGlobalVariableExpression(var: !6, expr: !DIExpression(DW_OP_constu, 1078530010, DW_OP_stack_value))
!6 = distinct !DIGlobalVariable(name: "pi", scope: !0, file: !7, line: 28, type: !8, isLocal: true, isDefinition: true)
!7 = !DIFile(filename: "port/third_party/newlib_libm/ef_atan2.c", directory: "/src")
!8 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !3)
!9 = !DIGlobalVariableExpression(var: !10, expr: !DIExpression(DW_OP_constu, 228737631, DW_OP_stack_value))
!10 = distinct !DIGlobalVariable(name: "tiny", scope: !0, file: !7, line: 24, type: !8, isLocal: true, isDefinition: true)
!11 = !DIGlobalVariableExpression(var: !12, expr: !DIExpression(DW_OP_constu, 1070141402, DW_OP_stack_value))
!12 = distinct !DIGlobalVariable(name: "pi_o_2", scope: !0, file: !7, line: 27, type: !8, isLocal: true, isDefinition: true)
!13 = !DIGlobalVariableExpression(var: !14, expr: !DIExpression(DW_OP_constu, 1061752794, DW_OP_stack_value))
!14 = distinct !DIGlobalVariable(name: "pi_o_4", scope: !0, file: !7, line: 26, type: !8, isLocal: true, isDefinition: true)
!15 = !DIGlobalVariableExpression(var: !16, expr: !DIExpression(DW_OP_constu, 0, DW_OP_stack_value))
!16 = distinct !DIGlobalVariable(name: "zero", scope: !0, file: !7, line: 25, type: !8, isLocal: true, isDefinition: true)
!17 = !DIGlobalVariableExpression(var: !18, expr: !DIExpression(DW_OP_constu, 874652008, DW_OP_stack_value))
!18 = distinct !DIGlobalVariable(name: "pi_lo", scope: !0, file: !7, line: 29, type: !8, isLocal: true, isDefinition: true)
!19 = !{i32 7, !"Dwarf Version", i32 4}
!20 = !{i32 2, !"Debug Info Version", i32 3}
!21 = !{i32 1, !"wchar_size", i32 2}
!22 = !{i32 8, !"PIC Level", i32 2}
!23 = !{i32 7, !"uwtable", i32 2}
!24 = !{i32 1, !"MaxTLSAlign", i32 65536}
!25 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!26 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!27 = distinct !DISubprogram(name: "__ieee754_atan2f", scope: !7, file: !7, line: 32, type: !28, scopeLine: 37, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !30, keyInstructions: true)
!28 = !DISubroutineType(types: !29)
!29 = !{!3, !3, !3}
!30 = !{!31, !32, !33, !34, !38, !39, !40, !41, !42, !43, !53, !55, !58, !60}
!31 = !DILocalVariable(name: "y", arg: 1, scope: !27, file: !7, line: 32, type: !3)
!32 = !DILocalVariable(name: "x", arg: 2, scope: !27, file: !7, line: 32, type: !3)
!33 = !DILocalVariable(name: "z", scope: !27, file: !7, line: 38, type: !3)
!34 = !DILocalVariable(name: "k", scope: !27, file: !7, line: 39, type: !35)
!35 = !DIDerivedType(tag: DW_TAG_typedef, name: "int32_t", file: !36, line: 39, baseType: !37)
!36 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/stdint.h", directory: "")
!37 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!38 = !DILocalVariable(name: "m", scope: !27, file: !7, line: 39, type: !35)
!39 = !DILocalVariable(name: "hx", scope: !27, file: !7, line: 39, type: !35)
!40 = !DILocalVariable(name: "hy", scope: !27, file: !7, line: 39, type: !35)
!41 = !DILocalVariable(name: "ix", scope: !27, file: !7, line: 39, type: !35)
!42 = !DILocalVariable(name: "iy", scope: !27, file: !7, line: 39, type: !35)
!43 = !DILocalVariable(name: "gf_u", scope: !44, file: !7, line: 41, type: !45)
!44 = distinct !DILexicalBlock(scope: !27, file: !7, line: 41, column: 5)
!45 = !DIDerivedType(tag: DW_TAG_typedef, name: "ieee_float_shape_type", file: !46, line: 345, baseType: !47)
!46 = !DIFile(filename: "port/third_party/newlib_libm/fdlibm.h", directory: "/src")
!47 = distinct !DICompositeType(tag: DW_TAG_union_type, file: !46, line: 341, size: 32, elements: !48)
!48 = !{!49, !50}
!49 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !47, file: !46, line: 343, baseType: !3, size: 32)
!50 = !DIDerivedType(tag: DW_TAG_member, name: "word", scope: !47, file: !46, line: 344, baseType: !51, size: 32)
!51 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint32_t", file: !36, line: 40, baseType: !52)
!52 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!53 = !DILocalVariable(name: "gf_u", scope: !54, file: !7, line: 43, type: !45)
!54 = distinct !DILexicalBlock(scope: !27, file: !7, line: 43, column: 5)
!55 = !DILocalVariable(name: "zh", scope: !56, file: !7, line: 92, type: !51)
!56 = distinct !DILexicalBlock(scope: !57, file: !7, line: 91, column: 14)
!57 = distinct !DILexicalBlock(scope: !27, file: !7, line: 89, column: 13)
!58 = !DILocalVariable(name: "gf_u", scope: !59, file: !7, line: 93, type: !45)
!59 = distinct !DILexicalBlock(scope: !56, file: !7, line: 93, column: 12)
!60 = !DILocalVariable(name: "sf_u", scope: !61, file: !7, line: 94, type: !45)
!61 = distinct !DILexicalBlock(scope: !56, file: !7, line: 94, column: 12)
!62 = !DILocation(line: 0, scope: !27)
!63 = !DILocation(line: 0, scope: !44)
!64 = !DILocation(line: 41, column: 65, scope: !44, atomGroup: 2, atomRank: 2)
!65 = !DILocation(line: 42, column: 9, scope: !27, atomGroup: 3, atomRank: 2)
!66 = !DILocation(line: 0, scope: !54)
!67 = !DILocation(line: 43, column: 65, scope: !54, atomGroup: 5, atomRank: 2)
!68 = !DILocation(line: 44, column: 9, scope: !27, atomGroup: 6, atomRank: 2)
!69 = !DILocation(line: 45, column: 10, scope: !70, atomGroup: 7, atomRank: 2)
!70 = distinct !DILexicalBlock(scope: !27, file: !7, line: 45, column: 5)
!71 = !DILocation(line: 45, column: 23, scope: !70, atomGroup: 7, atomRank: 1)
!72 = !DILocation(line: 47, column: 13, scope: !70, atomGroup: 9, atomRank: 2)
!73 = !DILocation(line: 47, column: 5, scope: !70, atomGroup: 9, atomRank: 1)
!74 = !DILocation(line: 48, column: 7, scope: !75, atomGroup: 10, atomRank: 2)
!75 = distinct !DILexicalBlock(scope: !27, file: !7, line: 48, column: 5)
!76 = !DILocation(line: 48, column: 7, scope: !75, atomGroup: 10, atomRank: 1)
!77 = !DILocation(line: 48, column: 28, scope: !75, atomGroup: 11, atomRank: 2)
!78 = !DILocation(line: 48, column: 21, scope: !75, atomGroup: 11, atomRank: 1)
!79 = !DILocation(line: 49, column: 10, scope: !27)
!80 = !DILocation(line: 49, column: 23, scope: !27)
!81 = !DILocation(line: 49, column: 28, scope: !27)
!82 = !DILocation(line: 49, column: 18, scope: !27, atomGroup: 12, atomRank: 2)
!83 = !DILocation(line: 52, column: 10, scope: !84, atomGroup: 13, atomRank: 2)
!84 = distinct !DILexicalBlock(scope: !27, file: !7, line: 52, column: 5)
!85 = !DILocation(line: 52, column: 5, scope: !84, atomGroup: 13, atomRank: 1)
!86 = !DILocation(line: 53, column: 6, scope: !87, atomGroup: 14, atomRank: 1)
!87 = distinct !DILexicalBlock(scope: !84, file: !7, line: 52, column: 16)
!88 = !DILocation(line: 56, column: 11, scope: !89, atomGroup: 16, atomRank: 1)
!89 = distinct !DILexicalBlock(scope: !87, file: !7, line: 53, column: 16)
!90 = !DILocation(line: 57, column: 11, scope: !89, atomGroup: 17, atomRank: 1)
!91 = !DILocation(line: 61, column: 5, scope: !92, atomGroup: 18, atomRank: 1)
!92 = distinct !DILexicalBlock(scope: !27, file: !7, line: 61, column: 5)
!93 = !DILocation(line: 61, column: 23, scope: !92, atomGroup: 19, atomRank: 2)
!94 = !DILocation(line: 61, column: 16, scope: !92, atomGroup: 19, atomRank: 1)
!95 = !DILocation(line: 65, column: 14, scope: !96, atomGroup: 21, atomRank: 2)
!96 = distinct !DILexicalBlock(scope: !97, file: !7, line: 65, column: 9)
!97 = distinct !DILexicalBlock(scope: !98, file: !7, line: 64, column: 26)
!98 = distinct !DILexicalBlock(scope: !27, file: !7, line: 64, column: 5)
!99 = !DILocation(line: 65, column: 9, scope: !96, atomGroup: 21, atomRank: 1)
!100 = !DILocation(line: 66, column: 3, scope: !101, atomGroup: 22, atomRank: 1)
!101 = distinct !DILexicalBlock(scope: !96, file: !7, line: 65, column: 30)
!102 = !DILocation(line: 68, column: 15, scope: !103, atomGroup: 24, atomRank: 1)
!103 = distinct !DILexicalBlock(scope: !101, file: !7, line: 66, column: 13)
!104 = !DILocation(line: 69, column: 15, scope: !103, atomGroup: 25, atomRank: 1)
!105 = !DILocation(line: 70, column: 15, scope: !103, atomGroup: 26, atomRank: 1)
!106 = !DILocation(line: 73, column: 3, scope: !107, atomGroup: 27, atomRank: 1)
!107 = distinct !DILexicalBlock(scope: !96, file: !7, line: 72, column: 13)
!108 = !DILocation(line: 75, column: 15, scope: !109, atomGroup: 29, atomRank: 1)
!109 = distinct !DILexicalBlock(scope: !107, file: !7, line: 73, column: 13)
!110 = !DILocation(line: 76, column: 15, scope: !109, atomGroup: 30, atomRank: 1)
!111 = !DILocation(line: 77, column: 15, scope: !109, atomGroup: 31, atomRank: 1)
!112 = !DILocation(line: 82, column: 10, scope: !113, atomGroup: 32, atomRank: 2)
!113 = distinct !DILexicalBlock(scope: !27, file: !7, line: 82, column: 5)
!114 = !DILocation(line: 82, column: 5, scope: !113, atomGroup: 32, atomRank: 1)
!115 = !DILocation(line: 82, column: 33, scope: !113, atomGroup: 33, atomRank: 2)
!116 = !DILocation(line: 82, column: 26, scope: !113, atomGroup: 33, atomRank: 1)
!117 = !DILocation(line: 85, column: 9, scope: !27)
!118 = !DILocation(line: 85, column: 13, scope: !27, atomGroup: 34, atomRank: 2)
!119 = !DILocation(line: 86, column: 7, scope: !120, atomGroup: 35, atomRank: 2)
!120 = distinct !DILexicalBlock(scope: !27, file: !7, line: 86, column: 5)
!121 = !DILocation(line: 86, column: 7, scope: !120, atomGroup: 35, atomRank: 1)
!122 = !DILocation(line: 87, column: 12, scope: !123, atomGroup: 37, atomRank: 2)
!123 = distinct !DILexicalBlock(scope: !120, file: !7, line: 87, column: 10)
!124 = !DILocation(line: 87, column: 14, scope: !123, atomGroup: 37, atomRank: 1)
!125 = !DILocation(line: 88, column: 32, scope: !123)
!126 = !DILocation(line: 88, column: 20, scope: !123)
!127 = !DILocation(line: 88, column: 9, scope: !123, atomGroup: 40, atomRank: 2)
!128 = !DILocation(line: 0, scope: !120)
!129 = !DILocation(line: 89, column: 2, scope: !27, atomGroup: 41, atomRank: 1)
!130 = !DILocation(line: 0, scope: !59)
!131 = !DILocation(line: 93, column: 72, scope: !59, atomGroup: 44, atomRank: 2)
!132 = !DILocation(line: 0, scope: !56)
!133 = !DILocation(line: 94, column: 58, scope: !61, atomGroup: 45, atomRank: 2)
!134 = !DILocation(line: 94, column: 52, scope: !61, atomGroup: 45, atomRank: 1)
!135 = !DILocation(line: 0, scope: !61)
!136 = !DILocation(line: 96, column: 7, scope: !57, atomGroup: 47, atomRank: 1)
!137 = !DILocation(line: 97, column: 26, scope: !57)
!138 = !DILocation(line: 97, column: 23, scope: !57, atomGroup: 48, atomRank: 2)
!139 = !DILocation(line: 97, column: 14, scope: !57, atomGroup: 48, atomRank: 1)
!140 = !DILocation(line: 99, column: 20, scope: !57)
!141 = !DILocation(line: 99, column: 27, scope: !57, atomGroup: 49, atomRank: 2)
!142 = !DILocation(line: 99, column: 11, scope: !57, atomGroup: 49, atomRank: 1)
!143 = !DILocation(line: 101, column: 1, scope: !27, atomGroup: 50, atomRank: 1)
!144 = !DISubprogram(name: "Port_atanf", scope: !145, file: !145, line: 10, type: !146, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!145 = !DIFile(filename: "port/include/port_libm.h", directory: "/src")
!146 = !DISubroutineType(types: !147)
!147 = !{!3, !3}
!148 = !DISubprogram(name: "Port_fabsf", scope: !145, file: !145, line: 14, type: !146, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
