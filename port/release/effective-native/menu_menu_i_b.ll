; ModuleID = '/src/src/menu/menu_i_b.c'
source_filename = "/src/src/menu/menu_i_b.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

@gBootCard = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@gMenuArc0 = external local_unnamed_addr global i32, align 4

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @BootCard_OnFlowDone() #0 !dbg !34 {
  %1 = load ptr addrspace(271), ptr @gBootCard, align 4, !dbg !37
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 8, !dbg !38
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !39
  %4 = or i32 %3, 1, !dbg !40
  store i32 %4, ptr addrspace(271) %2, align 4, !dbg !41
  %5 = load ptr addrspace(271), ptr @gBootCard, align 4, !dbg !42
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 8, !dbg !43
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !44
  %8 = or i32 %7, 2, !dbg !45
  store i32 %8, ptr addrspace(271) %6, align 4, !dbg !46
  %9 = load ptr addrspace(271), ptr @gBootCard, align 4, !dbg !47
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 12, !dbg !48
  store i32 15, ptr addrspace(271) %10, align 4, !dbg !49
  ret void, !dbg !50
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BootCard_Init(i32 noundef %0) local_unnamed_addr #1 !dbg !51 {
    #dbg_value(i32 %0, !55, !DIExpression(), !56)
  %2 = tail call ptr @Heap_Alloc(i32 noundef 20, i32 noundef 32, i32 noundef 0, i32 noundef 2) #3, !dbg !57
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !58
  store ptr addrspace(271) %3, ptr @gBootCard, align 4, !dbg !59
  %4 = tail call ptr @memset(ptr noundef %2, i32 noundef 0, i32 noundef 20) #3, !dbg !60
  %5 = load ptr addrspace(271), ptr @gMenuArc0, align 4, !dbg !61
  %6 = getelementptr inbounds i32, ptr addrspace(271) %5, i32 %0, !dbg !62
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !62
  %8 = and i32 %7, -4, !dbg !63
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 %8, !dbg !64
  %10 = load ptr addrspace(271), ptr @gBootCard, align 4, !dbg !65
  store ptr addrspace(271) %9, ptr addrspace(271) %10, align 4, !dbg !66
  %11 = load ptr addrspace(271), ptr @gBootCard, align 4, !dbg !67
  %12 = load ptr addrspace(271), ptr addrspace(271) %11, align 4, !dbg !68
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !67
  %14 = tail call ptr @Sprite_Unpack(ptr noundef %13, ptr noundef null, ptr noundef null) #3, !dbg !69
  %15 = addrspacecast ptr %14 to ptr addrspace(271), !dbg !70
  %16 = load ptr addrspace(271), ptr @gBootCard, align 4, !dbg !71
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 4, !dbg !72
  store ptr addrspace(271) %15, ptr addrspace(271) %17, align 4, !dbg !73
  %18 = load ptr addrspace(271), ptr @gBootCard, align 4, !dbg !74
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 4, !dbg !75
  %20 = load ptr addrspace(271), ptr addrspace(271) %19, align 4, !dbg !75
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 4, !dbg !76
  %22 = load i32, ptr addrspace(271) %21, align 4, !dbg !76
  %23 = and i32 %22, -4, !dbg !77
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 %23, !dbg !78
  %25 = addrspacecast ptr addrspace(271) %24 to ptr, !dbg !79
  tail call void @Dialog_Init(ptr noundef %25, ptr noundef null, i32 noundef 0) #3, !dbg !80
  tail call void @McFlow_Init(i32 noundef 1) #3, !dbg !81
  tail call void @McFlow_SetDoneCb(i32 noundef 0, ptr noundef nonnull @BootCard_OnFlowDone, ptr noundef null) #3, !dbg !82
  tail call void @McFlow_SetDoneCb(i32 noundef 1, ptr noundef nonnull @BootCard_OnFlowDone, ptr noundef null) #3, !dbg !83
  ret void, !dbg !84
}

; Function Attrs: noimplicitfloat
declare !dbg !85 dso_local ptr @Heap_Alloc(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !90 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !93 dso_local ptr @Sprite_Unpack(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !97 dso_local void @Dialog_Init(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !100 dso_local void @McFlow_Init(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !101 dso_local void @McFlow_SetDoneCb(i32 noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BootCard_Term() local_unnamed_addr #1 !dbg !104 {
  tail call void @Dialog_Term() #3, !dbg !105
  tail call void @McFlow_Term() #3, !dbg !106
  %1 = load ptr addrspace(271), ptr @gBootCard, align 4, !dbg !107
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 4, !dbg !109
  %3 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !109
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !110
  br i1 %4, label %10, label %5, !dbg !111

5:                                                ; preds = %0
  %6 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !112
  tail call void @Heap_Free(ptr noundef %6) #3, !dbg !114
  %7 = load ptr addrspace(271), ptr @gBootCard, align 4, !dbg !115
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 4, !dbg !116
  store ptr addrspace(271) null, ptr addrspace(271) %8, align 4, !dbg !117
  %9 = load ptr addrspace(271), ptr @gBootCard, align 4, !dbg !118
  br label %10, !dbg !120

10:                                               ; preds = %5, %0
  %11 = phi ptr addrspace(271) [ %9, %5 ], [ %1, %0 ], !dbg !118
  %12 = icmp eq ptr addrspace(271) %11, null, !dbg !121
  br i1 %12, label %15, label %13, !dbg !122

13:                                               ; preds = %10
  %14 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !123
  tail call void @Heap_Free(ptr noundef %14) #3, !dbg !125
  store ptr addrspace(271) null, ptr @gBootCard, align 4, !dbg !126
  br label %15, !dbg !127

15:                                               ; preds = %13, %10
  ret void, !dbg !128
}

; Function Attrs: noimplicitfloat
declare !dbg !129 dso_local void @Dialog_Term() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !130 dso_local void @McFlow_Term() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !131 dso_local void @Heap_Free(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef i32 @BootCard_Run(i32 noundef %0) local_unnamed_addr #1 !dbg !134 {
    #dbg_value(i32 %0, !138, !DIExpression(), !139)
  tail call void @BootCard_Init(i32 noundef %0) #4, !dbg !140
  tail call void @ColorFade_StartIn(i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 20) #3, !dbg !141
  br label %2, !dbg !142

2:                                                ; preds = %28, %1
  tail call void @Gfx_BeginFrame() #3, !dbg !143
  tail call void @Pad_Update() #3, !dbg !145
  tail call void @Snd_Update() #3, !dbg !146
  tail call void @ColorFade_Update() #3, !dbg !147
  %3 = tail call i32 @McFlow_Update() #3, !dbg !148
  %4 = load ptr addrspace(271), ptr @gBootCard, align 4, !dbg !149
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 16, !dbg !150
  store i32 %3, ptr addrspace(271) %5, align 4, !dbg !151
  tail call void @ColorFade_Draw() #3, !dbg !152
  tail call void @Gfx_EndFrame(i32 noundef 1) #3, !dbg !153
  tail call void @Dma_Flush() #3, !dbg !154
  tail call void @File_Stub264D90() #3, !dbg !155
  %6 = tail call i32 @ColorFade_IsInDone() #3, !dbg !156
  %7 = icmp eq i32 %6, 0, !dbg !158
  br i1 %7, label %16, label %8, !dbg !159

8:                                                ; preds = %2
  %9 = load ptr addrspace(271), ptr @gBootCard, align 4, !dbg !160
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 8, !dbg !163
  %11 = load i32, ptr addrspace(271) %10, align 4, !dbg !163
  %12 = and i32 %11, 8, !dbg !164
  %13 = icmp eq i32 %12, 0, !dbg !165
  br i1 %13, label %14, label %16, !dbg !166

14:                                               ; preds = %8
  %15 = or disjoint i32 %11, 8, !dbg !167
  store i32 %15, ptr addrspace(271) %10, align 4, !dbg !169
  tail call void @McFlow_Start(i32 noundef 2) #3, !dbg !170
  br label %16, !dbg !171

16:                                               ; preds = %8, %14, %2
  %17 = tail call i32 @ColorFade_IsFadingOut() #3, !dbg !172
  %18 = icmp eq i32 %17, 0, !dbg !174
  br i1 %18, label %19, label %28, !dbg !175

19:                                               ; preds = %16
  %20 = tail call i32 @ColorFade_IsOutDone() #3, !dbg !176
  %21 = icmp eq i32 %20, 0, !dbg !178
  br i1 %21, label %22, label %35, !dbg !179

22:                                               ; preds = %19
  %23 = load ptr addrspace(271), ptr @gBootCard, align 4, !dbg !180
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 8, !dbg !182
  %25 = load i32, ptr addrspace(271) %24, align 4, !dbg !182
  %26 = and i32 %25, 2, !dbg !183
  %27 = icmp eq i32 %26, 0, !dbg !184
  br i1 %27, label %28, label %29, !dbg !185

28:                                               ; preds = %22, %34, %29, %16
  br label %2, !dbg !143

29:                                               ; preds = %22
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 12, !dbg !186
  %31 = load i32, ptr addrspace(271) %30, align 4, !dbg !189
  %32 = add nsw i32 %31, -1, !dbg !190
  store i32 %32, ptr addrspace(271) %30, align 4, !dbg !191
  %33 = icmp eq i32 %31, 0, !dbg !192
  br i1 %33, label %34, label %28, !dbg !193

34:                                               ; preds = %29
  tail call void @ColorFade_StartOut(i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 20) #3, !dbg !194
  br label %28, !dbg !196

35:                                               ; preds = %19
  %36 = tail call i32 @sceGsSyncPath(i32 noundef 0, i16 noundef 0) #3, !dbg !197
  tail call void @Dialog_Term() #3, !dbg !198
  tail call void @McFlow_Term() #3, !dbg !200
  %37 = load ptr addrspace(271), ptr @gBootCard, align 4, !dbg !201
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 4, !dbg !202
  %39 = load ptr addrspace(271), ptr addrspace(271) %38, align 4, !dbg !202
  %40 = icmp eq ptr addrspace(271) %39, null, !dbg !203
  br i1 %40, label %46, label %41, !dbg !204

41:                                               ; preds = %35
  %42 = addrspacecast ptr addrspace(271) %39 to ptr, !dbg !205
  tail call void @Heap_Free(ptr noundef %42) #3, !dbg !206
  %43 = load ptr addrspace(271), ptr @gBootCard, align 4, !dbg !207
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 4, !dbg !208
  store ptr addrspace(271) null, ptr addrspace(271) %44, align 4, !dbg !209
  %45 = load ptr addrspace(271), ptr @gBootCard, align 4, !dbg !210
  br label %46, !dbg !211

46:                                               ; preds = %41, %35
  %47 = phi ptr addrspace(271) [ %45, %41 ], [ %37, %35 ], !dbg !210
  %48 = icmp eq ptr addrspace(271) %47, null, !dbg !212
  br i1 %48, label %51, label %49, !dbg !213

49:                                               ; preds = %46
  %50 = addrspacecast ptr addrspace(271) %47 to ptr, !dbg !214
  tail call void @Heap_Free(ptr noundef %50) #3, !dbg !215
  store ptr addrspace(271) null, ptr @gBootCard, align 4, !dbg !216
  br label %51, !dbg !217

51:                                               ; preds = %46, %49
  tail call void @Dma_ResetBuffers() #3, !dbg !218
  ret i32 1, !dbg !219
}

; Function Attrs: noimplicitfloat
declare !dbg !220 dso_local void @ColorFade_StartIn(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !223 dso_local void @Gfx_BeginFrame() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !224 dso_local void @Pad_Update() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !225 dso_local void @Snd_Update() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !226 dso_local void @ColorFade_Update() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !227 dso_local i32 @McFlow_Update() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !230 dso_local void @ColorFade_Draw() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !231 dso_local void @Gfx_EndFrame(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !232 dso_local void @Dma_Flush() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !233 dso_local void @File_Stub264D90() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !234 dso_local i32 @ColorFade_IsInDone() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !235 dso_local void @McFlow_Start(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !236 dso_local i32 @ColorFade_IsFadingOut() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !237 dso_local i32 @ColorFade_IsOutDone() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !238 dso_local void @ColorFade_StartOut(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !239 dso_local i32 @sceGsSyncPath(i32 noundef, i16 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !244 dso_local void @Dma_ResetBuffers() local_unnamed_addr #2

attributes #0 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #4 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!26, !27, !28, !29, !30, !31, !32}
!llvm.ident = !{!33}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "gBootCard", scope: !2, file: !13, line: 4, type: !14, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C89, file: !3, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !12, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/src/src/menu/menu_i_b.c", directory: "/src")
!4 = !{!5, !9}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !6, size: 32)
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !7, line: 18, baseType: !8)
!7 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!8 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!9 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !10, size: 32)
!10 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !7, line: 14, baseType: !11)
!11 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!12 = !{!0}
!13 = !DIFile(filename: "src/menu/menu_i_b.c", directory: "/src")
!14 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !15, size: 32)
!15 = !DIDerivedType(tag: DW_TAG_typedef, name: "BootCard", file: !16, line: 243, baseType: !17)
!16 = !DIFile(filename: "include/menu/menu_i.h", directory: "/src")
!17 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BootCard", file: !16, line: 237, size: 160, elements: !18)
!18 = !{!19, !20, !21, !24, !25}
!19 = !DIDerivedType(tag: DW_TAG_member, name: "pack", scope: !17, file: !16, line: 238, baseType: !5, size: 32)
!20 = !DIDerivedType(tag: DW_TAG_member, name: "res", scope: !17, file: !16, line: 239, baseType: !5, size: 32, offset: 32)
!21 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !17, file: !16, line: 240, baseType: !22, size: 32, offset: 64)
!22 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !7, line: 17, baseType: !23)
!23 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!24 = !DIDerivedType(tag: DW_TAG_member, name: "timer", scope: !17, file: !16, line: 241, baseType: !22, size: 32, offset: 96)
!25 = !DIDerivedType(tag: DW_TAG_member, name: "mcState", scope: !17, file: !16, line: 242, baseType: !22, size: 32, offset: 128)
!26 = !{i32 7, !"Dwarf Version", i32 4}
!27 = !{i32 2, !"Debug Info Version", i32 3}
!28 = !{i32 1, !"wchar_size", i32 2}
!29 = !{i32 8, !"PIC Level", i32 2}
!30 = !{i32 7, !"uwtable", i32 2}
!31 = !{i32 1, !"MaxTLSAlign", i32 65536}
!32 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!33 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!34 = distinct !DISubprogram(name: "BootCard_OnFlowDone", scope: !13, file: !13, line: 13, type: !35, scopeLine: 13, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!35 = !DISubroutineType(types: !36)
!36 = !{null}
!37 = !DILocation(line: 14, column: 5, scope: !34)
!38 = !DILocation(line: 14, column: 16, scope: !34)
!39 = !DILocation(line: 14, column: 22, scope: !34)
!40 = !DILocation(line: 14, column: 22, scope: !34, atomGroup: 1, atomRank: 2)
!41 = !DILocation(line: 14, column: 22, scope: !34, atomGroup: 1, atomRank: 1)
!42 = !DILocation(line: 15, column: 5, scope: !34)
!43 = !DILocation(line: 15, column: 16, scope: !34)
!44 = !DILocation(line: 15, column: 22, scope: !34)
!45 = !DILocation(line: 15, column: 22, scope: !34, atomGroup: 2, atomRank: 2)
!46 = !DILocation(line: 15, column: 22, scope: !34, atomGroup: 2, atomRank: 1)
!47 = !DILocation(line: 16, column: 5, scope: !34)
!48 = !DILocation(line: 16, column: 16, scope: !34)
!49 = !DILocation(line: 16, column: 22, scope: !34, atomGroup: 3, atomRank: 1)
!50 = !DILocation(line: 17, column: 1, scope: !34, atomGroup: 4, atomRank: 1)
!51 = distinct !DISubprogram(name: "BootCard_Init", scope: !13, file: !13, line: 20, type: !52, scopeLine: 20, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !54, keyInstructions: true)
!52 = !DISubroutineType(types: !53)
!53 = !{null, !22}
!54 = !{!55}
!55 = !DILocalVariable(name: "section", arg: 1, scope: !51, file: !13, line: 20, type: !22)
!56 = !DILocation(line: 0, scope: !51)
!57 = !DILocation(line: 21, column: 17, scope: !51, atomGroup: 1, atomRank: 3)
!58 = !DILocation(line: 21, column: 17, scope: !51, atomGroup: 1, atomRank: 2)
!59 = !DILocation(line: 21, column: 15, scope: !51, atomGroup: 1, atomRank: 1)
!60 = !DILocation(line: 22, column: 5, scope: !51)
!61 = !DILocation(line: 23, column: 70, scope: !51)
!62 = !DILocation(line: 23, column: 85, scope: !51)
!63 = !DILocation(line: 23, column: 137, scope: !51)
!64 = !DILocation(line: 23, column: 81, scope: !51, atomGroup: 2, atomRank: 2)
!65 = !DILocation(line: 23, column: 5, scope: !51)
!66 = !DILocation(line: 23, column: 21, scope: !51, atomGroup: 2, atomRank: 1)
!67 = !DILocation(line: 24, column: 36, scope: !51)
!68 = !DILocation(line: 24, column: 47, scope: !51)
!69 = !DILocation(line: 24, column: 22, scope: !51, atomGroup: 3, atomRank: 3)
!70 = !DILocation(line: 24, column: 22, scope: !51, atomGroup: 3, atomRank: 2)
!71 = !DILocation(line: 24, column: 5, scope: !51)
!72 = !DILocation(line: 24, column: 16, scope: !51)
!73 = !DILocation(line: 24, column: 20, scope: !51, atomGroup: 3, atomRank: 1)
!74 = !DILocation(line: 25, column: 41, scope: !51)
!75 = !DILocation(line: 25, column: 52, scope: !51)
!76 = !DILocation(line: 25, column: 61, scope: !51)
!77 = !DILocation(line: 25, column: 112, scope: !51)
!78 = !DILocation(line: 25, column: 57, scope: !51)
!79 = !DILocation(line: 25, column: 17, scope: !51)
!80 = !DILocation(line: 25, column: 5, scope: !51)
!81 = !DILocation(line: 26, column: 5, scope: !51)
!82 = !DILocation(line: 27, column: 5, scope: !51)
!83 = !DILocation(line: 28, column: 5, scope: !51)
!84 = !DILocation(line: 29, column: 1, scope: !51, atomGroup: 4, atomRank: 1)
!85 = !DISubprogram(name: "Heap_Alloc", scope: !86, file: !86, line: 90, type: !87, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!86 = !DIFile(filename: "include/menu/menu_a.h", directory: "/src")
!87 = !DISubroutineType(types: !88)
!88 = !{!89, !22, !6, !22, !22}
!89 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!90 = !DISubprogram(name: "memset", scope: !86, file: !86, line: 88, type: !91, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!91 = !DISubroutineType(types: !92)
!92 = !{!89, !89, !22, !6}
!93 = !DISubprogram(name: "Sprite_Unpack", scope: !86, file: !86, line: 92, type: !94, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!94 = !DISubroutineType(types: !95)
!95 = !{!89, !89, !89, !96}
!96 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !22, size: 64)
!97 = !DISubprogram(name: "Dialog_Init", scope: !86, file: !86, line: 148, type: !98, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!98 = !DISubroutineType(types: !99)
!99 = !{null, !89, !89, !22}
!100 = !DISubprogram(name: "McFlow_Init", scope: !86, file: !86, line: 150, type: !52, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!101 = !DISubprogram(name: "McFlow_SetDoneCb", scope: !86, file: !86, line: 154, type: !102, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!102 = !DISubroutineType(types: !103)
!103 = !{null, !22, !89, !89}
!104 = distinct !DISubprogram(name: "BootCard_Term", scope: !13, file: !13, line: 32, type: !35, scopeLine: 32, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!105 = !DILocation(line: 33, column: 5, scope: !104)
!106 = !DILocation(line: 34, column: 5, scope: !104)
!107 = !DILocation(line: 35, column: 9, scope: !108)
!108 = distinct !DILexicalBlock(scope: !104, file: !13, line: 35, column: 9)
!109 = !DILocation(line: 35, column: 20, scope: !108)
!110 = !DILocation(line: 35, column: 24, scope: !108, atomGroup: 1, atomRank: 2)
!111 = !DILocation(line: 35, column: 24, scope: !108, atomGroup: 1, atomRank: 1)
!112 = !DILocation(line: 36, column: 19, scope: !113)
!113 = distinct !DILexicalBlock(scope: !108, file: !13, line: 35, column: 30)
!114 = !DILocation(line: 36, column: 9, scope: !113)
!115 = !DILocation(line: 37, column: 9, scope: !113)
!116 = !DILocation(line: 37, column: 20, scope: !113)
!117 = !DILocation(line: 37, column: 24, scope: !113, atomGroup: 2, atomRank: 1)
!118 = !DILocation(line: 39, column: 9, scope: !119)
!119 = distinct !DILexicalBlock(scope: !104, file: !13, line: 39, column: 9)
!120 = !DILocation(line: 38, column: 5, scope: !113)
!121 = !DILocation(line: 39, column: 19, scope: !119, atomGroup: 3, atomRank: 2)
!122 = !DILocation(line: 39, column: 19, scope: !119, atomGroup: 3, atomRank: 1)
!123 = !DILocation(line: 40, column: 19, scope: !124)
!124 = distinct !DILexicalBlock(scope: !119, file: !13, line: 39, column: 25)
!125 = !DILocation(line: 40, column: 9, scope: !124)
!126 = !DILocation(line: 41, column: 19, scope: !124, atomGroup: 4, atomRank: 1)
!127 = !DILocation(line: 42, column: 5, scope: !124)
!128 = !DILocation(line: 43, column: 1, scope: !104, atomGroup: 5, atomRank: 1)
!129 = !DISubprogram(name: "Dialog_Term", scope: !86, file: !86, line: 149, type: !35, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!130 = !DISubprogram(name: "McFlow_Term", scope: !86, file: !86, line: 151, type: !35, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!131 = !DISubprogram(name: "Heap_Free", scope: !86, file: !86, line: 91, type: !132, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!132 = !DISubroutineType(types: !133)
!133 = !{null, !89}
!134 = distinct !DISubprogram(name: "BootCard_Run", scope: !13, file: !13, line: 46, type: !135, scopeLine: 46, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !137, keyInstructions: true)
!135 = !DISubroutineType(types: !136)
!136 = !{!22, !22}
!137 = !{!138}
!138 = !DILocalVariable(name: "section", arg: 1, scope: !134, file: !13, line: 46, type: !22)
!139 = !DILocation(line: 0, scope: !134)
!140 = !DILocation(line: 47, column: 5, scope: !134)
!141 = !DILocation(line: 48, column: 5, scope: !134)
!142 = !DILocation(line: 49, column: 5, scope: !134)
!143 = !DILocation(line: 50, column: 9, scope: !144)
!144 = distinct !DILexicalBlock(scope: !134, file: !13, line: 49, column: 15)
!145 = !DILocation(line: 51, column: 9, scope: !144)
!146 = !DILocation(line: 52, column: 9, scope: !144)
!147 = !DILocation(line: 53, column: 9, scope: !144)
!148 = !DILocation(line: 54, column: 30, scope: !144, atomGroup: 1, atomRank: 2)
!149 = !DILocation(line: 54, column: 9, scope: !144)
!150 = !DILocation(line: 54, column: 20, scope: !144)
!151 = !DILocation(line: 54, column: 28, scope: !144, atomGroup: 1, atomRank: 1)
!152 = !DILocation(line: 55, column: 9, scope: !144)
!153 = !DILocation(line: 56, column: 9, scope: !144)
!154 = !DILocation(line: 57, column: 9, scope: !144)
!155 = !DILocation(line: 58, column: 9, scope: !144)
!156 = !DILocation(line: 59, column: 13, scope: !157)
!157 = distinct !DILexicalBlock(scope: !144, file: !13, line: 59, column: 13)
!158 = !DILocation(line: 59, column: 13, scope: !157, atomGroup: 2, atomRank: 2)
!159 = !DILocation(line: 59, column: 13, scope: !157, atomGroup: 2, atomRank: 1)
!160 = !DILocation(line: 60, column: 19, scope: !161)
!161 = distinct !DILexicalBlock(scope: !162, file: !13, line: 60, column: 17)
!162 = distinct !DILexicalBlock(scope: !157, file: !13, line: 59, column: 35)
!163 = !DILocation(line: 60, column: 30, scope: !161)
!164 = !DILocation(line: 60, column: 36, scope: !161)
!165 = !DILocation(line: 60, column: 36, scope: !161, atomGroup: 3, atomRank: 2)
!166 = !DILocation(line: 60, column: 17, scope: !161, atomGroup: 3, atomRank: 1)
!167 = !DILocation(line: 61, column: 34, scope: !168, atomGroup: 4, atomRank: 2)
!168 = distinct !DILexicalBlock(scope: !161, file: !13, line: 60, column: 42)
!169 = !DILocation(line: 61, column: 34, scope: !168, atomGroup: 4, atomRank: 1)
!170 = !DILocation(line: 62, column: 17, scope: !168)
!171 = !DILocation(line: 63, column: 13, scope: !168)
!172 = !DILocation(line: 65, column: 13, scope: !173)
!173 = distinct !DILexicalBlock(scope: !144, file: !13, line: 65, column: 13)
!174 = !DILocation(line: 65, column: 13, scope: !173, atomGroup: 5, atomRank: 2)
!175 = !DILocation(line: 65, column: 13, scope: !173, atomGroup: 5, atomRank: 1)
!176 = !DILocation(line: 68, column: 13, scope: !177)
!177 = distinct !DILexicalBlock(scope: !144, file: !13, line: 68, column: 13)
!178 = !DILocation(line: 68, column: 13, scope: !177, atomGroup: 7, atomRank: 2)
!179 = !DILocation(line: 68, column: 13, scope: !177, atomGroup: 7, atomRank: 1)
!180 = !DILocation(line: 71, column: 13, scope: !181)
!181 = distinct !DILexicalBlock(scope: !144, file: !13, line: 71, column: 13)
!182 = !DILocation(line: 71, column: 24, scope: !181)
!183 = !DILocation(line: 71, column: 30, scope: !181)
!184 = !DILocation(line: 71, column: 30, scope: !181, atomGroup: 9, atomRank: 2)
!185 = !DILocation(line: 71, column: 30, scope: !181, atomGroup: 9, atomRank: 1)
!186 = !DILocation(line: 72, column: 30, scope: !187)
!187 = distinct !DILexicalBlock(scope: !188, file: !13, line: 72, column: 17)
!188 = distinct !DILexicalBlock(scope: !181, file: !13, line: 71, column: 35)
!189 = !DILocation(line: 72, column: 17, scope: !187)
!190 = !DILocation(line: 72, column: 17, scope: !187, atomGroup: 10, atomRank: 2)
!191 = !DILocation(line: 72, column: 17, scope: !187, atomGroup: 10, atomRank: 1)
!192 = !DILocation(line: 72, column: 36, scope: !187, atomGroup: 11, atomRank: 2)
!193 = !DILocation(line: 72, column: 36, scope: !187, atomGroup: 11, atomRank: 1)
!194 = !DILocation(line: 73, column: 17, scope: !195)
!195 = distinct !DILexicalBlock(scope: !187, file: !13, line: 72, column: 43)
!196 = !DILocation(line: 74, column: 13, scope: !195)
!197 = !DILocation(line: 77, column: 5, scope: !134)
!198 = !DILocation(line: 33, column: 5, scope: !104, inlinedAt: !199)
!199 = distinct !DILocation(line: 78, column: 5, scope: !134)
!200 = !DILocation(line: 34, column: 5, scope: !104, inlinedAt: !199)
!201 = !DILocation(line: 35, column: 9, scope: !108, inlinedAt: !199)
!202 = !DILocation(line: 35, column: 20, scope: !108, inlinedAt: !199)
!203 = !DILocation(line: 35, column: 24, scope: !108, inlinedAt: !199, atomGroup: 1, atomRank: 2)
!204 = !DILocation(line: 35, column: 24, scope: !108, inlinedAt: !199, atomGroup: 1, atomRank: 1)
!205 = !DILocation(line: 36, column: 19, scope: !113, inlinedAt: !199)
!206 = !DILocation(line: 36, column: 9, scope: !113, inlinedAt: !199)
!207 = !DILocation(line: 37, column: 9, scope: !113, inlinedAt: !199)
!208 = !DILocation(line: 37, column: 20, scope: !113, inlinedAt: !199)
!209 = !DILocation(line: 37, column: 24, scope: !113, inlinedAt: !199, atomGroup: 2, atomRank: 1)
!210 = !DILocation(line: 39, column: 9, scope: !119, inlinedAt: !199)
!211 = !DILocation(line: 38, column: 5, scope: !113, inlinedAt: !199)
!212 = !DILocation(line: 39, column: 19, scope: !119, inlinedAt: !199, atomGroup: 3, atomRank: 2)
!213 = !DILocation(line: 39, column: 19, scope: !119, inlinedAt: !199, atomGroup: 3, atomRank: 1)
!214 = !DILocation(line: 40, column: 19, scope: !124, inlinedAt: !199)
!215 = !DILocation(line: 40, column: 9, scope: !124, inlinedAt: !199)
!216 = !DILocation(line: 41, column: 19, scope: !124, inlinedAt: !199, atomGroup: 4, atomRank: 1)
!217 = !DILocation(line: 42, column: 5, scope: !124, inlinedAt: !199)
!218 = !DILocation(line: 79, column: 5, scope: !134)
!219 = !DILocation(line: 80, column: 5, scope: !134, atomGroup: 12, atomRank: 1)
!220 = !DISubprogram(name: "ColorFade_StartIn", scope: !86, file: !86, line: 139, type: !221, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!221 = !DISubroutineType(types: !222)
!222 = !{null, !22, !22, !22, !22}
!223 = !DISubprogram(name: "Gfx_BeginFrame", scope: !86, file: !86, line: 133, type: !35, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!224 = !DISubprogram(name: "Pad_Update", scope: !86, file: !86, line: 132, type: !35, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!225 = !DISubprogram(name: "Snd_Update", scope: !86, file: !86, line: 131, type: !35, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!226 = !DISubprogram(name: "ColorFade_Update", scope: !86, file: !86, line: 141, type: !35, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!227 = !DISubprogram(name: "McFlow_Update", scope: !86, file: !86, line: 153, type: !228, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!228 = !DISubroutineType(types: !229)
!229 = !{!22}
!230 = !DISubprogram(name: "ColorFade_Draw", scope: !86, file: !86, line: 142, type: !35, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!231 = !DISubprogram(name: "Gfx_EndFrame", scope: !86, file: !86, line: 134, type: !52, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!232 = !DISubprogram(name: "Dma_Flush", scope: !86, file: !86, line: 135, type: !35, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!233 = !DISubprogram(name: "File_Stub264D90", scope: !86, file: !86, line: 137, type: !35, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!234 = !DISubprogram(name: "ColorFade_IsInDone", scope: !86, file: !86, line: 143, type: !228, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!235 = !DISubprogram(name: "McFlow_Start", scope: !86, file: !86, line: 152, type: !52, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!236 = !DISubprogram(name: "ColorFade_IsFadingOut", scope: !86, file: !86, line: 145, type: !228, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!237 = !DISubprogram(name: "ColorFade_IsOutDone", scope: !86, file: !86, line: 144, type: !228, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!238 = !DISubprogram(name: "ColorFade_StartOut", scope: !86, file: !86, line: 140, type: !221, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!239 = !DISubprogram(name: "sceGsSyncPath", scope: !86, file: !86, line: 138, type: !240, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!240 = !DISubroutineType(types: !241)
!241 = !{!22, !22, !242}
!242 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !7, line: 16, baseType: !243)
!243 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!244 = !DISubprogram(name: "Dma_ResetBuffers", scope: !86, file: !86, line: 136, type: !35, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
