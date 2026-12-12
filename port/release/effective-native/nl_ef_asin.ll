; ModuleID = '/src/port/third_party/newlib_libm/ef_asin.c'
source_filename = "/src/port/third_party/newlib_libm/ef_asin.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @__ieee754_asinf(float noundef %0) local_unnamed_addr #0 !dbg !44 {
    #dbg_value(float %0, !48, !DIExpression(), !78)
    #dbg_value(float %0, !61, !DIExpression(), !79)
  %2 = bitcast float %0 to i32, !dbg !80
    #dbg_value(i32 %2, !56, !DIExpression(), !78)
  %3 = and i32 %2, 2147483647, !dbg !81
    #dbg_value(i32 %3, !60, !DIExpression(), !78)
  %4 = icmp eq i32 %3, 1065353216, !dbg !82
  br i1 %4, label %5, label %9, !dbg !84

5:                                                ; preds = %1
  %6 = fmul float %0, 0x3FF921FB60000000, !dbg !85
  %7 = fmul float %0, 0x3E6777A5C0000000, !dbg !87
  %8 = fsub float %6, %7, !dbg !88
  br label %100, !dbg !89

9:                                                ; preds = %1
  %10 = icmp samesign ugt i32 %3, 1065353216, !dbg !90
  br i1 %10, label %11, label %14, !dbg !92

11:                                               ; preds = %9
  %12 = fsub float %0, %0, !dbg !93
  %13 = fdiv float %12, %12, !dbg !95
  br label %100, !dbg !96

14:                                               ; preds = %9
  %15 = icmp samesign ult i32 %3, 1056964608, !dbg !97
  br i1 %15, label %16, label %45, !dbg !99

16:                                               ; preds = %14
  %17 = icmp samesign ult i32 %3, 838860800, !dbg !100
  br i1 %17, label %18, label %21, !dbg !103

18:                                               ; preds = %16
  %19 = fadd float %0, 0x46293E5920000000, !dbg !104
  %20 = fcmp ogt float %19, 1.000000e+00, !dbg !107
  br i1 %20, label %100, label %45, !dbg !108

21:                                               ; preds = %16
  %22 = fmul float %0, %0, !dbg !109
    #dbg_value(float %22, !49, !DIExpression(), !78)
  %23 = fmul float %22, 0x3F023DE100000000, !dbg !111
  %24 = fadd float %23, 0x3F49EFE080000000, !dbg !112
  %25 = fmul float %22, %24, !dbg !113
  %26 = fadd float %25, 0xBFA48228C0000000, !dbg !114
  %27 = fmul float %22, %26, !dbg !115
  %28 = fadd float %27, 0x3FC9C15500000000, !dbg !116
  %29 = fmul float %22, %28, !dbg !117
  %30 = fadd float %29, 0xBFD4D611E0000000, !dbg !118
  %31 = fmul float %22, %30, !dbg !119
  %32 = fadd float %31, 0x3FC5555540000000, !dbg !120
  %33 = fmul float %22, %32, !dbg !121
    #dbg_value(float %33, !51, !DIExpression(), !78)
  %34 = fmul float %22, 0x3FB3B8C5A0000000, !dbg !122
  %35 = fadd float %34, 0xBFE6066C00000000, !dbg !123
  %36 = fmul float %22, %35, !dbg !124
  %37 = fadd float %36, 0x40002AE580000000, !dbg !125
  %38 = fmul float %22, %37, !dbg !126
  %39 = fadd float %38, 0xC0033A2700000000, !dbg !127
  %40 = fmul float %22, %39, !dbg !128
  %41 = fadd float %40, 1.000000e+00, !dbg !129
    #dbg_value(float %41, !52, !DIExpression(), !78)
  %42 = fdiv float %33, %41, !dbg !130
    #dbg_value(float %42, !50, !DIExpression(), !78)
  %43 = fmul float %0, %42, !dbg !131
  %44 = fadd float %0, %43, !dbg !132
  br label %100, !dbg !133

45:                                               ; preds = %18, %14
  %46 = tail call float @Port_fabsf(float noundef %0) #2, !dbg !134
  %47 = fsub float 1.000000e+00, %46, !dbg !135
    #dbg_value(float %47, !50, !DIExpression(), !78)
  %48 = fmul float %47, 5.000000e-01, !dbg !136
    #dbg_value(float %48, !49, !DIExpression(), !78)
  %49 = fmul float %48, 0x3F023DE100000000, !dbg !137
  %50 = fadd float %49, 0x3F49EFE080000000, !dbg !138
  %51 = fmul float %48, %50, !dbg !139
  %52 = fadd float %51, 0xBFA48228C0000000, !dbg !140
  %53 = fmul float %48, %52, !dbg !141
  %54 = fadd float %53, 0x3FC9C15500000000, !dbg !142
  %55 = fmul float %48, %54, !dbg !143
  %56 = fadd float %55, 0xBFD4D611E0000000, !dbg !144
  %57 = fmul float %48, %56, !dbg !145
  %58 = fadd float %57, 0x3FC5555540000000, !dbg !146
  %59 = fmul float %48, %58, !dbg !147
    #dbg_value(float %59, !51, !DIExpression(), !78)
  %60 = fmul float %48, 0x3FB3B8C5A0000000, !dbg !148
  %61 = fadd float %60, 0xBFE6066C00000000, !dbg !149
  %62 = fmul float %48, %61, !dbg !150
  %63 = fadd float %62, 0x40002AE580000000, !dbg !151
  %64 = fmul float %48, %63, !dbg !152
  %65 = fadd float %64, 0xC0033A2700000000, !dbg !153
  %66 = fmul float %48, %65, !dbg !154
  %67 = fadd float %66, 1.000000e+00, !dbg !155
    #dbg_value(float %67, !52, !DIExpression(), !78)
  %68 = tail call float @__ieee754_sqrtf(float noundef %48) #2, !dbg !156
    #dbg_value(float %68, !55, !DIExpression(), !78)
  %69 = icmp samesign ugt i32 %3, 1064933785, !dbg !157
  br i1 %69, label %70, label %77, !dbg !158

70:                                               ; preds = %45
  %71 = fdiv float %59, %67, !dbg !159
    #dbg_value(float %71, !50, !DIExpression(), !78)
  %72 = fmul float %68, %71, !dbg !161
  %73 = fadd float %68, %72, !dbg !162
  %74 = fmul float %73, 2.000000e+00, !dbg !163
  %75 = fadd float %74, 0x3E6777A5C0000000, !dbg !164
  %76 = fsub float 0x3FF921FB60000000, %75, !dbg !165
    #dbg_value(float %76, !49, !DIExpression(), !78)
  br label %95, !dbg !166

77:                                               ; preds = %45
    #dbg_value(float %68, !50, !DIExpression(), !78)
    #dbg_value(float %68, !74, !DIExpression(), !167)
  %78 = bitcast float %68 to i32, !dbg !168
    #dbg_value(i32 %78, !71, !DIExpression(), !169)
  %79 = and i32 %78, -4096, !dbg !170
  %80 = bitcast i32 %79 to float, !dbg !171
    #dbg_value(float %80, !76, !DIExpression(), !172)
    #dbg_value(float %80, !50, !DIExpression(), !78)
  %81 = fmul float %80, %80, !dbg !173
  %82 = fsub float %48, %81, !dbg !174
  %83 = fadd float %68, %80, !dbg !175
  %84 = fdiv float %82, %83, !dbg !176
    #dbg_value(float %84, !53, !DIExpression(), !78)
  %85 = fdiv float %59, %67, !dbg !177
    #dbg_value(float %85, !54, !DIExpression(), !78)
  %86 = fmul float %68, 2.000000e+00, !dbg !178
  %87 = fmul float %86, %85, !dbg !179
  %88 = fmul float %84, 2.000000e+00, !dbg !180
  %89 = fsub float 0xBE6777A5C0000000, %88, !dbg !181
    #dbg_value(float poison, !51, !DIExpression(), !78)
  %90 = fmul float %80, 2.000000e+00, !dbg !182
  %91 = fsub float 0x3FE921FB60000000, %90, !dbg !183
    #dbg_value(float %91, !52, !DIExpression(), !78)
  %92 = fsub float %89, %87, !dbg !184
  %93 = fadd float %91, %92, !dbg !184
  %94 = fadd float %93, 0x3FE921FB60000000, !dbg !184
    #dbg_value(float %94, !49, !DIExpression(), !78)
  br label %95

95:                                               ; preds = %77, %70
  %96 = phi float [ %76, %70 ], [ %94, %77 ], !dbg !185
    #dbg_value(float %96, !49, !DIExpression(), !78)
  %97 = icmp sgt i32 %2, 0, !dbg !186
  %98 = fneg float %96
  %99 = select i1 %97, float %96, float %98, !dbg !188
  br label %100, !dbg !188

100:                                              ; preds = %95, %18, %21, %11, %5
  %101 = phi float [ %8, %5 ], [ %13, %11 ], [ %44, %21 ], [ %0, %18 ], [ %99, %95 ], !dbg !78
  ret float %101, !dbg !189
}

; Function Attrs: noimplicitfloat
declare !dbg !190 dso_local float @Port_fabsf(float noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !192 dso_local float @__ieee754_sqrtf(float noundef) local_unnamed_addr #1

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { nobuiltin noimplicitfloat nounwind "no-builtins" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!36, !37, !38, !39, !40, !41, !42}
!llvm.ident = !{!43}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, globals: !2, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/port/third_party/newlib_libm/ef_asin.c", directory: "/src")
!2 = !{!3, !8, !10, !12, !14, !16, !18, !20, !22, !24, !26, !28, !30, !32, !34}
!3 = !DIGlobalVariableExpression(var: !4, expr: !DIExpression(DW_OP_constu, 1070141403, DW_OP_stack_value))
!4 = distinct !DIGlobalVariable(name: "pio2_hi", scope: !0, file: !5, line: 25, type: !6, isLocal: true, isDefinition: true)
!5 = !DIFile(filename: "port/third_party/newlib_libm/ef_asin.c", directory: "/src")
!6 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !7)
!7 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!8 = !DIGlobalVariableExpression(var: !9, expr: !DIExpression(DW_OP_constu, 3007036718, DW_OP_stack_value))
!9 = distinct !DIGlobalVariable(name: "pio2_lo", scope: !0, file: !5, line: 26, type: !6, isLocal: true, isDefinition: true)
!10 = !DIGlobalVariableExpression(var: !11, expr: !DIExpression(DW_OP_constu, 1900671689, DW_OP_stack_value))
!11 = distinct !DIGlobalVariable(name: "huge", scope: !0, file: !5, line: 24, type: !6, isLocal: true, isDefinition: true)
!12 = !DIGlobalVariableExpression(var: !13, expr: !DIExpression(DW_OP_constu, 1065353216, DW_OP_stack_value))
!13 = distinct !DIGlobalVariable(name: "one", scope: !0, file: !5, line: 23, type: !6, isLocal: true, isDefinition: true)
!14 = !DIGlobalVariableExpression(var: !15, expr: !DIExpression(DW_OP_constu, 1042983594, DW_OP_stack_value))
!15 = distinct !DIGlobalVariable(name: "pS0", scope: !0, file: !5, line: 29, type: !6, isLocal: true, isDefinition: true)
!16 = !DIGlobalVariableExpression(var: !17, expr: !DIExpression(DW_OP_constu, 3198595215, DW_OP_stack_value))
!17 = distinct !DIGlobalVariable(name: "pS1", scope: !0, file: !5, line: 30, type: !6, isLocal: true, isDefinition: true)
!18 = !DIGlobalVariableExpression(var: !19, expr: !DIExpression(DW_OP_constu, 1045301928, DW_OP_stack_value))
!19 = distinct !DIGlobalVariable(name: "pS2", scope: !0, file: !5, line: 31, type: !6, isLocal: true, isDefinition: true)
!20 = !DIGlobalVariableExpression(var: !21, expr: !DIExpression(DW_OP_constu, 3173257542, DW_OP_stack_value))
!21 = distinct !DIGlobalVariable(name: "pS3", scope: !0, file: !5, line: 32, type: !6, isLocal: true, isDefinition: true)
!22 = !DIGlobalVariableExpression(var: !23, expr: !DIExpression(DW_OP_constu, 978288388, DW_OP_stack_value))
!23 = distinct !DIGlobalVariable(name: "pS4", scope: !0, file: !5, line: 33, type: !6, isLocal: true, isDefinition: true)
!24 = !DIGlobalVariableExpression(var: !25, expr: !DIExpression(DW_OP_constu, 940699400, DW_OP_stack_value))
!25 = distinct !DIGlobalVariable(name: "pS5", scope: !0, file: !5, line: 34, type: !6, isLocal: true, isDefinition: true)
!26 = !DIGlobalVariableExpression(var: !27, expr: !DIExpression(DW_OP_constu, 3222917432, DW_OP_stack_value))
!27 = distinct !DIGlobalVariable(name: "qS1", scope: !0, file: !5, line: 35, type: !6, isLocal: true, isDefinition: true)
!28 = !DIGlobalVariableExpression(var: !29, expr: !DIExpression(DW_OP_constu, 1073829676, DW_OP_stack_value))
!29 = distinct !DIGlobalVariable(name: "qS2", scope: !0, file: !5, line: 36, type: !6, isLocal: true, isDefinition: true)
!30 = !DIGlobalVariableExpression(var: !31, expr: !DIExpression(DW_OP_constu, 3207607136, DW_OP_stack_value))
!31 = distinct !DIGlobalVariable(name: "qS3", scope: !0, file: !5, line: 37, type: !6, isLocal: true, isDefinition: true)
!32 = !DIGlobalVariableExpression(var: !33, expr: !DIExpression(DW_OP_constu, 1033750061, DW_OP_stack_value))
!33 = distinct !DIGlobalVariable(name: "qS4", scope: !0, file: !5, line: 38, type: !6, isLocal: true, isDefinition: true)
!34 = !DIGlobalVariableExpression(var: !35, expr: !DIExpression(DW_OP_constu, 1061752795, DW_OP_stack_value))
!35 = distinct !DIGlobalVariable(name: "pio4_hi", scope: !0, file: !5, line: 27, type: !6, isLocal: true, isDefinition: true)
!36 = !{i32 7, !"Dwarf Version", i32 4}
!37 = !{i32 2, !"Debug Info Version", i32 3}
!38 = !{i32 1, !"wchar_size", i32 2}
!39 = !{i32 8, !"PIC Level", i32 2}
!40 = !{i32 7, !"uwtable", i32 2}
!41 = !{i32 1, !"MaxTLSAlign", i32 65536}
!42 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!43 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!44 = distinct !DISubprogram(name: "__ieee754_asinf", scope: !5, file: !5, line: 41, type: !45, scopeLine: 46, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !47, keyInstructions: true)
!45 = !DISubroutineType(types: !46)
!46 = !{!7, !7}
!47 = !{!48, !49, !50, !51, !52, !53, !54, !55, !56, !60, !61, !71, !74, !76}
!48 = !DILocalVariable(name: "x", arg: 1, scope: !44, file: !5, line: 41, type: !7)
!49 = !DILocalVariable(name: "t", scope: !44, file: !5, line: 47, type: !7)
!50 = !DILocalVariable(name: "w", scope: !44, file: !5, line: 47, type: !7)
!51 = !DILocalVariable(name: "p", scope: !44, file: !5, line: 47, type: !7)
!52 = !DILocalVariable(name: "q", scope: !44, file: !5, line: 47, type: !7)
!53 = !DILocalVariable(name: "c", scope: !44, file: !5, line: 47, type: !7)
!54 = !DILocalVariable(name: "r", scope: !44, file: !5, line: 47, type: !7)
!55 = !DILocalVariable(name: "s", scope: !44, file: !5, line: 47, type: !7)
!56 = !DILocalVariable(name: "hx", scope: !44, file: !5, line: 48, type: !57)
!57 = !DIDerivedType(tag: DW_TAG_typedef, name: "int32_t", file: !58, line: 39, baseType: !59)
!58 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/stdint.h", directory: "")
!59 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!60 = !DILocalVariable(name: "ix", scope: !44, file: !5, line: 48, type: !57)
!61 = !DILocalVariable(name: "gf_u", scope: !62, file: !5, line: 49, type: !63)
!62 = distinct !DILexicalBlock(scope: !44, file: !5, line: 49, column: 5)
!63 = !DIDerivedType(tag: DW_TAG_typedef, name: "ieee_float_shape_type", file: !64, line: 345, baseType: !65)
!64 = !DIFile(filename: "port/third_party/newlib_libm/fdlibm.h", directory: "/src")
!65 = distinct !DICompositeType(tag: DW_TAG_union_type, file: !64, line: 341, size: 32, elements: !66)
!66 = !{!67, !68}
!67 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !65, file: !64, line: 343, baseType: !7, size: 32)
!68 = !DIDerivedType(tag: DW_TAG_member, name: "word", scope: !65, file: !64, line: 344, baseType: !69, size: 32)
!69 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint32_t", file: !58, line: 40, baseType: !70)
!70 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!71 = !DILocalVariable(name: "iw", scope: !72, file: !5, line: 77, type: !57)
!72 = distinct !DILexicalBlock(scope: !73, file: !5, line: 76, column: 9)
!73 = distinct !DILexicalBlock(scope: !44, file: !5, line: 73, column: 5)
!74 = !DILocalVariable(name: "gf_u", scope: !75, file: !5, line: 79, type: !63)
!75 = distinct !DILexicalBlock(scope: !72, file: !5, line: 79, column: 9)
!76 = !DILocalVariable(name: "sf_u", scope: !77, file: !5, line: 80, type: !63)
!77 = distinct !DILexicalBlock(scope: !72, file: !5, line: 80, column: 9)
!78 = !DILocation(line: 0, scope: !44)
!79 = !DILocation(line: 0, scope: !62)
!80 = !DILocation(line: 49, column: 65, scope: !62, atomGroup: 2, atomRank: 2)
!81 = !DILocation(line: 50, column: 9, scope: !44, atomGroup: 3, atomRank: 2)
!82 = !DILocation(line: 51, column: 7, scope: !83, atomGroup: 4, atomRank: 2)
!83 = distinct !DILexicalBlock(scope: !44, file: !5, line: 51, column: 5)
!84 = !DILocation(line: 51, column: 7, scope: !83, atomGroup: 4, atomRank: 1)
!85 = !DILocation(line: 53, column: 14, scope: !86)
!86 = distinct !DILexicalBlock(scope: !83, file: !5, line: 51, column: 21)
!87 = !DILocation(line: 53, column: 24, scope: !86)
!88 = !DILocation(line: 53, column: 22, scope: !86, atomGroup: 5, atomRank: 2)
!89 = !DILocation(line: 53, column: 6, scope: !86, atomGroup: 5, atomRank: 1)
!90 = !DILocation(line: 54, column: 14, scope: !91, atomGroup: 6, atomRank: 2)
!91 = distinct !DILexicalBlock(scope: !83, file: !5, line: 54, column: 12)
!92 = !DILocation(line: 54, column: 14, scope: !91, atomGroup: 6, atomRank: 1)
!93 = !DILocation(line: 55, column: 15, scope: !94)
!94 = distinct !DILexicalBlock(scope: !91, file: !5, line: 54, column: 28)
!95 = !DILocation(line: 55, column: 18, scope: !94, atomGroup: 7, atomRank: 2)
!96 = !DILocation(line: 55, column: 6, scope: !94, atomGroup: 7, atomRank: 1)
!97 = !DILocation(line: 56, column: 15, scope: !98, atomGroup: 8, atomRank: 2)
!98 = distinct !DILexicalBlock(scope: !91, file: !5, line: 56, column: 13)
!99 = !DILocation(line: 56, column: 15, scope: !98, atomGroup: 8, atomRank: 1)
!100 = !DILocation(line: 57, column: 11, scope: !101, atomGroup: 9, atomRank: 2)
!101 = distinct !DILexicalBlock(scope: !102, file: !5, line: 57, column: 9)
!102 = distinct !DILexicalBlock(scope: !98, file: !5, line: 56, column: 28)
!103 = !DILocation(line: 57, column: 11, scope: !101, atomGroup: 9, atomRank: 1)
!104 = !DILocation(line: 58, column: 10, scope: !105)
!105 = distinct !DILexicalBlock(scope: !106, file: !5, line: 58, column: 6)
!106 = distinct !DILexicalBlock(scope: !101, file: !5, line: 57, column: 24)
!107 = !DILocation(line: 58, column: 12, scope: !105, atomGroup: 10, atomRank: 2)
!108 = !DILocation(line: 58, column: 12, scope: !105, atomGroup: 10, atomRank: 1)
!109 = !DILocation(line: 60, column: 8, scope: !110, atomGroup: 12, atomRank: 2)
!110 = distinct !DILexicalBlock(scope: !101, file: !5, line: 59, column: 18)
!111 = !DILocation(line: 61, column: 43, scope: !110)
!112 = !DILocation(line: 61, column: 41, scope: !110)
!113 = !DILocation(line: 61, column: 36, scope: !110)
!114 = !DILocation(line: 61, column: 34, scope: !110)
!115 = !DILocation(line: 61, column: 29, scope: !110)
!116 = !DILocation(line: 61, column: 27, scope: !110)
!117 = !DILocation(line: 61, column: 22, scope: !110)
!118 = !DILocation(line: 61, column: 20, scope: !110)
!119 = !DILocation(line: 61, column: 15, scope: !110)
!120 = !DILocation(line: 61, column: 13, scope: !110)
!121 = !DILocation(line: 61, column: 8, scope: !110, atomGroup: 13, atomRank: 2)
!122 = !DILocation(line: 62, column: 33, scope: !110)
!123 = !DILocation(line: 62, column: 31, scope: !110)
!124 = !DILocation(line: 62, column: 26, scope: !110)
!125 = !DILocation(line: 62, column: 24, scope: !110)
!126 = !DILocation(line: 62, column: 19, scope: !110)
!127 = !DILocation(line: 62, column: 17, scope: !110)
!128 = !DILocation(line: 62, column: 12, scope: !110)
!129 = !DILocation(line: 62, column: 10, scope: !110, atomGroup: 14, atomRank: 2)
!130 = !DILocation(line: 63, column: 8, scope: !110, atomGroup: 15, atomRank: 2)
!131 = !DILocation(line: 64, column: 13, scope: !110)
!132 = !DILocation(line: 64, column: 11, scope: !110, atomGroup: 16, atomRank: 2)
!133 = !DILocation(line: 64, column: 3, scope: !110, atomGroup: 16, atomRank: 1)
!134 = !DILocation(line: 68, column: 10, scope: !44)
!135 = !DILocation(line: 68, column: 9, scope: !44, atomGroup: 17, atomRank: 2)
!136 = !DILocation(line: 69, column: 7, scope: !44, atomGroup: 18, atomRank: 2)
!137 = !DILocation(line: 70, column: 42, scope: !44)
!138 = !DILocation(line: 70, column: 40, scope: !44)
!139 = !DILocation(line: 70, column: 35, scope: !44)
!140 = !DILocation(line: 70, column: 33, scope: !44)
!141 = !DILocation(line: 70, column: 28, scope: !44)
!142 = !DILocation(line: 70, column: 26, scope: !44)
!143 = !DILocation(line: 70, column: 21, scope: !44)
!144 = !DILocation(line: 70, column: 19, scope: !44)
!145 = !DILocation(line: 70, column: 14, scope: !44)
!146 = !DILocation(line: 70, column: 12, scope: !44)
!147 = !DILocation(line: 70, column: 7, scope: !44, atomGroup: 19, atomRank: 2)
!148 = !DILocation(line: 71, column: 32, scope: !44)
!149 = !DILocation(line: 71, column: 30, scope: !44)
!150 = !DILocation(line: 71, column: 25, scope: !44)
!151 = !DILocation(line: 71, column: 23, scope: !44)
!152 = !DILocation(line: 71, column: 18, scope: !44)
!153 = !DILocation(line: 71, column: 16, scope: !44)
!154 = !DILocation(line: 71, column: 11, scope: !44)
!155 = !DILocation(line: 71, column: 9, scope: !44, atomGroup: 20, atomRank: 2)
!156 = !DILocation(line: 72, column: 6, scope: !44, atomGroup: 21, atomRank: 2)
!157 = !DILocation(line: 73, column: 7, scope: !73, atomGroup: 22, atomRank: 2)
!158 = !DILocation(line: 73, column: 7, scope: !73, atomGroup: 22, atomRank: 1)
!159 = !DILocation(line: 74, column: 11, scope: !160, atomGroup: 23, atomRank: 2)
!160 = distinct !DILexicalBlock(scope: !73, file: !5, line: 73, column: 21)
!161 = !DILocation(line: 75, column: 37, scope: !160)
!162 = !DILocation(line: 75, column: 35, scope: !160)
!163 = !DILocation(line: 75, column: 32, scope: !160)
!164 = !DILocation(line: 75, column: 40, scope: !160)
!165 = !DILocation(line: 75, column: 17, scope: !160, atomGroup: 24, atomRank: 2)
!166 = !DILocation(line: 76, column: 2, scope: !160)
!167 = !DILocation(line: 0, scope: !75)
!168 = !DILocation(line: 79, column: 69, scope: !75, atomGroup: 27, atomRank: 2)
!169 = !DILocation(line: 0, scope: !72)
!170 = !DILocation(line: 80, column: 54, scope: !77, atomGroup: 28, atomRank: 2)
!171 = !DILocation(line: 80, column: 49, scope: !77, atomGroup: 28, atomRank: 1)
!172 = !DILocation(line: 0, scope: !77)
!173 = !DILocation(line: 81, column: 14, scope: !72)
!174 = !DILocation(line: 81, column: 12, scope: !72)
!175 = !DILocation(line: 81, column: 20, scope: !72)
!176 = !DILocation(line: 81, column: 17, scope: !72, atomGroup: 30, atomRank: 2)
!177 = !DILocation(line: 82, column: 11, scope: !72, atomGroup: 31, atomRank: 2)
!178 = !DILocation(line: 83, column: 23, scope: !72)
!179 = !DILocation(line: 83, column: 25, scope: !72)
!180 = !DILocation(line: 83, column: 50, scope: !72)
!181 = !DILocation(line: 83, column: 36, scope: !72)
!182 = !DILocation(line: 84, column: 31, scope: !72)
!183 = !DILocation(line: 84, column: 17, scope: !72, atomGroup: 33, atomRank: 2)
!184 = !DILocation(line: 85, column: 17, scope: !72, atomGroup: 34, atomRank: 2)
!185 = !DILocation(line: 0, scope: !73)
!186 = !DILocation(line: 87, column: 7, scope: !187, atomGroup: 35, atomRank: 2)
!187 = distinct !DILexicalBlock(scope: !44, file: !5, line: 87, column: 5)
!188 = !DILocation(line: 87, column: 7, scope: !187, atomGroup: 35, atomRank: 1)
!189 = !DILocation(line: 88, column: 1, scope: !44, atomGroup: 38, atomRank: 1)
!190 = !DISubprogram(name: "Port_fabsf", scope: !191, file: !191, line: 14, type: !45, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!191 = !DIFile(filename: "port/include/port_libm.h", directory: "/src")
!192 = !DISubprogram(name: "__ieee754_sqrtf", scope: !64, file: !64, line: 196, type: !45, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
