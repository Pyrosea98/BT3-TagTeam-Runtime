; ModuleID = '/src/src/menu/menu_za_e.c'
source_filename = "/src/src/menu/menu_za_e.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

@gDcSave = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@gProgress = external local_unnamed_addr global i32, align 4

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @DcSave_OnDone() #0 !dbg !65 {
  %1 = load ptr addrspace(271), ptr @gDcSave, align 4, !dbg !68
  %2 = load i32, ptr addrspace(271) %1, align 4, !dbg !69
  %3 = or i32 %2, 1, !dbg !70
  store i32 %3, ptr addrspace(271) %1, align 4, !dbg !71
  ret void, !dbg !72
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @DcSave_Init(ptr noundef %0) local_unnamed_addr #1 !dbg !73 {
    #dbg_value(ptr %0, !78, !DIExpression(), !79)
  %2 = tail call ptr @Heap_Alloc(i32 noundef 8, i32 noundef 32, i32 noundef 0, i32 noundef 2) #4, !dbg !80
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !81
  store ptr addrspace(271) %3, ptr @gDcSave, align 4, !dbg !82
  %4 = tail call ptr @memset(ptr noundef %2, i32 noundef 0, i32 noundef 8) #4, !dbg !83
  tail call void @Dialog_Init(ptr noundef %0, ptr noundef null, i32 noundef 0) #4, !dbg !84
  tail call void @McFlow_Init(i32 noundef 1) #4, !dbg !85
  tail call void @McFlow_SetDoneCb(i32 noundef 0, ptr noundef nonnull @DcSave_OnDone, ptr noundef null) #4, !dbg !86
  tail call void @McFlow_SetDoneCb(i32 noundef 1, ptr noundef nonnull @DcSave_OnDone, ptr noundef null) #4, !dbg !87
  ret void, !dbg !88
}

; Function Attrs: noimplicitfloat
declare !dbg !89 dso_local ptr @Heap_Alloc(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !95 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !98 dso_local void @Dialog_Init(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !101 dso_local void @McFlow_Init(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !104 dso_local void @McFlow_SetDoneCb(i32 noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @DcSave_Term() local_unnamed_addr #1 !dbg !107 {
  %1 = load ptr addrspace(271), ptr @gDcSave, align 4, !dbg !108
  %2 = load i32, ptr addrspace(271) %1, align 4, !dbg !110
  %3 = and i32 %2, 4, !dbg !111
  %4 = icmp eq i32 %3, 0, !dbg !112
  br i1 %4, label %10, label %5, !dbg !113

5:                                                ; preds = %0
  %6 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !114
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 20, !dbg !116
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !117
  %9 = xor i32 %8, 1, !dbg !118
  store i32 %9, ptr addrspace(271) %7, align 4, !dbg !119
  br label %10, !dbg !120

10:                                               ; preds = %5, %0
  tail call void @Dialog_Term() #4, !dbg !121
  tail call void @McFlow_Term() #4, !dbg !122
  %11 = load ptr addrspace(271), ptr @gDcSave, align 4, !dbg !123
  %12 = icmp eq ptr addrspace(271) %11, null, !dbg !125
  br i1 %12, label %15, label %13, !dbg !126

13:                                               ; preds = %10
  %14 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !127
  tail call void @Heap_Free(ptr noundef %14) #4, !dbg !129
  store ptr addrspace(271) null, ptr @gDcSave, align 4, !dbg !130
  br label %15, !dbg !131

15:                                               ; preds = %13, %10
  ret void, !dbg !132
}

; Function Attrs: noimplicitfloat
declare !dbg !133 dso_local void @Dialog_Term() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !134 dso_local void @McFlow_Term() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !135 dso_local void @Heap_Free(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @DcSave_Start() local_unnamed_addr #1 !dbg !136 {
  tail call void @McFlow_Start(i32 noundef 0) #4, !dbg !137
  %1 = load ptr addrspace(271), ptr @gDcSave, align 4, !dbg !138
  %2 = load i32, ptr addrspace(271) %1, align 4, !dbg !139
  %3 = xor i32 %2, 4, !dbg !140
  store i32 %3, ptr addrspace(271) %1, align 4, !dbg !141
  ret void, !dbg !142
}

; Function Attrs: noimplicitfloat
declare !dbg !143 dso_local void @McFlow_Start(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @DcSave_Update() local_unnamed_addr #1 !dbg !144 {
  %1 = load ptr addrspace(271), ptr @gDcSave, align 4, !dbg !145
  %2 = load i32, ptr addrspace(271) %1, align 4, !dbg !147
  %3 = and i32 %2, 4, !dbg !148
  %4 = icmp eq i32 %3, 0, !dbg !149
  br i1 %4, label %9, label %5, !dbg !150

5:                                                ; preds = %0
  %6 = tail call i32 @McFlow_Update() #4, !dbg !151
  %7 = load ptr addrspace(271), ptr @gDcSave, align 4, !dbg !153
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 4, !dbg !154
  store i32 %6, ptr addrspace(271) %8, align 4, !dbg !155
  br label %9, !dbg !156

9:                                                ; preds = %5, %0
  ret void, !dbg !157
}

; Function Attrs: noimplicitfloat
declare !dbg !158 dso_local i32 @McFlow_Update() local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @DcSave_GetState() local_unnamed_addr #3 !dbg !161 {
  %1 = load ptr addrspace(271), ptr @gDcSave, align 4, !dbg !162
  %2 = load i32, ptr addrspace(271) %1, align 4, !dbg !164
  %3 = and i32 %2, 4, !dbg !165
  %4 = icmp eq i32 %3, 0, !dbg !166
  br i1 %4, label %8, label %5, !dbg !167

5:                                                ; preds = %0
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 4, !dbg !168
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !170
  br label %8, !dbg !171

8:                                                ; preds = %0, %5
  %9 = phi i32 [ %7, %5 ], [ 0, %0 ], !dbg !172
  ret i32 %9, !dbg !173
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @DcSave_IsDone() local_unnamed_addr #3 !dbg !174 {
  %1 = load ptr addrspace(271), ptr @gDcSave, align 4, !dbg !175
  %2 = load i32, ptr addrspace(271) %1, align 4, !dbg !177
  %3 = and i32 %2, 4, !dbg !178
  %4 = icmp eq i32 %3, 0, !dbg !179
  %5 = and i32 %2, 1, !dbg !180
  %6 = select i1 %4, i32 1, i32 %5, !dbg !180
  ret i32 %6, !dbg !181
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 5) i32 @DcSave_IsStarted() local_unnamed_addr #3 !dbg !182 {
  %1 = load ptr addrspace(271), ptr @gDcSave, align 4, !dbg !183
  %2 = load i32, ptr addrspace(271) %1, align 4, !dbg !184
  %3 = and i32 %2, 4, !dbg !185
  ret i32 %3, !dbg !186
}

attributes #0 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { nobuiltin noimplicitfloat nounwind "no-builtins" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!57, !58, !59, !60, !61, !62, !63}
!llvm.ident = !{!64}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "gDcSave", scope: !2, file: !50, line: 5, type: !51, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C89, file: !3, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !49, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/src/src/menu/menu_za_e.c", directory: "/src")
!4 = !{!5}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !6, size: 32)
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "ZaProgress", file: !7, line: 176, baseType: !8)
!7 = !DIFile(filename: "include/menu/menu_za.h", directory: "/src")
!8 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ZaProgress", file: !7, line: 162, size: 16000, elements: !9)
!9 = !{!10, !14, !15, !20, !21, !22, !28, !29, !33, !34, !35, !36, !37}
!10 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !8, file: !7, line: 163, baseType: !11, size: 32)
!11 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !12, line: 17, baseType: !13)
!12 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!13 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!14 = !DIDerivedType(tag: DW_TAG_member, name: "baseFile", scope: !8, file: !7, line: 164, baseType: !11, size: 32, offset: 32)
!15 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !8, file: !7, line: 165, baseType: !16, size: 96, offset: 64)
!16 = !DICompositeType(tag: DW_TAG_array_type, baseType: !17, size: 96, elements: !18)
!17 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!18 = !{!19}
!19 = !DISubrange(count: 3)
!20 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !8, file: !7, line: 166, baseType: !11, size: 32, offset: 160)
!21 = !DIDerivedType(tag: DW_TAG_member, name: "mode", scope: !8, file: !7, line: 167, baseType: !11, size: 32, offset: 192)
!22 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C", scope: !8, file: !7, line: 168, baseType: !23, size: 12352, offset: 224)
!23 = !DICompositeType(tag: DW_TAG_array_type, baseType: !24, size: 12352, elements: !26)
!24 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !12, line: 14, baseType: !25)
!25 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!26 = !{!27}
!27 = !DISubrange(count: 1544)
!28 = !DIDerivedType(tag: DW_TAG_member, name: "battleType", scope: !8, file: !7, line: 169, baseType: !11, size: 32, offset: 12576)
!29 = !DIDerivedType(tag: DW_TAG_member, name: "unk628", scope: !8, file: !7, line: 170, baseType: !30, size: 800, offset: 12608)
!30 = !DICompositeType(tag: DW_TAG_array_type, baseType: !24, size: 800, elements: !31)
!31 = !{!32}
!32 = !DISubrange(count: 100)
!33 = !DIDerivedType(tag: DW_TAG_member, name: "replayFlags", scope: !8, file: !7, line: 171, baseType: !11, size: 32, offset: 13408)
!34 = !DIDerivedType(tag: DW_TAG_member, name: "dcVisits", scope: !8, file: !7, line: 172, baseType: !11, size: 32, offset: 13440)
!35 = !DIDerivedType(tag: DW_TAG_member, name: "dcCursor", scope: !8, file: !7, line: 173, baseType: !11, size: 32, offset: 13472)
!36 = !DIDerivedType(tag: DW_TAG_member, name: "replayCursor", scope: !8, file: !7, line: 174, baseType: !11, size: 32, offset: 13504)
!37 = !DIDerivedType(tag: DW_TAG_member, name: "replay", scope: !8, file: !7, line: 175, baseType: !38, size: 2464, offset: 13536)
!38 = !DICompositeType(tag: DW_TAG_array_type, baseType: !39, size: 2464, elements: !47)
!39 = !DIDerivedType(tag: DW_TAG_typedef, name: "ReplaySlot", file: !7, line: 159, baseType: !40)
!40 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ReplaySlot", file: !7, line: 156, size: 352, elements: !41)
!41 = !{!42, !43}
!42 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !40, file: !7, line: 157, baseType: !11, size: 32)
!43 = !DIDerivedType(tag: DW_TAG_member, name: "chara", scope: !40, file: !7, line: 158, baseType: !44, size: 320, offset: 32)
!44 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 320, elements: !45)
!45 = !{!46}
!46 = !DISubrange(count: 10)
!47 = !{!48}
!48 = !DISubrange(count: 7)
!49 = !{!0}
!50 = !DIFile(filename: "src/menu/menu_za_e.c", directory: "/src")
!51 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !52, size: 32)
!52 = !DIDerivedType(tag: DW_TAG_typedef, name: "DcSave", file: !7, line: 229, baseType: !53)
!53 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "DcSave", file: !7, line: 226, size: 64, elements: !54)
!54 = !{!55, !56}
!55 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !53, file: !7, line: 227, baseType: !11, size: 32)
!56 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !53, file: !7, line: 228, baseType: !11, size: 32, offset: 32)
!57 = !{i32 7, !"Dwarf Version", i32 4}
!58 = !{i32 2, !"Debug Info Version", i32 3}
!59 = !{i32 1, !"wchar_size", i32 2}
!60 = !{i32 8, !"PIC Level", i32 2}
!61 = !{i32 7, !"uwtable", i32 2}
!62 = !{i32 1, !"MaxTLSAlign", i32 65536}
!63 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!64 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!65 = distinct !DISubprogram(name: "DcSave_OnDone", scope: !50, file: !50, line: 14, type: !66, scopeLine: 14, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!66 = !DISubroutineType(types: !67)
!67 = !{null}
!68 = !DILocation(line: 15, column: 5, scope: !65)
!69 = !DILocation(line: 15, column: 20, scope: !65)
!70 = !DILocation(line: 15, column: 20, scope: !65, atomGroup: 1, atomRank: 2)
!71 = !DILocation(line: 15, column: 20, scope: !65, atomGroup: 1, atomRank: 1)
!72 = !DILocation(line: 16, column: 1, scope: !65, atomGroup: 2, atomRank: 1)
!73 = distinct !DISubprogram(name: "DcSave_Init", scope: !50, file: !50, line: 19, type: !74, scopeLine: 19, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !77, keyInstructions: true)
!74 = !DISubroutineType(types: !75)
!75 = !{null, !76}
!76 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!77 = !{!78}
!78 = !DILocalVariable(name: "pack", arg: 1, scope: !73, file: !50, line: 19, type: !76)
!79 = !DILocation(line: 0, scope: !73)
!80 = !DILocation(line: 20, column: 15, scope: !73, atomGroup: 1, atomRank: 3)
!81 = !DILocation(line: 20, column: 15, scope: !73, atomGroup: 1, atomRank: 2)
!82 = !DILocation(line: 20, column: 13, scope: !73, atomGroup: 1, atomRank: 1)
!83 = !DILocation(line: 21, column: 5, scope: !73)
!84 = !DILocation(line: 22, column: 5, scope: !73)
!85 = !DILocation(line: 23, column: 5, scope: !73)
!86 = !DILocation(line: 24, column: 5, scope: !73)
!87 = !DILocation(line: 25, column: 5, scope: !73)
!88 = !DILocation(line: 26, column: 1, scope: !73, atomGroup: 2, atomRank: 1)
!89 = !DISubprogram(name: "Heap_Alloc", scope: !90, file: !90, line: 90, type: !91, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!90 = !DIFile(filename: "include/menu/menu_a.h", directory: "/src")
!91 = !DISubroutineType(types: !92)
!92 = !{!76, !11, !93, !11, !11}
!93 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !12, line: 18, baseType: !94)
!94 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!95 = !DISubprogram(name: "memset", scope: !90, file: !90, line: 88, type: !96, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!96 = !DISubroutineType(types: !97)
!97 = !{!76, !76, !11, !93}
!98 = !DISubprogram(name: "Dialog_Init", scope: !90, file: !90, line: 148, type: !99, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!99 = !DISubroutineType(types: !100)
!100 = !{null, !76, !76, !11}
!101 = !DISubprogram(name: "McFlow_Init", scope: !90, file: !90, line: 150, type: !102, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!102 = !DISubroutineType(types: !103)
!103 = !{null, !11}
!104 = !DISubprogram(name: "McFlow_SetDoneCb", scope: !90, file: !90, line: 154, type: !105, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!105 = !DISubroutineType(types: !106)
!106 = !{null, !11, !76, !76}
!107 = distinct !DISubprogram(name: "DcSave_Term", scope: !50, file: !50, line: 29, type: !66, scopeLine: 29, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!108 = !DILocation(line: 30, column: 9, scope: !109)
!109 = distinct !DILexicalBlock(scope: !107, file: !50, line: 30, column: 9)
!110 = !DILocation(line: 30, column: 18, scope: !109)
!111 = !DILocation(line: 30, column: 24, scope: !109)
!112 = !DILocation(line: 30, column: 24, scope: !109, atomGroup: 1, atomRank: 2)
!113 = !DILocation(line: 30, column: 24, scope: !109, atomGroup: 1, atomRank: 1)
!114 = !DILocation(line: 31, column: 40, scope: !115)
!115 = distinct !DILexicalBlock(scope: !109, file: !50, line: 30, column: 29)
!116 = !DILocation(line: 31, column: 52, scope: !115)
!117 = !DILocation(line: 31, column: 58, scope: !115)
!118 = !DILocation(line: 31, column: 58, scope: !115, atomGroup: 2, atomRank: 2)
!119 = !DILocation(line: 31, column: 58, scope: !115, atomGroup: 2, atomRank: 1)
!120 = !DILocation(line: 32, column: 5, scope: !115)
!121 = !DILocation(line: 33, column: 5, scope: !107)
!122 = !DILocation(line: 34, column: 5, scope: !107)
!123 = !DILocation(line: 35, column: 9, scope: !124)
!124 = distinct !DILexicalBlock(scope: !107, file: !50, line: 35, column: 9)
!125 = !DILocation(line: 35, column: 17, scope: !124, atomGroup: 3, atomRank: 2)
!126 = !DILocation(line: 35, column: 17, scope: !124, atomGroup: 3, atomRank: 1)
!127 = !DILocation(line: 36, column: 19, scope: !128)
!128 = distinct !DILexicalBlock(scope: !124, file: !50, line: 35, column: 23)
!129 = !DILocation(line: 36, column: 9, scope: !128)
!130 = !DILocation(line: 37, column: 17, scope: !128, atomGroup: 4, atomRank: 1)
!131 = !DILocation(line: 38, column: 5, scope: !128)
!132 = !DILocation(line: 39, column: 1, scope: !107, atomGroup: 5, atomRank: 1)
!133 = !DISubprogram(name: "Dialog_Term", scope: !90, file: !90, line: 149, type: !66, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!134 = !DISubprogram(name: "McFlow_Term", scope: !90, file: !90, line: 151, type: !66, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!135 = !DISubprogram(name: "Heap_Free", scope: !90, file: !90, line: 91, type: !74, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!136 = distinct !DISubprogram(name: "DcSave_Start", scope: !50, file: !50, line: 42, type: !66, scopeLine: 42, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!137 = !DILocation(line: 43, column: 5, scope: !136)
!138 = !DILocation(line: 44, column: 5, scope: !136)
!139 = !DILocation(line: 44, column: 20, scope: !136)
!140 = !DILocation(line: 44, column: 20, scope: !136, atomGroup: 1, atomRank: 2)
!141 = !DILocation(line: 44, column: 20, scope: !136, atomGroup: 1, atomRank: 1)
!142 = !DILocation(line: 45, column: 1, scope: !136, atomGroup: 2, atomRank: 1)
!143 = !DISubprogram(name: "McFlow_Start", scope: !90, file: !90, line: 152, type: !102, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!144 = distinct !DISubprogram(name: "DcSave_Update", scope: !50, file: !50, line: 48, type: !66, scopeLine: 48, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!145 = !DILocation(line: 49, column: 9, scope: !146)
!146 = distinct !DILexicalBlock(scope: !144, file: !50, line: 49, column: 9)
!147 = !DILocation(line: 49, column: 18, scope: !146)
!148 = !DILocation(line: 49, column: 24, scope: !146)
!149 = !DILocation(line: 49, column: 24, scope: !146, atomGroup: 1, atomRank: 2)
!150 = !DILocation(line: 49, column: 24, scope: !146, atomGroup: 1, atomRank: 1)
!151 = !DILocation(line: 50, column: 26, scope: !152, atomGroup: 2, atomRank: 2)
!152 = distinct !DILexicalBlock(scope: !146, file: !50, line: 49, column: 29)
!153 = !DILocation(line: 50, column: 9, scope: !152)
!154 = !DILocation(line: 50, column: 18, scope: !152)
!155 = !DILocation(line: 50, column: 24, scope: !152, atomGroup: 2, atomRank: 1)
!156 = !DILocation(line: 51, column: 5, scope: !152)
!157 = !DILocation(line: 52, column: 1, scope: !144, atomGroup: 3, atomRank: 1)
!158 = !DISubprogram(name: "McFlow_Update", scope: !90, file: !90, line: 153, type: !159, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!159 = !DISubroutineType(types: !160)
!160 = !{!11}
!161 = distinct !DISubprogram(name: "DcSave_GetState", scope: !50, file: !50, line: 55, type: !159, scopeLine: 55, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!162 = !DILocation(line: 56, column: 9, scope: !163)
!163 = distinct !DILexicalBlock(scope: !161, file: !50, line: 56, column: 9)
!164 = !DILocation(line: 56, column: 18, scope: !163)
!165 = !DILocation(line: 56, column: 24, scope: !163)
!166 = !DILocation(line: 56, column: 24, scope: !163, atomGroup: 1, atomRank: 2)
!167 = !DILocation(line: 56, column: 24, scope: !163, atomGroup: 1, atomRank: 1)
!168 = !DILocation(line: 57, column: 25, scope: !169)
!169 = distinct !DILexicalBlock(scope: !163, file: !50, line: 56, column: 29)
!170 = !DILocation(line: 57, column: 25, scope: !169, atomGroup: 2, atomRank: 2)
!171 = !DILocation(line: 57, column: 9, scope: !169, atomGroup: 2, atomRank: 1)
!172 = !DILocation(line: 0, scope: !161)
!173 = !DILocation(line: 60, column: 1, scope: !161, atomGroup: 4, atomRank: 1)
!174 = distinct !DISubprogram(name: "DcSave_IsDone", scope: !50, file: !50, line: 63, type: !159, scopeLine: 63, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!175 = !DILocation(line: 64, column: 11, scope: !176)
!176 = distinct !DILexicalBlock(scope: !174, file: !50, line: 64, column: 9)
!177 = !DILocation(line: 64, column: 20, scope: !176)
!178 = !DILocation(line: 64, column: 26, scope: !176)
!179 = !DILocation(line: 64, column: 26, scope: !176, atomGroup: 1, atomRank: 2)
!180 = !DILocation(line: 64, column: 9, scope: !176, atomGroup: 1, atomRank: 1)
!181 = !DILocation(line: 68, column: 1, scope: !174, atomGroup: 4, atomRank: 1)
!182 = distinct !DISubprogram(name: "DcSave_IsStarted", scope: !50, file: !50, line: 71, type: !159, scopeLine: 71, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!183 = !DILocation(line: 72, column: 12, scope: !182)
!184 = !DILocation(line: 72, column: 21, scope: !182)
!185 = !DILocation(line: 72, column: 27, scope: !182, atomGroup: 1, atomRank: 2)
!186 = !DILocation(line: 72, column: 5, scope: !182, atomGroup: 1, atomRank: 1)
