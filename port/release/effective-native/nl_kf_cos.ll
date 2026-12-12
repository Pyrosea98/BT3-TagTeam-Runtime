; ModuleID = '/src/port/third_party/newlib_libm/kf_cos.c'
source_filename = "/src/port/third_party/newlib_libm/kf_cos.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local float @__kernel_cosf(float noundef %0, float noundef %1) local_unnamed_addr #0 !dbg !30 {
    #dbg_value(float %0, !34, !DIExpression(), !60)
    #dbg_value(float %1, !35, !DIExpression(), !60)
    #dbg_value(float %0, !44, !DIExpression(), !61)
  %3 = bitcast float %0 to i32, !dbg !62
    #dbg_value(i32 %3, !41, !DIExpression(), !60)
  %4 = and i32 %3, 2147483647, !dbg !63
    #dbg_value(i32 %4, !41, !DIExpression(), !60)
  %5 = icmp samesign ult i32 %4, 838860800, !dbg !64
  %6 = fptosi float %0 to i32
  %7 = icmp eq i32 %6, 0
  %8 = select i1 %5, i1 %7, i1 false, !dbg !66
  br i1 %8, label %43, label %9, !dbg !66

9:                                                ; preds = %2
  %10 = fmul float %0, %0, !dbg !67
    #dbg_value(float %10, !38, !DIExpression(), !60)
  %11 = fmul float %10, 0x3DA8FAE9C0000000, !dbg !68
  %12 = fsub float 0x3E21EE9EA0000000, %11, !dbg !69
  %13 = fmul float %10, %12, !dbg !70
  %14 = fadd float %13, 0xBE927E4F60000000, !dbg !71
  %15 = fmul float %10, %14, !dbg !72
  %16 = fadd float %15, 0x3EFA01A000000000, !dbg !73
  %17 = fmul float %10, %16, !dbg !74
  %18 = fadd float %17, 0xBF56C16C00000000, !dbg !75
  %19 = fmul float %10, %18, !dbg !76
  %20 = fadd float %19, 0x3FA5555540000000, !dbg !77
  %21 = fmul float %10, %20, !dbg !78
    #dbg_value(float %21, !39, !DIExpression(), !60)
  %22 = icmp samesign ult i32 %4, 1050253722, !dbg !79
  br i1 %22, label %23, label %30, !dbg !80

23:                                               ; preds = %9
  %24 = fmul float %10, 5.000000e-01, !dbg !81
  %25 = fmul float %10, %21, !dbg !82
  %26 = fmul float %0, %1, !dbg !83
  %27 = fsub float %26, %25, !dbg !84
  %28 = fadd float %24, %27, !dbg !84
  %29 = fsub float 1.000000e+00, %28, !dbg !85
  br label %43, !dbg !86

30:                                               ; preds = %9
  %31 = icmp samesign ugt i32 %4, 1061683200, !dbg !87
  %32 = add nsw i32 %4, -16777216, !dbg !88
  %33 = bitcast i32 %32 to float, !dbg !88
  %34 = select i1 %31, float 2.812500e-01, float %33, !dbg !88
    #dbg_value(float %34, !40, !DIExpression(), !60)
  %35 = fmul float %10, 5.000000e-01, !dbg !89
  %36 = fsub float %35, %34, !dbg !90
    #dbg_value(float %36, !37, !DIExpression(), !60)
  %37 = fsub float 1.000000e+00, %34, !dbg !91
    #dbg_value(float %37, !36, !DIExpression(), !60)
  %38 = fmul float %10, %21, !dbg !92
  %39 = fmul float %0, %1, !dbg !93
  %40 = fsub float %39, %38, !dbg !94
  %41 = fadd float %36, %40, !dbg !94
  %42 = fsub float %37, %41, !dbg !95
  br label %43, !dbg !96

43:                                               ; preds = %2, %30, %23
  %44 = phi float [ %42, %30 ], [ %29, %23 ], [ 1.000000e+00, %2 ], !dbg !60
  ret float %44, !dbg !97
}

attributes #0 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!22, !23, !24, !25, !26, !27, !28}
!llvm.ident = !{!29}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !2, globals: !4, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/port/third_party/newlib_libm/kf_cos.c", directory: "/src")
!2 = !{!3}
!3 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!4 = !{!5, !10, !12, !14, !16, !18, !20}
!5 = !DIGlobalVariableExpression(var: !6, expr: !DIExpression(DW_OP_constu, 1065353216, DW_OP_stack_value))
!6 = distinct !DIGlobalVariable(name: "one", scope: !0, file: !7, line: 23, type: !8, isLocal: true, isDefinition: true)
!7 = !DIFile(filename: "port/third_party/newlib_libm/kf_cos.c", directory: "/src")
!8 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !9)
!9 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!10 = !DIGlobalVariableExpression(var: !11, expr: !DIExpression(DW_OP_constu, 1026206378, DW_OP_stack_value))
!11 = distinct !DIGlobalVariable(name: "C1", scope: !0, file: !7, line: 24, type: !8, isLocal: true, isDefinition: true)
!12 = !DIGlobalVariableExpression(var: !13, expr: !DIExpression(DW_OP_constu, 3132492640, DW_OP_stack_value))
!13 = distinct !DIGlobalVariable(name: "C2", scope: !0, file: !7, line: 25, type: !8, isLocal: true, isDefinition: true)
!14 = !DIGlobalVariableExpression(var: !15, expr: !DIExpression(DW_OP_constu, 936381696, DW_OP_stack_value))
!15 = distinct !DIGlobalVariable(name: "C3", scope: !0, file: !7, line: 26, type: !8, isLocal: true, isDefinition: true)
!16 = !DIGlobalVariableExpression(var: !17, expr: !DIExpression(DW_OP_constu, 3029594747, DW_OP_stack_value))
!17 = distinct !DIGlobalVariable(name: "C4", scope: !0, file: !7, line: 27, type: !8, isLocal: true, isDefinition: true)
!18 = !DIGlobalVariableExpression(var: !19, expr: !DIExpression(DW_OP_constu, 823096565, DW_OP_stack_value))
!19 = distinct !DIGlobalVariable(name: "C5", scope: !0, file: !7, line: 28, type: !8, isLocal: true, isDefinition: true)
!20 = !DIGlobalVariableExpression(var: !21, expr: !DIExpression(DW_OP_constu, 2907166542, DW_OP_stack_value))
!21 = distinct !DIGlobalVariable(name: "C6", scope: !0, file: !7, line: 29, type: !8, isLocal: true, isDefinition: true)
!22 = !{i32 7, !"Dwarf Version", i32 4}
!23 = !{i32 2, !"Debug Info Version", i32 3}
!24 = !{i32 1, !"wchar_size", i32 2}
!25 = !{i32 8, !"PIC Level", i32 2}
!26 = !{i32 7, !"uwtable", i32 2}
!27 = !{i32 1, !"MaxTLSAlign", i32 65536}
!28 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!29 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!30 = distinct !DISubprogram(name: "__kernel_cosf", scope: !7, file: !7, line: 32, type: !31, scopeLine: 37, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !33, keyInstructions: true)
!31 = !DISubroutineType(types: !32)
!32 = !{!9, !9, !9}
!33 = !{!34, !35, !36, !37, !38, !39, !40, !41, !44, !54}
!34 = !DILocalVariable(name: "x", arg: 1, scope: !30, file: !7, line: 32, type: !9)
!35 = !DILocalVariable(name: "y", arg: 2, scope: !30, file: !7, line: 32, type: !9)
!36 = !DILocalVariable(name: "a", scope: !30, file: !7, line: 38, type: !9)
!37 = !DILocalVariable(name: "hz", scope: !30, file: !7, line: 38, type: !9)
!38 = !DILocalVariable(name: "z", scope: !30, file: !7, line: 38, type: !9)
!39 = !DILocalVariable(name: "r", scope: !30, file: !7, line: 38, type: !9)
!40 = !DILocalVariable(name: "qx", scope: !30, file: !7, line: 38, type: !9)
!41 = !DILocalVariable(name: "ix", scope: !30, file: !7, line: 39, type: !42)
!42 = !DIDerivedType(tag: DW_TAG_typedef, name: "int32_t", file: !43, line: 39, baseType: !3)
!43 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/stdint.h", directory: "")
!44 = !DILocalVariable(name: "gf_u", scope: !45, file: !7, line: 40, type: !46)
!45 = distinct !DILexicalBlock(scope: !30, file: !7, line: 40, column: 5)
!46 = !DIDerivedType(tag: DW_TAG_typedef, name: "ieee_float_shape_type", file: !47, line: 345, baseType: !48)
!47 = !DIFile(filename: "port/third_party/newlib_libm/fdlibm.h", directory: "/src")
!48 = distinct !DICompositeType(tag: DW_TAG_union_type, file: !47, line: 341, size: 32, elements: !49)
!49 = !{!50, !51}
!50 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !48, file: !47, line: 343, baseType: !9, size: 32)
!51 = !DIDerivedType(tag: DW_TAG_member, name: "word", scope: !48, file: !47, line: 344, baseType: !52, size: 32)
!52 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint32_t", file: !43, line: 40, baseType: !53)
!53 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!54 = !DILocalVariable(name: "sf_u", scope: !55, file: !7, line: 53, type: !46)
!55 = distinct !DILexicalBlock(scope: !56, file: !7, line: 53, column: 13)
!56 = distinct !DILexicalBlock(scope: !57, file: !7, line: 52, column: 13)
!57 = distinct !DILexicalBlock(scope: !58, file: !7, line: 50, column: 9)
!58 = distinct !DILexicalBlock(scope: !59, file: !7, line: 49, column: 7)
!59 = distinct !DILexicalBlock(scope: !30, file: !7, line: 47, column: 5)
!60 = !DILocation(line: 0, scope: !30)
!61 = !DILocation(line: 0, scope: !45)
!62 = !DILocation(line: 40, column: 65, scope: !45, atomGroup: 2, atomRank: 2)
!63 = !DILocation(line: 41, column: 5, scope: !30, atomGroup: 3, atomRank: 2)
!64 = !DILocation(line: 42, column: 7, scope: !65, atomGroup: 4, atomRank: 2)
!65 = distinct !DILexicalBlock(scope: !30, file: !7, line: 42, column: 5)
!66 = !DILocation(line: 42, column: 7, scope: !65, atomGroup: 4, atomRank: 1)
!67 = !DILocation(line: 45, column: 7, scope: !30, atomGroup: 7, atomRank: 2)
!68 = !DILocation(line: 46, column: 37, scope: !30)
!69 = !DILocation(line: 46, column: 35, scope: !30)
!70 = !DILocation(line: 46, column: 31, scope: !30)
!71 = !DILocation(line: 46, column: 29, scope: !30)
!72 = !DILocation(line: 46, column: 25, scope: !30)
!73 = !DILocation(line: 46, column: 23, scope: !30)
!74 = !DILocation(line: 46, column: 19, scope: !30)
!75 = !DILocation(line: 46, column: 17, scope: !30)
!76 = !DILocation(line: 46, column: 13, scope: !30)
!77 = !DILocation(line: 46, column: 11, scope: !30)
!78 = !DILocation(line: 46, column: 7, scope: !30, atomGroup: 8, atomRank: 2)
!79 = !DILocation(line: 47, column: 8, scope: !59, atomGroup: 9, atomRank: 2)
!80 = !DILocation(line: 47, column: 8, scope: !59, atomGroup: 9, atomRank: 1)
!81 = !DILocation(line: 48, column: 33, scope: !59)
!82 = !DILocation(line: 48, column: 40, scope: !59)
!83 = !DILocation(line: 48, column: 46, scope: !59)
!84 = !DILocation(line: 48, column: 36, scope: !59)
!85 = !DILocation(line: 48, column: 17, scope: !59, atomGroup: 10, atomRank: 2)
!86 = !DILocation(line: 48, column: 6, scope: !59, atomGroup: 10, atomRank: 1)
!87 = !DILocation(line: 50, column: 12, scope: !57, atomGroup: 11, atomRank: 2)
!88 = !DILocation(line: 50, column: 12, scope: !57, atomGroup: 11, atomRank: 1)
!89 = !DILocation(line: 55, column: 24, scope: !58)
!90 = !DILocation(line: 55, column: 26, scope: !58, atomGroup: 15, atomRank: 2)
!91 = !DILocation(line: 56, column: 13, scope: !58, atomGroup: 16, atomRank: 2)
!92 = !DILocation(line: 57, column: 25, scope: !58)
!93 = !DILocation(line: 57, column: 29, scope: !58)
!94 = !DILocation(line: 57, column: 21, scope: !58)
!95 = !DILocation(line: 57, column: 15, scope: !58, atomGroup: 17, atomRank: 2)
!96 = !DILocation(line: 57, column: 6, scope: !58, atomGroup: 17, atomRank: 1)
!97 = !DILocation(line: 59, column: 1, scope: !30, atomGroup: 18, atomRank: 1)
