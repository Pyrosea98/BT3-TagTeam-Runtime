; ModuleID = '/src/src/sys/late_a_c.c'
source_filename = "/src/src/sys/late_a_c.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

@gShenSave = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@gMenuArc12 = external local_unnamed_addr global i32, align 4

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @ShenSave_OnFlowDone(i32 %0) #0 !dbg !36 {
    #dbg_value(i32 poison, !40, !DIExpression(), !41)
  %2 = load ptr addrspace(271), ptr @gShenSave, align 4, !dbg !42
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 8, !dbg !43
  %4 = load i32, ptr addrspace(271) %3, align 4, !dbg !44
  %5 = or i32 %4, 1, !dbg !45
  store i32 %5, ptr addrspace(271) %3, align 4, !dbg !46
  %6 = load ptr addrspace(271), ptr @gShenSave, align 4, !dbg !47
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 12, !dbg !48
  store i32 15, ptr addrspace(271) %7, align 4, !dbg !49
  ret void, !dbg !50
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ShenSave_Init(i32 noundef %0) local_unnamed_addr #1 !dbg !51 {
    #dbg_value(i32 %0, !53, !DIExpression(), !54)
  %2 = tail call ptr @Heap_Alloc(i32 noundef 24, i32 noundef 32, i32 noundef 0, i32 noundef 2) #4, !dbg !55
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !56
  store ptr addrspace(271) %3, ptr @gShenSave, align 4, !dbg !57
  %4 = tail call ptr @memset(ptr noundef %2, i32 noundef 0, i32 noundef 24) #4, !dbg !58
  %5 = load ptr addrspace(271), ptr @gMenuArc12, align 4, !dbg !59
  %6 = getelementptr inbounds i32, ptr addrspace(271) %5, i32 %0, !dbg !60
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !60
  %8 = and i32 %7, -4, !dbg !61
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 %8, !dbg !62
  %10 = load ptr addrspace(271), ptr @gShenSave, align 4, !dbg !63
  store ptr addrspace(271) %9, ptr addrspace(271) %10, align 4, !dbg !64
  %11 = load ptr addrspace(271), ptr @gShenSave, align 4, !dbg !65
  %12 = load ptr addrspace(271), ptr addrspace(271) %11, align 4, !dbg !66
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !65
  %14 = tail call ptr @Sprite_Unpack(ptr noundef %13, ptr noundef null, ptr noundef null) #4, !dbg !67
  %15 = addrspacecast ptr %14 to ptr addrspace(271), !dbg !68
  %16 = load ptr addrspace(271), ptr @gShenSave, align 4, !dbg !69
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 4, !dbg !70
  store ptr addrspace(271) %15, ptr addrspace(271) %17, align 4, !dbg !71
  %18 = load ptr addrspace(271), ptr @gShenSave, align 4, !dbg !72
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 4, !dbg !73
  %20 = load ptr addrspace(271), ptr addrspace(271) %19, align 4, !dbg !73
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 40, !dbg !74
  %22 = load i32, ptr addrspace(271) %21, align 4, !dbg !74
  %23 = and i32 %22, -4, !dbg !75
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 %23, !dbg !76
  %25 = addrspacecast ptr addrspace(271) %24 to ptr, !dbg !77
  tail call void @Dialog_Init(ptr noundef %25, ptr noundef null, i32 noundef 0) #4, !dbg !78
  tail call void @McFlow_Init(i32 noundef 1) #4, !dbg !79
  tail call void @McFlow_SetDoneCb(i32 noundef 0, ptr noundef nonnull @ShenSave_OnFlowDone, i32 noundef 0) #4, !dbg !80
  tail call void @McFlow_SetDoneCb(i32 noundef 1, ptr noundef nonnull @ShenSave_OnFlowDone, i32 noundef 0) #4, !dbg !81
  ret void, !dbg !82
}

; Function Attrs: noimplicitfloat
declare !dbg !83 dso_local ptr @Heap_Alloc(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !88 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !91 dso_local ptr @Sprite_Unpack(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !95 dso_local void @Dialog_Init(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !99 dso_local void @McFlow_Init(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !100 dso_local void @McFlow_SetDoneCb(i32 noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ShenSave_Term() local_unnamed_addr #1 !dbg !104 {
  tail call void @Dialog_Term() #4, !dbg !107
  tail call void @McFlow_Term() #4, !dbg !108
  %1 = load ptr addrspace(271), ptr @gShenSave, align 4, !dbg !109
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 4, !dbg !111
  %3 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !111
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !112
  br i1 %4, label %10, label %5, !dbg !113

5:                                                ; preds = %0
  %6 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !114
  tail call void @Heap_Free(ptr noundef %6) #4, !dbg !116
  %7 = load ptr addrspace(271), ptr @gShenSave, align 4, !dbg !117
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 4, !dbg !118
  store ptr addrspace(271) null, ptr addrspace(271) %8, align 4, !dbg !119
  %9 = load ptr addrspace(271), ptr @gShenSave, align 4, !dbg !120
  br label %10, !dbg !122

10:                                               ; preds = %5, %0
  %11 = phi ptr addrspace(271) [ %9, %5 ], [ %1, %0 ], !dbg !120
  %12 = icmp eq ptr addrspace(271) %11, null, !dbg !123
  br i1 %12, label %15, label %13, !dbg !124

13:                                               ; preds = %10
  %14 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !125
  tail call void @Heap_Free(ptr noundef %14) #4, !dbg !127
  store ptr addrspace(271) null, ptr @gShenSave, align 4, !dbg !128
  br label %15, !dbg !129

15:                                               ; preds = %13, %10
  ret void, !dbg !130
}

; Function Attrs: noimplicitfloat
declare !dbg !131 dso_local void @Dialog_Term() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !132 dso_local void @McFlow_Term() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !133 dso_local void @Heap_Free(ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @ShenSave_Draw() local_unnamed_addr #3 !dbg !136 {
  ret void, !dbg !137
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @ShenSave_Advance() local_unnamed_addr #3 !dbg !138 {
  ret void, !dbg !139
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @ShenSave_Update() local_unnamed_addr #3 !dbg !140 {
  ret void, !dbg !141
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @ShenSave_UpdateExit() local_unnamed_addr #1 !dbg !142 {
  %1 = load ptr addrspace(271), ptr @gShenSave, align 4, !dbg !145
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 8, !dbg !147
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !147
  %4 = and i32 %3, 1, !dbg !148
  %5 = icmp eq i32 %4, 0, !dbg !149
  br i1 %5, label %18, label %6, !dbg !150

6:                                                ; preds = %0
  %7 = and i32 %3, 2, !dbg !151
  %8 = icmp eq i32 %7, 0, !dbg !154
  br i1 %8, label %9, label %12, !dbg !155

9:                                                ; preds = %6
  %10 = or disjoint i32 %3, 2, !dbg !156
  store i32 %10, ptr addrspace(271) %2, align 4, !dbg !158
  tail call void @ColorFade_StartOut(i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 20) #4, !dbg !159
  %11 = load ptr addrspace(271), ptr @gShenSave, align 4, !dbg !160
  br label %12, !dbg !162

12:                                               ; preds = %9, %6
  %13 = phi ptr addrspace(271) [ %11, %9 ], [ %1, %6 ], !dbg !160
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 12, !dbg !163
  %15 = load i32, ptr addrspace(271) %14, align 4, !dbg !164
  %16 = add nsw i32 %15, -1, !dbg !165
  store i32 %16, ptr addrspace(271) %14, align 4, !dbg !166
  %17 = icmp eq i32 %16, 0, !dbg !167
  br i1 %17, label %19, label %18, !dbg !168

18:                                               ; preds = %12, %0
  br label %19, !dbg !169

19:                                               ; preds = %12, %18
  %20 = phi i32 [ 0, %18 ], [ 1, %12 ], !dbg !170
  ret i32 %20, !dbg !171
}

; Function Attrs: noimplicitfloat
declare !dbg !172 dso_local void @ColorFade_StartOut(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @ShenSave_Run(i32 noundef %0) local_unnamed_addr #1 !dbg !175 {
    #dbg_value(i32 %0, !179, !DIExpression(), !181)
  tail call void @ShenSave_Init(i32 noundef %0) #5, !dbg !182
  tail call void @ColorFade_StartIn(i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 20) #4, !dbg !183
  br label %2, !dbg !184

2:                                                ; preds = %26, %1
  tail call void @Gfx_BeginFrame() #4, !dbg !185
  tail call void @Pad_Update() #4, !dbg !188
  tail call void @ColorFade_Update() #4, !dbg !189
  tail call void @Snd_Update() #4, !dbg !190
  tail call void @ColorFade_Draw() #4, !dbg !191
  %3 = tail call i32 @McFlow_Update() #4, !dbg !192
  %4 = load ptr addrspace(271), ptr @gShenSave, align 4, !dbg !193
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 20, !dbg !194
  store i32 %3, ptr addrspace(271) %5, align 4, !dbg !195
  tail call void @Gfx_EndFrame(i32 noundef 1) #4, !dbg !196
  tail call void @Dma_Flush() #4, !dbg !197
  tail call void @File_Stub264D90() #4, !dbg !198
  %6 = load ptr addrspace(271), ptr @gShenSave, align 4, !dbg !199
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 8, !dbg !202
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !202
  %9 = and i32 %8, 1, !dbg !203
  %10 = icmp eq i32 %9, 0, !dbg !204
  br i1 %10, label %23, label %11, !dbg !205

11:                                               ; preds = %2
  %12 = and i32 %8, 2, !dbg !206
  %13 = icmp eq i32 %12, 0, !dbg !207
  br i1 %13, label %14, label %17, !dbg !208

14:                                               ; preds = %11
  %15 = or disjoint i32 %8, 2, !dbg !209
  store i32 %15, ptr addrspace(271) %7, align 4, !dbg !210
  tail call void @ColorFade_StartOut(i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 20) #4, !dbg !211
  %16 = load ptr addrspace(271), ptr @gShenSave, align 4, !dbg !212
  br label %17, !dbg !213

17:                                               ; preds = %14, %11
  %18 = phi ptr addrspace(271) [ %16, %14 ], [ %6, %11 ], !dbg !212
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 12, !dbg !214
  %20 = load i32, ptr addrspace(271) %19, align 4, !dbg !215
  %21 = add nsw i32 %20, -1, !dbg !216
  store i32 %21, ptr addrspace(271) %19, align 4, !dbg !217
  %22 = icmp eq i32 %21, 0, !dbg !218
  br i1 %22, label %38, label %23, !dbg !219

23:                                               ; preds = %2, %17
  %24 = tail call i32 @ColorFade_IsInDone() #4, !dbg !220
  %25 = icmp eq i32 %24, 0, !dbg !222
  br i1 %25, label %26, label %27, !dbg !223

26:                                               ; preds = %23, %27, %33
  br label %2, !dbg !185

27:                                               ; preds = %23
  %28 = load ptr addrspace(271), ptr @gShenSave, align 4, !dbg !224
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 8, !dbg !225
  %30 = load i32, ptr addrspace(271) %29, align 4, !dbg !225
  %31 = and i32 %30, 4, !dbg !226
  %32 = icmp eq i32 %31, 0, !dbg !227
  br i1 %32, label %33, label %26, !dbg !228

33:                                               ; preds = %27
  tail call void @McFlow_Start(i32 noundef 0) #4, !dbg !229
  %34 = load ptr addrspace(271), ptr @gShenSave, align 4, !dbg !231
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 8, !dbg !232
  %36 = load i32, ptr addrspace(271) %35, align 4, !dbg !233
  %37 = or i32 %36, 4, !dbg !234
  store i32 %37, ptr addrspace(271) %35, align 4, !dbg !235
  br label %26, !dbg !236

38:                                               ; preds = %17
  %39 = load ptr addrspace(271), ptr @gShenSave, align 4, !dbg !237
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 16, !dbg !238
  %41 = load i32, ptr addrspace(271) %40, align 4, !dbg !239
    #dbg_value(i32 %41, !180, !DIExpression(), !181)
  tail call void @Dialog_Term() #4, !dbg !240
  tail call void @McFlow_Term() #4, !dbg !242
  %42 = load ptr addrspace(271), ptr @gShenSave, align 4, !dbg !243
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 4, !dbg !244
  %44 = load ptr addrspace(271), ptr addrspace(271) %43, align 4, !dbg !244
  %45 = icmp eq ptr addrspace(271) %44, null, !dbg !245
  br i1 %45, label %51, label %46, !dbg !246

46:                                               ; preds = %38
  %47 = addrspacecast ptr addrspace(271) %44 to ptr, !dbg !247
  tail call void @Heap_Free(ptr noundef %47) #4, !dbg !248
  %48 = load ptr addrspace(271), ptr @gShenSave, align 4, !dbg !249
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 4, !dbg !250
  store ptr addrspace(271) null, ptr addrspace(271) %49, align 4, !dbg !251
  %50 = load ptr addrspace(271), ptr @gShenSave, align 4, !dbg !252
  br label %51, !dbg !253

51:                                               ; preds = %46, %38
  %52 = phi ptr addrspace(271) [ %50, %46 ], [ %42, %38 ], !dbg !252
  %53 = icmp eq ptr addrspace(271) %52, null, !dbg !254
  br i1 %53, label %56, label %54, !dbg !255

54:                                               ; preds = %51
  %55 = addrspacecast ptr addrspace(271) %52 to ptr, !dbg !256
  tail call void @Heap_Free(ptr noundef %55) #4, !dbg !257
  store ptr addrspace(271) null, ptr @gShenSave, align 4, !dbg !258
  br label %56, !dbg !259

56:                                               ; preds = %51, %54
  tail call void @Dma_ResetBuffers() #4, !dbg !260
  ret i32 %41, !dbg !261
}

; Function Attrs: noimplicitfloat
declare !dbg !262 dso_local void @ColorFade_StartIn(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !263 dso_local void @Gfx_BeginFrame() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !264 dso_local void @Pad_Update() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !265 dso_local void @ColorFade_Update() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !266 dso_local void @Snd_Update() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !268 dso_local void @ColorFade_Draw() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !269 dso_local i32 @McFlow_Update() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !270 dso_local void @Gfx_EndFrame(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !271 dso_local void @Dma_Flush() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !272 dso_local void @File_Stub264D90() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !273 dso_local i32 @ColorFade_IsInDone() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !274 dso_local void @McFlow_Start(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !275 dso_local void @Dma_ResetBuffers() local_unnamed_addr #2

attributes #0 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #5 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!28, !29, !30, !31, !32, !33, !34}
!llvm.ident = !{!35}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "gShenSave", scope: !2, file: !14, line: 39, type: !15, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C89, file: !3, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !13, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/src/src/sys/late_a_c.c", directory: "/src")
!4 = !{!5, !6, !10}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 32)
!7 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !8, line: 14, baseType: !9)
!8 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!9 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!10 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !11, size: 32)
!11 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !8, line: 18, baseType: !12)
!12 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!13 = !{!0}
!14 = !DIFile(filename: "src/sys/late_a_c.c", directory: "/src")
!15 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !16, size: 32)
!16 = !DIDerivedType(tag: DW_TAG_typedef, name: "ShenSave", file: !17, line: 145, baseType: !18)
!17 = !DIFile(filename: "include/sys/late_a.h", directory: "/src")
!18 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ShenSave", file: !17, line: 138, size: 192, elements: !19)
!19 = !{!20, !21, !22, !25, !26, !27}
!20 = !DIDerivedType(tag: DW_TAG_member, name: "pack", scope: !18, file: !17, line: 139, baseType: !6, size: 32)
!21 = !DIDerivedType(tag: DW_TAG_member, name: "res", scope: !18, file: !17, line: 140, baseType: !10, size: 32, offset: 32)
!22 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !18, file: !17, line: 141, baseType: !23, size: 32, offset: 64)
!23 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !8, line: 17, baseType: !24)
!24 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!25 = !DIDerivedType(tag: DW_TAG_member, name: "timer", scope: !18, file: !17, line: 142, baseType: !23, size: 32, offset: 96)
!26 = !DIDerivedType(tag: DW_TAG_member, name: "result", scope: !18, file: !17, line: 143, baseType: !23, size: 32, offset: 128)
!27 = !DIDerivedType(tag: DW_TAG_member, name: "flowState", scope: !18, file: !17, line: 144, baseType: !23, size: 32, offset: 160)
!28 = !{i32 7, !"Dwarf Version", i32 4}
!29 = !{i32 2, !"Debug Info Version", i32 3}
!30 = !{i32 1, !"wchar_size", i32 2}
!31 = !{i32 8, !"PIC Level", i32 2}
!32 = !{i32 7, !"uwtable", i32 2}
!33 = !{i32 1, !"MaxTLSAlign", i32 65536}
!34 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!35 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!36 = distinct !DISubprogram(name: "ShenSave_OnFlowDone", scope: !14, file: !14, line: 42, type: !37, scopeLine: 42, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !39, keyInstructions: true)
!37 = !DISubroutineType(types: !38)
!38 = !{null, !23}
!39 = !{!40}
!40 = !DILocalVariable(name: "arg", arg: 1, scope: !36, file: !14, line: 42, type: !23)
!41 = !DILocation(line: 0, scope: !36)
!42 = !DILocation(line: 43, column: 5, scope: !36)
!43 = !DILocation(line: 43, column: 16, scope: !36)
!44 = !DILocation(line: 43, column: 22, scope: !36)
!45 = !DILocation(line: 43, column: 22, scope: !36, atomGroup: 1, atomRank: 2)
!46 = !DILocation(line: 43, column: 22, scope: !36, atomGroup: 1, atomRank: 1)
!47 = !DILocation(line: 44, column: 5, scope: !36)
!48 = !DILocation(line: 44, column: 16, scope: !36)
!49 = !DILocation(line: 44, column: 22, scope: !36, atomGroup: 2, atomRank: 1)
!50 = !DILocation(line: 45, column: 1, scope: !36, atomGroup: 3, atomRank: 1)
!51 = distinct !DISubprogram(name: "ShenSave_Init", scope: !14, file: !14, line: 48, type: !37, scopeLine: 48, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !52, keyInstructions: true)
!52 = !{!53}
!53 = !DILocalVariable(name: "section", arg: 1, scope: !51, file: !14, line: 48, type: !23)
!54 = !DILocation(line: 0, scope: !51)
!55 = !DILocation(line: 49, column: 17, scope: !51, atomGroup: 1, atomRank: 3)
!56 = !DILocation(line: 49, column: 17, scope: !51, atomGroup: 1, atomRank: 2)
!57 = !DILocation(line: 49, column: 15, scope: !51, atomGroup: 1, atomRank: 1)
!58 = !DILocation(line: 50, column: 5, scope: !51)
!59 = !DILocation(line: 51, column: 72, scope: !51)
!60 = !DILocation(line: 51, column: 88, scope: !51)
!61 = !DILocation(line: 51, column: 141, scope: !51)
!62 = !DILocation(line: 51, column: 84, scope: !51, atomGroup: 2, atomRank: 2)
!63 = !DILocation(line: 51, column: 5, scope: !51)
!64 = !DILocation(line: 51, column: 21, scope: !51, atomGroup: 2, atomRank: 1)
!65 = !DILocation(line: 52, column: 36, scope: !51)
!66 = !DILocation(line: 52, column: 47, scope: !51)
!67 = !DILocation(line: 52, column: 22, scope: !51, atomGroup: 3, atomRank: 3)
!68 = !DILocation(line: 52, column: 22, scope: !51, atomGroup: 3, atomRank: 2)
!69 = !DILocation(line: 52, column: 5, scope: !51)
!70 = !DILocation(line: 52, column: 16, scope: !51)
!71 = !DILocation(line: 52, column: 20, scope: !51, atomGroup: 3, atomRank: 1)
!72 = !DILocation(line: 53, column: 66, scope: !51)
!73 = !DILocation(line: 53, column: 77, scope: !51)
!74 = !DILocation(line: 53, column: 86, scope: !51)
!75 = !DILocation(line: 53, column: 138, scope: !51)
!76 = !DILocation(line: 53, column: 82, scope: !51)
!77 = !DILocation(line: 53, column: 17, scope: !51)
!78 = !DILocation(line: 53, column: 5, scope: !51)
!79 = !DILocation(line: 54, column: 5, scope: !51)
!80 = !DILocation(line: 55, column: 5, scope: !51)
!81 = !DILocation(line: 56, column: 5, scope: !51)
!82 = !DILocation(line: 57, column: 1, scope: !51, atomGroup: 4, atomRank: 1)
!83 = !DISubprogram(name: "Heap_Alloc", scope: !84, file: !84, line: 23, type: !85, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!84 = !DIFile(filename: "include/sys/heap.h", directory: "/src")
!85 = !DISubroutineType(types: !86)
!86 = !{!87, !23, !11, !23, !23}
!87 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!88 = !DISubprogram(name: "memset", scope: !14, file: !14, line: 12, type: !89, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!89 = !DISubroutineType(types: !90)
!90 = !{!87, !87, !23, !11}
!91 = !DISubprogram(name: "Sprite_Unpack", scope: !14, file: !14, line: 14, type: !92, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!92 = !DISubroutineType(types: !93)
!93 = !{!87, !87, !87, !94}
!94 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !23, size: 64)
!95 = !DISubprogram(name: "Dialog_Init", scope: !14, file: !14, line: 26, type: !96, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!96 = !DISubroutineType(types: !97)
!97 = !{null, !98, !98, !23}
!98 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !11, size: 64)
!99 = !DISubprogram(name: "McFlow_Init", scope: !14, file: !14, line: 29, type: !37, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!100 = !DISubprogram(name: "McFlow_SetDoneCb", scope: !14, file: !14, line: 32, type: !101, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!101 = !DISubroutineType(types: !102)
!102 = !{null, !23, !103, !23}
!103 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !37, size: 64)
!104 = distinct !DISubprogram(name: "ShenSave_Term", scope: !14, file: !14, line: 60, type: !105, scopeLine: 60, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!105 = !DISubroutineType(types: !106)
!106 = !{null}
!107 = !DILocation(line: 61, column: 5, scope: !104)
!108 = !DILocation(line: 62, column: 5, scope: !104)
!109 = !DILocation(line: 63, column: 9, scope: !110)
!110 = distinct !DILexicalBlock(scope: !104, file: !14, line: 63, column: 9)
!111 = !DILocation(line: 63, column: 20, scope: !110)
!112 = !DILocation(line: 63, column: 24, scope: !110, atomGroup: 1, atomRank: 2)
!113 = !DILocation(line: 63, column: 24, scope: !110, atomGroup: 1, atomRank: 1)
!114 = !DILocation(line: 64, column: 19, scope: !115)
!115 = distinct !DILexicalBlock(scope: !110, file: !14, line: 63, column: 30)
!116 = !DILocation(line: 64, column: 9, scope: !115)
!117 = !DILocation(line: 65, column: 9, scope: !115)
!118 = !DILocation(line: 65, column: 20, scope: !115)
!119 = !DILocation(line: 65, column: 24, scope: !115, atomGroup: 2, atomRank: 1)
!120 = !DILocation(line: 67, column: 9, scope: !121)
!121 = distinct !DILexicalBlock(scope: !104, file: !14, line: 67, column: 9)
!122 = !DILocation(line: 66, column: 5, scope: !115)
!123 = !DILocation(line: 67, column: 19, scope: !121, atomGroup: 3, atomRank: 2)
!124 = !DILocation(line: 67, column: 19, scope: !121, atomGroup: 3, atomRank: 1)
!125 = !DILocation(line: 68, column: 19, scope: !126)
!126 = distinct !DILexicalBlock(scope: !121, file: !14, line: 67, column: 25)
!127 = !DILocation(line: 68, column: 9, scope: !126)
!128 = !DILocation(line: 69, column: 19, scope: !126, atomGroup: 4, atomRank: 1)
!129 = !DILocation(line: 70, column: 5, scope: !126)
!130 = !DILocation(line: 71, column: 1, scope: !104, atomGroup: 5, atomRank: 1)
!131 = !DISubprogram(name: "Dialog_Term", scope: !14, file: !14, line: 27, type: !105, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!132 = !DISubprogram(name: "McFlow_Term", scope: !14, file: !14, line: 30, type: !105, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!133 = !DISubprogram(name: "Heap_Free", scope: !84, file: !84, line: 24, type: !134, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!134 = !DISubroutineType(types: !135)
!135 = !{null, !87}
!136 = distinct !DISubprogram(name: "ShenSave_Draw", scope: !14, file: !14, line: 74, type: !105, scopeLine: 74, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!137 = !DILocation(line: 75, column: 1, scope: !136, atomGroup: 1, atomRank: 1)
!138 = distinct !DISubprogram(name: "ShenSave_Advance", scope: !14, file: !14, line: 78, type: !105, scopeLine: 78, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!139 = !DILocation(line: 79, column: 1, scope: !138, atomGroup: 1, atomRank: 1)
!140 = distinct !DISubprogram(name: "ShenSave_Update", scope: !14, file: !14, line: 82, type: !105, scopeLine: 82, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!141 = !DILocation(line: 83, column: 1, scope: !140, atomGroup: 1, atomRank: 1)
!142 = distinct !DISubprogram(name: "ShenSave_UpdateExit", scope: !14, file: !14, line: 86, type: !143, scopeLine: 86, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!143 = !DISubroutineType(types: !144)
!144 = !{!23}
!145 = !DILocation(line: 87, column: 9, scope: !146)
!146 = distinct !DILexicalBlock(scope: !142, file: !14, line: 87, column: 9)
!147 = !DILocation(line: 87, column: 20, scope: !146)
!148 = !DILocation(line: 87, column: 26, scope: !146)
!149 = !DILocation(line: 87, column: 26, scope: !146, atomGroup: 1, atomRank: 2)
!150 = !DILocation(line: 87, column: 26, scope: !146, atomGroup: 1, atomRank: 1)
!151 = !DILocation(line: 88, column: 32, scope: !152)
!152 = distinct !DILexicalBlock(scope: !153, file: !14, line: 88, column: 13)
!153 = distinct !DILexicalBlock(scope: !146, file: !14, line: 87, column: 31)
!154 = !DILocation(line: 88, column: 32, scope: !152, atomGroup: 2, atomRank: 2)
!155 = !DILocation(line: 88, column: 13, scope: !152, atomGroup: 2, atomRank: 1)
!156 = !DILocation(line: 89, column: 30, scope: !157, atomGroup: 3, atomRank: 2)
!157 = distinct !DILexicalBlock(scope: !152, file: !14, line: 88, column: 38)
!158 = !DILocation(line: 89, column: 30, scope: !157, atomGroup: 3, atomRank: 1)
!159 = !DILocation(line: 90, column: 13, scope: !157)
!160 = !DILocation(line: 92, column: 15, scope: !161)
!161 = distinct !DILexicalBlock(scope: !153, file: !14, line: 92, column: 13)
!162 = !DILocation(line: 91, column: 9, scope: !157)
!163 = !DILocation(line: 92, column: 26, scope: !161)
!164 = !DILocation(line: 92, column: 13, scope: !161)
!165 = !DILocation(line: 92, column: 13, scope: !161, atomGroup: 4, atomRank: 2)
!166 = !DILocation(line: 92, column: 13, scope: !161, atomGroup: 4, atomRank: 1)
!167 = !DILocation(line: 92, column: 32, scope: !161, atomGroup: 5, atomRank: 2)
!168 = !DILocation(line: 92, column: 32, scope: !161, atomGroup: 5, atomRank: 1)
!169 = !DILocation(line: 96, column: 5, scope: !142, atomGroup: 7, atomRank: 1)
!170 = !DILocation(line: 0, scope: !142)
!171 = !DILocation(line: 97, column: 1, scope: !142, atomGroup: 8, atomRank: 1)
!172 = !DISubprogram(name: "ColorFade_StartOut", scope: !14, file: !14, line: 22, type: !173, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!173 = !DISubroutineType(types: !174)
!174 = !{null, !23, !23, !23, !23}
!175 = distinct !DISubprogram(name: "ShenSave_Run", scope: !14, file: !14, line: 105, type: !176, scopeLine: 105, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !178, keyInstructions: true)
!176 = !DISubroutineType(types: !177)
!177 = !{!23, !23}
!178 = !{!179, !180}
!179 = !DILocalVariable(name: "section", arg: 1, scope: !175, file: !14, line: 105, type: !23)
!180 = !DILocalVariable(name: "ret", scope: !175, file: !14, line: 106, type: !23)
!181 = !DILocation(line: 0, scope: !175)
!182 = !DILocation(line: 108, column: 5, scope: !175)
!183 = !DILocation(line: 109, column: 5, scope: !175)
!184 = !DILocation(line: 110, column: 5, scope: !175)
!185 = !DILocation(line: 111, column: 9, scope: !186)
!186 = distinct !DILexicalBlock(scope: !187, file: !14, line: 110, column: 14)
!187 = distinct !DILexicalBlock(scope: !175, file: !14, line: 110, column: 5)
!188 = !DILocation(line: 112, column: 9, scope: !186)
!189 = !DILocation(line: 113, column: 9, scope: !186)
!190 = !DILocation(line: 114, column: 9, scope: !186)
!191 = !DILocation(line: 117, column: 9, scope: !186)
!192 = !DILocation(line: 118, column: 32, scope: !186, atomGroup: 1, atomRank: 2)
!193 = !DILocation(line: 118, column: 9, scope: !186)
!194 = !DILocation(line: 118, column: 20, scope: !186)
!195 = !DILocation(line: 118, column: 30, scope: !186, atomGroup: 1, atomRank: 1)
!196 = !DILocation(line: 119, column: 9, scope: !186)
!197 = !DILocation(line: 120, column: 9, scope: !186)
!198 = !DILocation(line: 121, column: 9, scope: !186)
!199 = !DILocation(line: 87, column: 9, scope: !146, inlinedAt: !200)
!200 = distinct !DILocation(line: 122, column: 13, scope: !201)
!201 = distinct !DILexicalBlock(scope: !186, file: !14, line: 122, column: 13)
!202 = !DILocation(line: 87, column: 20, scope: !146, inlinedAt: !200)
!203 = !DILocation(line: 87, column: 26, scope: !146, inlinedAt: !200)
!204 = !DILocation(line: 87, column: 26, scope: !146, inlinedAt: !200, atomGroup: 1, atomRank: 2)
!205 = !DILocation(line: 87, column: 26, scope: !146, inlinedAt: !200, atomGroup: 1, atomRank: 1)
!206 = !DILocation(line: 88, column: 32, scope: !152, inlinedAt: !200)
!207 = !DILocation(line: 88, column: 32, scope: !152, inlinedAt: !200, atomGroup: 2, atomRank: 2)
!208 = !DILocation(line: 88, column: 13, scope: !152, inlinedAt: !200, atomGroup: 2, atomRank: 1)
!209 = !DILocation(line: 89, column: 30, scope: !157, inlinedAt: !200, atomGroup: 3, atomRank: 2)
!210 = !DILocation(line: 89, column: 30, scope: !157, inlinedAt: !200, atomGroup: 3, atomRank: 1)
!211 = !DILocation(line: 90, column: 13, scope: !157, inlinedAt: !200)
!212 = !DILocation(line: 92, column: 15, scope: !161, inlinedAt: !200)
!213 = !DILocation(line: 91, column: 9, scope: !157, inlinedAt: !200)
!214 = !DILocation(line: 92, column: 26, scope: !161, inlinedAt: !200)
!215 = !DILocation(line: 92, column: 13, scope: !161, inlinedAt: !200)
!216 = !DILocation(line: 92, column: 13, scope: !161, inlinedAt: !200, atomGroup: 4, atomRank: 2)
!217 = !DILocation(line: 92, column: 13, scope: !161, inlinedAt: !200, atomGroup: 4, atomRank: 1)
!218 = !DILocation(line: 92, column: 32, scope: !161, inlinedAt: !200, atomGroup: 5, atomRank: 2)
!219 = !DILocation(line: 92, column: 32, scope: !161, inlinedAt: !200, atomGroup: 5, atomRank: 1)
!220 = !DILocation(line: 125, column: 13, scope: !221)
!221 = distinct !DILexicalBlock(scope: !186, file: !14, line: 125, column: 13)
!222 = !DILocation(line: 125, column: 13, scope: !221, atomGroup: 4, atomRank: 2)
!223 = !DILocation(line: 125, column: 34, scope: !221, atomGroup: 4, atomRank: 1)
!224 = !DILocation(line: 125, column: 39, scope: !221)
!225 = !DILocation(line: 125, column: 50, scope: !221)
!226 = !DILocation(line: 125, column: 56, scope: !221)
!227 = !DILocation(line: 125, column: 56, scope: !221, atomGroup: 5, atomRank: 2)
!228 = !DILocation(line: 125, column: 34, scope: !221, atomGroup: 5, atomRank: 1)
!229 = !DILocation(line: 126, column: 13, scope: !230)
!230 = distinct !DILexicalBlock(scope: !221, file: !14, line: 125, column: 62)
!231 = !DILocation(line: 127, column: 13, scope: !230)
!232 = !DILocation(line: 127, column: 24, scope: !230)
!233 = !DILocation(line: 127, column: 30, scope: !230)
!234 = !DILocation(line: 127, column: 30, scope: !230, atomGroup: 6, atomRank: 2)
!235 = !DILocation(line: 127, column: 30, scope: !230, atomGroup: 6, atomRank: 1)
!236 = !DILocation(line: 128, column: 9, scope: !230)
!237 = !DILocation(line: 133, column: 11, scope: !175)
!238 = !DILocation(line: 133, column: 22, scope: !175)
!239 = !DILocation(line: 133, column: 22, scope: !175, atomGroup: 9, atomRank: 2)
!240 = !DILocation(line: 61, column: 5, scope: !104, inlinedAt: !241)
!241 = distinct !DILocation(line: 134, column: 5, scope: !175)
!242 = !DILocation(line: 62, column: 5, scope: !104, inlinedAt: !241)
!243 = !DILocation(line: 63, column: 9, scope: !110, inlinedAt: !241)
!244 = !DILocation(line: 63, column: 20, scope: !110, inlinedAt: !241)
!245 = !DILocation(line: 63, column: 24, scope: !110, inlinedAt: !241, atomGroup: 1, atomRank: 2)
!246 = !DILocation(line: 63, column: 24, scope: !110, inlinedAt: !241, atomGroup: 1, atomRank: 1)
!247 = !DILocation(line: 64, column: 19, scope: !115, inlinedAt: !241)
!248 = !DILocation(line: 64, column: 9, scope: !115, inlinedAt: !241)
!249 = !DILocation(line: 65, column: 9, scope: !115, inlinedAt: !241)
!250 = !DILocation(line: 65, column: 20, scope: !115, inlinedAt: !241)
!251 = !DILocation(line: 65, column: 24, scope: !115, inlinedAt: !241, atomGroup: 2, atomRank: 1)
!252 = !DILocation(line: 67, column: 9, scope: !121, inlinedAt: !241)
!253 = !DILocation(line: 66, column: 5, scope: !115, inlinedAt: !241)
!254 = !DILocation(line: 67, column: 19, scope: !121, inlinedAt: !241, atomGroup: 3, atomRank: 2)
!255 = !DILocation(line: 67, column: 19, scope: !121, inlinedAt: !241, atomGroup: 3, atomRank: 1)
!256 = !DILocation(line: 68, column: 19, scope: !126, inlinedAt: !241)
!257 = !DILocation(line: 68, column: 9, scope: !126, inlinedAt: !241)
!258 = !DILocation(line: 69, column: 19, scope: !126, inlinedAt: !241, atomGroup: 4, atomRank: 1)
!259 = !DILocation(line: 70, column: 5, scope: !126, inlinedAt: !241)
!260 = !DILocation(line: 135, column: 5, scope: !175)
!261 = !DILocation(line: 136, column: 5, scope: !175, atomGroup: 11, atomRank: 1)
!262 = !DISubprogram(name: "ColorFade_StartIn", scope: !14, file: !14, line: 21, type: !173, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!263 = !DISubprogram(name: "Gfx_BeginFrame", scope: !14, file: !14, line: 17, type: !105, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!264 = !DISubprogram(name: "Pad_Update", scope: !14, file: !14, line: 16, type: !105, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!265 = !DISubprogram(name: "ColorFade_Update", scope: !14, file: !14, line: 23, type: !105, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!266 = !DISubprogram(name: "Snd_Update", scope: !267, file: !267, line: 189, type: !105, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!267 = !DIFile(filename: "include/sys/snd.h", directory: "/src")
!268 = !DISubprogram(name: "ColorFade_Draw", scope: !14, file: !14, line: 24, type: !105, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!269 = !DISubprogram(name: "McFlow_Update", scope: !14, file: !14, line: 33, type: !143, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!270 = !DISubprogram(name: "Gfx_EndFrame", scope: !14, file: !14, line: 18, type: !37, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!271 = !DISubprogram(name: "Dma_Flush", scope: !14, file: !14, line: 19, type: !105, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!272 = !DISubprogram(name: "File_Stub264D90", scope: !14, file: !14, line: 15, type: !105, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!273 = !DISubprogram(name: "ColorFade_IsInDone", scope: !14, file: !14, line: 25, type: !143, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!274 = !DISubprogram(name: "McFlow_Start", scope: !14, file: !14, line: 31, type: !37, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!275 = !DISubprogram(name: "Dma_ResetBuffers", scope: !14, file: !14, line: 20, type: !105, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
