; ModuleID = '/src/src/battle/hud_d.c'
source_filename = "/src/src/battle/hud_d.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudSprite_Draw(ptr noundef %0, ptr noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !10 {
    #dbg_value(ptr %0, !42, !DIExpression(), !45)
    #dbg_value(ptr %1, !43, !DIExpression(), !45)
    #dbg_value(i32 %2, !44, !DIExpression(), !45)
  %4 = trunc i32 %2 to i8, !dbg !46
  tail call void @HudSprite_DrawAt(ptr noundef %0, ptr noundef %1, i8 noundef %4, i32 noundef 10752, i32 noundef 11392) #4, !dbg !47
  ret void, !dbg !48
}

; Function Attrs: noimplicitfloat
declare !dbg !49 dso_local void @HudSprite_DrawAt(ptr noundef, ptr noundef, i8 noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @HudNode_Show(ptr noundef captures(none) %0, i32 noundef %1) local_unnamed_addr #2 !dbg !52 {
    #dbg_value(ptr %0, !83, !DIExpression(), !85)
    #dbg_value(i32 %1, !84, !DIExpression(), !85)
  %3 = load i32, ptr %0, align 4, !dbg !86
  %4 = and i32 %3, -2, !dbg !87
  %5 = icmp eq i32 %1, 0, !dbg !88
  %6 = zext i1 %5 to i32, !dbg !88
  %7 = or disjoint i32 %4, %6, !dbg !89
  store i32 %7, ptr %0, align 4, !dbg !90
  ret void, !dbg !91
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: write) uwtable
define dso_local void @HudNode_SetPos(ptr noundef writeonly captures(none) initializes((16, 24)) %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #3 !dbg !92 {
    #dbg_value(ptr %0, !96, !DIExpression(), !99)
    #dbg_value(i32 %1, !97, !DIExpression(), !99)
    #dbg_value(i32 %2, !98, !DIExpression(), !99)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !100
  store i32 %1, ptr %4, align 4, !dbg !101
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !102
  store i32 %2, ptr %5, align 4, !dbg !103
  ret void, !dbg !104
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: write) uwtable
define dso_local void @HudNode_SetOfs(ptr noundef writeonly captures(none) initializes((24, 32)) %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #3 !dbg !105 {
    #dbg_value(ptr %0, !107, !DIExpression(), !110)
    #dbg_value(i32 %1, !108, !DIExpression(), !110)
    #dbg_value(i32 %2, !109, !DIExpression(), !110)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !111
  store i32 %1, ptr %4, align 4, !dbg !112
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 28, !dbg !113
  store i32 %2, ptr %5, align 4, !dbg !114
  ret void, !dbg !115
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: write) uwtable
define dso_local void @HudNode_SetRot(ptr noundef writeonly captures(none) initializes((4, 8)) %0, float noundef %1) local_unnamed_addr #3 !dbg !116 {
    #dbg_value(ptr %0, !120, !DIExpression(), !122)
    #dbg_value(float %1, !121, !DIExpression(), !122)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !123
  store float %1, ptr %3, align 4, !dbg !124
  ret void, !dbg !125
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: write) uwtable
define dso_local void @HudNode_SetUnk8(ptr noundef writeonly captures(none) initializes((8, 16)) %0, float noundef %1, float noundef %2) local_unnamed_addr #3 !dbg !126 {
    #dbg_value(ptr %0, !130, !DIExpression(), !133)
    #dbg_value(float %1, !131, !DIExpression(), !133)
    #dbg_value(float %2, !132, !DIExpression(), !133)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !134
  store float %1, ptr %4, align 4, !dbg !135
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !136
  store float %2, ptr %5, align 4, !dbg !137
  ret void, !dbg !138
}

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: write) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { nobuiltin noimplicitfloat nounwind "no-builtins" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6, !7, !8}
!llvm.ident = !{!9}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/src/battle/hud_d.c", directory: "/src")
!2 = !{i32 7, !"Dwarf Version", i32 4}
!3 = !{i32 2, !"Debug Info Version", i32 3}
!4 = !{i32 1, !"wchar_size", i32 2}
!5 = !{i32 8, !"PIC Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{i32 1, !"MaxTLSAlign", i32 65536}
!8 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!9 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!10 = distinct !DISubprogram(name: "HudSprite_Draw", scope: !11, file: !11, line: 13, type: !12, scopeLine: 13, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !41, keyInstructions: true)
!11 = !DIFile(filename: "src/battle/hud_d.c", directory: "/src")
!12 = !DISubroutineType(types: !13)
!13 = !{null, !14, !38, !39}
!14 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !15, size: 64)
!15 = !DIDerivedType(tag: DW_TAG_typedef, name: "HudDSprite", file: !16, line: 21, baseType: !17)
!16 = !DIFile(filename: "include/battle/hud_d.h", directory: "/src")
!17 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "HudDSprite", file: !16, line: 14, size: 224, elements: !18)
!18 = !{!19, !23, !26, !27, !31, !32, !35, !36, !37}
!19 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !17, file: !16, line: 15, baseType: !20, size: 32)
!20 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !21, line: 18, baseType: !22)
!21 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!22 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!23 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !17, file: !16, line: 16, baseType: !24, size: 16, offset: 32)
!24 = !DIDerivedType(tag: DW_TAG_typedef, name: "s16", file: !21, line: 15, baseType: !25)
!25 = !DIBasicType(name: "short", size: 16, encoding: DW_ATE_signed)
!26 = !DIDerivedType(tag: DW_TAG_member, name: "texSub", scope: !17, file: !16, line: 17, baseType: !24, size: 16, offset: 48)
!27 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !17, file: !16, line: 18, baseType: !28, size: 64, offset: 64)
!28 = !DICompositeType(tag: DW_TAG_array_type, baseType: !24, size: 64, elements: !29)
!29 = !{!30}
!30 = !DISubrange(count: 4)
!31 = !DIDerivedType(tag: DW_TAG_member, name: "uv", scope: !17, file: !16, line: 19, baseType: !28, size: 64, offset: 128)
!32 = !DIDerivedType(tag: DW_TAG_member, name: "r", scope: !17, file: !16, line: 20, baseType: !33, size: 8, offset: 192)
!33 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !21, line: 14, baseType: !34)
!34 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!35 = !DIDerivedType(tag: DW_TAG_member, name: "g", scope: !17, file: !16, line: 20, baseType: !33, size: 8, offset: 200)
!36 = !DIDerivedType(tag: DW_TAG_member, name: "b", scope: !17, file: !16, line: 20, baseType: !33, size: 8, offset: 208)
!37 = !DIDerivedType(tag: DW_TAG_member, name: "a", scope: !17, file: !16, line: 20, baseType: !33, size: 8, offset: 216)
!38 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!39 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !21, line: 17, baseType: !40)
!40 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!41 = !{!42, !43, !44}
!42 = !DILocalVariable(name: "spr", arg: 1, scope: !10, file: !11, line: 13, type: !14)
!43 = !DILocalVariable(name: "res", arg: 2, scope: !10, file: !11, line: 13, type: !38)
!44 = !DILocalVariable(name: "additive", arg: 3, scope: !10, file: !11, line: 13, type: !39)
!45 = !DILocation(line: 0, scope: !10)
!46 = !DILocation(line: 14, column: 32, scope: !10)
!47 = !DILocation(line: 14, column: 5, scope: !10)
!48 = !DILocation(line: 15, column: 1, scope: !10, atomGroup: 1, atomRank: 1)
!49 = !DISubprogram(name: "HudSprite_DrawAt", scope: !11, file: !11, line: 9, type: !50, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!50 = !DISubroutineType(types: !51)
!51 = !{null, !14, !38, !33, !39, !39}
!52 = distinct !DISubprogram(name: "HudNode_Show", scope: !11, file: !11, line: 18, type: !53, scopeLine: 18, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !82, keyInstructions: true)
!53 = !DISubroutineType(types: !54)
!54 = !{null, !55, !39}
!55 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !56, size: 64)
!56 = !DIDerivedType(tag: DW_TAG_typedef, name: "HudDNode", file: !16, line: 39, baseType: !57)
!57 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "HudDNode", file: !16, line: 24, size: 448, elements: !58)
!58 = !{!59, !60, !63, !64, !65, !66, !67, !68, !69, !70, !73, !74, !77, !81}
!59 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !57, file: !16, line: 25, baseType: !20, size: 32)
!60 = !DIDerivedType(tag: DW_TAG_member, name: "rot", scope: !57, file: !16, line: 26, baseType: !61, size: 32, offset: 32)
!61 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !21, line: 21, baseType: !62)
!62 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!63 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !57, file: !16, line: 27, baseType: !61, size: 32, offset: 64)
!64 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !57, file: !16, line: 28, baseType: !61, size: 32, offset: 96)
!65 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !57, file: !16, line: 29, baseType: !39, size: 32, offset: 128)
!66 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !57, file: !16, line: 30, baseType: !39, size: 32, offset: 160)
!67 = !DIDerivedType(tag: DW_TAG_member, name: "ofsX", scope: !57, file: !16, line: 31, baseType: !39, size: 32, offset: 192)
!68 = !DIDerivedType(tag: DW_TAG_member, name: "ofsY", scope: !57, file: !16, line: 32, baseType: !39, size: 32, offset: 224)
!69 = !DIDerivedType(tag: DW_TAG_member, name: "sprCount", scope: !57, file: !16, line: 33, baseType: !20, size: 32, offset: 256)
!70 = !DIDerivedType(tag: DW_TAG_member, name: "sprList", scope: !57, file: !16, line: 34, baseType: !71, size: 32, offset: 288)
!71 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !72, size: 32)
!72 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !15, size: 32)
!73 = !DIDerivedType(tag: DW_TAG_member, name: "childCount", scope: !57, file: !16, line: 35, baseType: !20, size: 32, offset: 320)
!74 = !DIDerivedType(tag: DW_TAG_member, name: "childList", scope: !57, file: !16, line: 36, baseType: !75, size: 32, offset: 352)
!75 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !76, size: 32)
!76 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !57, size: 32)
!77 = !DIDerivedType(tag: DW_TAG_member, name: "update", scope: !57, file: !16, line: 37, baseType: !78, size: 32, offset: 384)
!78 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !79, size: 32)
!79 = !DISubroutineType(types: !80)
!80 = !{null, null}
!81 = !DIDerivedType(tag: DW_TAG_member, name: "draw", scope: !57, file: !16, line: 38, baseType: !78, size: 32, offset: 416)
!82 = !{!83, !84}
!83 = !DILocalVariable(name: "node", arg: 1, scope: !52, file: !11, line: 18, type: !55)
!84 = !DILocalVariable(name: "show", arg: 2, scope: !52, file: !11, line: 18, type: !39)
!85 = !DILocation(line: 0, scope: !52)
!86 = !DILocation(line: 19, column: 26, scope: !52)
!87 = !DILocation(line: 19, column: 32, scope: !52)
!88 = !DILocation(line: 19, column: 46, scope: !52)
!89 = !DILocation(line: 19, column: 38, scope: !52, atomGroup: 1, atomRank: 2)
!90 = !DILocation(line: 19, column: 17, scope: !52, atomGroup: 1, atomRank: 1)
!91 = !DILocation(line: 20, column: 1, scope: !52, atomGroup: 2, atomRank: 1)
!92 = distinct !DISubprogram(name: "HudNode_SetPos", scope: !11, file: !11, line: 23, type: !93, scopeLine: 23, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !95, keyInstructions: true)
!93 = !DISubroutineType(types: !94)
!94 = !{null, !55, !39, !39}
!95 = !{!96, !97, !98}
!96 = !DILocalVariable(name: "node", arg: 1, scope: !92, file: !11, line: 23, type: !55)
!97 = !DILocalVariable(name: "x", arg: 2, scope: !92, file: !11, line: 23, type: !39)
!98 = !DILocalVariable(name: "y", arg: 3, scope: !92, file: !11, line: 23, type: !39)
!99 = !DILocation(line: 0, scope: !92)
!100 = !DILocation(line: 24, column: 11, scope: !92)
!101 = !DILocation(line: 24, column: 13, scope: !92, atomGroup: 1, atomRank: 1)
!102 = !DILocation(line: 25, column: 11, scope: !92)
!103 = !DILocation(line: 25, column: 13, scope: !92, atomGroup: 2, atomRank: 1)
!104 = !DILocation(line: 26, column: 1, scope: !92, atomGroup: 3, atomRank: 1)
!105 = distinct !DISubprogram(name: "HudNode_SetOfs", scope: !11, file: !11, line: 29, type: !93, scopeLine: 29, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !106, keyInstructions: true)
!106 = !{!107, !108, !109}
!107 = !DILocalVariable(name: "node", arg: 1, scope: !105, file: !11, line: 29, type: !55)
!108 = !DILocalVariable(name: "x", arg: 2, scope: !105, file: !11, line: 29, type: !39)
!109 = !DILocalVariable(name: "y", arg: 3, scope: !105, file: !11, line: 29, type: !39)
!110 = !DILocation(line: 0, scope: !105)
!111 = !DILocation(line: 30, column: 11, scope: !105)
!112 = !DILocation(line: 30, column: 16, scope: !105, atomGroup: 1, atomRank: 1)
!113 = !DILocation(line: 31, column: 11, scope: !105)
!114 = !DILocation(line: 31, column: 16, scope: !105, atomGroup: 2, atomRank: 1)
!115 = !DILocation(line: 32, column: 1, scope: !105, atomGroup: 3, atomRank: 1)
!116 = distinct !DISubprogram(name: "HudNode_SetRot", scope: !11, file: !11, line: 35, type: !117, scopeLine: 35, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !119, keyInstructions: true)
!117 = !DISubroutineType(types: !118)
!118 = !{null, !55, !61}
!119 = !{!120, !121}
!120 = !DILocalVariable(name: "node", arg: 1, scope: !116, file: !11, line: 35, type: !55)
!121 = !DILocalVariable(name: "rot", arg: 2, scope: !116, file: !11, line: 35, type: !61)
!122 = !DILocation(line: 0, scope: !116)
!123 = !DILocation(line: 36, column: 11, scope: !116)
!124 = !DILocation(line: 36, column: 15, scope: !116, atomGroup: 1, atomRank: 1)
!125 = !DILocation(line: 37, column: 1, scope: !116, atomGroup: 2, atomRank: 1)
!126 = distinct !DISubprogram(name: "HudNode_SetUnk8", scope: !11, file: !11, line: 40, type: !127, scopeLine: 40, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !129, keyInstructions: true)
!127 = !DISubroutineType(types: !128)
!128 = !{null, !55, !61, !61}
!129 = !{!130, !131, !132}
!130 = !DILocalVariable(name: "node", arg: 1, scope: !126, file: !11, line: 40, type: !55)
!131 = !DILocalVariable(name: "a", arg: 2, scope: !126, file: !11, line: 40, type: !61)
!132 = !DILocalVariable(name: "b", arg: 3, scope: !126, file: !11, line: 40, type: !61)
!133 = !DILocation(line: 0, scope: !126)
!134 = !DILocation(line: 41, column: 11, scope: !126)
!135 = !DILocation(line: 41, column: 16, scope: !126, atomGroup: 1, atomRank: 1)
!136 = !DILocation(line: 42, column: 11, scope: !126)
!137 = !DILocation(line: 42, column: 16, scope: !126, atomGroup: 2, atomRank: 1)
!138 = !DILocation(line: 43, column: 1, scope: !126, atomGroup: 3, atomRank: 1)
