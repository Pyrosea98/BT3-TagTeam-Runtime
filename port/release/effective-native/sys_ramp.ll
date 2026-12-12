; ModuleID = '/src/src/sys/ramp.c'
source_filename = "/src/src/sys/ramp.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: write) uwtable
define dso_local void @Ramp_Stop(ptr noundef writeonly captures(none) initializes((4, 8)) %0) local_unnamed_addr #0 !dbg !10 {
    #dbg_value(ptr %0, !31, !DIExpression(), !32)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !33
  store i32 -1, ptr %2, align 4, !dbg !34
  ret void, !dbg !35
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: write) uwtable
define dso_local void @Ramp_Start(ptr noundef writeonly captures(none) initializes((4, 24)) %0, float noundef %1, float noundef %2, float noundef %3) local_unnamed_addr #0 !dbg !36 {
    #dbg_value(ptr %0, !40, !DIExpression(), !44)
    #dbg_value(float %1, !41, !DIExpression(), !44)
    #dbg_value(float %2, !42, !DIExpression(), !44)
    #dbg_value(float %3, !43, !DIExpression(), !44)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !45
  store i32 0, ptr %5, align 4, !dbg !46
  %6 = fmul float %1, 3.000000e+01, !dbg !47
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !48
  store float %6, ptr %7, align 4, !dbg !49
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !50
  store float %2, ptr %8, align 4, !dbg !51
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !52
  store float %3, ptr %9, align 4, !dbg !53
  %10 = fsub float %3, %2, !dbg !54
  %11 = fdiv float %10, %6, !dbg !55
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !56
  store float %11, ptr %12, align 4, !dbg !57
  ret void, !dbg !58
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local range(i32 0, 2) i32 @Ramp_Step(ptr noundef captures(none) %0) local_unnamed_addr #1 !dbg !59 {
    #dbg_value(ptr %0, !63, !DIExpression(), !64)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !65
  %3 = load i32, ptr %2, align 4, !dbg !65
  %4 = icmp eq i32 %3, -1, !dbg !67
  br i1 %4, label %29, label %5, !dbg !68

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !69
  %7 = load float, ptr %6, align 4, !dbg !70
  %8 = fadd float %7, -1.000000e+00, !dbg !71
  store float %8, ptr %6, align 4, !dbg !72
  %9 = fcmp ugt float %8, 0x3F1A36E2E0000000, !dbg !73
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !64
  br i1 %9, label %14, label %11, !dbg !75

11:                                               ; preds = %5
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !76
  %13 = load float, ptr %12, align 4, !dbg !78
  br label %26, !dbg !79

14:                                               ; preds = %5
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !80
  %16 = load float, ptr %15, align 4, !dbg !80
  %17 = load float, ptr %10, align 4, !dbg !81
  %18 = fadd float %16, %17, !dbg !82
  store float %18, ptr %10, align 4, !dbg !83
  %19 = fcmp ogt float %16, 0.000000e+00, !dbg !84
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !86
  %21 = load float, ptr %20, align 4, !dbg !86
  br i1 %19, label %22, label %24, !dbg !87

22:                                               ; preds = %14
  %23 = fcmp olt float %21, %18, !dbg !88
  br i1 %23, label %26, label %29, !dbg !91

24:                                               ; preds = %14
  %25 = fcmp olt float %18, %21, !dbg !92
  br i1 %25, label %26, label %29, !dbg !95

26:                                               ; preds = %24, %22, %11
  %27 = phi float [ %13, %11 ], [ %21, %22 ], [ %21, %24 ]
  %28 = phi i32 [ 1, %11 ], [ 0, %22 ], [ 0, %24 ]
  store float %27, ptr %10, align 4, !dbg !64
  br label %29, !dbg !96

29:                                               ; preds = %26, %22, %24, %1
  %30 = phi i32 [ 1, %1 ], [ 0, %22 ], [ 0, %24 ], [ %28, %26 ], !dbg !64
  ret i32 %30, !dbg !96
}

attributes #0 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: write) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6, !7, !8}
!llvm.ident = !{!9}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/src/sys/ramp.c", directory: "/src")
!2 = !{i32 7, !"Dwarf Version", i32 4}
!3 = !{i32 2, !"Debug Info Version", i32 3}
!4 = !{i32 1, !"wchar_size", i32 2}
!5 = !{i32 8, !"PIC Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{i32 1, !"MaxTLSAlign", i32 65536}
!8 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!9 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!10 = distinct !DISubprogram(name: "Ramp_Stop", scope: !11, file: !11, line: 5, type: !12, scopeLine: 5, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !30, keyInstructions: true)
!11 = !DIFile(filename: "src/sys/ramp.c", directory: "/src")
!12 = !DISubroutineType(types: !13)
!13 = !{null, !14}
!14 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !15, size: 64)
!15 = !DIDerivedType(tag: DW_TAG_typedef, name: "Ramp", file: !16, line: 37, baseType: !17)
!16 = !DIFile(filename: "include/sys/ramp.h", directory: "/src")
!17 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Ramp", file: !16, line: 30, size: 192, elements: !18)
!18 = !{!19, !23, !24, !27, !28, !29}
!19 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !17, file: !16, line: 31, baseType: !20, size: 32)
!20 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !21, line: 17, baseType: !22)
!21 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!22 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!23 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !17, file: !16, line: 32, baseType: !20, size: 32, offset: 32)
!24 = !DIDerivedType(tag: DW_TAG_member, name: "frames", scope: !17, file: !16, line: 33, baseType: !25, size: 32, offset: 64)
!25 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !21, line: 21, baseType: !26)
!26 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!27 = !DIDerivedType(tag: DW_TAG_member, name: "step", scope: !17, file: !16, line: 34, baseType: !25, size: 32, offset: 96)
!28 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !17, file: !16, line: 35, baseType: !25, size: 32, offset: 128)
!29 = !DIDerivedType(tag: DW_TAG_member, name: "target", scope: !17, file: !16, line: 36, baseType: !25, size: 32, offset: 160)
!30 = !{!31}
!31 = !DILocalVariable(name: "ramp", arg: 1, scope: !10, file: !11, line: 5, type: !14)
!32 = !DILocation(line: 0, scope: !10)
!33 = !DILocation(line: 6, column: 11, scope: !10)
!34 = !DILocation(line: 6, column: 17, scope: !10, atomGroup: 1, atomRank: 1)
!35 = !DILocation(line: 7, column: 1, scope: !10, atomGroup: 2, atomRank: 1)
!36 = distinct !DISubprogram(name: "Ramp_Start", scope: !11, file: !11, line: 10, type: !37, scopeLine: 10, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !39, keyInstructions: true)
!37 = !DISubroutineType(types: !38)
!38 = !{null, !14, !25, !25, !25}
!39 = !{!40, !41, !42, !43}
!40 = !DILocalVariable(name: "ramp", arg: 1, scope: !36, file: !11, line: 10, type: !14)
!41 = !DILocalVariable(name: "seconds", arg: 2, scope: !36, file: !11, line: 10, type: !25)
!42 = !DILocalVariable(name: "from", arg: 3, scope: !36, file: !11, line: 10, type: !25)
!43 = !DILocalVariable(name: "to", arg: 4, scope: !36, file: !11, line: 10, type: !25)
!44 = !DILocation(line: 0, scope: !36)
!45 = !DILocation(line: 11, column: 11, scope: !36)
!46 = !DILocation(line: 11, column: 17, scope: !36, atomGroup: 1, atomRank: 1)
!47 = !DILocation(line: 12, column: 28, scope: !36, atomGroup: 2, atomRank: 2)
!48 = !DILocation(line: 12, column: 11, scope: !36)
!49 = !DILocation(line: 12, column: 18, scope: !36, atomGroup: 2, atomRank: 1)
!50 = !DILocation(line: 13, column: 11, scope: !36)
!51 = !DILocation(line: 13, column: 17, scope: !36, atomGroup: 3, atomRank: 1)
!52 = !DILocation(line: 14, column: 11, scope: !36)
!53 = !DILocation(line: 14, column: 18, scope: !36, atomGroup: 4, atomRank: 1)
!54 = !DILocation(line: 15, column: 22, scope: !36)
!55 = !DILocation(line: 15, column: 30, scope: !36, atomGroup: 5, atomRank: 2)
!56 = !DILocation(line: 15, column: 11, scope: !36)
!57 = !DILocation(line: 15, column: 16, scope: !36, atomGroup: 5, atomRank: 1)
!58 = !DILocation(line: 16, column: 1, scope: !36, atomGroup: 6, atomRank: 1)
!59 = distinct !DISubprogram(name: "Ramp_Step", scope: !11, file: !11, line: 19, type: !60, scopeLine: 19, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !62, keyInstructions: true)
!60 = !DISubroutineType(types: !61)
!61 = !{!20, !14}
!62 = !{!63}
!63 = !DILocalVariable(name: "ramp", arg: 1, scope: !59, file: !11, line: 19, type: !14)
!64 = !DILocation(line: 0, scope: !59)
!65 = !DILocation(line: 20, column: 15, scope: !66)
!66 = distinct !DILexicalBlock(scope: !59, file: !11, line: 20, column: 9)
!67 = !DILocation(line: 20, column: 21, scope: !66, atomGroup: 1, atomRank: 2)
!68 = !DILocation(line: 20, column: 21, scope: !66, atomGroup: 1, atomRank: 1)
!69 = !DILocation(line: 23, column: 11, scope: !59)
!70 = !DILocation(line: 23, column: 18, scope: !59)
!71 = !DILocation(line: 23, column: 18, scope: !59, atomGroup: 3, atomRank: 2)
!72 = !DILocation(line: 23, column: 18, scope: !59, atomGroup: 3, atomRank: 1)
!73 = !DILocation(line: 24, column: 22, scope: !74, atomGroup: 4, atomRank: 2)
!74 = distinct !DILexicalBlock(scope: !59, file: !11, line: 24, column: 9)
!75 = !DILocation(line: 24, column: 22, scope: !74, atomGroup: 4, atomRank: 1)
!76 = !DILocation(line: 25, column: 29, scope: !77)
!77 = distinct !DILexicalBlock(scope: !74, file: !11, line: 24, column: 40)
!78 = !DILocation(line: 25, column: 29, scope: !77, atomGroup: 5, atomRank: 2)
!79 = !DILocation(line: 26, column: 9, scope: !77, atomGroup: 6, atomRank: 1)
!80 = !DILocation(line: 28, column: 26, scope: !59)
!81 = !DILocation(line: 28, column: 17, scope: !59)
!82 = !DILocation(line: 28, column: 17, scope: !59, atomGroup: 7, atomRank: 2)
!83 = !DILocation(line: 28, column: 17, scope: !59, atomGroup: 7, atomRank: 1)
!84 = !DILocation(line: 29, column: 16, scope: !85, atomGroup: 8, atomRank: 2)
!85 = distinct !DILexicalBlock(scope: !59, file: !11, line: 29, column: 9)
!86 = !DILocation(line: 0, scope: !85)
!87 = !DILocation(line: 29, column: 16, scope: !85, atomGroup: 8, atomRank: 1)
!88 = !DILocation(line: 30, column: 26, scope: !89, atomGroup: 9, atomRank: 2)
!89 = distinct !DILexicalBlock(scope: !90, file: !11, line: 30, column: 13)
!90 = distinct !DILexicalBlock(scope: !85, file: !11, line: 29, column: 30)
!91 = !DILocation(line: 30, column: 26, scope: !89, atomGroup: 9, atomRank: 1)
!92 = !DILocation(line: 34, column: 25, scope: !93, atomGroup: 11, atomRank: 2)
!93 = distinct !DILexicalBlock(scope: !94, file: !11, line: 34, column: 13)
!94 = distinct !DILexicalBlock(scope: !85, file: !11, line: 33, column: 12)
!95 = !DILocation(line: 34, column: 25, scope: !93, atomGroup: 11, atomRank: 1)
!96 = !DILocation(line: 39, column: 1, scope: !59, atomGroup: 14, atomRank: 1)
