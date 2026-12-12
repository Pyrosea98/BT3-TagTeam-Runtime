; ModuleID = '/src/port/third_party/newlib_libm/kf_tan.c'
source_filename = "/src/port/third_party/newlib_libm/kf_tan.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @__kernel_tanf(float noundef %0, float noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !27 {
    #dbg_value(float %0, !31, !DIExpression(), !66)
    #dbg_value(float %1, !32, !DIExpression(), !66)
    #dbg_value(i32 %2, !33, !DIExpression(), !66)
    #dbg_value(float %0, !43, !DIExpression(), !67)
  %4 = bitcast float %0 to i32, !dbg !68
    #dbg_value(i32 %4, !42, !DIExpression(), !66)
  %5 = and i32 %4, 2147483647, !dbg !69
    #dbg_value(i32 %5, !39, !DIExpression(), !66)
  %6 = icmp samesign ult i32 %5, 830472192, !dbg !70
  %7 = fptosi float %0 to i32
  %8 = icmp eq i32 %7, 0
  %9 = select i1 %6, i1 %8, i1 false, !dbg !72
  br i1 %9, label %10, label %21, !dbg !72

10:                                               ; preds = %3
  %11 = add nsw i32 %2, 1, !dbg !73
  %12 = or i32 %11, %5, !dbg !78
  %13 = icmp eq i32 %12, 0, !dbg !79
  br i1 %13, label %14, label %17, !dbg !80

14:                                               ; preds = %10
  %15 = tail call float @Port_fabsf(float noundef %0) #3, !dbg !81
  %16 = fdiv float 1.000000e+00, %15, !dbg !82
  br label %98, !dbg !83

17:                                               ; preds = %10
  %18 = icmp eq i32 %2, 1, !dbg !84
  %19 = fdiv float -1.000000e+00, %0, !dbg !85
  %20 = select i1 %18, float %0, float %19, !dbg !85
  br label %98, !dbg !86

21:                                               ; preds = %3
  %22 = icmp samesign ugt i32 %5, 1059889471, !dbg !87
  br i1 %22, label %23, label %31, !dbg !89

23:                                               ; preds = %21
  %24 = icmp slt i32 %4, 0, !dbg !90
  %25 = fneg float %1, !dbg !93
  %26 = select i1 %24, float %25, float %1, !dbg !93
  %27 = tail call float @llvm.fabs.f32(float %0), !dbg !93
    #dbg_value(float %27, !31, !DIExpression(), !66)
    #dbg_value(float %26, !32, !DIExpression(), !66)
  %28 = fsub float 0x3FE921FB40000000, %27, !dbg !94
    #dbg_value(float %28, !34, !DIExpression(), !66)
  %29 = fsub float 0x3E64442CE0000000, %26, !dbg !95
    #dbg_value(float %29, !37, !DIExpression(), !66)
  %30 = fadd float %28, %29, !dbg !96
    #dbg_value(float %30, !31, !DIExpression(), !66)
    #dbg_value(float 0.000000e+00, !32, !DIExpression(), !66)
  br label %31, !dbg !97

31:                                               ; preds = %23, %21
  %32 = phi float [ 0.000000e+00, %23 ], [ %1, %21 ]
  %33 = phi float [ %30, %23 ], [ %0, %21 ]
    #dbg_value(float %33, !31, !DIExpression(), !66)
    #dbg_value(float %32, !32, !DIExpression(), !66)
  %34 = fmul float %33, %33, !dbg !98
    #dbg_value(float %34, !34, !DIExpression(), !66)
  %35 = fmul float %34, %34, !dbg !99
    #dbg_value(float %35, !37, !DIExpression(), !66)
  %36 = fmul float %35, 0x3EF375CBC0000000, !dbg !100
  %37 = fsub float 0x3F147E88A0000000, %36, !dbg !101
  %38 = fmul float %35, %37, !dbg !102
  %39 = fadd float %38, 0x3F4344D8E0000000, !dbg !103
  %40 = fmul float %35, %39, !dbg !104
  %41 = fadd float %40, 0x3F6D6D22C0000000, !dbg !105
  %42 = fmul float %35, %41, !dbg !106
  %43 = fadd float %42, 0x3F9664F460000000, !dbg !107
  %44 = fmul float %35, %43, !dbg !108
  %45 = fadd float %44, 0x3FC1111120000000, !dbg !109
    #dbg_value(float %45, !35, !DIExpression(), !66)
  %46 = fmul float %35, 0x3EFB2A7080000000, !dbg !110
  %47 = fadd float %46, 0x3F12B80F40000000, !dbg !111
  %48 = fmul float %35, %47, !dbg !112
  %49 = fadd float %48, 0x3F3026F700000000, !dbg !113
  %50 = fmul float %35, %49, !dbg !114
  %51 = fadd float %50, 0x3F57DBC8E0000000, !dbg !115
  %52 = fmul float %35, %51, !dbg !116
  %53 = fadd float %52, 0x3F8226E3C0000000, !dbg !117
  %54 = fmul float %35, %53, !dbg !118
  %55 = fadd float %54, 0x3FABA1BA20000000, !dbg !119
  %56 = fmul float %34, %55, !dbg !120
    #dbg_value(float %56, !36, !DIExpression(), !66)
  %57 = fmul float %33, %34, !dbg !121
    #dbg_value(float %57, !38, !DIExpression(), !66)
  %58 = fadd float %45, %56, !dbg !122
  %59 = fmul float %57, %58, !dbg !123
  %60 = fadd float %32, %59, !dbg !124
  %61 = fmul float %34, %60, !dbg !125
  %62 = fadd float %32, %61, !dbg !126
    #dbg_value(float %62, !35, !DIExpression(), !66)
  %63 = fmul float %57, 0x3FD5555560000000, !dbg !127
  %64 = fadd float %63, %62, !dbg !128
    #dbg_value(float %64, !35, !DIExpression(), !66)
  %65 = fadd float %33, %64, !dbg !129
    #dbg_value(float %65, !37, !DIExpression(), !66)
  br i1 %22, label %66, label %80, !dbg !130

66:                                               ; preds = %31
  %67 = sitofp i32 %2 to float, !dbg !132
    #dbg_value(float %67, !36, !DIExpression(), !66)
  %68 = lshr i32 %4, 30, !dbg !134
  %69 = and i32 %68, 2, !dbg !135
  %70 = sub nsw i32 1, %69, !dbg !136
  %71 = sitofp i32 %70 to float, !dbg !137
  %72 = fmul float %65, %65, !dbg !138
  %73 = fadd float %65, %67, !dbg !139
  %74 = fdiv float %72, %73, !dbg !140
  %75 = fsub float %74, %64, !dbg !141
  %76 = fsub float %33, %75, !dbg !142
  %77 = fmul float %76, 2.000000e+00, !dbg !143
  %78 = fsub float %67, %77, !dbg !144
  %79 = fmul float %78, %71, !dbg !145
  br label %98, !dbg !146

80:                                               ; preds = %31
  %81 = icmp eq i32 %2, 1, !dbg !147
  br i1 %81, label %98, label %82, !dbg !148

82:                                               ; preds = %80
    #dbg_value(float %65, !34, !DIExpression(), !66)
    #dbg_value(float %65, !58, !DIExpression(), !149)
  %83 = bitcast float %65 to i32, !dbg !150
    #dbg_value(i32 %83, !57, !DIExpression(), !151)
  %84 = and i32 %83, -4096, !dbg !152
  %85 = bitcast i32 %84 to float, !dbg !153
    #dbg_value(float %85, !60, !DIExpression(), !154)
    #dbg_value(float %85, !34, !DIExpression(), !66)
  %86 = fsub float %85, %33, !dbg !155
  %87 = fsub float %64, %86, !dbg !156
    #dbg_value(float %87, !36, !DIExpression(), !66)
  %88 = fdiv float -1.000000e+00, %65, !dbg !157
    #dbg_value(float %88, !53, !DIExpression(), !151)
    #dbg_value(float %88, !56, !DIExpression(), !151)
    #dbg_value(float %88, !62, !DIExpression(), !158)
  %89 = bitcast float %88 to i32, !dbg !159
    #dbg_value(i32 %89, !57, !DIExpression(), !151)
  %90 = and i32 %89, -4096, !dbg !160
  %91 = bitcast i32 %90 to float, !dbg !161
    #dbg_value(float %91, !64, !DIExpression(), !162)
    #dbg_value(float %91, !56, !DIExpression(), !151)
  %92 = fmul float %85, %91, !dbg !163
  %93 = fadd float %92, 1.000000e+00, !dbg !164
    #dbg_value(float %93, !38, !DIExpression(), !66)
  %94 = fmul float %87, %91, !dbg !165
  %95 = fadd float %93, %94, !dbg !166
  %96 = fmul float %88, %95, !dbg !167
  %97 = fadd float %96, %91, !dbg !168
  br label %98

98:                                               ; preds = %80, %82, %66, %17, %14
  %99 = phi float [ %16, %14 ], [ %20, %17 ], [ %79, %66 ], [ %97, %82 ], [ %65, %80 ], !dbg !66
  ret float %99, !dbg !169
}

; Function Attrs: noimplicitfloat
declare !dbg !170 dso_local float @Port_fabsf(float noundef) local_unnamed_addr #1

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.fabs.f32(float) #2

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #3 = { nobuiltin noimplicitfloat nounwind "no-builtins" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!19, !20, !21, !22, !23, !24, !25}
!llvm.ident = !{!26}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !2, globals: !5, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/port/third_party/newlib_libm/kf_tan.c", directory: "/src")
!2 = !{!3, !4}
!3 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!4 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!5 = !{!6, !10, !12, !14}
!6 = !DIGlobalVariableExpression(var: !7, expr: !DIExpression(DW_OP_constu, 1065353216, DW_OP_stack_value))
!7 = distinct !DIGlobalVariable(name: "one", scope: !0, file: !8, line: 22, type: !9, isLocal: true, isDefinition: true)
!8 = !DIFile(filename: "port/third_party/newlib_libm/kf_tan.c", directory: "/src")
!9 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !4)
!10 = !DIGlobalVariableExpression(var: !11, expr: !DIExpression(DW_OP_constu, 1061752794, DW_OP_stack_value))
!11 = distinct !DIGlobalVariable(name: "pio4", scope: !0, file: !8, line: 23, type: !9, isLocal: true, isDefinition: true)
!12 = !DIGlobalVariableExpression(var: !13, expr: !DIExpression(DW_OP_constu, 857874791, DW_OP_stack_value))
!13 = distinct !DIGlobalVariable(name: "pio4lo", scope: !0, file: !8, line: 24, type: !9, isLocal: true, isDefinition: true)
!14 = !DIGlobalVariableExpression(var: !15, expr: !DIExpression())
!15 = distinct !DIGlobalVariable(name: "T", scope: !0, file: !8, line: 25, type: !16, isLocal: true, isDefinition: true)
!16 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 416, elements: !17)
!17 = !{!18}
!18 = !DISubrange(count: 13)
!19 = !{i32 7, !"Dwarf Version", i32 4}
!20 = !{i32 2, !"Debug Info Version", i32 3}
!21 = !{i32 1, !"wchar_size", i32 2}
!22 = !{i32 8, !"PIC Level", i32 2}
!23 = !{i32 7, !"uwtable", i32 2}
!24 = !{i32 1, !"MaxTLSAlign", i32 65536}
!25 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!26 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!27 = distinct !DISubprogram(name: "__kernel_tanf", scope: !8, file: !8, line: 42, type: !28, scopeLine: 47, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !30, keyInstructions: true)
!28 = !DISubroutineType(types: !29)
!29 = !{!4, !4, !4, !3}
!30 = !{!31, !32, !33, !34, !35, !36, !37, !38, !39, !42, !43, !53, !56, !57, !58, !60, !62, !64}
!31 = !DILocalVariable(name: "x", arg: 1, scope: !27, file: !8, line: 42, type: !4)
!32 = !DILocalVariable(name: "y", arg: 2, scope: !27, file: !8, line: 42, type: !4)
!33 = !DILocalVariable(name: "iy", arg: 3, scope: !27, file: !8, line: 42, type: !3)
!34 = !DILocalVariable(name: "z", scope: !27, file: !8, line: 48, type: !4)
!35 = !DILocalVariable(name: "r", scope: !27, file: !8, line: 48, type: !4)
!36 = !DILocalVariable(name: "v", scope: !27, file: !8, line: 48, type: !4)
!37 = !DILocalVariable(name: "w", scope: !27, file: !8, line: 48, type: !4)
!38 = !DILocalVariable(name: "s", scope: !27, file: !8, line: 48, type: !4)
!39 = !DILocalVariable(name: "ix", scope: !27, file: !8, line: 49, type: !40)
!40 = !DIDerivedType(tag: DW_TAG_typedef, name: "int32_t", file: !41, line: 39, baseType: !3)
!41 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/stdint.h", directory: "")
!42 = !DILocalVariable(name: "hx", scope: !27, file: !8, line: 49, type: !40)
!43 = !DILocalVariable(name: "gf_u", scope: !44, file: !8, line: 50, type: !45)
!44 = distinct !DILexicalBlock(scope: !27, file: !8, line: 50, column: 5)
!45 = !DIDerivedType(tag: DW_TAG_typedef, name: "ieee_float_shape_type", file: !46, line: 345, baseType: !47)
!46 = !DIFile(filename: "port/third_party/newlib_libm/fdlibm.h", directory: "/src")
!47 = distinct !DICompositeType(tag: DW_TAG_union_type, file: !46, line: 341, size: 32, elements: !48)
!48 = !{!49, !50}
!49 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !47, file: !46, line: 343, baseType: !4, size: 32)
!50 = !DIDerivedType(tag: DW_TAG_member, name: "word", scope: !47, file: !46, line: 344, baseType: !51, size: 32)
!51 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint32_t", file: !41, line: 40, baseType: !52)
!52 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!53 = !DILocalVariable(name: "a", scope: !54, file: !8, line: 84, type: !4)
!54 = distinct !DILexicalBlock(scope: !55, file: !8, line: 81, column: 7)
!55 = distinct !DILexicalBlock(scope: !27, file: !8, line: 80, column: 5)
!56 = !DILocalVariable(name: "t", scope: !54, file: !8, line: 84, type: !4)
!57 = !DILocalVariable(name: "i", scope: !54, file: !8, line: 85, type: !40)
!58 = !DILocalVariable(name: "gf_u", scope: !59, file: !8, line: 87, type: !45)
!59 = distinct !DILexicalBlock(scope: !54, file: !8, line: 87, column: 9)
!60 = !DILocalVariable(name: "sf_u", scope: !61, file: !8, line: 88, type: !45)
!61 = distinct !DILexicalBlock(scope: !54, file: !8, line: 88, column: 9)
!62 = !DILocalVariable(name: "gf_u", scope: !63, file: !8, line: 91, type: !45)
!63 = distinct !DILexicalBlock(scope: !54, file: !8, line: 91, column: 9)
!64 = !DILocalVariable(name: "sf_u", scope: !65, file: !8, line: 92, type: !45)
!65 = distinct !DILexicalBlock(scope: !54, file: !8, line: 92, column: 9)
!66 = !DILocation(line: 0, scope: !27)
!67 = !DILocation(line: 0, scope: !44)
!68 = !DILocation(line: 50, column: 65, scope: !44, atomGroup: 2, atomRank: 2)
!69 = !DILocation(line: 51, column: 9, scope: !27, atomGroup: 3, atomRank: 2)
!70 = !DILocation(line: 52, column: 7, scope: !71, atomGroup: 4, atomRank: 2)
!71 = distinct !DILexicalBlock(scope: !27, file: !8, line: 52, column: 5)
!72 = !DILocation(line: 52, column: 7, scope: !71, atomGroup: 4, atomRank: 1)
!73 = !DILocation(line: 54, column: 13, scope: !74)
!74 = distinct !DILexicalBlock(scope: !75, file: !8, line: 54, column: 6)
!75 = distinct !DILexicalBlock(scope: !76, file: !8, line: 53, column: 21)
!76 = distinct !DILexicalBlock(scope: !77, file: !8, line: 53, column: 10)
!77 = distinct !DILexicalBlock(scope: !71, file: !8, line: 53, column: 6)
!78 = !DILocation(line: 54, column: 9, scope: !74)
!79 = !DILocation(line: 54, column: 17, scope: !74, atomGroup: 6, atomRank: 2)
!80 = !DILocation(line: 54, column: 17, scope: !74, atomGroup: 6, atomRank: 1)
!81 = !DILocation(line: 54, column: 33, scope: !74)
!82 = !DILocation(line: 54, column: 32, scope: !74, atomGroup: 7, atomRank: 2)
!83 = !DILocation(line: 54, column: 22, scope: !74, atomGroup: 7, atomRank: 1)
!84 = !DILocation(line: 55, column: 18, scope: !74, atomGroup: 9, atomRank: 2)
!85 = !DILocation(line: 55, column: 15, scope: !74, atomGroup: 9, atomRank: 1)
!86 = !DILocation(line: 55, column: 8, scope: !74, atomGroup: 8, atomRank: 1)
!87 = !DILocation(line: 58, column: 7, scope: !88, atomGroup: 10, atomRank: 2)
!88 = distinct !DILexicalBlock(scope: !27, file: !8, line: 58, column: 5)
!89 = !DILocation(line: 58, column: 7, scope: !88, atomGroup: 10, atomRank: 1)
!90 = !DILocation(line: 59, column: 11, scope: !91, atomGroup: 11, atomRank: 2)
!91 = distinct !DILexicalBlock(scope: !92, file: !8, line: 59, column: 9)
!92 = distinct !DILexicalBlock(scope: !88, file: !8, line: 58, column: 21)
!93 = !DILocation(line: 59, column: 11, scope: !91, atomGroup: 11, atomRank: 1)
!94 = !DILocation(line: 60, column: 14, scope: !92, atomGroup: 14, atomRank: 2)
!95 = !DILocation(line: 61, column: 16, scope: !92, atomGroup: 15, atomRank: 2)
!96 = !DILocation(line: 62, column: 11, scope: !92, atomGroup: 16, atomRank: 2)
!97 = !DILocation(line: 63, column: 2, scope: !92)
!98 = !DILocation(line: 64, column: 7, scope: !27, atomGroup: 18, atomRank: 2)
!99 = !DILocation(line: 65, column: 7, scope: !27, atomGroup: 19, atomRank: 2)
!100 = !DILocation(line: 70, column: 44, scope: !27)
!101 = !DILocation(line: 70, column: 42, scope: !27)
!102 = !DILocation(line: 70, column: 36, scope: !27)
!103 = !DILocation(line: 70, column: 34, scope: !27)
!104 = !DILocation(line: 70, column: 28, scope: !27)
!105 = !DILocation(line: 70, column: 26, scope: !27)
!106 = !DILocation(line: 70, column: 20, scope: !27)
!107 = !DILocation(line: 70, column: 18, scope: !27)
!108 = !DILocation(line: 70, column: 12, scope: !27)
!109 = !DILocation(line: 70, column: 10, scope: !27, atomGroup: 20, atomRank: 2)
!110 = !DILocation(line: 71, column: 48, scope: !27)
!111 = !DILocation(line: 71, column: 46, scope: !27)
!112 = !DILocation(line: 71, column: 39, scope: !27)
!113 = !DILocation(line: 71, column: 37, scope: !27)
!114 = !DILocation(line: 71, column: 31, scope: !27)
!115 = !DILocation(line: 71, column: 29, scope: !27)
!116 = !DILocation(line: 71, column: 23, scope: !27)
!117 = !DILocation(line: 71, column: 21, scope: !27)
!118 = !DILocation(line: 71, column: 15, scope: !27)
!119 = !DILocation(line: 71, column: 13, scope: !27)
!120 = !DILocation(line: 71, column: 7, scope: !27, atomGroup: 21, atomRank: 2)
!121 = !DILocation(line: 72, column: 7, scope: !27, atomGroup: 22, atomRank: 2)
!122 = !DILocation(line: 73, column: 17, scope: !27)
!123 = !DILocation(line: 73, column: 14, scope: !27)
!124 = !DILocation(line: 73, column: 20, scope: !27)
!125 = !DILocation(line: 73, column: 11, scope: !27)
!126 = !DILocation(line: 73, column: 8, scope: !27, atomGroup: 23, atomRank: 2)
!127 = !DILocation(line: 74, column: 11, scope: !27)
!128 = !DILocation(line: 74, column: 4, scope: !27, atomGroup: 24, atomRank: 2)
!129 = !DILocation(line: 75, column: 7, scope: !27, atomGroup: 25, atomRank: 2)
!130 = !DILocation(line: 76, column: 7, scope: !131, atomGroup: 26, atomRank: 1)
!131 = distinct !DILexicalBlock(scope: !27, file: !8, line: 76, column: 5)
!132 = !DILocation(line: 77, column: 10, scope: !133, atomGroup: 27, atomRank: 2)
!133 = distinct !DILexicalBlock(scope: !131, file: !8, line: 76, column: 21)
!134 = !DILocation(line: 78, column: 27, scope: !133)
!135 = !DILocation(line: 78, column: 32, scope: !133)
!136 = !DILocation(line: 78, column: 22, scope: !133)
!137 = !DILocation(line: 78, column: 13, scope: !133)
!138 = !DILocation(line: 78, column: 59, scope: !133)
!139 = !DILocation(line: 78, column: 64, scope: !133)
!140 = !DILocation(line: 78, column: 61, scope: !133)
!141 = !DILocation(line: 78, column: 67, scope: !133)
!142 = !DILocation(line: 78, column: 56, scope: !133)
!143 = !DILocation(line: 78, column: 53, scope: !133)
!144 = !DILocation(line: 78, column: 39, scope: !133)
!145 = !DILocation(line: 78, column: 36, scope: !133, atomGroup: 28, atomRank: 2)
!146 = !DILocation(line: 78, column: 6, scope: !133, atomGroup: 28, atomRank: 1)
!147 = !DILocation(line: 80, column: 7, scope: !55, atomGroup: 29, atomRank: 2)
!148 = !DILocation(line: 80, column: 7, scope: !55, atomGroup: 29, atomRank: 1)
!149 = !DILocation(line: 0, scope: !59)
!150 = !DILocation(line: 87, column: 68, scope: !59, atomGroup: 33, atomRank: 2)
!151 = !DILocation(line: 0, scope: !54)
!152 = !DILocation(line: 88, column: 53, scope: !61, atomGroup: 34, atomRank: 2)
!153 = !DILocation(line: 88, column: 49, scope: !61, atomGroup: 34, atomRank: 1)
!154 = !DILocation(line: 0, scope: !61)
!155 = !DILocation(line: 89, column: 15, scope: !54)
!156 = !DILocation(line: 89, column: 11, scope: !54, atomGroup: 36, atomRank: 2)
!157 = !DILocation(line: 90, column: 28, scope: !54, atomGroup: 37, atomRank: 2)
!158 = !DILocation(line: 0, scope: !63)
!159 = !DILocation(line: 91, column: 68, scope: !63, atomGroup: 40, atomRank: 2)
!160 = !DILocation(line: 92, column: 53, scope: !65, atomGroup: 41, atomRank: 2)
!161 = !DILocation(line: 92, column: 49, scope: !65, atomGroup: 41, atomRank: 1)
!162 = !DILocation(line: 0, scope: !65)
!163 = !DILocation(line: 93, column: 25, scope: !54)
!164 = !DILocation(line: 93, column: 23, scope: !54, atomGroup: 43, atomRank: 2)
!165 = !DILocation(line: 94, column: 21, scope: !54)
!166 = !DILocation(line: 94, column: 19, scope: !54)
!167 = !DILocation(line: 94, column: 16, scope: !54)
!168 = !DILocation(line: 94, column: 14, scope: !54, atomGroup: 44, atomRank: 2)
!169 = !DILocation(line: 96, column: 1, scope: !27, atomGroup: 45, atomRank: 1)
!170 = !DISubprogram(name: "Port_fabsf", scope: !171, file: !171, line: 14, type: !172, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!171 = !DIFile(filename: "port/include/port_libm.h", directory: "/src")
!172 = !DISubroutineType(types: !173)
!173 = !{!4, !4}
