; ModuleID = '/tmp/bt3/src/sys/esencia_title_music.c'
source_filename = "/tmp/bt3/src/sys/esencia_title_music.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.AdxPlayer = type { i32, i32, i32, i32, i32 }

@.str = private unnamed_addr constant [13 x i8] c"ESCTITLE.ADX\00", align 1, !dbg !0
@gAdxPlayerTbl = external local_unnamed_addr global [0 x %struct.AdxPlayer], align 4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @Port_EsenciaTitleMusic() local_unnamed_addr #0 !dbg !29 {
  %1 = alloca [512 x i8], align 16, !DIAssignID !38
    #dbg_assign(i1 poison, !34, !DIExpression(), !38, ptr %1, !DIExpression(), !39)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #3, !dbg !40
  %2 = tail call i32 @Port_NetFixedStart() #4, !dbg !41
  %3 = icmp eq i32 %2, 0, !dbg !43
  br i1 %3, label %4, label %13, !dbg !44

4:                                                ; preds = %0
  %5 = call i32 @Port_FilePath(i32 noundef 0, i32 noundef 0, ptr noundef nonnull @.str, ptr noundef nonnull %1, i32 noundef 512) #4, !dbg !45
  %6 = icmp eq i32 %5, 0, !dbg !46
  br i1 %6, label %13, label %7, !dbg !47

7:                                                ; preds = %4
  call void @Adx_PlayFilePaused(i32 noundef 0, ptr noundef nonnull @.str, i32 noundef 64, i32 noundef 0) #4, !dbg !48
  %8 = call i32 @Adx_IsStopped(i32 noundef 0) #4, !dbg !49
  %9 = icmp eq i32 %8, 0, !dbg !51
  br i1 %9, label %10, label %13, !dbg !52

10:                                               ; preds = %7
  %11 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gAdxPlayerTbl, i64 16), align 4, !dbg !53
  %12 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !54
  call void @Port_AdxRepeat(ptr noundef %12) #4, !dbg !55
  call void @Adx_Resume(i32 noundef 0) #4, !dbg !56
  br label %13, !dbg !57

13:                                               ; preds = %7, %0, %4, %10
  %14 = phi i32 [ 1, %10 ], [ 0, %0 ], [ 0, %4 ], [ 0, %7 ], !dbg !39
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #3, !dbg !58
  ret i32 %14, !dbg !59
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !60 dso_local i32 @Port_NetFixedStart() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !61 dso_local i32 @Port_FilePath(i32 noundef, i32 noundef, ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !67 dso_local void @Adx_PlayFilePaused(i32 noundef, ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !72 dso_local i32 @Adx_IsStopped(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !75 dso_local void @Port_AdxRepeat(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !79 dso_local void @Adx_Resume(i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { nounwind }
attributes #4 = { nobuiltin noimplicitfloat nounwind "no-builtins" }

!llvm.dbg.cu = !{!7}
!llvm.module.flags = !{!21, !22, !23, !24, !25, !26, !27}
!llvm.ident = !{!28}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(scope: null, file: !2, line: 12, type: !3, isLocal: true, isDefinition: true)
!2 = !DIFile(filename: "src/sys/esencia_title_music.c", directory: "/tmp/bt3")
!3 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 104, elements: !5)
!4 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!5 = !{!6}
!6 = !DISubrange(count: 13)
!7 = distinct !DICompileUnit(language: DW_LANG_C89, file: !8, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, enums: !9, globals: !20, splitDebugInlining: false, nameTableKind: None)
!8 = !DIFile(filename: "/tmp/bt3/src/sys/esencia_title_music.c", directory: "/tmp/bt3")
!9 = !{!10}
!10 = !DICompositeType(tag: DW_TAG_enumeration_type, file: !11, line: 8, baseType: !12, size: 32, elements: !13)
!11 = !DIFile(filename: "include/sys/adx.h", directory: "/tmp/bt3")
!12 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!13 = !{!14, !15, !16, !17, !18, !19}
!14 = !DIEnumerator(name: "ADX_CH_BGM", value: 0)
!15 = !DIEnumerator(name: "ADX_CH_MAP", value: 1)
!16 = !DIEnumerator(name: "ADX_CH_SE0", value: 2)
!17 = !DIEnumerator(name: "ADX_CH_SE1", value: 3)
!18 = !DIEnumerator(name: "ADX_CH_VOICE0", value: 4)
!19 = !DIEnumerator(name: "ADX_CH_VOICE1", value: 5)
!20 = !{!0}
!21 = !{i32 7, !"Dwarf Version", i32 4}
!22 = !{i32 2, !"Debug Info Version", i32 3}
!23 = !{i32 1, !"wchar_size", i32 2}
!24 = !{i32 8, !"PIC Level", i32 2}
!25 = !{i32 7, !"uwtable", i32 2}
!26 = !{i32 1, !"MaxTLSAlign", i32 65536}
!27 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!28 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!29 = distinct !DISubprogram(name: "Port_EsenciaTitleMusic", scope: !2, file: !2, line: 7, type: !30, scopeLine: 7, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !33, keyInstructions: true)
!30 = !DISubroutineType(types: !31)
!31 = !{!32}
!32 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!33 = !{!34}
!34 = !DILocalVariable(name: "path", scope: !29, file: !2, line: 8, type: !35)
!35 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 4096, elements: !36)
!36 = !{!37}
!37 = !DISubrange(count: 512)
!38 = distinct !DIAssignID()
!39 = !DILocation(line: 0, scope: !29)
!40 = !DILocation(line: 8, column: 5, scope: !29)
!41 = !DILocation(line: 12, column: 9, scope: !42)
!42 = distinct !DILexicalBlock(scope: !29, file: !2, line: 12, column: 9)
!43 = !DILocation(line: 12, column: 9, scope: !42, atomGroup: 1, atomRank: 2)
!44 = !DILocation(line: 12, column: 30, scope: !42, atomGroup: 1, atomRank: 1)
!45 = !DILocation(line: 12, column: 34, scope: !42)
!46 = !DILocation(line: 12, column: 34, scope: !42, atomGroup: 2, atomRank: 2)
!47 = !DILocation(line: 12, column: 30, scope: !42, atomGroup: 2, atomRank: 1)
!48 = !DILocation(line: 13, column: 5, scope: !29)
!49 = !DILocation(line: 14, column: 9, scope: !50)
!50 = distinct !DILexicalBlock(scope: !29, file: !2, line: 14, column: 9)
!51 = !DILocation(line: 14, column: 9, scope: !50, atomGroup: 4, atomRank: 2)
!52 = !DILocation(line: 14, column: 9, scope: !50, atomGroup: 4, atomRank: 1)
!53 = !DILocation(line: 15, column: 46, scope: !29)
!54 = !DILocation(line: 15, column: 20, scope: !29)
!55 = !DILocation(line: 15, column: 5, scope: !29)
!56 = !DILocation(line: 16, column: 5, scope: !29)
!57 = !DILocation(line: 17, column: 5, scope: !29, atomGroup: 6, atomRank: 1)
!58 = !DILocation(line: 18, column: 1, scope: !29)
!59 = !DILocation(line: 18, column: 1, scope: !29, atomGroup: 7, atomRank: 1)
!60 = !DISubprogram(name: "Port_NetFixedStart", scope: !2, file: !2, line: 10, type: !30, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!61 = !DISubprogram(name: "Port_FilePath", scope: !2, file: !2, line: 9, type: !62, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!62 = !DISubroutineType(types: !63)
!63 = !{!32, !32, !32, !64, !66, !32}
!64 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !65, size: 64)
!65 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !4)
!66 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 64)
!67 = !DISubprogram(name: "Adx_PlayFilePaused", scope: !11, file: !11, line: 56, type: !68, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!68 = !DISubroutineType(types: !69)
!69 = !{null, !70, !66, !70, !70}
!70 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !71, line: 17, baseType: !32)
!71 = !DIFile(filename: "port/include/port_compat.h", directory: "/tmp/bt3")
!72 = !DISubprogram(name: "Adx_IsStopped", scope: !11, file: !11, line: 60, type: !73, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!73 = !DISubroutineType(types: !74)
!74 = !{!70, !70}
!75 = !DISubprogram(name: "Port_AdxRepeat", scope: !2, file: !2, line: 11, type: !76, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!76 = !DISubroutineType(types: !77)
!77 = !{null, !78}
!78 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!79 = !DISubprogram(name: "Adx_Resume", scope: !11, file: !11, line: 57, type: !80, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!80 = !DISubroutineType(types: !81)
!81 = !{null, !70}
