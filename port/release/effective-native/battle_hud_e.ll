; ModuleID = '/tmp/bt3/src/battle/hud_e.c'
source_filename = "/tmp/bt3/src/battle/hud_e.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

@gHudNotice = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@gSaveData = external local_unnamed_addr global i32, align 4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudNotice_DrawBanner() #0 !dbg !123 {
  %1 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !126
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 4, !dbg !128
  %3 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !128
  %4 = load i32, ptr addrspace(271) %3, align 4, !dbg !129
  %5 = and i32 %4, 1, !dbg !130
  %6 = icmp eq i32 %5, 0, !dbg !131
  br i1 %6, label %7, label %12, !dbg !132

7:                                                ; preds = %0
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 27, !dbg !133
  %9 = load i8, ptr addrspace(271) %8, align 1, !dbg !133
  %10 = zext i8 %9 to i32, !dbg !134
  %11 = shl nuw nsw i32 %10, 1, !dbg !135
  br label %12, !dbg !136

12:                                               ; preds = %0, %7
  %13 = phi i32 [ %11, %7 ], [ 0, %0 ], !dbg !136
  %14 = tail call i32 @Port_EsenciaFinishCue(i32 noundef 7, i32 noundef %13) #3, !dbg !137
  %15 = icmp eq i32 %14, 0, !dbg !138
  br i1 %15, label %16, label %23, !dbg !139

16:                                               ; preds = %12
  tail call void @HudGfx_ClearAlpha() #3, !dbg !140
  %17 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !141
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 4, !dbg !142
  %19 = load ptr addrspace(271), ptr addrspace(271) %18, align 4, !dbg !142
  %20 = addrspacecast ptr addrspace(271) %19 to ptr, !dbg !143
  %21 = load ptr addrspace(271), ptr addrspace(271) %17, align 4, !dbg !144
  %22 = addrspacecast ptr addrspace(271) %21 to ptr, !dbg !145
  tail call void @HudSprite_Draw(ptr noundef %20, ptr noundef %22, i32 noundef 0) #3, !dbg !146
  br label %23, !dbg !147

23:                                               ; preds = %12, %16
  ret void, !dbg !148
}

; Function Attrs: noimplicitfloat
declare !dbg !149 dso_local i32 @Port_EsenciaFinishCue(i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !152 dso_local void @HudGfx_ClearAlpha() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !153 dso_local void @HudSprite_Draw(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudNotice_UpdateBanner() #0 !dbg !158 {
  %1 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !166
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 20, !dbg !167
    #dbg_value(ptr addrspace(271) %2, !160, !DIExpression(), !168)
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 4, !dbg !169
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 4, !dbg !169
    #dbg_value(ptr addrspace(271) %4, !162, !DIExpression(), !168)
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 364, !dbg !170
    #dbg_value(ptr addrspace(271) %5, !163, !DIExpression(), !168)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 12, !dbg !171
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !172
  switch i32 %7, label %102 [
    i32 0, label %8
    i32 1, label %19
    i32 2, label %45
    i32 3, label %69
    i32 4, label %78
    i32 5, label %99
  ], !dbg !173

8:                                                ; preds = %0
  %9 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !174
  tail call void @HudSprite_Show(ptr noundef %9, i32 noundef 1) #3, !dbg !176
  %10 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !177
  %11 = load ptr addrspace(271), ptr addrspace(271) %10, align 4, !dbg !178
  %12 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !177
  tail call void @HudSprite_InitTex(ptr noundef %9, ptr noundef %12, i32 noundef 6, i32 noundef 0) #3, !dbg !179
  tail call void @HudSprite_Center(ptr noundef %9) #3, !dbg !180
  %13 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !181
  tail call void @HudSprite_Show(ptr noundef %13, i32 noundef 0) #3, !dbg !182
  %14 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !183
  tail call void @Ramp_Start(ptr noundef %14, float noundef 0x3FD9999980000000, float noundef 1.000000e+00, float noundef 0.000000e+00) #3, !dbg !184
  %15 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !185
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 12, !dbg !186
  %17 = load i32, ptr addrspace(271) %16, align 4, !dbg !187
  %18 = add nsw i32 %17, 1, !dbg !188
  store i32 %18, ptr addrspace(271) %16, align 4, !dbg !189
  br label %19, !dbg !185

19:                                               ; preds = %0, %8
  %20 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !190
  %21 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !191
  %22 = tail call i32 @Ramp_Step(ptr noundef %20) #3, !dbg !192
    #dbg_value(i32 %22, !164, !DIExpression(), !168)
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 36, !dbg !193
  %24 = load float, ptr addrspace(271) %23, align 4, !dbg !193
  %25 = fmul float %24, 0x3FF921FB40000000, !dbg !194
  %26 = tail call float @Mathf_Sin(float noundef %25) #3, !dbg !195
    #dbg_value(float %26, !165, !DIExpression(), !168)
  %27 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !196
  %28 = load ptr addrspace(271), ptr addrspace(271) %27, align 4, !dbg !197
  %29 = addrspacecast ptr addrspace(271) %28 to ptr, !dbg !196
  tail call void @HudSprite_InitTex(ptr noundef %21, ptr noundef %29, i32 noundef 6, i32 noundef 0) #3, !dbg !198
  tail call void @HudSprite_Center(ptr noundef %21) #3, !dbg !199
  %30 = fmul float %26, -1.000000e+02, !dbg !200
  %31 = fptosi float %30 to i32, !dbg !201
  tail call void @HudSprite_Move(ptr noundef %21, i32 noundef 0, i32 noundef %31) #3, !dbg !202
  %32 = fsub float 1.000000e+00, %26, !dbg !203
    #dbg_value(float %32, !165, !DIExpression(), !168)
  %33 = fmul float %32, 1.280000e+02, !dbg !204
  %34 = fptoui float %33 to i32, !dbg !205
  %35 = and i32 %34, 255, !dbg !206
  tail call void @HudSprite_SetColor(ptr noundef %21, i32 noundef 128, i32 noundef 128, i32 noundef 128, i32 noundef %35) #3, !dbg !207
  %36 = icmp eq i32 %22, 0, !dbg !208
  br i1 %36, label %102, label %37, !dbg !210

37:                                               ; preds = %19
  %38 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !211
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 20, !dbg !213
  %40 = addrspacecast ptr addrspace(271) %39 to ptr, !dbg !214
  tail call void @Ramp_Start(ptr noundef %40, float noundef 0x3FD70A3D60000000, float noundef 0.000000e+00, float noundef 1.000000e+00) #3, !dbg !215
  %41 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !216
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 12, !dbg !217
  %43 = load i32, ptr addrspace(271) %42, align 4, !dbg !218
  %44 = add nsw i32 %43, 1, !dbg !219
  store i32 %44, ptr addrspace(271) %42, align 4, !dbg !220
  br label %102, !dbg !221

45:                                               ; preds = %0
  %46 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !222
  %47 = tail call i32 @Ramp_Step(ptr noundef %46) #3, !dbg !223
    #dbg_value(i32 %47, !164, !DIExpression(), !168)
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 36, !dbg !224
  %49 = load float, ptr addrspace(271) %48, align 4, !dbg !224
  %50 = fmul float %49, 0x400921FB40000000, !dbg !225
  %51 = tail call float @Mathf_Sin(float noundef %50) #3, !dbg !226
  %52 = fmul float %51, 0x3FB9999980000000, !dbg !227
    #dbg_value(float %52, !165, !DIExpression(), !168)
  %53 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !228
  %54 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !229
  %55 = load ptr addrspace(271), ptr addrspace(271) %54, align 4, !dbg !230
  %56 = addrspacecast ptr addrspace(271) %55 to ptr, !dbg !229
  tail call void @HudSprite_InitTex(ptr noundef %53, ptr noundef %56, i32 noundef 6, i32 noundef 0) #3, !dbg !231
  tail call void @HudSprite_Center(ptr noundef %53) #3, !dbg !232
  %57 = fmul float %52, -1.000000e+02, !dbg !233
  %58 = fptosi float %57 to i32, !dbg !234
  tail call void @HudSprite_Move(ptr noundef %53, i32 noundef 0, i32 noundef %58) #3, !dbg !235
  %59 = fsub float 1.000000e+00, %52, !dbg !236
    #dbg_value(float %59, !165, !DIExpression(), !168)
  %60 = fmul float %59, 1.280000e+02, !dbg !237
  %61 = fptoui float %60 to i32, !dbg !238
  %62 = and i32 %61, 255, !dbg !239
  tail call void @HudSprite_SetColor(ptr noundef %53, i32 noundef 128, i32 noundef 128, i32 noundef 128, i32 noundef %62) #3, !dbg !240
  %63 = icmp eq i32 %47, 0, !dbg !241
  br i1 %63, label %102, label %64, !dbg !243

64:                                               ; preds = %45
  tail call void @Ramp_Start(ptr noundef %46, float noundef 0x3FFBAE1460000000, float noundef 1.000000e+00, float noundef 0.000000e+00) #3, !dbg !244
  %65 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !246
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 12, !dbg !247
  %67 = load i32, ptr addrspace(271) %66, align 4, !dbg !248
  %68 = add nsw i32 %67, 1, !dbg !249
  store i32 %68, ptr addrspace(271) %66, align 4, !dbg !250
  br label %102, !dbg !251

69:                                               ; preds = %0
  %70 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !252
  %71 = tail call i32 @Ramp_Step(ptr noundef %70) #3, !dbg !254
  %72 = icmp eq i32 %71, 0, !dbg !255
  br i1 %72, label %102, label %73, !dbg !256

73:                                               ; preds = %69
  tail call void @Ramp_Start(ptr noundef %70, float noundef 0x3FD9999980000000, float noundef 1.000000e+00, float noundef 0.000000e+00) #3, !dbg !257
  %74 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !259
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %74, i32 12, !dbg !260
  %76 = load i32, ptr addrspace(271) %75, align 4, !dbg !261
  %77 = add nsw i32 %76, 1, !dbg !262
  store i32 %77, ptr addrspace(271) %75, align 4, !dbg !263
  br label %102, !dbg !264

78:                                               ; preds = %0
  %79 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !265
  %80 = tail call i32 @Ramp_Step(ptr noundef %79) #3, !dbg !266
    #dbg_value(i32 %80, !164, !DIExpression(), !168)
  %81 = icmp eq i32 %80, 0, !dbg !267
  br i1 %81, label %88, label %82, !dbg !269

82:                                               ; preds = %78
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 27, !dbg !270
  store i8 0, ptr addrspace(271) %83, align 1, !dbg !272
  %84 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !273
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %84, i32 12, !dbg !274
  %86 = load i32, ptr addrspace(271) %85, align 4, !dbg !275
  %87 = add nsw i32 %86, 1, !dbg !276
  store i32 %87, ptr addrspace(271) %85, align 4, !dbg !277
  br label %102, !dbg !278

88:                                               ; preds = %78
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 36, !dbg !279
  %90 = load float, ptr addrspace(271) %89, align 4, !dbg !279
  %91 = tail call float @Port_powf(float noundef %90, float noundef 3.000000e+00) #3, !dbg !281
    #dbg_value(float %91, !165, !DIExpression(), !168)
  %92 = fmul float %91, 1.280000e+02, !dbg !282
  %93 = fptoui float %92 to i32, !dbg !283
  %94 = trunc i32 %93 to i8, !dbg !284
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 27, !dbg !285
  store i8 %94, ptr addrspace(271) %95, align 1, !dbg !286
  %96 = fmul float %91, 5.000000e-01, !dbg !287
  %97 = fadd float %96, 5.000000e-01, !dbg !288
    #dbg_value(float %97, !165, !DIExpression(), !168)
  %98 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !289
  tail call void @HudSprite_Scale(ptr noundef %98, float noundef %97, float noundef %97) #3, !dbg !290
  br label %102

99:                                               ; preds = %0
  %100 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !291
  tail call void @HudSprite_Show(ptr noundef %100, i32 noundef 0) #3, !dbg !292
  %101 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !293
  tail call void @HudSprite_Show(ptr noundef %101, i32 noundef 0) #3, !dbg !294
  br label %102, !dbg !295

102:                                              ; preds = %82, %88, %69, %73, %45, %64, %19, %37, %0, %99
  ret void, !dbg !296
}

; Function Attrs: noimplicitfloat
declare !dbg !297 dso_local void @HudSprite_Show(ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !300 dso_local void @HudSprite_InitTex(ptr noundef, ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !303 dso_local void @HudSprite_Center(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !306 dso_local void @Ramp_Start(ptr noundef, float noundef, float noundef, float noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !310 dso_local i32 @Ramp_Step(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !313 dso_local float @Mathf_Sin(float noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !317 dso_local void @HudSprite_Move(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !320 dso_local void @HudSprite_SetColor(ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !323 dso_local float @Port_powf(float noundef, float noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !326 dso_local void @HudSprite_Scale(ptr noundef, float noundef, float noundef) local_unnamed_addr #1

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 68404, 68461) i32 @HudNotice_GetVoiceBase() local_unnamed_addr #2 !dbg !329 {
  %1 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !332
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 5640, !dbg !334
  %3 = load i32, ptr addrspace(271) %2, align 8, !dbg !334
  %4 = and i32 %3, 1, !dbg !335
  %5 = icmp eq i32 %4, 0, !dbg !336
  %6 = select i1 %5, i32 68404, i32 68460, !dbg !337
  ret i32 %6, !dbg !338
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudNotice_Show(i32 noundef %0) local_unnamed_addr #0 !dbg !339 {
    #dbg_value(i32 %0, !343, !DIExpression(), !366)
  %2 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !367
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 4, !dbg !368
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 4, !dbg !368
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 364, !dbg !367
  %6 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !369
  tail call void @HudSprite_Show(ptr noundef %6, i32 noundef 0) #3, !dbg !370
    #dbg_value(i32 0, !345, !DIExpression(), !366)
    #dbg_value(i32 0, !345, !DIExpression(), !366)
  %7 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !371
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 4, !dbg !374
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !374
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 28, !dbg !371
  %11 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !375
  tail call void @HudSprite_Show(ptr noundef %11, i32 noundef 0) #3, !dbg !376
    #dbg_value(i32 1, !345, !DIExpression(), !366)
  %12 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !371
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 4, !dbg !374
  %14 = load ptr addrspace(271), ptr addrspace(271) %13, align 4, !dbg !374
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 56, !dbg !371
  %16 = addrspacecast ptr addrspace(271) %15 to ptr, !dbg !375
  tail call void @HudSprite_Show(ptr noundef %16, i32 noundef 0) #3, !dbg !376
    #dbg_value(i32 2, !345, !DIExpression(), !366)
  %17 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !371
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 4, !dbg !374
  %19 = load ptr addrspace(271), ptr addrspace(271) %18, align 4, !dbg !374
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 84, !dbg !371
  %21 = addrspacecast ptr addrspace(271) %20 to ptr, !dbg !375
  tail call void @HudSprite_Show(ptr noundef %21, i32 noundef 0) #3, !dbg !376
    #dbg_value(i32 3, !345, !DIExpression(), !366)
  %22 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !371
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 4, !dbg !374
  %24 = load ptr addrspace(271), ptr addrspace(271) %23, align 4, !dbg !374
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 112, !dbg !371
  %26 = addrspacecast ptr addrspace(271) %25 to ptr, !dbg !375
  tail call void @HudSprite_Show(ptr noundef %26, i32 noundef 0) #3, !dbg !376
    #dbg_value(i32 4, !345, !DIExpression(), !366)
  %27 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !371
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 4, !dbg !374
  %29 = load ptr addrspace(271), ptr addrspace(271) %28, align 4, !dbg !374
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 140, !dbg !371
  %31 = addrspacecast ptr addrspace(271) %30 to ptr, !dbg !375
  tail call void @HudSprite_Show(ptr noundef %31, i32 noundef 0) #3, !dbg !376
    #dbg_value(i32 5, !345, !DIExpression(), !366)
  %32 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !371
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 4, !dbg !374
  %34 = load ptr addrspace(271), ptr addrspace(271) %33, align 4, !dbg !374
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 168, !dbg !371
  %36 = addrspacecast ptr addrspace(271) %35 to ptr, !dbg !375
  tail call void @HudSprite_Show(ptr noundef %36, i32 noundef 0) #3, !dbg !376
    #dbg_value(i32 6, !345, !DIExpression(), !366)
  %37 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !371
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 4, !dbg !374
  %39 = load ptr addrspace(271), ptr addrspace(271) %38, align 4, !dbg !374
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 196, !dbg !371
  %41 = addrspacecast ptr addrspace(271) %40 to ptr, !dbg !375
  tail call void @HudSprite_Show(ptr noundef %41, i32 noundef 0) #3, !dbg !376
    #dbg_value(i32 7, !345, !DIExpression(), !366)
  %42 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !371
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 4, !dbg !374
  %44 = load ptr addrspace(271), ptr addrspace(271) %43, align 4, !dbg !374
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 224, !dbg !371
  %46 = addrspacecast ptr addrspace(271) %45 to ptr, !dbg !375
  tail call void @HudSprite_Show(ptr noundef %46, i32 noundef 0) #3, !dbg !376
    #dbg_value(i32 8, !345, !DIExpression(), !366)
  %47 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !371
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 4, !dbg !374
  %49 = load ptr addrspace(271), ptr addrspace(271) %48, align 4, !dbg !374
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 252, !dbg !371
  %51 = addrspacecast ptr addrspace(271) %50 to ptr, !dbg !375
  tail call void @HudSprite_Show(ptr noundef %51, i32 noundef 0) #3, !dbg !376
    #dbg_value(i32 9, !345, !DIExpression(), !366)
  %52 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !371
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 4, !dbg !374
  %54 = load ptr addrspace(271), ptr addrspace(271) %53, align 4, !dbg !374
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %54, i32 280, !dbg !371
  %56 = addrspacecast ptr addrspace(271) %55 to ptr, !dbg !375
  tail call void @HudSprite_Show(ptr noundef %56, i32 noundef 0) #3, !dbg !376
    #dbg_value(i32 10, !345, !DIExpression(), !366)
  %57 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !371
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 4, !dbg !374
  %59 = load ptr addrspace(271), ptr addrspace(271) %58, align 4, !dbg !374
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 308, !dbg !371
  %61 = addrspacecast ptr addrspace(271) %60 to ptr, !dbg !375
  tail call void @HudSprite_Show(ptr noundef %61, i32 noundef 0) #3, !dbg !376
    #dbg_value(i32 11, !345, !DIExpression(), !366)
  %62 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !371
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 4, !dbg !374
  %64 = load ptr addrspace(271), ptr addrspace(271) %63, align 4, !dbg !374
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 336, !dbg !371
  %66 = addrspacecast ptr addrspace(271) %65 to ptr, !dbg !375
  tail call void @HudSprite_Show(ptr noundef %66, i32 noundef 0) #3, !dbg !376
    #dbg_value(i32 12, !345, !DIExpression(), !366)
  %67 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !377
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %67, i32 4, !dbg !378
  %69 = load ptr addrspace(271), ptr addrspace(271) %68, align 4, !dbg !378
  %70 = addrspacecast ptr addrspace(271) %69 to ptr, !dbg !379
  tail call void @HudSprite_Show(ptr noundef %70, i32 noundef 0) #3, !dbg !380
  %71 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !381
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 8, !dbg !382
  %73 = load ptr addrspace(271), ptr addrspace(271) %72, align 4, !dbg !382
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 56, !dbg !383
    #dbg_value(ptr addrspace(271) %74, !344, !DIExpression(), !366)
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 60, !dbg !384
  store float 0.000000e+00, ptr addrspace(271) %75, align 4, !dbg !385
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 64, !dbg !386
  store float 0.000000e+00, ptr addrspace(271) %76, align 4, !dbg !387
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 68, !dbg !388
  store float 0.000000e+00, ptr addrspace(271) %77, align 4, !dbg !389
  %78 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !390
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %78, i32 12, !dbg !391
  store i32 0, ptr addrspace(271) %79, align 4, !dbg !392
  switch i32 %0, label %191 [
    i32 0, label %80
    i32 1, label %93
    i32 2, label %107
    i32 3, label %121
    i32 4, label %135
    i32 5, label %149
    i32 6, label %163
    i32 7, label %167
    i32 8, label %171
  ], !dbg !393

80:                                               ; preds = %1
  %81 = addrspacecast ptr addrspace(271) %74 to ptr, !dbg !394
  tail call void @HudNode_SetPos(ptr noundef %81, i32 noundef 256, i32 noundef 224) #3, !dbg !395
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 104, !dbg !396
  store ptr addrspace(271) addrspacecast (ptr @HudNotice_UpdateReady to ptr addrspace(271)), ptr addrspace(271) %82, align 4, !dbg !397
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 108, !dbg !398
  store ptr addrspace(271) addrspacecast (ptr @HudNotice_DrawReady to ptr addrspace(271)), ptr addrspace(271) %83, align 4, !dbg !399
  %84 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !400
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %84, i32 5640, !dbg !402
  %86 = load i32, ptr addrspace(271) %85, align 8, !dbg !402
  %87 = and i32 %86, 1, !dbg !403
  %88 = icmp eq i32 %87, 0, !dbg !404
  %89 = select i1 %88, i32 68404, i32 68460, !dbg !405
  %90 = tail call i32 @Battle_GetAnnouncer() #3, !dbg !406
  %91 = mul nsw i32 %90, 7, !dbg !407
  %92 = add nsw i32 %89, %91, !dbg !408
    #dbg_value(i32 %92, !346, !DIExpression(), !409)
  tail call void @StreamSe_PlayDefault(i32 noundef 0, i32 noundef %92) #3, !dbg !410
  br label %191, !dbg !411

93:                                               ; preds = %1
  %94 = addrspacecast ptr addrspace(271) %74 to ptr, !dbg !412
  tail call void @HudNode_SetPos(ptr noundef %94, i32 noundef 256, i32 noundef 224) #3, !dbg !413
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 104, !dbg !414
  store ptr addrspace(271) addrspacecast (ptr @HudNotice_UpdateFight to ptr addrspace(271)), ptr addrspace(271) %95, align 4, !dbg !415
  %96 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 108, !dbg !416
  store ptr addrspace(271) addrspacecast (ptr @HudNotice_DrawFight to ptr addrspace(271)), ptr addrspace(271) %96, align 4, !dbg !417
  %97 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !418
  %98 = getelementptr inbounds nuw i8, ptr addrspace(271) %97, i32 5640, !dbg !420
  %99 = load i32, ptr addrspace(271) %98, align 8, !dbg !420
  %100 = and i32 %99, 1, !dbg !421
  %101 = icmp eq i32 %100, 0, !dbg !422
  %102 = select i1 %101, i32 68404, i32 68460, !dbg !423
  %103 = tail call i32 @Battle_GetAnnouncer() #3, !dbg !424
  %104 = mul nsw i32 %103, 7, !dbg !425
  %105 = add i32 %104, 1, !dbg !426
  %106 = add i32 %105, %102, !dbg !427
    #dbg_value(i32 %106, !349, !DIExpression(), !428)
  tail call void @StreamSe_PlayDefault(i32 noundef 0, i32 noundef %106) #3, !dbg !429
  br label %191, !dbg !430

107:                                              ; preds = %1
  %108 = addrspacecast ptr addrspace(271) %74 to ptr, !dbg !431
  tail call void @HudNode_SetPos(ptr noundef %108, i32 noundef 256, i32 noundef 224) #3, !dbg !432
  %109 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 104, !dbg !433
  store ptr addrspace(271) addrspacecast (ptr @HudNotice_UpdateKo to ptr addrspace(271)), ptr addrspace(271) %109, align 4, !dbg !434
  %110 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 108, !dbg !435
  store ptr addrspace(271) addrspacecast (ptr @HudNotice_DrawKo to ptr addrspace(271)), ptr addrspace(271) %110, align 4, !dbg !436
  %111 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !437
  %112 = getelementptr inbounds nuw i8, ptr addrspace(271) %111, i32 5640, !dbg !439
  %113 = load i32, ptr addrspace(271) %112, align 8, !dbg !439
  %114 = and i32 %113, 1, !dbg !440
  %115 = icmp eq i32 %114, 0, !dbg !441
  %116 = select i1 %115, i32 68404, i32 68460, !dbg !442
  %117 = tail call i32 @Battle_GetAnnouncer() #3, !dbg !443
  %118 = mul nsw i32 %117, 7, !dbg !444
  %119 = add i32 %118, 2, !dbg !445
  %120 = add i32 %119, %116, !dbg !446
    #dbg_value(i32 %120, !351, !DIExpression(), !447)
  tail call void @StreamSe_PlayDefault(i32 noundef 0, i32 noundef %120) #3, !dbg !448
  br label %191, !dbg !449

121:                                              ; preds = %1
  %122 = addrspacecast ptr addrspace(271) %74 to ptr, !dbg !450
  tail call void @HudNode_SetPos(ptr noundef %122, i32 noundef 256, i32 noundef 224) #3, !dbg !451
  %123 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 104, !dbg !452
  store ptr addrspace(271) addrspacecast (ptr @HudNotice_UpdateBandA to ptr addrspace(271)), ptr addrspace(271) %123, align 4, !dbg !453
  %124 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 108, !dbg !454
  store ptr addrspace(271) addrspacecast (ptr @HudNotice_DrawBandA to ptr addrspace(271)), ptr addrspace(271) %124, align 4, !dbg !455
  %125 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !456
  %126 = getelementptr inbounds nuw i8, ptr addrspace(271) %125, i32 5640, !dbg !458
  %127 = load i32, ptr addrspace(271) %126, align 8, !dbg !458
  %128 = and i32 %127, 1, !dbg !459
  %129 = icmp eq i32 %128, 0, !dbg !460
  %130 = select i1 %129, i32 68404, i32 68460, !dbg !461
  %131 = tail call i32 @Battle_GetAnnouncer() #3, !dbg !462
  %132 = mul nsw i32 %131, 7, !dbg !463
  %133 = add i32 %132, 3, !dbg !464
  %134 = add i32 %133, %130, !dbg !465
    #dbg_value(i32 %134, !353, !DIExpression(), !466)
  tail call void @StreamSe_PlayDefault(i32 noundef 0, i32 noundef %134) #3, !dbg !467
  br label %191, !dbg !468

135:                                              ; preds = %1
  %136 = addrspacecast ptr addrspace(271) %74 to ptr, !dbg !469
  tail call void @HudNode_SetPos(ptr noundef %136, i32 noundef 256, i32 noundef 224) #3, !dbg !470
  %137 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 104, !dbg !471
  store ptr addrspace(271) addrspacecast (ptr @HudNotice_UpdateSpinA to ptr addrspace(271)), ptr addrspace(271) %137, align 4, !dbg !472
  %138 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 108, !dbg !473
  store ptr addrspace(271) addrspacecast (ptr @HudNotice_DrawSpin to ptr addrspace(271)), ptr addrspace(271) %138, align 4, !dbg !474
  %139 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !475
  %140 = getelementptr inbounds nuw i8, ptr addrspace(271) %139, i32 5640, !dbg !477
  %141 = load i32, ptr addrspace(271) %140, align 8, !dbg !477
  %142 = and i32 %141, 1, !dbg !478
  %143 = icmp eq i32 %142, 0, !dbg !479
  %144 = select i1 %143, i32 68404, i32 68460, !dbg !480
  %145 = tail call i32 @Battle_GetAnnouncer() #3, !dbg !481
  %146 = mul nsw i32 %145, 7, !dbg !482
  %147 = add i32 %146, 4, !dbg !483
  %148 = add i32 %147, %144, !dbg !484
    #dbg_value(i32 %148, !355, !DIExpression(), !485)
  tail call void @StreamSe_PlayDefault(i32 noundef 0, i32 noundef %148) #3, !dbg !486
  br label %191, !dbg !487

149:                                              ; preds = %1
  %150 = addrspacecast ptr addrspace(271) %74 to ptr, !dbg !488
  tail call void @HudNode_SetPos(ptr noundef %150, i32 noundef 256, i32 noundef 224) #3, !dbg !489
  %151 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 104, !dbg !490
  store ptr addrspace(271) addrspacecast (ptr @HudNotice_UpdateSpinB to ptr addrspace(271)), ptr addrspace(271) %151, align 4, !dbg !491
  %152 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 108, !dbg !492
  store ptr addrspace(271) addrspacecast (ptr @HudNotice_DrawSpin to ptr addrspace(271)), ptr addrspace(271) %152, align 4, !dbg !493
  %153 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !494
  %154 = getelementptr inbounds nuw i8, ptr addrspace(271) %153, i32 5640, !dbg !496
  %155 = load i32, ptr addrspace(271) %154, align 8, !dbg !496
  %156 = and i32 %155, 1, !dbg !497
  %157 = icmp eq i32 %156, 0, !dbg !498
  %158 = select i1 %157, i32 68404, i32 68460, !dbg !499
  %159 = tail call i32 @Battle_GetAnnouncer() #3, !dbg !500
  %160 = mul nsw i32 %159, 7, !dbg !501
  %161 = add i32 %160, 5, !dbg !502
  %162 = add i32 %161, %158, !dbg !503
    #dbg_value(i32 %162, !357, !DIExpression(), !504)
  tail call void @StreamSe_PlayDefault(i32 noundef 0, i32 noundef %162) #3, !dbg !505
  br label %191, !dbg !506

163:                                              ; preds = %1
  %164 = addrspacecast ptr addrspace(271) %74 to ptr, !dbg !507
  tail call void @HudNode_SetPos(ptr noundef %164, i32 noundef 256, i32 noundef 352) #3, !dbg !508
  %165 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 104, !dbg !509
  store ptr addrspace(271) addrspacecast (ptr @HudNotice_UpdateTrail to ptr addrspace(271)), ptr addrspace(271) %165, align 4, !dbg !510
  %166 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 108, !dbg !511
  store ptr addrspace(271) addrspacecast (ptr @HudNotice_DrawTrail to ptr addrspace(271)), ptr addrspace(271) %166, align 4, !dbg !512
  br label %191, !dbg !513

167:                                              ; preds = %1
  %168 = addrspacecast ptr addrspace(271) %74 to ptr, !dbg !514
  tail call void @HudNode_SetPos(ptr noundef %168, i32 noundef 256, i32 noundef 352) #3, !dbg !515
  %169 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 104, !dbg !516
  store ptr addrspace(271) addrspacecast (ptr @HudNotice_UpdateBanner to ptr addrspace(271)), ptr addrspace(271) %169, align 4, !dbg !517
  %170 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 108, !dbg !518
  store ptr addrspace(271) addrspacecast (ptr @HudNotice_DrawBanner to ptr addrspace(271)), ptr addrspace(271) %170, align 4, !dbg !519
  br label %191, !dbg !520

171:                                              ; preds = %1
  %172 = addrspacecast ptr addrspace(271) %74 to ptr, !dbg !521
  tail call void @HudNode_SetPos(ptr noundef %172, i32 noundef 256, i32 noundef 224) #3, !dbg !522
  %173 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 104, !dbg !523
  store ptr addrspace(271) addrspacecast (ptr @HudNotice_UpdateBandB to ptr addrspace(271)), ptr addrspace(271) %173, align 4, !dbg !524
  %174 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 108, !dbg !525
  store ptr addrspace(271) addrspacecast (ptr @HudNotice_DrawBandB to ptr addrspace(271)), ptr addrspace(271) %174, align 4, !dbg !526
  %175 = tail call i32 @Rand_Range(i32 noundef 2) #3, !dbg !527
  %176 = icmp eq i32 %175, 0, !dbg !528
  %177 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !529
  %178 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 5640, !dbg !531
  %179 = load i32, ptr addrspace(271) %178, align 8, !dbg !531
  %180 = and i32 %179, 1, !dbg !532
  %181 = icmp eq i32 %180, 0, !dbg !533
  %182 = select i1 %181, i32 68404, i32 68460, !dbg !534
  %183 = tail call i32 @Battle_GetAnnouncer() #3, !dbg !530
  %184 = mul nsw i32 %183, 7, !dbg !530
  br i1 %176, label %188, label %185, !dbg !535

185:                                              ; preds = %171
  %186 = add i32 %184, 2, !dbg !536
  %187 = add i32 %186, %182, !dbg !537
    #dbg_value(i32 %187, !359, !DIExpression(), !538)
  tail call void @StreamSe_PlayDefault(i32 noundef 0, i32 noundef %187) #3, !dbg !539
  br label %191, !dbg !540

188:                                              ; preds = %171
  %189 = add i32 %184, 3, !dbg !541
  %190 = add i32 %189, %182, !dbg !542
    #dbg_value(i32 %190, !363, !DIExpression(), !543)
  tail call void @StreamSe_PlayDefault(i32 noundef 0, i32 noundef %190) #3, !dbg !544
  br label %191

191:                                              ; preds = %185, %188, %1, %167, %163, %149, %135, %121, %107, %93, %80
  ret void, !dbg !545
}

; Function Attrs: noimplicitfloat
declare !dbg !546 dso_local void @HudNode_SetPos(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare dso_local void @HudNotice_UpdateReady(...) #1

; Function Attrs: noimplicitfloat
declare dso_local void @HudNotice_DrawReady(...) #1

; Function Attrs: noimplicitfloat
declare !dbg !550 dso_local i32 @Battle_GetAnnouncer() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !552 dso_local void @StreamSe_PlayDefault(i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare dso_local void @HudNotice_UpdateFight(...) #1

; Function Attrs: noimplicitfloat
declare dso_local void @HudNotice_DrawFight(...) #1

; Function Attrs: noimplicitfloat
declare dso_local void @HudNotice_UpdateKo(...) #1

; Function Attrs: noimplicitfloat
declare dso_local void @HudNotice_DrawKo(...) #1

; Function Attrs: noimplicitfloat
declare dso_local void @HudNotice_UpdateBandA(...) #1

; Function Attrs: noimplicitfloat
declare dso_local void @HudNotice_DrawBandA(...) #1

; Function Attrs: noimplicitfloat
declare dso_local void @HudNotice_UpdateSpinA(...) #1

; Function Attrs: noimplicitfloat
declare dso_local void @HudNotice_DrawSpin(...) #1

; Function Attrs: noimplicitfloat
declare dso_local void @HudNotice_UpdateSpinB(...) #1

; Function Attrs: noimplicitfloat
declare dso_local void @HudNotice_UpdateTrail(...) #1

; Function Attrs: noimplicitfloat
declare dso_local void @HudNotice_DrawTrail(...) #1

; Function Attrs: noimplicitfloat
declare dso_local void @HudNotice_UpdateBandB(...) #1

; Function Attrs: noimplicitfloat
declare dso_local void @HudNotice_DrawBandB(...) #1

; Function Attrs: noimplicitfloat
declare !dbg !556 dso_local i32 @Rand_Range(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudNotice_ShowReplayMark(i32 noundef %0) local_unnamed_addr #0 !dbg !560 {
    #dbg_value(i32 %0, !562, !DIExpression(), !563)
  %2 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !564
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 4, !dbg !565
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 4, !dbg !565
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 420, !dbg !564
  %6 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !566
  tail call void @HudSprite_Show(ptr noundef %6, i32 noundef %0) #3, !dbg !567
  ret void, !dbg !568
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudNotice_Init(ptr noundef writeonly captures(none) initializes((0, 4)) %0, ptr noundef %1) local_unnamed_addr #0 !dbg !569 {
    #dbg_value(ptr %0, !574, !DIExpression(), !581)
    #dbg_value(ptr %1, !575, !DIExpression(), !581)
    #dbg_value(i32 1, !578, !DIExpression(), !581)
    #dbg_value(i32 256, !579, !DIExpression(), !581)
    #dbg_value(i32 224, !580, !DIExpression(), !581)
  %3 = tail call ptr @Heap_Alloc(i32 noundef 116, i32 noundef 32, i32 noundef 0, i32 noundef 2) #3, !dbg !582
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !583
  store ptr addrspace(271) %4, ptr @gHudNotice, align 4, !dbg !584
  %5 = tail call ptr @memset(ptr noundef %3, i32 noundef 0, i32 noundef 116) #3, !dbg !585
  %6 = tail call ptr @Heap_Alloc(i32 noundef 448, i32 noundef 32, i32 noundef 0, i32 noundef 2) #3, !dbg !586
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !587
  %8 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !588
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 4, !dbg !589
  store ptr addrspace(271) %7, ptr addrspace(271) %9, align 4, !dbg !590
  %10 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !591
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 4, !dbg !592
  %12 = load ptr addrspace(271), ptr addrspace(271) %11, align 4, !dbg !592
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !591
  %14 = tail call ptr @memset(ptr noundef %13, i32 noundef 0, i32 noundef 448) #3, !dbg !593
  %15 = tail call ptr @Heap_Alloc(i32 noundef 224, i32 noundef 32, i32 noundef 0, i32 noundef 2) #3, !dbg !594
  %16 = addrspacecast ptr %15 to ptr addrspace(271), !dbg !595
  %17 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !596
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 8, !dbg !597
  store ptr addrspace(271) %16, ptr addrspace(271) %18, align 4, !dbg !598
  %19 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !599
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 8, !dbg !600
  %21 = load ptr addrspace(271), ptr addrspace(271) %20, align 4, !dbg !600
  %22 = addrspacecast ptr addrspace(271) %21 to ptr, !dbg !599
  %23 = tail call ptr @memset(ptr noundef %22, i32 noundef 0, i32 noundef 224) #3, !dbg !601
  %24 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !602
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 12, !dbg !603
  store i32 -1, ptr addrspace(271) %25, align 4, !dbg !604
  %26 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !605
  %27 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !606
  store ptr addrspace(271) %26, ptr addrspace(271) %27, align 4, !dbg !607
  %28 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !608
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 4, !dbg !609
  %30 = load ptr addrspace(271), ptr addrspace(271) %29, align 4, !dbg !609
    #dbg_value(ptr addrspace(271) %30, !576, !DIExpression(), !581)
  %31 = addrspacecast ptr addrspace(271) %30 to ptr, !dbg !610
  tail call void @HudSprite_InitTex(ptr noundef %31, ptr noundef %1, i32 noundef 0, i32 noundef 0) #3, !dbg !611
  tail call void @HudSprite_Center(ptr noundef %31) #3, !dbg !612
  tail call void @HudSprite_Show(ptr noundef %31, i32 noundef 0) #3, !dbg !613
  %32 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !614
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 4, !dbg !615
  %34 = load ptr addrspace(271), ptr addrspace(271) %33, align 4, !dbg !615
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 28, !dbg !616
    #dbg_value(ptr addrspace(271) %35, !576, !DIExpression(), !581)
  %36 = addrspacecast ptr addrspace(271) %35 to ptr, !dbg !617
  tail call void @HudSprite_InitTex(ptr noundef %36, ptr noundef %1, i32 noundef 0, i32 noundef 0) #3, !dbg !618
  tail call void @HudSprite_Center(ptr noundef %36) #3, !dbg !619
  tail call void @HudSprite_Show(ptr noundef %36, i32 noundef 0) #3, !dbg !620
  %37 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !621
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 4, !dbg !622
  %39 = load ptr addrspace(271), ptr addrspace(271) %38, align 4, !dbg !622
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 364, !dbg !623
    #dbg_value(ptr addrspace(271) %40, !576, !DIExpression(), !581)
  %41 = addrspacecast ptr addrspace(271) %40 to ptr, !dbg !624
  tail call void @HudSprite_InitTex(ptr noundef %41, ptr noundef %1, i32 noundef 7, i32 noundef 0) #3, !dbg !625
  tail call void @HudSprite_Center(ptr noundef %41) #3, !dbg !626
  tail call void @HudSprite_Show(ptr noundef %41, i32 noundef 0) #3, !dbg !627
  %42 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !628
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 4, !dbg !629
  %44 = load ptr addrspace(271), ptr addrspace(271) %43, align 4, !dbg !629
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 392, !dbg !630
    #dbg_value(ptr addrspace(271) %45, !576, !DIExpression(), !581)
  %46 = addrspacecast ptr addrspace(271) %45 to ptr, !dbg !631
  tail call void @HudSprite_Show(ptr noundef %46, i32 noundef 0) #3, !dbg !632
  tail call void @HudSprite_InitPlain(ptr noundef %46, i32 noundef 128, i32 noundef 128, i32 noundef 128, i32 noundef 128) #3, !dbg !633
  tail call void @HudSprite_Center(ptr noundef %46) #3, !dbg !634
  %47 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !635
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 4, !dbg !636
  %49 = load ptr addrspace(271), ptr addrspace(271) %48, align 4, !dbg !636
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 420, !dbg !637
    #dbg_value(ptr addrspace(271) %50, !576, !DIExpression(), !581)
  %51 = addrspacecast ptr addrspace(271) %50 to ptr, !dbg !638
  tail call void @HudSprite_Show(ptr noundef %51, i32 noundef 0) #3, !dbg !639
  tail call void @HudSprite_InitTex(ptr noundef %51, ptr noundef %1, i32 noundef 8, i32 noundef 0) #3, !dbg !640
  tail call void @HudSprite_Center(ptr noundef %51) #3, !dbg !641
  %52 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !642
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 8, !dbg !643
  %54 = load ptr addrspace(271), ptr addrspace(271) %53, align 4, !dbg !643
    #dbg_value(ptr addrspace(271) %54, !577, !DIExpression(DW_OP_plus_uconst, 112, DW_OP_stack_value), !581)
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %54, i32 128, !dbg !644
  store i32 0, ptr addrspace(271) %55, align 4, !dbg !645
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %54, i32 132, !dbg !646
  store i32 0, ptr addrspace(271) %56, align 4, !dbg !647
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %54, i32 144, !dbg !648
  store i32 1, ptr addrspace(271) %57, align 4, !dbg !649
  %58 = tail call ptr @Heap_Alloc(i32 noundef 4, i32 noundef 32, i32 noundef 0, i32 noundef 2) #3, !dbg !650
  %59 = addrspacecast ptr %58 to ptr addrspace(271), !dbg !651
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %54, i32 148, !dbg !652
  store ptr addrspace(271) %59, ptr addrspace(271) %60, align 4, !dbg !653
  %61 = load i32, ptr addrspace(271) %57, align 4, !dbg !654
  %62 = shl i32 %61, 2, !dbg !655
  %63 = tail call ptr @memset(ptr noundef %58, i32 noundef 0, i32 noundef %62) #3, !dbg !656
  %64 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !657
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 4, !dbg !658
  %66 = load ptr addrspace(271), ptr addrspace(271) %65, align 4, !dbg !658
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %66, i32 392, !dbg !659
  %68 = load ptr addrspace(271), ptr addrspace(271) %60, align 4, !dbg !660
  store ptr addrspace(271) %67, ptr addrspace(271) %68, align 4, !dbg !661
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %54, i32 160, !dbg !662
  store ptr addrspace(271) null, ptr addrspace(271) %69, align 4, !dbg !663
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %54, i32 164, !dbg !664
  store ptr addrspace(271) null, ptr addrspace(271) %70, align 4, !dbg !665
  %71 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !666
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 8, !dbg !667
  %73 = load ptr addrspace(271), ptr addrspace(271) %72, align 4, !dbg !667
    #dbg_value(ptr addrspace(271) %73, !577, !DIExpression(DW_OP_plus_uconst, 168, DW_OP_stack_value), !581)
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 184, !dbg !668
  store i32 256, ptr addrspace(271) %74, align 4, !dbg !669
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 188, !dbg !670
  store i32 50, ptr addrspace(271) %75, align 4, !dbg !671
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 200, !dbg !672
  store i32 1, ptr addrspace(271) %76, align 4, !dbg !673
  %77 = tail call ptr @Heap_Alloc(i32 noundef 4, i32 noundef 32, i32 noundef 0, i32 noundef 2) #3, !dbg !674
  %78 = addrspacecast ptr %77 to ptr addrspace(271), !dbg !675
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 204, !dbg !676
  store ptr addrspace(271) %78, ptr addrspace(271) %79, align 4, !dbg !677
  %80 = load i32, ptr addrspace(271) %76, align 4, !dbg !678
  %81 = shl i32 %80, 2, !dbg !679
  %82 = tail call ptr @memset(ptr noundef %77, i32 noundef 0, i32 noundef %81) #3, !dbg !680
  %83 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !681
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %83, i32 4, !dbg !682
  %85 = load ptr addrspace(271), ptr addrspace(271) %84, align 4, !dbg !682
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %85, i32 420, !dbg !683
  %87 = load ptr addrspace(271), ptr addrspace(271) %79, align 4, !dbg !684
  store ptr addrspace(271) %86, ptr addrspace(271) %87, align 4, !dbg !685
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 216, !dbg !686
  store ptr addrspace(271) null, ptr addrspace(271) %88, align 4, !dbg !687
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 220, !dbg !688
  store ptr addrspace(271) addrspacecast (ptr @HudNotice_DrawNode to ptr addrspace(271)), ptr addrspace(271) %89, align 4, !dbg !689
  %90 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !690
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %90, i32 8, !dbg !691
  %92 = load ptr addrspace(271), ptr addrspace(271) %91, align 4, !dbg !691
    #dbg_value(ptr addrspace(271) %92, !577, !DIExpression(DW_OP_plus_uconst, 56, DW_OP_stack_value), !581)
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %92, i32 72, !dbg !692
  store i32 256, ptr addrspace(271) %93, align 4, !dbg !693
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %92, i32 76, !dbg !694
  store i32 224, ptr addrspace(271) %94, align 4, !dbg !695
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %92, i32 88, !dbg !696
  store i32 3, ptr addrspace(271) %95, align 4, !dbg !697
  %96 = tail call ptr @Heap_Alloc(i32 noundef 12, i32 noundef 32, i32 noundef 0, i32 noundef 2) #3, !dbg !698
  %97 = addrspacecast ptr %96 to ptr addrspace(271), !dbg !699
  %98 = getelementptr inbounds nuw i8, ptr addrspace(271) %92, i32 92, !dbg !700
  store ptr addrspace(271) %97, ptr addrspace(271) %98, align 4, !dbg !701
  %99 = load i32, ptr addrspace(271) %95, align 4, !dbg !702
  %100 = shl i32 %99, 2, !dbg !703
  %101 = tail call ptr @memset(ptr noundef %96, i32 noundef 0, i32 noundef %100) #3, !dbg !704
  %102 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !705
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %102, i32 4, !dbg !706
  %104 = load ptr addrspace(271), ptr addrspace(271) %103, align 4, !dbg !706
  %105 = load ptr addrspace(271), ptr addrspace(271) %98, align 4, !dbg !707
  store ptr addrspace(271) %104, ptr addrspace(271) %105, align 4, !dbg !708
  %106 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !709
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %106, i32 4, !dbg !710
  %108 = load ptr addrspace(271), ptr addrspace(271) %107, align 4, !dbg !710
  %109 = getelementptr inbounds nuw i8, ptr addrspace(271) %108, i32 28, !dbg !711
  %110 = load ptr addrspace(271), ptr addrspace(271) %98, align 4, !dbg !712
  %111 = getelementptr inbounds nuw i8, ptr addrspace(271) %110, i32 4, !dbg !713
  store ptr addrspace(271) %109, ptr addrspace(271) %111, align 4, !dbg !714
  %112 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !715
  %113 = getelementptr inbounds nuw i8, ptr addrspace(271) %112, i32 4, !dbg !716
  %114 = load ptr addrspace(271), ptr addrspace(271) %113, align 4, !dbg !716
  %115 = getelementptr inbounds nuw i8, ptr addrspace(271) %114, i32 364, !dbg !717
  %116 = load ptr addrspace(271), ptr addrspace(271) %98, align 4, !dbg !718
  %117 = getelementptr inbounds nuw i8, ptr addrspace(271) %116, i32 8, !dbg !719
  store ptr addrspace(271) %115, ptr addrspace(271) %117, align 4, !dbg !720
  %118 = getelementptr inbounds nuw i8, ptr addrspace(271) %92, i32 104, !dbg !721
  store ptr addrspace(271) addrspacecast (ptr @HudNotice_UpdateReady to ptr addrspace(271)), ptr addrspace(271) %118, align 4, !dbg !722
  %119 = getelementptr inbounds nuw i8, ptr addrspace(271) %92, i32 108, !dbg !723
  store ptr addrspace(271) addrspacecast (ptr @HudNotice_DrawSpin to ptr addrspace(271)), ptr addrspace(271) %119, align 4, !dbg !724
  %120 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !725
  %121 = getelementptr inbounds nuw i8, ptr addrspace(271) %120, i32 8, !dbg !726
  %122 = load ptr addrspace(271), ptr addrspace(271) %121, align 4, !dbg !726
    #dbg_value(ptr addrspace(271) %122, !577, !DIExpression(), !581)
  %123 = getelementptr inbounds nuw i8, ptr addrspace(271) %122, i32 16, !dbg !727
  store i32 0, ptr addrspace(271) %123, align 4, !dbg !728
  %124 = getelementptr inbounds nuw i8, ptr addrspace(271) %122, i32 20, !dbg !729
  store i32 0, ptr addrspace(271) %124, align 4, !dbg !730
  %125 = getelementptr inbounds nuw i8, ptr addrspace(271) %122, i32 40, !dbg !731
  store i32 2, ptr addrspace(271) %125, align 4, !dbg !732
  %126 = tail call ptr @Heap_Alloc(i32 noundef 8, i32 noundef 32, i32 noundef 0, i32 noundef 2) #3, !dbg !733
  %127 = addrspacecast ptr %126 to ptr addrspace(271), !dbg !734
  %128 = getelementptr inbounds nuw i8, ptr addrspace(271) %122, i32 44, !dbg !735
  store ptr addrspace(271) %127, ptr addrspace(271) %128, align 4, !dbg !736
  %129 = load i32, ptr addrspace(271) %125, align 4, !dbg !737
  %130 = shl i32 %129, 2, !dbg !738
  %131 = tail call ptr @memset(ptr noundef %126, i32 noundef 0, i32 noundef %130) #3, !dbg !739
  %132 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !740
  %133 = getelementptr inbounds nuw i8, ptr addrspace(271) %132, i32 8, !dbg !741
  %134 = load ptr addrspace(271), ptr addrspace(271) %133, align 4, !dbg !741
  %135 = getelementptr inbounds nuw i8, ptr addrspace(271) %134, i32 56, !dbg !742
  %136 = load ptr addrspace(271), ptr addrspace(271) %128, align 4, !dbg !743
  store ptr addrspace(271) %135, ptr addrspace(271) %136, align 4, !dbg !744
  %137 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !745
  %138 = getelementptr inbounds nuw i8, ptr addrspace(271) %137, i32 8, !dbg !746
  %139 = load ptr addrspace(271), ptr addrspace(271) %138, align 4, !dbg !746
  %140 = getelementptr inbounds nuw i8, ptr addrspace(271) %139, i32 168, !dbg !747
  %141 = load ptr addrspace(271), ptr addrspace(271) %128, align 4, !dbg !748
  %142 = getelementptr inbounds nuw i8, ptr addrspace(271) %141, i32 4, !dbg !749
  store ptr addrspace(271) %140, ptr addrspace(271) %142, align 4, !dbg !750
  %143 = getelementptr inbounds nuw i8, ptr addrspace(271) %122, i32 48, !dbg !751
  store ptr addrspace(271) null, ptr addrspace(271) %143, align 4, !dbg !752
  %144 = getelementptr inbounds nuw i8, ptr addrspace(271) %122, i32 52, !dbg !753
  store ptr addrspace(271) null, ptr addrspace(271) %144, align 4, !dbg !754
  %145 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !755
  %146 = getelementptr inbounds nuw i8, ptr addrspace(271) %145, i32 8, !dbg !756
  %147 = load ptr addrspace(271), ptr addrspace(271) %146, align 4, !dbg !756
  store ptr addrspace(271) %147, ptr %0, align 4, !dbg !757
  ret void, !dbg !758
}

; Function Attrs: noimplicitfloat
declare !dbg !759 dso_local ptr @Heap_Alloc(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !764 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !767 dso_local void @HudSprite_InitPlain(ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare dso_local void @HudNotice_DrawNode(...) #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudNotice_Term() local_unnamed_addr #0 !dbg !768 {
  %1 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !771
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 4, !dbg !773
  %3 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !773
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !774
  br i1 %4, label %8, label %5, !dbg !775

5:                                                ; preds = %0
  %6 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !776
  tail call void @Heap_Free(ptr noundef %6) #3, !dbg !778
  %7 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !779
  br label %8, !dbg !783

8:                                                ; preds = %5, %0
  %9 = phi ptr addrspace(271) [ %7, %5 ], [ %1, %0 ], !dbg !779
    #dbg_value(i32 0, !770, !DIExpression(), !784)
    #dbg_value(i32 0, !770, !DIExpression(), !784)
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 8, !dbg !785
  %11 = load ptr addrspace(271), ptr addrspace(271) %10, align 4, !dbg !785
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 36, !dbg !786
  %13 = load ptr addrspace(271), ptr addrspace(271) %12, align 4, !dbg !786
  %14 = icmp eq ptr addrspace(271) %13, null, !dbg !787
  br i1 %14, label %20, label %15, !dbg !788

15:                                               ; preds = %8
  %16 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !789
  tail call void @Heap_Free(ptr noundef %16) #3, !dbg !791
  %17 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !792
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 8
  %19 = load ptr addrspace(271), ptr addrspace(271) %18, align 4, !dbg !794
  br label %20, !dbg !795

20:                                               ; preds = %15, %8
  %21 = phi ptr addrspace(271) [ %19, %15 ], [ %11, %8 ], !dbg !794
  %22 = phi ptr addrspace(271) [ %17, %15 ], [ %9, %8 ], !dbg !792
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 44, !dbg !796
  %24 = load ptr addrspace(271), ptr addrspace(271) %23, align 4, !dbg !796
  %25 = icmp eq ptr addrspace(271) %24, null, !dbg !797
  br i1 %25, label %31, label %26, !dbg !798

26:                                               ; preds = %20
  %27 = addrspacecast ptr addrspace(271) %24 to ptr, !dbg !799
  tail call void @Heap_Free(ptr noundef %27) #3, !dbg !801
  %28 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !779
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 8
  %30 = load ptr addrspace(271), ptr addrspace(271) %29, align 4, !dbg !785
  br label %31, !dbg !802

31:                                               ; preds = %20, %26
  %32 = phi ptr addrspace(271) [ %21, %20 ], [ %30, %26 ], !dbg !785
  %33 = phi ptr addrspace(271) [ %22, %20 ], [ %28, %26 ], !dbg !779
    #dbg_value(i32 1, !770, !DIExpression(), !784)
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 92, !dbg !786
  %35 = load ptr addrspace(271), ptr addrspace(271) %34, align 4, !dbg !786
  %36 = icmp eq ptr addrspace(271) %35, null, !dbg !803
  br i1 %36, label %42, label %37, !dbg !804

37:                                               ; preds = %31
  %38 = addrspacecast ptr addrspace(271) %35 to ptr, !dbg !789
  tail call void @Heap_Free(ptr noundef %38) #3, !dbg !791
  %39 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !792
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 8
  %41 = load ptr addrspace(271), ptr addrspace(271) %40, align 4, !dbg !794
  br label %42, !dbg !795

42:                                               ; preds = %37, %31
  %43 = phi ptr addrspace(271) [ %41, %37 ], [ %32, %31 ], !dbg !794
  %44 = phi ptr addrspace(271) [ %39, %37 ], [ %33, %31 ], !dbg !792
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 100, !dbg !796
  %46 = load ptr addrspace(271), ptr addrspace(271) %45, align 4, !dbg !796
  %47 = icmp eq ptr addrspace(271) %46, null, !dbg !805
  br i1 %47, label %53, label %48, !dbg !806

48:                                               ; preds = %42
  %49 = addrspacecast ptr addrspace(271) %46 to ptr, !dbg !799
  tail call void @Heap_Free(ptr noundef %49) #3, !dbg !801
  %50 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !779
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 8
  %52 = load ptr addrspace(271), ptr addrspace(271) %51, align 4, !dbg !785
  br label %53, !dbg !802

53:                                               ; preds = %48, %42
  %54 = phi ptr addrspace(271) [ %52, %48 ], [ %43, %42 ], !dbg !785
  %55 = phi ptr addrspace(271) [ %50, %48 ], [ %44, %42 ], !dbg !779
    #dbg_value(i32 2, !770, !DIExpression(), !784)
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %54, i32 148, !dbg !786
  %57 = load ptr addrspace(271), ptr addrspace(271) %56, align 4, !dbg !786
  %58 = icmp eq ptr addrspace(271) %57, null, !dbg !807
  br i1 %58, label %64, label %59, !dbg !808

59:                                               ; preds = %53
  %60 = addrspacecast ptr addrspace(271) %57 to ptr, !dbg !789
  tail call void @Heap_Free(ptr noundef %60) #3, !dbg !791
  %61 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !792
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 8
  %63 = load ptr addrspace(271), ptr addrspace(271) %62, align 4, !dbg !794
  br label %64, !dbg !795

64:                                               ; preds = %59, %53
  %65 = phi ptr addrspace(271) [ %63, %59 ], [ %54, %53 ], !dbg !794
  %66 = phi ptr addrspace(271) [ %61, %59 ], [ %55, %53 ], !dbg !792
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 156, !dbg !796
  %68 = load ptr addrspace(271), ptr addrspace(271) %67, align 4, !dbg !796
  %69 = icmp eq ptr addrspace(271) %68, null, !dbg !809
  br i1 %69, label %75, label %70, !dbg !810

70:                                               ; preds = %64
  %71 = addrspacecast ptr addrspace(271) %68 to ptr, !dbg !799
  tail call void @Heap_Free(ptr noundef %71) #3, !dbg !801
  %72 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !779
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %72, i32 8
  %74 = load ptr addrspace(271), ptr addrspace(271) %73, align 4, !dbg !785
  br label %75, !dbg !802

75:                                               ; preds = %70, %64
  %76 = phi ptr addrspace(271) [ %74, %70 ], [ %65, %64 ], !dbg !785
  %77 = phi ptr addrspace(271) [ %72, %70 ], [ %66, %64 ], !dbg !779
    #dbg_value(i32 3, !770, !DIExpression(), !784)
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %76, i32 204, !dbg !786
  %79 = load ptr addrspace(271), ptr addrspace(271) %78, align 4, !dbg !786
  %80 = icmp eq ptr addrspace(271) %79, null, !dbg !811
  br i1 %80, label %86, label %81, !dbg !812

81:                                               ; preds = %75
  %82 = addrspacecast ptr addrspace(271) %79 to ptr, !dbg !789
  tail call void @Heap_Free(ptr noundef %82) #3, !dbg !791
  %83 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !792
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %83, i32 8
  %85 = load ptr addrspace(271), ptr addrspace(271) %84, align 4, !dbg !794
  br label %86, !dbg !795

86:                                               ; preds = %81, %75
  %87 = phi ptr addrspace(271) [ %85, %81 ], [ %76, %75 ], !dbg !794
  %88 = phi ptr addrspace(271) [ %83, %81 ], [ %77, %75 ], !dbg !792
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %87, i32 212, !dbg !796
  %90 = load ptr addrspace(271), ptr addrspace(271) %89, align 4, !dbg !796
  %91 = icmp eq ptr addrspace(271) %90, null, !dbg !813
  br i1 %91, label %97, label %92, !dbg !814

92:                                               ; preds = %86
  %93 = addrspacecast ptr addrspace(271) %90 to ptr, !dbg !799
  tail call void @Heap_Free(ptr noundef %93) #3, !dbg !801
  %94 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !815
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %94, i32 8
  %96 = load ptr addrspace(271), ptr addrspace(271) %95, align 4, !dbg !817
  br label %97, !dbg !802

97:                                               ; preds = %92, %86
  %98 = phi ptr addrspace(271) [ %96, %92 ], [ %87, %86 ], !dbg !817
  %99 = phi ptr addrspace(271) [ %94, %92 ], [ %88, %86 ], !dbg !815
    #dbg_value(i32 4, !770, !DIExpression(), !784)
  %100 = icmp eq ptr addrspace(271) %98, null, !dbg !818
  br i1 %100, label %104, label %101, !dbg !819

101:                                              ; preds = %97
  %102 = addrspacecast ptr addrspace(271) %98 to ptr, !dbg !820
  tail call void @Heap_Free(ptr noundef %102) #3, !dbg !822
  %103 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !823
  br label %104, !dbg !825

104:                                              ; preds = %101, %97
  %105 = phi ptr addrspace(271) [ %103, %101 ], [ %99, %97 ], !dbg !823
  %106 = icmp eq ptr addrspace(271) %105, null, !dbg !826
  br i1 %106, label %109, label %107, !dbg !827

107:                                              ; preds = %104
  %108 = addrspacecast ptr addrspace(271) %105 to ptr, !dbg !828
  tail call void @Heap_Free(ptr noundef %108) #3, !dbg !830
  br label %109, !dbg !831

109:                                              ; preds = %107, %104
  ret void, !dbg !832
}

; Function Attrs: noimplicitfloat
declare !dbg !833 dso_local void @Heap_Free(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudNotice_Reset() local_unnamed_addr #0 !dbg !836 {
  %1 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !840
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 12, !dbg !841
  store i32 -1, ptr addrspace(271) %2, align 4, !dbg !842
  %3 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !843
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 20, !dbg !844
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !845
  %6 = tail call ptr @memset(ptr noundef %5, i32 noundef 0, i32 noundef 24) #3, !dbg !846
  %7 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !847
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 44, !dbg !848
  %9 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !849
  %10 = tail call ptr @memset(ptr noundef %9, i32 noundef 0, i32 noundef 24) #3, !dbg !850
  %11 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !851
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 4, !dbg !852
  %13 = load ptr addrspace(271), ptr addrspace(271) %12, align 4, !dbg !852
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 364, !dbg !851
  %15 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !853
  tail call void @HudSprite_Show(ptr noundef %15, i32 noundef 0) #3, !dbg !854
    #dbg_value(i32 0, !839, !DIExpression(), !855)
    #dbg_value(i32 0, !839, !DIExpression(), !855)
  %16 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !856
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 4, !dbg !859
  %18 = load ptr addrspace(271), ptr addrspace(271) %17, align 4, !dbg !859
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 28, !dbg !856
  %20 = addrspacecast ptr addrspace(271) %19 to ptr, !dbg !860
  tail call void @HudSprite_Show(ptr noundef %20, i32 noundef 0) #3, !dbg !861
    #dbg_value(i32 1, !839, !DIExpression(), !855)
  %21 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !856
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 4, !dbg !859
  %23 = load ptr addrspace(271), ptr addrspace(271) %22, align 4, !dbg !859
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 56, !dbg !856
  %25 = addrspacecast ptr addrspace(271) %24 to ptr, !dbg !860
  tail call void @HudSprite_Show(ptr noundef %25, i32 noundef 0) #3, !dbg !861
    #dbg_value(i32 2, !839, !DIExpression(), !855)
  %26 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !856
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 4, !dbg !859
  %28 = load ptr addrspace(271), ptr addrspace(271) %27, align 4, !dbg !859
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 84, !dbg !856
  %30 = addrspacecast ptr addrspace(271) %29 to ptr, !dbg !860
  tail call void @HudSprite_Show(ptr noundef %30, i32 noundef 0) #3, !dbg !861
    #dbg_value(i32 3, !839, !DIExpression(), !855)
  %31 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !856
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 4, !dbg !859
  %33 = load ptr addrspace(271), ptr addrspace(271) %32, align 4, !dbg !859
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 112, !dbg !856
  %35 = addrspacecast ptr addrspace(271) %34 to ptr, !dbg !860
  tail call void @HudSprite_Show(ptr noundef %35, i32 noundef 0) #3, !dbg !861
    #dbg_value(i32 4, !839, !DIExpression(), !855)
  %36 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !856
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 4, !dbg !859
  %38 = load ptr addrspace(271), ptr addrspace(271) %37, align 4, !dbg !859
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 140, !dbg !856
  %40 = addrspacecast ptr addrspace(271) %39 to ptr, !dbg !860
  tail call void @HudSprite_Show(ptr noundef %40, i32 noundef 0) #3, !dbg !861
    #dbg_value(i32 5, !839, !DIExpression(), !855)
  %41 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !856
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 4, !dbg !859
  %43 = load ptr addrspace(271), ptr addrspace(271) %42, align 4, !dbg !859
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 168, !dbg !856
  %45 = addrspacecast ptr addrspace(271) %44 to ptr, !dbg !860
  tail call void @HudSprite_Show(ptr noundef %45, i32 noundef 0) #3, !dbg !861
    #dbg_value(i32 6, !839, !DIExpression(), !855)
  %46 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !856
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 4, !dbg !859
  %48 = load ptr addrspace(271), ptr addrspace(271) %47, align 4, !dbg !859
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 196, !dbg !856
  %50 = addrspacecast ptr addrspace(271) %49 to ptr, !dbg !860
  tail call void @HudSprite_Show(ptr noundef %50, i32 noundef 0) #3, !dbg !861
    #dbg_value(i32 7, !839, !DIExpression(), !855)
  %51 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !856
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 4, !dbg !859
  %53 = load ptr addrspace(271), ptr addrspace(271) %52, align 4, !dbg !859
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %53, i32 224, !dbg !856
  %55 = addrspacecast ptr addrspace(271) %54 to ptr, !dbg !860
  tail call void @HudSprite_Show(ptr noundef %55, i32 noundef 0) #3, !dbg !861
    #dbg_value(i32 8, !839, !DIExpression(), !855)
  %56 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !856
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 4, !dbg !859
  %58 = load ptr addrspace(271), ptr addrspace(271) %57, align 4, !dbg !859
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 252, !dbg !856
  %60 = addrspacecast ptr addrspace(271) %59 to ptr, !dbg !860
  tail call void @HudSprite_Show(ptr noundef %60, i32 noundef 0) #3, !dbg !861
    #dbg_value(i32 9, !839, !DIExpression(), !855)
  %61 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !856
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 4, !dbg !859
  %63 = load ptr addrspace(271), ptr addrspace(271) %62, align 4, !dbg !859
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 280, !dbg !856
  %65 = addrspacecast ptr addrspace(271) %64 to ptr, !dbg !860
  tail call void @HudSprite_Show(ptr noundef %65, i32 noundef 0) #3, !dbg !861
    #dbg_value(i32 10, !839, !DIExpression(), !855)
  %66 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !856
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %66, i32 4, !dbg !859
  %68 = load ptr addrspace(271), ptr addrspace(271) %67, align 4, !dbg !859
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 308, !dbg !856
  %70 = addrspacecast ptr addrspace(271) %69 to ptr, !dbg !860
  tail call void @HudSprite_Show(ptr noundef %70, i32 noundef 0) #3, !dbg !861
    #dbg_value(i32 11, !839, !DIExpression(), !855)
  %71 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !856
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 4, !dbg !859
  %73 = load ptr addrspace(271), ptr addrspace(271) %72, align 4, !dbg !859
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 336, !dbg !856
  %75 = addrspacecast ptr addrspace(271) %74 to ptr, !dbg !860
  tail call void @HudSprite_Show(ptr noundef %75, i32 noundef 0) #3, !dbg !861
    #dbg_value(i32 12, !839, !DIExpression(), !855)
  %76 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !862
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %76, i32 4, !dbg !863
  %78 = load ptr addrspace(271), ptr addrspace(271) %77, align 4, !dbg !863
  %79 = addrspacecast ptr addrspace(271) %78 to ptr, !dbg !864
  tail call void @HudSprite_Show(ptr noundef %79, i32 noundef 0) #3, !dbg !865
  %80 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !866
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %80, i32 8, !dbg !867
  %82 = load ptr addrspace(271), ptr addrspace(271) %81, align 4, !dbg !867
    #dbg_value(ptr addrspace(271) %82, !838, !DIExpression(DW_OP_plus_uconst, 56, DW_OP_stack_value), !855)
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %82, i32 60, !dbg !868
  store float 0.000000e+00, ptr addrspace(271) %83, align 4, !dbg !869
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %82, i32 64, !dbg !870
  store float 0.000000e+00, ptr addrspace(271) %84, align 4, !dbg !871
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %82, i32 68, !dbg !872
  store float 0.000000e+00, ptr addrspace(271) %85, align 4, !dbg !873
  ret void, !dbg !874
}

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { nobuiltin noimplicitfloat nounwind "no-builtins" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!115, !116, !117, !118, !119, !120, !121}
!llvm.ident = !{!122}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "gHudNotice", scope: !2, file: !11, line: 27, type: !12, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C89, file: !3, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !10, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/tmp/bt3/src/battle/hud_e.c", directory: "/tmp/bt3")
!4 = !{!5, !8}
!5 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !6, line: 14, baseType: !7)
!6 = !DIFile(filename: "port/include/port_compat.h", directory: "/tmp/bt3")
!7 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!8 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !6, line: 18, baseType: !9)
!9 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!10 = !{!0}
!11 = !DIFile(filename: "src/battle/hud_e.c", directory: "/tmp/bt3")
!12 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !13, size: 32)
!13 = !DIDerivedType(tag: DW_TAG_typedef, name: "HudENotice", file: !14, line: 77, baseType: !15)
!14 = !DIFile(filename: "include/battle/hud_e.h", directory: "/tmp/bt3")
!15 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "HudENotice", file: !14, line: 67, size: 928, elements: !16)
!16 = !{!17, !43, !62, !97, !98, !99, !110, !111}
!17 = !DIDerivedType(tag: DW_TAG_member, name: "res", scope: !15, file: !14, line: 68, baseType: !18, size: 32)
!18 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !19, size: 32)
!19 = !DIDerivedType(tag: DW_TAG_typedef, name: "HudERes", file: !14, line: 64, baseType: !20)
!20 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "HudERes", file: !14, line: 60, size: 160, elements: !21)
!21 = !{!22, !25, !29}
!22 = !DIDerivedType(tag: DW_TAG_member, name: "texCount", scope: !20, file: !14, line: 61, baseType: !23, size: 32)
!23 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !6, line: 17, baseType: !24)
!24 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!25 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !20, file: !14, line: 62, baseType: !26, size: 96, offset: 32)
!26 = !DICompositeType(tag: DW_TAG_array_type, baseType: !23, size: 96, elements: !27)
!27 = !{!28}
!28 = !DISubrange(count: 3)
!29 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !20, file: !14, line: 63, baseType: !30, size: 32, offset: 128)
!30 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !31, size: 32)
!31 = !DIDerivedType(tag: DW_TAG_typedef, name: "HudETex", file: !14, line: 57, baseType: !32)
!32 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "HudETex", file: !14, line: 53, size: 512, elements: !33)
!33 = !{!34, !38, !39}
!34 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !32, file: !14, line: 54, baseType: !35, size: 320)
!35 = !DICompositeType(tag: DW_TAG_array_type, baseType: !5, size: 320, elements: !36)
!36 = !{!37}
!37 = !DISubrange(count: 40)
!38 = !DIDerivedType(tag: DW_TAG_member, name: "mark", scope: !32, file: !14, line: 55, baseType: !23, size: 32, offset: 320)
!39 = !DIDerivedType(tag: DW_TAG_member, name: "unk2C", scope: !32, file: !14, line: 56, baseType: !40, size: 160, offset: 352)
!40 = !DICompositeType(tag: DW_TAG_array_type, baseType: !5, size: 160, elements: !41)
!41 = !{!42}
!42 = !DISubrange(count: 20)
!43 = !DIDerivedType(tag: DW_TAG_member, name: "spr", scope: !15, file: !14, line: 69, baseType: !44, size: 32, offset: 32)
!44 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !45, size: 32)
!45 = !DIDerivedType(tag: DW_TAG_typedef, name: "HudESprite", file: !14, line: 26, baseType: !46)
!46 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "HudESprite", file: !14, line: 19, size: 224, elements: !47)
!47 = !{!48, !49, !52, !53, !57, !58, !59, !60, !61}
!48 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !46, file: !14, line: 20, baseType: !8, size: 32)
!49 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !46, file: !14, line: 21, baseType: !50, size: 16, offset: 32)
!50 = !DIDerivedType(tag: DW_TAG_typedef, name: "s16", file: !6, line: 15, baseType: !51)
!51 = !DIBasicType(name: "short", size: 16, encoding: DW_ATE_signed)
!52 = !DIDerivedType(tag: DW_TAG_member, name: "texSub", scope: !46, file: !14, line: 22, baseType: !50, size: 16, offset: 48)
!53 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !46, file: !14, line: 23, baseType: !54, size: 64, offset: 64)
!54 = !DICompositeType(tag: DW_TAG_array_type, baseType: !50, size: 64, elements: !55)
!55 = !{!56}
!56 = !DISubrange(count: 4)
!57 = !DIDerivedType(tag: DW_TAG_member, name: "uv", scope: !46, file: !14, line: 24, baseType: !54, size: 64, offset: 128)
!58 = !DIDerivedType(tag: DW_TAG_member, name: "r", scope: !46, file: !14, line: 25, baseType: !5, size: 8, offset: 192)
!59 = !DIDerivedType(tag: DW_TAG_member, name: "g", scope: !46, file: !14, line: 25, baseType: !5, size: 8, offset: 200)
!60 = !DIDerivedType(tag: DW_TAG_member, name: "b", scope: !46, file: !14, line: 25, baseType: !5, size: 8, offset: 208)
!61 = !DIDerivedType(tag: DW_TAG_member, name: "a", scope: !46, file: !14, line: 25, baseType: !5, size: 8, offset: 216)
!62 = !DIDerivedType(tag: DW_TAG_member, name: "node", scope: !15, file: !14, line: 70, baseType: !63, size: 32, offset: 64)
!63 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !64, size: 32)
!64 = !DIDerivedType(tag: DW_TAG_typedef, name: "HudENode", file: !14, line: 50, baseType: !65)
!65 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "HudENode", file: !14, line: 29, size: 448, elements: !66)
!66 = !{!67, !76, !79, !80, !81, !82, !83, !84, !85, !86, !88, !89, !92, !96}
!67 = !DIDerivedType(tag: DW_TAG_member, scope: !65, file: !14, line: 30, baseType: !68, size: 32)
!68 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !65, file: !14, line: 30, size: 32, elements: !69)
!69 = !{!70, !71}
!70 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !68, file: !14, line: 31, baseType: !8, size: 32)
!71 = !DIDerivedType(tag: DW_TAG_member, scope: !68, file: !14, line: 32, baseType: !72, size: 32)
!72 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !68, file: !14, line: 32, size: 32, elements: !73)
!73 = !{!74, !75}
!74 = !DIDerivedType(tag: DW_TAG_member, name: "hidden", scope: !72, file: !14, line: 33, baseType: !8, size: 1, flags: DIFlagBitField, extraData: i64 0)
!75 = !DIDerivedType(tag: DW_TAG_member, name: "mirror", scope: !72, file: !14, line: 34, baseType: !8, size: 1, offset: 1, flags: DIFlagBitField, extraData: i64 0)
!76 = !DIDerivedType(tag: DW_TAG_member, name: "rot", scope: !65, file: !14, line: 37, baseType: !77, size: 32, offset: 32)
!77 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !6, line: 21, baseType: !78)
!78 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!79 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !65, file: !14, line: 38, baseType: !77, size: 32, offset: 64)
!80 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !65, file: !14, line: 39, baseType: !77, size: 32, offset: 96)
!81 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !65, file: !14, line: 40, baseType: !23, size: 32, offset: 128)
!82 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !65, file: !14, line: 41, baseType: !23, size: 32, offset: 160)
!83 = !DIDerivedType(tag: DW_TAG_member, name: "ofsX", scope: !65, file: !14, line: 42, baseType: !23, size: 32, offset: 192)
!84 = !DIDerivedType(tag: DW_TAG_member, name: "ofsY", scope: !65, file: !14, line: 43, baseType: !23, size: 32, offset: 224)
!85 = !DIDerivedType(tag: DW_TAG_member, name: "sprCount", scope: !65, file: !14, line: 44, baseType: !8, size: 32, offset: 256)
!86 = !DIDerivedType(tag: DW_TAG_member, name: "sprList", scope: !65, file: !14, line: 45, baseType: !87, size: 32, offset: 288)
!87 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !44, size: 32)
!88 = !DIDerivedType(tag: DW_TAG_member, name: "childCount", scope: !65, file: !14, line: 46, baseType: !8, size: 32, offset: 320)
!89 = !DIDerivedType(tag: DW_TAG_member, name: "childList", scope: !65, file: !14, line: 47, baseType: !90, size: 32, offset: 352)
!90 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !91, size: 32)
!91 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !65, size: 32)
!92 = !DIDerivedType(tag: DW_TAG_member, name: "update", scope: !65, file: !14, line: 48, baseType: !93, size: 32, offset: 384)
!93 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !94, size: 32)
!94 = !DISubroutineType(types: !95)
!95 = !{null, null}
!96 = !DIDerivedType(tag: DW_TAG_member, name: "draw", scope: !65, file: !14, line: 49, baseType: !93, size: 32, offset: 416)
!97 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !15, file: !14, line: 72, baseType: !23, size: 32, offset: 96)
!98 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !15, file: !14, line: 73, baseType: !23, size: 32, offset: 128)
!99 = !DIDerivedType(tag: DW_TAG_member, name: "rampA", scope: !15, file: !14, line: 74, baseType: !100, size: 192, offset: 160)
!100 = !DIDerivedType(tag: DW_TAG_typedef, name: "Ramp", file: !101, line: 37, baseType: !102)
!101 = !DIFile(filename: "include/sys/ramp.h", directory: "/tmp/bt3")
!102 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Ramp", file: !101, line: 30, size: 192, elements: !103)
!103 = !{!104, !105, !106, !107, !108, !109}
!104 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !102, file: !101, line: 31, baseType: !23, size: 32)
!105 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !102, file: !101, line: 32, baseType: !23, size: 32, offset: 32)
!106 = !DIDerivedType(tag: DW_TAG_member, name: "frames", scope: !102, file: !101, line: 33, baseType: !77, size: 32, offset: 64)
!107 = !DIDerivedType(tag: DW_TAG_member, name: "step", scope: !102, file: !101, line: 34, baseType: !77, size: 32, offset: 96)
!108 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !102, file: !101, line: 35, baseType: !77, size: 32, offset: 128)
!109 = !DIDerivedType(tag: DW_TAG_member, name: "target", scope: !102, file: !101, line: 36, baseType: !77, size: 32, offset: 160)
!110 = !DIDerivedType(tag: DW_TAG_member, name: "rampB", scope: !15, file: !14, line: 75, baseType: !100, size: 192, offset: 352)
!111 = !DIDerivedType(tag: DW_TAG_member, name: "trail", scope: !15, file: !14, line: 76, baseType: !112, size: 384, offset: 544)
!112 = !DICompositeType(tag: DW_TAG_array_type, baseType: !77, size: 384, elements: !113)
!113 = !{!114}
!114 = !DISubrange(count: 12)
!115 = !{i32 7, !"Dwarf Version", i32 4}
!116 = !{i32 2, !"Debug Info Version", i32 3}
!117 = !{i32 1, !"wchar_size", i32 2}
!118 = !{i32 8, !"PIC Level", i32 2}
!119 = !{i32 7, !"uwtable", i32 2}
!120 = !{i32 1, !"MaxTLSAlign", i32 65536}
!121 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!122 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!123 = distinct !DISubprogram(name: "HudNotice_DrawBanner", scope: !11, file: !11, line: 60, type: !124, scopeLine: 60, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!124 = !DISubroutineType(types: !125)
!125 = !{null}
!126 = !DILocation(line: 63, column: 34, scope: !127)
!127 = distinct !DILexicalBlock(scope: !123, file: !11, line: 63, column: 9)
!128 = !DILocation(line: 63, column: 46, scope: !127)
!129 = !DILocation(line: 63, column: 53, scope: !127)
!130 = !DILocation(line: 63, column: 58, scope: !127)
!131 = !DILocation(line: 63, column: 58, scope: !127, atomGroup: 1, atomRank: 2)
!132 = !DILocation(line: 63, column: 33, scope: !127, atomGroup: 1, atomRank: 1)
!133 = !DILocation(line: 63, column: 87, scope: !127)
!134 = !DILocation(line: 63, column: 68, scope: !127)
!135 = !DILocation(line: 63, column: 88, scope: !127)
!136 = !DILocation(line: 63, column: 33, scope: !127)
!137 = !DILocation(line: 63, column: 9, scope: !127)
!138 = !DILocation(line: 63, column: 9, scope: !127, atomGroup: 2, atomRank: 2)
!139 = !DILocation(line: 63, column: 9, scope: !127, atomGroup: 2, atomRank: 1)
!140 = !DILocation(line: 65, column: 5, scope: !123)
!141 = !DILocation(line: 66, column: 21, scope: !123)
!142 = !DILocation(line: 66, column: 33, scope: !123)
!143 = !DILocation(line: 66, column: 20, scope: !123)
!144 = !DILocation(line: 66, column: 53, scope: !123)
!145 = !DILocation(line: 66, column: 41, scope: !123)
!146 = !DILocation(line: 66, column: 5, scope: !123)
!147 = !DILocation(line: 67, column: 1, scope: !123)
!148 = !DILocation(line: 67, column: 1, scope: !123, atomGroup: 4, atomRank: 1)
!149 = !DISubprogram(name: "Port_EsenciaFinishCue", scope: !11, file: !11, line: 62, type: !150, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!150 = !DISubroutineType(types: !151)
!151 = !{!24, !23, !23}
!152 = !DISubprogram(name: "HudGfx_ClearAlpha", scope: !11, file: !11, line: 37, type: !124, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!153 = !DISubprogram(name: "HudSprite_Draw", scope: !11, file: !11, line: 38, type: !154, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!154 = !DISubroutineType(types: !155)
!155 = !{null, !156, !157, !23}
!156 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !45, size: 64)
!157 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !19, size: 64)
!158 = distinct !DISubprogram(name: "HudNotice_UpdateBanner", scope: !11, file: !11, line: 72, type: !124, scopeLine: 72, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !159, keyInstructions: true)
!159 = !{!160, !162, !163, !164, !165}
!160 = !DILocalVariable(name: "ramp", scope: !158, file: !11, line: 73, type: !161)
!161 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !100, size: 32)
!162 = !DILocalVariable(name: "spr", scope: !158, file: !11, line: 74, type: !44)
!163 = !DILocalVariable(name: "streak", scope: !158, file: !11, line: 75, type: !44)
!164 = !DILocalVariable(name: "done", scope: !158, file: !11, line: 76, type: !23)
!165 = !DILocalVariable(name: "t", scope: !158, file: !11, line: 77, type: !77)
!166 = !DILocation(line: 73, column: 35, scope: !158)
!167 = !DILocation(line: 73, column: 47, scope: !158, atomGroup: 1, atomRank: 2)
!168 = !DILocation(line: 0, scope: !158)
!169 = !DILocation(line: 74, column: 52, scope: !158)
!170 = !DILocation(line: 75, column: 43, scope: !158, atomGroup: 3, atomRank: 2)
!171 = !DILocation(line: 79, column: 25, scope: !158)
!172 = !DILocation(line: 79, column: 25, scope: !158, atomGroup: 4, atomRank: 2)
!173 = !DILocation(line: 79, column: 5, scope: !158, atomGroup: 4, atomRank: 1)
!174 = !DILocation(line: 81, column: 28, scope: !175)
!175 = distinct !DILexicalBlock(scope: !158, file: !11, line: 79, column: 32)
!176 = !DILocation(line: 81, column: 13, scope: !175)
!177 = !DILocation(line: 82, column: 36, scope: !175)
!178 = !DILocation(line: 82, column: 48, scope: !175)
!179 = !DILocation(line: 82, column: 13, scope: !175)
!180 = !DILocation(line: 83, column: 13, scope: !175)
!181 = !DILocation(line: 84, column: 28, scope: !175)
!182 = !DILocation(line: 84, column: 13, scope: !175)
!183 = !DILocation(line: 85, column: 24, scope: !175)
!184 = !DILocation(line: 85, column: 13, scope: !175)
!185 = !DILocation(line: 86, column: 13, scope: !175)
!186 = !DILocation(line: 86, column: 25, scope: !175)
!187 = !DILocation(line: 86, column: 30, scope: !175)
!188 = !DILocation(line: 86, column: 30, scope: !175, atomGroup: 5, atomRank: 2)
!189 = !DILocation(line: 86, column: 30, scope: !175, atomGroup: 5, atomRank: 1)
!190 = !DILocation(line: 89, column: 30, scope: !175)
!191 = !DILocation(line: 91, column: 31, scope: !175)
!192 = !DILocation(line: 89, column: 20, scope: !175, atomGroup: 6, atomRank: 2)
!193 = !DILocation(line: 90, column: 33, scope: !175)
!194 = !DILocation(line: 90, column: 39, scope: !175)
!195 = !DILocation(line: 90, column: 17, scope: !175, atomGroup: 7, atomRank: 2)
!196 = !DILocation(line: 91, column: 36, scope: !175)
!197 = !DILocation(line: 91, column: 48, scope: !175)
!198 = !DILocation(line: 91, column: 13, scope: !175)
!199 = !DILocation(line: 92, column: 13, scope: !175)
!200 = !DILocation(line: 93, column: 38, scope: !175)
!201 = !DILocation(line: 93, column: 36, scope: !175)
!202 = !DILocation(line: 93, column: 13, scope: !175)
!203 = !DILocation(line: 94, column: 31, scope: !175, atomGroup: 8, atomRank: 2)
!204 = !DILocation(line: 95, column: 67, scope: !175)
!205 = !DILocation(line: 95, column: 59, scope: !175)
!206 = !DILocation(line: 95, column: 55, scope: !175)
!207 = !DILocation(line: 95, column: 13, scope: !175)
!208 = !DILocation(line: 96, column: 17, scope: !209, atomGroup: 9, atomRank: 2)
!209 = distinct !DILexicalBlock(scope: !175, file: !11, line: 96, column: 17)
!210 = !DILocation(line: 96, column: 17, scope: !209, atomGroup: 9, atomRank: 1)
!211 = !DILocation(line: 97, column: 29, scope: !212)
!212 = distinct !DILexicalBlock(scope: !209, file: !11, line: 96, column: 23)
!213 = !DILocation(line: 97, column: 41, scope: !212)
!214 = !DILocation(line: 97, column: 28, scope: !212)
!215 = !DILocation(line: 97, column: 17, scope: !212)
!216 = !DILocation(line: 98, column: 17, scope: !212)
!217 = !DILocation(line: 98, column: 29, scope: !212)
!218 = !DILocation(line: 98, column: 34, scope: !212)
!219 = !DILocation(line: 98, column: 34, scope: !212, atomGroup: 10, atomRank: 2)
!220 = !DILocation(line: 98, column: 34, scope: !212, atomGroup: 10, atomRank: 1)
!221 = !DILocation(line: 99, column: 13, scope: !212)
!222 = !DILocation(line: 102, column: 30, scope: !175)
!223 = !DILocation(line: 102, column: 20, scope: !175, atomGroup: 12, atomRank: 2)
!224 = !DILocation(line: 103, column: 33, scope: !175)
!225 = !DILocation(line: 103, column: 39, scope: !175)
!226 = !DILocation(line: 103, column: 17, scope: !175)
!227 = !DILocation(line: 103, column: 56, scope: !175, atomGroup: 13, atomRank: 2)
!228 = !DILocation(line: 104, column: 31, scope: !175)
!229 = !DILocation(line: 104, column: 36, scope: !175)
!230 = !DILocation(line: 104, column: 48, scope: !175)
!231 = !DILocation(line: 104, column: 13, scope: !175)
!232 = !DILocation(line: 105, column: 13, scope: !175)
!233 = !DILocation(line: 106, column: 38, scope: !175)
!234 = !DILocation(line: 106, column: 36, scope: !175)
!235 = !DILocation(line: 106, column: 13, scope: !175)
!236 = !DILocation(line: 107, column: 31, scope: !175, atomGroup: 14, atomRank: 2)
!237 = !DILocation(line: 108, column: 67, scope: !175)
!238 = !DILocation(line: 108, column: 59, scope: !175)
!239 = !DILocation(line: 108, column: 55, scope: !175)
!240 = !DILocation(line: 108, column: 13, scope: !175)
!241 = !DILocation(line: 109, column: 17, scope: !242, atomGroup: 15, atomRank: 2)
!242 = distinct !DILexicalBlock(scope: !175, file: !11, line: 109, column: 17)
!243 = !DILocation(line: 109, column: 17, scope: !242, atomGroup: 15, atomRank: 1)
!244 = !DILocation(line: 110, column: 17, scope: !245)
!245 = distinct !DILexicalBlock(scope: !242, file: !11, line: 109, column: 23)
!246 = !DILocation(line: 111, column: 17, scope: !245)
!247 = !DILocation(line: 111, column: 29, scope: !245)
!248 = !DILocation(line: 111, column: 34, scope: !245)
!249 = !DILocation(line: 111, column: 34, scope: !245, atomGroup: 16, atomRank: 2)
!250 = !DILocation(line: 111, column: 34, scope: !245, atomGroup: 16, atomRank: 1)
!251 = !DILocation(line: 112, column: 13, scope: !245)
!252 = !DILocation(line: 115, column: 27, scope: !253)
!253 = distinct !DILexicalBlock(scope: !175, file: !11, line: 115, column: 17)
!254 = !DILocation(line: 115, column: 17, scope: !253)
!255 = !DILocation(line: 115, column: 17, scope: !253, atomGroup: 18, atomRank: 2)
!256 = !DILocation(line: 115, column: 17, scope: !253, atomGroup: 18, atomRank: 1)
!257 = !DILocation(line: 116, column: 17, scope: !258)
!258 = distinct !DILexicalBlock(scope: !253, file: !11, line: 115, column: 34)
!259 = !DILocation(line: 117, column: 17, scope: !258)
!260 = !DILocation(line: 117, column: 29, scope: !258)
!261 = !DILocation(line: 117, column: 34, scope: !258)
!262 = !DILocation(line: 117, column: 34, scope: !258, atomGroup: 19, atomRank: 2)
!263 = !DILocation(line: 117, column: 34, scope: !258, atomGroup: 19, atomRank: 1)
!264 = !DILocation(line: 118, column: 13, scope: !258)
!265 = !DILocation(line: 121, column: 30, scope: !175)
!266 = !DILocation(line: 121, column: 20, scope: !175, atomGroup: 21, atomRank: 2)
!267 = !DILocation(line: 122, column: 17, scope: !268, atomGroup: 22, atomRank: 2)
!268 = distinct !DILexicalBlock(scope: !175, file: !11, line: 122, column: 17)
!269 = !DILocation(line: 122, column: 17, scope: !268, atomGroup: 22, atomRank: 1)
!270 = !DILocation(line: 123, column: 22, scope: !271)
!271 = distinct !DILexicalBlock(scope: !268, file: !11, line: 122, column: 23)
!272 = !DILocation(line: 123, column: 24, scope: !271, atomGroup: 23, atomRank: 1)
!273 = !DILocation(line: 124, column: 17, scope: !271)
!274 = !DILocation(line: 124, column: 29, scope: !271)
!275 = !DILocation(line: 124, column: 34, scope: !271)
!276 = !DILocation(line: 124, column: 34, scope: !271, atomGroup: 24, atomRank: 2)
!277 = !DILocation(line: 124, column: 34, scope: !271, atomGroup: 24, atomRank: 1)
!278 = !DILocation(line: 125, column: 13, scope: !271)
!279 = !DILocation(line: 126, column: 37, scope: !280)
!280 = distinct !DILexicalBlock(scope: !268, file: !11, line: 125, column: 20)
!281 = !DILocation(line: 126, column: 21, scope: !280, atomGroup: 25, atomRank: 2)
!282 = !DILocation(line: 127, column: 34, scope: !280, atomGroup: 26, atomRank: 4)
!283 = !DILocation(line: 127, column: 26, scope: !280, atomGroup: 26, atomRank: 3)
!284 = !DILocation(line: 127, column: 26, scope: !280, atomGroup: 26, atomRank: 2)
!285 = !DILocation(line: 127, column: 22, scope: !280)
!286 = !DILocation(line: 127, column: 24, scope: !280, atomGroup: 26, atomRank: 1)
!287 = !DILocation(line: 128, column: 23, scope: !280)
!288 = !DILocation(line: 128, column: 39, scope: !280, atomGroup: 27, atomRank: 2)
!289 = !DILocation(line: 129, column: 33, scope: !280)
!290 = !DILocation(line: 129, column: 17, scope: !280)
!291 = !DILocation(line: 137, column: 28, scope: !175)
!292 = !DILocation(line: 137, column: 13, scope: !175)
!293 = !DILocation(line: 138, column: 28, scope: !175)
!294 = !DILocation(line: 138, column: 13, scope: !175)
!295 = !DILocation(line: 139, column: 13, scope: !175, atomGroup: 30, atomRank: 1)
!296 = !DILocation(line: 141, column: 1, scope: !158, atomGroup: 31, atomRank: 1)
!297 = !DISubprogram(name: "HudSprite_Show", scope: !11, file: !11, line: 30, type: !298, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!298 = !DISubroutineType(types: !299)
!299 = !{null, !156, !23}
!300 = !DISubprogram(name: "HudSprite_InitTex", scope: !11, file: !11, line: 36, type: !301, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!301 = !DISubroutineType(types: !302)
!302 = !{null, !156, !157, !23, !23}
!303 = !DISubprogram(name: "HudSprite_Center", scope: !11, file: !11, line: 35, type: !304, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!304 = !DISubroutineType(types: !305)
!305 = !{null, !156}
!306 = !DISubprogram(name: "Ramp_Start", scope: !101, file: !101, line: 40, type: !307, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!307 = !DISubroutineType(types: !308)
!308 = !{null, !309, !77, !77, !77}
!309 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !100, size: 64)
!310 = !DISubprogram(name: "Ramp_Step", scope: !101, file: !101, line: 41, type: !311, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!311 = !DISubroutineType(types: !312)
!312 = !{!23, !309}
!313 = !DISubprogram(name: "Mathf_Sin", scope: !314, file: !314, line: 13, type: !315, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!314 = !DIFile(filename: "include/sys/mathf.h", directory: "/tmp/bt3")
!315 = !DISubroutineType(types: !316)
!316 = !{!77, !77}
!317 = !DISubprogram(name: "HudSprite_Move", scope: !11, file: !11, line: 33, type: !318, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!318 = !DISubroutineType(types: !319)
!319 = !{null, !156, !23, !23}
!320 = !DISubprogram(name: "HudSprite_SetColor", scope: !11, file: !11, line: 31, type: !321, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!321 = !DISubroutineType(types: !322)
!322 = !{null, !156, !23, !23, !23, !23}
!323 = !DISubprogram(name: "Port_powf", scope: !11, file: !11, line: 57, type: !324, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!324 = !DISubroutineType(types: !325)
!325 = !{!78, !77, !77}
!326 = !DISubprogram(name: "HudSprite_Scale", scope: !11, file: !11, line: 34, type: !327, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!327 = !DISubroutineType(types: !328)
!328 = !{null, !156, !77, !77}
!329 = distinct !DISubprogram(name: "HudNotice_GetVoiceBase", scope: !11, file: !11, line: 144, type: !330, scopeLine: 144, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!330 = !DISubroutineType(types: !331)
!331 = !{!23}
!332 = !DILocation(line: 145, column: 9, scope: !333)
!333 = distinct !DILexicalBlock(scope: !329, file: !11, line: 145, column: 9)
!334 = !DILocation(line: 145, column: 20, scope: !333)
!335 = !DILocation(line: 145, column: 26, scope: !333)
!336 = !DILocation(line: 145, column: 26, scope: !333, atomGroup: 1, atomRank: 2)
!337 = !DILocation(line: 0, scope: !329)
!338 = !DILocation(line: 149, column: 1, scope: !329, atomGroup: 4, atomRank: 1)
!339 = distinct !DISubprogram(name: "HudNotice_Show", scope: !11, file: !11, line: 153, type: !340, scopeLine: 153, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !342, keyInstructions: true)
!340 = !DISubroutineType(types: !341)
!341 = !{null, !23}
!342 = !{!343, !344, !345, !346, !349, !351, !353, !355, !357, !359, !363}
!343 = !DILocalVariable(name: "id", arg: 1, scope: !339, file: !11, line: 153, type: !23)
!344 = !DILocalVariable(name: "node", scope: !339, file: !11, line: 154, type: !63)
!345 = !DILocalVariable(name: "i", scope: !339, file: !11, line: 155, type: !23)
!346 = !DILocalVariable(name: "__r2l1", scope: !347, file: !11, line: 172, type: !24)
!347 = distinct !DILexicalBlock(scope: !348, file: !11, line: 172, column: 14)
!348 = distinct !DILexicalBlock(scope: !339, file: !11, line: 167, column: 17)
!349 = !DILocalVariable(name: "__r2l2", scope: !350, file: !11, line: 178, type: !24)
!350 = distinct !DILexicalBlock(scope: !348, file: !11, line: 178, column: 14)
!351 = !DILocalVariable(name: "__r2l3", scope: !352, file: !11, line: 184, type: !24)
!352 = distinct !DILexicalBlock(scope: !348, file: !11, line: 184, column: 14)
!353 = !DILocalVariable(name: "__r2l4", scope: !354, file: !11, line: 190, type: !24)
!354 = distinct !DILexicalBlock(scope: !348, file: !11, line: 190, column: 14)
!355 = !DILocalVariable(name: "__r2l5", scope: !356, file: !11, line: 196, type: !24)
!356 = distinct !DILexicalBlock(scope: !348, file: !11, line: 196, column: 14)
!357 = !DILocalVariable(name: "__r2l6", scope: !358, file: !11, line: 202, type: !24)
!358 = distinct !DILexicalBlock(scope: !348, file: !11, line: 202, column: 14)
!359 = !DILocalVariable(name: "__r2l7", scope: !360, file: !11, line: 219, type: !24)
!360 = distinct !DILexicalBlock(scope: !361, file: !11, line: 219, column: 18)
!361 = distinct !DILexicalBlock(scope: !362, file: !11, line: 218, column: 32)
!362 = distinct !DILexicalBlock(scope: !348, file: !11, line: 218, column: 17)
!363 = !DILocalVariable(name: "__r2l8", scope: !364, file: !11, line: 221, type: !24)
!364 = distinct !DILexicalBlock(scope: !365, file: !11, line: 221, column: 18)
!365 = distinct !DILexicalBlock(scope: !362, file: !11, line: 220, column: 20)
!366 = !DILocation(line: 0, scope: !339)
!367 = !DILocation(line: 157, column: 21, scope: !339)
!368 = !DILocation(line: 157, column: 33, scope: !339)
!369 = !DILocation(line: 157, column: 20, scope: !339)
!370 = !DILocation(line: 157, column: 5, scope: !339)
!371 = !DILocation(line: 159, column: 25, scope: !372)
!372 = distinct !DILexicalBlock(scope: !373, file: !11, line: 158, column: 30)
!373 = distinct !DILexicalBlock(scope: !339, file: !11, line: 158, column: 5)
!374 = !DILocation(line: 159, column: 37, scope: !372)
!375 = !DILocation(line: 159, column: 24, scope: !372)
!376 = !DILocation(line: 159, column: 9, scope: !372)
!377 = !DILocation(line: 161, column: 21, scope: !339)
!378 = !DILocation(line: 161, column: 33, scope: !339)
!379 = !DILocation(line: 161, column: 20, scope: !339)
!380 = !DILocation(line: 161, column: 5, scope: !339)
!381 = !DILocation(line: 162, column: 13, scope: !339)
!382 = !DILocation(line: 162, column: 25, scope: !339)
!383 = !DILocation(line: 162, column: 13, scope: !339, atomGroup: 6, atomRank: 2)
!384 = !DILocation(line: 163, column: 11, scope: !339)
!385 = !DILocation(line: 163, column: 15, scope: !339, atomGroup: 7, atomRank: 1)
!386 = !DILocation(line: 164, column: 11, scope: !339)
!387 = !DILocation(line: 164, column: 16, scope: !339, atomGroup: 8, atomRank: 1)
!388 = !DILocation(line: 165, column: 11, scope: !339)
!389 = !DILocation(line: 165, column: 16, scope: !339, atomGroup: 9, atomRank: 1)
!390 = !DILocation(line: 166, column: 5, scope: !339)
!391 = !DILocation(line: 166, column: 17, scope: !339)
!392 = !DILocation(line: 166, column: 23, scope: !339, atomGroup: 10, atomRank: 1)
!393 = !DILocation(line: 167, column: 5, scope: !339, atomGroup: 11, atomRank: 1)
!394 = !DILocation(line: 169, column: 28, scope: !348)
!395 = !DILocation(line: 169, column: 13, scope: !348)
!396 = !DILocation(line: 170, column: 19, scope: !348)
!397 = !DILocation(line: 170, column: 26, scope: !348, atomGroup: 12, atomRank: 1)
!398 = !DILocation(line: 171, column: 19, scope: !348)
!399 = !DILocation(line: 171, column: 24, scope: !348, atomGroup: 13, atomRank: 1)
!400 = !DILocation(line: 145, column: 9, scope: !333, inlinedAt: !401)
!401 = distinct !DILocation(line: 172, column: 38, scope: !347)
!402 = !DILocation(line: 145, column: 20, scope: !333, inlinedAt: !401)
!403 = !DILocation(line: 145, column: 26, scope: !333, inlinedAt: !401)
!404 = !DILocation(line: 145, column: 26, scope: !333, inlinedAt: !401, atomGroup: 1, atomRank: 2)
!405 = !DILocation(line: 0, scope: !329, inlinedAt: !401)
!406 = !DILocation(line: 172, column: 65, scope: !347)
!407 = !DILocation(line: 172, column: 87, scope: !347)
!408 = !DILocation(line: 172, column: 63, scope: !347, atomGroup: 14, atomRank: 2)
!409 = !DILocation(line: 0, scope: !347)
!410 = !DILocation(line: 172, column: 93, scope: !347)
!411 = !DILocation(line: 173, column: 13, scope: !348, atomGroup: 15, atomRank: 1)
!412 = !DILocation(line: 175, column: 28, scope: !348)
!413 = !DILocation(line: 175, column: 13, scope: !348)
!414 = !DILocation(line: 176, column: 19, scope: !348)
!415 = !DILocation(line: 176, column: 26, scope: !348, atomGroup: 16, atomRank: 1)
!416 = !DILocation(line: 177, column: 19, scope: !348)
!417 = !DILocation(line: 177, column: 24, scope: !348, atomGroup: 17, atomRank: 1)
!418 = !DILocation(line: 145, column: 9, scope: !333, inlinedAt: !419)
!419 = distinct !DILocation(line: 178, column: 38, scope: !350)
!420 = !DILocation(line: 145, column: 20, scope: !333, inlinedAt: !419)
!421 = !DILocation(line: 145, column: 26, scope: !333, inlinedAt: !419)
!422 = !DILocation(line: 145, column: 26, scope: !333, inlinedAt: !419, atomGroup: 1, atomRank: 2)
!423 = !DILocation(line: 0, scope: !329, inlinedAt: !419)
!424 = !DILocation(line: 178, column: 65, scope: !350)
!425 = !DILocation(line: 178, column: 87, scope: !350)
!426 = !DILocation(line: 178, column: 63, scope: !350)
!427 = !DILocation(line: 178, column: 91, scope: !350, atomGroup: 18, atomRank: 2)
!428 = !DILocation(line: 0, scope: !350)
!429 = !DILocation(line: 178, column: 97, scope: !350)
!430 = !DILocation(line: 179, column: 13, scope: !348, atomGroup: 19, atomRank: 1)
!431 = !DILocation(line: 181, column: 28, scope: !348)
!432 = !DILocation(line: 181, column: 13, scope: !348)
!433 = !DILocation(line: 182, column: 19, scope: !348)
!434 = !DILocation(line: 182, column: 26, scope: !348, atomGroup: 20, atomRank: 1)
!435 = !DILocation(line: 183, column: 19, scope: !348)
!436 = !DILocation(line: 183, column: 24, scope: !348, atomGroup: 21, atomRank: 1)
!437 = !DILocation(line: 145, column: 9, scope: !333, inlinedAt: !438)
!438 = distinct !DILocation(line: 184, column: 38, scope: !352)
!439 = !DILocation(line: 145, column: 20, scope: !333, inlinedAt: !438)
!440 = !DILocation(line: 145, column: 26, scope: !333, inlinedAt: !438)
!441 = !DILocation(line: 145, column: 26, scope: !333, inlinedAt: !438, atomGroup: 1, atomRank: 2)
!442 = !DILocation(line: 0, scope: !329, inlinedAt: !438)
!443 = !DILocation(line: 184, column: 65, scope: !352)
!444 = !DILocation(line: 184, column: 87, scope: !352)
!445 = !DILocation(line: 184, column: 63, scope: !352)
!446 = !DILocation(line: 184, column: 91, scope: !352, atomGroup: 22, atomRank: 2)
!447 = !DILocation(line: 0, scope: !352)
!448 = !DILocation(line: 184, column: 97, scope: !352)
!449 = !DILocation(line: 185, column: 13, scope: !348, atomGroup: 23, atomRank: 1)
!450 = !DILocation(line: 187, column: 28, scope: !348)
!451 = !DILocation(line: 187, column: 13, scope: !348)
!452 = !DILocation(line: 188, column: 19, scope: !348)
!453 = !DILocation(line: 188, column: 26, scope: !348, atomGroup: 24, atomRank: 1)
!454 = !DILocation(line: 189, column: 19, scope: !348)
!455 = !DILocation(line: 189, column: 24, scope: !348, atomGroup: 25, atomRank: 1)
!456 = !DILocation(line: 145, column: 9, scope: !333, inlinedAt: !457)
!457 = distinct !DILocation(line: 190, column: 38, scope: !354)
!458 = !DILocation(line: 145, column: 20, scope: !333, inlinedAt: !457)
!459 = !DILocation(line: 145, column: 26, scope: !333, inlinedAt: !457)
!460 = !DILocation(line: 145, column: 26, scope: !333, inlinedAt: !457, atomGroup: 1, atomRank: 2)
!461 = !DILocation(line: 0, scope: !329, inlinedAt: !457)
!462 = !DILocation(line: 190, column: 65, scope: !354)
!463 = !DILocation(line: 190, column: 87, scope: !354)
!464 = !DILocation(line: 190, column: 63, scope: !354)
!465 = !DILocation(line: 190, column: 91, scope: !354, atomGroup: 26, atomRank: 2)
!466 = !DILocation(line: 0, scope: !354)
!467 = !DILocation(line: 190, column: 97, scope: !354)
!468 = !DILocation(line: 191, column: 13, scope: !348, atomGroup: 27, atomRank: 1)
!469 = !DILocation(line: 193, column: 28, scope: !348)
!470 = !DILocation(line: 193, column: 13, scope: !348)
!471 = !DILocation(line: 194, column: 19, scope: !348)
!472 = !DILocation(line: 194, column: 26, scope: !348, atomGroup: 28, atomRank: 1)
!473 = !DILocation(line: 195, column: 19, scope: !348)
!474 = !DILocation(line: 195, column: 24, scope: !348, atomGroup: 29, atomRank: 1)
!475 = !DILocation(line: 145, column: 9, scope: !333, inlinedAt: !476)
!476 = distinct !DILocation(line: 196, column: 38, scope: !356)
!477 = !DILocation(line: 145, column: 20, scope: !333, inlinedAt: !476)
!478 = !DILocation(line: 145, column: 26, scope: !333, inlinedAt: !476)
!479 = !DILocation(line: 145, column: 26, scope: !333, inlinedAt: !476, atomGroup: 1, atomRank: 2)
!480 = !DILocation(line: 0, scope: !329, inlinedAt: !476)
!481 = !DILocation(line: 196, column: 65, scope: !356)
!482 = !DILocation(line: 196, column: 87, scope: !356)
!483 = !DILocation(line: 196, column: 63, scope: !356)
!484 = !DILocation(line: 196, column: 91, scope: !356, atomGroup: 30, atomRank: 2)
!485 = !DILocation(line: 0, scope: !356)
!486 = !DILocation(line: 196, column: 97, scope: !356)
!487 = !DILocation(line: 197, column: 13, scope: !348, atomGroup: 31, atomRank: 1)
!488 = !DILocation(line: 199, column: 28, scope: !348)
!489 = !DILocation(line: 199, column: 13, scope: !348)
!490 = !DILocation(line: 200, column: 19, scope: !348)
!491 = !DILocation(line: 200, column: 26, scope: !348, atomGroup: 32, atomRank: 1)
!492 = !DILocation(line: 201, column: 19, scope: !348)
!493 = !DILocation(line: 201, column: 24, scope: !348, atomGroup: 33, atomRank: 1)
!494 = !DILocation(line: 145, column: 9, scope: !333, inlinedAt: !495)
!495 = distinct !DILocation(line: 202, column: 38, scope: !358)
!496 = !DILocation(line: 145, column: 20, scope: !333, inlinedAt: !495)
!497 = !DILocation(line: 145, column: 26, scope: !333, inlinedAt: !495)
!498 = !DILocation(line: 145, column: 26, scope: !333, inlinedAt: !495, atomGroup: 1, atomRank: 2)
!499 = !DILocation(line: 0, scope: !329, inlinedAt: !495)
!500 = !DILocation(line: 202, column: 65, scope: !358)
!501 = !DILocation(line: 202, column: 87, scope: !358)
!502 = !DILocation(line: 202, column: 63, scope: !358)
!503 = !DILocation(line: 202, column: 91, scope: !358, atomGroup: 34, atomRank: 2)
!504 = !DILocation(line: 0, scope: !358)
!505 = !DILocation(line: 202, column: 97, scope: !358)
!506 = !DILocation(line: 203, column: 13, scope: !348, atomGroup: 35, atomRank: 1)
!507 = !DILocation(line: 205, column: 28, scope: !348)
!508 = !DILocation(line: 205, column: 13, scope: !348)
!509 = !DILocation(line: 206, column: 19, scope: !348)
!510 = !DILocation(line: 206, column: 26, scope: !348, atomGroup: 36, atomRank: 1)
!511 = !DILocation(line: 207, column: 19, scope: !348)
!512 = !DILocation(line: 207, column: 24, scope: !348, atomGroup: 37, atomRank: 1)
!513 = !DILocation(line: 208, column: 13, scope: !348, atomGroup: 38, atomRank: 1)
!514 = !DILocation(line: 210, column: 28, scope: !348)
!515 = !DILocation(line: 210, column: 13, scope: !348)
!516 = !DILocation(line: 211, column: 19, scope: !348)
!517 = !DILocation(line: 211, column: 26, scope: !348, atomGroup: 39, atomRank: 1)
!518 = !DILocation(line: 212, column: 19, scope: !348)
!519 = !DILocation(line: 212, column: 24, scope: !348, atomGroup: 40, atomRank: 1)
!520 = !DILocation(line: 213, column: 13, scope: !348, atomGroup: 41, atomRank: 1)
!521 = !DILocation(line: 215, column: 28, scope: !348)
!522 = !DILocation(line: 215, column: 13, scope: !348)
!523 = !DILocation(line: 216, column: 19, scope: !348)
!524 = !DILocation(line: 216, column: 26, scope: !348, atomGroup: 42, atomRank: 1)
!525 = !DILocation(line: 217, column: 19, scope: !348)
!526 = !DILocation(line: 217, column: 24, scope: !348, atomGroup: 43, atomRank: 1)
!527 = !DILocation(line: 218, column: 17, scope: !362)
!528 = !DILocation(line: 218, column: 17, scope: !362, atomGroup: 44, atomRank: 2)
!529 = !DILocation(line: 145, column: 9, scope: !333, inlinedAt: !530)
!530 = !DILocation(line: 0, scope: !362)
!531 = !DILocation(line: 145, column: 20, scope: !333, inlinedAt: !530)
!532 = !DILocation(line: 145, column: 26, scope: !333, inlinedAt: !530)
!533 = !DILocation(line: 145, column: 26, scope: !333, inlinedAt: !530, atomGroup: 75, atomRank: 1)
!534 = !DILocation(line: 0, scope: !329, inlinedAt: !530)
!535 = !DILocation(line: 218, column: 17, scope: !362, atomGroup: 44, atomRank: 1)
!536 = !DILocation(line: 219, column: 67, scope: !360)
!537 = !DILocation(line: 219, column: 95, scope: !360, atomGroup: 45, atomRank: 2)
!538 = !DILocation(line: 0, scope: !360)
!539 = !DILocation(line: 219, column: 101, scope: !360)
!540 = !DILocation(line: 220, column: 13, scope: !361)
!541 = !DILocation(line: 221, column: 67, scope: !364)
!542 = !DILocation(line: 221, column: 95, scope: !364, atomGroup: 46, atomRank: 2)
!543 = !DILocation(line: 0, scope: !364)
!544 = !DILocation(line: 221, column: 101, scope: !364)
!545 = !DILocation(line: 225, column: 1, scope: !339, atomGroup: 48, atomRank: 1)
!546 = !DISubprogram(name: "HudNode_SetPos", scope: !11, file: !11, line: 39, type: !547, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!547 = !DISubroutineType(types: !548)
!548 = !{null, !549, !23, !23}
!549 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !64, size: 64)
!550 = !DISubprogram(name: "Battle_GetAnnouncer", scope: !551, file: !551, line: 158, type: !330, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!551 = !DIFile(filename: "include/battle/battle_setup.h", directory: "/tmp/bt3")
!552 = !DISubprogram(name: "StreamSe_PlayDefault", scope: !553, file: !553, line: 94, type: !554, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!553 = !DIFile(filename: "include/sys/adx.h", directory: "/tmp/bt3")
!554 = !DISubroutineType(types: !555)
!555 = !{null, !23, !23}
!556 = !DISubprogram(name: "Rand_Range", scope: !557, file: !557, line: 17, type: !558, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!557 = !DIFile(filename: "include/sys/rand.h", directory: "/tmp/bt3")
!558 = !DISubroutineType(types: !559)
!559 = !{!8, !8}
!560 = distinct !DISubprogram(name: "HudNotice_ShowReplayMark", scope: !11, file: !11, line: 228, type: !340, scopeLine: 228, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !561, keyInstructions: true)
!561 = !{!562}
!562 = !DILocalVariable(name: "on", arg: 1, scope: !560, file: !11, line: 228, type: !23)
!563 = !DILocation(line: 0, scope: !560)
!564 = !DILocation(line: 229, column: 21, scope: !560)
!565 = !DILocation(line: 229, column: 33, scope: !560)
!566 = !DILocation(line: 229, column: 20, scope: !560)
!567 = !DILocation(line: 229, column: 5, scope: !560)
!568 = !DILocation(line: 230, column: 1, scope: !560, atomGroup: 1, atomRank: 1)
!569 = distinct !DISubprogram(name: "HudNotice_Init", scope: !11, file: !11, line: 235, type: !570, scopeLine: 235, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !573, keyInstructions: true)
!570 = !DISubroutineType(types: !571)
!571 = !{null, !572, !157}
!572 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !63, size: 64)
!573 = !{!574, !575, !576, !577, !578, !579, !580}
!574 = !DILocalVariable(name: "out", arg: 1, scope: !569, file: !11, line: 235, type: !572)
!575 = !DILocalVariable(name: "res", arg: 2, scope: !569, file: !11, line: 235, type: !157)
!576 = !DILocalVariable(name: "spr", scope: !569, file: !11, line: 236, type: !44)
!577 = !DILocalVariable(name: "node", scope: !569, file: !11, line: 237, type: !63)
!578 = !DILocalVariable(name: "one", scope: !569, file: !11, line: 238, type: !23)
!579 = !DILocalVariable(name: "cx", scope: !569, file: !11, line: 239, type: !23)
!580 = !DILocalVariable(name: "cy", scope: !569, file: !11, line: 240, type: !23)
!581 = !DILocation(line: 0, scope: !569)
!582 = !DILocation(line: 242, column: 18, scope: !569, atomGroup: 4, atomRank: 3)
!583 = !DILocation(line: 242, column: 18, scope: !569, atomGroup: 4, atomRank: 2)
!584 = !DILocation(line: 242, column: 16, scope: !569, atomGroup: 4, atomRank: 1)
!585 = !DILocation(line: 243, column: 5, scope: !569)
!586 = !DILocation(line: 244, column: 23, scope: !569, atomGroup: 5, atomRank: 3)
!587 = !DILocation(line: 244, column: 23, scope: !569, atomGroup: 5, atomRank: 2)
!588 = !DILocation(line: 244, column: 5, scope: !569)
!589 = !DILocation(line: 244, column: 17, scope: !569)
!590 = !DILocation(line: 244, column: 21, scope: !569, atomGroup: 5, atomRank: 1)
!591 = !DILocation(line: 245, column: 12, scope: !569)
!592 = !DILocation(line: 245, column: 24, scope: !569)
!593 = !DILocation(line: 245, column: 5, scope: !569)
!594 = !DILocation(line: 246, column: 24, scope: !569, atomGroup: 6, atomRank: 3)
!595 = !DILocation(line: 246, column: 24, scope: !569, atomGroup: 6, atomRank: 2)
!596 = !DILocation(line: 246, column: 5, scope: !569)
!597 = !DILocation(line: 246, column: 17, scope: !569)
!598 = !DILocation(line: 246, column: 22, scope: !569, atomGroup: 6, atomRank: 1)
!599 = !DILocation(line: 247, column: 12, scope: !569)
!600 = !DILocation(line: 247, column: 24, scope: !569)
!601 = !DILocation(line: 247, column: 5, scope: !569)
!602 = !DILocation(line: 248, column: 5, scope: !569)
!603 = !DILocation(line: 248, column: 17, scope: !569)
!604 = !DILocation(line: 248, column: 23, scope: !569, atomGroup: 7, atomRank: 1)
!605 = !DILocation(line: 249, column: 23, scope: !569, atomGroup: 8, atomRank: 2)
!606 = !DILocation(line: 249, column: 5, scope: !569)
!607 = !DILocation(line: 249, column: 21, scope: !569, atomGroup: 8, atomRank: 1)
!608 = !DILocation(line: 251, column: 12, scope: !569)
!609 = !DILocation(line: 251, column: 24, scope: !569)
!610 = !DILocation(line: 252, column: 23, scope: !569)
!611 = !DILocation(line: 252, column: 5, scope: !569)
!612 = !DILocation(line: 253, column: 5, scope: !569)
!613 = !DILocation(line: 254, column: 5, scope: !569)
!614 = !DILocation(line: 256, column: 12, scope: !569)
!615 = !DILocation(line: 256, column: 24, scope: !569)
!616 = !DILocation(line: 256, column: 12, scope: !569, atomGroup: 10, atomRank: 2)
!617 = !DILocation(line: 257, column: 23, scope: !569)
!618 = !DILocation(line: 257, column: 5, scope: !569)
!619 = !DILocation(line: 258, column: 5, scope: !569)
!620 = !DILocation(line: 259, column: 5, scope: !569)
!621 = !DILocation(line: 261, column: 12, scope: !569)
!622 = !DILocation(line: 261, column: 24, scope: !569)
!623 = !DILocation(line: 261, column: 12, scope: !569, atomGroup: 11, atomRank: 2)
!624 = !DILocation(line: 262, column: 23, scope: !569)
!625 = !DILocation(line: 262, column: 5, scope: !569)
!626 = !DILocation(line: 263, column: 5, scope: !569)
!627 = !DILocation(line: 264, column: 5, scope: !569)
!628 = !DILocation(line: 266, column: 12, scope: !569)
!629 = !DILocation(line: 266, column: 24, scope: !569)
!630 = !DILocation(line: 266, column: 12, scope: !569, atomGroup: 12, atomRank: 2)
!631 = !DILocation(line: 267, column: 20, scope: !569)
!632 = !DILocation(line: 267, column: 5, scope: !569)
!633 = !DILocation(line: 268, column: 5, scope: !569)
!634 = !DILocation(line: 269, column: 5, scope: !569)
!635 = !DILocation(line: 271, column: 12, scope: !569)
!636 = !DILocation(line: 271, column: 24, scope: !569)
!637 = !DILocation(line: 271, column: 12, scope: !569, atomGroup: 13, atomRank: 2)
!638 = !DILocation(line: 272, column: 20, scope: !569)
!639 = !DILocation(line: 272, column: 5, scope: !569)
!640 = !DILocation(line: 273, column: 5, scope: !569)
!641 = !DILocation(line: 274, column: 5, scope: !569)
!642 = !DILocation(line: 276, column: 13, scope: !569)
!643 = !DILocation(line: 276, column: 25, scope: !569)
!644 = !DILocation(line: 277, column: 11, scope: !569)
!645 = !DILocation(line: 277, column: 13, scope: !569, atomGroup: 15, atomRank: 1)
!646 = !DILocation(line: 278, column: 11, scope: !569)
!647 = !DILocation(line: 278, column: 13, scope: !569, atomGroup: 16, atomRank: 1)
!648 = !DILocation(line: 279, column: 11, scope: !569)
!649 = !DILocation(line: 279, column: 20, scope: !569, atomGroup: 17, atomRank: 1)
!650 = !DILocation(line: 280, column: 21, scope: !569, atomGroup: 18, atomRank: 3)
!651 = !DILocation(line: 280, column: 21, scope: !569, atomGroup: 18, atomRank: 2)
!652 = !DILocation(line: 280, column: 11, scope: !569)
!653 = !DILocation(line: 280, column: 19, scope: !569, atomGroup: 18, atomRank: 1)
!654 = !DILocation(line: 281, column: 36, scope: !569)
!655 = !DILocation(line: 281, column: 45, scope: !569)
!656 = !DILocation(line: 281, column: 5, scope: !569)
!657 = !DILocation(line: 282, column: 25, scope: !569)
!658 = !DILocation(line: 282, column: 37, scope: !569)
!659 = !DILocation(line: 282, column: 25, scope: !569, atomGroup: 19, atomRank: 2)
!660 = !DILocation(line: 282, column: 11, scope: !569)
!661 = !DILocation(line: 282, column: 22, scope: !569, atomGroup: 19, atomRank: 1)
!662 = !DILocation(line: 283, column: 11, scope: !569)
!663 = !DILocation(line: 283, column: 18, scope: !569, atomGroup: 20, atomRank: 1)
!664 = !DILocation(line: 284, column: 11, scope: !569)
!665 = !DILocation(line: 284, column: 16, scope: !569, atomGroup: 21, atomRank: 1)
!666 = !DILocation(line: 286, column: 13, scope: !569)
!667 = !DILocation(line: 286, column: 25, scope: !569)
!668 = !DILocation(line: 287, column: 11, scope: !569)
!669 = !DILocation(line: 287, column: 13, scope: !569, atomGroup: 23, atomRank: 1)
!670 = !DILocation(line: 288, column: 11, scope: !569)
!671 = !DILocation(line: 288, column: 13, scope: !569, atomGroup: 24, atomRank: 1)
!672 = !DILocation(line: 289, column: 11, scope: !569)
!673 = !DILocation(line: 289, column: 20, scope: !569, atomGroup: 25, atomRank: 1)
!674 = !DILocation(line: 290, column: 21, scope: !569, atomGroup: 26, atomRank: 3)
!675 = !DILocation(line: 290, column: 21, scope: !569, atomGroup: 26, atomRank: 2)
!676 = !DILocation(line: 290, column: 11, scope: !569)
!677 = !DILocation(line: 290, column: 19, scope: !569, atomGroup: 26, atomRank: 1)
!678 = !DILocation(line: 291, column: 36, scope: !569)
!679 = !DILocation(line: 291, column: 45, scope: !569)
!680 = !DILocation(line: 291, column: 5, scope: !569)
!681 = !DILocation(line: 292, column: 25, scope: !569)
!682 = !DILocation(line: 292, column: 37, scope: !569)
!683 = !DILocation(line: 292, column: 25, scope: !569, atomGroup: 27, atomRank: 2)
!684 = !DILocation(line: 292, column: 11, scope: !569)
!685 = !DILocation(line: 292, column: 22, scope: !569, atomGroup: 27, atomRank: 1)
!686 = !DILocation(line: 293, column: 11, scope: !569)
!687 = !DILocation(line: 293, column: 18, scope: !569, atomGroup: 28, atomRank: 1)
!688 = !DILocation(line: 294, column: 11, scope: !569)
!689 = !DILocation(line: 294, column: 16, scope: !569, atomGroup: 29, atomRank: 1)
!690 = !DILocation(line: 296, column: 13, scope: !569)
!691 = !DILocation(line: 296, column: 25, scope: !569)
!692 = !DILocation(line: 297, column: 11, scope: !569)
!693 = !DILocation(line: 297, column: 13, scope: !569, atomGroup: 31, atomRank: 1)
!694 = !DILocation(line: 298, column: 11, scope: !569)
!695 = !DILocation(line: 298, column: 13, scope: !569, atomGroup: 32, atomRank: 1)
!696 = !DILocation(line: 299, column: 11, scope: !569)
!697 = !DILocation(line: 299, column: 20, scope: !569, atomGroup: 33, atomRank: 1)
!698 = !DILocation(line: 300, column: 21, scope: !569, atomGroup: 34, atomRank: 3)
!699 = !DILocation(line: 300, column: 21, scope: !569, atomGroup: 34, atomRank: 2)
!700 = !DILocation(line: 300, column: 11, scope: !569)
!701 = !DILocation(line: 300, column: 19, scope: !569, atomGroup: 34, atomRank: 1)
!702 = !DILocation(line: 301, column: 36, scope: !569)
!703 = !DILocation(line: 301, column: 45, scope: !569)
!704 = !DILocation(line: 301, column: 5, scope: !569)
!705 = !DILocation(line: 302, column: 25, scope: !569)
!706 = !DILocation(line: 302, column: 37, scope: !569)
!707 = !DILocation(line: 302, column: 11, scope: !569)
!708 = !DILocation(line: 302, column: 22, scope: !569, atomGroup: 35, atomRank: 1)
!709 = !DILocation(line: 303, column: 25, scope: !569)
!710 = !DILocation(line: 303, column: 37, scope: !569)
!711 = !DILocation(line: 303, column: 25, scope: !569, atomGroup: 36, atomRank: 2)
!712 = !DILocation(line: 303, column: 11, scope: !569)
!713 = !DILocation(line: 303, column: 5, scope: !569)
!714 = !DILocation(line: 303, column: 22, scope: !569, atomGroup: 36, atomRank: 1)
!715 = !DILocation(line: 304, column: 25, scope: !569)
!716 = !DILocation(line: 304, column: 37, scope: !569)
!717 = !DILocation(line: 304, column: 25, scope: !569, atomGroup: 37, atomRank: 2)
!718 = !DILocation(line: 304, column: 11, scope: !569)
!719 = !DILocation(line: 304, column: 5, scope: !569)
!720 = !DILocation(line: 304, column: 22, scope: !569, atomGroup: 37, atomRank: 1)
!721 = !DILocation(line: 305, column: 11, scope: !569)
!722 = !DILocation(line: 305, column: 18, scope: !569, atomGroup: 38, atomRank: 1)
!723 = !DILocation(line: 306, column: 11, scope: !569)
!724 = !DILocation(line: 306, column: 16, scope: !569, atomGroup: 39, atomRank: 1)
!725 = !DILocation(line: 308, column: 13, scope: !569)
!726 = !DILocation(line: 308, column: 25, scope: !569)
!727 = !DILocation(line: 309, column: 11, scope: !569)
!728 = !DILocation(line: 309, column: 13, scope: !569, atomGroup: 41, atomRank: 1)
!729 = !DILocation(line: 310, column: 11, scope: !569)
!730 = !DILocation(line: 310, column: 13, scope: !569, atomGroup: 42, atomRank: 1)
!731 = !DILocation(line: 311, column: 11, scope: !569)
!732 = !DILocation(line: 311, column: 22, scope: !569, atomGroup: 43, atomRank: 1)
!733 = !DILocation(line: 312, column: 23, scope: !569, atomGroup: 44, atomRank: 3)
!734 = !DILocation(line: 312, column: 23, scope: !569, atomGroup: 44, atomRank: 2)
!735 = !DILocation(line: 312, column: 11, scope: !569)
!736 = !DILocation(line: 312, column: 21, scope: !569, atomGroup: 44, atomRank: 1)
!737 = !DILocation(line: 313, column: 38, scope: !569)
!738 = !DILocation(line: 313, column: 49, scope: !569)
!739 = !DILocation(line: 313, column: 5, scope: !569)
!740 = !DILocation(line: 314, column: 27, scope: !569)
!741 = !DILocation(line: 314, column: 39, scope: !569)
!742 = !DILocation(line: 314, column: 27, scope: !569, atomGroup: 45, atomRank: 2)
!743 = !DILocation(line: 314, column: 11, scope: !569)
!744 = !DILocation(line: 314, column: 24, scope: !569, atomGroup: 45, atomRank: 1)
!745 = !DILocation(line: 315, column: 27, scope: !569)
!746 = !DILocation(line: 315, column: 39, scope: !569)
!747 = !DILocation(line: 315, column: 27, scope: !569, atomGroup: 46, atomRank: 2)
!748 = !DILocation(line: 315, column: 11, scope: !569)
!749 = !DILocation(line: 315, column: 5, scope: !569)
!750 = !DILocation(line: 315, column: 24, scope: !569, atomGroup: 46, atomRank: 1)
!751 = !DILocation(line: 316, column: 11, scope: !569)
!752 = !DILocation(line: 316, column: 18, scope: !569, atomGroup: 47, atomRank: 1)
!753 = !DILocation(line: 317, column: 11, scope: !569)
!754 = !DILocation(line: 317, column: 16, scope: !569, atomGroup: 48, atomRank: 1)
!755 = !DILocation(line: 319, column: 13, scope: !569)
!756 = !DILocation(line: 319, column: 25, scope: !569)
!757 = !DILocation(line: 319, column: 10, scope: !569, atomGroup: 49, atomRank: 1)
!758 = !DILocation(line: 320, column: 1, scope: !569, atomGroup: 50, atomRank: 1)
!759 = !DISubprogram(name: "Heap_Alloc", scope: !760, file: !760, line: 23, type: !761, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!760 = !DIFile(filename: "include/sys/heap.h", directory: "/tmp/bt3")
!761 = !DISubroutineType(types: !762)
!762 = !{!763, !23, !8, !23, !23}
!763 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!764 = !DISubprogram(name: "memset", scope: !11, file: !11, line: 56, type: !765, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!765 = !DISubroutineType(types: !766)
!766 = !{!763, !763, !23, !8}
!767 = !DISubprogram(name: "HudSprite_InitPlain", scope: !11, file: !11, line: 32, type: !321, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!768 = distinct !DISubprogram(name: "HudNotice_Term", scope: !11, file: !11, line: 323, type: !124, scopeLine: 323, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !769, keyInstructions: true)
!769 = !{!770}
!770 = !DILocalVariable(name: "i", scope: !768, file: !11, line: 324, type: !23)
!771 = !DILocation(line: 326, column: 9, scope: !772)
!772 = distinct !DILexicalBlock(scope: !768, file: !11, line: 326, column: 9)
!773 = !DILocation(line: 326, column: 21, scope: !772)
!774 = !DILocation(line: 326, column: 25, scope: !772, atomGroup: 1, atomRank: 2)
!775 = !DILocation(line: 326, column: 25, scope: !772, atomGroup: 1, atomRank: 1)
!776 = !DILocation(line: 327, column: 19, scope: !777)
!777 = distinct !DILexicalBlock(scope: !772, file: !11, line: 326, column: 31)
!778 = !DILocation(line: 327, column: 9, scope: !777)
!779 = !DILocation(line: 330, column: 13, scope: !780)
!780 = distinct !DILexicalBlock(scope: !781, file: !11, line: 330, column: 13)
!781 = distinct !DILexicalBlock(scope: !782, file: !11, line: 329, column: 29)
!782 = distinct !DILexicalBlock(scope: !768, file: !11, line: 329, column: 5)
!783 = !DILocation(line: 328, column: 5, scope: !777)
!784 = !DILocation(line: 0, scope: !768)
!785 = !DILocation(line: 330, column: 25, scope: !780)
!786 = !DILocation(line: 330, column: 33, scope: !780)
!787 = !DILocation(line: 330, column: 41, scope: !780, atomGroup: 5, atomRank: 2)
!788 = !DILocation(line: 330, column: 41, scope: !780, atomGroup: 5, atomRank: 1)
!789 = !DILocation(line: 331, column: 23, scope: !790)
!790 = distinct !DILexicalBlock(scope: !780, file: !11, line: 330, column: 47)
!791 = !DILocation(line: 331, column: 13, scope: !790)
!792 = !DILocation(line: 333, column: 13, scope: !793)
!793 = distinct !DILexicalBlock(scope: !781, file: !11, line: 333, column: 13)
!794 = !DILocation(line: 333, column: 25, scope: !793)
!795 = !DILocation(line: 332, column: 9, scope: !790)
!796 = !DILocation(line: 333, column: 33, scope: !793)
!797 = !DILocation(line: 333, column: 43, scope: !793, atomGroup: 6, atomRank: 2)
!798 = !DILocation(line: 333, column: 43, scope: !793, atomGroup: 6, atomRank: 1)
!799 = !DILocation(line: 334, column: 23, scope: !800)
!800 = distinct !DILexicalBlock(scope: !793, file: !11, line: 333, column: 49)
!801 = !DILocation(line: 334, column: 13, scope: !800)
!802 = !DILocation(line: 335, column: 9, scope: !800)
!803 = !DILocation(line: 330, column: 41, scope: !780, atomGroup: 78, atomRank: 2)
!804 = !DILocation(line: 330, column: 41, scope: !780, atomGroup: 78, atomRank: 1)
!805 = !DILocation(line: 333, column: 43, scope: !793, atomGroup: 79, atomRank: 2)
!806 = !DILocation(line: 333, column: 43, scope: !793, atomGroup: 79, atomRank: 1)
!807 = !DILocation(line: 330, column: 41, scope: !780, atomGroup: 83, atomRank: 2)
!808 = !DILocation(line: 330, column: 41, scope: !780, atomGroup: 83, atomRank: 1)
!809 = !DILocation(line: 333, column: 43, scope: !793, atomGroup: 84, atomRank: 2)
!810 = !DILocation(line: 333, column: 43, scope: !793, atomGroup: 84, atomRank: 1)
!811 = !DILocation(line: 330, column: 41, scope: !780, atomGroup: 88, atomRank: 2)
!812 = !DILocation(line: 330, column: 41, scope: !780, atomGroup: 88, atomRank: 1)
!813 = !DILocation(line: 333, column: 43, scope: !793, atomGroup: 89, atomRank: 2)
!814 = !DILocation(line: 333, column: 43, scope: !793, atomGroup: 89, atomRank: 1)
!815 = !DILocation(line: 337, column: 9, scope: !816)
!816 = distinct !DILexicalBlock(scope: !768, file: !11, line: 337, column: 9)
!817 = !DILocation(line: 337, column: 21, scope: !816)
!818 = !DILocation(line: 337, column: 26, scope: !816, atomGroup: 9, atomRank: 2)
!819 = !DILocation(line: 337, column: 26, scope: !816, atomGroup: 9, atomRank: 1)
!820 = !DILocation(line: 338, column: 19, scope: !821)
!821 = distinct !DILexicalBlock(scope: !816, file: !11, line: 337, column: 32)
!822 = !DILocation(line: 338, column: 9, scope: !821)
!823 = !DILocation(line: 340, column: 9, scope: !824)
!824 = distinct !DILexicalBlock(scope: !768, file: !11, line: 340, column: 9)
!825 = !DILocation(line: 339, column: 5, scope: !821)
!826 = !DILocation(line: 340, column: 20, scope: !824, atomGroup: 10, atomRank: 2)
!827 = !DILocation(line: 340, column: 20, scope: !824, atomGroup: 10, atomRank: 1)
!828 = !DILocation(line: 341, column: 19, scope: !829)
!829 = distinct !DILexicalBlock(scope: !824, file: !11, line: 340, column: 26)
!830 = !DILocation(line: 341, column: 9, scope: !829)
!831 = !DILocation(line: 342, column: 5, scope: !829)
!832 = !DILocation(line: 343, column: 1, scope: !768, atomGroup: 11, atomRank: 1)
!833 = !DISubprogram(name: "Heap_Free", scope: !760, file: !760, line: 24, type: !834, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!834 = !DISubroutineType(types: !835)
!835 = !{null, !763}
!836 = distinct !DISubprogram(name: "HudNotice_Reset", scope: !11, file: !11, line: 346, type: !124, scopeLine: 346, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !837, keyInstructions: true)
!837 = !{!838, !839}
!838 = !DILocalVariable(name: "node", scope: !836, file: !11, line: 347, type: !63)
!839 = !DILocalVariable(name: "i", scope: !836, file: !11, line: 348, type: !23)
!840 = !DILocation(line: 350, column: 5, scope: !836)
!841 = !DILocation(line: 350, column: 17, scope: !836)
!842 = !DILocation(line: 350, column: 23, scope: !836, atomGroup: 1, atomRank: 1)
!843 = !DILocation(line: 351, column: 13, scope: !836)
!844 = !DILocation(line: 351, column: 25, scope: !836)
!845 = !DILocation(line: 351, column: 12, scope: !836)
!846 = !DILocation(line: 351, column: 5, scope: !836)
!847 = !DILocation(line: 352, column: 13, scope: !836)
!848 = !DILocation(line: 352, column: 25, scope: !836)
!849 = !DILocation(line: 352, column: 12, scope: !836)
!850 = !DILocation(line: 352, column: 5, scope: !836)
!851 = !DILocation(line: 353, column: 21, scope: !836)
!852 = !DILocation(line: 353, column: 33, scope: !836)
!853 = !DILocation(line: 353, column: 20, scope: !836)
!854 = !DILocation(line: 353, column: 5, scope: !836)
!855 = !DILocation(line: 0, scope: !836)
!856 = !DILocation(line: 355, column: 25, scope: !857)
!857 = distinct !DILexicalBlock(scope: !858, file: !11, line: 354, column: 30)
!858 = distinct !DILexicalBlock(scope: !836, file: !11, line: 354, column: 5)
!859 = !DILocation(line: 355, column: 37, scope: !857)
!860 = !DILocation(line: 355, column: 24, scope: !857)
!861 = !DILocation(line: 355, column: 9, scope: !857)
!862 = !DILocation(line: 357, column: 21, scope: !836)
!863 = !DILocation(line: 357, column: 33, scope: !836)
!864 = !DILocation(line: 357, column: 20, scope: !836)
!865 = !DILocation(line: 357, column: 5, scope: !836)
!866 = !DILocation(line: 358, column: 13, scope: !836)
!867 = !DILocation(line: 358, column: 25, scope: !836)
!868 = !DILocation(line: 359, column: 11, scope: !836)
!869 = !DILocation(line: 359, column: 15, scope: !836, atomGroup: 8, atomRank: 1)
!870 = !DILocation(line: 360, column: 11, scope: !836)
!871 = !DILocation(line: 360, column: 16, scope: !836, atomGroup: 9, atomRank: 1)
!872 = !DILocation(line: 361, column: 11, scope: !836)
!873 = !DILocation(line: 361, column: 16, scope: !836, atomGroup: 10, atomRank: 1)
!874 = !DILocation(line: 362, column: 1, scope: !836, atomGroup: 11, atomRank: 1)
