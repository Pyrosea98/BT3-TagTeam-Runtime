; ModuleID = '/src/src/sys/color_fade.c'
source_filename = "/src/src/sys/color_fade.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.ColorFade = type { i32, i8, i8, i8, i8, i32, i32 }

@gColorFade = external global %struct.ColorFade, align 4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ColorFade_Draw() local_unnamed_addr #0 !dbg !14 {
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @gColorFade to ptr addrspace(271)), !19, !DIExpression(), !38)
  %1 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gColorFade to ptr addrspace(271)), i32 8), align 4, !dbg !39
  %2 = tail call i32 @llvm.smax.i32(i32 %1, i32 0), !dbg !40
  %3 = tail call i32 @llvm.umin.i32(i32 %2, i32 128), !dbg !40
  %4 = trunc nuw i32 %3 to i8, !dbg !40
  store i8 %4, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gColorFade to ptr addrspace(271)), i32 7), align 1, !dbg !41
  %5 = icmp slt i32 %1, 1, !dbg !42
  br i1 %5, label %24, label %6, !dbg !44

6:                                                ; preds = %0
  tail call void @Gfx_AddDefaultEnv() #5, !dbg !45
  %7 = tail call ptr @Dma_BeginDirect() #5, !dbg !47
  %8 = addrspacecast ptr %7 to ptr addrspace(271), !dbg !48
    #dbg_value(ptr addrspace(271) %8, !36, !DIExpression(), !38)
  store i64 1152921504606879746, ptr addrspace(271) %8, align 8, !dbg !49
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 8, !dbg !50
  store i64 14, ptr addrspace(271) %9, align 8, !dbg !51
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 16, !dbg !52
    #dbg_value(ptr addrspace(271) %10, !36, !DIExpression(), !38)
  store i64 68, ptr addrspace(271) %10, align 8, !dbg !53
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 24, !dbg !54
  store i64 66, ptr addrspace(271) %11, align 8, !dbg !55
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 32, !dbg !56
    #dbg_value(ptr addrspace(271) %12, !36, !DIExpression(), !38)
  store i64 196608, ptr addrspace(271) %12, align 8, !dbg !57
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 40, !dbg !58
  store i64 71, ptr addrspace(271) %13, align 8, !dbg !59
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 48, !dbg !60
    #dbg_value(ptr addrspace(271) %14, !36, !DIExpression(), !38)
  store i64 4899916394579132417, ptr addrspace(271) %14, align 8, !dbg !61
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 56, !dbg !62
  store i64 21776, ptr addrspace(271) %15, align 8, !dbg !63
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 64, !dbg !64
    #dbg_value(ptr addrspace(271) %16, !36, !DIExpression(), !38)
  store i64 70, ptr addrspace(271) %16, align 8, !dbg !65
  %17 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gColorFade, i64 4), align 4, !dbg !66
  %18 = zext i32 %17 to i64, !dbg !66
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 72, !dbg !67
  store i64 %18, ptr addrspace(271) %19, align 8, !dbg !68
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 80, !dbg !69
    #dbg_value(ptr addrspace(271) %20, !36, !DIExpression(), !38)
  store i64 1912631296, ptr addrspace(271) %20, align 8, !dbg !70
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 88, !dbg !71
  store i64 2382401536, ptr addrspace(271) %21, align 8, !dbg !72
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 96, !dbg !73
    #dbg_value(ptr addrspace(271) %22, !36, !DIExpression(), !38)
  %23 = addrspacecast ptr addrspace(271) %22 to ptr, !dbg !74
  tail call void @Dma_EndDirect(ptr noundef %23) #5, !dbg !75
  br label %24, !dbg !76

24:                                               ; preds = %6, %0
  ret void, !dbg !77
}

; Function Attrs: noimplicitfloat
declare !dbg !78 dso_local void @Gfx_AddDefaultEnv() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !80 dso_local ptr @Dma_BeginDirect() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !85 dso_local void @Dma_EndDirect(ptr noundef) local_unnamed_addr #1

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @ColorFade_Update() local_unnamed_addr #2 !dbg !88 {
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @gColorFade to ptr addrspace(271)), !90, !DIExpression(), !91)
  %1 = load i32, ptr addrspace(271) addrspacecast (ptr @gColorFade to ptr addrspace(271)), align 4, !dbg !92
  %2 = and i32 %1, 1, !dbg !94
  %3 = icmp eq i32 %2, 0, !dbg !95
  br i1 %3, label %12, label %4, !dbg !96

4:                                                ; preds = %0
  %5 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gColorFade to ptr addrspace(271)), i32 8), align 4, !dbg !97
  %6 = icmp sgt i32 %5, 0, !dbg !100
  br i1 %6, label %7, label %11, !dbg !101

7:                                                ; preds = %4
  %8 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gColorFade to ptr addrspace(271)), i32 12), align 4, !dbg !102
  %9 = sub nsw i32 %5, %8, !dbg !104
  store i32 %9, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gColorFade to ptr addrspace(271)), i32 8), align 4, !dbg !105
  %10 = load i32, ptr @gColorFade, align 4, !dbg !106
  br label %12, !dbg !108

11:                                               ; preds = %4
  store i32 4, ptr addrspace(271) addrspacecast (ptr @gColorFade to ptr addrspace(271)), align 4, !dbg !109
  br label %24, !dbg !111

12:                                               ; preds = %7, %0
  %13 = phi i32 [ %10, %7 ], [ %1, %0 ], !dbg !106
  %14 = and i32 %13, 2, !dbg !112
  %15 = icmp eq i32 %14, 0, !dbg !113
  br i1 %15, label %24, label %16, !dbg !114

16:                                               ; preds = %12
  %17 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gColorFade, i64 8), align 4, !dbg !115
  %18 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gColorFade, i64 12), align 4, !dbg !118
  %19 = add nsw i32 %18, 128, !dbg !119
  %20 = icmp slt i32 %17, %19, !dbg !120
  br i1 %20, label %21, label %23, !dbg !121

21:                                               ; preds = %16
  %22 = add nsw i32 %18, %17, !dbg !122
  store i32 %22, ptr getelementptr inbounds nuw (i8, ptr @gColorFade, i64 8), align 4, !dbg !124
  br label %24, !dbg !125

23:                                               ; preds = %16
  store i32 8, ptr @gColorFade, align 4, !dbg !126
  br label %24

24:                                               ; preds = %11, %21, %23, %12
  ret void, !dbg !128
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ColorFade_StartIn(i32 noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #0 !dbg !129 {
    #dbg_value(i32 %0, !133, !DIExpression(), !137)
    #dbg_value(i32 %1, !134, !DIExpression(), !137)
    #dbg_value(i32 %2, !135, !DIExpression(), !137)
    #dbg_value(i32 %3, !136, !DIExpression(), !137)
  %5 = tail call ptr @memset(ptr noundef nonnull @gColorFade, i32 noundef 0, i32 noundef 16) #5, !dbg !138
  store i32 1, ptr @gColorFade, align 4, !dbg !139
  %6 = trunc i32 %0 to i8, !dbg !140
  store i8 %6, ptr getelementptr inbounds nuw (i8, ptr @gColorFade, i64 4), align 4, !dbg !141
  %7 = trunc i32 %1 to i8, !dbg !142
  store i8 %7, ptr getelementptr inbounds nuw (i8, ptr @gColorFade, i64 5), align 1, !dbg !143
  %8 = trunc i32 %2 to i8, !dbg !144
  store i8 %8, ptr getelementptr inbounds nuw (i8, ptr @gColorFade, i64 6), align 2, !dbg !145
  store i32 128, ptr getelementptr inbounds nuw (i8, ptr @gColorFade, i64 8), align 4, !dbg !146
  %9 = sdiv i32 128, %3, !dbg !147
  store i32 %9, ptr getelementptr inbounds nuw (i8, ptr @gColorFade, i64 12), align 4, !dbg !148
  tail call void @LipSync_Clear() #5, !dbg !149
  ret void, !dbg !150
}

; Function Attrs: noimplicitfloat
declare !dbg !151 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !157 dso_local void @LipSync_Clear() local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ColorFade_StartOut(i32 noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #0 !dbg !158 {
    #dbg_value(i32 %0, !160, !DIExpression(), !164)
    #dbg_value(i32 %1, !161, !DIExpression(), !164)
    #dbg_value(i32 %2, !162, !DIExpression(), !164)
    #dbg_value(i32 %3, !163, !DIExpression(), !164)
  %5 = tail call ptr @memset(ptr noundef nonnull @gColorFade, i32 noundef 0, i32 noundef 16) #5, !dbg !165
  store i32 2, ptr @gColorFade, align 4, !dbg !166
  %6 = trunc i32 %0 to i8, !dbg !167
  store i8 %6, ptr getelementptr inbounds nuw (i8, ptr @gColorFade, i64 4), align 4, !dbg !168
  %7 = trunc i32 %1 to i8, !dbg !169
  store i8 %7, ptr getelementptr inbounds nuw (i8, ptr @gColorFade, i64 5), align 1, !dbg !170
  %8 = trunc i32 %2 to i8, !dbg !171
  store i8 %8, ptr getelementptr inbounds nuw (i8, ptr @gColorFade, i64 6), align 2, !dbg !172
  store i32 0, ptr getelementptr inbounds nuw (i8, ptr @gColorFade, i64 8), align 4, !dbg !173
  %9 = sdiv i32 128, %3, !dbg !174
  store i32 %9, ptr getelementptr inbounds nuw (i8, ptr @gColorFade, i64 12), align 4, !dbg !175
  ret void, !dbg !176
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @ColorFade_IsInDone() local_unnamed_addr #3 !dbg !177 {
  %1 = load i32, ptr @gColorFade, align 4, !dbg !180
  %2 = lshr i32 %1, 2, !dbg !181
  %3 = and i32 %2, 1, !dbg !182
  ret i32 %3, !dbg !183
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @ColorFade_IsOutDone() local_unnamed_addr #3 !dbg !184 {
  %1 = load i32, ptr @gColorFade, align 4, !dbg !185
  %2 = lshr i32 %1, 3, !dbg !186
  %3 = and i32 %2, 1, !dbg !187
  ret i32 %3, !dbg !188
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @ColorFade_IsFadingIn() local_unnamed_addr #3 !dbg !189 {
  %1 = load i32, ptr @gColorFade, align 4, !dbg !190
  %2 = and i32 %1, 1, !dbg !191
  ret i32 %2, !dbg !192
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @ColorFade_IsFadingOut() local_unnamed_addr #3 !dbg !193 {
  %1 = load i32, ptr @gColorFade, align 4, !dbg !194
  %2 = lshr i32 %1, 1, !dbg !195
  %3 = and i32 %2, 1, !dbg !196
  ret i32 %3, !dbg !197
}

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #4

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.umin.i32(i32, i32) #4

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #5 = { nobuiltin noimplicitfloat nounwind "no-builtins" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!6, !7, !8, !9, !10, !11, !12}
!llvm.ident = !{!13}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !2, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/src/sys/color_fade.c", directory: "/src")
!2 = !{!3}
!3 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !4, line: 20, baseType: !5)
!4 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!5 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!6 = !{i32 7, !"Dwarf Version", i32 4}
!7 = !{i32 2, !"Debug Info Version", i32 3}
!8 = !{i32 1, !"wchar_size", i32 2}
!9 = !{i32 8, !"PIC Level", i32 2}
!10 = !{i32 7, !"uwtable", i32 2}
!11 = !{i32 1, !"MaxTLSAlign", i32 65536}
!12 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!13 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!14 = distinct !DISubprogram(name: "ColorFade_Draw", scope: !15, file: !15, line: 10, type: !16, scopeLine: 10, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !18, keyInstructions: true)
!15 = !DIFile(filename: "src/sys/color_fade.c", directory: "/src")
!16 = !DISubroutineType(types: !17)
!17 = !{null}
!18 = !{!19, !36}
!19 = !DILocalVariable(name: "fade", scope: !14, file: !15, line: 11, type: !20)
!20 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !21, size: 32)
!21 = !DIDerivedType(tag: DW_TAG_typedef, name: "ColorFade", file: !22, line: 29, baseType: !23)
!22 = !DIFile(filename: "include/sys/color_fade.h", directory: "/src")
!23 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ColorFade", file: !22, line: 21, size: 128, elements: !24)
!24 = !{!25, !28, !31, !32, !33, !34, !35}
!25 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !23, file: !22, line: 22, baseType: !26, size: 32)
!26 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !4, line: 17, baseType: !27)
!27 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!28 = !DIDerivedType(tag: DW_TAG_member, name: "r", scope: !23, file: !22, line: 23, baseType: !29, size: 8, offset: 32)
!29 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !4, line: 14, baseType: !30)
!30 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!31 = !DIDerivedType(tag: DW_TAG_member, name: "g", scope: !23, file: !22, line: 24, baseType: !29, size: 8, offset: 40)
!32 = !DIDerivedType(tag: DW_TAG_member, name: "b", scope: !23, file: !22, line: 25, baseType: !29, size: 8, offset: 48)
!33 = !DIDerivedType(tag: DW_TAG_member, name: "a", scope: !23, file: !22, line: 26, baseType: !29, size: 8, offset: 56)
!34 = !DIDerivedType(tag: DW_TAG_member, name: "alpha", scope: !23, file: !22, line: 27, baseType: !26, size: 32, offset: 64)
!35 = !DIDerivedType(tag: DW_TAG_member, name: "step", scope: !23, file: !22, line: 28, baseType: !26, size: 32, offset: 96)
!36 = !DILocalVariable(name: "p", scope: !14, file: !15, line: 12, type: !37)
!37 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3, size: 32)
!38 = !DILocation(line: 0, scope: !14)
!39 = !DILocation(line: 14, column: 21, scope: !14)
!40 = !DILocation(line: 14, column: 15, scope: !14, atomGroup: 3, atomRank: 1)
!41 = !DILocation(line: 14, column: 13, scope: !14, atomGroup: 2, atomRank: 1)
!42 = !DILocation(line: 15, column: 22, scope: !43, atomGroup: 5, atomRank: 2)
!43 = distinct !DILexicalBlock(scope: !14, file: !15, line: 15, column: 9)
!44 = !DILocation(line: 15, column: 22, scope: !43, atomGroup: 5, atomRank: 1)
!45 = !DILocation(line: 16, column: 9, scope: !46)
!46 = distinct !DILexicalBlock(scope: !43, file: !15, line: 15, column: 28)
!47 = !DILocation(line: 17, column: 13, scope: !46, atomGroup: 6, atomRank: 3)
!48 = !DILocation(line: 17, column: 13, scope: !46, atomGroup: 6, atomRank: 2)
!49 = !DILocation(line: 18, column: 14, scope: !46, atomGroup: 7, atomRank: 1)
!50 = !DILocation(line: 19, column: 9, scope: !46)
!51 = !DILocation(line: 19, column: 14, scope: !46, atomGroup: 8, atomRank: 1)
!52 = !DILocation(line: 20, column: 11, scope: !46, atomGroup: 9, atomRank: 2)
!53 = !DILocation(line: 21, column: 14, scope: !46, atomGroup: 10, atomRank: 1)
!54 = !DILocation(line: 22, column: 9, scope: !46)
!55 = !DILocation(line: 22, column: 14, scope: !46, atomGroup: 11, atomRank: 1)
!56 = !DILocation(line: 23, column: 11, scope: !46, atomGroup: 12, atomRank: 2)
!57 = !DILocation(line: 24, column: 14, scope: !46, atomGroup: 13, atomRank: 1)
!58 = !DILocation(line: 25, column: 9, scope: !46)
!59 = !DILocation(line: 25, column: 14, scope: !46, atomGroup: 14, atomRank: 1)
!60 = !DILocation(line: 26, column: 11, scope: !46, atomGroup: 15, atomRank: 2)
!61 = !DILocation(line: 27, column: 14, scope: !46, atomGroup: 16, atomRank: 1)
!62 = !DILocation(line: 28, column: 9, scope: !46)
!63 = !DILocation(line: 28, column: 14, scope: !46, atomGroup: 17, atomRank: 1)
!64 = !DILocation(line: 29, column: 11, scope: !46, atomGroup: 18, atomRank: 2)
!65 = !DILocation(line: 30, column: 14, scope: !46, atomGroup: 19, atomRank: 1)
!66 = !DILocation(line: 31, column: 32, scope: !46)
!67 = !DILocation(line: 31, column: 9, scope: !46)
!68 = !DILocation(line: 31, column: 14, scope: !46, atomGroup: 20, atomRank: 1)
!69 = !DILocation(line: 32, column: 11, scope: !46, atomGroup: 21, atomRank: 2)
!70 = !DILocation(line: 33, column: 14, scope: !46, atomGroup: 22, atomRank: 1)
!71 = !DILocation(line: 34, column: 9, scope: !46)
!72 = !DILocation(line: 34, column: 14, scope: !46, atomGroup: 23, atomRank: 1)
!73 = !DILocation(line: 35, column: 11, scope: !46, atomGroup: 24, atomRank: 2)
!74 = !DILocation(line: 36, column: 23, scope: !46)
!75 = !DILocation(line: 36, column: 9, scope: !46)
!76 = !DILocation(line: 37, column: 5, scope: !46)
!77 = !DILocation(line: 38, column: 1, scope: !14, atomGroup: 25, atomRank: 1)
!78 = !DISubprogram(name: "Gfx_AddDefaultEnv", scope: !79, file: !79, line: 121, type: !16, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!79 = !DIFile(filename: "include/sys/gfx.h", directory: "/src")
!80 = !DISubprogram(name: "Dma_BeginDirect", scope: !81, file: !81, line: 125, type: !82, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!81 = !DIFile(filename: "include/sys/dma.h", directory: "/src")
!82 = !DISubroutineType(types: !83)
!83 = !{!84}
!84 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3, size: 64)
!85 = !DISubprogram(name: "Dma_EndDirect", scope: !81, file: !81, line: 126, type: !86, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!86 = !DISubroutineType(types: !87)
!87 = !{null, !84}
!88 = distinct !DISubprogram(name: "ColorFade_Update", scope: !15, file: !15, line: 41, type: !16, scopeLine: 41, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !89, keyInstructions: true)
!89 = !{!90}
!90 = !DILocalVariable(name: "fade", scope: !88, file: !15, line: 42, type: !20)
!91 = !DILocation(line: 0, scope: !88)
!92 = !DILocation(line: 44, column: 15, scope: !93)
!93 = distinct !DILexicalBlock(scope: !88, file: !15, line: 44, column: 9)
!94 = !DILocation(line: 44, column: 21, scope: !93)
!95 = !DILocation(line: 44, column: 21, scope: !93, atomGroup: 2, atomRank: 2)
!96 = !DILocation(line: 44, column: 21, scope: !93, atomGroup: 2, atomRank: 1)
!97 = !DILocation(line: 45, column: 19, scope: !98)
!98 = distinct !DILexicalBlock(scope: !99, file: !15, line: 45, column: 13)
!99 = distinct !DILexicalBlock(scope: !93, file: !15, line: 44, column: 26)
!100 = !DILocation(line: 45, column: 25, scope: !98, atomGroup: 3, atomRank: 2)
!101 = !DILocation(line: 45, column: 25, scope: !98, atomGroup: 3, atomRank: 1)
!102 = !DILocation(line: 46, column: 34, scope: !103)
!103 = distinct !DILexicalBlock(scope: !98, file: !15, line: 45, column: 30)
!104 = !DILocation(line: 46, column: 25, scope: !103, atomGroup: 4, atomRank: 2)
!105 = !DILocation(line: 46, column: 25, scope: !103, atomGroup: 4, atomRank: 1)
!106 = !DILocation(line: 51, column: 20, scope: !107)
!107 = distinct !DILexicalBlock(scope: !88, file: !15, line: 51, column: 9)
!108 = !DILocation(line: 47, column: 9, scope: !103)
!109 = !DILocation(line: 48, column: 25, scope: !110, atomGroup: 5, atomRank: 1)
!110 = distinct !DILexicalBlock(scope: !98, file: !15, line: 47, column: 16)
!111 = !DILocation(line: 51, column: 26, scope: !107, atomGroup: 26, atomRank: 1)
!112 = !DILocation(line: 51, column: 26, scope: !107)
!113 = !DILocation(line: 51, column: 26, scope: !107, atomGroup: 6, atomRank: 2)
!114 = !DILocation(line: 51, column: 26, scope: !107, atomGroup: 6, atomRank: 1)
!115 = !DILocation(line: 52, column: 24, scope: !116)
!116 = distinct !DILexicalBlock(scope: !117, file: !15, line: 52, column: 13)
!117 = distinct !DILexicalBlock(scope: !107, file: !15, line: 51, column: 31)
!118 = !DILocation(line: 52, column: 43, scope: !116)
!119 = !DILocation(line: 52, column: 48, scope: !116)
!120 = !DILocation(line: 52, column: 30, scope: !116, atomGroup: 7, atomRank: 2)
!121 = !DILocation(line: 52, column: 30, scope: !116, atomGroup: 7, atomRank: 1)
!122 = !DILocation(line: 53, column: 30, scope: !123, atomGroup: 8, atomRank: 2)
!123 = distinct !DILexicalBlock(scope: !116, file: !15, line: 52, column: 56)
!124 = !DILocation(line: 53, column: 30, scope: !123, atomGroup: 8, atomRank: 1)
!125 = !DILocation(line: 54, column: 9, scope: !123)
!126 = !DILocation(line: 55, column: 30, scope: !127, atomGroup: 9, atomRank: 1)
!127 = distinct !DILexicalBlock(scope: !116, file: !15, line: 54, column: 16)
!128 = !DILocation(line: 58, column: 1, scope: !88, atomGroup: 10, atomRank: 1)
!129 = distinct !DISubprogram(name: "ColorFade_StartIn", scope: !15, file: !15, line: 61, type: !130, scopeLine: 61, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !132, keyInstructions: true)
!130 = !DISubroutineType(types: !131)
!131 = !{null, !26, !26, !26, !26}
!132 = !{!133, !134, !135, !136}
!133 = !DILocalVariable(name: "r", arg: 1, scope: !129, file: !15, line: 61, type: !26)
!134 = !DILocalVariable(name: "g", arg: 2, scope: !129, file: !15, line: 61, type: !26)
!135 = !DILocalVariable(name: "b", arg: 3, scope: !129, file: !15, line: 61, type: !26)
!136 = !DILocalVariable(name: "frames", arg: 4, scope: !129, file: !15, line: 61, type: !26)
!137 = !DILocation(line: 0, scope: !129)
!138 = !DILocation(line: 62, column: 5, scope: !129)
!139 = !DILocation(line: 63, column: 22, scope: !129, atomGroup: 1, atomRank: 1)
!140 = !DILocation(line: 64, column: 20, scope: !129, atomGroup: 2, atomRank: 2)
!141 = !DILocation(line: 64, column: 18, scope: !129, atomGroup: 2, atomRank: 1)
!142 = !DILocation(line: 65, column: 20, scope: !129, atomGroup: 3, atomRank: 2)
!143 = !DILocation(line: 65, column: 18, scope: !129, atomGroup: 3, atomRank: 1)
!144 = !DILocation(line: 66, column: 20, scope: !129, atomGroup: 4, atomRank: 2)
!145 = !DILocation(line: 66, column: 18, scope: !129, atomGroup: 4, atomRank: 1)
!146 = !DILocation(line: 67, column: 22, scope: !129, atomGroup: 5, atomRank: 1)
!147 = !DILocation(line: 68, column: 28, scope: !129, atomGroup: 6, atomRank: 2)
!148 = !DILocation(line: 68, column: 21, scope: !129, atomGroup: 6, atomRank: 1)
!149 = !DILocation(line: 69, column: 5, scope: !129)
!150 = !DILocation(line: 70, column: 1, scope: !129, atomGroup: 7, atomRank: 1)
!151 = !DISubprogram(name: "memset", scope: !15, file: !15, line: 6, type: !152, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!152 = !DISubroutineType(types: !153)
!153 = !{!154, !154, !26, !155}
!154 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!155 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !4, line: 18, baseType: !156)
!156 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!157 = !DISubprogram(name: "LipSync_Clear", scope: !15, file: !15, line: 7, type: !16, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!158 = distinct !DISubprogram(name: "ColorFade_StartOut", scope: !15, file: !15, line: 73, type: !130, scopeLine: 73, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !159, keyInstructions: true)
!159 = !{!160, !161, !162, !163}
!160 = !DILocalVariable(name: "r", arg: 1, scope: !158, file: !15, line: 73, type: !26)
!161 = !DILocalVariable(name: "g", arg: 2, scope: !158, file: !15, line: 73, type: !26)
!162 = !DILocalVariable(name: "b", arg: 3, scope: !158, file: !15, line: 73, type: !26)
!163 = !DILocalVariable(name: "frames", arg: 4, scope: !158, file: !15, line: 73, type: !26)
!164 = !DILocation(line: 0, scope: !158)
!165 = !DILocation(line: 74, column: 5, scope: !158)
!166 = !DILocation(line: 75, column: 22, scope: !158, atomGroup: 1, atomRank: 1)
!167 = !DILocation(line: 76, column: 20, scope: !158, atomGroup: 2, atomRank: 2)
!168 = !DILocation(line: 76, column: 18, scope: !158, atomGroup: 2, atomRank: 1)
!169 = !DILocation(line: 77, column: 20, scope: !158, atomGroup: 3, atomRank: 2)
!170 = !DILocation(line: 77, column: 18, scope: !158, atomGroup: 3, atomRank: 1)
!171 = !DILocation(line: 78, column: 20, scope: !158, atomGroup: 4, atomRank: 2)
!172 = !DILocation(line: 78, column: 18, scope: !158, atomGroup: 4, atomRank: 1)
!173 = !DILocation(line: 79, column: 22, scope: !158, atomGroup: 5, atomRank: 1)
!174 = !DILocation(line: 80, column: 28, scope: !158, atomGroup: 6, atomRank: 2)
!175 = !DILocation(line: 80, column: 21, scope: !158, atomGroup: 6, atomRank: 1)
!176 = !DILocation(line: 81, column: 1, scope: !158, atomGroup: 7, atomRank: 1)
!177 = distinct !DISubprogram(name: "ColorFade_IsInDone", scope: !15, file: !15, line: 84, type: !178, scopeLine: 84, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!178 = !DISubroutineType(types: !179)
!179 = !{!26}
!180 = !DILocation(line: 85, column: 24, scope: !177)
!181 = !DILocation(line: 85, column: 30, scope: !177)
!182 = !DILocation(line: 85, column: 36, scope: !177, atomGroup: 1, atomRank: 2)
!183 = !DILocation(line: 85, column: 5, scope: !177, atomGroup: 1, atomRank: 1)
!184 = distinct !DISubprogram(name: "ColorFade_IsOutDone", scope: !15, file: !15, line: 89, type: !178, scopeLine: 89, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!185 = !DILocation(line: 90, column: 24, scope: !184)
!186 = !DILocation(line: 90, column: 30, scope: !184)
!187 = !DILocation(line: 90, column: 36, scope: !184, atomGroup: 1, atomRank: 2)
!188 = !DILocation(line: 90, column: 5, scope: !184, atomGroup: 1, atomRank: 1)
!189 = distinct !DISubprogram(name: "ColorFade_IsFadingIn", scope: !15, file: !15, line: 94, type: !178, scopeLine: 94, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!190 = !DILocation(line: 95, column: 23, scope: !189)
!191 = !DILocation(line: 95, column: 29, scope: !189, atomGroup: 1, atomRank: 2)
!192 = !DILocation(line: 95, column: 5, scope: !189, atomGroup: 1, atomRank: 1)
!193 = distinct !DISubprogram(name: "ColorFade_IsFadingOut", scope: !15, file: !15, line: 99, type: !178, scopeLine: 99, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!194 = !DILocation(line: 100, column: 24, scope: !193)
!195 = !DILocation(line: 100, column: 30, scope: !193)
!196 = !DILocation(line: 100, column: 36, scope: !193, atomGroup: 1, atomRank: 2)
!197 = !DILocation(line: 100, column: 5, scope: !193, atomGroup: 1, atomRank: 1)
