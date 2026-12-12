; ModuleID = '/tmp/bulma-ref/src/menu/menu_z_b.c'
source_filename = "/tmp/bulma-ref/src/menu/menu_z_b.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

@gProgress = external local_unnamed_addr global i32, align 4
@gMenuArc8 = external local_unnamed_addr global i32, align 4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @Dc_Main() local_unnamed_addr #0 !dbg !37 {
    #dbg_value(i32 1, !42, !DIExpression(), !50)
  %1 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !51
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 1684, !dbg !52
  store i32 -1, ptr addrspace(271) %2, align 4, !dbg !53
  %3 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !54
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1688, !dbg !55
  store i32 0, ptr addrspace(271) %4, align 4, !dbg !56
    #dbg_value(i32 0, !43, !DIExpression(), !50)
  %5 = load ptr addrspace(271), ptr @gMenuArc8, align 4, !dbg !57
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !59
  br i1 %6, label %7, label %14, !dbg !60

7:                                                ; preds = %0
  %8 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !61
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 4, !dbg !63
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !63
  %11 = add nsw i32 %10, 11, !dbg !64
  %12 = tail call ptr @File_LoadSync(i32 noundef %11, ptr noundef null, i32 noundef 0) #2, !dbg !65
  %13 = addrspacecast ptr %12 to ptr addrspace(271), !dbg !66
  store ptr addrspace(271) %13, ptr @gMenuArc8, align 4, !dbg !67
  br label %14, !dbg !68

14:                                               ; preds = %7, %0
  br label %15, !dbg !69

15:                                               ; preds = %14, %45
    #dbg_value(i32 1, !42, !DIExpression(), !50)
    #dbg_value(i32 0, !43, !DIExpression(), !50)
  %16 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !70
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 24, !dbg !71
  %18 = load i32, ptr addrspace(271) %17, align 4, !dbg !72
  switch i32 %18, label %45 [
    i32 53, label %19
    i32 54, label %29
    i32 55, label %33
    i32 56, label %37
  ], !dbg !73

19:                                               ; preds = %15
  tail call void @Bgm_Play(i32 noundef 68376) #2, !dbg !74
  %20 = tail call i32 @DcMenu_Run(i32 noundef 1) #2, !dbg !75
    #dbg_value(i32 %20, !44, !DIExpression(), !50)
  tail call void @Adx_StopAll() #2, !dbg !76
  %21 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !76
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 24, !dbg !76
  switch i32 %20, label %27 [
    i32 60, label %23
    i32 0, label %28
  ], !dbg !77

23:                                               ; preds = %19
  store i32 60, ptr addrspace(271) %22, align 4, !dbg !79
  %24 = tail call i32 @CharRefMode_Main() #2, !dbg !81
  %25 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !82
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 24, !dbg !83
  store i32 53, ptr addrspace(271) %26, align 4, !dbg !84
  br label %45, !dbg !85

27:                                               ; preds = %19
  store i32 %20, ptr addrspace(271) %22, align 4, !dbg !86
  br label %45, !dbg !89

28:                                               ; preds = %19
    #dbg_value(i32 0, !42, !DIExpression(), !50)
  store i32 4, ptr addrspace(271) %22, align 4, !dbg !90
    #dbg_value(i32 1, !43, !DIExpression(), !50)
  br label %47

29:                                               ; preds = %15
  tail call void @Bgm_Play(i32 noundef 68376) #2, !dbg !92
  %30 = tail call i32 @DcPass_Run(i32 noundef 3) #2, !dbg !93
  tail call void @Adx_StopAll() #2, !dbg !94
  %31 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !95
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 24, !dbg !96
  store i32 53, ptr addrspace(271) %32, align 4, !dbg !97
  br label %45, !dbg !98

33:                                               ; preds = %15
  tail call void @Bgm_Play(i32 noundef 68376) #2, !dbg !99
  %34 = tail call i32 @DcList_Run(i32 noundef 2) #2, !dbg !100
  tail call void @Adx_StopAll() #2, !dbg !101
  %35 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !102
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 24, !dbg !103
  store i32 53, ptr addrspace(271) %36, align 4, !dbg !104
  br label %45, !dbg !105

37:                                               ; preds = %15
  tail call void @Bgm_Play(i32 noundef 68376) #2, !dbg !106
  %38 = tail call i32 @ReplayMenu_Run(i32 noundef 4) #2, !dbg !107
    #dbg_value(i32 %38, !44, !DIExpression(), !50)
  tail call void @Adx_StopAll() #2, !dbg !108
  switch i32 %38, label %39 [
    i32 0, label %42
    i32 1, label %47
  ], !dbg !109

39:                                               ; preds = %37
    #dbg_value(i32 0, !42, !DIExpression(), !50)
  %40 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !110
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 24, !dbg !113
  store i32 %38, ptr addrspace(271) %41, align 4, !dbg !114
  br label %47

42:                                               ; preds = %37
  %43 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !115
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 24, !dbg !117
  store i32 53, ptr addrspace(271) %44, align 4, !dbg !118
  br label %45

45:                                               ; preds = %42, %27, %15, %33, %29, %23
    #dbg_value(i32 1, !42, !DIExpression(), !50)
    #dbg_value(i32 0, !43, !DIExpression(), !50)
  %46 = tail call i32 @sceGsSyncPath(i32 noundef 0, i16 noundef 0) #2, !dbg !119
  br label %15, !dbg !120, !llvm.loop !121

47:                                               ; preds = %37, %28, %39
  %48 = phi i32 [ 0, %28 ], [ 0, %39 ], [ %38, %37 ]
    #dbg_value(i32 %48, !42, !DIExpression(), !50)
    #dbg_value(i32 1, !43, !DIExpression(), !50)
  %49 = tail call i32 @sceGsSyncPath(i32 noundef 0, i16 noundef 0) #2, !dbg !119
  %50 = load ptr addrspace(271), ptr @gMenuArc8, align 4, !dbg !123
  %51 = icmp eq ptr addrspace(271) %50, null, !dbg !125
  br i1 %51, label %54, label %52, !dbg !126

52:                                               ; preds = %47
  %53 = addrspacecast ptr addrspace(271) %50 to ptr, !dbg !127
  tail call void @Heap_Free(ptr noundef %53) #2, !dbg !129
  store ptr addrspace(271) null, ptr @gMenuArc8, align 4, !dbg !130
  br label %54, !dbg !131

54:                                               ; preds = %52, %47
  %55 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !132
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %55, i32 1680, !dbg !133
  %57 = load i32, ptr addrspace(271) %56, align 4, !dbg !134
  %58 = add nsw i32 %57, 1, !dbg !135
  store i32 %58, ptr addrspace(271) %56, align 4, !dbg !136
  ret i32 %48, !dbg !137
}

; Function Attrs: noimplicitfloat
declare !dbg !138 dso_local ptr @File_LoadSync(i32 noundef, ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !143 dso_local void @Bgm_Play(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !146 dso_local i32 @DcMenu_Run(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !149 dso_local void @Adx_StopAll() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !152 dso_local i32 @CharRefMode_Main() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !153 dso_local i32 @DcPass_Run(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !154 dso_local i32 @DcList_Run(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !155 dso_local i32 @ReplayMenu_Run(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !156 dso_local i32 @sceGsSyncPath(i32 noundef, i16 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !161 dso_local void @Heap_Free(ptr noundef) local_unnamed_addr #1

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { nobuiltin noimplicitfloat nounwind "no-builtins" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!29, !30, !31, !32, !33, !34, !35}
!llvm.ident = !{!36}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !2, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/tmp/bulma-ref/src/menu/menu_z_b.c", directory: "/tmp/bulma-ref")
!2 = !{!3}
!3 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 32)
!4 = !DIDerivedType(tag: DW_TAG_typedef, name: "ZProgress", file: !5, line: 110, baseType: !6)
!5 = !DIFile(filename: "include/menu/menu_z.h", directory: "/tmp/bulma-ref")
!6 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ZProgress", file: !5, line: 100, size: 13536, elements: !7)
!7 = !{!8, !12, !13, !18, !19, !20, !26, !27, !28}
!8 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !6, file: !5, line: 101, baseType: !9, size: 32)
!9 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !10, line: 17, baseType: !11)
!10 = !DIFile(filename: "port/include/port_compat.h", directory: "/tmp/bulma-ref")
!11 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!12 = !DIDerivedType(tag: DW_TAG_member, name: "baseFile", scope: !6, file: !5, line: 102, baseType: !9, size: 32, offset: 32)
!13 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !6, file: !5, line: 103, baseType: !14, size: 96, offset: 64)
!14 = !DICompositeType(tag: DW_TAG_array_type, baseType: !15, size: 96, elements: !16)
!15 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!16 = !{!17}
!17 = !DISubrange(count: 3)
!18 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !6, file: !5, line: 104, baseType: !9, size: 32, offset: 160)
!19 = !DIDerivedType(tag: DW_TAG_member, name: "mode", scope: !6, file: !5, line: 105, baseType: !9, size: 32, offset: 192)
!20 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C", scope: !6, file: !5, line: 106, baseType: !21, size: 13216, offset: 224)
!21 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 13216, elements: !24)
!22 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !10, line: 14, baseType: !23)
!23 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!24 = !{!25}
!25 = !DISubrange(count: 1652)
!26 = !DIDerivedType(tag: DW_TAG_member, name: "dcVisits", scope: !6, file: !5, line: 107, baseType: !9, size: 32, offset: 13440)
!27 = !DIDerivedType(tag: DW_TAG_member, name: "dcCursor", scope: !6, file: !5, line: 108, baseType: !9, size: 32, offset: 13472)
!28 = !DIDerivedType(tag: DW_TAG_member, name: "unk698", scope: !6, file: !5, line: 109, baseType: !9, size: 32, offset: 13504)
!29 = !{i32 7, !"Dwarf Version", i32 4}
!30 = !{i32 2, !"Debug Info Version", i32 3}
!31 = !{i32 1, !"wchar_size", i32 2}
!32 = !{i32 8, !"PIC Level", i32 2}
!33 = !{i32 7, !"uwtable", i32 2}
!34 = !{i32 1, !"MaxTLSAlign", i32 65536}
!35 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!36 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!37 = distinct !DISubprogram(name: "Dc_Main", scope: !38, file: !38, line: 21, type: !39, scopeLine: 21, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !41, keyInstructions: true)
!38 = !DIFile(filename: "src/menu/menu_z_b.c", directory: "/tmp/bulma-ref")
!39 = !DISubroutineType(types: !40)
!40 = !{!9}
!41 = !{!42, !43, !44, !45}
!42 = !DILocalVariable(name: "ret", scope: !37, file: !38, line: 22, type: !9)
!43 = !DILocalVariable(name: "done", scope: !37, file: !38, line: 23, type: !9)
!44 = !DILocalVariable(name: "next", scope: !37, file: !38, line: 24, type: !9)
!45 = !DILocalVariable(name: "start", scope: !46, file: !38, line: 74, type: !9)
!46 = distinct !DILexicalBlock(scope: !47, file: !38, line: 71, column: 28)
!47 = distinct !DILexicalBlock(scope: !48, file: !38, line: 71, column: 17)
!48 = distinct !DILexicalBlock(scope: !49, file: !38, line: 33, column: 34)
!49 = distinct !DILexicalBlock(scope: !37, file: !38, line: 32, column: 8)
!50 = !DILocation(line: 0, scope: !37)
!51 = !DILocation(line: 26, column: 35, scope: !37)
!52 = !DILocation(line: 26, column: 47, scope: !37)
!53 = !DILocation(line: 26, column: 56, scope: !37, atomGroup: 2, atomRank: 1)
!54 = !DILocation(line: 27, column: 35, scope: !37)
!55 = !DILocation(line: 27, column: 47, scope: !37)
!56 = !DILocation(line: 27, column: 54, scope: !37, atomGroup: 3, atomRank: 1)
!57 = !DILocation(line: 29, column: 9, scope: !58)
!58 = distinct !DILexicalBlock(scope: !37, file: !38, line: 29, column: 9)
!59 = !DILocation(line: 29, column: 19, scope: !58, atomGroup: 5, atomRank: 2)
!60 = !DILocation(line: 29, column: 19, scope: !58, atomGroup: 5, atomRank: 1)
!61 = !DILocation(line: 30, column: 35, scope: !62)
!62 = distinct !DILexicalBlock(scope: !58, file: !38, line: 29, column: 25)
!63 = !DILocation(line: 30, column: 46, scope: !62)
!64 = !DILocation(line: 30, column: 55, scope: !62)
!65 = !DILocation(line: 30, column: 21, scope: !62, atomGroup: 6, atomRank: 3)
!66 = !DILocation(line: 30, column: 21, scope: !62, atomGroup: 6, atomRank: 2)
!67 = !DILocation(line: 30, column: 19, scope: !62, atomGroup: 6, atomRank: 1)
!68 = !DILocation(line: 31, column: 5, scope: !62)
!69 = !DILocation(line: 32, column: 5, scope: !37)
!70 = !DILocation(line: 33, column: 17, scope: !49)
!71 = !DILocation(line: 33, column: 28, scope: !49)
!72 = !DILocation(line: 33, column: 28, scope: !49, atomGroup: 7, atomRank: 2)
!73 = !DILocation(line: 33, column: 9, scope: !49, atomGroup: 7, atomRank: 1)
!74 = !DILocation(line: 35, column: 13, scope: !48)
!75 = !DILocation(line: 36, column: 20, scope: !48, atomGroup: 8, atomRank: 2)
!76 = !DILocation(line: 0, scope: !48)
!77 = !DILocation(line: 38, column: 22, scope: !78, atomGroup: 9, atomRank: 1)
!78 = distinct !DILexicalBlock(scope: !48, file: !38, line: 38, column: 17)
!79 = !DILocation(line: 40, column: 33, scope: !80, atomGroup: 10, atomRank: 1)
!80 = distinct !DILexicalBlock(scope: !78, file: !38, line: 38, column: 29)
!81 = !DILocation(line: 41, column: 17, scope: !80)
!82 = !DILocation(line: 42, column: 17, scope: !80)
!83 = !DILocation(line: 42, column: 28, scope: !80)
!84 = !DILocation(line: 42, column: 33, scope: !80, atomGroup: 11, atomRank: 1)
!85 = !DILocation(line: 43, column: 17, scope: !80, atomGroup: 12, atomRank: 1)
!86 = !DILocation(line: 48, column: 33, scope: !87, atomGroup: 14, atomRank: 1)
!87 = distinct !DILexicalBlock(scope: !88, file: !38, line: 46, column: 28)
!88 = distinct !DILexicalBlock(scope: !48, file: !38, line: 46, column: 17)
!89 = !DILocation(line: 49, column: 13, scope: !87)
!90 = !DILocation(line: 52, column: 33, scope: !91, atomGroup: 16, atomRank: 1)
!91 = distinct !DILexicalBlock(scope: !88, file: !38, line: 49, column: 20)
!92 = !DILocation(line: 57, column: 13, scope: !48)
!93 = !DILocation(line: 58, column: 13, scope: !48)
!94 = !DILocation(line: 59, column: 13, scope: !48)
!95 = !DILocation(line: 60, column: 13, scope: !48)
!96 = !DILocation(line: 60, column: 24, scope: !48)
!97 = !DILocation(line: 60, column: 29, scope: !48, atomGroup: 19, atomRank: 1)
!98 = !DILocation(line: 61, column: 13, scope: !48, atomGroup: 20, atomRank: 1)
!99 = !DILocation(line: 63, column: 13, scope: !48)
!100 = !DILocation(line: 64, column: 13, scope: !48)
!101 = !DILocation(line: 65, column: 13, scope: !48)
!102 = !DILocation(line: 66, column: 13, scope: !48)
!103 = !DILocation(line: 66, column: 24, scope: !48)
!104 = !DILocation(line: 66, column: 29, scope: !48, atomGroup: 21, atomRank: 1)
!105 = !DILocation(line: 67, column: 13, scope: !48, atomGroup: 22, atomRank: 1)
!106 = !DILocation(line: 69, column: 13, scope: !48)
!107 = !DILocation(line: 70, column: 20, scope: !48, atomGroup: 23, atomRank: 2)
!108 = !DILocation(line: 0, scope: !47)
!109 = !DILocation(line: 71, column: 22, scope: !47, atomGroup: 24, atomRank: 1)
!110 = !DILocation(line: 81, column: 21, scope: !111)
!111 = distinct !DILexicalBlock(scope: !112, file: !38, line: 79, column: 24)
!112 = distinct !DILexicalBlock(scope: !46, file: !38, line: 77, column: 21)
!113 = !DILocation(line: 81, column: 32, scope: !111)
!114 = !DILocation(line: 81, column: 37, scope: !111, atomGroup: 29, atomRank: 1)
!115 = !DILocation(line: 86, column: 17, scope: !116)
!116 = distinct !DILexicalBlock(scope: !47, file: !38, line: 84, column: 20)
!117 = !DILocation(line: 86, column: 28, scope: !116)
!118 = !DILocation(line: 86, column: 33, scope: !116, atomGroup: 31, atomRank: 1)
!119 = !DILocation(line: 90, column: 9, scope: !49)
!120 = !DILocation(line: 91, column: 5, scope: !49, atomGroup: 34, atomRank: 1)
!121 = distinct !{!121, !69, !122}
!122 = !DILocation(line: 91, column: 19, scope: !37)
!123 = !DILocation(line: 92, column: 9, scope: !124)
!124 = distinct !DILexicalBlock(scope: !37, file: !38, line: 92, column: 9)
!125 = !DILocation(line: 92, column: 19, scope: !124, atomGroup: 35, atomRank: 2)
!126 = !DILocation(line: 92, column: 19, scope: !124, atomGroup: 35, atomRank: 1)
!127 = !DILocation(line: 93, column: 19, scope: !128)
!128 = distinct !DILexicalBlock(scope: !124, file: !38, line: 92, column: 25)
!129 = !DILocation(line: 93, column: 9, scope: !128)
!130 = !DILocation(line: 94, column: 19, scope: !128, atomGroup: 36, atomRank: 1)
!131 = !DILocation(line: 95, column: 5, scope: !128)
!132 = !DILocation(line: 96, column: 35, scope: !37)
!133 = !DILocation(line: 96, column: 47, scope: !37)
!134 = !DILocation(line: 96, column: 55, scope: !37)
!135 = !DILocation(line: 96, column: 55, scope: !37, atomGroup: 37, atomRank: 2)
!136 = !DILocation(line: 96, column: 55, scope: !37, atomGroup: 37, atomRank: 1)
!137 = !DILocation(line: 97, column: 5, scope: !37, atomGroup: 39, atomRank: 1)
!138 = !DISubprogram(name: "File_LoadSync", scope: !139, file: !139, line: 89, type: !140, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!139 = !DIFile(filename: "include/menu/menu_a.h", directory: "/tmp/bulma-ref")
!140 = !DISubroutineType(types: !141)
!141 = !{!142, !9, !142, !9}
!142 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!143 = !DISubprogram(name: "Bgm_Play", scope: !139, file: !139, line: 163, type: !144, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!144 = !DISubroutineType(types: !145)
!145 = !{null, !9}
!146 = !DISubprogram(name: "DcMenu_Run", scope: !5, file: !5, line: 458, type: !147, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!147 = !DISubroutineType(types: !148)
!148 = !{!9, !9}
!149 = !DISubprogram(name: "Adx_StopAll", scope: !139, file: !139, line: 164, type: !150, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!150 = !DISubroutineType(types: !151)
!151 = !{null}
!152 = !DISubprogram(name: "CharRefMode_Main", scope: !38, file: !38, line: 11, type: !39, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!153 = !DISubprogram(name: "DcPass_Run", scope: !5, file: !5, line: 437, type: !147, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!154 = !DISubprogram(name: "DcList_Run", scope: !5, file: !5, line: 456, type: !147, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!155 = !DISubprogram(name: "ReplayMenu_Run", scope: !5, file: !5, line: 447, type: !147, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!156 = !DISubprogram(name: "sceGsSyncPath", scope: !139, file: !139, line: 138, type: !157, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!157 = !DISubroutineType(types: !158)
!158 = !{!9, !9, !159}
!159 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !10, line: 16, baseType: !160)
!160 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!161 = !DISubprogram(name: "Heap_Free", scope: !139, file: !139, line: 91, type: !162, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!162 = !DISubroutineType(types: !163)
!163 = !{null, !142}
