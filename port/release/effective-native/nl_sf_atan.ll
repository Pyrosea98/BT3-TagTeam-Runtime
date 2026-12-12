; ModuleID = '/src/port/third_party/newlib_libm/sf_atan.c'
source_filename = "/src/port/third_party/newlib_libm/sf_atan.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

@atanhi = internal unnamed_addr constant [4 x float] [float 0x3FDDAC6700000000, float 0x3FE921FB40000000, float 0x3FEF730BA0000000, float 0x3FF921FB40000000], align 16, !dbg !0
@atanlo = internal unnamed_addr constant [4 x float] [float 0x3E3586ED20000000, float 0x3E64442CE0000000, float 0x3E6281F680000000, float 0x3E74442D00000000], align 16, !dbg !12

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @Port_atanf(float noundef %0) local_unnamed_addr #0 !dbg !30 {
    #dbg_value(float %0, !34, !DIExpression(), !55)
    #dbg_value(float %0, !45, !DIExpression(), !56)
  %2 = bitcast float %0 to i32, !dbg !57
    #dbg_value(i32 %2, !43, !DIExpression(), !55)
  %3 = and i32 %2, 2147483647, !dbg !58
    #dbg_value(i32 %3, !39, !DIExpression(), !55)
  %4 = icmp samesign ugt i32 %3, 1350565887, !dbg !59
  br i1 %4, label %5, label %12, !dbg !61

5:                                                ; preds = %1
  %6 = icmp samesign ugt i32 %3, 2139095040, !dbg !62
  br i1 %6, label %7, label %9, !dbg !65

7:                                                ; preds = %5
  %8 = fadd float %0, %0, !dbg !66
  br label %84, !dbg !67

9:                                                ; preds = %5
  %10 = icmp sgt i32 %2, 0, !dbg !68
  %11 = select i1 %10, float 0x3FF921FB60000000, float 0xBFF921FB60000000, !dbg !70
  br label %84, !dbg !70

12:                                               ; preds = %1
  %13 = icmp samesign ult i32 %3, 1054867456, !dbg !71
  br i1 %13, label %14, label %19, !dbg !73

14:                                               ; preds = %12
  %15 = icmp samesign ult i32 %3, 822083584, !dbg !74
  %16 = fadd float %0, 0x46293E5920000000
  %17 = fcmp ogt float %16, 1.000000e+00
  %18 = and i1 %17, %15, !dbg !77
  br i1 %18, label %84, label %42, !dbg !77

19:                                               ; preds = %12
  %20 = tail call float @Port_fabsf(float noundef %0) #2, !dbg !78
    #dbg_value(float %20, !34, !DIExpression(), !55)
  %21 = icmp samesign ult i32 %3, 1066926080, !dbg !80
  br i1 %21, label %22, label %33, !dbg !82

22:                                               ; preds = %19
  %23 = icmp samesign ult i32 %3, 1060110336, !dbg !83
  br i1 %23, label %24, label %29, !dbg !86

24:                                               ; preds = %22
    #dbg_value(i32 0, !44, !DIExpression(), !55)
  %25 = fmul float %20, 2.000000e+00, !dbg !87
  %26 = fadd float %25, -1.000000e+00, !dbg !89
  %27 = fadd float %20, 2.000000e+00, !dbg !90
  %28 = fdiv float %26, %27, !dbg !91
    #dbg_value(float %28, !34, !DIExpression(), !55)
  br label %42, !dbg !92

29:                                               ; preds = %22
    #dbg_value(i32 1, !44, !DIExpression(), !55)
  %30 = fadd float %20, -1.000000e+00, !dbg !93
  %31 = fadd float %20, 1.000000e+00, !dbg !95
  %32 = fdiv float %30, %31, !dbg !96
    #dbg_value(float %32, !34, !DIExpression(), !55)
  br label %42

33:                                               ; preds = %19
  %34 = icmp samesign ult i32 %3, 1075576832, !dbg !97
  br i1 %34, label %35, label %40, !dbg !100

35:                                               ; preds = %33
    #dbg_value(i32 2, !44, !DIExpression(), !55)
  %36 = fadd float %20, -1.500000e+00, !dbg !101
  %37 = fmul float %20, 1.500000e+00, !dbg !103
  %38 = fadd float %37, 1.000000e+00, !dbg !104
  %39 = fdiv float %36, %38, !dbg !105
    #dbg_value(float %39, !34, !DIExpression(), !55)
  br label %42, !dbg !106

40:                                               ; preds = %33
    #dbg_value(i32 3, !44, !DIExpression(), !55)
  %41 = fdiv float -1.000000e+00, %20, !dbg !107
    #dbg_value(float %41, !34, !DIExpression(), !55)
  br label %42

42:                                               ; preds = %14, %29, %24, %40, %35
  %43 = phi float [ %41, %40 ], [ %28, %24 ], [ %32, %29 ], [ %39, %35 ], [ %0, %14 ]
  %44 = phi i64 [ 3, %40 ], [ 0, %24 ], [ 1, %29 ], [ 2, %35 ], [ 4294967295, %14 ], !dbg !109
    #dbg_value(i64 %44, !44, !DIExpression(), !55)
    #dbg_value(float %43, !34, !DIExpression(), !55)
  %45 = fmul float %43, %43, !dbg !110
    #dbg_value(float %45, !38, !DIExpression(), !55)
  %46 = fmul float %45, %45, !dbg !111
    #dbg_value(float %46, !35, !DIExpression(), !55)
  %47 = fmul float %46, 0x3F90AD3AE0000000, !dbg !112
  %48 = fadd float %47, 0x3FA97B4B20000000, !dbg !113
  %49 = fmul float %46, %48, !dbg !114
  %50 = fadd float %49, 0x3FB10D6680000000, !dbg !115
  %51 = fmul float %46, %50, !dbg !116
  %52 = fadd float %51, 0x3FB745CDC0000000, !dbg !117
  %53 = fmul float %46, %52, !dbg !118
  %54 = fadd float %53, 0x3FC2492480000000, !dbg !119
  %55 = fmul float %46, %54, !dbg !120
  %56 = fadd float %55, 0x3FD5555560000000, !dbg !121
  %57 = fmul float %45, %56, !dbg !122
    #dbg_value(float %57, !36, !DIExpression(), !55)
  %58 = fmul float %46, 0x3FA2B44420000000, !dbg !123
  %59 = fsub float 0xBFADDE2D40000000, %58, !dbg !124
  %60 = fmul float %46, %59, !dbg !125
  %61 = fadd float %60, 0xBFB3B0F2A0000000, !dbg !126
  %62 = fmul float %46, %61, !dbg !127
  %63 = fadd float %62, 0xBFBC71C700000000, !dbg !128
  %64 = fmul float %46, %63, !dbg !129
  %65 = fadd float %64, 0xBFC9999980000000, !dbg !130
  %66 = fmul float %46, %65, !dbg !131
    #dbg_value(float %66, !37, !DIExpression(), !55)
  br i1 %13, label %67, label %71, !dbg !132

67:                                               ; preds = %42
  %68 = fadd float %66, %57, !dbg !134
  %69 = fmul float %43, %68, !dbg !135
  %70 = fsub float %43, %69, !dbg !136
  br label %84, !dbg !137

71:                                               ; preds = %42
  %72 = getelementptr inbounds nuw float, ptr @atanhi, i64 %44, !dbg !138
  %73 = load float, ptr %72, align 4, !dbg !138
  %74 = fadd float %66, %57, !dbg !140
  %75 = fmul float %43, %74, !dbg !141
  %76 = getelementptr inbounds nuw float, ptr @atanlo, i64 %44, !dbg !142
  %77 = load float, ptr %76, align 4, !dbg !142
  %78 = fsub float %75, %77, !dbg !143
  %79 = fsub float %78, %43, !dbg !144
  %80 = fsub float %73, %79, !dbg !145
    #dbg_value(float %80, !38, !DIExpression(), !55)
  %81 = icmp slt i32 %2, 0, !dbg !146
  %82 = fneg float %80, !dbg !147
  %83 = select i1 %81, float %82, float %80, !dbg !147
  br label %84, !dbg !148

84:                                               ; preds = %14, %9, %71, %67, %7
  %85 = phi float [ %8, %7 ], [ %11, %9 ], [ %83, %71 ], [ %70, %67 ], [ %0, %14 ], !dbg !55
  ret float %85, !dbg !149
}

; Function Attrs: noimplicitfloat
declare !dbg !150 dso_local float @Port_fabsf(float noundef) local_unnamed_addr #1

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { nobuiltin noimplicitfloat nounwind "no-builtins" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!22, !23, !24, !25, !26, !27, !28}
!llvm.ident = !{!29}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "atanhi", scope: !2, file: !7, line: 20, type: !14, isLocal: true, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C89, file: !3, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, globals: !4, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/src/port/third_party/newlib_libm/sf_atan.c", directory: "/src")
!4 = !{!5, !10, !0, !12, !17}
!5 = !DIGlobalVariableExpression(var: !6, expr: !DIExpression(DW_OP_constu, 1900671689, DW_OP_stack_value))
!6 = distinct !DIGlobalVariable(name: "huge", scope: !2, file: !7, line: 65, type: !8, isLocal: true, isDefinition: true)
!7 = !DIFile(filename: "port/third_party/newlib_libm/sf_atan.c", directory: "/src")
!8 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !9)
!9 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!10 = !DIGlobalVariableExpression(var: !11, expr: !DIExpression(DW_OP_constu, 1065353216, DW_OP_stack_value))
!11 = distinct !DIGlobalVariable(name: "one", scope: !2, file: !7, line: 64, type: !8, isLocal: true, isDefinition: true)
!12 = !DIGlobalVariableExpression(var: !13, expr: !DIExpression())
!13 = distinct !DIGlobalVariable(name: "atanlo", scope: !2, file: !7, line: 31, type: !14, isLocal: true, isDefinition: true)
!14 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 128, elements: !15)
!15 = !{!16}
!16 = !DISubrange(count: 4)
!17 = !DIGlobalVariableExpression(var: !18, expr: !DIExpression())
!18 = distinct !DIGlobalVariable(name: "aT", scope: !2, file: !7, line: 42, type: !19, isLocal: true, isDefinition: true)
!19 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 352, elements: !20)
!20 = !{!21}
!21 = !DISubrange(count: 11)
!22 = !{i32 7, !"Dwarf Version", i32 4}
!23 = !{i32 2, !"Debug Info Version", i32 3}
!24 = !{i32 1, !"wchar_size", i32 2}
!25 = !{i32 8, !"PIC Level", i32 2}
!26 = !{i32 7, !"uwtable", i32 2}
!27 = !{i32 1, !"MaxTLSAlign", i32 65536}
!28 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!29 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!30 = distinct !DISubprogram(name: "Port_atanf", scope: !7, file: !7, line: 68, type: !31, scopeLine: 73, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !33, keyInstructions: true)
!31 = !DISubroutineType(types: !32)
!32 = !{!9, !9}
!33 = !{!34, !35, !36, !37, !38, !39, !43, !44, !45}
!34 = !DILocalVariable(name: "x", arg: 1, scope: !30, file: !7, line: 68, type: !9)
!35 = !DILocalVariable(name: "w", scope: !30, file: !7, line: 74, type: !9)
!36 = !DILocalVariable(name: "s1", scope: !30, file: !7, line: 74, type: !9)
!37 = !DILocalVariable(name: "s2", scope: !30, file: !7, line: 74, type: !9)
!38 = !DILocalVariable(name: "z", scope: !30, file: !7, line: 74, type: !9)
!39 = !DILocalVariable(name: "ix", scope: !30, file: !7, line: 75, type: !40)
!40 = !DIDerivedType(tag: DW_TAG_typedef, name: "int32_t", file: !41, line: 39, baseType: !42)
!41 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/stdint.h", directory: "")
!42 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!43 = !DILocalVariable(name: "hx", scope: !30, file: !7, line: 75, type: !40)
!44 = !DILocalVariable(name: "id", scope: !30, file: !7, line: 75, type: !40)
!45 = !DILocalVariable(name: "gf_u", scope: !46, file: !7, line: 77, type: !47)
!46 = distinct !DILexicalBlock(scope: !30, file: !7, line: 77, column: 5)
!47 = !DIDerivedType(tag: DW_TAG_typedef, name: "ieee_float_shape_type", file: !48, line: 345, baseType: !49)
!48 = !DIFile(filename: "port/third_party/newlib_libm/fdlibm.h", directory: "/src")
!49 = distinct !DICompositeType(tag: DW_TAG_union_type, file: !48, line: 341, size: 32, elements: !50)
!50 = !{!51, !52}
!51 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !49, file: !48, line: 343, baseType: !9, size: 32)
!52 = !DIDerivedType(tag: DW_TAG_member, name: "word", scope: !49, file: !48, line: 344, baseType: !53, size: 32)
!53 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint32_t", file: !41, line: 40, baseType: !54)
!54 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!55 = !DILocation(line: 0, scope: !30)
!56 = !DILocation(line: 0, scope: !46)
!57 = !DILocation(line: 77, column: 65, scope: !46, atomGroup: 2, atomRank: 2)
!58 = !DILocation(line: 78, column: 9, scope: !30, atomGroup: 3, atomRank: 2)
!59 = !DILocation(line: 79, column: 7, scope: !60, atomGroup: 4, atomRank: 2)
!60 = distinct !DILexicalBlock(scope: !30, file: !7, line: 79, column: 5)
!61 = !DILocation(line: 79, column: 7, scope: !60, atomGroup: 4, atomRank: 1)
!62 = !DILocation(line: 80, column: 14, scope: !63, atomGroup: 5, atomRank: 2)
!63 = distinct !DILexicalBlock(scope: !64, file: !7, line: 80, column: 9)
!64 = distinct !DILexicalBlock(scope: !60, file: !7, line: 79, column: 21)
!65 = !DILocation(line: 80, column: 9, scope: !63, atomGroup: 5, atomRank: 1)
!66 = !DILocation(line: 81, column: 11, scope: !63, atomGroup: 6, atomRank: 2)
!67 = !DILocation(line: 81, column: 3, scope: !63, atomGroup: 6, atomRank: 1)
!68 = !DILocation(line: 82, column: 11, scope: !69, atomGroup: 7, atomRank: 2)
!69 = distinct !DILexicalBlock(scope: !64, file: !7, line: 82, column: 9)
!70 = !DILocation(line: 0, scope: !69)
!71 = !DILocation(line: 84, column: 11, scope: !72, atomGroup: 10, atomRank: 2)
!72 = distinct !DILexicalBlock(scope: !30, file: !7, line: 84, column: 8)
!73 = !DILocation(line: 84, column: 11, scope: !72, atomGroup: 10, atomRank: 1)
!74 = !DILocation(line: 85, column: 13, scope: !75, atomGroup: 11, atomRank: 2)
!75 = distinct !DILexicalBlock(scope: !76, file: !7, line: 85, column: 10)
!76 = distinct !DILexicalBlock(scope: !72, file: !7, line: 84, column: 25)
!77 = !DILocation(line: 85, column: 13, scope: !75, atomGroup: 11, atomRank: 1)
!78 = !DILocation(line: 90, column: 6, scope: !79, atomGroup: 15, atomRank: 2)
!79 = distinct !DILexicalBlock(scope: !72, file: !7, line: 89, column: 9)
!80 = !DILocation(line: 91, column: 9, scope: !81, atomGroup: 16, atomRank: 2)
!81 = distinct !DILexicalBlock(scope: !79, file: !7, line: 91, column: 6)
!82 = !DILocation(line: 91, column: 9, scope: !81, atomGroup: 16, atomRank: 1)
!83 = !DILocation(line: 92, column: 13, scope: !84, atomGroup: 17, atomRank: 2)
!84 = distinct !DILexicalBlock(scope: !85, file: !7, line: 92, column: 10)
!85 = distinct !DILexicalBlock(scope: !81, file: !7, line: 91, column: 23)
!86 = !DILocation(line: 92, column: 13, scope: !84, atomGroup: 17, atomRank: 1)
!87 = !DILocation(line: 93, column: 29, scope: !88)
!88 = distinct !DILexicalBlock(scope: !84, file: !7, line: 92, column: 27)
!89 = !DILocation(line: 93, column: 31, scope: !88)
!90 = !DILocation(line: 93, column: 51, scope: !88)
!91 = !DILocation(line: 93, column: 36, scope: !88, atomGroup: 19, atomRank: 2)
!92 = !DILocation(line: 94, column: 6, scope: !88)
!93 = !DILocation(line: 95, column: 17, scope: !94)
!94 = distinct !DILexicalBlock(scope: !84, file: !7, line: 94, column: 13)
!95 = !DILocation(line: 95, column: 25, scope: !94)
!96 = !DILocation(line: 95, column: 22, scope: !94, atomGroup: 21, atomRank: 2)
!97 = !DILocation(line: 98, column: 13, scope: !98, atomGroup: 22, atomRank: 2)
!98 = distinct !DILexicalBlock(scope: !99, file: !7, line: 98, column: 10)
!99 = distinct !DILexicalBlock(scope: !81, file: !7, line: 97, column: 9)
!100 = !DILocation(line: 98, column: 13, scope: !98, atomGroup: 22, atomRank: 1)
!101 = !DILocation(line: 99, column: 17, scope: !102)
!102 = distinct !DILexicalBlock(scope: !98, file: !7, line: 98, column: 27)
!103 = !DILocation(line: 99, column: 51, scope: !102)
!104 = !DILocation(line: 99, column: 37, scope: !102)
!105 = !DILocation(line: 99, column: 32, scope: !102, atomGroup: 24, atomRank: 2)
!106 = !DILocation(line: 100, column: 6, scope: !102)
!107 = !DILocation(line: 101, column: 29, scope: !108, atomGroup: 26, atomRank: 2)
!108 = distinct !DILexicalBlock(scope: !98, file: !7, line: 100, column: 13)
!109 = !DILocation(line: 0, scope: !72)
!110 = !DILocation(line: 105, column: 7, scope: !30, atomGroup: 27, atomRank: 2)
!111 = !DILocation(line: 106, column: 7, scope: !30, atomGroup: 28, atomRank: 2)
!112 = !DILocation(line: 108, column: 53, scope: !30)
!113 = !DILocation(line: 108, column: 51, scope: !30)
!114 = !DILocation(line: 108, column: 44, scope: !30)
!115 = !DILocation(line: 108, column: 42, scope: !30)
!116 = !DILocation(line: 108, column: 35, scope: !30)
!117 = !DILocation(line: 108, column: 33, scope: !30)
!118 = !DILocation(line: 108, column: 26, scope: !30)
!119 = !DILocation(line: 108, column: 24, scope: !30)
!120 = !DILocation(line: 108, column: 17, scope: !30)
!121 = !DILocation(line: 108, column: 15, scope: !30)
!122 = !DILocation(line: 108, column: 8, scope: !30, atomGroup: 29, atomRank: 2)
!123 = !DILocation(line: 109, column: 44, scope: !30)
!124 = !DILocation(line: 109, column: 42, scope: !30)
!125 = !DILocation(line: 109, column: 35, scope: !30)
!126 = !DILocation(line: 109, column: 33, scope: !30)
!127 = !DILocation(line: 109, column: 26, scope: !30)
!128 = !DILocation(line: 109, column: 24, scope: !30)
!129 = !DILocation(line: 109, column: 17, scope: !30)
!130 = !DILocation(line: 109, column: 15, scope: !30)
!131 = !DILocation(line: 109, column: 8, scope: !30, atomGroup: 30, atomRank: 2)
!132 = !DILocation(line: 110, column: 8, scope: !133, atomGroup: 31, atomRank: 1)
!133 = distinct !DILexicalBlock(scope: !30, file: !7, line: 110, column: 6)
!134 = !DILocation(line: 110, column: 28, scope: !133)
!135 = !DILocation(line: 110, column: 24, scope: !133)
!136 = !DILocation(line: 110, column: 21, scope: !133, atomGroup: 32, atomRank: 2)
!137 = !DILocation(line: 110, column: 12, scope: !133, atomGroup: 32, atomRank: 1)
!138 = !DILocation(line: 112, column: 10, scope: !139)
!139 = distinct !DILexicalBlock(scope: !133, file: !7, line: 111, column: 7)
!140 = !DILocation(line: 112, column: 30, scope: !139)
!141 = !DILocation(line: 112, column: 26, scope: !139)
!142 = !DILocation(line: 112, column: 37, scope: !139)
!143 = !DILocation(line: 112, column: 35, scope: !139)
!144 = !DILocation(line: 112, column: 49, scope: !139)
!145 = !DILocation(line: 112, column: 21, scope: !139, atomGroup: 33, atomRank: 2)
!146 = !DILocation(line: 113, column: 16, scope: !139, atomGroup: 35, atomRank: 2)
!147 = !DILocation(line: 113, column: 13, scope: !139, atomGroup: 35, atomRank: 1)
!148 = !DILocation(line: 113, column: 6, scope: !139, atomGroup: 34, atomRank: 1)
!149 = !DILocation(line: 115, column: 1, scope: !30, atomGroup: 36, atomRank: 1)
!150 = !DISubprogram(name: "Port_fabsf", scope: !151, file: !151, line: 14, type: !31, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!151 = !DIFile(filename: "port/include/port_libm.h", directory: "/src")
