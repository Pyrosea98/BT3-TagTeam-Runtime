; ModuleID = '/src/src/battle/view_a_c.c'
source_filename = "/src/src/battle/view_a_c.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

@gIconWin = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [6 x i8] c"fl_in\00", align 1, !dbg !14
@.str.1 = private unnamed_addr constant [7 x i8] c"fl_out\00", align 1, !dbg !21

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @IconWin_Init(ptr noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !67 {
  %3 = alloca ptr addrspace(271), align 4, !DIAssignID !76
    #dbg_assign(i1 poison, !75, !DIExpression(), !76, ptr %3, !DIExpression(), !77)
    #dbg_value(ptr %0, !73, !DIExpression(), !77)
    #dbg_value(ptr %1, !74, !DIExpression(), !77)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #5, !dbg !78
    #dbg_assign(ptr addrspace(271) null, !75, !DIExpression(), !79, ptr %3, !DIExpression(), !77)
  %4 = tail call ptr @Heap_Alloc(i32 noundef 72, i32 noundef 32, i32 noundef 0, i32 noundef 2) #6, !dbg !80
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !81
  store ptr addrspace(271) %5, ptr @gIconWin, align 4, !dbg !82
  %6 = tail call ptr @memset(ptr noundef %4, i32 noundef 0, i32 noundef 72) #6, !dbg !83
  %7 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !84
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 4, !dbg !85
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !85
  %10 = and i32 %9, -4, !dbg !86
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 %10, !dbg !87
  store ptr addrspace(271) %11, ptr %3, align 4, !dbg !88, !DIAssignID !89
    #dbg_assign(ptr addrspace(271) %11, !75, !DIExpression(), !89, ptr %3, !DIExpression(), !77)
  %12 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !90
  call void @Res_RelocateOffsets(ptr noundef nonnull %3, ptr noundef %12, ptr noundef %12) #6, !dbg !91
  %13 = load ptr addrspace(271), ptr %3, align 4, !dbg !92
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 16, !dbg !93
  %15 = load ptr addrspace(271), ptr addrspace(271) %14, align 4, !dbg !94
  %16 = load ptr addrspace(271), ptr @gIconWin, align 4, !dbg !95
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 52, !dbg !95
  store ptr addrspace(271) %15, ptr addrspace(271) %17, align 4, !dbg !96
  %18 = load ptr addrspace(271), ptr %3, align 4, !dbg !97
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 16, !dbg !98
  %20 = load ptr addrspace(271), ptr addrspace(271) %19, align 4, !dbg !98
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 64, !dbg !99
  %22 = load ptr addrspace(271), ptr @gIconWin, align 4, !dbg !100
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 48, !dbg !101
  store ptr addrspace(271) %21, ptr addrspace(271) %23, align 4, !dbg !102
  %24 = load ptr addrspace(271), ptr %3, align 4, !dbg !103
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 16, !dbg !104
  %26 = load ptr addrspace(271), ptr addrspace(271) %25, align 4, !dbg !104
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 128, !dbg !105
  %28 = load ptr addrspace(271), ptr @gIconWin, align 4, !dbg !106
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 60, !dbg !106
  store ptr addrspace(271) %27, ptr addrspace(271) %29, align 4, !dbg !107
  %30 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !108
  %31 = load ptr addrspace(271), ptr %30, align 4, !dbg !109
  %32 = load ptr addrspace(271), ptr @gIconWin, align 4, !dbg !110
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 56, !dbg !110
  store ptr addrspace(271) %31, ptr addrspace(271) %33, align 4, !dbg !111
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 64, !dbg !112
  %35 = load ptr addrspace(271), ptr @gIconWin, align 4, !dbg !113
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 64, !dbg !113
  store ptr addrspace(271) %34, ptr addrspace(271) %36, align 4, !dbg !114
  %37 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !115
  %38 = load ptr addrspace(271), ptr @gIconWin, align 4, !dbg !116
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 44, !dbg !117
  store ptr addrspace(271) %37, ptr addrspace(271) %39, align 4, !dbg !118
  %40 = load ptr addrspace(271), ptr @gIconWin, align 4, !dbg !119
  %41 = addrspacecast ptr addrspace(271) %40 to ptr, !dbg !120
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 8, !dbg !121
  %43 = load i32, ptr addrspace(271) %42, align 4, !dbg !121
  %44 = and i32 %43, -4, !dbg !122
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 %44, !dbg !123
  %46 = addrspacecast ptr addrspace(271) %45 to ptr, !dbg !124
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 48, !dbg !125
  %48 = addrspacecast ptr addrspace(271) %47 to ptr, !dbg !126
  call void @Flash_Create(ptr noundef %41, ptr noundef %46, ptr noundef %48) #6, !dbg !127
  %49 = load ptr addrspace(271), ptr @gIconWin, align 4, !dbg !128
  %50 = addrspacecast ptr addrspace(271) %49 to ptr, !dbg !129
  call void @Flash_Play(ptr noundef %50, i32 noundef 1) #6, !dbg !130
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #5, !dbg !131
  ret void, !dbg !132
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !133 dso_local ptr @Heap_Alloc(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !138 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !141 dso_local void @Res_RelocateOffsets(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !144 dso_local void @Flash_Create(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !148 dso_local void @Flash_Play(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @IconWin_Term() local_unnamed_addr #0 !dbg !151 {
  %1 = load ptr addrspace(271), ptr @gIconWin, align 4, !dbg !154
  %2 = addrspacecast ptr addrspace(271) %1 to ptr, !dbg !155
  tail call void @Flash_Destroy(ptr noundef %2) #6, !dbg !156
  %3 = load ptr addrspace(271), ptr @gIconWin, align 4, !dbg !157
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !159
  br i1 %4, label %7, label %5, !dbg !160

5:                                                ; preds = %0
  %6 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !161
  tail call void @Heap_Free(ptr noundef %6) #6, !dbg !163
  store ptr addrspace(271) null, ptr @gIconWin, align 4, !dbg !164
  br label %7, !dbg !165

7:                                                ; preds = %5, %0
  ret void, !dbg !166
}

; Function Attrs: noimplicitfloat
declare !dbg !167 dso_local void @Flash_Destroy(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !170 dso_local void @Heap_Free(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @IconWin_Draw() local_unnamed_addr #0 !dbg !173 {
  %1 = load ptr addrspace(271), ptr @gIconWin, align 4, !dbg !176
  %2 = addrspacecast ptr addrspace(271) %1 to ptr, !dbg !177
  tail call void @Flash_Advance(ptr noundef %2) #6, !dbg !178
    #dbg_value(i32 0, !175, !DIExpression(), !179)
    #dbg_value(i32 poison, !175, !DIExpression(), !179)
  %3 = tail call i32 @Port_TournamentActive() #6, !dbg !180
  %4 = icmp eq i32 %3, 0, !dbg !184
  %5 = load ptr addrspace(271), ptr @gIconWin, align 4, !dbg !185
  %6 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !185
  br i1 %4, label %8, label %7, !dbg !186

7:                                                ; preds = %0
  tail call void @Port_TournamentDraw(ptr noundef %6, ptr noundef null) #6, !dbg !187
  br label %9, !dbg !187

8:                                                ; preds = %0
  tail call void @Flash_Draw(ptr noundef %6) #6, !dbg !188
  br label %9

9:                                                ; preds = %8, %7
    #dbg_value(i32 poison, !175, !DIExpression(), !179)
  ret void, !dbg !189
}

; Function Attrs: noimplicitfloat
declare !dbg !190 dso_local void @Flash_Advance(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !191 dso_local i32 @Port_TournamentActive() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !194 dso_local void @Port_TournamentDraw(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !199 dso_local void @Flash_Draw(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @IconWin_Open() local_unnamed_addr #0 !dbg !200 {
  %1 = load ptr addrspace(271), ptr @gIconWin, align 4, !dbg !201
  %2 = addrspacecast ptr addrspace(271) %1 to ptr, !dbg !202
  tail call void @Flash_GotoLabel(ptr noundef %2, ptr noundef nonnull @.str, i32 noundef 1) #6, !dbg !203
  ret void, !dbg !204
}

; Function Attrs: noimplicitfloat
declare !dbg !205 dso_local void @Flash_GotoLabel(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @IconWin_Close() local_unnamed_addr #0 !dbg !209 {
  %1 = load ptr addrspace(271), ptr @gIconWin, align 4, !dbg !210
  %2 = addrspacecast ptr addrspace(271) %1 to ptr, !dbg !211
  tail call void @Flash_GotoLabel(ptr noundef %2, ptr noundef nonnull @.str.1, i32 noundef 1) #6, !dbg !212
  ret void, !dbg !213
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @IconWin_PortHideWords() local_unnamed_addr #3 !dbg !214 {
  %1 = load ptr addrspace(271), ptr @gIconWin, align 4, !dbg !215
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 64, !dbg !215
  store ptr addrspace(271) null, ptr addrspace(271) %2, align 4, !dbg !216
  %3 = load ptr addrspace(271), ptr @gIconWin, align 4, !dbg !217
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 56, !dbg !217
  store ptr addrspace(271) null, ptr addrspace(271) %4, align 4, !dbg !218
  ret void, !dbg !219
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @IconWin_SetIcon(i32 noundef %0) local_unnamed_addr #4 !dbg !220 {
    #dbg_value(i32 %0, !224, !DIExpression(), !225)
  %2 = load ptr addrspace(271), ptr @gIconWin, align 4, !dbg !226
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 44, !dbg !228
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 4, !dbg !228
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !229
  br i1 %5, label %13, label %6, !dbg !230

6:                                                ; preds = %1
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 16, !dbg !231
  %8 = load ptr addrspace(271), ptr addrspace(271) %7, align 4, !dbg !231
  %9 = shl nsw i32 %0, 6, !dbg !233
  %10 = getelementptr inbounds i8, ptr addrspace(271) %8, i32 %9, !dbg !234
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 64, !dbg !235
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 64, !dbg !236
  store ptr addrspace(271) %11, ptr addrspace(271) %12, align 4, !dbg !237
  br label %13, !dbg !238

13:                                               ; preds = %6, %1
  ret void, !dbg !239
}

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { nounwind }
attributes #6 = { nobuiltin noimplicitfloat nounwind "no-builtins" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!59, !60, !61, !62, !63, !64, !65}
!llvm.ident = !{!66}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "gIconWin", scope: !2, file: !16, line: 25, type: !26, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C89, file: !3, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !13, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/src/src/battle/view_a_c.c", directory: "/src")
!4 = !{!5, !6, !10}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 32)
!7 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !8, line: 14, baseType: !9)
!8 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!9 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!10 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !11, size: 32)
!11 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !8, line: 18, baseType: !12)
!12 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!13 = !{!0, !14, !21}
!14 = !DIGlobalVariableExpression(var: !15, expr: !DIExpression())
!15 = distinct !DIGlobalVariable(scope: null, file: !16, line: 73, type: !17, isLocal: true, isDefinition: true)
!16 = !DIFile(filename: "src/battle/view_a_c.c", directory: "/src")
!17 = !DICompositeType(tag: DW_TAG_array_type, baseType: !18, size: 48, elements: !19)
!18 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!19 = !{!20}
!20 = !DISubrange(count: 6)
!21 = !DIGlobalVariableExpression(var: !22, expr: !DIExpression())
!22 = distinct !DIGlobalVariable(scope: null, file: !16, line: 78, type: !23, isLocal: true, isDefinition: true)
!23 = !DICompositeType(tag: DW_TAG_array_type, baseType: !18, size: 56, elements: !24)
!24 = !{!25}
!25 = !DISubrange(count: 7)
!26 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !27, size: 32)
!27 = !DIDerivedType(tag: DW_TAG_typedef, name: "IconWin", file: !28, line: 166, baseType: !29)
!28 = !DIFile(filename: "include/battle/view_a.h", directory: "/src")
!29 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "IconWin", file: !28, line: 161, size: 576, elements: !30)
!30 = !{!31, !44, !54, !58}
!31 = !DIDerivedType(tag: DW_TAG_member, name: "flash", scope: !29, file: !28, line: 162, baseType: !32, size: 352)
!32 = !DIDerivedType(tag: DW_TAG_typedef, name: "Flash", file: !28, line: 30, baseType: !33)
!33 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Flash", file: !28, line: 26, size: 352, elements: !34)
!34 = !{!35, !41, !42}
!35 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !33, file: !28, line: 27, baseType: !36, size: 96)
!36 = !DICompositeType(tag: DW_TAG_array_type, baseType: !37, size: 96, elements: !39)
!37 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !8, line: 17, baseType: !38)
!38 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!39 = !{!40}
!40 = !DISubrange(count: 3)
!41 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !33, file: !28, line: 28, baseType: !37, size: 32, offset: 96)
!42 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !33, file: !28, line: 29, baseType: !43, size: 224, offset: 128)
!43 = !DICompositeType(tag: DW_TAG_array_type, baseType: !37, size: 224, elements: !24)
!44 = !DIDerivedType(tag: DW_TAG_member, name: "icons", scope: !29, file: !28, line: 163, baseType: !45, size: 32, offset: 352)
!45 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !46, size: 32)
!46 = !DIDerivedType(tag: DW_TAG_typedef, name: "FlashTexRes", file: !28, line: 55, baseType: !47)
!47 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "FlashTexRes", file: !28, line: 52, size: 160, elements: !48)
!48 = !{!49, !53}
!49 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !47, file: !28, line: 53, baseType: !50, size: 128)
!50 = !DICompositeType(tag: DW_TAG_array_type, baseType: !37, size: 128, elements: !51)
!51 = !{!52}
!52 = !DISubrange(count: 4)
!53 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !47, file: !28, line: 54, baseType: !6, size: 32, offset: 128)
!54 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !29, file: !28, line: 164, baseType: !55, size: 160, offset: 384)
!55 = !DICompositeType(tag: DW_TAG_array_type, baseType: !6, size: 160, elements: !56)
!56 = !{!57}
!57 = !DISubrange(count: 5)
!58 = !DIDerivedType(tag: DW_TAG_member, name: "unk44", scope: !29, file: !28, line: 165, baseType: !37, size: 32, offset: 544)
!59 = !{i32 7, !"Dwarf Version", i32 4}
!60 = !{i32 2, !"Debug Info Version", i32 3}
!61 = !{i32 1, !"wchar_size", i32 2}
!62 = !{i32 8, !"PIC Level", i32 2}
!63 = !{i32 7, !"uwtable", i32 2}
!64 = !{i32 1, !"MaxTLSAlign", i32 65536}
!65 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!66 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!67 = distinct !DISubprogram(name: "IconWin_Init", scope: !16, file: !16, line: 28, type: !68, scopeLine: 28, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !72, keyInstructions: true)
!68 = !DISubroutineType(types: !69)
!69 = !{null, !70, !71}
!70 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !11, size: 64)
!71 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !46, size: 64)
!72 = !{!73, !74, !75}
!73 = !DILocalVariable(name: "pack", arg: 1, scope: !67, file: !16, line: 28, type: !70)
!74 = !DILocalVariable(name: "icons", arg: 2, scope: !67, file: !16, line: 28, type: !71)
!75 = !DILocalVariable(name: "res", scope: !67, file: !16, line: 29, type: !45)
!76 = distinct !DIAssignID()
!77 = !DILocation(line: 0, scope: !67)
!78 = !DILocation(line: 29, column: 5, scope: !67)
!79 = distinct !DIAssignID()
!80 = !DILocation(line: 31, column: 16, scope: !67, atomGroup: 2, atomRank: 3)
!81 = !DILocation(line: 31, column: 16, scope: !67, atomGroup: 2, atomRank: 2)
!82 = !DILocation(line: 31, column: 14, scope: !67, atomGroup: 2, atomRank: 1)
!83 = !DILocation(line: 32, column: 5, scope: !67)
!84 = !DILocation(line: 34, column: 37, scope: !67)
!85 = !DILocation(line: 34, column: 70, scope: !67)
!86 = !DILocation(line: 34, column: 111, scope: !67)
!87 = !DILocation(line: 34, column: 66, scope: !67, atomGroup: 3, atomRank: 2)
!88 = !DILocation(line: 34, column: 9, scope: !67, atomGroup: 3, atomRank: 1)
!89 = distinct !DIAssignID()
!90 = !DILocation(line: 35, column: 31, scope: !67)
!91 = !DILocation(line: 35, column: 5, scope: !67)
!92 = !DILocation(line: 36, column: 24, scope: !67)
!93 = !DILocation(line: 36, column: 29, scope: !67)
!94 = !DILocation(line: 36, column: 29, scope: !67, atomGroup: 4, atomRank: 2)
!95 = !DILocation(line: 36, column: 5, scope: !67)
!96 = !DILocation(line: 36, column: 22, scope: !67, atomGroup: 4, atomRank: 1)
!97 = !DILocation(line: 37, column: 24, scope: !67)
!98 = !DILocation(line: 37, column: 29, scope: !67)
!99 = !DILocation(line: 37, column: 33, scope: !67, atomGroup: 5, atomRank: 2)
!100 = !DILocation(line: 37, column: 5, scope: !67)
!101 = !DILocation(line: 37, column: 15, scope: !67)
!102 = !DILocation(line: 37, column: 22, scope: !67, atomGroup: 5, atomRank: 1)
!103 = !DILocation(line: 38, column: 24, scope: !67)
!104 = !DILocation(line: 38, column: 29, scope: !67)
!105 = !DILocation(line: 38, column: 33, scope: !67, atomGroup: 6, atomRank: 2)
!106 = !DILocation(line: 38, column: 5, scope: !67)
!107 = !DILocation(line: 38, column: 22, scope: !67, atomGroup: 6, atomRank: 1)
!108 = !DILocation(line: 39, column: 31, scope: !67)
!109 = !DILocation(line: 39, column: 31, scope: !67, atomGroup: 7, atomRank: 2)
!110 = !DILocation(line: 39, column: 5, scope: !67)
!111 = !DILocation(line: 39, column: 22, scope: !67, atomGroup: 7, atomRank: 1)
!112 = !DILocation(line: 40, column: 35, scope: !67, atomGroup: 8, atomRank: 2)
!113 = !DILocation(line: 40, column: 5, scope: !67)
!114 = !DILocation(line: 40, column: 22, scope: !67, atomGroup: 8, atomRank: 1)
!115 = !DILocation(line: 41, column: 23, scope: !67, atomGroup: 9, atomRank: 2)
!116 = !DILocation(line: 41, column: 5, scope: !67)
!117 = !DILocation(line: 41, column: 15, scope: !67)
!118 = !DILocation(line: 41, column: 21, scope: !67, atomGroup: 9, atomRank: 1)
!119 = !DILocation(line: 43, column: 19, scope: !67)
!120 = !DILocation(line: 43, column: 18, scope: !67)
!121 = !DILocation(line: 43, column: 95, scope: !67)
!122 = !DILocation(line: 43, column: 136, scope: !67)
!123 = !DILocation(line: 43, column: 91, scope: !67)
!124 = !DILocation(line: 43, column: 36, scope: !67)
!125 = !DILocation(line: 43, column: 155, scope: !67)
!126 = !DILocation(line: 43, column: 145, scope: !67)
!127 = !DILocation(line: 43, column: 5, scope: !67)
!128 = !DILocation(line: 44, column: 17, scope: !67)
!129 = !DILocation(line: 44, column: 16, scope: !67)
!130 = !DILocation(line: 44, column: 5, scope: !67)
!131 = !DILocation(line: 45, column: 1, scope: !67)
!132 = !DILocation(line: 45, column: 1, scope: !67, atomGroup: 10, atomRank: 1)
!133 = !DISubprogram(name: "Heap_Alloc", scope: !134, file: !134, line: 23, type: !135, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!134 = !DIFile(filename: "include/sys/heap.h", directory: "/src")
!135 = !DISubroutineType(types: !136)
!136 = !{!137, !37, !11, !37, !37}
!137 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!138 = !DISubprogram(name: "memset", scope: !16, file: !16, line: 14, type: !139, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!139 = !DISubroutineType(types: !140)
!140 = !{!137, !137, !37, !11}
!141 = !DISubprogram(name: "Res_RelocateOffsets", scope: !16, file: !16, line: 16, type: !142, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!142 = !DISubroutineType(types: !143)
!143 = !{null, !137, !137, !137}
!144 = !DISubprogram(name: "Flash_Create", scope: !16, file: !16, line: 17, type: !145, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!145 = !DISubroutineType(types: !146)
!146 = !{null, !147, !137, !137}
!147 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !32, size: 64)
!148 = !DISubprogram(name: "Flash_Play", scope: !16, file: !16, line: 21, type: !149, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!149 = !DISubroutineType(types: !150)
!150 = !{null, !147, !37}
!151 = distinct !DISubprogram(name: "IconWin_Term", scope: !16, file: !16, line: 48, type: !152, scopeLine: 48, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!152 = !DISubroutineType(types: !153)
!153 = !{null}
!154 = !DILocation(line: 49, column: 20, scope: !151)
!155 = !DILocation(line: 49, column: 19, scope: !151)
!156 = !DILocation(line: 49, column: 5, scope: !151)
!157 = !DILocation(line: 50, column: 9, scope: !158)
!158 = distinct !DILexicalBlock(scope: !151, file: !16, line: 50, column: 9)
!159 = !DILocation(line: 50, column: 18, scope: !158, atomGroup: 1, atomRank: 2)
!160 = !DILocation(line: 50, column: 18, scope: !158, atomGroup: 1, atomRank: 1)
!161 = !DILocation(line: 51, column: 19, scope: !162)
!162 = distinct !DILexicalBlock(scope: !158, file: !16, line: 50, column: 24)
!163 = !DILocation(line: 51, column: 9, scope: !162)
!164 = !DILocation(line: 52, column: 18, scope: !162, atomGroup: 2, atomRank: 1)
!165 = !DILocation(line: 53, column: 5, scope: !162)
!166 = !DILocation(line: 54, column: 1, scope: !151, atomGroup: 3, atomRank: 1)
!167 = !DISubprogram(name: "Flash_Destroy", scope: !16, file: !16, line: 18, type: !168, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!168 = !DISubroutineType(types: !169)
!169 = !{null, !147}
!170 = !DISubprogram(name: "Heap_Free", scope: !134, file: !134, line: 24, type: !171, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!171 = !DISubroutineType(types: !172)
!172 = !{null, !137}
!173 = distinct !DISubprogram(name: "IconWin_Draw", scope: !16, file: !16, line: 57, type: !152, scopeLine: 57, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !174, keyInstructions: true)
!174 = !{!175}
!175 = !DILocalVariable(name: "i", scope: !173, file: !16, line: 58, type: !37)
!176 = !DILocation(line: 60, column: 20, scope: !173)
!177 = !DILocation(line: 60, column: 19, scope: !173)
!178 = !DILocation(line: 60, column: 5, scope: !173)
!179 = !DILocation(line: 0, scope: !173)
!180 = !DILocation(line: 64, column: 12, scope: !181)
!181 = distinct !DILexicalBlock(scope: !182, file: !16, line: 64, column: 12)
!182 = distinct !DILexicalBlock(scope: !183, file: !16, line: 62, column: 29)
!183 = distinct !DILexicalBlock(scope: !173, file: !16, line: 62, column: 5)
!184 = !DILocation(line: 64, column: 12, scope: !181, atomGroup: 4, atomRank: 2)
!185 = !DILocation(line: 0, scope: !181)
!186 = !DILocation(line: 64, column: 12, scope: !181, atomGroup: 4, atomRank: 1)
!187 = !DILocation(line: 64, column: 37, scope: !181)
!188 = !DILocation(line: 67, column: 9, scope: !181)
!189 = !DILocation(line: 69, column: 1, scope: !173, atomGroup: 7, atomRank: 1)
!190 = !DISubprogram(name: "Flash_Advance", scope: !16, file: !16, line: 19, type: !168, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!191 = !DISubprogram(name: "Port_TournamentActive", scope: !16, file: !16, line: 3, type: !192, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!192 = !DISubroutineType(types: !193)
!193 = !{!38}
!194 = !DISubprogram(name: "Port_TournamentDraw", scope: !16, file: !16, line: 4, type: !195, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!195 = !DISubroutineType(types: !196)
!196 = !{null, !137, !197}
!197 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !198, size: 64)
!198 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !18)
!199 = !DISubprogram(name: "Flash_Draw", scope: !16, file: !16, line: 20, type: !168, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!200 = distinct !DISubprogram(name: "IconWin_Open", scope: !16, file: !16, line: 72, type: !152, scopeLine: 72, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!201 = !DILocation(line: 73, column: 22, scope: !200)
!202 = !DILocation(line: 73, column: 21, scope: !200)
!203 = !DILocation(line: 73, column: 5, scope: !200)
!204 = !DILocation(line: 74, column: 1, scope: !200, atomGroup: 1, atomRank: 1)
!205 = !DISubprogram(name: "Flash_GotoLabel", scope: !16, file: !16, line: 22, type: !206, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!206 = !DISubroutineType(types: !207)
!207 = !{null, !147, !208, !37}
!208 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !18, size: 64)
!209 = distinct !DISubprogram(name: "IconWin_Close", scope: !16, file: !16, line: 77, type: !152, scopeLine: 77, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!210 = !DILocation(line: 78, column: 22, scope: !209)
!211 = !DILocation(line: 78, column: 21, scope: !209)
!212 = !DILocation(line: 78, column: 5, scope: !209)
!213 = !DILocation(line: 79, column: 1, scope: !209, atomGroup: 1, atomRank: 1)
!214 = distinct !DISubprogram(name: "IconWin_PortHideWords", scope: !16, file: !16, line: 86, type: !152, scopeLine: 86, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!215 = !DILocation(line: 87, column: 5, scope: !214)
!216 = !DILocation(line: 87, column: 22, scope: !214, atomGroup: 1, atomRank: 1)
!217 = !DILocation(line: 88, column: 5, scope: !214)
!218 = !DILocation(line: 88, column: 22, scope: !214, atomGroup: 2, atomRank: 1)
!219 = !DILocation(line: 89, column: 1, scope: !214, atomGroup: 3, atomRank: 1)
!220 = distinct !DISubprogram(name: "IconWin_SetIcon", scope: !16, file: !16, line: 92, type: !221, scopeLine: 92, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !223, keyInstructions: true)
!221 = !DISubroutineType(types: !222)
!222 = !{null, !37}
!223 = !{!224}
!224 = !DILocalVariable(name: "icon", arg: 1, scope: !220, file: !16, line: 92, type: !37)
!225 = !DILocation(line: 0, scope: !220)
!226 = !DILocation(line: 93, column: 9, scope: !227)
!227 = distinct !DILexicalBlock(scope: !220, file: !16, line: 93, column: 9)
!228 = !DILocation(line: 93, column: 19, scope: !227)
!229 = !DILocation(line: 93, column: 25, scope: !227, atomGroup: 1, atomRank: 2)
!230 = !DILocation(line: 93, column: 25, scope: !227, atomGroup: 1, atomRank: 1)
!231 = !DILocation(line: 94, column: 45, scope: !232)
!232 = distinct !DILexicalBlock(scope: !227, file: !16, line: 93, column: 31)
!233 = !DILocation(line: 94, column: 56, scope: !232)
!234 = !DILocation(line: 94, column: 49, scope: !232)
!235 = !DILocation(line: 94, column: 63, scope: !232, atomGroup: 2, atomRank: 2)
!236 = !DILocation(line: 94, column: 9, scope: !232)
!237 = !DILocation(line: 94, column: 26, scope: !232, atomGroup: 2, atomRank: 1)
!238 = !DILocation(line: 95, column: 5, scope: !232)
!239 = !DILocation(line: 96, column: 1, scope: !220, atomGroup: 3, atomRank: 1)
