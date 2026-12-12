; ModuleID = '/src/src/battle/hud_a_c.c'
source_filename = "/src/src/battle/hud_a_c.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

@gHudCaption = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudCaption_Draw() #0 !dbg !117 {
  %1 = tail call i32 @BtlGame_IsReplay() #2, !dbg !120
  %2 = icmp eq i32 %1, 0, !dbg !122
  br i1 %2, label %3, label %11, !dbg !123

3:                                                ; preds = %0
  %4 = load ptr addrspace(271), ptr @gHudCaption, align 4, !dbg !124
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4, !dbg !126
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !126
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 56, !dbg !124
  %8 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !127
  %9 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !128
  %10 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !129
  tail call void @HudSprite_Draw(ptr noundef %8, ptr noundef %10, i32 noundef 0) #2, !dbg !130
  br label %11, !dbg !131

11:                                               ; preds = %3, %0
  %12 = load ptr addrspace(271), ptr @gHudCaption, align 4, !dbg !132
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 4, !dbg !133
  %14 = load ptr addrspace(271), ptr addrspace(271) %13, align 4, !dbg !133
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 28, !dbg !132
  %16 = addrspacecast ptr addrspace(271) %15 to ptr, !dbg !134
  %17 = load ptr addrspace(271), ptr addrspace(271) %12, align 4, !dbg !135
  %18 = addrspacecast ptr addrspace(271) %17 to ptr, !dbg !136
  tail call void @HudSprite_Draw(ptr noundef %16, ptr noundef %18, i32 noundef 0) #2, !dbg !137
  ret void, !dbg !138
}

; Function Attrs: noimplicitfloat
declare !dbg !139 dso_local i32 @BtlGame_IsReplay() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !142 dso_local void @HudSprite_Draw(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudCaption_Update() #0 !dbg !147 {
  %1 = load ptr addrspace(271), ptr @gHudCaption, align 4, !dbg !153
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 4, !dbg !154
  %3 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !154
    #dbg_value(ptr addrspace(271) %3, !149, !DIExpression(DW_OP_plus_uconst, 56, DW_OP_stack_value), !155)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 12, !dbg !156
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !158
  %6 = tail call i32 @Ramp_Step(ptr noundef %5) #2, !dbg !159
  %7 = icmp eq i32 %6, 0, !dbg !160
  br i1 %7, label %12, label %8, !dbg !161

8:                                                ; preds = %0
  %9 = load ptr addrspace(271), ptr @gHudCaption, align 4, !dbg !162
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 12, !dbg !164
  %11 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !165
  tail call void @Ramp_Start(ptr noundef %11, float noundef 1.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00) #2, !dbg !166
  br label %12, !dbg !167

12:                                               ; preds = %8, %0
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 56, !dbg !168
    #dbg_value(ptr addrspace(271) %13, !149, !DIExpression(), !155)
  %14 = load ptr addrspace(271), ptr @gHudCaption, align 4, !dbg !169
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 28, !dbg !170
  %16 = load float, ptr addrspace(271) %15, align 4, !dbg !170
  %17 = fmul float %16, 0x400921FB40000000, !dbg !171
  %18 = fmul float %17, 2.000000e+00, !dbg !172
  %19 = tail call float @Mathf_Sin(float noundef %18) #2, !dbg !173
  %20 = fadd float %19, 1.000000e+00, !dbg !174
  %21 = fmul float %20, 5.000000e-01, !dbg !175
  %22 = fmul float %21, 6.400000e+01, !dbg !176
  %23 = fadd float %22, 6.400000e+01, !dbg !177
  %24 = fptoui float %23 to i8, !dbg !178
    #dbg_value(i8 %24, !150, !DIExpression(), !179)
    #dbg_value(ptr addrspace(271) %13, !152, !DIExpression(), !179)
  %25 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !180
  %26 = zext i8 %24 to i32, !dbg !181
  tail call void @HudSprite_SetColor(ptr noundef %25, i32 noundef 255, i32 noundef 255, i32 noundef 255, i32 noundef %26) #2, !dbg !182
  ret void, !dbg !183
}

; Function Attrs: noimplicitfloat
declare !dbg !184 dso_local i32 @Ramp_Step(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !188 dso_local void @Ramp_Start(ptr noundef, float noundef, float noundef, float noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !191 dso_local float @Mathf_Sin(float noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !195 dso_local void @HudSprite_SetColor(ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudCaption_Init(ptr noundef writeonly captures(none) initializes((0, 4)) %0, ptr noundef %1) local_unnamed_addr #0 !dbg !198 {
    #dbg_value(ptr %0, !203, !DIExpression(), !207)
    #dbg_value(ptr %1, !204, !DIExpression(), !207)
  %3 = tail call ptr @Heap_Alloc(i32 noundef 36, i32 noundef 32, i32 noundef 0, i32 noundef 2) #2, !dbg !208
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !209
  store ptr addrspace(271) %4, ptr @gHudCaption, align 4, !dbg !210
  %5 = tail call ptr @memset(ptr noundef %3, i32 noundef 0, i32 noundef 36) #2, !dbg !211
  %6 = tail call ptr @Heap_Alloc(i32 noundef 84, i32 noundef 32, i32 noundef 0, i32 noundef 2) #2, !dbg !212
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !213
  %8 = load ptr addrspace(271), ptr @gHudCaption, align 4, !dbg !214
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 4, !dbg !215
  store ptr addrspace(271) %7, ptr addrspace(271) %9, align 4, !dbg !216
  %10 = load ptr addrspace(271), ptr @gHudCaption, align 4, !dbg !217
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 4, !dbg !218
  %12 = load ptr addrspace(271), ptr addrspace(271) %11, align 4, !dbg !218
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !217
  %14 = tail call ptr @memset(ptr noundef %13, i32 noundef 0, i32 noundef 84) #2, !dbg !219
  %15 = tail call ptr @Heap_Alloc(i32 noundef 112, i32 noundef 32, i32 noundef 0, i32 noundef 2) #2, !dbg !220
  %16 = addrspacecast ptr %15 to ptr addrspace(271), !dbg !221
  %17 = load ptr addrspace(271), ptr @gHudCaption, align 4, !dbg !222
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 8, !dbg !223
  store ptr addrspace(271) %16, ptr addrspace(271) %18, align 4, !dbg !224
  %19 = load ptr addrspace(271), ptr @gHudCaption, align 4, !dbg !225
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 8, !dbg !226
  %21 = load ptr addrspace(271), ptr addrspace(271) %20, align 4, !dbg !226
  %22 = addrspacecast ptr addrspace(271) %21 to ptr, !dbg !225
  %23 = tail call ptr @memset(ptr noundef %22, i32 noundef 0, i32 noundef 112) #2, !dbg !227
  %24 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !228
  %25 = load ptr addrspace(271), ptr @gHudCaption, align 4, !dbg !229
  store ptr addrspace(271) %24, ptr addrspace(271) %25, align 4, !dbg !230
  %26 = load ptr addrspace(271), ptr @gHudCaption, align 4, !dbg !231
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 4, !dbg !232
  %28 = load ptr addrspace(271), ptr addrspace(271) %27, align 4, !dbg !232
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 28, !dbg !233
    #dbg_value(ptr addrspace(271) %29, !205, !DIExpression(), !207)
  %30 = addrspacecast ptr addrspace(271) %29 to ptr, !dbg !234
  tail call void @HudSprite_InitTex(ptr noundef %30, ptr noundef %1, i32 noundef 0, i32 noundef 0) #2, !dbg !235
  tail call void @HudSprite_Move(ptr noundef %30, i32 noundef 240, i32 noundef 19) #2, !dbg !236
  tail call void @HudSprite_Show(ptr noundef %30, i32 noundef 1) #2, !dbg !237
  %31 = load ptr addrspace(271), ptr @gHudCaption, align 4, !dbg !238
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 4, !dbg !239
  %33 = load ptr addrspace(271), ptr addrspace(271) %32, align 4, !dbg !239
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 56, !dbg !240
    #dbg_value(ptr addrspace(271) %34, !205, !DIExpression(), !207)
  %35 = addrspacecast ptr addrspace(271) %34 to ptr, !dbg !241
  tail call void @HudSprite_InitTex(ptr noundef %35, ptr noundef %1, i32 noundef 1, i32 noundef 0) #2, !dbg !242
  tail call void @HudSprite_Move(ptr noundef %35, i32 noundef 0, i32 noundef 386) #2, !dbg !243
  tail call void @HudSprite_Show(ptr noundef %35, i32 noundef 1) #2, !dbg !244
  %36 = load ptr addrspace(271), ptr @gHudCaption, align 4, !dbg !245
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 8, !dbg !246
  %38 = load ptr addrspace(271), ptr addrspace(271) %37, align 4, !dbg !246
    #dbg_value(ptr addrspace(271) %38, !206, !DIExpression(DW_OP_plus_uconst, 56, DW_OP_stack_value), !207)
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 88, !dbg !247
  store i32 2, ptr addrspace(271) %39, align 4, !dbg !248
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 72, !dbg !249
  store i32 0, ptr addrspace(271) %40, align 4, !dbg !250
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 76, !dbg !251
  store i32 0, ptr addrspace(271) %41, align 4, !dbg !252
  %42 = tail call ptr @Heap_Alloc(i32 noundef 8, i32 noundef 32, i32 noundef 0, i32 noundef 2) #2, !dbg !253
  %43 = addrspacecast ptr %42 to ptr addrspace(271), !dbg !254
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 92, !dbg !255
  store ptr addrspace(271) %43, ptr addrspace(271) %44, align 4, !dbg !256
  %45 = load i32, ptr addrspace(271) %39, align 4, !dbg !257
  %46 = shl i32 %45, 2, !dbg !258
  %47 = tail call ptr @memset(ptr noundef %42, i32 noundef 0, i32 noundef %46) #2, !dbg !259
  %48 = load ptr addrspace(271), ptr @gHudCaption, align 4, !dbg !260
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 4, !dbg !261
  %50 = load ptr addrspace(271), ptr addrspace(271) %49, align 4, !dbg !261
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 28, !dbg !262
  %52 = load ptr addrspace(271), ptr addrspace(271) %44, align 4, !dbg !263
  store ptr addrspace(271) %51, ptr addrspace(271) %52, align 4, !dbg !264
  %53 = load ptr addrspace(271), ptr @gHudCaption, align 4, !dbg !265
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %53, i32 4, !dbg !266
  %55 = load ptr addrspace(271), ptr addrspace(271) %54, align 4, !dbg !266
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %55, i32 56, !dbg !267
  %57 = load ptr addrspace(271), ptr addrspace(271) %44, align 4, !dbg !268
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 4, !dbg !269
  store ptr addrspace(271) %56, ptr addrspace(271) %58, align 4, !dbg !270
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 104, !dbg !271
  store ptr addrspace(271) addrspacecast (ptr @HudCaption_Update to ptr addrspace(271)), ptr addrspace(271) %59, align 4, !dbg !272
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 108, !dbg !273
  store ptr addrspace(271) addrspacecast (ptr @HudCaption_Draw to ptr addrspace(271)), ptr addrspace(271) %60, align 4, !dbg !274
  %61 = load ptr addrspace(271), ptr @gHudCaption, align 4, !dbg !275
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 8, !dbg !276
  %63 = load ptr addrspace(271), ptr addrspace(271) %62, align 4, !dbg !276
    #dbg_value(ptr addrspace(271) %63, !206, !DIExpression(), !207)
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 40, !dbg !277
  store i32 1, ptr addrspace(271) %64, align 4, !dbg !278
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 16, !dbg !279
  store i32 0, ptr addrspace(271) %65, align 4, !dbg !280
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 20, !dbg !281
  store i32 0, ptr addrspace(271) %66, align 4, !dbg !282
  %67 = tail call ptr @Heap_Alloc(i32 noundef 4, i32 noundef 32, i32 noundef 0, i32 noundef 2) #2, !dbg !283
  %68 = addrspacecast ptr %67 to ptr addrspace(271), !dbg !284
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 44, !dbg !285
  store ptr addrspace(271) %68, ptr addrspace(271) %69, align 4, !dbg !286
  %70 = load i32, ptr addrspace(271) %64, align 4, !dbg !287
  %71 = shl i32 %70, 2, !dbg !288
  %72 = tail call ptr @memset(ptr noundef %67, i32 noundef 0, i32 noundef %71) #2, !dbg !289
  %73 = load ptr addrspace(271), ptr @gHudCaption, align 4, !dbg !290
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 8, !dbg !291
  %75 = load ptr addrspace(271), ptr addrspace(271) %74, align 4, !dbg !291
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %75, i32 56, !dbg !292
  %77 = load ptr addrspace(271), ptr addrspace(271) %69, align 4, !dbg !293
  store ptr addrspace(271) %76, ptr addrspace(271) %77, align 4, !dbg !294
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 48, !dbg !295
  store ptr addrspace(271) null, ptr addrspace(271) %78, align 4, !dbg !296
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 52, !dbg !297
  store ptr addrspace(271) null, ptr addrspace(271) %79, align 4, !dbg !298
  %80 = load ptr addrspace(271), ptr @gHudCaption, align 4, !dbg !299
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %80, i32 8, !dbg !300
  %82 = load ptr addrspace(271), ptr addrspace(271) %81, align 4, !dbg !301
  store ptr addrspace(271) %82, ptr %0, align 4, !dbg !302
  ret void, !dbg !303
}

; Function Attrs: noimplicitfloat
declare !dbg !304 dso_local ptr @Heap_Alloc(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !309 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !312 dso_local void @HudSprite_InitTex(ptr noundef, ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !315 dso_local void @HudSprite_Move(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !318 dso_local void @HudSprite_Show(ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudCaption_Term() local_unnamed_addr #0 !dbg !321 {
  %1 = load ptr addrspace(271), ptr @gHudCaption, align 4, !dbg !324
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 4, !dbg !326
  %3 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !326
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !327
  br i1 %4, label %8, label %5, !dbg !328

5:                                                ; preds = %0
  %6 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !329
  tail call void @Heap_Free(ptr noundef %6) #2, !dbg !331
  %7 = load ptr addrspace(271), ptr @gHudCaption, align 4, !dbg !332
  br label %8, !dbg !336

8:                                                ; preds = %5, %0
  %9 = phi ptr addrspace(271) [ %7, %5 ], [ %1, %0 ], !dbg !332
    #dbg_value(i32 0, !323, !DIExpression(), !337)
    #dbg_value(i32 0, !323, !DIExpression(), !337)
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 8, !dbg !338
  %11 = load ptr addrspace(271), ptr addrspace(271) %10, align 4, !dbg !338
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 36, !dbg !339
  %13 = load ptr addrspace(271), ptr addrspace(271) %12, align 4, !dbg !339
  %14 = icmp eq ptr addrspace(271) %13, null, !dbg !340
  br i1 %14, label %20, label %15, !dbg !341

15:                                               ; preds = %8
  %16 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !342
  tail call void @Heap_Free(ptr noundef %16) #2, !dbg !344
  %17 = load ptr addrspace(271), ptr @gHudCaption, align 4, !dbg !345
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 8
  %19 = load ptr addrspace(271), ptr addrspace(271) %18, align 4, !dbg !347
  br label %20, !dbg !348

20:                                               ; preds = %15, %8
  %21 = phi ptr addrspace(271) [ %19, %15 ], [ %11, %8 ], !dbg !347
  %22 = phi ptr addrspace(271) [ %17, %15 ], [ %9, %8 ], !dbg !345
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 44, !dbg !349
  %24 = load ptr addrspace(271), ptr addrspace(271) %23, align 4, !dbg !349
  %25 = icmp eq ptr addrspace(271) %24, null, !dbg !350
  br i1 %25, label %31, label %26, !dbg !351

26:                                               ; preds = %20
  %27 = addrspacecast ptr addrspace(271) %24 to ptr, !dbg !352
  tail call void @Heap_Free(ptr noundef %27) #2, !dbg !354
  %28 = load ptr addrspace(271), ptr @gHudCaption, align 4, !dbg !332
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 8
  %30 = load ptr addrspace(271), ptr addrspace(271) %29, align 4, !dbg !338
  br label %31, !dbg !355

31:                                               ; preds = %20, %26
  %32 = phi ptr addrspace(271) [ %21, %20 ], [ %30, %26 ], !dbg !338
  %33 = phi ptr addrspace(271) [ %22, %20 ], [ %28, %26 ], !dbg !332
    #dbg_value(i32 1, !323, !DIExpression(), !337)
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 92, !dbg !339
  %35 = load ptr addrspace(271), ptr addrspace(271) %34, align 4, !dbg !339
  %36 = icmp eq ptr addrspace(271) %35, null, !dbg !356
  br i1 %36, label %42, label %37, !dbg !357

37:                                               ; preds = %31
  %38 = addrspacecast ptr addrspace(271) %35 to ptr, !dbg !342
  tail call void @Heap_Free(ptr noundef %38) #2, !dbg !344
  %39 = load ptr addrspace(271), ptr @gHudCaption, align 4, !dbg !345
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 8
  %41 = load ptr addrspace(271), ptr addrspace(271) %40, align 4, !dbg !347
  br label %42, !dbg !348

42:                                               ; preds = %37, %31
  %43 = phi ptr addrspace(271) [ %41, %37 ], [ %32, %31 ], !dbg !347
  %44 = phi ptr addrspace(271) [ %39, %37 ], [ %33, %31 ], !dbg !345
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 100, !dbg !349
  %46 = load ptr addrspace(271), ptr addrspace(271) %45, align 4, !dbg !349
  %47 = icmp eq ptr addrspace(271) %46, null, !dbg !358
  br i1 %47, label %53, label %48, !dbg !359

48:                                               ; preds = %42
  %49 = addrspacecast ptr addrspace(271) %46 to ptr, !dbg !352
  tail call void @Heap_Free(ptr noundef %49) #2, !dbg !354
  %50 = load ptr addrspace(271), ptr @gHudCaption, align 4, !dbg !360
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 8
  %52 = load ptr addrspace(271), ptr addrspace(271) %51, align 4, !dbg !362
  br label %53, !dbg !355

53:                                               ; preds = %48, %42
  %54 = phi ptr addrspace(271) [ %52, %48 ], [ %43, %42 ], !dbg !362
  %55 = phi ptr addrspace(271) [ %50, %48 ], [ %44, %42 ], !dbg !360
    #dbg_value(i32 2, !323, !DIExpression(), !337)
  %56 = icmp eq ptr addrspace(271) %54, null, !dbg !363
  br i1 %56, label %60, label %57, !dbg !364

57:                                               ; preds = %53
  %58 = addrspacecast ptr addrspace(271) %54 to ptr, !dbg !365
  tail call void @Heap_Free(ptr noundef %58) #2, !dbg !367
  %59 = load ptr addrspace(271), ptr @gHudCaption, align 4, !dbg !368
  br label %60, !dbg !370

60:                                               ; preds = %57, %53
  %61 = phi ptr addrspace(271) [ %59, %57 ], [ %55, %53 ], !dbg !368
  %62 = icmp eq ptr addrspace(271) %61, null, !dbg !371
  br i1 %62, label %65, label %63, !dbg !372

63:                                               ; preds = %60
  %64 = addrspacecast ptr addrspace(271) %61 to ptr, !dbg !373
  tail call void @Heap_Free(ptr noundef %64) #2, !dbg !375
  br label %65, !dbg !376

65:                                               ; preds = %63, %60
  ret void, !dbg !377
}

; Function Attrs: noimplicitfloat
declare !dbg !378 dso_local void @Heap_Free(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudCaption_Reset() local_unnamed_addr #0 !dbg !381 {
  %1 = load ptr addrspace(271), ptr @gHudCaption, align 4, !dbg !382
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 12, !dbg !383
  %3 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !384
  %4 = tail call ptr @memset(ptr noundef %3, i32 noundef 0, i32 noundef 24) #2, !dbg !385
  ret void, !dbg !386
}

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { nobuiltin noimplicitfloat nounwind "no-builtins" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!109, !110, !111, !112, !113, !114, !115}
!llvm.ident = !{!116}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "gHudCaption", scope: !2, file: !67, line: 21, type: !68, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C89, file: !3, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !66, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/src/src/battle/hud_a_c.c", directory: "/src")
!4 = !{!5, !8}
!5 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !6, line: 14, baseType: !7)
!6 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!7 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!8 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !9, size: 32)
!9 = !DISubroutineType(types: !10)
!10 = !{null, !11}
!11 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !12, size: 64)
!12 = !DIDerivedType(tag: DW_TAG_typedef, name: "HudNode", file: !13, line: 53, baseType: !14)
!13 = !DIFile(filename: "include/battle/hud_a.h", directory: "/src")
!14 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "HudNode", file: !13, line: 54, size: 448, elements: !15)
!15 = !{!16, !19, !22, !28, !29, !30, !31, !32, !33, !57, !58, !61, !65}
!16 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !14, file: !13, line: 55, baseType: !17, size: 32)
!17 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !6, line: 18, baseType: !18)
!18 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!19 = !DIDerivedType(tag: DW_TAG_member, name: "rot", scope: !14, file: !13, line: 56, baseType: !20, size: 32, offset: 32)
!20 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !6, line: 21, baseType: !21)
!21 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!22 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !14, file: !13, line: 57, baseType: !23, size: 64, offset: 64)
!23 = !DICompositeType(tag: DW_TAG_array_type, baseType: !24, size: 64, elements: !26)
!24 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !6, line: 17, baseType: !25)
!25 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!26 = !{!27}
!27 = !DISubrange(count: 2)
!28 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !14, file: !13, line: 58, baseType: !24, size: 32, offset: 128)
!29 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !14, file: !13, line: 59, baseType: !24, size: 32, offset: 160)
!30 = !DIDerivedType(tag: DW_TAG_member, name: "ofsX", scope: !14, file: !13, line: 60, baseType: !24, size: 32, offset: 192)
!31 = !DIDerivedType(tag: DW_TAG_member, name: "ofsY", scope: !14, file: !13, line: 61, baseType: !24, size: 32, offset: 224)
!32 = !DIDerivedType(tag: DW_TAG_member, name: "spriteCount", scope: !14, file: !13, line: 62, baseType: !17, size: 32, offset: 256)
!33 = !DIDerivedType(tag: DW_TAG_member, name: "sprites", scope: !14, file: !13, line: 63, baseType: !34, size: 32, offset: 288)
!34 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !35, size: 32)
!35 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !36, size: 32)
!36 = !DIDerivedType(tag: DW_TAG_typedef, name: "HudSprite", file: !13, line: 37, baseType: !37)
!37 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "HudSprite", file: !13, line: 29, size: 224, elements: !38)
!38 = !{!39, !40, !43, !44, !52, !53, !54, !55, !56}
!39 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !37, file: !13, line: 30, baseType: !17, size: 32)
!40 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !37, file: !13, line: 31, baseType: !41, size: 16, offset: 32)
!41 = !DIDerivedType(tag: DW_TAG_typedef, name: "s16", file: !6, line: 15, baseType: !42)
!42 = !DIBasicType(name: "short", size: 16, encoding: DW_ATE_signed)
!43 = !DIDerivedType(tag: DW_TAG_member, name: "texSub", scope: !37, file: !13, line: 32, baseType: !41, size: 16, offset: 48)
!44 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !37, file: !13, line: 33, baseType: !45, size: 64, offset: 64)
!45 = !DIDerivedType(tag: DW_TAG_typedef, name: "HudRect", file: !13, line: 26, baseType: !46)
!46 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "HudRect", file: !13, line: 21, size: 64, elements: !47)
!47 = !{!48, !49, !50, !51}
!48 = !DIDerivedType(tag: DW_TAG_member, name: "x0", scope: !46, file: !13, line: 22, baseType: !41, size: 16)
!49 = !DIDerivedType(tag: DW_TAG_member, name: "x1", scope: !46, file: !13, line: 23, baseType: !41, size: 16, offset: 16)
!50 = !DIDerivedType(tag: DW_TAG_member, name: "y0", scope: !46, file: !13, line: 24, baseType: !41, size: 16, offset: 32)
!51 = !DIDerivedType(tag: DW_TAG_member, name: "y1", scope: !46, file: !13, line: 25, baseType: !41, size: 16, offset: 48)
!52 = !DIDerivedType(tag: DW_TAG_member, name: "uv", scope: !37, file: !13, line: 35, baseType: !45, size: 64, offset: 128)
!53 = !DIDerivedType(tag: DW_TAG_member, name: "r", scope: !37, file: !13, line: 36, baseType: !5, size: 8, offset: 192)
!54 = !DIDerivedType(tag: DW_TAG_member, name: "g", scope: !37, file: !13, line: 36, baseType: !5, size: 8, offset: 200)
!55 = !DIDerivedType(tag: DW_TAG_member, name: "b", scope: !37, file: !13, line: 36, baseType: !5, size: 8, offset: 208)
!56 = !DIDerivedType(tag: DW_TAG_member, name: "a", scope: !37, file: !13, line: 36, baseType: !5, size: 8, offset: 216)
!57 = !DIDerivedType(tag: DW_TAG_member, name: "childCount", scope: !14, file: !13, line: 64, baseType: !17, size: 32, offset: 320)
!58 = !DIDerivedType(tag: DW_TAG_member, name: "children", scope: !14, file: !13, line: 65, baseType: !59, size: 32, offset: 352)
!59 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !60, size: 32)
!60 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !12, size: 32)
!61 = !DIDerivedType(tag: DW_TAG_member, name: "update", scope: !14, file: !13, line: 66, baseType: !62, size: 32, offset: 384)
!62 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !63, size: 32)
!63 = !DISubroutineType(types: !64)
!64 = !{null, null}
!65 = !DIDerivedType(tag: DW_TAG_member, name: "draw", scope: !14, file: !13, line: 68, baseType: !8, size: 32, offset: 416)
!66 = !{!0}
!67 = !DIFile(filename: "src/battle/hud_a_c.c", directory: "/src")
!68 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !69, size: 32)
!69 = !DIDerivedType(tag: DW_TAG_typedef, name: "HudCaption", file: !13, line: 150, baseType: !70)
!70 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "HudCaption", file: !13, line: 145, size: 288, elements: !71)
!71 = !{!72, !96, !97, !98}
!72 = !DIDerivedType(tag: DW_TAG_member, name: "res", scope: !70, file: !13, line: 146, baseType: !73, size: 32)
!73 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !74, size: 32)
!74 = !DIDerivedType(tag: DW_TAG_typedef, name: "HudRes", file: !13, line: 51, baseType: !75)
!75 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "HudRes", file: !13, line: 47, size: 160, elements: !76)
!76 = !{!77, !78, !82}
!77 = !DIDerivedType(tag: DW_TAG_member, name: "texCount", scope: !75, file: !13, line: 48, baseType: !24, size: 32)
!78 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !75, file: !13, line: 49, baseType: !79, size: 96, offset: 32)
!79 = !DICompositeType(tag: DW_TAG_array_type, baseType: !24, size: 96, elements: !80)
!80 = !{!81}
!81 = !DISubrange(count: 3)
!82 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !75, file: !13, line: 50, baseType: !83, size: 32, offset: 128)
!83 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !84, size: 32)
!84 = !DIDerivedType(tag: DW_TAG_typedef, name: "HudTex", file: !13, line: 44, baseType: !85)
!85 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "HudTex", file: !13, line: 40, size: 512, elements: !86)
!86 = !{!87, !91, !92}
!87 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !85, file: !13, line: 41, baseType: !88, size: 320)
!88 = !DICompositeType(tag: DW_TAG_array_type, baseType: !5, size: 320, elements: !89)
!89 = !{!90}
!90 = !DISubrange(count: 40)
!91 = !DIDerivedType(tag: DW_TAG_member, name: "mark", scope: !85, file: !13, line: 42, baseType: !24, size: 32, offset: 320)
!92 = !DIDerivedType(tag: DW_TAG_member, name: "unk2C", scope: !85, file: !13, line: 43, baseType: !93, size: 160, offset: 352)
!93 = !DICompositeType(tag: DW_TAG_array_type, baseType: !5, size: 160, elements: !94)
!94 = !{!95}
!95 = !DISubrange(count: 20)
!96 = !DIDerivedType(tag: DW_TAG_member, name: "sprites", scope: !70, file: !13, line: 147, baseType: !35, size: 32, offset: 32)
!97 = !DIDerivedType(tag: DW_TAG_member, name: "nodes", scope: !70, file: !13, line: 148, baseType: !60, size: 32, offset: 64)
!98 = !DIDerivedType(tag: DW_TAG_member, name: "pulse", scope: !70, file: !13, line: 149, baseType: !99, size: 192, offset: 96)
!99 = !DIDerivedType(tag: DW_TAG_typedef, name: "Ramp", file: !100, line: 37, baseType: !101)
!100 = !DIFile(filename: "include/sys/ramp.h", directory: "/src")
!101 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Ramp", file: !100, line: 30, size: 192, elements: !102)
!102 = !{!103, !104, !105, !106, !107, !108}
!103 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !101, file: !100, line: 31, baseType: !24, size: 32)
!104 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !101, file: !100, line: 32, baseType: !24, size: 32, offset: 32)
!105 = !DIDerivedType(tag: DW_TAG_member, name: "frames", scope: !101, file: !100, line: 33, baseType: !20, size: 32, offset: 64)
!106 = !DIDerivedType(tag: DW_TAG_member, name: "step", scope: !101, file: !100, line: 34, baseType: !20, size: 32, offset: 96)
!107 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !101, file: !100, line: 35, baseType: !20, size: 32, offset: 128)
!108 = !DIDerivedType(tag: DW_TAG_member, name: "target", scope: !101, file: !100, line: 36, baseType: !20, size: 32, offset: 160)
!109 = !{i32 7, !"Dwarf Version", i32 4}
!110 = !{i32 2, !"Debug Info Version", i32 3}
!111 = !{i32 1, !"wchar_size", i32 2}
!112 = !{i32 8, !"PIC Level", i32 2}
!113 = !{i32 7, !"uwtable", i32 2}
!114 = !{i32 1, !"MaxTLSAlign", i32 65536}
!115 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!116 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!117 = distinct !DISubprogram(name: "HudCaption_Draw", scope: !67, file: !67, line: 33, type: !118, scopeLine: 33, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!118 = !DISubroutineType(types: !119)
!119 = !{null}
!120 = !DILocation(line: 34, column: 10, scope: !121)
!121 = distinct !DILexicalBlock(scope: !117, file: !67, line: 34, column: 9)
!122 = !DILocation(line: 34, column: 10, scope: !121, atomGroup: 1, atomRank: 2)
!123 = !DILocation(line: 34, column: 9, scope: !121, atomGroup: 1, atomRank: 1)
!124 = !DILocation(line: 35, column: 25, scope: !125)
!125 = distinct !DILexicalBlock(scope: !121, file: !67, line: 34, column: 30)
!126 = !DILocation(line: 35, column: 38, scope: !125)
!127 = !DILocation(line: 35, column: 24, scope: !125)
!128 = !DILocation(line: 35, column: 63, scope: !125)
!129 = !DILocation(line: 35, column: 50, scope: !125)
!130 = !DILocation(line: 35, column: 9, scope: !125)
!131 = !DILocation(line: 36, column: 5, scope: !125)
!132 = !DILocation(line: 37, column: 21, scope: !117)
!133 = !DILocation(line: 37, column: 34, scope: !117)
!134 = !DILocation(line: 37, column: 20, scope: !117)
!135 = !DILocation(line: 37, column: 59, scope: !117)
!136 = !DILocation(line: 37, column: 46, scope: !117)
!137 = !DILocation(line: 37, column: 5, scope: !117)
!138 = !DILocation(line: 38, column: 1, scope: !117, atomGroup: 2, atomRank: 1)
!139 = !DISubprogram(name: "BtlGame_IsReplay", scope: !67, file: !67, line: 18, type: !140, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!140 = !DISubroutineType(types: !141)
!141 = !{!24}
!142 = !DISubprogram(name: "HudSprite_Draw", scope: !67, file: !67, line: 27, type: !143, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!143 = !DISubroutineType(types: !144)
!144 = !{null, !145, !146, !24}
!145 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !36, size: 64)
!146 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !74, size: 64)
!147 = distinct !DISubprogram(name: "HudCaption_Update", scope: !67, file: !67, line: 42, type: !118, scopeLine: 42, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !148, keyInstructions: true)
!148 = !{!149, !150, !152}
!149 = !DILocalVariable(name: "spr", scope: !147, file: !67, line: 43, type: !35)
!150 = !DILocalVariable(name: "__r2l1", scope: !151, file: !67, line: 48, type: !5)
!151 = distinct !DILexicalBlock(scope: !147, file: !67, line: 48, column: 6)
!152 = !DILocalVariable(name: "__r2l2", scope: !151, file: !67, line: 48, type: !35)
!153 = !DILocation(line: 43, column: 39, scope: !147)
!154 = !DILocation(line: 43, column: 52, scope: !147)
!155 = !DILocation(line: 0, scope: !147)
!156 = !DILocation(line: 45, column: 33, scope: !157)
!157 = distinct !DILexicalBlock(scope: !147, file: !67, line: 45, column: 9)
!158 = !DILocation(line: 45, column: 19, scope: !157)
!159 = !DILocation(line: 45, column: 9, scope: !157)
!160 = !DILocation(line: 45, column: 9, scope: !157, atomGroup: 2, atomRank: 2)
!161 = !DILocation(line: 45, column: 9, scope: !157, atomGroup: 2, atomRank: 1)
!162 = !DILocation(line: 46, column: 21, scope: !163)
!163 = distinct !DILexicalBlock(scope: !157, file: !67, line: 45, column: 41)
!164 = !DILocation(line: 46, column: 34, scope: !163)
!165 = !DILocation(line: 46, column: 20, scope: !163)
!166 = !DILocation(line: 46, column: 9, scope: !163)
!167 = !DILocation(line: 47, column: 5, scope: !163)
!168 = !DILocation(line: 43, column: 39, scope: !147, atomGroup: 1, atomRank: 2)
!169 = !DILocation(line: 48, column: 46, scope: !151)
!170 = !DILocation(line: 48, column: 65, scope: !151)
!171 = !DILocation(line: 48, column: 71, scope: !151)
!172 = !DILocation(line: 48, column: 87, scope: !151)
!173 = !DILocation(line: 48, column: 36, scope: !151)
!174 = !DILocation(line: 48, column: 104, scope: !151)
!175 = !DILocation(line: 48, column: 121, scope: !151)
!176 = !DILocation(line: 48, column: 137, scope: !151)
!177 = !DILocation(line: 48, column: 153, scope: !151, atomGroup: 3, atomRank: 3)
!178 = !DILocation(line: 48, column: 30, scope: !151, atomGroup: 3, atomRank: 2)
!179 = !DILocation(line: 0, scope: !151)
!180 = !DILocation(line: 48, column: 219, scope: !151)
!181 = !DILocation(line: 48, column: 245, scope: !151)
!182 = !DILocation(line: 48, column: 200, scope: !151)
!183 = !DILocation(line: 49, column: 1, scope: !147, atomGroup: 5, atomRank: 1)
!184 = !DISubprogram(name: "Ramp_Step", scope: !100, file: !100, line: 41, type: !185, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!185 = !DISubroutineType(types: !186)
!186 = !{!24, !187}
!187 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !99, size: 64)
!188 = !DISubprogram(name: "Ramp_Start", scope: !100, file: !100, line: 40, type: !189, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!189 = !DISubroutineType(types: !190)
!190 = !{null, !187, !20, !20, !20}
!191 = !DISubprogram(name: "Mathf_Sin", scope: !192, file: !192, line: 13, type: !193, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!192 = !DIFile(filename: "include/sys/mathf.h", directory: "/src")
!193 = !DISubroutineType(types: !194)
!194 = !{!20, !20}
!195 = !DISubprogram(name: "HudSprite_SetColor", scope: !67, file: !67, line: 24, type: !196, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!196 = !DISubroutineType(types: !197)
!197 = !{null, !145, !24, !24, !24, !24}
!198 = distinct !DISubprogram(name: "HudCaption_Init", scope: !67, file: !67, line: 52, type: !199, scopeLine: 52, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !202, keyInstructions: true)
!199 = !DISubroutineType(types: !200)
!200 = !{null, !201, !146}
!201 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !60, size: 64)
!202 = !{!203, !204, !205, !206}
!203 = !DILocalVariable(name: "out", arg: 1, scope: !198, file: !67, line: 52, type: !201)
!204 = !DILocalVariable(name: "res", arg: 2, scope: !198, file: !67, line: 52, type: !146)
!205 = !DILocalVariable(name: "spr", scope: !198, file: !67, line: 53, type: !35)
!206 = !DILocalVariable(name: "node", scope: !198, file: !67, line: 54, type: !60)
!207 = !DILocation(line: 0, scope: !198)
!208 = !DILocation(line: 56, column: 19, scope: !198, atomGroup: 1, atomRank: 3)
!209 = !DILocation(line: 56, column: 19, scope: !198, atomGroup: 1, atomRank: 2)
!210 = !DILocation(line: 56, column: 17, scope: !198, atomGroup: 1, atomRank: 1)
!211 = !DILocation(line: 57, column: 5, scope: !198)
!212 = !DILocation(line: 58, column: 28, scope: !198, atomGroup: 2, atomRank: 3)
!213 = !DILocation(line: 58, column: 28, scope: !198, atomGroup: 2, atomRank: 2)
!214 = !DILocation(line: 58, column: 5, scope: !198)
!215 = !DILocation(line: 58, column: 18, scope: !198)
!216 = !DILocation(line: 58, column: 26, scope: !198, atomGroup: 2, atomRank: 1)
!217 = !DILocation(line: 59, column: 12, scope: !198)
!218 = !DILocation(line: 59, column: 25, scope: !198)
!219 = !DILocation(line: 59, column: 5, scope: !198)
!220 = !DILocation(line: 60, column: 26, scope: !198, atomGroup: 3, atomRank: 3)
!221 = !DILocation(line: 60, column: 26, scope: !198, atomGroup: 3, atomRank: 2)
!222 = !DILocation(line: 60, column: 5, scope: !198)
!223 = !DILocation(line: 60, column: 18, scope: !198)
!224 = !DILocation(line: 60, column: 24, scope: !198, atomGroup: 3, atomRank: 1)
!225 = !DILocation(line: 61, column: 12, scope: !198)
!226 = !DILocation(line: 61, column: 25, scope: !198)
!227 = !DILocation(line: 61, column: 5, scope: !198)
!228 = !DILocation(line: 62, column: 24, scope: !198, atomGroup: 4, atomRank: 2)
!229 = !DILocation(line: 62, column: 5, scope: !198)
!230 = !DILocation(line: 62, column: 22, scope: !198, atomGroup: 4, atomRank: 1)
!231 = !DILocation(line: 64, column: 12, scope: !198)
!232 = !DILocation(line: 64, column: 25, scope: !198)
!233 = !DILocation(line: 64, column: 12, scope: !198, atomGroup: 5, atomRank: 2)
!234 = !DILocation(line: 65, column: 23, scope: !198)
!235 = !DILocation(line: 65, column: 5, scope: !198)
!236 = !DILocation(line: 66, column: 5, scope: !198)
!237 = !DILocation(line: 67, column: 5, scope: !198)
!238 = !DILocation(line: 69, column: 12, scope: !198)
!239 = !DILocation(line: 69, column: 25, scope: !198)
!240 = !DILocation(line: 69, column: 12, scope: !198, atomGroup: 6, atomRank: 2)
!241 = !DILocation(line: 70, column: 23, scope: !198)
!242 = !DILocation(line: 70, column: 5, scope: !198)
!243 = !DILocation(line: 71, column: 5, scope: !198)
!244 = !DILocation(line: 72, column: 5, scope: !198)
!245 = !DILocation(line: 74, column: 13, scope: !198)
!246 = !DILocation(line: 74, column: 26, scope: !198)
!247 = !DILocation(line: 75, column: 11, scope: !198)
!248 = !DILocation(line: 75, column: 23, scope: !198, atomGroup: 8, atomRank: 1)
!249 = !DILocation(line: 76, column: 11, scope: !198)
!250 = !DILocation(line: 76, column: 13, scope: !198, atomGroup: 9, atomRank: 1)
!251 = !DILocation(line: 77, column: 11, scope: !198)
!252 = !DILocation(line: 77, column: 13, scope: !198, atomGroup: 10, atomRank: 1)
!253 = !DILocation(line: 78, column: 21, scope: !198, atomGroup: 11, atomRank: 3)
!254 = !DILocation(line: 78, column: 21, scope: !198, atomGroup: 11, atomRank: 2)
!255 = !DILocation(line: 78, column: 11, scope: !198)
!256 = !DILocation(line: 78, column: 19, scope: !198, atomGroup: 11, atomRank: 1)
!257 = !DILocation(line: 79, column: 36, scope: !198)
!258 = !DILocation(line: 79, column: 48, scope: !198)
!259 = !DILocation(line: 79, column: 5, scope: !198)
!260 = !DILocation(line: 80, column: 25, scope: !198)
!261 = !DILocation(line: 80, column: 38, scope: !198)
!262 = !DILocation(line: 80, column: 25, scope: !198, atomGroup: 12, atomRank: 2)
!263 = !DILocation(line: 80, column: 11, scope: !198)
!264 = !DILocation(line: 80, column: 22, scope: !198, atomGroup: 12, atomRank: 1)
!265 = !DILocation(line: 81, column: 25, scope: !198)
!266 = !DILocation(line: 81, column: 38, scope: !198)
!267 = !DILocation(line: 81, column: 25, scope: !198, atomGroup: 13, atomRank: 2)
!268 = !DILocation(line: 81, column: 11, scope: !198)
!269 = !DILocation(line: 81, column: 5, scope: !198)
!270 = !DILocation(line: 81, column: 22, scope: !198, atomGroup: 13, atomRank: 1)
!271 = !DILocation(line: 82, column: 11, scope: !198)
!272 = !DILocation(line: 82, column: 18, scope: !198, atomGroup: 14, atomRank: 1)
!273 = !DILocation(line: 83, column: 11, scope: !198)
!274 = !DILocation(line: 83, column: 16, scope: !198, atomGroup: 15, atomRank: 1)
!275 = !DILocation(line: 85, column: 13, scope: !198)
!276 = !DILocation(line: 85, column: 26, scope: !198)
!277 = !DILocation(line: 86, column: 11, scope: !198)
!278 = !DILocation(line: 86, column: 22, scope: !198, atomGroup: 17, atomRank: 1)
!279 = !DILocation(line: 87, column: 11, scope: !198)
!280 = !DILocation(line: 87, column: 13, scope: !198, atomGroup: 18, atomRank: 1)
!281 = !DILocation(line: 88, column: 11, scope: !198)
!282 = !DILocation(line: 88, column: 13, scope: !198, atomGroup: 19, atomRank: 1)
!283 = !DILocation(line: 89, column: 22, scope: !198, atomGroup: 20, atomRank: 3)
!284 = !DILocation(line: 89, column: 22, scope: !198, atomGroup: 20, atomRank: 2)
!285 = !DILocation(line: 89, column: 11, scope: !198)
!286 = !DILocation(line: 89, column: 20, scope: !198, atomGroup: 20, atomRank: 1)
!287 = !DILocation(line: 90, column: 37, scope: !198)
!288 = !DILocation(line: 90, column: 48, scope: !198)
!289 = !DILocation(line: 90, column: 5, scope: !198)
!290 = !DILocation(line: 91, column: 26, scope: !198)
!291 = !DILocation(line: 91, column: 39, scope: !198)
!292 = !DILocation(line: 91, column: 26, scope: !198, atomGroup: 21, atomRank: 2)
!293 = !DILocation(line: 91, column: 11, scope: !198)
!294 = !DILocation(line: 91, column: 23, scope: !198, atomGroup: 21, atomRank: 1)
!295 = !DILocation(line: 92, column: 11, scope: !198)
!296 = !DILocation(line: 92, column: 18, scope: !198, atomGroup: 22, atomRank: 1)
!297 = !DILocation(line: 93, column: 11, scope: !198)
!298 = !DILocation(line: 93, column: 16, scope: !198, atomGroup: 23, atomRank: 1)
!299 = !DILocation(line: 95, column: 12, scope: !198)
!300 = !DILocation(line: 95, column: 25, scope: !198)
!301 = !DILocation(line: 95, column: 25, scope: !198, atomGroup: 24, atomRank: 2)
!302 = !DILocation(line: 95, column: 10, scope: !198, atomGroup: 24, atomRank: 1)
!303 = !DILocation(line: 96, column: 1, scope: !198, atomGroup: 25, atomRank: 1)
!304 = !DISubprogram(name: "Heap_Alloc", scope: !305, file: !305, line: 23, type: !306, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!305 = !DIFile(filename: "include/sys/heap.h", directory: "/src")
!306 = !DISubroutineType(types: !307)
!307 = !{!308, !24, !17, !24, !24}
!308 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!309 = !DISubprogram(name: "memset", scope: !67, file: !67, line: 17, type: !310, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!310 = !DISubroutineType(types: !311)
!311 = !{!308, !308, !24, !17}
!312 = !DISubprogram(name: "HudSprite_InitTex", scope: !67, file: !67, line: 26, type: !313, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!313 = !DISubroutineType(types: !314)
!314 = !{null, !145, !146, !24, !24}
!315 = !DISubprogram(name: "HudSprite_Move", scope: !67, file: !67, line: 25, type: !316, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!316 = !DISubroutineType(types: !317)
!317 = !{null, !145, !24, !24}
!318 = !DISubprogram(name: "HudSprite_Show", scope: !67, file: !67, line: 23, type: !319, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!319 = !DISubroutineType(types: !320)
!320 = !{null, !145, !24}
!321 = distinct !DISubprogram(name: "HudCaption_Term", scope: !67, file: !67, line: 99, type: !118, scopeLine: 99, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !322, keyInstructions: true)
!322 = !{!323}
!323 = !DILocalVariable(name: "i", scope: !321, file: !67, line: 100, type: !24)
!324 = !DILocation(line: 102, column: 9, scope: !325)
!325 = distinct !DILexicalBlock(scope: !321, file: !67, line: 102, column: 9)
!326 = !DILocation(line: 102, column: 22, scope: !325)
!327 = !DILocation(line: 102, column: 30, scope: !325, atomGroup: 1, atomRank: 2)
!328 = !DILocation(line: 102, column: 30, scope: !325, atomGroup: 1, atomRank: 1)
!329 = !DILocation(line: 103, column: 19, scope: !330)
!330 = distinct !DILexicalBlock(scope: !325, file: !67, line: 102, column: 36)
!331 = !DILocation(line: 103, column: 9, scope: !330)
!332 = !DILocation(line: 106, column: 13, scope: !333)
!333 = distinct !DILexicalBlock(scope: !334, file: !67, line: 106, column: 13)
!334 = distinct !DILexicalBlock(scope: !335, file: !67, line: 105, column: 29)
!335 = distinct !DILexicalBlock(scope: !321, file: !67, line: 105, column: 5)
!336 = !DILocation(line: 104, column: 5, scope: !330)
!337 = !DILocation(line: 0, scope: !321)
!338 = !DILocation(line: 106, column: 26, scope: !333)
!339 = !DILocation(line: 106, column: 35, scope: !333)
!340 = !DILocation(line: 106, column: 43, scope: !333, atomGroup: 5, atomRank: 2)
!341 = !DILocation(line: 106, column: 43, scope: !333, atomGroup: 5, atomRank: 1)
!342 = !DILocation(line: 107, column: 23, scope: !343)
!343 = distinct !DILexicalBlock(scope: !333, file: !67, line: 106, column: 49)
!344 = !DILocation(line: 107, column: 13, scope: !343)
!345 = !DILocation(line: 109, column: 13, scope: !346)
!346 = distinct !DILexicalBlock(scope: !334, file: !67, line: 109, column: 13)
!347 = !DILocation(line: 109, column: 26, scope: !346)
!348 = !DILocation(line: 108, column: 9, scope: !343)
!349 = !DILocation(line: 109, column: 35, scope: !346)
!350 = !DILocation(line: 109, column: 44, scope: !346, atomGroup: 6, atomRank: 2)
!351 = !DILocation(line: 109, column: 44, scope: !346, atomGroup: 6, atomRank: 1)
!352 = !DILocation(line: 110, column: 23, scope: !353)
!353 = distinct !DILexicalBlock(scope: !346, file: !67, line: 109, column: 50)
!354 = !DILocation(line: 110, column: 13, scope: !353)
!355 = !DILocation(line: 111, column: 9, scope: !353)
!356 = !DILocation(line: 106, column: 43, scope: !333, atomGroup: 28, atomRank: 2)
!357 = !DILocation(line: 106, column: 43, scope: !333, atomGroup: 28, atomRank: 1)
!358 = !DILocation(line: 109, column: 44, scope: !346, atomGroup: 29, atomRank: 2)
!359 = !DILocation(line: 109, column: 44, scope: !346, atomGroup: 29, atomRank: 1)
!360 = !DILocation(line: 113, column: 9, scope: !361)
!361 = distinct !DILexicalBlock(scope: !321, file: !67, line: 113, column: 9)
!362 = !DILocation(line: 113, column: 22, scope: !361)
!363 = !DILocation(line: 113, column: 28, scope: !361, atomGroup: 9, atomRank: 2)
!364 = !DILocation(line: 113, column: 28, scope: !361, atomGroup: 9, atomRank: 1)
!365 = !DILocation(line: 114, column: 19, scope: !366)
!366 = distinct !DILexicalBlock(scope: !361, file: !67, line: 113, column: 34)
!367 = !DILocation(line: 114, column: 9, scope: !366)
!368 = !DILocation(line: 116, column: 9, scope: !369)
!369 = distinct !DILexicalBlock(scope: !321, file: !67, line: 116, column: 9)
!370 = !DILocation(line: 115, column: 5, scope: !366)
!371 = !DILocation(line: 116, column: 21, scope: !369, atomGroup: 10, atomRank: 2)
!372 = !DILocation(line: 116, column: 21, scope: !369, atomGroup: 10, atomRank: 1)
!373 = !DILocation(line: 117, column: 19, scope: !374)
!374 = distinct !DILexicalBlock(scope: !369, file: !67, line: 116, column: 27)
!375 = !DILocation(line: 117, column: 9, scope: !374)
!376 = !DILocation(line: 118, column: 5, scope: !374)
!377 = !DILocation(line: 119, column: 1, scope: !321, atomGroup: 11, atomRank: 1)
!378 = !DISubprogram(name: "Heap_Free", scope: !305, file: !305, line: 24, type: !379, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!379 = !DISubroutineType(types: !380)
!380 = !{null, !308}
!381 = distinct !DISubprogram(name: "HudCaption_Reset", scope: !67, file: !67, line: 122, type: !118, scopeLine: 122, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!382 = !DILocation(line: 123, column: 13, scope: !381)
!383 = !DILocation(line: 123, column: 26, scope: !381)
!384 = !DILocation(line: 123, column: 12, scope: !381)
!385 = !DILocation(line: 123, column: 5, scope: !381)
!386 = !DILocation(line: 124, column: 1, scope: !381, atomGroup: 1, atomRank: 1)
