; ModuleID = '/src/src/battle/hud_e_e.c'
source_filename = "/src/src/battle/hud_e_e.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.StgRigidNode = type { i32, i32, float, i32, %struct.RigidBody, i32, [3 x i32] }
%struct.RigidBody = type { i32, i32, float, i32, %struct.Vec4, %struct.Vec4, %struct.Vec4, %struct.Vec4, %struct.Mtx44, %struct.Vec4, %struct.Vec4, %struct.Vec4, %struct.Vec4, %struct.Vec4, i32, i32, [2 x i32], %struct.Vec4, %struct.Mtx44, float, [140 x i8], %struct.RigidSphere, %struct.RigidSphere, i64, float, i32 }
%struct.Vec4 = type { float, float, float, float }
%struct.Mtx44 = type { [4 x [4 x float]] }
%struct.RigidSphere = type { %struct.Vec4, float, float, i64 }

@gStgRigid = external local_unnamed_addr global i32, align 4

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @StgRigidList_Count(ptr addrspace(271) noundef readonly captures(address_is_null) %0) local_unnamed_addr #0 !dbg !10 {
    #dbg_value(ptr addrspace(271) %0, !99, !DIExpression(), !103)
    #dbg_value(i32 0, !102, !DIExpression(), !103)
    #dbg_value(ptr addrspace(271) poison, !100, !DIExpression(), !103)
  %2 = icmp eq ptr addrspace(271) %0, null, !dbg !104
  br i1 %2, label %10, label %3, !dbg !105

3:                                                ; preds = %1, %3
  %4 = phi i32 [ %6, %3 ], [ 0, %1 ]
  %5 = phi ptr addrspace(271) [ %8, %3 ], [ %0, %1 ]
    #dbg_value(i32 %4, !102, !DIExpression(), !103)
  %6 = add nuw nsw i32 %4, 1, !dbg !106
    #dbg_value(i32 %6, !102, !DIExpression(), !103)
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 4, !dbg !108
    #dbg_value(ptr addrspace(271) %7, !100, !DIExpression(), !103)
  %8 = load ptr addrspace(271), ptr addrspace(271) %7, align 4, !dbg !109
    #dbg_value(ptr addrspace(271) poison, !100, !DIExpression(), !103)
  %9 = icmp eq ptr addrspace(271) %8, null, !dbg !110
  br i1 %9, label %10, label %3, !dbg !111, !llvm.loop !112

10:                                               ; preds = %3, %1
  %11 = phi i32 [ 0, %1 ], [ %6, %3 ], !dbg !103
  ret i32 %11, !dbg !114
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @StgRigid_AllocNode() local_unnamed_addr #1 !dbg !115 {
  %1 = load ptr addrspace(271), ptr @gStgRigid, align 4, !dbg !121
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 73728, !dbg !123
  %3 = load ptr addrspace(271), ptr addrspace(271) %2, align 8, !dbg !123
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !124
  br i1 %4, label %8, label %5, !dbg !125

5:                                                ; preds = %0
    #dbg_value(ptr addrspace(271) %3, !120, !DIExpression(), !126)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4, !dbg !127
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !129
  store ptr addrspace(271) %7, ptr addrspace(271) %2, align 8, !dbg !130
  br label %15, !dbg !131

8:                                                ; preds = %0
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 73736, !dbg !132
  %10 = load i32, ptr addrspace(271) %9, align 8, !dbg !132
  %11 = icmp slt i32 %10, 127, !dbg !134
  br i1 %11, label %12, label %19, !dbg !135

12:                                               ; preds = %8
  %13 = add nsw i32 %10, 1, !dbg !136
  store i32 %13, ptr addrspace(271) %9, align 8, !dbg !138
  %14 = getelementptr inbounds %struct.StgRigidNode, ptr addrspace(271) %1, i32 %10, !dbg !139
    #dbg_value(ptr addrspace(271) %14, !120, !DIExpression(), !126)
  br label %15

15:                                               ; preds = %12, %5
  %16 = phi ptr addrspace(271) [ %3, %5 ], [ %14, %12 ], !dbg !140
    #dbg_value(ptr addrspace(271) %16, !120, !DIExpression(), !126)
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 560, !dbg !141
  store i32 0, ptr addrspace(271) %17, align 8, !dbg !142
  %18 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !143
  br label %19, !dbg !144

19:                                               ; preds = %8, %15
  %20 = phi ptr [ %18, %15 ], [ null, %8 ], !dbg !126
  ret ptr %20, !dbg !145
}

attributes #0 = { nofree noimplicitfloat norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6, !7, !8}
!llvm.ident = !{!9}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/src/battle/hud_e_e.c", directory: "/src")
!2 = !{i32 7, !"Dwarf Version", i32 4}
!3 = !{i32 2, !"Debug Info Version", i32 3}
!4 = !{i32 1, !"wchar_size", i32 2}
!5 = !{i32 8, !"PIC Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{i32 1, !"MaxTLSAlign", i32 65536}
!8 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!9 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!10 = distinct !DISubprogram(name: "StgRigidList_Count", scope: !11, file: !11, line: 12, type: !12, scopeLine: 12, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !98, keyInstructions: true)
!11 = !DIFile(filename: "src/battle/hud_e_e.c", directory: "/src")
!12 = !DISubroutineType(types: !13)
!13 = !{!14, !17}
!14 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !15, line: 17, baseType: !16)
!15 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!16 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!17 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !18, size: 32)
!18 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgRigidNode", file: !19, line: 49, baseType: !20)
!19 = !DIFile(filename: "include/battle/stg_d.h", directory: "/src")
!20 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgRigidNode", file: !19, line: 41, size: 4608, elements: !21)
!21 = !{!22, !24, !25, !28, !29, !93, !94}
!22 = !DIDerivedType(tag: DW_TAG_member, name: "prev", scope: !20, file: !19, line: 42, baseType: !23, size: 32)
!23 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !20, size: 32)
!24 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !20, file: !19, line: 43, baseType: !23, size: 32, offset: 32)
!25 = !DIDerivedType(tag: DW_TAG_member, name: "damp", scope: !20, file: !19, line: 44, baseType: !26, size: 32, offset: 64)
!26 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !15, line: 21, baseType: !27)
!27 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!28 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !20, file: !19, line: 45, baseType: !14, size: 32, offset: 96)
!29 = !DIDerivedType(tag: DW_TAG_member, name: "body", scope: !20, file: !19, line: 46, baseType: !30, size: 4352, offset: 128)
!30 = !DIDerivedType(tag: DW_TAG_typedef, name: "RigidBody", file: !31, line: 85, baseType: !32)
!31 = !DIFile(filename: "include/sys/rigid.h", directory: "/src")
!32 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "RigidBody", file: !31, line: 58, size: 4352, elements: !33)
!33 = !{!34, !35, !36, !37, !38, !47, !48, !49, !50, !59, !60, !61, !62, !63, !64, !65, !66, !70, !71, !72, !73, !79, !89, !90, !91, !92}
!34 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !32, file: !31, line: 59, baseType: !14, size: 32)
!35 = !DIDerivedType(tag: DW_TAG_member, name: "prevFlags", scope: !32, file: !31, line: 60, baseType: !14, size: 32, offset: 32)
!36 = !DIDerivedType(tag: DW_TAG_member, name: "mass", scope: !32, file: !31, line: 61, baseType: !26, size: 32, offset: 64)
!37 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !32, file: !31, line: 62, baseType: !14, size: 32, offset: 96)
!38 = !DIDerivedType(tag: DW_TAG_member, name: "inertia", scope: !32, file: !31, line: 63, baseType: !39, size: 128, offset: 128)
!39 = !DIDerivedType(tag: DW_TAG_typedef, name: "Vec4", file: !40, line: 13, baseType: !41)
!40 = !DIFile(filename: "include/sys/math3d.h", directory: "/src")
!41 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Vec4", file: !40, line: 8, size: 128, elements: !42)
!42 = !{!43, !44, !45, !46}
!43 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !41, file: !40, line: 9, baseType: !27, size: 32)
!44 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !41, file: !40, line: 10, baseType: !27, size: 32, offset: 32)
!45 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !41, file: !40, line: 11, baseType: !27, size: 32, offset: 64)
!46 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !41, file: !40, line: 12, baseType: !27, size: 32, offset: 96)
!47 = !DIDerivedType(tag: DW_TAG_member, name: "localCenter", scope: !32, file: !31, line: 64, baseType: !39, size: 128, offset: 256)
!48 = !DIDerivedType(tag: DW_TAG_member, name: "center", scope: !32, file: !31, line: 65, baseType: !39, size: 128, offset: 384)
!49 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !32, file: !31, line: 66, baseType: !39, size: 128, offset: 512)
!50 = !DIDerivedType(tag: DW_TAG_member, name: "rot", scope: !32, file: !31, line: 67, baseType: !51, size: 512, offset: 640)
!51 = !DIDerivedType(tag: DW_TAG_typedef, name: "Mat3", file: !31, line: 47, baseType: !52)
!52 = !DIDerivedType(tag: DW_TAG_typedef, name: "Mtx44", file: !40, line: 27, baseType: !53)
!53 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Mtx44", file: !40, line: 25, size: 512, elements: !54)
!54 = !{!55}
!55 = !DIDerivedType(tag: DW_TAG_member, name: "m", scope: !53, file: !40, line: 26, baseType: !56, size: 512)
!56 = !DICompositeType(tag: DW_TAG_array_type, baseType: !27, size: 512, elements: !57)
!57 = !{!58, !58}
!58 = !DISubrange(count: 4)
!59 = !DIDerivedType(tag: DW_TAG_member, name: "vel", scope: !32, file: !31, line: 68, baseType: !39, size: 128, offset: 1152)
!60 = !DIDerivedType(tag: DW_TAG_member, name: "angVel", scope: !32, file: !31, line: 69, baseType: !39, size: 128, offset: 1280)
!61 = !DIDerivedType(tag: DW_TAG_member, name: "force", scope: !32, file: !31, line: 70, baseType: !39, size: 128, offset: 1408)
!62 = !DIDerivedType(tag: DW_TAG_member, name: "torque", scope: !32, file: !31, line: 71, baseType: !39, size: 128, offset: 1536)
!63 = !DIDerivedType(tag: DW_TAG_member, name: "angVelBody", scope: !32, file: !31, line: 72, baseType: !39, size: 128, offset: 1664)
!64 = !DIDerivedType(tag: DW_TAG_member, name: "unkE0", scope: !32, file: !31, line: 73, baseType: !14, size: 32, offset: 1792)
!65 = !DIDerivedType(tag: DW_TAG_member, name: "user", scope: !32, file: !31, line: 74, baseType: !14, size: 32, offset: 1824)
!66 = !DIDerivedType(tag: DW_TAG_member, name: "unkE8", scope: !32, file: !31, line: 75, baseType: !67, size: 64, offset: 1856)
!67 = !DICompositeType(tag: DW_TAG_array_type, baseType: !14, size: 64, elements: !68)
!68 = !{!69}
!69 = !DISubrange(count: 2)
!70 = !DIDerivedType(tag: DW_TAG_member, name: "prevPos", scope: !32, file: !31, line: 76, baseType: !39, size: 128, offset: 1920)
!71 = !DIDerivedType(tag: DW_TAG_member, name: "prevRot", scope: !32, file: !31, line: 77, baseType: !51, size: 512, offset: 2048)
!72 = !DIDerivedType(tag: DW_TAG_member, name: "moved", scope: !32, file: !31, line: 78, baseType: !26, size: 32, offset: 2560)
!73 = !DIDerivedType(tag: DW_TAG_member, name: "unk144", scope: !32, file: !31, line: 79, baseType: !74, size: 1120, offset: 2592)
!74 = !DICompositeType(tag: DW_TAG_array_type, baseType: !75, size: 1120, elements: !77)
!75 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !15, line: 14, baseType: !76)
!76 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!77 = !{!78}
!78 = !DISubrange(count: 140)
!79 = !DIDerivedType(tag: DW_TAG_member, name: "prevSphere", scope: !32, file: !31, line: 80, baseType: !80, size: 256, offset: 3712)
!80 = !DIDerivedType(tag: DW_TAG_typedef, name: "RigidSphere", file: !31, line: 56, baseType: !81)
!81 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "RigidSphere", file: !31, line: 51, size: 256, elements: !82)
!82 = !{!83, !84, !85, !86}
!83 = !DIDerivedType(tag: DW_TAG_member, name: "center", scope: !81, file: !31, line: 52, baseType: !39, size: 128)
!84 = !DIDerivedType(tag: DW_TAG_member, name: "radius", scope: !81, file: !31, line: 53, baseType: !26, size: 32, offset: 128)
!85 = !DIDerivedType(tag: DW_TAG_member, name: "radiusSq", scope: !81, file: !31, line: 54, baseType: !26, size: 32, offset: 160)
!86 = !DIDerivedType(tag: DW_TAG_member, name: "pad18", scope: !81, file: !31, line: 55, baseType: !87, size: 64, offset: 192)
!87 = !DIDerivedType(tag: DW_TAG_typedef, name: "s64", file: !15, line: 19, baseType: !88)
!88 = !DIBasicType(name: "long long", size: 64, encoding: DW_ATE_signed)
!89 = !DIDerivedType(tag: DW_TAG_member, name: "sphere", scope: !32, file: !31, line: 81, baseType: !80, size: 256, offset: 3968)
!90 = !DIDerivedType(tag: DW_TAG_member, name: "unk210", scope: !32, file: !31, line: 82, baseType: !87, size: 64, offset: 4224)
!91 = !DIDerivedType(tag: DW_TAG_member, name: "forceSum", scope: !32, file: !31, line: 83, baseType: !26, size: 32, offset: 4288)
!92 = !DIDerivedType(tag: DW_TAG_member, name: "unk21C", scope: !32, file: !31, line: 84, baseType: !14, size: 32, offset: 4320)
!93 = !DIDerivedType(tag: DW_TAG_member, name: "resting", scope: !20, file: !19, line: 47, baseType: !14, size: 32, offset: 4480)
!94 = !DIDerivedType(tag: DW_TAG_member, name: "unk234", scope: !20, file: !19, line: 48, baseType: !95, size: 96, offset: 4512)
!95 = !DICompositeType(tag: DW_TAG_array_type, baseType: !14, size: 96, elements: !96)
!96 = !{!97}
!97 = !DISubrange(count: 3)
!98 = !{!99, !100, !102}
!99 = !DILocalVariable(name: "head", arg: 1, scope: !10, file: !11, line: 12, type: !17)
!100 = !DILocalVariable(name: "link", scope: !10, file: !11, line: 13, type: !101)
!101 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !17, size: 32)
!102 = !DILocalVariable(name: "n", scope: !10, file: !11, line: 14, type: !14)
!103 = !DILocation(line: 0, scope: !10)
!104 = !DILocation(line: 16, column: 18, scope: !10, atomGroup: 11, atomRank: 1)
!105 = !DILocation(line: 16, column: 5, scope: !10, atomGroup: 12, atomRank: 1)
!106 = !DILocation(line: 17, column: 10, scope: !107, atomGroup: 5, atomRank: 2)
!107 = distinct !DILexicalBlock(scope: !10, file: !11, line: 16, column: 24)
!108 = !DILocation(line: 18, column: 26, scope: !107, atomGroup: 6, atomRank: 2)
!109 = !DILocation(line: 16, column: 5, scope: !10)
!110 = !DILocation(line: 16, column: 18, scope: !10, atomGroup: 3, atomRank: 1)
!111 = !DILocation(line: 16, column: 5, scope: !10, atomGroup: 4, atomRank: 1)
!112 = distinct !{!112, !109, !113}
!113 = !DILocation(line: 19, column: 5, scope: !10)
!114 = !DILocation(line: 20, column: 5, scope: !10, atomGroup: 8, atomRank: 1)
!115 = distinct !DISubprogram(name: "StgRigid_AllocNode", scope: !11, file: !11, line: 25, type: !116, scopeLine: 25, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !119, keyInstructions: true)
!116 = !DISubroutineType(types: !117)
!117 = !{!118}
!118 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !18, size: 64)
!119 = !{!120}
!120 = !DILocalVariable(name: "n", scope: !115, file: !11, line: 26, type: !17)
!121 = !DILocation(line: 28, column: 9, scope: !122)
!122 = distinct !DILexicalBlock(scope: !115, file: !11, line: 28, column: 9)
!123 = !DILocation(line: 28, column: 20, scope: !122)
!124 = !DILocation(line: 28, column: 25, scope: !122, atomGroup: 1, atomRank: 2)
!125 = !DILocation(line: 28, column: 25, scope: !122, atomGroup: 1, atomRank: 1)
!126 = !DILocation(line: 0, scope: !115)
!127 = !DILocation(line: 30, column: 30, scope: !128)
!128 = distinct !DILexicalBlock(scope: !122, file: !11, line: 28, column: 31)
!129 = !DILocation(line: 30, column: 30, scope: !128, atomGroup: 3, atomRank: 2)
!130 = !DILocation(line: 30, column: 25, scope: !128, atomGroup: 3, atomRank: 1)
!131 = !DILocation(line: 31, column: 5, scope: !128)
!132 = !DILocation(line: 31, column: 27, scope: !133)
!133 = distinct !DILexicalBlock(scope: !122, file: !11, line: 31, column: 16)
!134 = !DILocation(line: 31, column: 32, scope: !133, atomGroup: 4, atomRank: 2)
!135 = !DILocation(line: 31, column: 32, scope: !133, atomGroup: 4, atomRank: 1)
!136 = !DILocation(line: 32, column: 46, scope: !137, atomGroup: 6, atomRank: 2)
!137 = distinct !DILexicalBlock(scope: !133, file: !11, line: 31, column: 43)
!138 = !DILocation(line: 32, column: 46, scope: !137, atomGroup: 6, atomRank: 1)
!139 = !DILocation(line: 32, column: 14, scope: !137, atomGroup: 5, atomRank: 2)
!140 = !DILocation(line: 0, scope: !122)
!141 = !DILocation(line: 36, column: 8, scope: !115)
!142 = !DILocation(line: 36, column: 16, scope: !115, atomGroup: 8, atomRank: 1)
!143 = !DILocation(line: 37, column: 12, scope: !115, atomGroup: 9, atomRank: 2)
!144 = !DILocation(line: 37, column: 5, scope: !115, atomGroup: 9, atomRank: 1)
!145 = !DILocation(line: 38, column: 1, scope: !115, atomGroup: 10, atomRank: 1)
