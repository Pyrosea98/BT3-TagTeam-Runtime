; ModuleID = '/src/port/src/gs_marker.c'
source_filename = "/src/port/src/gs_marker.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

@.str = private unnamed_addr constant [25 x i8] c"BT3_BLOOD_SURFACE_REVIEW\00", align 1, !dbg !0
@Port_GsBloodPart.previous = internal unnamed_addr global i32 0, align 4, !dbg !7
@__const.Port_GsBloodPart.pkt = private unnamed_addr constant [12 x i32] [i32 268435458, i32 0, i32 268435456, i32 1342177282, i32 32769, i32 268435456, i32 14, i32 0, i32 0, i32 1112297284, i32 126, i32 0], align 16
@.str.1 = private unnamed_addr constant [2 x i8] c"1\00", align 1, !dbg !20
@sForce = internal unnamed_addr global i32 0, align 4, !dbg !25

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_GsBloodPart(i32 noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !9 {
  %4 = alloca [12 x i32], align 16, !DIAssignID !47
    #dbg_assign(i1 poison, !35, !DIExpression(), !47, ptr %4, !DIExpression(), !48)
    #dbg_value(i32 %0, !28, !DIExpression(), !48)
    #dbg_value(i32 %1, !29, !DIExpression(), !48)
    #dbg_value(i32 %2, !30, !DIExpression(), !48)
  %5 = tail call ptr @getenv(ptr noundef nonnull @.str) #5, !dbg !49
    #dbg_value(ptr %5, !31, !DIExpression(), !48)
    #dbg_value(i32 0, !34, !DIExpression(), !48)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #6, !dbg !50
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(48) %4, ptr noundef nonnull align 16 dereferenceable(48) @__const.Port_GsBloodPart.pkt, i64 48, i1 false), !dbg !51, !DIAssignID !52
    #dbg_assign(i1 poison, !35, !DIExpression(), !52, ptr %4, !DIExpression(), !48)
  %6 = icmp eq ptr %5, null, !dbg !53
  br i1 %6, label %10, label %7, !dbg !55

7:                                                ; preds = %3
  %8 = tail call i32 @strcmp(ptr noundef nonnull %5, ptr noundef nonnull @.str.1) #5, !dbg !56
  %9 = icmp eq i32 %8, 0, !dbg !57
  br i1 %9, label %10, label %24, !dbg !58

10:                                               ; preds = %7, %3
  %11 = icmp eq i32 %0, 0, !dbg !59
  %12 = icmp ult i32 %1, 16, !dbg !61
  %13 = and i1 %11, %12, !dbg !61
  %14 = icmp ult i32 %2, 256, !dbg !61
  %15 = and i1 %13, %14, !dbg !61
  %16 = shl nuw nsw i32 %2, 8, !dbg !61
  %17 = add nuw i32 %16, %1, !dbg !61
  %18 = add nuw i32 %17, 257, !dbg !61
  %19 = select i1 %15, i32 %18, i32 0, !dbg !61
    #dbg_value(i32 %19, !34, !DIExpression(), !48)
  %20 = load i32, ptr @Port_GsBloodPart.previous, align 4, !dbg !62
  %21 = icmp eq i32 %19, %20, !dbg !64
  br i1 %21, label %24, label %22, !dbg !65

22:                                               ; preds = %10
  store i32 %19, ptr @Port_GsBloodPart.previous, align 4, !dbg !66
  %23 = getelementptr inbounds nuw i8, ptr %4, i64 32, !dbg !67
  store i32 %19, ptr %23, align 16, !dbg !68, !DIAssignID !69
    #dbg_assign(i32 %19, !35, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !69, ptr %23, !DIExpression(), !48)
  call void @Dma_AddData(ptr noundef nonnull %4, i32 noundef 48) #5, !dbg !70
  br label %24, !dbg !71

24:                                               ; preds = %10, %7, %22
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #6, !dbg !71
  ret void, !dbg !72
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !73 dso_local ptr @getenv(ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #3

; Function Attrs: noimplicitfloat
declare !dbg !78 dso_local i32 @strcmp(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !82 dso_local void @Dma_AddData(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Port_GsMarkerForce(i32 noundef %0) local_unnamed_addr #4 !dbg !86 {
    #dbg_value(i32 %0, !90, !DIExpression(), !91)
  store i32 %0, ptr @sForce, align 4, !dbg !92
  ret void, !dbg !93
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_GsMarker(i32 noundef %0) local_unnamed_addr #0 !dbg !94 {
  %2 = alloca [12 x i32], align 16, !DIAssignID !99
    #dbg_assign(i1 poison, !97, !DIExpression(), !99, ptr %2, !DIExpression(), !100)
    #dbg_value(i32 %0, !96, !DIExpression(), !101)
  %3 = load i32, ptr @sForce, align 4, !dbg !102
  %4 = icmp eq i32 %3, 0, !dbg !104
  br i1 %4, label %7, label %5, !dbg !105

5:                                                ; preds = %1
  switch i32 %0, label %7 [
    i32 22, label %6
    i32 21, label %6
    i32 17, label %6
    i32 16, label %6
  ], !dbg !106

6:                                                ; preds = %5, %5, %5, %5
    #dbg_value(i32 %3, !96, !DIExpression(), !101)
  br label %7, !dbg !107

7:                                                ; preds = %5, %6, %1
  %8 = phi i32 [ %3, %6 ], [ %0, %5 ], [ %0, %1 ]
    #dbg_value(i32 %8, !96, !DIExpression(), !101)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #6, !dbg !109
  store i32 268435458, ptr %2, align 16, !dbg !110, !DIAssignID !111
    #dbg_assign(i32 268435458, !97, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !111, ptr %2, !DIExpression(), !100)
  %9 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !112
  store i32 0, ptr %9, align 4, !dbg !110, !DIAssignID !113
    #dbg_assign(i32 0, !97, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !113, ptr %9, !DIExpression(), !100)
  %10 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !112
  store i32 268435456, ptr %10, align 8, !dbg !110, !DIAssignID !114
    #dbg_assign(i32 268435456, !97, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !114, ptr %10, !DIExpression(), !100)
  %11 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !112
  store i32 1342177282, ptr %11, align 4, !dbg !110, !DIAssignID !115
    #dbg_assign(i32 1342177282, !97, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !115, ptr %11, !DIExpression(), !100)
  %12 = getelementptr inbounds nuw i8, ptr %2, i64 16, !dbg !112
  store i32 32769, ptr %12, align 16, !dbg !110, !DIAssignID !116
    #dbg_assign(i32 32769, !97, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !116, ptr %12, !DIExpression(), !100)
  %13 = getelementptr inbounds nuw i8, ptr %2, i64 20, !dbg !112
  store i32 268435456, ptr %13, align 4, !dbg !110, !DIAssignID !117
    #dbg_assign(i32 268435456, !97, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !117, ptr %13, !DIExpression(), !100)
  %14 = getelementptr inbounds nuw i8, ptr %2, i64 24, !dbg !112
  store i32 14, ptr %14, align 8, !dbg !110, !DIAssignID !118
    #dbg_assign(i32 14, !97, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !118, ptr %14, !DIExpression(), !100)
  %15 = getelementptr inbounds nuw i8, ptr %2, i64 28, !dbg !112
  store i32 0, ptr %15, align 4, !dbg !110, !DIAssignID !119
    #dbg_assign(i32 0, !97, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !119, ptr %15, !DIExpression(), !100)
  %16 = getelementptr inbounds nuw i8, ptr %2, i64 32, !dbg !112
  store i32 %8, ptr %16, align 16, !dbg !110, !DIAssignID !120
    #dbg_assign(i32 %8, !97, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !120, ptr %16, !DIExpression(), !100)
  %17 = getelementptr inbounds nuw i8, ptr %2, i64 36, !dbg !112
  store i32 0, ptr %17, align 4, !dbg !110, !DIAssignID !121
    #dbg_assign(i32 0, !97, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !121, ptr %17, !DIExpression(), !100)
  %18 = getelementptr inbounds nuw i8, ptr %2, i64 40, !dbg !112
  store i32 127, ptr %18, align 8, !dbg !110, !DIAssignID !122
    #dbg_assign(i32 127, !97, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !122, ptr %18, !DIExpression(), !100)
  %19 = getelementptr inbounds nuw i8, ptr %2, i64 44, !dbg !112
  store i32 0, ptr %19, align 4, !dbg !110, !DIAssignID !123
    #dbg_assign(i32 0, !97, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !123, ptr %19, !DIExpression(), !100)
  call void @Dma_AddData(ptr noundef nonnull %2, i32 noundef 48) #5, !dbg !124
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #6, !dbg !125
  ret void, !dbg !126
}

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #4 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #6 = { nounwind }

!llvm.dbg.cu = !{!13}
!llvm.module.flags = !{!39, !40, !41, !42, !43, !44, !45}
!llvm.ident = !{!46}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(scope: null, file: !2, line: 16, type: !3, isLocal: true, isDefinition: true)
!2 = !DIFile(filename: "port/src/gs_marker.c", directory: "/src")
!3 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 200, elements: !5)
!4 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!5 = !{!6}
!6 = !DISubrange(count: 25)
!7 = !DIGlobalVariableExpression(var: !8, expr: !DIExpression())
!8 = distinct !DIGlobalVariable(name: "previous", scope: !9, file: !2, line: 17, type: !16, isLocal: true, isDefinition: true)
!9 = distinct !DISubprogram(name: "Port_GsBloodPart", scope: !2, file: !2, line: 15, type: !10, scopeLine: 15, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !13, retainedNodes: !27, keyInstructions: true)
!10 = !DISubroutineType(types: !11)
!11 = !{null, !12, !12, !12}
!12 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!13 = distinct !DICompileUnit(language: DW_LANG_C99, file: !14, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !15, globals: !19, splitDebugInlining: false, nameTableKind: None)
!14 = !DIFile(filename: "/src/port/src/gs_marker.c", directory: "/src")
!15 = !{!16}
!16 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint32_t", file: !17, line: 40, baseType: !18)
!17 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/stdint.h", directory: "")
!18 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!19 = !{!0, !7, !20, !25}
!20 = !DIGlobalVariableExpression(var: !21, expr: !DIExpression())
!21 = distinct !DIGlobalVariable(scope: null, file: !2, line: 20, type: !22, isLocal: true, isDefinition: true)
!22 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 16, elements: !23)
!23 = !{!24}
!24 = !DISubrange(count: 2)
!25 = !DIGlobalVariableExpression(var: !26, expr: !DIExpression())
!26 = distinct !DIGlobalVariable(name: "sForce", scope: !13, file: !2, line: 32, type: !12, isLocal: true, isDefinition: true)
!27 = !{!28, !29, !30, !31, !34, !35}
!28 = !DILocalVariable(name: "type", arg: 1, scope: !9, file: !2, line: 15, type: !12)
!29 = !DILocalVariable(name: "actor", arg: 2, scope: !9, file: !2, line: 15, type: !12)
!30 = !DILocalVariable(name: "node", arg: 3, scope: !9, file: !2, line: 15, type: !12)
!31 = !DILocalVariable(name: "enabled", scope: !9, file: !2, line: 16, type: !32)
!32 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !33, size: 64)
!33 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !4)
!34 = !DILocalVariable(name: "value", scope: !9, file: !2, line: 16, type: !16)
!35 = !DILocalVariable(name: "pkt", scope: !9, file: !2, line: 18, type: !36)
!36 = !DICompositeType(tag: DW_TAG_array_type, baseType: !16, size: 384, elements: !37)
!37 = !{!38}
!38 = !DISubrange(count: 12)
!39 = !{i32 7, !"Dwarf Version", i32 4}
!40 = !{i32 2, !"Debug Info Version", i32 3}
!41 = !{i32 1, !"wchar_size", i32 2}
!42 = !{i32 8, !"PIC Level", i32 2}
!43 = !{i32 7, !"uwtable", i32 2}
!44 = !{i32 1, !"MaxTLSAlign", i32 65536}
!45 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!46 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!47 = distinct !DIAssignID()
!48 = !DILocation(line: 0, scope: !9)
!49 = !DILocation(line: 16, column: 25, scope: !9, atomGroup: 1, atomRank: 2)
!50 = !DILocation(line: 18, column: 5, scope: !9)
!51 = !DILocation(line: 18, column: 14, scope: !9, atomGroup: 3, atomRank: 1)
!52 = distinct !DIAssignID()
!53 = !DILocation(line: 20, column: 8, scope: !54, atomGroup: 4, atomRank: 2)
!54 = distinct !DILexicalBlock(scope: !9, file: !2, line: 20, column: 8)
!55 = !DILocation(line: 20, column: 15, scope: !54, atomGroup: 4, atomRank: 1)
!56 = !DILocation(line: 20, column: 17, scope: !54)
!57 = !DILocation(line: 20, column: 17, scope: !54, atomGroup: 5, atomRank: 2)
!58 = !DILocation(line: 20, column: 15, scope: !54, atomGroup: 5, atomRank: 1)
!59 = !DILocation(line: 21, column: 12, scope: !60, atomGroup: 7, atomRank: 2)
!60 = distinct !DILexicalBlock(scope: !9, file: !2, line: 21, column: 8)
!61 = !DILocation(line: 21, column: 15, scope: !60, atomGroup: 7, atomRank: 1)
!62 = !DILocation(line: 22, column: 15, scope: !63)
!63 = distinct !DILexicalBlock(scope: !9, file: !2, line: 22, column: 8)
!64 = !DILocation(line: 22, column: 13, scope: !63, atomGroup: 13, atomRank: 2)
!65 = !DILocation(line: 22, column: 13, scope: !63, atomGroup: 13, atomRank: 1)
!66 = !DILocation(line: 22, column: 39, scope: !9, atomGroup: 15, atomRank: 1)
!67 = !DILocation(line: 23, column: 5, scope: !9)
!68 = !DILocation(line: 23, column: 11, scope: !9, atomGroup: 16, atomRank: 1)
!69 = distinct !DIAssignID()
!70 = !DILocation(line: 23, column: 18, scope: !9)
!71 = !DILocation(line: 24, column: 1, scope: !9)
!72 = !DILocation(line: 24, column: 1, scope: !9, atomGroup: 17, atomRank: 1)
!73 = !DISubprogram(name: "getenv", scope: !74, file: !74, line: 441, type: !75, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!74 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/stdlib.h", directory: "")
!75 = !DISubroutineType(types: !76)
!76 = !{!77, !32}
!77 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 64)
!78 = !DISubprogram(name: "strcmp", scope: !79, file: !79, line: 63, type: !80, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!79 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/string.h", directory: "")
!80 = !DISubroutineType(types: !81)
!81 = !{!12, !32, !32}
!82 = !DISubprogram(name: "Dma_AddData", scope: !2, file: !2, line: 11, type: !83, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!83 = !DISubroutineType(types: !84)
!84 = !{null, !85, !12}
!85 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!86 = distinct !DISubprogram(name: "Port_GsMarkerForce", scope: !2, file: !2, line: 33, type: !87, scopeLine: 33, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !13, retainedNodes: !89, keyInstructions: true)
!87 = !DISubroutineType(types: !88)
!88 = !{null, !12}
!89 = !{!90}
!90 = !DILocalVariable(name: "effect", arg: 1, scope: !86, file: !2, line: 33, type: !12)
!91 = !DILocation(line: 0, scope: !86)
!92 = !DILocation(line: 34, column: 12, scope: !86, atomGroup: 1, atomRank: 1)
!93 = !DILocation(line: 35, column: 1, scope: !86, atomGroup: 2, atomRank: 1)
!94 = distinct !DISubprogram(name: "Port_GsMarker", scope: !2, file: !2, line: 37, type: !87, scopeLine: 37, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !13, retainedNodes: !95, keyInstructions: true)
!95 = !{!96, !97}
!96 = !DILocalVariable(name: "effect", arg: 1, scope: !94, file: !2, line: 37, type: !12)
!97 = !DILocalVariable(name: "pkt", scope: !98, file: !2, line: 42, type: !36)
!98 = distinct !DILexicalBlock(scope: !94, file: !2, line: 41, column: 5)
!99 = distinct !DIAssignID()
!100 = !DILocation(line: 0, scope: !98)
!101 = !DILocation(line: 0, scope: !94)
!102 = !DILocation(line: 38, column: 9, scope: !103)
!103 = distinct !DILexicalBlock(scope: !94, file: !2, line: 38, column: 9)
!104 = !DILocation(line: 38, column: 16, scope: !103, atomGroup: 1, atomRank: 2)
!105 = !DILocation(line: 38, column: 21, scope: !103, atomGroup: 1, atomRank: 1)
!106 = !DILocation(line: 38, column: 40, scope: !103, atomGroup: 2, atomRank: 1)
!107 = !DILocation(line: 40, column: 5, scope: !108)
!108 = distinct !DILexicalBlock(scope: !103, file: !2, line: 38, column: 96)
!109 = !DILocation(line: 42, column: 5, scope: !98)
!110 = !DILocation(line: 42, column: 24, scope: !98, atomGroup: 7, atomRank: 1)
!111 = distinct !DIAssignID()
!112 = !DILocation(line: 42, column: 24, scope: !98)
!113 = distinct !DIAssignID()
!114 = distinct !DIAssignID()
!115 = distinct !DIAssignID()
!116 = distinct !DIAssignID()
!117 = distinct !DIAssignID()
!118 = distinct !DIAssignID()
!119 = distinct !DIAssignID()
!120 = distinct !DIAssignID()
!121 = distinct !DIAssignID()
!122 = distinct !DIAssignID()
!123 = distinct !DIAssignID()
!124 = !DILocation(line: 48, column: 5, scope: !98)
!125 = !DILocation(line: 49, column: 5, scope: !94)
!126 = !DILocation(line: 50, column: 1, scope: !94, atomGroup: 8, atomRank: 1)
