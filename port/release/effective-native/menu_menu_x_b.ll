; ModuleID = '/src/src/menu/menu_x_b.c'
source_filename = "/src/src/menu/menu_x_b.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

@gMenuArc10 = external local_unnamed_addr global i32, align 4
@gProgress = external local_unnamed_addr global i32, align 4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef i32 @OptMode_Main() local_unnamed_addr #0 !dbg !10 {
    #dbg_value(i32 0, !18, !DIExpression(), !20)
    #dbg_value(i32 1, !19, !DIExpression(), !20)
  %1 = load ptr addrspace(271), ptr @gMenuArc10, align 4, !dbg !21
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !23
  br i1 %2, label %3, label %10, !dbg !24

3:                                                ; preds = %0
  %4 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !25
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4, !dbg !27
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !27
  %7 = add nsw i32 %6, 5, !dbg !28
  %8 = tail call ptr @File_LoadSync(i32 noundef %7, ptr noundef null, i32 noundef 0) #2, !dbg !29
  %9 = addrspacecast ptr %8 to ptr addrspace(271), !dbg !30
  store ptr addrspace(271) %9, ptr @gMenuArc10, align 4, !dbg !31
  br label %10, !dbg !32

10:                                               ; preds = %3, %0
  br label %11, !dbg !33

11:                                               ; preds = %10, %29
  %12 = phi i32 [ %30, %29 ], [ 0, %10 ], !dbg !20
    #dbg_value(i32 1, !19, !DIExpression(), !20)
    #dbg_value(i32 %12, !18, !DIExpression(), !20)
  %13 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !34
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 24, !dbg !36
  %15 = load i32, ptr addrspace(271) %14, align 4, !dbg !37
  %16 = icmp eq i32 %15, 62, !dbg !38
  br i1 %16, label %17, label %29, !dbg !38

17:                                               ; preds = %11
  %18 = icmp eq i32 %12, 0, !dbg !39
  br i1 %18, label %19, label %20, !dbg !42

19:                                               ; preds = %17
    #dbg_value(i32 1, !18, !DIExpression(), !20)
  tail call void @Bgm_Play(i32 noundef 68376) #2, !dbg !43
  br label %20, !dbg !45

20:                                               ; preds = %19, %17
    #dbg_value(i32 1, !18, !DIExpression(), !20)
  %21 = tail call i32 @Option_Run(i32 noundef 1) #2, !dbg !46
  %22 = icmp eq i32 %21, 0, !dbg !48
  br i1 %22, label %23, label %29, !dbg !49

23:                                               ; preds = %20
  tail call void @Adx_StopAll() #2, !dbg !50
    #dbg_value(i32 0, !18, !DIExpression(), !20)
    #dbg_value(i32 0, !19, !DIExpression(), !20)
  %24 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !52
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 24, !dbg !53
  store i32 4, ptr addrspace(271) %25, align 4, !dbg !54
    #dbg_value(i32 poison, !19, !DIExpression(), !20)
    #dbg_value(i32 %30, !18, !DIExpression(), !20)
  %26 = tail call i32 @sceGsSyncPath(i32 noundef 0, i16 noundef 0) #2, !dbg !55
  %27 = load ptr addrspace(271), ptr @gMenuArc10, align 4, !dbg !56
  %28 = icmp eq ptr addrspace(271) %27, null, !dbg !58
  br i1 %28, label %34, label %32, !dbg !59

29:                                               ; preds = %20, %11
  %30 = phi i32 [ %12, %11 ], [ 1, %20 ], !dbg !20
    #dbg_value(i32 poison, !19, !DIExpression(), !20)
    #dbg_value(i32 %30, !18, !DIExpression(), !20)
  %31 = tail call i32 @sceGsSyncPath(i32 noundef 0, i16 noundef 0) #2, !dbg !55
  br label %11, !dbg !60, !llvm.loop !61

32:                                               ; preds = %23
  %33 = addrspacecast ptr addrspace(271) %27 to ptr, !dbg !63
  tail call void @Heap_Free(ptr noundef %33) #2, !dbg !65
  store ptr addrspace(271) null, ptr @gMenuArc10, align 4, !dbg !66
  br label %34, !dbg !67

34:                                               ; preds = %32, %23
  ret i32 0, !dbg !68
}

; Function Attrs: noimplicitfloat
declare !dbg !69 dso_local ptr @File_LoadSync(i32 noundef, ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !74 dso_local void @Bgm_Play(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !77 dso_local i32 @Option_Run(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !81 dso_local void @Adx_StopAll() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !84 dso_local i32 @sceGsSyncPath(i32 noundef, i16 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !89 dso_local void @Heap_Free(ptr noundef) local_unnamed_addr #1

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { nobuiltin noimplicitfloat nounwind "no-builtins" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6, !7, !8}
!llvm.ident = !{!9}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/src/menu/menu_x_b.c", directory: "/src")
!2 = !{i32 7, !"Dwarf Version", i32 4}
!3 = !{i32 2, !"Debug Info Version", i32 3}
!4 = !{i32 1, !"wchar_size", i32 2}
!5 = !{i32 8, !"PIC Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{i32 1, !"MaxTLSAlign", i32 65536}
!8 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!9 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!10 = distinct !DISubprogram(name: "OptMode_Main", scope: !11, file: !11, line: 15, type: !12, scopeLine: 15, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !17, keyInstructions: true)
!11 = !DIFile(filename: "src/menu/menu_x_b.c", directory: "/src")
!12 = !DISubroutineType(types: !13)
!13 = !{!14}
!14 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !15, line: 17, baseType: !16)
!15 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!16 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!17 = !{!18, !19}
!18 = !DILocalVariable(name: "bgm", scope: !10, file: !11, line: 16, type: !14)
!19 = !DILocalVariable(name: "result", scope: !10, file: !11, line: 17, type: !14)
!20 = !DILocation(line: 0, scope: !10)
!21 = !DILocation(line: 19, column: 9, scope: !22)
!22 = distinct !DILexicalBlock(scope: !10, file: !11, line: 19, column: 9)
!23 = !DILocation(line: 19, column: 20, scope: !22, atomGroup: 3, atomRank: 2)
!24 = !DILocation(line: 19, column: 20, scope: !22, atomGroup: 3, atomRank: 1)
!25 = !DILocation(line: 20, column: 36, scope: !26)
!26 = distinct !DILexicalBlock(scope: !22, file: !11, line: 19, column: 26)
!27 = !DILocation(line: 20, column: 47, scope: !26)
!28 = !DILocation(line: 20, column: 56, scope: !26)
!29 = !DILocation(line: 20, column: 22, scope: !26, atomGroup: 4, atomRank: 3)
!30 = !DILocation(line: 20, column: 22, scope: !26, atomGroup: 4, atomRank: 2)
!31 = !DILocation(line: 20, column: 20, scope: !26, atomGroup: 4, atomRank: 1)
!32 = !DILocation(line: 21, column: 5, scope: !26)
!33 = !DILocation(line: 22, column: 5, scope: !10)
!34 = !DILocation(line: 23, column: 17, scope: !35)
!35 = distinct !DILexicalBlock(scope: !10, file: !11, line: 22, column: 8)
!36 = !DILocation(line: 23, column: 28, scope: !35)
!37 = !DILocation(line: 23, column: 28, scope: !35, atomGroup: 5, atomRank: 2)
!38 = !DILocation(line: 23, column: 9, scope: !35, atomGroup: 5, atomRank: 1)
!39 = !DILocation(line: 25, column: 18, scope: !40, atomGroup: 6, atomRank: 2)
!40 = distinct !DILexicalBlock(scope: !41, file: !11, line: 25, column: 17)
!41 = distinct !DILexicalBlock(scope: !35, file: !11, line: 23, column: 34)
!42 = !DILocation(line: 25, column: 17, scope: !40, atomGroup: 6, atomRank: 1)
!43 = !DILocation(line: 27, column: 17, scope: !44)
!44 = distinct !DILexicalBlock(scope: !40, file: !11, line: 25, column: 23)
!45 = !DILocation(line: 28, column: 13, scope: !44)
!46 = !DILocation(line: 29, column: 17, scope: !47)
!47 = distinct !DILexicalBlock(scope: !41, file: !11, line: 29, column: 17)
!48 = !DILocation(line: 29, column: 31, scope: !47, atomGroup: 8, atomRank: 2)
!49 = !DILocation(line: 29, column: 31, scope: !47, atomGroup: 8, atomRank: 1)
!50 = !DILocation(line: 30, column: 17, scope: !51)
!51 = distinct !DILexicalBlock(scope: !47, file: !11, line: 29, column: 37)
!52 = !DILocation(line: 33, column: 17, scope: !51)
!53 = !DILocation(line: 33, column: 28, scope: !51)
!54 = !DILocation(line: 33, column: 33, scope: !51, atomGroup: 11, atomRank: 1)
!55 = !DILocation(line: 37, column: 9, scope: !35)
!56 = !DILocation(line: 39, column: 9, scope: !57)
!57 = distinct !DILexicalBlock(scope: !10, file: !11, line: 39, column: 9)
!58 = !DILocation(line: 39, column: 20, scope: !57, atomGroup: 15, atomRank: 2)
!59 = !DILocation(line: 39, column: 20, scope: !57, atomGroup: 15, atomRank: 1)
!60 = !DILocation(line: 38, column: 5, scope: !35, atomGroup: 14, atomRank: 1)
!61 = distinct !{!61, !33, !62}
!62 = !DILocation(line: 38, column: 24, scope: !10)
!63 = !DILocation(line: 40, column: 19, scope: !64)
!64 = distinct !DILexicalBlock(scope: !57, file: !11, line: 39, column: 26)
!65 = !DILocation(line: 40, column: 9, scope: !64)
!66 = !DILocation(line: 41, column: 20, scope: !64, atomGroup: 16, atomRank: 1)
!67 = !DILocation(line: 42, column: 5, scope: !64)
!68 = !DILocation(line: 43, column: 5, scope: !10, atomGroup: 18, atomRank: 1)
!69 = !DISubprogram(name: "File_LoadSync", scope: !70, file: !70, line: 89, type: !71, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!70 = !DIFile(filename: "include/menu/menu_a.h", directory: "/src")
!71 = !DISubroutineType(types: !72)
!72 = !{!73, !14, !73, !14}
!73 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!74 = !DISubprogram(name: "Bgm_Play", scope: !70, file: !70, line: 163, type: !75, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!75 = !DISubroutineType(types: !76)
!76 = !{null, !14}
!77 = !DISubprogram(name: "Option_Run", scope: !78, file: !78, line: 223, type: !79, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!78 = !DIFile(filename: "include/menu/menu_x.h", directory: "/src")
!79 = !DISubroutineType(types: !80)
!80 = !{!14, !14}
!81 = !DISubprogram(name: "Adx_StopAll", scope: !70, file: !70, line: 164, type: !82, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!82 = !DISubroutineType(types: !83)
!83 = !{null}
!84 = !DISubprogram(name: "sceGsSyncPath", scope: !70, file: !70, line: 138, type: !85, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!85 = !DISubroutineType(types: !86)
!86 = !{!14, !14, !87}
!87 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !15, line: 16, baseType: !88)
!88 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!89 = !DISubprogram(name: "Heap_Free", scope: !70, file: !70, line: 91, type: !90, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!90 = !DISubroutineType(types: !91)
!91 = !{null, !73}
