; ModuleID = '/src/port/third_party/newlib_libm/ef_acos.c'
source_filename = "/src/port/third_party/newlib_libm/ef_acos.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @__ieee754_acosf(float noundef %0) local_unnamed_addr #0 !dbg !42 {
    #dbg_value(float %0, !46, !DIExpression(), !78)
    #dbg_value(float %0, !60, !DIExpression(), !79)
  %2 = bitcast float %0 to i32, !dbg !80
    #dbg_value(i32 %2, !55, !DIExpression(), !78)
  %3 = and i32 %2, 2147483647, !dbg !81
    #dbg_value(i32 %3, !59, !DIExpression(), !78)
  %4 = icmp eq i32 %3, 1065353216, !dbg !82
  br i1 %4, label %5, label %8, !dbg !84

5:                                                ; preds = %1
  %6 = icmp sgt i32 %2, 0, !dbg !85
  %7 = select i1 %6, float 0.000000e+00, float 0x400921FB60000000, !dbg !88
  br label %109, !dbg !88

8:                                                ; preds = %1
  %9 = icmp samesign ugt i32 %3, 1065353216, !dbg !89
  br i1 %9, label %10, label %13, !dbg !91

10:                                               ; preds = %8
  %11 = fsub float %0, %0, !dbg !92
  %12 = fdiv float %11, %11, !dbg !94
  br label %109, !dbg !95

13:                                               ; preds = %8
  %14 = icmp samesign ult i32 %3, 1056964608, !dbg !96
  br i1 %14, label %15, label %43, !dbg !97

15:                                               ; preds = %13
  %16 = icmp samesign ult i32 %3, 587202561, !dbg !98
  br i1 %16, label %109, label %17, !dbg !101

17:                                               ; preds = %15
  %18 = fmul float %0, %0, !dbg !102
    #dbg_value(float %18, !47, !DIExpression(), !78)
  %19 = fmul float %18, 0x3F023DE100000000, !dbg !103
  %20 = fadd float %19, 0x3F49EFE080000000, !dbg !104
  %21 = fmul float %18, %20, !dbg !105
  %22 = fadd float %21, 0xBFA48228C0000000, !dbg !106
  %23 = fmul float %18, %22, !dbg !107
  %24 = fadd float %23, 0x3FC9C15500000000, !dbg !108
  %25 = fmul float %18, %24, !dbg !109
  %26 = fadd float %25, 0xBFD4D611E0000000, !dbg !110
  %27 = fmul float %18, %26, !dbg !111
  %28 = fadd float %27, 0x3FC5555540000000, !dbg !112
  %29 = fmul float %18, %28, !dbg !113
    #dbg_value(float %29, !48, !DIExpression(), !78)
  %30 = fmul float %18, 0x3FB3B8C5A0000000, !dbg !114
  %31 = fadd float %30, 0xBFE6066C00000000, !dbg !115
  %32 = fmul float %18, %31, !dbg !116
  %33 = fadd float %32, 0x40002AE580000000, !dbg !117
  %34 = fmul float %18, %33, !dbg !118
  %35 = fadd float %34, 0xC0033A2700000000, !dbg !119
  %36 = fmul float %18, %35, !dbg !120
  %37 = fadd float %36, 1.000000e+00, !dbg !121
    #dbg_value(float %37, !49, !DIExpression(), !78)
  %38 = fdiv float %29, %37, !dbg !122
    #dbg_value(float %38, !50, !DIExpression(), !78)
  %39 = fmul float %0, %38, !dbg !123
  %40 = fsub float 0x3E74442D00000000, %39, !dbg !124
  %41 = fsub float %40, %0, !dbg !125
  %42 = fadd float %41, 0x3FF921FB40000000, !dbg !125
  br label %109, !dbg !126

43:                                               ; preds = %13
  %44 = icmp slt i32 %2, 0, !dbg !127
  br i1 %44, label %45, label %74, !dbg !128

45:                                               ; preds = %43
  %46 = fadd float %0, 1.000000e+00, !dbg !129
  %47 = fmul float %46, 5.000000e-01, !dbg !131
    #dbg_value(float %47, !47, !DIExpression(), !78)
  %48 = fmul float %47, 0x3F023DE100000000, !dbg !132
  %49 = fadd float %48, 0x3F49EFE080000000, !dbg !133
  %50 = fmul float %47, %49, !dbg !134
  %51 = fadd float %50, 0xBFA48228C0000000, !dbg !135
  %52 = fmul float %47, %51, !dbg !136
  %53 = fadd float %52, 0x3FC9C15500000000, !dbg !137
  %54 = fmul float %47, %53, !dbg !138
  %55 = fadd float %54, 0xBFD4D611E0000000, !dbg !139
  %56 = fmul float %47, %55, !dbg !140
  %57 = fadd float %56, 0x3FC5555540000000, !dbg !141
  %58 = fmul float %47, %57, !dbg !142
    #dbg_value(float %58, !48, !DIExpression(), !78)
  %59 = fmul float %47, 0x3FB3B8C5A0000000, !dbg !143
  %60 = fadd float %59, 0xBFE6066C00000000, !dbg !144
  %61 = fmul float %47, %60, !dbg !145
  %62 = fadd float %61, 0x40002AE580000000, !dbg !146
  %63 = fmul float %47, %62, !dbg !147
  %64 = fadd float %63, 0xC0033A2700000000, !dbg !148
  %65 = fmul float %47, %64, !dbg !149
  %66 = fadd float %65, 1.000000e+00, !dbg !150
    #dbg_value(float %66, !49, !DIExpression(), !78)
  %67 = tail call float @__ieee754_sqrtf(float noundef %47) #2, !dbg !151
    #dbg_value(float %67, !52, !DIExpression(), !78)
  %68 = fdiv float %58, %66, !dbg !152
    #dbg_value(float %68, !50, !DIExpression(), !78)
  %69 = fmul float %68, %67, !dbg !153
  %70 = fadd float %69, 0xBE74442D00000000, !dbg !154
    #dbg_value(float %70, !51, !DIExpression(), !78)
  %71 = fadd float %67, %70, !dbg !155
  %72 = fmul float %71, 2.000000e+00, !dbg !156
  %73 = fsub float 0x400921FB40000000, %72, !dbg !157
  br label %109, !dbg !158

74:                                               ; preds = %43
  %75 = fsub float 1.000000e+00, %0, !dbg !159
  %76 = fmul float %75, 5.000000e-01, !dbg !160
    #dbg_value(float %76, !47, !DIExpression(), !78)
  %77 = tail call float @__ieee754_sqrtf(float noundef %76) #2, !dbg !161
    #dbg_value(float %77, !52, !DIExpression(), !78)
    #dbg_value(float %77, !54, !DIExpression(), !78)
    #dbg_value(float %77, !74, !DIExpression(), !162)
  %78 = bitcast float %77 to i32, !dbg !163
    #dbg_value(i32 %78, !70, !DIExpression(), !164)
  %79 = and i32 %78, -4096, !dbg !165
  %80 = bitcast i32 %79 to float, !dbg !166
    #dbg_value(float %80, !76, !DIExpression(), !167)
    #dbg_value(float %80, !54, !DIExpression(), !78)
  %81 = fmul float %80, %80, !dbg !168
  %82 = fsub float %76, %81, !dbg !169
  %83 = fadd float %77, %80, !dbg !170
  %84 = fdiv float %82, %83, !dbg !171
    #dbg_value(float %84, !53, !DIExpression(), !78)
  %85 = fmul float %76, 0x3F023DE100000000, !dbg !172
  %86 = fadd float %85, 0x3F49EFE080000000, !dbg !173
  %87 = fmul float %76, %86, !dbg !174
  %88 = fadd float %87, 0xBFA48228C0000000, !dbg !175
  %89 = fmul float %76, %88, !dbg !176
  %90 = fadd float %89, 0x3FC9C15500000000, !dbg !177
  %91 = fmul float %76, %90, !dbg !178
  %92 = fadd float %91, 0xBFD4D611E0000000, !dbg !179
  %93 = fmul float %76, %92, !dbg !180
  %94 = fadd float %93, 0x3FC5555540000000, !dbg !181
  %95 = fmul float %76, %94, !dbg !182
    #dbg_value(float %95, !48, !DIExpression(), !78)
  %96 = fmul float %76, 0x3FB3B8C5A0000000, !dbg !183
  %97 = fadd float %96, 0xBFE6066C00000000, !dbg !184
  %98 = fmul float %76, %97, !dbg !185
  %99 = fadd float %98, 0x40002AE580000000, !dbg !186
  %100 = fmul float %76, %99, !dbg !187
  %101 = fadd float %100, 0xC0033A2700000000, !dbg !188
  %102 = fmul float %76, %101, !dbg !189
  %103 = fadd float %102, 1.000000e+00, !dbg !190
    #dbg_value(float %103, !49, !DIExpression(), !78)
  %104 = fdiv float %95, %103, !dbg !191
    #dbg_value(float %104, !50, !DIExpression(), !78)
  %105 = fmul float %104, %77, !dbg !192
  %106 = fadd float %105, %84, !dbg !193
    #dbg_value(float %106, !51, !DIExpression(), !78)
  %107 = fadd float %106, %80, !dbg !194
  %108 = fmul float %107, 2.000000e+00, !dbg !195
  br label %109

109:                                              ; preds = %15, %5, %74, %45, %17, %10
  %110 = phi float [ %7, %5 ], [ %108, %74 ], [ %12, %10 ], [ %73, %45 ], [ %42, %17 ], [ 0x3FF921FB60000000, %15 ], !dbg !78
  ret float %110, !dbg !196
}

; Function Attrs: noimplicitfloat
declare !dbg !197 dso_local float @__ieee754_sqrtf(float noundef) local_unnamed_addr #1

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { nobuiltin noimplicitfloat nounwind "no-builtins" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!34, !35, !36, !37, !38, !39, !40}
!llvm.ident = !{!41}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, globals: !2, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/port/third_party/newlib_libm/ef_acos.c", directory: "/src")
!2 = !{!3, !8, !10, !12, !14, !16, !18, !20, !22, !24, !26, !28, !30, !32}
!3 = !DIGlobalVariableExpression(var: !4, expr: !DIExpression(DW_OP_constu, 1078530010, DW_OP_stack_value))
!4 = distinct !DIGlobalVariable(name: "pi", scope: !0, file: !5, line: 24, type: !6, isLocal: true, isDefinition: true)
!5 = !DIFile(filename: "port/third_party/newlib_libm/ef_acos.c", directory: "/src")
!6 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !7)
!7 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!8 = !DIGlobalVariableExpression(var: !9, expr: !DIExpression(DW_OP_constu, 866263400, DW_OP_stack_value))
!9 = distinct !DIGlobalVariable(name: "pio2_lo", scope: !0, file: !5, line: 26, type: !6, isLocal: true, isDefinition: true)
!10 = !DIGlobalVariableExpression(var: !11, expr: !DIExpression(DW_OP_constu, 1070141402, DW_OP_stack_value))
!11 = distinct !DIGlobalVariable(name: "pio2_hi", scope: !0, file: !5, line: 25, type: !6, isLocal: true, isDefinition: true)
!12 = !DIGlobalVariableExpression(var: !13, expr: !DIExpression(DW_OP_constu, 1042983594, DW_OP_stack_value))
!13 = distinct !DIGlobalVariable(name: "pS0", scope: !0, file: !5, line: 27, type: !6, isLocal: true, isDefinition: true)
!14 = !DIGlobalVariableExpression(var: !15, expr: !DIExpression(DW_OP_constu, 3198595215, DW_OP_stack_value))
!15 = distinct !DIGlobalVariable(name: "pS1", scope: !0, file: !5, line: 28, type: !6, isLocal: true, isDefinition: true)
!16 = !DIGlobalVariableExpression(var: !17, expr: !DIExpression(DW_OP_constu, 1045301928, DW_OP_stack_value))
!17 = distinct !DIGlobalVariable(name: "pS2", scope: !0, file: !5, line: 29, type: !6, isLocal: true, isDefinition: true)
!18 = !DIGlobalVariableExpression(var: !19, expr: !DIExpression(DW_OP_constu, 3173257542, DW_OP_stack_value))
!19 = distinct !DIGlobalVariable(name: "pS3", scope: !0, file: !5, line: 30, type: !6, isLocal: true, isDefinition: true)
!20 = !DIGlobalVariableExpression(var: !21, expr: !DIExpression(DW_OP_constu, 978288388, DW_OP_stack_value))
!21 = distinct !DIGlobalVariable(name: "pS4", scope: !0, file: !5, line: 31, type: !6, isLocal: true, isDefinition: true)
!22 = !DIGlobalVariableExpression(var: !23, expr: !DIExpression(DW_OP_constu, 940699400, DW_OP_stack_value))
!23 = distinct !DIGlobalVariable(name: "pS5", scope: !0, file: !5, line: 32, type: !6, isLocal: true, isDefinition: true)
!24 = !DIGlobalVariableExpression(var: !25, expr: !DIExpression(DW_OP_constu, 1065353216, DW_OP_stack_value))
!25 = distinct !DIGlobalVariable(name: "one", scope: !0, file: !5, line: 23, type: !6, isLocal: true, isDefinition: true)
!26 = !DIGlobalVariableExpression(var: !27, expr: !DIExpression(DW_OP_constu, 3222917432, DW_OP_stack_value))
!27 = distinct !DIGlobalVariable(name: "qS1", scope: !0, file: !5, line: 33, type: !6, isLocal: true, isDefinition: true)
!28 = !DIGlobalVariableExpression(var: !29, expr: !DIExpression(DW_OP_constu, 1073829676, DW_OP_stack_value))
!29 = distinct !DIGlobalVariable(name: "qS2", scope: !0, file: !5, line: 34, type: !6, isLocal: true, isDefinition: true)
!30 = !DIGlobalVariableExpression(var: !31, expr: !DIExpression(DW_OP_constu, 3207607136, DW_OP_stack_value))
!31 = distinct !DIGlobalVariable(name: "qS3", scope: !0, file: !5, line: 35, type: !6, isLocal: true, isDefinition: true)
!32 = !DIGlobalVariableExpression(var: !33, expr: !DIExpression(DW_OP_constu, 1033750061, DW_OP_stack_value))
!33 = distinct !DIGlobalVariable(name: "qS4", scope: !0, file: !5, line: 36, type: !6, isLocal: true, isDefinition: true)
!34 = !{i32 7, !"Dwarf Version", i32 4}
!35 = !{i32 2, !"Debug Info Version", i32 3}
!36 = !{i32 1, !"wchar_size", i32 2}
!37 = !{i32 8, !"PIC Level", i32 2}
!38 = !{i32 7, !"uwtable", i32 2}
!39 = !{i32 1, !"MaxTLSAlign", i32 65536}
!40 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!41 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!42 = distinct !DISubprogram(name: "__ieee754_acosf", scope: !5, file: !5, line: 39, type: !43, scopeLine: 44, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !45, keyInstructions: true)
!43 = !DISubroutineType(types: !44)
!44 = !{!7, !7}
!45 = !{!46, !47, !48, !49, !50, !51, !52, !53, !54, !55, !59, !60, !70, !74, !76}
!46 = !DILocalVariable(name: "x", arg: 1, scope: !42, file: !5, line: 39, type: !7)
!47 = !DILocalVariable(name: "z", scope: !42, file: !5, line: 45, type: !7)
!48 = !DILocalVariable(name: "p", scope: !42, file: !5, line: 45, type: !7)
!49 = !DILocalVariable(name: "q", scope: !42, file: !5, line: 45, type: !7)
!50 = !DILocalVariable(name: "r", scope: !42, file: !5, line: 45, type: !7)
!51 = !DILocalVariable(name: "w", scope: !42, file: !5, line: 45, type: !7)
!52 = !DILocalVariable(name: "s", scope: !42, file: !5, line: 45, type: !7)
!53 = !DILocalVariable(name: "c", scope: !42, file: !5, line: 45, type: !7)
!54 = !DILocalVariable(name: "df", scope: !42, file: !5, line: 45, type: !7)
!55 = !DILocalVariable(name: "hx", scope: !42, file: !5, line: 46, type: !56)
!56 = !DIDerivedType(tag: DW_TAG_typedef, name: "int32_t", file: !57, line: 39, baseType: !58)
!57 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/stdint.h", directory: "")
!58 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!59 = !DILocalVariable(name: "ix", scope: !42, file: !5, line: 46, type: !56)
!60 = !DILocalVariable(name: "gf_u", scope: !61, file: !5, line: 47, type: !62)
!61 = distinct !DILexicalBlock(scope: !42, file: !5, line: 47, column: 5)
!62 = !DIDerivedType(tag: DW_TAG_typedef, name: "ieee_float_shape_type", file: !63, line: 345, baseType: !64)
!63 = !DIFile(filename: "port/third_party/newlib_libm/fdlibm.h", directory: "/src")
!64 = distinct !DICompositeType(tag: DW_TAG_union_type, file: !63, line: 341, size: 32, elements: !65)
!65 = !{!66, !67}
!66 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !64, file: !63, line: 343, baseType: !7, size: 32)
!67 = !DIDerivedType(tag: DW_TAG_member, name: "word", scope: !64, file: !63, line: 344, baseType: !68, size: 32)
!68 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint32_t", file: !57, line: 40, baseType: !69)
!69 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!70 = !DILocalVariable(name: "idf", scope: !71, file: !5, line: 71, type: !56)
!71 = distinct !DILexicalBlock(scope: !72, file: !5, line: 70, column: 9)
!72 = distinct !DILexicalBlock(scope: !73, file: !5, line: 62, column: 13)
!73 = distinct !DILexicalBlock(scope: !42, file: !5, line: 55, column: 5)
!74 = !DILocalVariable(name: "gf_u", scope: !75, file: !5, line: 75, type: !62)
!75 = distinct !DILexicalBlock(scope: !71, file: !5, line: 75, column: 9)
!76 = !DILocalVariable(name: "sf_u", scope: !77, file: !5, line: 76, type: !62)
!77 = distinct !DILexicalBlock(scope: !71, file: !5, line: 76, column: 9)
!78 = !DILocation(line: 0, scope: !42)
!79 = !DILocation(line: 0, scope: !61)
!80 = !DILocation(line: 47, column: 65, scope: !61, atomGroup: 2, atomRank: 2)
!81 = !DILocation(line: 48, column: 9, scope: !42, atomGroup: 3, atomRank: 2)
!82 = !DILocation(line: 49, column: 7, scope: !83, atomGroup: 4, atomRank: 2)
!83 = distinct !DILexicalBlock(scope: !42, file: !5, line: 49, column: 5)
!84 = !DILocation(line: 49, column: 7, scope: !83, atomGroup: 4, atomRank: 1)
!85 = !DILocation(line: 50, column: 11, scope: !86, atomGroup: 5, atomRank: 2)
!86 = distinct !DILexicalBlock(scope: !87, file: !5, line: 50, column: 9)
!87 = distinct !DILexicalBlock(scope: !83, file: !5, line: 49, column: 21)
!88 = !DILocation(line: 0, scope: !86)
!89 = !DILocation(line: 52, column: 14, scope: !90, atomGroup: 8, atomRank: 2)
!90 = distinct !DILexicalBlock(scope: !83, file: !5, line: 52, column: 12)
!91 = !DILocation(line: 52, column: 14, scope: !90, atomGroup: 8, atomRank: 1)
!92 = !DILocation(line: 53, column: 15, scope: !93)
!93 = distinct !DILexicalBlock(scope: !90, file: !5, line: 52, column: 27)
!94 = !DILocation(line: 53, column: 18, scope: !93, atomGroup: 9, atomRank: 2)
!95 = !DILocation(line: 53, column: 6, scope: !93, atomGroup: 9, atomRank: 1)
!96 = !DILocation(line: 55, column: 7, scope: !73, atomGroup: 10, atomRank: 2)
!97 = !DILocation(line: 55, column: 7, scope: !73, atomGroup: 10, atomRank: 1)
!98 = !DILocation(line: 56, column: 11, scope: !99, atomGroup: 11, atomRank: 2)
!99 = distinct !DILexicalBlock(scope: !100, file: !5, line: 56, column: 9)
!100 = distinct !DILexicalBlock(scope: !73, file: !5, line: 55, column: 20)
!101 = !DILocation(line: 56, column: 11, scope: !99, atomGroup: 11, atomRank: 1)
!102 = !DILocation(line: 57, column: 11, scope: !100, atomGroup: 13, atomRank: 2)
!103 = !DILocation(line: 58, column: 46, scope: !100)
!104 = !DILocation(line: 58, column: 44, scope: !100)
!105 = !DILocation(line: 58, column: 39, scope: !100)
!106 = !DILocation(line: 58, column: 37, scope: !100)
!107 = !DILocation(line: 58, column: 32, scope: !100)
!108 = !DILocation(line: 58, column: 30, scope: !100)
!109 = !DILocation(line: 58, column: 25, scope: !100)
!110 = !DILocation(line: 58, column: 23, scope: !100)
!111 = !DILocation(line: 58, column: 18, scope: !100)
!112 = !DILocation(line: 58, column: 16, scope: !100)
!113 = !DILocation(line: 58, column: 11, scope: !100, atomGroup: 14, atomRank: 2)
!114 = !DILocation(line: 59, column: 36, scope: !100)
!115 = !DILocation(line: 59, column: 34, scope: !100)
!116 = !DILocation(line: 59, column: 29, scope: !100)
!117 = !DILocation(line: 59, column: 27, scope: !100)
!118 = !DILocation(line: 59, column: 22, scope: !100)
!119 = !DILocation(line: 59, column: 20, scope: !100)
!120 = !DILocation(line: 59, column: 15, scope: !100)
!121 = !DILocation(line: 59, column: 13, scope: !100, atomGroup: 15, atomRank: 2)
!122 = !DILocation(line: 60, column: 11, scope: !100, atomGroup: 16, atomRank: 2)
!123 = !DILocation(line: 61, column: 38, scope: !100)
!124 = !DILocation(line: 61, column: 36, scope: !100)
!125 = !DILocation(line: 61, column: 21, scope: !100, atomGroup: 17, atomRank: 2)
!126 = !DILocation(line: 61, column: 6, scope: !100, atomGroup: 17, atomRank: 1)
!127 = !DILocation(line: 62, column: 15, scope: !72, atomGroup: 18, atomRank: 2)
!128 = !DILocation(line: 62, column: 15, scope: !72, atomGroup: 18, atomRank: 1)
!129 = !DILocation(line: 63, column: 14, scope: !130)
!130 = distinct !DILexicalBlock(scope: !72, file: !5, line: 62, column: 19)
!131 = !DILocation(line: 63, column: 17, scope: !130, atomGroup: 19, atomRank: 2)
!132 = !DILocation(line: 64, column: 46, scope: !130)
!133 = !DILocation(line: 64, column: 44, scope: !130)
!134 = !DILocation(line: 64, column: 39, scope: !130)
!135 = !DILocation(line: 64, column: 37, scope: !130)
!136 = !DILocation(line: 64, column: 32, scope: !130)
!137 = !DILocation(line: 64, column: 30, scope: !130)
!138 = !DILocation(line: 64, column: 25, scope: !130)
!139 = !DILocation(line: 64, column: 23, scope: !130)
!140 = !DILocation(line: 64, column: 18, scope: !130)
!141 = !DILocation(line: 64, column: 16, scope: !130)
!142 = !DILocation(line: 64, column: 11, scope: !130, atomGroup: 20, atomRank: 2)
!143 = !DILocation(line: 65, column: 36, scope: !130)
!144 = !DILocation(line: 65, column: 34, scope: !130)
!145 = !DILocation(line: 65, column: 29, scope: !130)
!146 = !DILocation(line: 65, column: 27, scope: !130)
!147 = !DILocation(line: 65, column: 22, scope: !130)
!148 = !DILocation(line: 65, column: 20, scope: !130)
!149 = !DILocation(line: 65, column: 15, scope: !130)
!150 = !DILocation(line: 65, column: 13, scope: !130, atomGroup: 21, atomRank: 2)
!151 = !DILocation(line: 66, column: 10, scope: !130, atomGroup: 22, atomRank: 2)
!152 = !DILocation(line: 67, column: 11, scope: !130, atomGroup: 23, atomRank: 2)
!153 = !DILocation(line: 68, column: 11, scope: !130)
!154 = !DILocation(line: 68, column: 13, scope: !130, atomGroup: 24, atomRank: 2)
!155 = !DILocation(line: 69, column: 34, scope: !130)
!156 = !DILocation(line: 69, column: 31, scope: !130)
!157 = !DILocation(line: 69, column: 16, scope: !130, atomGroup: 25, atomRank: 2)
!158 = !DILocation(line: 69, column: 6, scope: !130, atomGroup: 25, atomRank: 1)
!159 = !DILocation(line: 72, column: 14, scope: !71)
!160 = !DILocation(line: 72, column: 17, scope: !71, atomGroup: 26, atomRank: 2)
!161 = !DILocation(line: 73, column: 10, scope: !71, atomGroup: 27, atomRank: 2)
!162 = !DILocation(line: 0, scope: !75)
!163 = !DILocation(line: 75, column: 71, scope: !75, atomGroup: 30, atomRank: 2)
!164 = !DILocation(line: 0, scope: !71)
!165 = !DILocation(line: 76, column: 55, scope: !77, atomGroup: 31, atomRank: 2)
!166 = !DILocation(line: 76, column: 49, scope: !77, atomGroup: 31, atomRank: 1)
!167 = !DILocation(line: 0, scope: !77)
!168 = !DILocation(line: 77, column: 15, scope: !71)
!169 = !DILocation(line: 77, column: 12, scope: !71)
!170 = !DILocation(line: 77, column: 22, scope: !71)
!171 = !DILocation(line: 77, column: 19, scope: !71, atomGroup: 33, atomRank: 2)
!172 = !DILocation(line: 78, column: 46, scope: !71)
!173 = !DILocation(line: 78, column: 44, scope: !71)
!174 = !DILocation(line: 78, column: 39, scope: !71)
!175 = !DILocation(line: 78, column: 37, scope: !71)
!176 = !DILocation(line: 78, column: 32, scope: !71)
!177 = !DILocation(line: 78, column: 30, scope: !71)
!178 = !DILocation(line: 78, column: 25, scope: !71)
!179 = !DILocation(line: 78, column: 23, scope: !71)
!180 = !DILocation(line: 78, column: 18, scope: !71)
!181 = !DILocation(line: 78, column: 16, scope: !71)
!182 = !DILocation(line: 78, column: 11, scope: !71, atomGroup: 34, atomRank: 2)
!183 = !DILocation(line: 79, column: 36, scope: !71)
!184 = !DILocation(line: 79, column: 34, scope: !71)
!185 = !DILocation(line: 79, column: 29, scope: !71)
!186 = !DILocation(line: 79, column: 27, scope: !71)
!187 = !DILocation(line: 79, column: 22, scope: !71)
!188 = !DILocation(line: 79, column: 20, scope: !71)
!189 = !DILocation(line: 79, column: 15, scope: !71)
!190 = !DILocation(line: 79, column: 13, scope: !71, atomGroup: 35, atomRank: 2)
!191 = !DILocation(line: 80, column: 11, scope: !71, atomGroup: 36, atomRank: 2)
!192 = !DILocation(line: 81, column: 11, scope: !71)
!193 = !DILocation(line: 81, column: 13, scope: !71, atomGroup: 37, atomRank: 2)
!194 = !DILocation(line: 82, column: 30, scope: !71)
!195 = !DILocation(line: 82, column: 26, scope: !71, atomGroup: 38, atomRank: 2)
!196 = !DILocation(line: 84, column: 1, scope: !42, atomGroup: 39, atomRank: 1)
!197 = !DISubprogram(name: "__ieee754_sqrtf", scope: !63, file: !63, line: 196, type: !43, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
