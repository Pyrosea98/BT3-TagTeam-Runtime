; ModuleID = '/src/port/src/plat_sys.c'
source_filename = "/src/port/src/plat_sys.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

@Port_FightVsyncs.value = internal unnamed_addr global i32 -1, align 4, !dbg !0
@.str = private unnamed_addr constant [13 x i8] c"BT3_FIGHT_60\00", align 1, !dbg !12
@.str.1 = private unnamed_addr constant [9 x i8] c"BT3_SEED\00", align 1, !dbg !18
@gPortRandNext = dso_local local_unnamed_addr global i64 1, align 8, !dbg !23

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @GetThreadId() local_unnamed_addr #0 !dbg !40 {
  ret i32 1, !dbg !41
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @ChangeThreadPriority(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !42 {
    #dbg_value(i32 %0, !46, !DIExpression(), !48)
    #dbg_value(i32 %1, !47, !DIExpression(), !48)
  ret i32 0, !dbg !49
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @FlushCache(i32 noundef %0) local_unnamed_addr #0 !dbg !50 {
    #dbg_value(i32 %0, !54, !DIExpression(), !55)
  ret void, !dbg !56
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @sceSifInitRpc(i32 noundef %0) local_unnamed_addr #0 !dbg !57 {
    #dbg_value(i32 %0, !64, !DIExpression(), !65)
  ret void, !dbg !66
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @sceSifRebootIop(ptr noundef readnone captures(none) %0) local_unnamed_addr #0 !dbg !67 {
    #dbg_value(ptr %0, !72, !DIExpression(), !73)
  ret i32 1, !dbg !74
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @sceSifSyncIop() local_unnamed_addr #0 !dbg !75 {
  ret i32 1, !dbg !76
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @sceSifLoadModule(ptr noundef readnone captures(none) %0, i32 noundef %1, ptr noundef readnone captures(none) %2) local_unnamed_addr #0 !dbg !77 {
    #dbg_value(ptr %0, !81, !DIExpression(), !84)
    #dbg_value(i32 %1, !82, !DIExpression(), !84)
    #dbg_value(ptr %2, !83, !DIExpression(), !84)
  ret i32 0, !dbg !85
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @sceFsReset() local_unnamed_addr #0 !dbg !86 {
  ret i32 0, !dbg !87
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @sceCdInit(i32 noundef %0) local_unnamed_addr #0 !dbg !88 {
    #dbg_value(i32 %0, !92, !DIExpression(), !93)
  ret i32 1, !dbg !94
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @sceCdMmode(i32 noundef %0) local_unnamed_addr #0 !dbg !95 {
    #dbg_value(i32 %0, !97, !DIExpression(), !98)
  ret i32 1, !dbg !99
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local range(i32 0, 3) i32 @Port_FusionCostume(i32 noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !100 {
    #dbg_value(i32 %0, !104, !DIExpression(), !107)
    #dbg_value(i32 %1, !105, !DIExpression(), !107)
    #dbg_value(i32 %2, !106, !DIExpression(), !107)
  %4 = icmp eq i32 %0, 52, !dbg !108
  %5 = icmp eq i32 %1, 53
  %6 = and i1 %4, %5, !dbg !110
  br i1 %6, label %11, label %7, !dbg !110

7:                                                ; preds = %3
  %8 = icmp eq i32 %0, 53, !dbg !111
  %9 = icmp eq i32 %1, 52
  %10 = and i1 %8, %9, !dbg !112
  br i1 %10, label %11, label %16, !dbg !112

11:                                               ; preds = %7, %3
  %12 = icmp eq i32 %2, 59, !dbg !113
  %13 = icmp eq i32 %2, 54, !dbg !113
  %14 = or i1 %12, %13, !dbg !113
  %15 = select i1 %14, i32 2, i32 0, !dbg !113
  br label %39, !dbg !113

16:                                               ; preds = %7
  %17 = icmp eq i32 %0, 3, !dbg !114
  %18 = icmp eq i32 %1, 21
  %19 = and i1 %17, %18, !dbg !116
  br i1 %19, label %26, label %20, !dbg !116

20:                                               ; preds = %16
  %21 = icmp eq i32 %0, 21, !dbg !117
  %22 = icmp eq i32 %1, 3
  %23 = and i1 %21, %22, !dbg !118
  %24 = icmp eq i32 %2, 51
  %25 = and i1 %23, %24, !dbg !118
  br i1 %25, label %39, label %28, !dbg !118

26:                                               ; preds = %16
  %27 = icmp eq i32 %2, 51, !dbg !119
  br i1 %27, label %39, label %38, !dbg !120

28:                                               ; preds = %20
  %29 = icmp eq i32 %0, 7, !dbg !121
  %30 = icmp eq i32 %1, 122
  %31 = and i1 %29, %30, !dbg !123
  br i1 %31, label %37, label %32, !dbg !123

32:                                               ; preds = %28
  %33 = icmp eq i32 %0, 122, !dbg !124
  %34 = icmp eq i32 %1, 7
  %35 = and i1 %33, %34, !dbg !125
  %36 = and i1 %35, %24, !dbg !125
  br i1 %36, label %39, label %38, !dbg !125

37:                                               ; preds = %28
  br i1 %24, label %39, label %38, !dbg !126

38:                                               ; preds = %26, %37, %32
  br label %39, !dbg !127

39:                                               ; preds = %11, %37, %32, %26, %20, %38
  %40 = phi i32 [ 0, %38 ], [ 1, %32 ], [ 2, %26 ], [ 1, %37 ], [ 2, %20 ], [ %15, %11 ], !dbg !107
  ret i32 %40, !dbg !128
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 3) i32 @Port_FightVsyncs() local_unnamed_addr #1 !dbg !2 {
  %1 = load i32, ptr @Port_FightVsyncs.value, align 4, !dbg !129
  %2 = icmp slt i32 %1, 0, !dbg !130
  br i1 %2, label %3, label %12, !dbg !131

3:                                                ; preds = %0
  %4 = tail call ptr @getenv(ptr noundef nonnull @.str) #5, !dbg !132
    #dbg_value(ptr %4, !27, !DIExpression(), !133)
  %5 = icmp eq ptr %4, null, !dbg !134
  br i1 %5, label %10, label %6, !dbg !135

6:                                                ; preds = %3
  %7 = load i8, ptr %4, align 1, !dbg !136
  %8 = icmp eq i8 %7, 48, !dbg !137
  %9 = select i1 %8, i32 2, i32 1, !dbg !138
  br label %10

10:                                               ; preds = %6, %3
  %11 = phi i32 [ 2, %3 ], [ %9, %6 ], !dbg !133
  store i32 %11, ptr @Port_FightVsyncs.value, align 4, !dbg !139
  br label %12, !dbg !140

12:                                               ; preds = %10, %0
  %13 = phi i32 [ %11, %10 ], [ %1, %0 ], !dbg !141
  ret i32 %13, !dbg !142
}

; Function Attrs: noimplicitfloat
declare !dbg !143 dso_local ptr @getenv(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @func_002BB390() local_unnamed_addr #1 !dbg !147 {
  %1 = tail call ptr @getenv(ptr noundef nonnull @.str.1) #5, !dbg !153
    #dbg_value(ptr %1, !152, !DIExpression(), !154)
  %2 = icmp eq ptr %1, null, !dbg !155
  br i1 %2, label %5, label %3, !dbg !156

3:                                                ; preds = %0
  %4 = tail call i32 @strtol(ptr noundef nonnull %1, ptr noundef null, i32 noundef 0) #5, !dbg !157
  br label %5, !dbg !158

5:                                                ; preds = %0, %3
  %6 = phi i32 [ %4, %3 ], [ 305419896, %0 ], !dbg !159
  ret i32 %6, !dbg !160
}

; Function Attrs: noimplicitfloat
declare !dbg !161 dso_local i32 @strtol(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Port_Srand(i32 noundef %0) local_unnamed_addr #3 !dbg !167 {
    #dbg_value(i32 %0, !171, !DIExpression(), !172)
  %2 = zext i32 %0 to i64, !dbg !173
  store i64 %2, ptr @gPortRandNext, align 8, !dbg !174
  ret void, !dbg !175
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, -2147483648) i32 @Port_Rand() local_unnamed_addr #4 !dbg !176 {
  %1 = load i64, ptr @gPortRandNext, align 8, !dbg !177
  %2 = mul i64 %1, 6364136223846793005, !dbg !178
  %3 = add i64 %2, 1, !dbg !179
  store i64 %3, ptr @gPortRandNext, align 8, !dbg !180
  %4 = lshr i64 %3, 32, !dbg !181
  %5 = trunc nuw i64 %4 to i32, !dbg !182
  %6 = and i32 %5, 2147483647, !dbg !182
  ret i32 %6, !dbg !183
}

attributes #0 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { nobuiltin noimplicitfloat nounwind "no-builtins" }

!llvm.dbg.cu = !{!7}
!llvm.module.flags = !{!32, !33, !34, !35, !36, !37, !38}
!llvm.ident = !{!39}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "value", scope: !2, file: !3, line: 39, type: !6, isLocal: true, isDefinition: true)
!2 = distinct !DISubprogram(name: "Port_FightVsyncs", scope: !3, file: !3, line: 38, type: !4, scopeLine: 38, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !26, keyInstructions: true)
!3 = !DIFile(filename: "port/src/plat_sys.c", directory: "/src")
!4 = !DISubroutineType(types: !5)
!5 = !{!6}
!6 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!7 = distinct !DICompileUnit(language: DW_LANG_C99, file: !8, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !9, globals: !11, splitDebugInlining: false, nameTableKind: None)
!8 = !DIFile(filename: "/src/port/src/plat_sys.c", directory: "/src")
!9 = !{!10, !6}
!10 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!11 = !{!0, !12, !18, !23}
!12 = !DIGlobalVariableExpression(var: !13, expr: !DIExpression())
!13 = distinct !DIGlobalVariable(scope: null, file: !3, line: 41, type: !14, isLocal: true, isDefinition: true)
!14 = !DICompositeType(tag: DW_TAG_array_type, baseType: !15, size: 104, elements: !16)
!15 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!16 = !{!17}
!17 = !DISubrange(count: 13)
!18 = !DIGlobalVariableExpression(var: !19, expr: !DIExpression())
!19 = distinct !DIGlobalVariable(scope: null, file: !3, line: 51, type: !20, isLocal: true, isDefinition: true)
!20 = !DICompositeType(tag: DW_TAG_array_type, baseType: !15, size: 72, elements: !21)
!21 = !{!22}
!22 = !DISubrange(count: 9)
!23 = !DIGlobalVariableExpression(var: !24, expr: !DIExpression())
!24 = distinct !DIGlobalVariable(name: "gPortRandNext", scope: !7, file: !3, line: 59, type: !25, isLocal: false, isDefinition: true)
!25 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!26 = !{!27}
!27 = !DILocalVariable(name: "s", scope: !28, file: !3, line: 41, type: !30)
!28 = distinct !DILexicalBlock(scope: !29, file: !3, line: 40, column: 20)
!29 = distinct !DILexicalBlock(scope: !2, file: !3, line: 40, column: 9)
!30 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !31, size: 64)
!31 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !15)
!32 = !{i32 7, !"Dwarf Version", i32 4}
!33 = !{i32 2, !"Debug Info Version", i32 3}
!34 = !{i32 1, !"wchar_size", i32 2}
!35 = !{i32 8, !"PIC Level", i32 2}
!36 = !{i32 7, !"uwtable", i32 2}
!37 = !{i32 1, !"MaxTLSAlign", i32 65536}
!38 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!39 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!40 = distinct !DISubprogram(name: "GetThreadId", scope: !3, file: !3, line: 7, type: !4, scopeLine: 7, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, keyInstructions: true)
!41 = !DILocation(line: 7, column: 25, scope: !40, atomGroup: 1, atomRank: 1)
!42 = distinct !DISubprogram(name: "ChangeThreadPriority", scope: !3, file: !3, line: 8, type: !43, scopeLine: 8, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !45, keyInstructions: true)
!43 = !DISubroutineType(types: !44)
!44 = !{!6, !6, !6}
!45 = !{!46, !47}
!46 = !DILocalVariable(name: "tid", arg: 1, scope: !42, file: !3, line: 8, type: !6)
!47 = !DILocalVariable(name: "prio", arg: 2, scope: !42, file: !3, line: 8, type: !6)
!48 = !DILocation(line: 0, scope: !42)
!49 = !DILocation(line: 8, column: 70, scope: !42, atomGroup: 1, atomRank: 1)
!50 = distinct !DISubprogram(name: "FlushCache", scope: !3, file: !3, line: 9, type: !51, scopeLine: 9, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !53, keyInstructions: true)
!51 = !DISubroutineType(types: !52)
!52 = !{null, !6}
!53 = !{!54}
!54 = !DILocalVariable(name: "mode", arg: 1, scope: !50, file: !3, line: 9, type: !6)
!55 = !DILocation(line: 0, scope: !50)
!56 = !DILocation(line: 9, column: 41, scope: !50, atomGroup: 1, atomRank: 1)
!57 = distinct !DISubprogram(name: "sceSifInitRpc", scope: !3, file: !3, line: 11, type: !58, scopeLine: 11, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !63, keyInstructions: true)
!58 = !DISubroutineType(types: !59)
!59 = !{null, !60}
!60 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint32_t", file: !61, line: 40, baseType: !62)
!61 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/stdint.h", directory: "")
!62 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!63 = !{!64}
!64 = !DILocalVariable(name: "mode", arg: 1, scope: !57, file: !3, line: 11, type: !60)
!65 = !DILocation(line: 0, scope: !57)
!66 = !DILocation(line: 11, column: 49, scope: !57, atomGroup: 1, atomRank: 1)
!67 = distinct !DISubprogram(name: "sceSifRebootIop", scope: !3, file: !3, line: 12, type: !68, scopeLine: 12, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !71, keyInstructions: true)
!68 = !DISubroutineType(types: !69)
!69 = !{!6, !70}
!70 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !15, size: 64)
!71 = !{!72}
!72 = !DILocalVariable(name: "img", arg: 1, scope: !67, file: !3, line: 12, type: !70)
!73 = !DILocation(line: 0, scope: !67)
!74 = !DILocation(line: 12, column: 45, scope: !67, atomGroup: 1, atomRank: 1)
!75 = distinct !DISubprogram(name: "sceSifSyncIop", scope: !3, file: !3, line: 13, type: !4, scopeLine: 13, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, keyInstructions: true)
!76 = !DILocation(line: 13, column: 27, scope: !75, atomGroup: 1, atomRank: 1)
!77 = distinct !DISubprogram(name: "sceSifLoadModule", scope: !3, file: !3, line: 14, type: !78, scopeLine: 14, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !80, keyInstructions: true)
!78 = !DISubroutineType(types: !79)
!79 = !{!6, !70, !6, !70}
!80 = !{!81, !82, !83}
!81 = !DILocalVariable(name: "name", arg: 1, scope: !77, file: !3, line: 14, type: !70)
!82 = !DILocalVariable(name: "argLen", arg: 2, scope: !77, file: !3, line: 14, type: !6)
!83 = !DILocalVariable(name: "args", arg: 3, scope: !77, file: !3, line: 14, type: !70)
!84 = !DILocation(line: 0, scope: !77)
!85 = !DILocation(line: 14, column: 98, scope: !77, atomGroup: 1, atomRank: 1)
!86 = distinct !DISubprogram(name: "sceFsReset", scope: !3, file: !3, line: 15, type: !4, scopeLine: 15, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, keyInstructions: true)
!87 = !DILocation(line: 15, column: 24, scope: !86, atomGroup: 1, atomRank: 1)
!88 = distinct !DISubprogram(name: "sceCdInit", scope: !3, file: !3, line: 17, type: !89, scopeLine: 17, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !91, keyInstructions: true)
!89 = !DISubroutineType(types: !90)
!90 = !{!6, !6}
!91 = !{!92}
!92 = !DILocalVariable(name: "mode", arg: 1, scope: !88, file: !3, line: 17, type: !6)
!93 = !DILocation(line: 0, scope: !88)
!94 = !DILocation(line: 17, column: 39, scope: !88, atomGroup: 1, atomRank: 1)
!95 = distinct !DISubprogram(name: "sceCdMmode", scope: !3, file: !3, line: 18, type: !89, scopeLine: 18, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !96, keyInstructions: true)
!96 = !{!97}
!97 = !DILocalVariable(name: "media", arg: 1, scope: !95, file: !3, line: 18, type: !6)
!98 = !DILocation(line: 0, scope: !95)
!99 = !DILocation(line: 18, column: 42, scope: !95, atomGroup: 1, atomRank: 1)
!100 = distinct !DISubprogram(name: "Port_FusionCostume", scope: !3, file: !3, line: 24, type: !101, scopeLine: 24, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !103, keyInstructions: true)
!101 = !DISubroutineType(types: !102)
!102 = !{!6, !6, !6, !6}
!103 = !{!104, !105, !106}
!104 = !DILocalVariable(name: "source", arg: 1, scope: !100, file: !3, line: 24, type: !6)
!105 = !DILocalVariable(name: "partner", arg: 2, scope: !100, file: !3, line: 24, type: !6)
!106 = !DILocalVariable(name: "result", arg: 3, scope: !100, file: !3, line: 24, type: !6)
!107 = !DILocation(line: 0, scope: !100)
!108 = !DILocation(line: 25, column: 18, scope: !109, atomGroup: 1, atomRank: 2)
!109 = distinct !DILexicalBlock(scope: !100, file: !3, line: 25, column: 9)
!110 = !DILocation(line: 25, column: 24, scope: !109, atomGroup: 1, atomRank: 1)
!111 = !DILocation(line: 25, column: 53, scope: !109, atomGroup: 3, atomRank: 2)
!112 = !DILocation(line: 25, column: 59, scope: !109, atomGroup: 3, atomRank: 1)
!113 = !DILocation(line: 26, column: 23, scope: !109, atomGroup: 5, atomRank: 1)
!114 = !DILocation(line: 28, column: 18, scope: !115, atomGroup: 8, atomRank: 2)
!115 = distinct !DILexicalBlock(scope: !100, file: !3, line: 28, column: 9)
!116 = !DILocation(line: 28, column: 23, scope: !115, atomGroup: 8, atomRank: 1)
!117 = !DILocation(line: 28, column: 52, scope: !115, atomGroup: 10, atomRank: 2)
!118 = !DILocation(line: 28, column: 58, scope: !115, atomGroup: 10, atomRank: 1)
!119 = !DILocation(line: 28, column: 86, scope: !115, atomGroup: 12, atomRank: 2)
!120 = !DILocation(line: 28, column: 76, scope: !115, atomGroup: 12, atomRank: 1)
!121 = !DILocation(line: 30, column: 18, scope: !122, atomGroup: 14, atomRank: 2)
!122 = distinct !DILexicalBlock(scope: !100, file: !3, line: 30, column: 9)
!123 = !DILocation(line: 30, column: 23, scope: !122, atomGroup: 14, atomRank: 1)
!124 = !DILocation(line: 30, column: 53, scope: !122, atomGroup: 16, atomRank: 2)
!125 = !DILocation(line: 30, column: 60, scope: !122, atomGroup: 16, atomRank: 1)
!126 = !DILocation(line: 30, column: 78, scope: !122, atomGroup: 18, atomRank: 1)
!127 = !DILocation(line: 32, column: 5, scope: !100, atomGroup: 20, atomRank: 1)
!128 = !DILocation(line: 33, column: 1, scope: !100, atomGroup: 21, atomRank: 1)
!129 = !DILocation(line: 40, column: 9, scope: !29)
!130 = !DILocation(line: 40, column: 15, scope: !29, atomGroup: 1, atomRank: 2)
!131 = !DILocation(line: 40, column: 15, scope: !29, atomGroup: 1, atomRank: 1)
!132 = !DILocation(line: 41, column: 25, scope: !28, atomGroup: 2, atomRank: 2)
!133 = !DILocation(line: 0, scope: !28)
!134 = !DILocation(line: 42, column: 20, scope: !28, atomGroup: 4, atomRank: 2)
!135 = !DILocation(line: 42, column: 35, scope: !28, atomGroup: 4, atomRank: 1)
!136 = !DILocation(line: 42, column: 38, scope: !28)
!137 = !DILocation(line: 42, column: 43, scope: !28)
!138 = !DILocation(line: 42, column: 17, scope: !28, atomGroup: 3, atomRank: 2)
!139 = !DILocation(line: 42, column: 15, scope: !28, atomGroup: 3, atomRank: 1)
!140 = !DILocation(line: 43, column: 5, scope: !28)
!141 = !DILocation(line: 44, column: 12, scope: !2, atomGroup: 5, atomRank: 2)
!142 = !DILocation(line: 44, column: 5, scope: !2, atomGroup: 5, atomRank: 1)
!143 = !DISubprogram(name: "getenv", scope: !144, file: !144, line: 441, type: !145, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!144 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/stdlib.h", directory: "")
!145 = !DISubroutineType(types: !146)
!146 = !{!70, !30}
!147 = distinct !DISubprogram(name: "func_002BB390", scope: !3, file: !3, line: 50, type: !148, scopeLine: 50, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !151, keyInstructions: true)
!148 = !DISubroutineType(types: !149)
!149 = !{!150}
!150 = !DIBasicType(name: "long", size: 32, encoding: DW_ATE_signed)
!151 = !{!152}
!152 = !DILocalVariable(name: "s", scope: !147, file: !3, line: 51, type: !30)
!153 = !DILocation(line: 51, column: 21, scope: !147, atomGroup: 1, atomRank: 2)
!154 = !DILocation(line: 0, scope: !147)
!155 = !DILocation(line: 52, column: 14, scope: !147, atomGroup: 3, atomRank: 2)
!156 = !DILocation(line: 52, column: 12, scope: !147, atomGroup: 3, atomRank: 1)
!157 = !DILocation(line: 52, column: 31, scope: !147)
!158 = !DILocation(line: 52, column: 12, scope: !147)
!159 = !DILocation(line: 52, column: 12, scope: !147, atomGroup: 4, atomRank: 2)
!160 = !DILocation(line: 52, column: 5, scope: !147, atomGroup: 4, atomRank: 1)
!161 = !DISubprogram(name: "strtol", scope: !144, file: !144, line: 513, type: !162, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!162 = !DISubroutineType(types: !163)
!163 = !{!150, !164, !165, !6}
!164 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !30)
!165 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !166)
!166 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !70, size: 64)
!167 = distinct !DISubprogram(name: "Port_Srand", scope: !3, file: !3, line: 60, type: !168, scopeLine: 60, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !170, keyInstructions: true)
!168 = !DISubroutineType(types: !169)
!169 = !{null, !62}
!170 = !{!171}
!171 = !DILocalVariable(name: "seed", arg: 1, scope: !167, file: !3, line: 60, type: !62)
!172 = !DILocation(line: 0, scope: !167)
!173 = !DILocation(line: 60, column: 50, scope: !167, atomGroup: 1, atomRank: 2)
!174 = !DILocation(line: 60, column: 48, scope: !167, atomGroup: 1, atomRank: 1)
!175 = !DILocation(line: 60, column: 56, scope: !167, atomGroup: 2, atomRank: 1)
!176 = distinct !DISubprogram(name: "Port_Rand", scope: !3, file: !3, line: 61, type: !4, scopeLine: 61, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, keyInstructions: true)
!177 = !DILocation(line: 62, column: 21, scope: !176)
!178 = !DILocation(line: 62, column: 35, scope: !176)
!179 = !DILocation(line: 62, column: 60, scope: !176, atomGroup: 1, atomRank: 2)
!180 = !DILocation(line: 62, column: 19, scope: !176, atomGroup: 1, atomRank: 1)
!181 = !DILocation(line: 63, column: 33, scope: !176)
!182 = !DILocation(line: 63, column: 12, scope: !176, atomGroup: 2, atomRank: 2)
!183 = !DILocation(line: 63, column: 5, scope: !176, atomGroup: 2, atomRank: 1)
