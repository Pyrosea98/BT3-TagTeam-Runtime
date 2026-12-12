; ModuleID = '/src/src/sys/randf.c'
source_filename = "/src/src/sys/randf.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @Rand_FloatRange(float noundef %0, float noundef %1) local_unnamed_addr #0 !dbg !10 {
    #dbg_value(float %0, !18, !DIExpression(), !21)
    #dbg_value(float %1, !19, !DIExpression(), !21)
  %3 = fcmp oeq float %1, %0, !dbg !22
  br i1 %3, label %12, label %4, !dbg !24

4:                                                ; preds = %2
  %5 = fcmp olt float %1, %0, !dbg !25
  %6 = select i1 %5, float %1, float %0, !dbg !27
  %7 = select i1 %5, float %0, float %1, !dbg !27
    #dbg_value(float %7, !19, !DIExpression(), !21)
    #dbg_value(float %6, !18, !DIExpression(), !21)
  %8 = tail call float @Rand_Float01() #3, !dbg !28
  %9 = fsub float %7, %6, !dbg !29
  %10 = fmul float %9, %8, !dbg !30
  %11 = fadd float %6, %10, !dbg !31
  br label %12, !dbg !32

12:                                               ; preds = %2, %4
  %13 = phi float [ %11, %4 ], [ %1, %2 ], !dbg !21
  ret float %13, !dbg !33
}

; Function Attrs: noimplicitfloat
declare !dbg !34 dso_local float @Rand_Float01() local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @Rand_Libc() local_unnamed_addr #0 !dbg !38 {
  %1 = tail call i32 @Port_Rand() #3, !dbg !43
  ret i32 %1, !dbg !44
}

; Function Attrs: noimplicitfloat
declare !dbg !45 dso_local i32 @Port_Rand() local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @Rand_IntRange(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !46 {
    #dbg_value(i32 %0, !50, !DIExpression(), !53)
    #dbg_value(i32 %1, !51, !DIExpression(), !53)
  %3 = icmp eq i32 %1, %0, !dbg !54
  br i1 %3, label %12, label %4, !dbg !56

4:                                                ; preds = %2
  %5 = tail call i32 @llvm.smin.i32(i32 %1, i32 %0), !dbg !57
  %6 = tail call i32 @llvm.smax.i32(i32 %1, i32 %0), !dbg !57
    #dbg_value(i32 %6, !51, !DIExpression(), !53)
    #dbg_value(i32 %5, !50, !DIExpression(), !53)
  %7 = tail call i32 @Port_Rand() #3, !dbg !59
  %8 = sub i32 %6, %5, !dbg !61
  %9 = add i32 %8, 1, !dbg !61
  %10 = srem i32 %7, %9, !dbg !62
  %11 = add nsw i32 %10, %5, !dbg !63
  br label %12, !dbg !64

12:                                               ; preds = %2, %4
  %13 = phi i32 [ %11, %4 ], [ %1, %2 ], !dbg !53
  ret i32 %13, !dbg !65
}

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smin.i32(i32, i32) #2

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #2

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #3 = { nobuiltin noimplicitfloat nounwind "no-builtins" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6, !7, !8}
!llvm.ident = !{!9}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/src/sys/randf.c", directory: "/src")
!2 = !{i32 7, !"Dwarf Version", i32 4}
!3 = !{i32 2, !"Debug Info Version", i32 3}
!4 = !{i32 1, !"wchar_size", i32 2}
!5 = !{i32 8, !"PIC Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{i32 1, !"MaxTLSAlign", i32 65536}
!8 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!9 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!10 = distinct !DISubprogram(name: "Rand_FloatRange", scope: !11, file: !11, line: 63, type: !12, scopeLine: 63, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !17, keyInstructions: true)
!11 = !DIFile(filename: "src/sys/randf.c", directory: "/src")
!12 = !DISubroutineType(types: !13)
!13 = !{!14, !14, !14}
!14 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !15, line: 21, baseType: !16)
!15 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!16 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!17 = !{!18, !19, !20}
!18 = !DILocalVariable(name: "a", arg: 1, scope: !10, file: !11, line: 63, type: !14)
!19 = !DILocalVariable(name: "b", arg: 2, scope: !10, file: !11, line: 63, type: !14)
!20 = !DILocalVariable(name: "tmp", scope: !10, file: !11, line: 64, type: !14)
!21 = !DILocation(line: 0, scope: !10)
!22 = !DILocation(line: 66, column: 11, scope: !23, atomGroup: 1, atomRank: 2)
!23 = distinct !DILexicalBlock(scope: !10, file: !11, line: 66, column: 9)
!24 = !DILocation(line: 66, column: 11, scope: !23, atomGroup: 1, atomRank: 1)
!25 = !DILocation(line: 69, column: 11, scope: !26, atomGroup: 3, atomRank: 2)
!26 = distinct !DILexicalBlock(scope: !10, file: !11, line: 69, column: 9)
!27 = !DILocation(line: 69, column: 11, scope: !26, atomGroup: 3, atomRank: 1)
!28 = !DILocation(line: 74, column: 16, scope: !10)
!29 = !DILocation(line: 74, column: 36, scope: !10)
!30 = !DILocation(line: 74, column: 31, scope: !10)
!31 = !DILocation(line: 74, column: 14, scope: !10, atomGroup: 7, atomRank: 2)
!32 = !DILocation(line: 74, column: 5, scope: !10, atomGroup: 7, atomRank: 1)
!33 = !DILocation(line: 75, column: 1, scope: !10, atomGroup: 8, atomRank: 1)
!34 = !DISubprogram(name: "Rand_Float01", scope: !35, file: !35, line: 9, type: !36, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!35 = !DIFile(filename: "include/sys/randf.h", directory: "/src")
!36 = !DISubroutineType(types: !37)
!37 = !{!14}
!38 = distinct !DISubprogram(name: "Rand_Libc", scope: !11, file: !11, line: 78, type: !39, scopeLine: 78, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!39 = !DISubroutineType(types: !40)
!40 = !{!41}
!41 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !15, line: 17, baseType: !42)
!42 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!43 = !DILocation(line: 79, column: 12, scope: !38, atomGroup: 1, atomRank: 2)
!44 = !DILocation(line: 79, column: 5, scope: !38, atomGroup: 1, atomRank: 1)
!45 = !DISubprogram(name: "Port_Rand", scope: !11, file: !11, line: 15, type: !39, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!46 = distinct !DISubprogram(name: "Rand_IntRange", scope: !11, file: !11, line: 83, type: !47, scopeLine: 83, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !49, keyInstructions: true)
!47 = !DISubroutineType(types: !48)
!48 = !{!41, !41, !41}
!49 = !{!50, !51, !52}
!50 = !DILocalVariable(name: "a", arg: 1, scope: !46, file: !11, line: 83, type: !41)
!51 = !DILocalVariable(name: "b", arg: 2, scope: !46, file: !11, line: 83, type: !41)
!52 = !DILocalVariable(name: "tmp", scope: !46, file: !11, line: 84, type: !41)
!53 = !DILocation(line: 0, scope: !46)
!54 = !DILocation(line: 86, column: 11, scope: !55, atomGroup: 1, atomRank: 2)
!55 = distinct !DILexicalBlock(scope: !46, file: !11, line: 86, column: 9)
!56 = !DILocation(line: 86, column: 11, scope: !55, atomGroup: 1, atomRank: 1)
!57 = !DILocation(line: 89, column: 11, scope: !58, atomGroup: 3, atomRank: 1)
!58 = distinct !DILexicalBlock(scope: !46, file: !11, line: 89, column: 9)
!59 = !DILocation(line: 79, column: 12, scope: !38, inlinedAt: !60, atomGroup: 1, atomRank: 2)
!60 = distinct !DILocation(line: 94, column: 16, scope: !46)
!61 = !DILocation(line: 94, column: 37, scope: !46)
!62 = !DILocation(line: 94, column: 28, scope: !46)
!63 = !DILocation(line: 94, column: 14, scope: !46, atomGroup: 7, atomRank: 2)
!64 = !DILocation(line: 94, column: 5, scope: !46, atomGroup: 7, atomRank: 1)
!65 = !DILocation(line: 95, column: 1, scope: !46, atomGroup: 8, atomRank: 1)
