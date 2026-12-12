; ModuleID = '/src/src/menu/menu_c_d.c'
source_filename = "/src/src/menu/menu_c_d.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

@gHistSave = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@gMenuArc2 = external local_unnamed_addr global i32, align 4
@gProgress = external local_unnamed_addr global i32, align 4

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @HistSave_OnCardDone() #0 !dbg !34 {
  %1 = load ptr addrspace(271), ptr @gHistSave, align 4, !dbg !37
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 8, !dbg !38
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !39
  %4 = or i32 %3, 1, !dbg !40
  store i32 %4, ptr addrspace(271) %2, align 4, !dbg !41
  %5 = load ptr addrspace(271), ptr @gHistSave, align 4, !dbg !42
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 8, !dbg !43
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !44
  %8 = or i32 %7, 2, !dbg !45
  store i32 %8, ptr addrspace(271) %6, align 4, !dbg !46
  %9 = load ptr addrspace(271), ptr @gHistSave, align 4, !dbg !47
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 12, !dbg !48
  store i32 15, ptr addrspace(271) %10, align 4, !dbg !49
  ret void, !dbg !50
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HistSave_Init(i32 noundef %0) local_unnamed_addr #1 !dbg !51 {
    #dbg_value(i32 %0, !55, !DIExpression(), !56)
  %2 = tail call ptr @Heap_Alloc(i32 noundef 20, i32 noundef 32, i32 noundef 0, i32 noundef 2) #4, !dbg !57
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !58
  store ptr addrspace(271) %3, ptr @gHistSave, align 4, !dbg !59
  %4 = tail call ptr @memset(ptr noundef %2, i32 noundef 0, i32 noundef 20) #4, !dbg !60
  %5 = load ptr addrspace(271), ptr @gMenuArc2, align 4, !dbg !61
  %6 = getelementptr inbounds i32, ptr addrspace(271) %5, i32 %0, !dbg !62
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !62
  %8 = and i32 %7, -4, !dbg !63
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 %8, !dbg !64
  %10 = load ptr addrspace(271), ptr @gHistSave, align 4, !dbg !65
  store ptr addrspace(271) %9, ptr addrspace(271) %10, align 4, !dbg !66
  %11 = load ptr addrspace(271), ptr @gHistSave, align 4, !dbg !67
  %12 = load ptr addrspace(271), ptr addrspace(271) %11, align 4, !dbg !68
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !67
  %14 = tail call ptr @Sprite_Unpack(ptr noundef %13, ptr noundef null, ptr noundef null) #4, !dbg !69
  %15 = addrspacecast ptr %14 to ptr addrspace(271), !dbg !70
  %16 = load ptr addrspace(271), ptr @gHistSave, align 4, !dbg !71
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 4, !dbg !72
  store ptr addrspace(271) %15, ptr addrspace(271) %17, align 4, !dbg !73
  %18 = load ptr addrspace(271), ptr @gHistSave, align 4, !dbg !74
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 4, !dbg !75
  %20 = load ptr addrspace(271), ptr addrspace(271) %19, align 4, !dbg !75
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 4, !dbg !76
  %22 = load i32, ptr addrspace(271) %21, align 4, !dbg !76
  %23 = and i32 %22, -4, !dbg !77
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 %23, !dbg !78
  %25 = addrspacecast ptr addrspace(271) %24 to ptr, !dbg !79
  tail call void @Dialog_Init(ptr noundef %25, ptr noundef null, i32 noundef 0) #4, !dbg !80
  tail call void @McFlow_Init(i32 noundef 1) #4, !dbg !81
  tail call void @McFlow_SetDoneCb(i32 noundef 0, ptr noundef nonnull @HistSave_OnCardDone, ptr noundef null) #4, !dbg !82
  tail call void @McFlow_SetDoneCb(i32 noundef 1, ptr noundef nonnull @HistSave_OnCardDone, ptr noundef null) #4, !dbg !83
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
define dso_local void @HistSave_Term() local_unnamed_addr #1 !dbg !104 {
  tail call void @Dialog_Term() #4, !dbg !105
  tail call void @McFlow_Term() #4, !dbg !106
  %1 = load ptr addrspace(271), ptr @gHistSave, align 4, !dbg !107
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 4, !dbg !109
  %3 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !109
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !110
  br i1 %4, label %10, label %5, !dbg !111

5:                                                ; preds = %0
  %6 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !112
  tail call void @Heap_Free(ptr noundef %6) #4, !dbg !114
  %7 = load ptr addrspace(271), ptr @gHistSave, align 4, !dbg !115
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 4, !dbg !116
  store ptr addrspace(271) null, ptr addrspace(271) %8, align 4, !dbg !117
  %9 = load ptr addrspace(271), ptr @gHistSave, align 4, !dbg !118
  br label %10, !dbg !120

10:                                               ; preds = %5, %0
  %11 = phi ptr addrspace(271) [ %9, %5 ], [ %1, %0 ], !dbg !118
  %12 = icmp eq ptr addrspace(271) %11, null, !dbg !121
  br i1 %12, label %15, label %13, !dbg !122

13:                                               ; preds = %10
  %14 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !123
  tail call void @Heap_Free(ptr noundef %14) #4, !dbg !125
  store ptr addrspace(271) null, ptr @gHistSave, align 4, !dbg !126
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

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @HistSave_Draw() local_unnamed_addr #3 !dbg !134 {
  ret void, !dbg !135
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @HistSave_Update() local_unnamed_addr #3 !dbg !136 {
  ret void, !dbg !137
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @HistSave_Input(ptr noundef readnone captures(none) %0) local_unnamed_addr #3 !dbg !138 {
    #dbg_value(ptr %0, !142, !DIExpression(), !143)
  ret void, !dbg !144
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @HistSave_Run(i32 noundef %0) local_unnamed_addr #1 !dbg !145 {
    #dbg_value(i32 %0, !149, !DIExpression(), !151)
    #dbg_value(i32 1, !150, !DIExpression(), !151)
  tail call void @HistSave_Init(i32 noundef %0) #5, !dbg !152
  tail call void @ColorFade_StartIn(i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 20) #4, !dbg !153
  br label %2, !dbg !154

2:                                                ; preds = %40, %1
  tail call void @Gfx_BeginFrame() #4, !dbg !155
  tail call void @Pad_Update() #4, !dbg !157
  tail call void @Snd_Update() #4, !dbg !158
  tail call void @ColorFade_Update() #4, !dbg !159
  %3 = tail call i32 @McFlow_Update() #4, !dbg !160
  %4 = load ptr addrspace(271), ptr @gHistSave, align 4, !dbg !161
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 16, !dbg !162
  store i32 %3, ptr addrspace(271) %5, align 4, !dbg !163
  tail call void @ColorFade_Draw() #4, !dbg !164
  tail call void @Gfx_EndFrame(i32 noundef 1) #4, !dbg !165
  tail call void @Dma_Flush() #4, !dbg !166
  tail call void @File_Stub264D90() #4, !dbg !167
  %6 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !168
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 20, !dbg !170
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !170
  %9 = and i32 %8, 256, !dbg !171
  %10 = icmp eq i32 %9, 0, !dbg !172
  br i1 %10, label %11, label %40, !dbg !173

11:                                               ; preds = %2
  %12 = tail call i32 @ColorFade_IsInDone() #4, !dbg !174
  %13 = icmp eq i32 %12, 0, !dbg !176
  br i1 %13, label %22, label %14, !dbg !177

14:                                               ; preds = %11
  %15 = load ptr addrspace(271), ptr @gHistSave, align 4, !dbg !178
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 8, !dbg !181
  %17 = load i32, ptr addrspace(271) %16, align 4, !dbg !181
  %18 = and i32 %17, 8, !dbg !182
  %19 = icmp eq i32 %18, 0, !dbg !183
  br i1 %19, label %20, label %22, !dbg !184

20:                                               ; preds = %14
  %21 = or disjoint i32 %17, 8, !dbg !185
  store i32 %21, ptr addrspace(271) %16, align 4, !dbg !187
  tail call void @McFlow_Start(i32 noundef 0) #4, !dbg !188
  br label %22, !dbg !189

22:                                               ; preds = %14, %20, %11
  %23 = tail call i32 @ColorFade_IsFadingOut() #4, !dbg !190
  %24 = icmp eq i32 %23, 0, !dbg !192
  br i1 %24, label %25, label %40, !dbg !193

25:                                               ; preds = %22
  %26 = tail call i32 @ColorFade_IsOutDone() #4, !dbg !194
  %27 = icmp eq i32 %26, 0, !dbg !196
  br i1 %27, label %28, label %41, !dbg !197

28:                                               ; preds = %25
  %29 = load ptr addrspace(271), ptr @gHistSave, align 4, !dbg !198
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 8, !dbg !200
  %31 = load i32, ptr addrspace(271) %30, align 4, !dbg !200
  %32 = and i32 %31, 2, !dbg !201
  %33 = icmp eq i32 %32, 0, !dbg !202
  br i1 %33, label %40, label %34, !dbg !203

34:                                               ; preds = %28
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 12, !dbg !204
  %36 = load i32, ptr addrspace(271) %35, align 4, !dbg !207
  %37 = add nsw i32 %36, -1, !dbg !208
  store i32 %37, ptr addrspace(271) %35, align 4, !dbg !209
  %38 = icmp eq i32 %36, 0, !dbg !210
  br i1 %38, label %39, label %40, !dbg !211

39:                                               ; preds = %34
  tail call void @ColorFade_StartOut(i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 20) #4, !dbg !212
  br label %40, !dbg !214

40:                                               ; preds = %39, %34, %28, %2, %22
  br label %2, !dbg !155

41:                                               ; preds = %25
  %42 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !215
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 28, !dbg !216
  %44 = load i32, ptr addrspace(271) %43, align 4, !dbg !217
    #dbg_value(i32 poison, !150, !DIExpression(), !151)
  tail call void @Dialog_Term() #4, !dbg !218
  tail call void @McFlow_Term() #4, !dbg !220
  %45 = load ptr addrspace(271), ptr @gHistSave, align 4, !dbg !221
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %45, i32 4, !dbg !222
  %47 = load ptr addrspace(271), ptr addrspace(271) %46, align 4, !dbg !222
  %48 = icmp eq ptr addrspace(271) %47, null, !dbg !223
  br i1 %48, label %54, label %49, !dbg !224

49:                                               ; preds = %41
  %50 = addrspacecast ptr addrspace(271) %47 to ptr, !dbg !225
  tail call void @Heap_Free(ptr noundef %50) #4, !dbg !226
  %51 = load ptr addrspace(271), ptr @gHistSave, align 4, !dbg !227
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 4, !dbg !228
  store ptr addrspace(271) null, ptr addrspace(271) %52, align 4, !dbg !229
  %53 = load ptr addrspace(271), ptr @gHistSave, align 4, !dbg !230
  br label %54, !dbg !231

54:                                               ; preds = %49, %41
  %55 = phi ptr addrspace(271) [ %53, %49 ], [ %45, %41 ], !dbg !230
  %56 = icmp eq ptr addrspace(271) %55, null, !dbg !232
  br i1 %56, label %59, label %57, !dbg !233

57:                                               ; preds = %54
  %58 = addrspacecast ptr addrspace(271) %55 to ptr, !dbg !234
  tail call void @Heap_Free(ptr noundef %58) #4, !dbg !235
  store ptr addrspace(271) null, ptr @gHistSave, align 4, !dbg !236
  br label %59, !dbg !237

59:                                               ; preds = %54, %57
  %60 = icmp ne i32 %44, 9, !dbg !238
  %61 = icmp ne i32 %44, 3, !dbg !238
  %62 = and i1 %61, %60, !dbg !218
  %63 = zext i1 %62 to i32, !dbg !238
    #dbg_value(i32 %63, !150, !DIExpression(), !151)
  tail call void @Dma_ResetBuffers() #4, !dbg !239
  ret i32 %63, !dbg !240
}

; Function Attrs: noimplicitfloat
declare !dbg !241 dso_local void @ColorFade_StartIn(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !244 dso_local void @Gfx_BeginFrame() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !245 dso_local void @Pad_Update() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !246 dso_local void @Snd_Update() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !247 dso_local void @ColorFade_Update() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !248 dso_local i32 @McFlow_Update() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !251 dso_local void @ColorFade_Draw() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !252 dso_local void @Gfx_EndFrame(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !253 dso_local void @Dma_Flush() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !254 dso_local void @File_Stub264D90() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !255 dso_local i32 @ColorFade_IsInDone() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !256 dso_local void @McFlow_Start(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !257 dso_local i32 @ColorFade_IsFadingOut() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !258 dso_local i32 @ColorFade_IsOutDone() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !259 dso_local void @ColorFade_StartOut(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !260 dso_local void @Dma_ResetBuffers() local_unnamed_addr #2

attributes #0 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #5 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!26, !27, !28, !29, !30, !31, !32}
!llvm.ident = !{!33}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "gHistSave", scope: !2, file: !13, line: 4, type: !14, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C89, file: !3, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !12, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/src/src/menu/menu_c_d.c", directory: "/src")
!4 = !{!5, !9}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !6, size: 32)
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !7, line: 18, baseType: !8)
!7 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!8 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!9 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !10, size: 32)
!10 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !7, line: 14, baseType: !11)
!11 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!12 = !{!0}
!13 = !DIFile(filename: "src/menu/menu_c_d.c", directory: "/src")
!14 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !15, size: 32)
!15 = !DIDerivedType(tag: DW_TAG_typedef, name: "HistSave", file: !16, line: 186, baseType: !17)
!16 = !DIFile(filename: "include/menu/menu_c.h", directory: "/src")
!17 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "HistSave", file: !16, line: 180, size: 160, elements: !18)
!18 = !{!19, !20, !21, !24, !25}
!19 = !DIDerivedType(tag: DW_TAG_member, name: "pack", scope: !17, file: !16, line: 181, baseType: !5, size: 32)
!20 = !DIDerivedType(tag: DW_TAG_member, name: "res", scope: !17, file: !16, line: 182, baseType: !5, size: 32, offset: 32)
!21 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !17, file: !16, line: 183, baseType: !22, size: 32, offset: 64)
!22 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !7, line: 17, baseType: !23)
!23 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!24 = !DIDerivedType(tag: DW_TAG_member, name: "timer", scope: !17, file: !16, line: 184, baseType: !22, size: 32, offset: 96)
!25 = !DIDerivedType(tag: DW_TAG_member, name: "mcState", scope: !17, file: !16, line: 185, baseType: !22, size: 32, offset: 128)
!26 = !{i32 7, !"Dwarf Version", i32 4}
!27 = !{i32 2, !"Debug Info Version", i32 3}
!28 = !{i32 1, !"wchar_size", i32 2}
!29 = !{i32 8, !"PIC Level", i32 2}
!30 = !{i32 7, !"uwtable", i32 2}
!31 = !{i32 1, !"MaxTLSAlign", i32 65536}
!32 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!33 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!34 = distinct !DISubprogram(name: "HistSave_OnCardDone", scope: !13, file: !13, line: 14, type: !35, scopeLine: 14, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!35 = !DISubroutineType(types: !36)
!36 = !{null}
!37 = !DILocation(line: 15, column: 5, scope: !34)
!38 = !DILocation(line: 15, column: 16, scope: !34)
!39 = !DILocation(line: 15, column: 22, scope: !34)
!40 = !DILocation(line: 15, column: 22, scope: !34, atomGroup: 1, atomRank: 2)
!41 = !DILocation(line: 15, column: 22, scope: !34, atomGroup: 1, atomRank: 1)
!42 = !DILocation(line: 16, column: 5, scope: !34)
!43 = !DILocation(line: 16, column: 16, scope: !34)
!44 = !DILocation(line: 16, column: 22, scope: !34)
!45 = !DILocation(line: 16, column: 22, scope: !34, atomGroup: 2, atomRank: 2)
!46 = !DILocation(line: 16, column: 22, scope: !34, atomGroup: 2, atomRank: 1)
!47 = !DILocation(line: 17, column: 5, scope: !34)
!48 = !DILocation(line: 17, column: 16, scope: !34)
!49 = !DILocation(line: 17, column: 22, scope: !34, atomGroup: 3, atomRank: 1)
!50 = !DILocation(line: 18, column: 1, scope: !34, atomGroup: 4, atomRank: 1)
!51 = distinct !DISubprogram(name: "HistSave_Init", scope: !13, file: !13, line: 21, type: !52, scopeLine: 21, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !54, keyInstructions: true)
!52 = !DISubroutineType(types: !53)
!53 = !{null, !22}
!54 = !{!55}
!55 = !DILocalVariable(name: "section", arg: 1, scope: !51, file: !13, line: 21, type: !22)
!56 = !DILocation(line: 0, scope: !51)
!57 = !DILocation(line: 22, column: 17, scope: !51, atomGroup: 1, atomRank: 3)
!58 = !DILocation(line: 22, column: 17, scope: !51, atomGroup: 1, atomRank: 2)
!59 = !DILocation(line: 22, column: 15, scope: !51, atomGroup: 1, atomRank: 1)
!60 = !DILocation(line: 23, column: 5, scope: !51)
!61 = !DILocation(line: 24, column: 70, scope: !51)
!62 = !DILocation(line: 24, column: 85, scope: !51)
!63 = !DILocation(line: 24, column: 137, scope: !51)
!64 = !DILocation(line: 24, column: 81, scope: !51, atomGroup: 2, atomRank: 2)
!65 = !DILocation(line: 24, column: 5, scope: !51)
!66 = !DILocation(line: 24, column: 21, scope: !51, atomGroup: 2, atomRank: 1)
!67 = !DILocation(line: 25, column: 36, scope: !51)
!68 = !DILocation(line: 25, column: 47, scope: !51)
!69 = !DILocation(line: 25, column: 22, scope: !51, atomGroup: 3, atomRank: 3)
!70 = !DILocation(line: 25, column: 22, scope: !51, atomGroup: 3, atomRank: 2)
!71 = !DILocation(line: 25, column: 5, scope: !51)
!72 = !DILocation(line: 25, column: 16, scope: !51)
!73 = !DILocation(line: 25, column: 20, scope: !51, atomGroup: 3, atomRank: 1)
!74 = !DILocation(line: 26, column: 41, scope: !51)
!75 = !DILocation(line: 26, column: 52, scope: !51)
!76 = !DILocation(line: 26, column: 61, scope: !51)
!77 = !DILocation(line: 26, column: 112, scope: !51)
!78 = !DILocation(line: 26, column: 57, scope: !51)
!79 = !DILocation(line: 26, column: 17, scope: !51)
!80 = !DILocation(line: 26, column: 5, scope: !51)
!81 = !DILocation(line: 27, column: 5, scope: !51)
!82 = !DILocation(line: 28, column: 5, scope: !51)
!83 = !DILocation(line: 29, column: 5, scope: !51)
!84 = !DILocation(line: 30, column: 1, scope: !51, atomGroup: 4, atomRank: 1)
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
!104 = distinct !DISubprogram(name: "HistSave_Term", scope: !13, file: !13, line: 33, type: !35, scopeLine: 33, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!105 = !DILocation(line: 34, column: 5, scope: !104)
!106 = !DILocation(line: 35, column: 5, scope: !104)
!107 = !DILocation(line: 36, column: 9, scope: !108)
!108 = distinct !DILexicalBlock(scope: !104, file: !13, line: 36, column: 9)
!109 = !DILocation(line: 36, column: 20, scope: !108)
!110 = !DILocation(line: 36, column: 24, scope: !108, atomGroup: 1, atomRank: 2)
!111 = !DILocation(line: 36, column: 24, scope: !108, atomGroup: 1, atomRank: 1)
!112 = !DILocation(line: 37, column: 19, scope: !113)
!113 = distinct !DILexicalBlock(scope: !108, file: !13, line: 36, column: 30)
!114 = !DILocation(line: 37, column: 9, scope: !113)
!115 = !DILocation(line: 38, column: 9, scope: !113)
!116 = !DILocation(line: 38, column: 20, scope: !113)
!117 = !DILocation(line: 38, column: 24, scope: !113, atomGroup: 2, atomRank: 1)
!118 = !DILocation(line: 40, column: 9, scope: !119)
!119 = distinct !DILexicalBlock(scope: !104, file: !13, line: 40, column: 9)
!120 = !DILocation(line: 39, column: 5, scope: !113)
!121 = !DILocation(line: 40, column: 19, scope: !119, atomGroup: 3, atomRank: 2)
!122 = !DILocation(line: 40, column: 19, scope: !119, atomGroup: 3, atomRank: 1)
!123 = !DILocation(line: 41, column: 19, scope: !124)
!124 = distinct !DILexicalBlock(scope: !119, file: !13, line: 40, column: 25)
!125 = !DILocation(line: 41, column: 9, scope: !124)
!126 = !DILocation(line: 42, column: 19, scope: !124, atomGroup: 4, atomRank: 1)
!127 = !DILocation(line: 43, column: 5, scope: !124)
!128 = !DILocation(line: 44, column: 1, scope: !104, atomGroup: 5, atomRank: 1)
!129 = !DISubprogram(name: "Dialog_Term", scope: !86, file: !86, line: 149, type: !35, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!130 = !DISubprogram(name: "McFlow_Term", scope: !86, file: !86, line: 151, type: !35, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!131 = !DISubprogram(name: "Heap_Free", scope: !86, file: !86, line: 91, type: !132, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!132 = !DISubroutineType(types: !133)
!133 = !{null, !89}
!134 = distinct !DISubprogram(name: "HistSave_Draw", scope: !13, file: !13, line: 47, type: !35, scopeLine: 47, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!135 = !DILocation(line: 48, column: 1, scope: !134, atomGroup: 1, atomRank: 1)
!136 = distinct !DISubprogram(name: "HistSave_Update", scope: !13, file: !13, line: 51, type: !35, scopeLine: 51, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!137 = !DILocation(line: 52, column: 1, scope: !136, atomGroup: 1, atomRank: 1)
!138 = distinct !DISubprogram(name: "HistSave_Input", scope: !13, file: !13, line: 55, type: !139, scopeLine: 55, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !141, keyInstructions: true)
!139 = !DISubroutineType(types: !140)
!140 = !{null, !96}
!141 = !{!142}
!142 = !DILocalVariable(name: "result", arg: 1, scope: !138, file: !13, line: 55, type: !96)
!143 = !DILocation(line: 0, scope: !138)
!144 = !DILocation(line: 56, column: 1, scope: !138, atomGroup: 1, atomRank: 1)
!145 = distinct !DISubprogram(name: "HistSave_Run", scope: !13, file: !13, line: 60, type: !146, scopeLine: 60, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !148, keyInstructions: true)
!146 = !DISubroutineType(types: !147)
!147 = !{!22, !22}
!148 = !{!149, !150}
!149 = !DILocalVariable(name: "section", arg: 1, scope: !145, file: !13, line: 60, type: !22)
!150 = !DILocalVariable(name: "result", scope: !145, file: !13, line: 61, type: !22)
!151 = !DILocation(line: 0, scope: !145)
!152 = !DILocation(line: 63, column: 5, scope: !145)
!153 = !DILocation(line: 64, column: 5, scope: !145)
!154 = !DILocation(line: 65, column: 5, scope: !145)
!155 = !DILocation(line: 66, column: 9, scope: !156)
!156 = distinct !DILexicalBlock(scope: !145, file: !13, line: 65, column: 15)
!157 = !DILocation(line: 67, column: 9, scope: !156)
!158 = !DILocation(line: 68, column: 9, scope: !156)
!159 = !DILocation(line: 69, column: 9, scope: !156)
!160 = !DILocation(line: 72, column: 30, scope: !156, atomGroup: 2, atomRank: 2)
!161 = !DILocation(line: 72, column: 9, scope: !156)
!162 = !DILocation(line: 72, column: 20, scope: !156)
!163 = !DILocation(line: 72, column: 28, scope: !156, atomGroup: 2, atomRank: 1)
!164 = !DILocation(line: 73, column: 9, scope: !156)
!165 = !DILocation(line: 74, column: 9, scope: !156)
!166 = !DILocation(line: 75, column: 9, scope: !156)
!167 = !DILocation(line: 76, column: 9, scope: !156)
!168 = !DILocation(line: 77, column: 13, scope: !169)
!169 = distinct !DILexicalBlock(scope: !156, file: !13, line: 77, column: 13)
!170 = !DILocation(line: 77, column: 24, scope: !169)
!171 = !DILocation(line: 77, column: 30, scope: !169)
!172 = !DILocation(line: 77, column: 30, scope: !169, atomGroup: 3, atomRank: 2)
!173 = !DILocation(line: 77, column: 30, scope: !169, atomGroup: 3, atomRank: 1)
!174 = !DILocation(line: 80, column: 13, scope: !175)
!175 = distinct !DILexicalBlock(scope: !156, file: !13, line: 80, column: 13)
!176 = !DILocation(line: 80, column: 13, scope: !175, atomGroup: 5, atomRank: 2)
!177 = !DILocation(line: 80, column: 13, scope: !175, atomGroup: 5, atomRank: 1)
!178 = !DILocation(line: 81, column: 19, scope: !179)
!179 = distinct !DILexicalBlock(scope: !180, file: !13, line: 81, column: 17)
!180 = distinct !DILexicalBlock(scope: !175, file: !13, line: 80, column: 35)
!181 = !DILocation(line: 81, column: 30, scope: !179)
!182 = !DILocation(line: 81, column: 36, scope: !179)
!183 = !DILocation(line: 81, column: 36, scope: !179, atomGroup: 6, atomRank: 2)
!184 = !DILocation(line: 81, column: 17, scope: !179, atomGroup: 6, atomRank: 1)
!185 = !DILocation(line: 82, column: 34, scope: !186, atomGroup: 7, atomRank: 2)
!186 = distinct !DILexicalBlock(scope: !179, file: !13, line: 81, column: 42)
!187 = !DILocation(line: 82, column: 34, scope: !186, atomGroup: 7, atomRank: 1)
!188 = !DILocation(line: 83, column: 17, scope: !186)
!189 = !DILocation(line: 84, column: 13, scope: !186)
!190 = !DILocation(line: 86, column: 13, scope: !191)
!191 = distinct !DILexicalBlock(scope: !156, file: !13, line: 86, column: 13)
!192 = !DILocation(line: 86, column: 13, scope: !191, atomGroup: 8, atomRank: 2)
!193 = !DILocation(line: 86, column: 13, scope: !191, atomGroup: 8, atomRank: 1)
!194 = !DILocation(line: 89, column: 13, scope: !195)
!195 = distinct !DILexicalBlock(scope: !156, file: !13, line: 89, column: 13)
!196 = !DILocation(line: 89, column: 13, scope: !195, atomGroup: 10, atomRank: 2)
!197 = !DILocation(line: 89, column: 13, scope: !195, atomGroup: 10, atomRank: 1)
!198 = !DILocation(line: 92, column: 13, scope: !199)
!199 = distinct !DILexicalBlock(scope: !156, file: !13, line: 92, column: 13)
!200 = !DILocation(line: 92, column: 24, scope: !199)
!201 = !DILocation(line: 92, column: 30, scope: !199)
!202 = !DILocation(line: 92, column: 30, scope: !199, atomGroup: 12, atomRank: 2)
!203 = !DILocation(line: 92, column: 30, scope: !199, atomGroup: 12, atomRank: 1)
!204 = !DILocation(line: 93, column: 30, scope: !205)
!205 = distinct !DILexicalBlock(scope: !206, file: !13, line: 93, column: 17)
!206 = distinct !DILexicalBlock(scope: !199, file: !13, line: 92, column: 35)
!207 = !DILocation(line: 93, column: 17, scope: !205)
!208 = !DILocation(line: 93, column: 17, scope: !205, atomGroup: 13, atomRank: 2)
!209 = !DILocation(line: 93, column: 17, scope: !205, atomGroup: 13, atomRank: 1)
!210 = !DILocation(line: 93, column: 36, scope: !205, atomGroup: 14, atomRank: 2)
!211 = !DILocation(line: 93, column: 36, scope: !205, atomGroup: 14, atomRank: 1)
!212 = !DILocation(line: 94, column: 17, scope: !213)
!213 = distinct !DILexicalBlock(scope: !205, file: !13, line: 93, column: 43)
!214 = !DILocation(line: 95, column: 13, scope: !213)
!215 = !DILocation(line: 100, column: 13, scope: !145)
!216 = !DILocation(line: 100, column: 24, scope: !145)
!217 = !DILocation(line: 100, column: 24, scope: !145, atomGroup: 16, atomRank: 2)
!218 = !DILocation(line: 34, column: 5, scope: !104, inlinedAt: !219)
!219 = distinct !DILocation(line: 111, column: 5, scope: !145)
!220 = !DILocation(line: 35, column: 5, scope: !104, inlinedAt: !219)
!221 = !DILocation(line: 36, column: 9, scope: !108, inlinedAt: !219)
!222 = !DILocation(line: 36, column: 20, scope: !108, inlinedAt: !219)
!223 = !DILocation(line: 36, column: 24, scope: !108, inlinedAt: !219, atomGroup: 1, atomRank: 2)
!224 = !DILocation(line: 36, column: 24, scope: !108, inlinedAt: !219, atomGroup: 1, atomRank: 1)
!225 = !DILocation(line: 37, column: 19, scope: !113, inlinedAt: !219)
!226 = !DILocation(line: 37, column: 9, scope: !113, inlinedAt: !219)
!227 = !DILocation(line: 38, column: 9, scope: !113, inlinedAt: !219)
!228 = !DILocation(line: 38, column: 20, scope: !113, inlinedAt: !219)
!229 = !DILocation(line: 38, column: 24, scope: !113, inlinedAt: !219, atomGroup: 2, atomRank: 1)
!230 = !DILocation(line: 40, column: 9, scope: !119, inlinedAt: !219)
!231 = !DILocation(line: 39, column: 5, scope: !113, inlinedAt: !219)
!232 = !DILocation(line: 40, column: 19, scope: !119, inlinedAt: !219, atomGroup: 3, atomRank: 2)
!233 = !DILocation(line: 40, column: 19, scope: !119, inlinedAt: !219, atomGroup: 3, atomRank: 1)
!234 = !DILocation(line: 41, column: 19, scope: !124, inlinedAt: !219)
!235 = !DILocation(line: 41, column: 9, scope: !124, inlinedAt: !219)
!236 = !DILocation(line: 42, column: 19, scope: !124, inlinedAt: !219, atomGroup: 4, atomRank: 1)
!237 = !DILocation(line: 43, column: 5, scope: !124, inlinedAt: !219)
!238 = !DILocation(line: 100, column: 5, scope: !145, atomGroup: 16, atomRank: 1)
!239 = !DILocation(line: 112, column: 5, scope: !145)
!240 = !DILocation(line: 113, column: 5, scope: !145, atomGroup: 24, atomRank: 1)
!241 = !DISubprogram(name: "ColorFade_StartIn", scope: !86, file: !86, line: 139, type: !242, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!242 = !DISubroutineType(types: !243)
!243 = !{null, !22, !22, !22, !22}
!244 = !DISubprogram(name: "Gfx_BeginFrame", scope: !86, file: !86, line: 133, type: !35, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!245 = !DISubprogram(name: "Pad_Update", scope: !86, file: !86, line: 132, type: !35, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!246 = !DISubprogram(name: "Snd_Update", scope: !86, file: !86, line: 131, type: !35, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!247 = !DISubprogram(name: "ColorFade_Update", scope: !86, file: !86, line: 141, type: !35, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!248 = !DISubprogram(name: "McFlow_Update", scope: !86, file: !86, line: 153, type: !249, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!249 = !DISubroutineType(types: !250)
!250 = !{!22}
!251 = !DISubprogram(name: "ColorFade_Draw", scope: !86, file: !86, line: 142, type: !35, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!252 = !DISubprogram(name: "Gfx_EndFrame", scope: !86, file: !86, line: 134, type: !52, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!253 = !DISubprogram(name: "Dma_Flush", scope: !86, file: !86, line: 135, type: !35, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!254 = !DISubprogram(name: "File_Stub264D90", scope: !86, file: !86, line: 137, type: !35, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!255 = !DISubprogram(name: "ColorFade_IsInDone", scope: !86, file: !86, line: 143, type: !249, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!256 = !DISubprogram(name: "McFlow_Start", scope: !86, file: !86, line: 152, type: !52, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!257 = !DISubprogram(name: "ColorFade_IsFadingOut", scope: !86, file: !86, line: 145, type: !249, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!258 = !DISubprogram(name: "ColorFade_IsOutDone", scope: !86, file: !86, line: 144, type: !249, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!259 = !DISubprogram(name: "ColorFade_StartOut", scope: !86, file: !86, line: 140, type: !242, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!260 = !DISubprogram(name: "Dma_ResetBuffers", scope: !86, file: !86, line: 136, type: !35, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
