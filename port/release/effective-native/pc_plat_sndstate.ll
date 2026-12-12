; ModuleID = '/src/port/src/plat_sndstate.c'
source_filename = "/src/port/src/plat_sndstate.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.PortAdxView = type { i32, i32, i32, i32, [2 x i32], [256 x i8] }

@gPortAdxView = dso_local local_unnamed_addr global [16 x %struct.PortAdxView] zeroinitializer, align 16, !dbg !0
@gPortAdxCount = dso_local local_unnamed_addr global i32 0, align 4, !dbg !5

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Port_AdxTick() local_unnamed_addr #0 !dbg !36 {
    #dbg_value(i32 0, !40, !DIExpression(), !46)
  br label %1, !dbg !47

1:                                                ; preds = %0, %18
  %2 = phi i64 [ 0, %0 ], [ %19, %18 ]
    #dbg_value(i64 %2, !40, !DIExpression(), !46)
  %3 = getelementptr inbounds nuw %struct.PortAdxView, ptr @gPortAdxView, i64 %2, !dbg !48
    #dbg_value(ptr %3, !41, !DIExpression(), !49)
  %4 = load i32, ptr %3, align 8, !dbg !50
  %5 = icmp eq i32 %4, 3, !dbg !52
  br i1 %5, label %6, label %18, !dbg !53

6:                                                ; preds = %1
  %7 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !54
  %8 = load i32, ptr %7, align 4, !dbg !54
  %9 = icmp eq i32 %8, 0, !dbg !55
  br i1 %9, label %10, label %18, !dbg !56

10:                                               ; preds = %6
  %11 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !57
  %12 = load i32, ptr %11, align 8, !dbg !57
  %13 = icmp sgt i32 %12, 0, !dbg !58
  br i1 %13, label %14, label %18, !dbg !59

14:                                               ; preds = %10
  %15 = add nsw i32 %12, -1, !dbg !60
  store i32 %15, ptr %11, align 8, !dbg !61
  %16 = icmp eq i32 %15, 0, !dbg !62
  br i1 %16, label %17, label %18, !dbg !63

17:                                               ; preds = %14
  store i32 5, ptr %3, align 8, !dbg !64
  br label %18, !dbg !66

18:                                               ; preds = %17, %14, %10, %6, %1
  %19 = add nuw nsw i64 %2, 1, !dbg !67
    #dbg_value(i64 %19, !40, !DIExpression(), !46)
  %20 = icmp eq i64 %19, 16, !dbg !68
  br i1 %20, label %21, label %1, !dbg !69, !llvm.loop !70

21:                                               ; preds = %18
  ret void, !dbg !73
}

attributes #0 = { nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!28, !29, !30, !31, !32, !33, !34}
!llvm.ident = !{!35}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "gPortAdxView", scope: !2, file: !7, line: 23, type: !9, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, globals: !4, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/src/port/src/plat_sndstate.c", directory: "/src")
!4 = !{!5, !0}
!5 = !DIGlobalVariableExpression(var: !6, expr: !DIExpression())
!6 = distinct !DIGlobalVariable(name: "gPortAdxCount", scope: !2, file: !7, line: 22, type: !8, isLocal: false, isDefinition: true)
!7 = !DIFile(filename: "port/src/plat_sndstate.c", directory: "/src")
!8 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!9 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 35840, elements: !26)
!10 = !DIDerivedType(tag: DW_TAG_typedef, name: "PortAdxView", file: !7, line: 20, baseType: !11)
!11 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "PortAdxView", file: !7, line: 13, size: 2240, elements: !12)
!12 = !{!13, !14, !15, !16, !17, !21}
!13 = !DIDerivedType(tag: DW_TAG_member, name: "stat", scope: !11, file: !7, line: 14, baseType: !8, size: 32)
!14 = !DIDerivedType(tag: DW_TAG_member, name: "paused", scope: !11, file: !7, line: 15, baseType: !8, size: 32, offset: 32)
!15 = !DIDerivedType(tag: DW_TAG_member, name: "left", scope: !11, file: !7, line: 16, baseType: !8, size: 32, offset: 64)
!16 = !DIDerivedType(tag: DW_TAG_member, name: "vol", scope: !11, file: !7, line: 17, baseType: !8, size: 32, offset: 96)
!17 = !DIDerivedType(tag: DW_TAG_member, name: "pan", scope: !11, file: !7, line: 17, baseType: !18, size: 64, offset: 128)
!18 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 64, elements: !19)
!19 = !{!20}
!20 = !DISubrange(count: 2)
!21 = !DIDerivedType(tag: DW_TAG_member, name: "path", scope: !11, file: !7, line: 18, baseType: !22, size: 2048, offset: 192)
!22 = !DICompositeType(tag: DW_TAG_array_type, baseType: !23, size: 2048, elements: !24)
!23 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!24 = !{!25}
!25 = !DISubrange(count: 256)
!26 = !{!27}
!27 = !DISubrange(count: 16)
!28 = !{i32 7, !"Dwarf Version", i32 4}
!29 = !{i32 2, !"Debug Info Version", i32 3}
!30 = !{i32 1, !"wchar_size", i32 2}
!31 = !{i32 8, !"PIC Level", i32 2}
!32 = !{i32 7, !"uwtable", i32 2}
!33 = !{i32 1, !"MaxTLSAlign", i32 65536}
!34 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!35 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!36 = distinct !DISubprogram(name: "Port_AdxTick", scope: !7, file: !7, line: 26, type: !37, scopeLine: 26, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !39, keyInstructions: true)
!37 = !DISubroutineType(types: !38)
!38 = !{null}
!39 = !{!40, !41}
!40 = !DILocalVariable(name: "i", scope: !36, file: !7, line: 27, type: !8)
!41 = !DILocalVariable(name: "v", scope: !42, file: !7, line: 29, type: !45)
!42 = distinct !DILexicalBlock(scope: !43, file: !7, line: 28, column: 30)
!43 = distinct !DILexicalBlock(scope: !44, file: !7, line: 28, column: 5)
!44 = distinct !DILexicalBlock(scope: !36, file: !7, line: 28, column: 5)
!45 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !10, size: 64)
!46 = !DILocation(line: 0, scope: !36)
!47 = !DILocation(line: 28, column: 5, scope: !44, atomGroup: 15, atomRank: 1)
!48 = !DILocation(line: 29, column: 27, scope: !42, atomGroup: 4, atomRank: 2)
!49 = !DILocation(line: 0, scope: !42)
!50 = !DILocation(line: 30, column: 16, scope: !51)
!51 = distinct !DILexicalBlock(scope: !42, file: !7, line: 30, column: 13)
!52 = !DILocation(line: 30, column: 21, scope: !51, atomGroup: 5, atomRank: 2)
!53 = !DILocation(line: 30, column: 26, scope: !51, atomGroup: 5, atomRank: 1)
!54 = !DILocation(line: 30, column: 33, scope: !51)
!55 = !DILocation(line: 30, column: 30, scope: !51, atomGroup: 6, atomRank: 2)
!56 = !DILocation(line: 30, column: 40, scope: !51, atomGroup: 6, atomRank: 1)
!57 = !DILocation(line: 30, column: 46, scope: !51)
!58 = !DILocation(line: 30, column: 51, scope: !51, atomGroup: 7, atomRank: 2)
!59 = !DILocation(line: 30, column: 55, scope: !51, atomGroup: 7, atomRank: 1)
!60 = !DILocation(line: 30, column: 58, scope: !51, atomGroup: 8, atomRank: 2)
!61 = !DILocation(line: 30, column: 58, scope: !51, atomGroup: 8, atomRank: 1)
!62 = !DILocation(line: 30, column: 68, scope: !51, atomGroup: 9, atomRank: 2)
!63 = !DILocation(line: 30, column: 55, scope: !51, atomGroup: 9, atomRank: 1)
!64 = !DILocation(line: 31, column: 21, scope: !65, atomGroup: 10, atomRank: 1)
!65 = distinct !DILexicalBlock(scope: !51, file: !7, line: 30, column: 74)
!66 = !DILocation(line: 32, column: 9, scope: !65)
!67 = !DILocation(line: 28, column: 26, scope: !43, atomGroup: 11, atomRank: 2)
!68 = !DILocation(line: 28, column: 19, scope: !43, atomGroup: 2, atomRank: 1)
!69 = !DILocation(line: 28, column: 5, scope: !44, atomGroup: 3, atomRank: 1)
!70 = distinct !{!70, !71, !72}
!71 = !DILocation(line: 28, column: 5, scope: !44)
!72 = !DILocation(line: 33, column: 5, scope: !44)
!73 = !DILocation(line: 34, column: 1, scope: !36, atomGroup: 13, atomRank: 1)
