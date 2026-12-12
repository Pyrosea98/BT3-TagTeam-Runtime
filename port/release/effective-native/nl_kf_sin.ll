; ModuleID = '/src/port/third_party/newlib_libm/kf_sin.c'
source_filename = "/src/port/third_party/newlib_libm/kf_sin.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local float @__kernel_sinf(float noundef %0, float noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !30 {
    #dbg_value(float %0, !34, !DIExpression(), !53)
    #dbg_value(float %1, !35, !DIExpression(), !53)
    #dbg_value(i32 %2, !36, !DIExpression(), !53)
    #dbg_value(float %0, !43, !DIExpression(), !54)
  %4 = bitcast float %0 to i32, !dbg !55
    #dbg_value(i32 %4, !40, !DIExpression(), !53)
  %5 = and i32 %4, 2113929216, !dbg !56
    #dbg_value(i32 %4, !40, !DIExpression(DW_OP_constu, 2113929216, DW_OP_and, DW_OP_stack_value), !53)
  %6 = icmp samesign ult i32 %5, 838860800, !dbg !57
  %7 = fptosi float %0 to i32
  %8 = icmp eq i32 %7, 0
  %9 = select i1 %6, i1 %8, i1 false, !dbg !59
  br i1 %9, label %36, label %10, !dbg !59

10:                                               ; preds = %3
  %11 = fmul float %0, %0, !dbg !60
    #dbg_value(float %11, !37, !DIExpression(), !53)
  %12 = fmul float %0, %11, !dbg !61
    #dbg_value(float %12, !39, !DIExpression(), !53)
  %13 = fmul float %11, 0x3DE5D93A40000000, !dbg !62
  %14 = fadd float %13, 0xBE5AE5E680000000, !dbg !63
  %15 = fmul float %11, %14, !dbg !64
  %16 = fadd float %15, 0x3EC71DE340000000, !dbg !65
  %17 = fmul float %11, %16, !dbg !66
  %18 = fadd float %17, 0xBF2A01A020000000, !dbg !67
  %19 = fmul float %11, %18, !dbg !68
  %20 = fadd float %19, 0x3F81111120000000, !dbg !69
    #dbg_value(float %20, !38, !DIExpression(), !53)
  %21 = icmp eq i32 %2, 0, !dbg !70
  br i1 %21, label %22, label %27, !dbg !72

22:                                               ; preds = %10
  %23 = fmul float %11, %20, !dbg !73
  %24 = fadd float %23, 0xBFC5555540000000, !dbg !74
  %25 = fmul float %12, %24, !dbg !75
  %26 = fadd float %0, %25, !dbg !76
  br label %36, !dbg !77

27:                                               ; preds = %10
  %28 = fmul float %1, 5.000000e-01, !dbg !78
  %29 = fmul float %12, %20, !dbg !79
  %30 = fsub float %28, %29, !dbg !80
  %31 = fmul float %11, %30, !dbg !81
  %32 = fsub float %31, %1, !dbg !82
  %33 = fmul float %12, 0x3FC5555540000000, !dbg !83
  %34 = fadd float %32, %33, !dbg !84
  %35 = fsub float %0, %34, !dbg !85
  br label %36, !dbg !86

36:                                               ; preds = %3, %27, %22
  %37 = phi float [ %35, %27 ], [ %26, %22 ], [ %0, %3 ], !dbg !53
  ret float %37, !dbg !87
}

attributes #0 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!22, !23, !24, !25, !26, !27, !28}
!llvm.ident = !{!29}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !2, globals: !4, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/port/third_party/newlib_libm/kf_sin.c", directory: "/src")
!2 = !{!3}
!3 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!4 = !{!5, !10, !12, !14, !16, !18, !20}
!5 = !DIGlobalVariableExpression(var: !6, expr: !DIExpression(DW_OP_constu, 1007192201, DW_OP_stack_value))
!6 = distinct !DIGlobalVariable(name: "S2", scope: !0, file: !7, line: 25, type: !8, isLocal: true, isDefinition: true)
!7 = !DIFile(filename: "port/third_party/newlib_libm/kf_sin.c", directory: "/src")
!8 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !9)
!9 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!10 = !DIGlobalVariableExpression(var: !11, expr: !DIExpression(DW_OP_constu, 3109031169, DW_OP_stack_value))
!11 = distinct !DIGlobalVariable(name: "S3", scope: !0, file: !7, line: 26, type: !8, isLocal: true, isDefinition: true)
!12 = !DIGlobalVariableExpression(var: !13, expr: !DIExpression(DW_OP_constu, 909700890, DW_OP_stack_value))
!13 = distinct !DIGlobalVariable(name: "S4", scope: !0, file: !7, line: 27, type: !8, isLocal: true, isDefinition: true)
!14 = !DIGlobalVariableExpression(var: !15, expr: !DIExpression(DW_OP_constu, 3000446772, DW_OP_stack_value))
!15 = distinct !DIGlobalVariable(name: "S5", scope: !0, file: !7, line: 28, type: !8, isLocal: true, isDefinition: true)
!16 = !DIGlobalVariableExpression(var: !17, expr: !DIExpression(DW_OP_constu, 791595474, DW_OP_stack_value))
!17 = distinct !DIGlobalVariable(name: "S6", scope: !0, file: !7, line: 29, type: !8, isLocal: true, isDefinition: true)
!18 = !DIGlobalVariableExpression(var: !19, expr: !DIExpression(DW_OP_constu, 3190467242, DW_OP_stack_value))
!19 = distinct !DIGlobalVariable(name: "S1", scope: !0, file: !7, line: 24, type: !8, isLocal: true, isDefinition: true)
!20 = !DIGlobalVariableExpression(var: !21, expr: !DIExpression(DW_OP_constu, 1056964608, DW_OP_stack_value))
!21 = distinct !DIGlobalVariable(name: "half", scope: !0, file: !7, line: 23, type: !8, isLocal: true, isDefinition: true)
!22 = !{i32 7, !"Dwarf Version", i32 4}
!23 = !{i32 2, !"Debug Info Version", i32 3}
!24 = !{i32 1, !"wchar_size", i32 2}
!25 = !{i32 8, !"PIC Level", i32 2}
!26 = !{i32 7, !"uwtable", i32 2}
!27 = !{i32 1, !"MaxTLSAlign", i32 65536}
!28 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!29 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!30 = distinct !DISubprogram(name: "__kernel_sinf", scope: !7, file: !7, line: 32, type: !31, scopeLine: 37, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !33, keyInstructions: true)
!31 = !DISubroutineType(types: !32)
!32 = !{!9, !9, !9, !3}
!33 = !{!34, !35, !36, !37, !38, !39, !40, !43}
!34 = !DILocalVariable(name: "x", arg: 1, scope: !30, file: !7, line: 32, type: !9)
!35 = !DILocalVariable(name: "y", arg: 2, scope: !30, file: !7, line: 32, type: !9)
!36 = !DILocalVariable(name: "iy", arg: 3, scope: !30, file: !7, line: 32, type: !3)
!37 = !DILocalVariable(name: "z", scope: !30, file: !7, line: 38, type: !9)
!38 = !DILocalVariable(name: "r", scope: !30, file: !7, line: 38, type: !9)
!39 = !DILocalVariable(name: "v", scope: !30, file: !7, line: 38, type: !9)
!40 = !DILocalVariable(name: "ix", scope: !30, file: !7, line: 39, type: !41)
!41 = !DIDerivedType(tag: DW_TAG_typedef, name: "int32_t", file: !42, line: 39, baseType: !3)
!42 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/stdint.h", directory: "")
!43 = !DILocalVariable(name: "gf_u", scope: !44, file: !7, line: 40, type: !45)
!44 = distinct !DILexicalBlock(scope: !30, file: !7, line: 40, column: 5)
!45 = !DIDerivedType(tag: DW_TAG_typedef, name: "ieee_float_shape_type", file: !46, line: 345, baseType: !47)
!46 = !DIFile(filename: "port/third_party/newlib_libm/fdlibm.h", directory: "/src")
!47 = distinct !DICompositeType(tag: DW_TAG_union_type, file: !46, line: 341, size: 32, elements: !48)
!48 = !{!49, !50}
!49 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !47, file: !46, line: 343, baseType: !9, size: 32)
!50 = !DIDerivedType(tag: DW_TAG_member, name: "word", scope: !47, file: !46, line: 344, baseType: !51, size: 32)
!51 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint32_t", file: !42, line: 40, baseType: !52)
!52 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!53 = !DILocation(line: 0, scope: !30)
!54 = !DILocation(line: 0, scope: !44)
!55 = !DILocation(line: 40, column: 65, scope: !44, atomGroup: 2, atomRank: 2)
!56 = !DILocation(line: 41, column: 5, scope: !30, atomGroup: 3, atomRank: 2)
!57 = !DILocation(line: 42, column: 7, scope: !58, atomGroup: 4, atomRank: 2)
!58 = distinct !DILexicalBlock(scope: !30, file: !7, line: 42, column: 5)
!59 = !DILocation(line: 42, column: 7, scope: !58, atomGroup: 4, atomRank: 1)
!60 = !DILocation(line: 44, column: 7, scope: !30, atomGroup: 7, atomRank: 2)
!61 = !DILocation(line: 45, column: 7, scope: !30, atomGroup: 8, atomRank: 2)
!62 = !DILocation(line: 46, column: 28, scope: !30)
!63 = !DILocation(line: 46, column: 26, scope: !30)
!64 = !DILocation(line: 46, column: 22, scope: !30)
!65 = !DILocation(line: 46, column: 20, scope: !30)
!66 = !DILocation(line: 46, column: 16, scope: !30)
!67 = !DILocation(line: 46, column: 14, scope: !30)
!68 = !DILocation(line: 46, column: 10, scope: !30)
!69 = !DILocation(line: 46, column: 8, scope: !30, atomGroup: 9, atomRank: 2)
!70 = !DILocation(line: 47, column: 7, scope: !71, atomGroup: 10, atomRank: 2)
!71 = distinct !DILexicalBlock(scope: !30, file: !7, line: 47, column: 5)
!72 = !DILocation(line: 47, column: 7, scope: !71, atomGroup: 10, atomRank: 1)
!73 = !DILocation(line: 47, column: 28, scope: !71)
!74 = !DILocation(line: 47, column: 26, scope: !71)
!75 = !DILocation(line: 47, column: 22, scope: !71)
!76 = !DILocation(line: 47, column: 20, scope: !71, atomGroup: 11, atomRank: 2)
!77 = !DILocation(line: 47, column: 12, scope: !71, atomGroup: 11, atomRank: 1)
!78 = !DILocation(line: 48, column: 25, scope: !71)
!79 = !DILocation(line: 48, column: 29, scope: !71)
!80 = !DILocation(line: 48, column: 27, scope: !71)
!81 = !DILocation(line: 48, column: 19, scope: !71)
!82 = !DILocation(line: 48, column: 32, scope: !71)
!83 = !DILocation(line: 48, column: 37, scope: !71)
!84 = !DILocation(line: 48, column: 35, scope: !71)
!85 = !DILocation(line: 48, column: 15, scope: !71, atomGroup: 12, atomRank: 2)
!86 = !DILocation(line: 48, column: 7, scope: !71, atomGroup: 12, atomRank: 1)
!87 = !DILocation(line: 49, column: 1, scope: !30, atomGroup: 13, atomRank: 1)
