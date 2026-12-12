; ModuleID = '/src/src/menu/menu_w_b.c'
source_filename = "/src/src/menu/menu_w_b.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

@gProgress = external local_unnamed_addr global i32, align 4
@gMenuArc7 = external local_unnamed_addr global i32, align 4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef range(i32 0, 2) i32 @EvoMode_Main() local_unnamed_addr #0 !dbg !18 {
    #dbg_value(i32 0, !23, !DIExpression(), !27)
    #dbg_value(i32 0, !24, !DIExpression(), !27)
    #dbg_value(i32 1, !25, !DIExpression(), !27)
  %1 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !28
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 2000, !dbg !29
  store i32 -1, ptr addrspace(271) %2, align 4, !dbg !30
  %3 = load ptr addrspace(271), ptr @gMenuArc7, align 4, !dbg !31
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !33
  br i1 %4, label %5, label %12, !dbg !34

5:                                                ; preds = %0
  %6 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !35
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 4, !dbg !37
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !37
  %9 = add nsw i32 %8, 4, !dbg !38
  %10 = tail call ptr @File_LoadSync(i32 noundef %9, ptr noundef null, i32 noundef 0) #2, !dbg !39
  %11 = addrspacecast ptr %10 to ptr addrspace(271), !dbg !40
  store ptr addrspace(271) %11, ptr @gMenuArc7, align 4, !dbg !41
  br label %12, !dbg !42

12:                                               ; preds = %5, %0
  br label %13, !dbg !43

13:                                               ; preds = %12, %42
  %14 = phi i32 [ %43, %42 ], [ 0, %12 ], !dbg !44
    #dbg_value(i32 %14, !23, !DIExpression(), !27)
    #dbg_value(i32 1, !25, !DIExpression(), !27)
    #dbg_value(i32 0, !24, !DIExpression(), !27)
  %15 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !45
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 24, !dbg !47
  %17 = load i32, ptr addrspace(271) %16, align 4, !dbg !48
  switch i32 %17, label %42 [
    i32 48, label %18
    i32 49, label %24
    i32 50, label %31
  ], !dbg !49

18:                                               ; preds = %13
  %19 = icmp eq i32 %14, 0, !dbg !50
  br i1 %19, label %20, label %21, !dbg !53

20:                                               ; preds = %18
    #dbg_value(i32 1, !23, !DIExpression(), !27)
  tail call void @Bgm_Play(i32 noundef 68376) #2, !dbg !54
  br label %21, !dbg !56

21:                                               ; preds = %20, %18
    #dbg_value(i32 1, !23, !DIExpression(), !27)
  %22 = tail call i32 @EvoTop_Run(i32 noundef 1) #2, !dbg !57
    #dbg_value(i32 %22, !26, !DIExpression(), !27)
  switch i32 %22, label %42 [
    i32 0, label %47
    i32 1, label %38
    i32 2, label %23
  ], !dbg !58

23:                                               ; preds = %21
  br label %38, !dbg !60

24:                                               ; preds = %13
  %25 = tail call i32 @EvoZ_Run(i32 noundef 3) #2, !dbg !63
  %26 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !64
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 20, !dbg !67
  %28 = load i32, ptr addrspace(271) %27, align 4, !dbg !67
  %29 = and i32 %28, 1, !dbg !68
  %30 = icmp eq i32 %29, 0, !dbg !69
  br i1 %30, label %47, label %45, !dbg !70

31:                                               ; preds = %13
  %32 = tail call i32 @Shop_Run(i32 noundef 2) #2, !dbg !71
  %33 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !72
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 20, !dbg !75
  %35 = load i32, ptr addrspace(271) %34, align 4, !dbg !75
  %36 = and i32 %35, 1, !dbg !76
  %37 = icmp eq i32 %36, 0, !dbg !77
  br i1 %37, label %47, label %45, !dbg !78

38:                                               ; preds = %21, %23
  %39 = phi i32 [ 50, %23 ], [ 49, %21 ]
  %40 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !79
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 24, !dbg !79
  store i32 %39, ptr addrspace(271) %41, align 4, !dbg !79
  br label %42, !dbg !80

42:                                               ; preds = %38, %21, %13
  %43 = phi i32 [ %14, %13 ], [ 1, %21 ], [ 1, %38 ], !dbg !27
    #dbg_value(i32 %43, !23, !DIExpression(), !27)
    #dbg_value(i32 1, !25, !DIExpression(), !27)
    #dbg_value(i32 0, !24, !DIExpression(), !27)
  %44 = tail call i32 @sceGsSyncPath(i32 noundef 0, i16 noundef 0) #2, !dbg !80
  br label %13, !dbg !81, !llvm.loop !82

45:                                               ; preds = %31, %24
  %46 = tail call i32 @Port_EvoSaveRun() #2, !dbg !84
  br label %47, !dbg !84

47:                                               ; preds = %21, %45, %31, %24
  tail call void @Adx_StopAll() #2, !dbg !84
  %48 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !84
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 24, !dbg !84
  store i32 4, ptr addrspace(271) %49, align 4, !dbg !84
    #dbg_value(i32 poison, !23, !DIExpression(), !27)
    #dbg_value(i32 0, !25, !DIExpression(), !27)
    #dbg_value(i32 1, !24, !DIExpression(), !27)
  %50 = tail call i32 @sceGsSyncPath(i32 noundef 0, i16 noundef 0) #2, !dbg !80
  %51 = load ptr addrspace(271), ptr @gMenuArc7, align 4, !dbg !85
  %52 = icmp eq ptr addrspace(271) %51, null, !dbg !87
  br i1 %52, label %55, label %53, !dbg !88

53:                                               ; preds = %47
  %54 = addrspacecast ptr addrspace(271) %51 to ptr, !dbg !89
  tail call void @Heap_Free(ptr noundef %54) #2, !dbg !91
  store ptr addrspace(271) null, ptr @gMenuArc7, align 4, !dbg !92
  br label %55, !dbg !93

55:                                               ; preds = %53, %47
  ret i32 0, !dbg !94
}

; Function Attrs: noimplicitfloat
declare !dbg !95 dso_local ptr @File_LoadSync(i32 noundef, ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !100 dso_local void @Bgm_Play(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !103 dso_local i32 @EvoTop_Run(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !106 dso_local void @Adx_StopAll() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !109 dso_local i32 @EvoZ_Run(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !110 dso_local i32 @Port_EvoSaveRun() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !111 dso_local i32 @Shop_Run(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !113 dso_local i32 @sceGsSyncPath(i32 noundef, i16 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !118 dso_local void @Heap_Free(ptr noundef) local_unnamed_addr #1

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { nobuiltin noimplicitfloat nounwind "no-builtins" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!10, !11, !12, !13, !14, !15, !16}
!llvm.ident = !{!17}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !2, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/src/menu/menu_w_b.c", directory: "/src")
!2 = !{!3, !7}
!3 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 32)
!4 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !5, line: 17, baseType: !6)
!5 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!6 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!7 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !8, size: 32)
!8 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !5, line: 14, baseType: !9)
!9 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!10 = !{i32 7, !"Dwarf Version", i32 4}
!11 = !{i32 2, !"Debug Info Version", i32 3}
!12 = !{i32 1, !"wchar_size", i32 2}
!13 = !{i32 8, !"PIC Level", i32 2}
!14 = !{i32 7, !"uwtable", i32 2}
!15 = !{i32 1, !"MaxTLSAlign", i32 65536}
!16 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!17 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!18 = distinct !DISubprogram(name: "EvoMode_Main", scope: !19, file: !19, line: 25, type: !20, scopeLine: 25, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !22, keyInstructions: true)
!19 = !DIFile(filename: "src/menu/menu_w_b.c", directory: "/src")
!20 = !DISubroutineType(types: !21)
!21 = !{!4}
!22 = !{!23, !24, !25, !26}
!23 = !DILocalVariable(name: "bgm", scope: !18, file: !19, line: 26, type: !4)
!24 = !DILocalVariable(name: "done", scope: !18, file: !19, line: 27, type: !4)
!25 = !DILocalVariable(name: "result", scope: !18, file: !19, line: 28, type: !4)
!26 = !DILocalVariable(name: "r", scope: !18, file: !19, line: 29, type: !4)
!27 = !DILocation(line: 0, scope: !18)
!28 = !DILocation(line: 31, column: 53, scope: !18)
!29 = !DILocation(line: 31, column: 6, scope: !18)
!30 = !DILocation(line: 31, column: 73, scope: !18, atomGroup: 4, atomRank: 1)
!31 = !DILocation(line: 32, column: 9, scope: !32)
!32 = distinct !DILexicalBlock(scope: !18, file: !19, line: 32, column: 9)
!33 = !DILocation(line: 32, column: 19, scope: !32, atomGroup: 5, atomRank: 2)
!34 = !DILocation(line: 32, column: 19, scope: !32, atomGroup: 5, atomRank: 1)
!35 = !DILocation(line: 33, column: 35, scope: !36)
!36 = distinct !DILexicalBlock(scope: !32, file: !19, line: 32, column: 25)
!37 = !DILocation(line: 33, column: 46, scope: !36)
!38 = !DILocation(line: 33, column: 55, scope: !36)
!39 = !DILocation(line: 33, column: 21, scope: !36, atomGroup: 6, atomRank: 3)
!40 = !DILocation(line: 33, column: 21, scope: !36, atomGroup: 6, atomRank: 2)
!41 = !DILocation(line: 33, column: 19, scope: !36, atomGroup: 6, atomRank: 1)
!42 = !DILocation(line: 34, column: 5, scope: !36)
!43 = !DILocation(line: 35, column: 5, scope: !18)
!44 = !DILocation(line: 26, column: 9, scope: !18, atomGroup: 1, atomRank: 1)
!45 = !DILocation(line: 36, column: 17, scope: !46)
!46 = distinct !DILexicalBlock(scope: !18, file: !19, line: 35, column: 8)
!47 = !DILocation(line: 36, column: 28, scope: !46)
!48 = !DILocation(line: 36, column: 28, scope: !46, atomGroup: 7, atomRank: 2)
!49 = !DILocation(line: 36, column: 9, scope: !46, atomGroup: 7, atomRank: 1)
!50 = !DILocation(line: 38, column: 18, scope: !51, atomGroup: 8, atomRank: 2)
!51 = distinct !DILexicalBlock(scope: !52, file: !19, line: 38, column: 17)
!52 = distinct !DILexicalBlock(scope: !46, file: !19, line: 36, column: 34)
!53 = !DILocation(line: 38, column: 17, scope: !51, atomGroup: 8, atomRank: 1)
!54 = !DILocation(line: 40, column: 17, scope: !55)
!55 = distinct !DILexicalBlock(scope: !51, file: !19, line: 38, column: 23)
!56 = !DILocation(line: 41, column: 13, scope: !55)
!57 = !DILocation(line: 42, column: 17, scope: !52, atomGroup: 10, atomRank: 2)
!58 = !DILocation(line: 43, column: 19, scope: !59, atomGroup: 11, atomRank: 1)
!59 = distinct !DILexicalBlock(scope: !52, file: !19, line: 43, column: 17)
!60 = !DILocation(line: 50, column: 21, scope: !61, atomGroup: 16, atomRank: 1)
!61 = distinct !DILexicalBlock(scope: !62, file: !19, line: 44, column: 28)
!62 = distinct !DILexicalBlock(scope: !59, file: !19, line: 43, column: 25)
!63 = !DILocation(line: 61, column: 13, scope: !52)
!64 = !DILocation(line: 63, column: 50, scope: !65)
!65 = distinct !DILexicalBlock(scope: !66, file: !19, line: 63, column: 50)
!66 = distinct !DILexicalBlock(scope: !52, file: !19, line: 63, column: 13)
!67 = !DILocation(line: 63, column: 61, scope: !65)
!68 = !DILocation(line: 63, column: 66, scope: !65)
!69 = !DILocation(line: 63, column: 66, scope: !65, atomGroup: 22, atomRank: 2)
!70 = !DILocation(line: 63, column: 66, scope: !65, atomGroup: 22, atomRank: 1)
!71 = !DILocation(line: 70, column: 13, scope: !52)
!72 = !DILocation(line: 72, column: 50, scope: !73)
!73 = distinct !DILexicalBlock(scope: !74, file: !19, line: 72, column: 50)
!74 = distinct !DILexicalBlock(scope: !52, file: !19, line: 72, column: 13)
!75 = !DILocation(line: 72, column: 61, scope: !73)
!76 = !DILocation(line: 72, column: 66, scope: !73)
!77 = !DILocation(line: 72, column: 66, scope: !73, atomGroup: 27, atomRank: 2)
!78 = !DILocation(line: 72, column: 66, scope: !73, atomGroup: 27, atomRank: 1)
!79 = !DILocation(line: 0, scope: !61)
!80 = !DILocation(line: 79, column: 9, scope: !46)
!81 = !DILocation(line: 80, column: 5, scope: !46, atomGroup: 33, atomRank: 1)
!82 = distinct !{!82, !43, !83}
!83 = !DILocation(line: 80, column: 19, scope: !18)
!84 = !DILocation(line: 0, scope: !52)
!85 = !DILocation(line: 81, column: 9, scope: !86)
!86 = distinct !DILexicalBlock(scope: !18, file: !19, line: 81, column: 9)
!87 = !DILocation(line: 81, column: 19, scope: !86, atomGroup: 34, atomRank: 2)
!88 = !DILocation(line: 81, column: 19, scope: !86, atomGroup: 34, atomRank: 1)
!89 = !DILocation(line: 82, column: 19, scope: !90)
!90 = distinct !DILexicalBlock(scope: !86, file: !19, line: 81, column: 25)
!91 = !DILocation(line: 82, column: 9, scope: !90)
!92 = !DILocation(line: 83, column: 19, scope: !90, atomGroup: 35, atomRank: 1)
!93 = !DILocation(line: 84, column: 5, scope: !90)
!94 = !DILocation(line: 85, column: 5, scope: !18, atomGroup: 37, atomRank: 1)
!95 = !DISubprogram(name: "File_LoadSync", scope: !96, file: !96, line: 89, type: !97, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!96 = !DIFile(filename: "include/menu/menu_a.h", directory: "/src")
!97 = !DISubroutineType(types: !98)
!98 = !{!99, !4, !99, !4}
!99 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!100 = !DISubprogram(name: "Bgm_Play", scope: !96, file: !96, line: 163, type: !101, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!101 = !DISubroutineType(types: !102)
!102 = !{null, !4}
!103 = !DISubprogram(name: "EvoTop_Run", scope: !19, file: !19, line: 17, type: !104, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!104 = !DISubroutineType(types: !105)
!105 = !{!4, !4}
!106 = !DISubprogram(name: "Adx_StopAll", scope: !96, file: !96, line: 164, type: !107, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!107 = !DISubroutineType(types: !108)
!108 = !{null}
!109 = !DISubprogram(name: "EvoZ_Run", scope: !19, file: !19, line: 18, type: !104, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!110 = !DISubprogram(name: "Port_EvoSaveRun", scope: !19, file: !19, line: 63, type: !20, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!111 = !DISubprogram(name: "Shop_Run", scope: !112, file: !112, line: 193, type: !104, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!112 = !DIFile(filename: "include/menu/menu_w.h", directory: "/src")
!113 = !DISubprogram(name: "sceGsSyncPath", scope: !96, file: !96, line: 138, type: !114, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!114 = !DISubroutineType(types: !115)
!115 = !{!4, !4, !116}
!116 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !5, line: 16, baseType: !117)
!117 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!118 = !DISubprogram(name: "Heap_Free", scope: !96, file: !96, line: 91, type: !119, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!119 = !DISubroutineType(types: !120)
!120 = !{null, !99}
