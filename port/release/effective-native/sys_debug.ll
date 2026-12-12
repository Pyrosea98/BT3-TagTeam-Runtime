; ModuleID = '/src/src/sys/debug.c'
source_filename = "/src/src/sys/debug.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @Dbg_Init() local_unnamed_addr #0 !dbg !9 {
  ret void, !dbg !13
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @Dbg_EndFrame() local_unnamed_addr #0 !dbg !14 {
  ret void, !dbg !15
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @Dbg_Stub2630A8() local_unnamed_addr #0 !dbg !16 {
  ret void, !dbg !17
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @Dbg_BeginFrame() local_unnamed_addr #0 !dbg !18 {
  ret void, !dbg !19
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @Dbg_Stub2630B8() local_unnamed_addr #0 !dbg !20 {
  ret void, !dbg !21
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @Dbg_Stub2630C0() local_unnamed_addr #0 !dbg !22 {
  ret void, !dbg !23
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @Dbg_Stub2630C8() local_unnamed_addr #0 !dbg !24 {
  ret i32 2, !dbg !30
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @Dbg_Stub2630D0() local_unnamed_addr #0 !dbg !31 {
  ret i32 0, !dbg !32
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @Dbg_AfterStoreImage() local_unnamed_addr #0 !dbg !33 {
  ret void, !dbg !34
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @Dbg_Stub2630E0() local_unnamed_addr #0 !dbg !35 {
  ret void, !dbg !36
}

attributes #0 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6, !7}
!llvm.ident = !{!8}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/src/sys/debug.c", directory: "/src")
!2 = !{i32 7, !"Dwarf Version", i32 4}
!3 = !{i32 2, !"Debug Info Version", i32 3}
!4 = !{i32 1, !"wchar_size", i32 2}
!5 = !{i32 8, !"PIC Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{i32 1, !"MaxTLSAlign", i32 65536}
!8 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!9 = distinct !DISubprogram(name: "Dbg_Init", scope: !10, file: !10, line: 5, type: !11, scopeLine: 5, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!10 = !DIFile(filename: "src/sys/debug.c", directory: "/src")
!11 = !DISubroutineType(types: !12)
!12 = !{null}
!13 = !DILocation(line: 6, column: 1, scope: !9, atomGroup: 1, atomRank: 1)
!14 = distinct !DISubprogram(name: "Dbg_EndFrame", scope: !10, file: !10, line: 9, type: !11, scopeLine: 9, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!15 = !DILocation(line: 10, column: 1, scope: !14, atomGroup: 1, atomRank: 1)
!16 = distinct !DISubprogram(name: "Dbg_Stub2630A8", scope: !10, file: !10, line: 13, type: !11, scopeLine: 13, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!17 = !DILocation(line: 14, column: 1, scope: !16, atomGroup: 1, atomRank: 1)
!18 = distinct !DISubprogram(name: "Dbg_BeginFrame", scope: !10, file: !10, line: 17, type: !11, scopeLine: 17, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!19 = !DILocation(line: 18, column: 1, scope: !18, atomGroup: 1, atomRank: 1)
!20 = distinct !DISubprogram(name: "Dbg_Stub2630B8", scope: !10, file: !10, line: 21, type: !11, scopeLine: 21, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!21 = !DILocation(line: 22, column: 1, scope: !20, atomGroup: 1, atomRank: 1)
!22 = distinct !DISubprogram(name: "Dbg_Stub2630C0", scope: !10, file: !10, line: 25, type: !11, scopeLine: 25, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!23 = !DILocation(line: 26, column: 1, scope: !22, atomGroup: 1, atomRank: 1)
!24 = distinct !DISubprogram(name: "Dbg_Stub2630C8", scope: !10, file: !10, line: 29, type: !25, scopeLine: 29, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!25 = !DISubroutineType(types: !26)
!26 = !{!27}
!27 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !28, line: 17, baseType: !29)
!28 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!29 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!30 = !DILocation(line: 30, column: 5, scope: !24, atomGroup: 1, atomRank: 1)
!31 = distinct !DISubprogram(name: "Dbg_Stub2630D0", scope: !10, file: !10, line: 34, type: !25, scopeLine: 34, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!32 = !DILocation(line: 35, column: 5, scope: !31, atomGroup: 1, atomRank: 1)
!33 = distinct !DISubprogram(name: "Dbg_AfterStoreImage", scope: !10, file: !10, line: 39, type: !11, scopeLine: 39, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!34 = !DILocation(line: 40, column: 1, scope: !33, atomGroup: 1, atomRank: 1)
!35 = distinct !DISubprogram(name: "Dbg_Stub2630E0", scope: !10, file: !10, line: 43, type: !11, scopeLine: 43, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!36 = !DILocation(line: 44, column: 1, scope: !35, atomGroup: 1, atomRank: 1)
