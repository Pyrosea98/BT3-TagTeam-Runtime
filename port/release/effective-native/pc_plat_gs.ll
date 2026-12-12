; ModuleID = '/src/port/src/plat_gs.c'
source_filename = "/src/port/src/plat_gs.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef ptr @Port_DmaChcr(i32 noundef %0) local_unnamed_addr #0 !dbg !21 {
    #dbg_value(i32 %0, !26, !DIExpression(), !28)
  %2 = shl i32 %0, 12, !dbg !29
  %3 = add i32 %2, 268468224, !dbg !30
  %4 = icmp eq i32 %0, 4, !dbg !31
  %5 = select i1 %4, i32 -3072, i32 0, !dbg !32
  %6 = add i32 %3, %5, !dbg !33
  %7 = zext i32 %6 to i64, !dbg !34
  %8 = inttoptr i64 %7 to ptr, !dbg !35
    #dbg_value(ptr %8, !27, !DIExpression(), !28)
  %9 = load volatile i32, ptr %8, align 1024, !dbg !36
  %10 = and i32 %9, 256, !dbg !38
  %11 = icmp eq i32 %10, 0, !dbg !39
  br i1 %11, label %33, label %12, !dbg !40

12:                                               ; preds = %1
    #dbg_value(i32 %0, !41, !DIExpression(), !49)
  switch i32 %0, label %30 [
    i32 1, label %13
    i32 2, label %22
  ], !dbg !52

13:                                               ; preds = %12
  %14 = load volatile i32, ptr inttoptr (i64 268472320 to ptr), align 4096, !dbg !54
  %15 = and i32 %14, 12, !dbg !55
  %16 = icmp eq i32 %15, 4, !dbg !55
  br i1 %16, label %17, label %30, !dbg !56

17:                                               ; preds = %13
  %18 = load volatile i32, ptr inttoptr (i64 268472368 to ptr), align 16, !dbg !57
  %19 = load volatile i32, ptr inttoptr (i64 268472320 to ptr), align 4096, !dbg !59
  %20 = lshr i32 %19, 6, !dbg !60
  %21 = and i32 %20, 1, !dbg !61
  tail call void @Port_GsVif1Chain(i32 noundef %18, i32 noundef %21) #2, !dbg !62
  br label %30, !dbg !63

22:                                               ; preds = %12
  %23 = load volatile i32, ptr inttoptr (i64 268476416 to ptr), align 8192, !dbg !64
  %24 = and i32 %23, 12, !dbg !65
  %25 = icmp eq i32 %24, 4, !dbg !65
  %26 = zext i1 %25 to i32, !dbg !66
    #dbg_value(i32 %26, !46, !DIExpression(), !67)
  %27 = select i1 %25, ptr inttoptr (i64 268476464 to ptr), ptr inttoptr (i64 268476432 to ptr), !dbg !68
  %28 = load volatile i32, ptr %27, align 16, !dbg !69
  %29 = load volatile i32, ptr inttoptr (i64 268476448 to ptr), align 32, !dbg !70
  tail call void @Port_GsGifChannel(i32 noundef %28, i32 noundef %29, i32 noundef %26) #2, !dbg !71
  br label %30, !dbg !72

30:                                               ; preds = %12, %13, %17, %22
  %31 = load volatile i32, ptr %8, align 1024, !dbg !73
  %32 = and i32 %31, -257, !dbg !74
  store volatile i32 %32, ptr %8, align 1024, !dbg !75
  br label %33, !dbg !76

33:                                               ; preds = %30, %1
  ret ptr %8, !dbg !77
}

; Function Attrs: noimplicitfloat
declare !dbg !78 dso_local void @Port_GsVif1Chain(i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !81 dso_local void @Port_GsGifChannel(i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { nobuiltin noimplicitfloat nounwind "no-builtins" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!13, !14, !15, !16, !17, !18, !19}
!llvm.ident = !{!20}

!0 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !2, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/port/src/plat_gs.c", directory: "/src")
!2 = !{!3, !8, !9, !5, !12}
!3 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 64)
!4 = !DIDerivedType(tag: DW_TAG_volatile_type, baseType: !5)
!5 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint32_t", file: !6, line: 40, baseType: !7)
!6 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/stdint.h", directory: "")
!7 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!8 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!9 = !DIDerivedType(tag: DW_TAG_typedef, name: "uintptr_t", file: !10, line: 80, baseType: !11)
!10 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/corecrt.h", directory: "")
!11 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!12 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!13 = !{i32 7, !"Dwarf Version", i32 4}
!14 = !{i32 2, !"Debug Info Version", i32 3}
!15 = !{i32 1, !"wchar_size", i32 2}
!16 = !{i32 8, !"PIC Level", i32 2}
!17 = !{i32 7, !"uwtable", i32 2}
!18 = !{i32 1, !"MaxTLSAlign", i32 65536}
!19 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!20 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!21 = distinct !DISubprogram(name: "Port_DmaChcr", scope: !22, file: !22, line: 30, type: !23, scopeLine: 30, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !25, keyInstructions: true)
!22 = !DIFile(filename: "port/src/plat_gs.c", directory: "/src")
!23 = !DISubroutineType(types: !24)
!24 = !{!3, !12}
!25 = !{!26, !27}
!26 = !DILocalVariable(name: "channel", arg: 1, scope: !21, file: !22, line: 30, type: !12)
!27 = !DILocalVariable(name: "chcr", scope: !21, file: !22, line: 31, type: !3)
!28 = !DILocation(line: 0, scope: !21)
!29 = !DILocation(line: 31, column: 106, scope: !21)
!30 = !DILocation(line: 31, column: 96, scope: !21)
!31 = !DILocation(line: 31, column: 137, scope: !21)
!32 = !DILocation(line: 31, column: 129, scope: !21)
!33 = !DILocation(line: 31, column: 126, scope: !21, atomGroup: 1, atomRank: 4)
!34 = !DILocation(line: 31, column: 62, scope: !21, atomGroup: 1, atomRank: 3)
!35 = !DILocation(line: 31, column: 54, scope: !21, atomGroup: 1, atomRank: 2)
!36 = !DILocation(line: 33, column: 9, scope: !37)
!37 = distinct !DILexicalBlock(scope: !21, file: !22, line: 33, column: 9)
!38 = !DILocation(line: 33, column: 15, scope: !37)
!39 = !DILocation(line: 33, column: 15, scope: !37, atomGroup: 2, atomRank: 2)
!40 = !DILocation(line: 33, column: 15, scope: !37, atomGroup: 2, atomRank: 1)
!41 = !DILocalVariable(name: "channel", arg: 1, scope: !42, file: !22, line: 18, type: !12)
!42 = distinct !DISubprogram(name: "Port_DmaTransfer", scope: !22, file: !22, line: 18, type: !43, scopeLine: 18, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !45, keyInstructions: true)
!43 = !DISubroutineType(types: !44)
!44 = !{null, !12}
!45 = !{!41, !46}
!46 = !DILocalVariable(name: "chain", scope: !47, file: !22, line: 25, type: !12)
!47 = distinct !DILexicalBlock(scope: !48, file: !22, line: 24, column: 23)
!48 = distinct !DILexicalBlock(scope: !42, file: !22, line: 24, column: 9)
!49 = !DILocation(line: 0, scope: !42, inlinedAt: !50)
!50 = distinct !DILocation(line: 34, column: 9, scope: !51)
!51 = distinct !DILexicalBlock(scope: !37, file: !22, line: 33, column: 25)
!52 = !DILocation(line: 20, column: 22, scope: !53, inlinedAt: !50, atomGroup: 1, atomRank: 1)
!53 = distinct !DILexicalBlock(scope: !42, file: !22, line: 20, column: 9)
!54 = !DILocation(line: 20, column: 27, scope: !53, inlinedAt: !50)
!55 = !DILocation(line: 20, column: 107, scope: !53, inlinedAt: !50, atomGroup: 2, atomRank: 2)
!56 = !DILocation(line: 20, column: 22, scope: !53, inlinedAt: !50, atomGroup: 2, atomRank: 1)
!57 = !DILocation(line: 21, column: 26, scope: !58, inlinedAt: !50)
!58 = distinct !DILexicalBlock(scope: !53, file: !22, line: 20, column: 113)
!59 = !DILocation(line: 21, column: 103, scope: !58, inlinedAt: !50)
!60 = !DILocation(line: 21, column: 172, scope: !58, inlinedAt: !50)
!61 = !DILocation(line: 21, column: 178, scope: !58, inlinedAt: !50)
!62 = !DILocation(line: 21, column: 9, scope: !58, inlinedAt: !50)
!63 = !DILocation(line: 22, column: 5, scope: !58, inlinedAt: !50)
!64 = !DILocation(line: 25, column: 23, scope: !47, inlinedAt: !50)
!65 = !DILocation(line: 25, column: 103, scope: !47, inlinedAt: !50, atomGroup: 4, atomRank: 3)
!66 = !DILocation(line: 25, column: 103, scope: !47, inlinedAt: !50, atomGroup: 4, atomRank: 2)
!67 = !DILocation(line: 0, scope: !47, inlinedAt: !50)
!68 = !DILocation(line: 26, column: 27, scope: !47, inlinedAt: !50)
!69 = !DILocation(line: 26, scope: !47, inlinedAt: !50)
!70 = !DILocation(line: 26, column: 176, scope: !47, inlinedAt: !50)
!71 = !DILocation(line: 26, column: 9, scope: !47, inlinedAt: !50)
!72 = !DILocation(line: 27, column: 5, scope: !47, inlinedAt: !50)
!73 = !DILocation(line: 35, column: 15, scope: !51)
!74 = !DILocation(line: 35, column: 15, scope: !51, atomGroup: 3, atomRank: 2)
!75 = !DILocation(line: 35, column: 15, scope: !51, atomGroup: 3, atomRank: 1)
!76 = !DILocation(line: 36, column: 5, scope: !51)
!77 = !DILocation(line: 37, column: 5, scope: !21, atomGroup: 5, atomRank: 1)
!78 = !DISubprogram(name: "Port_GsVif1Chain", scope: !22, file: !22, line: 15, type: !79, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!79 = !DISubroutineType(types: !80)
!80 = !{null, !5, !12}
!81 = !DISubprogram(name: "Port_GsGifChannel", scope: !22, file: !22, line: 16, type: !82, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!82 = !DISubroutineType(types: !83)
!83 = !{null, !5, !5, !12}
