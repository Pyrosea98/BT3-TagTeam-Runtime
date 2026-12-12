; ModuleID = '/src/port/third_party/newlib_libm/sf_sin.c'
source_filename = "/src/port/third_party/newlib_libm/sf_sin.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @Port_sinf(float noundef %0) local_unnamed_addr #0 !dbg !10 {
  %2 = alloca [2 x float], align 4, !DIAssignID !37
    #dbg_assign(i1 poison, !17, !DIExpression(), !37, ptr %2, !DIExpression(), !38)
    #dbg_value(float %0, !16, !DIExpression(), !38)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #3, !dbg !39
    #dbg_value(float 0.000000e+00, !21, !DIExpression(), !38)
    #dbg_value(float %0, !27, !DIExpression(), !40)
  %3 = bitcast float %0 to i32, !dbg !41
    #dbg_value(i32 %3, !26, !DIExpression(), !38)
  %4 = and i32 %3, 2147483647, !dbg !42
    #dbg_value(i32 %4, !26, !DIExpression(), !38)
  %5 = icmp samesign ult i32 %4, 1061752793, !dbg !43
  br i1 %5, label %6, label %8, !dbg !45

6:                                                ; preds = %1
  %7 = tail call float @__kernel_sinf(float noundef %0, float noundef 0.000000e+00, i32 noundef 0) #4, !dbg !46
  br label %29, !dbg !47

8:                                                ; preds = %1
  %9 = icmp samesign ult i32 %4, 2139095040, !dbg !48
  br i1 %9, label %12, label %10, !dbg !50

10:                                               ; preds = %8
  %11 = fsub float %0, %0, !dbg !51
  br label %29, !dbg !52

12:                                               ; preds = %8
  %13 = call i32 @__ieee754_rem_pio2f(float noundef %0, ptr noundef nonnull %2) #4, !dbg !53
    #dbg_value(i32 %13, !22, !DIExpression(), !38)
  %14 = and i32 %13, 3, !dbg !55
  %15 = load float, ptr %2, align 4, !dbg !56
  %16 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !56
  %17 = load float, ptr %16, align 4, !dbg !56
  switch i32 %14, label %25 [
    i32 0, label %18
    i32 1, label %20
    i32 2, label %22
    i32 3, label %26
  ], !dbg !58

18:                                               ; preds = %12
  %19 = call float @__kernel_sinf(float noundef %15, float noundef %17, i32 noundef 1) #4, !dbg !59
  br label %29, !dbg !60

20:                                               ; preds = %12
  %21 = call float @__kernel_cosf(float noundef %15, float noundef %17) #4, !dbg !61
  br label %29, !dbg !62

22:                                               ; preds = %12
  %23 = call float @__kernel_sinf(float noundef %15, float noundef %17, i32 noundef 1) #4, !dbg !63
  %24 = fneg float %23, !dbg !64
  br label %29, !dbg !65

25:                                               ; preds = %12
  unreachable

26:                                               ; preds = %12
  %27 = call float @__kernel_cosf(float noundef %15, float noundef %17) #4, !dbg !66
  %28 = fneg float %27, !dbg !67
  br label %29, !dbg !68

29:                                               ; preds = %26, %22, %20, %18, %10, %6
  %30 = phi float [ %7, %6 ], [ %19, %18 ], [ %21, %20 ], [ %24, %22 ], [ %28, %26 ], [ %11, %10 ], !dbg !69
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #3, !dbg !70
  ret float %30, !dbg !71
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !72 dso_local float @__kernel_sinf(float noundef, float noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !75 dso_local i32 @__ieee754_rem_pio2f(float noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !79 dso_local float @__kernel_cosf(float noundef, float noundef) local_unnamed_addr #2

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { nounwind }
attributes #4 = { nobuiltin noimplicitfloat nounwind "no-builtins" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6, !7, !8}
!llvm.ident = !{!9}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/port/third_party/newlib_libm/sf_sin.c", directory: "/src")
!2 = !{i32 7, !"Dwarf Version", i32 4}
!3 = !{i32 2, !"Debug Info Version", i32 3}
!4 = !{i32 1, !"wchar_size", i32 2}
!5 = !{i32 8, !"PIC Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{i32 1, !"MaxTLSAlign", i32 65536}
!8 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!9 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!10 = distinct !DISubprogram(name: "Port_sinf", scope: !11, file: !11, line: 19, type: !12, scopeLine: 24, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !15, keyInstructions: true)
!11 = !DIFile(filename: "port/third_party/newlib_libm/sf_sin.c", directory: "/src")
!12 = !DISubroutineType(types: !13)
!13 = !{!14, !14}
!14 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!15 = !{!16, !17, !21, !22, !26, !27}
!16 = !DILocalVariable(name: "x", arg: 1, scope: !10, file: !11, line: 19, type: !14)
!17 = !DILocalVariable(name: "y", scope: !10, file: !11, line: 25, type: !18)
!18 = !DICompositeType(tag: DW_TAG_array_type, baseType: !14, size: 64, elements: !19)
!19 = !{!20}
!20 = !DISubrange(count: 2)
!21 = !DILocalVariable(name: "z", scope: !10, file: !11, line: 25, type: !14)
!22 = !DILocalVariable(name: "n", scope: !10, file: !11, line: 26, type: !23)
!23 = !DIDerivedType(tag: DW_TAG_typedef, name: "int32_t", file: !24, line: 39, baseType: !25)
!24 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/stdint.h", directory: "")
!25 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!26 = !DILocalVariable(name: "ix", scope: !10, file: !11, line: 26, type: !23)
!27 = !DILocalVariable(name: "gf_u", scope: !28, file: !11, line: 28, type: !29)
!28 = distinct !DILexicalBlock(scope: !10, file: !11, line: 28, column: 5)
!29 = !DIDerivedType(tag: DW_TAG_typedef, name: "ieee_float_shape_type", file: !30, line: 345, baseType: !31)
!30 = !DIFile(filename: "port/third_party/newlib_libm/fdlibm.h", directory: "/src")
!31 = distinct !DICompositeType(tag: DW_TAG_union_type, file: !30, line: 341, size: 32, elements: !32)
!32 = !{!33, !34}
!33 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !31, file: !30, line: 343, baseType: !14, size: 32)
!34 = !DIDerivedType(tag: DW_TAG_member, name: "word", scope: !31, file: !30, line: 344, baseType: !35, size: 32)
!35 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint32_t", file: !24, line: 40, baseType: !36)
!36 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!37 = distinct !DIAssignID()
!38 = !DILocation(line: 0, scope: !10)
!39 = !DILocation(line: 25, column: 2, scope: !10)
!40 = !DILocation(line: 0, scope: !28)
!41 = !DILocation(line: 28, column: 65, scope: !28, atomGroup: 3, atomRank: 2)
!42 = !DILocation(line: 31, column: 5, scope: !10, atomGroup: 4, atomRank: 2)
!43 = !DILocation(line: 32, column: 8, scope: !44, atomGroup: 5, atomRank: 2)
!44 = distinct !DILexicalBlock(scope: !10, file: !11, line: 32, column: 5)
!45 = !DILocation(line: 32, column: 8, scope: !44, atomGroup: 5, atomRank: 1)
!46 = !DILocation(line: 32, column: 30, scope: !44, atomGroup: 6, atomRank: 2)
!47 = !DILocation(line: 32, column: 23, scope: !44, atomGroup: 6, atomRank: 1)
!48 = !DILocation(line: 35, column: 17, scope: !49, atomGroup: 7, atomRank: 2)
!49 = distinct !DILexicalBlock(scope: !44, file: !11, line: 35, column: 11)
!50 = !DILocation(line: 35, column: 11, scope: !49, atomGroup: 7, atomRank: 1)
!51 = !DILocation(line: 35, column: 40, scope: !49, atomGroup: 8, atomRank: 2)
!52 = !DILocation(line: 35, column: 32, scope: !49, atomGroup: 8, atomRank: 1)
!53 = !DILocation(line: 39, column: 10, scope: !54, atomGroup: 9, atomRank: 2)
!54 = distinct !DILexicalBlock(scope: !49, file: !11, line: 38, column: 7)
!55 = !DILocation(line: 40, column: 14, scope: !54, atomGroup: 10, atomRank: 2)
!56 = !DILocation(line: 0, scope: !57)
!57 = distinct !DILexicalBlock(scope: !54, file: !11, line: 40, column: 18)
!58 = !DILocation(line: 40, column: 6, scope: !54, atomGroup: 10, atomRank: 1)
!59 = !DILocation(line: 41, column: 18, scope: !57, atomGroup: 11, atomRank: 2)
!60 = !DILocation(line: 41, column: 11, scope: !57, atomGroup: 11, atomRank: 1)
!61 = !DILocation(line: 42, column: 18, scope: !57, atomGroup: 12, atomRank: 2)
!62 = !DILocation(line: 42, column: 11, scope: !57, atomGroup: 12, atomRank: 1)
!63 = !DILocation(line: 43, column: 19, scope: !57)
!64 = !DILocation(line: 43, column: 18, scope: !57, atomGroup: 13, atomRank: 2)
!65 = !DILocation(line: 43, column: 11, scope: !57, atomGroup: 13, atomRank: 1)
!66 = !DILocation(line: 45, column: 12, scope: !57)
!67 = !DILocation(line: 45, column: 11, scope: !57, atomGroup: 14, atomRank: 2)
!68 = !DILocation(line: 45, column: 4, scope: !57, atomGroup: 14, atomRank: 1)
!69 = !DILocation(line: 0, scope: !44)
!70 = !DILocation(line: 48, column: 1, scope: !10)
!71 = !DILocation(line: 48, column: 1, scope: !10, atomGroup: 15, atomRank: 1)
!72 = !DISubprogram(name: "__kernel_sinf", scope: !30, file: !30, line: 227, type: !73, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!73 = !DISubroutineType(types: !74)
!74 = !{!14, !14, !14, !25}
!75 = !DISubprogram(name: "__ieee754_rem_pio2f", scope: !30, file: !30, line: 219, type: !76, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!76 = !DISubroutineType(types: !77)
!77 = !{!23, !14, !78}
!78 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !14, size: 64)
!79 = !DISubprogram(name: "__kernel_cosf", scope: !30, file: !30, line: 228, type: !80, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!80 = !DISubroutineType(types: !81)
!81 = !{!14, !14, !14}
