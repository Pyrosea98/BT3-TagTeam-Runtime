; ModuleID = '/src/src/menu/menu_i_c.c'
source_filename = "/src/src/menu/menu_i_c.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.Pad = type { [256 x i8], i32, i32, i32, [4 x i8], i32, [18 x i8], i32, i16, [2 x i8], [2 x float], [2 x float], i32, i32, i32, i32, i32, i32, i32, i32, float, i32, [24 x i8], i32, i32, i32, i32, i32, i32, i32, i32, i32, [2 x float], [2 x float], [12 x i8] }

@gLogo = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@gPad = external local_unnamed_addr global [2 x %struct.Pad], align 16
@gMenuArc0 = external local_unnamed_addr global i32, align 4
@gProgress = external local_unnamed_addr global i32, align 4
@.str = private unnamed_addr constant [11 x i8] c"skip_logos\00", align 1, !dbg !25
@.str.1 = private unnamed_addr constant [24 x i8] c"show_credits_at_startup\00", align 1, !dbg !32
@.str.2 = private unnamed_addr constant [11 x i8] c"skip_intro\00", align 1, !dbg !37

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Logo_Init(ptr noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !59 {
  %4 = alloca ptr addrspace(271), align 4, !DIAssignID !68
    #dbg_assign(i1 poison, !67, !DIExpression(), !68, ptr %4, !DIExpression(), !69)
    #dbg_value(ptr %0, !64, !DIExpression(), !69)
    #dbg_value(i32 %1, !65, !DIExpression(), !69)
    #dbg_value(i32 %2, !66, !DIExpression(), !69)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #3, !dbg !70
    #dbg_assign(ptr addrspace(271) null, !67, !DIExpression(), !71, ptr %4, !DIExpression(), !69)
  %5 = tail call ptr @Heap_Alloc(i32 noundef 36, i32 noundef 32, i32 noundef 0, i32 noundef 2) #4, !dbg !72
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !73
  store ptr addrspace(271) %6, ptr @gLogo, align 4, !dbg !74
  %7 = tail call ptr @memset(ptr noundef %5, i32 noundef 0, i32 noundef 36) #4, !dbg !75
  %8 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !76
  %9 = getelementptr inbounds i32, ptr addrspace(271) %8, i32 %1, !dbg !77
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !77
  %11 = and i32 %10, -4, !dbg !78
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 %11, !dbg !79
  store ptr addrspace(271) %12, ptr %4, align 4, !dbg !80, !DIAssignID !81
    #dbg_assign(ptr addrspace(271) %12, !67, !DIExpression(), !81, ptr %4, !DIExpression(), !69)
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !82
  call void @Res_RelocateOffsets(ptr noundef nonnull %4, ptr noundef %13, ptr noundef %13) #4, !dbg !83
  %14 = load ptr addrspace(271), ptr %4, align 4, !dbg !84
  %15 = load ptr addrspace(271), ptr @gLogo, align 4, !dbg !85
  store ptr addrspace(271) %14, ptr addrspace(271) %15, align 4, !dbg !86
  %16 = load ptr addrspace(271), ptr @gLogo, align 4, !dbg !87
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 12, !dbg !88
  store i32 %2, ptr addrspace(271) %17, align 4, !dbg !89
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #3, !dbg !90
  ret void, !dbg !91
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !92 dso_local ptr @Heap_Alloc(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !96 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !99 dso_local void @Res_RelocateOffsets(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Logo_Term() local_unnamed_addr #0 !dbg !102 {
  %1 = load ptr addrspace(271), ptr @gLogo, align 4, !dbg !105
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !107
  br i1 %2, label %5, label %3, !dbg !108

3:                                                ; preds = %0
  %4 = addrspacecast ptr addrspace(271) %1 to ptr, !dbg !109
  tail call void @Heap_Free(ptr noundef %4) #4, !dbg !111
  store ptr addrspace(271) null, ptr @gLogo, align 4, !dbg !112
  br label %5, !dbg !113

5:                                                ; preds = %3, %0
  ret void, !dbg !114
}

; Function Attrs: noimplicitfloat
declare !dbg !115 dso_local void @Heap_Free(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Logo_Show(ptr noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, i32 noundef %5, i32 noundef %6, i32 noundef %7) local_unnamed_addr #0 !dbg !118 {
  %9 = alloca ptr addrspace(271), align 4, !DIAssignID !130
    #dbg_value(ptr %0, !122, !DIExpression(), !131)
    #dbg_value(i32 %1, !123, !DIExpression(), !131)
    #dbg_value(i32 %2, !124, !DIExpression(), !131)
    #dbg_value(i32 %3, !125, !DIExpression(), !131)
    #dbg_value(i32 %4, !126, !DIExpression(), !131)
    #dbg_value(i32 %5, !127, !DIExpression(), !131)
    #dbg_value(i32 %6, !128, !DIExpression(), !131)
    #dbg_value(i32 %7, !129, !DIExpression(), !131)
  tail call void @Port_ModStartupLog(i32 noundef %1) #4, !dbg !132
    #dbg_assign(i1 poison, !67, !DIExpression(), !130, ptr %9, !DIExpression(), !133)
    #dbg_value(ptr %0, !64, !DIExpression(), !133)
    #dbg_value(i32 %1, !65, !DIExpression(), !133)
    #dbg_value(i32 %2, !66, !DIExpression(), !133)
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #3, !dbg !135
    #dbg_assign(ptr addrspace(271) null, !67, !DIExpression(), !136, ptr %9, !DIExpression(), !133)
  %10 = tail call ptr @Heap_Alloc(i32 noundef 36, i32 noundef 32, i32 noundef 0, i32 noundef 2) #4, !dbg !137
  %11 = addrspacecast ptr %10 to ptr addrspace(271), !dbg !138
  store ptr addrspace(271) %11, ptr @gLogo, align 4, !dbg !139
  %12 = tail call ptr @memset(ptr noundef %10, i32 noundef 0, i32 noundef 36) #4, !dbg !140
  %13 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !141
  %14 = getelementptr inbounds i32, ptr addrspace(271) %13, i32 %1, !dbg !142
  %15 = load i32, ptr addrspace(271) %14, align 4, !dbg !142
  %16 = and i32 %15, -4, !dbg !143
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 %16, !dbg !144
  store ptr addrspace(271) %17, ptr %9, align 4, !dbg !145, !DIAssignID !146
    #dbg_assign(ptr addrspace(271) %17, !67, !DIExpression(), !146, ptr %9, !DIExpression(), !133)
  %18 = addrspacecast ptr addrspace(271) %17 to ptr, !dbg !147
  call void @Res_RelocateOffsets(ptr noundef nonnull %9, ptr noundef %18, ptr noundef %18) #4, !dbg !148
  %19 = load ptr addrspace(271), ptr %9, align 4, !dbg !149
  %20 = load ptr addrspace(271), ptr @gLogo, align 4, !dbg !150
  store ptr addrspace(271) %19, ptr addrspace(271) %20, align 4, !dbg !151
  %21 = load ptr addrspace(271), ptr @gLogo, align 4, !dbg !152
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 12, !dbg !153
  store i32 %2, ptr addrspace(271) %22, align 4, !dbg !154
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #3, !dbg !155
  %23 = icmp eq i32 %7, 0, !dbg !156
  br i1 %23, label %36, label %24, !dbg !158

24:                                               ; preds = %8
  %25 = icmp eq i32 %5, 0, !dbg !159
  br i1 %25, label %27, label %26, !dbg !162

26:                                               ; preds = %24
  call void @ColorFade_StartOut(i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef %3) #4, !dbg !163
  br label %28, !dbg !165

27:                                               ; preds = %24
  call void @ColorFade_StartOut(i32 noundef 255, i32 noundef 255, i32 noundef 255, i32 noundef %3) #4, !dbg !166
  br label %28

28:                                               ; preds = %26, %27
  br label %29, !dbg !168

29:                                               ; preds = %32, %28
  call void @Gfx_BeginFrame() #4, !dbg !171
  call void @Pad_Update() #4, !dbg !172
  call void @ColorFade_Update() #4, !dbg !173
  call void @File_WaitPartitionTimeout(i32 noundef 2) #4, !dbg !174
  call void @ColorFade_Draw() #4, !dbg !175
  call void @Gfx_EndFrame(i32 noundef 1) #4, !dbg !176
  call void @Dma_Flush() #4, !dbg !177
  call void @File_Stub264D90() #4, !dbg !178
  %30 = call i32 @ColorFade_IsFadingOut() #4, !dbg !179
  %31 = icmp eq i32 %30, 0, !dbg !180
  br i1 %31, label %33, label %32, !dbg !168

32:                                               ; preds = %29, %33
  br label %29, !dbg !171, !llvm.loop !181

33:                                               ; preds = %29
  %34 = call i32 @ColorFade_IsOutDone() #4, !dbg !184
  %35 = icmp eq i32 %34, 0, !dbg !185
  br i1 %35, label %32, label %36, !dbg !186

36:                                               ; preds = %33, %8
  %37 = icmp eq i32 %5, 0, !dbg !187
  br i1 %37, label %39, label %38, !dbg !189

38:                                               ; preds = %36
  call void @ColorFade_StartIn(i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef %3) #4, !dbg !190
  br label %40, !dbg !192

39:                                               ; preds = %36
  call void @ColorFade_StartIn(i32 noundef 255, i32 noundef 255, i32 noundef 255, i32 noundef %3) #4, !dbg !193
  br label %40

40:                                               ; preds = %39, %38
  %41 = icmp eq i32 %6, 0
  %42 = sdiv i32 %3, 2
  br label %43, !dbg !195

43:                                               ; preds = %81, %40
  call void @Gfx_BeginFrame() #4, !dbg !196
  call void @Pad_Update() #4, !dbg !198
  call void @ColorFade_Update() #4, !dbg !199
  %44 = load ptr addrspace(271), ptr @gLogo, align 4, !dbg !200
  %45 = load ptr addrspace(271), ptr addrspace(271) %44, align 4, !dbg !201
  %46 = addrspacecast ptr addrspace(271) %45 to ptr, !dbg !200
  call void @Sprite_DrawPicture(ptr noundef %46, i32 noundef 0, i32 noundef 0, i32 noundef 128) #4, !dbg !202
  call void @File_WaitPartitionTimeout(i32 noundef 2) #4, !dbg !203
  call void @ColorFade_Draw() #4, !dbg !204
  call void @Gfx_EndFrame(i32 noundef 1) #4, !dbg !205
  call void @Dma_Flush() #4, !dbg !206
  call void @File_Stub264D90() #4, !dbg !207
  %47 = call i32 @ColorFade_IsInDone() #4, !dbg !208
  %48 = icmp eq i32 %47, 0, !dbg !210
  br i1 %48, label %54, label %49, !dbg !211

49:                                               ; preds = %43
  %50 = load ptr addrspace(271), ptr @gLogo, align 4, !dbg !212
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 8, !dbg !214
  %52 = load i32, ptr addrspace(271) %51, align 4, !dbg !215
  %53 = or i32 %52, 1, !dbg !216
  store i32 %53, ptr addrspace(271) %51, align 4, !dbg !217
  br label %54, !dbg !218

54:                                               ; preds = %49, %43
  %55 = call i32 @ColorFade_IsFadingOut() #4, !dbg !219
  %56 = icmp eq i32 %55, 0, !dbg !221
  br i1 %56, label %57, label %81, !dbg !222

57:                                               ; preds = %54
  %58 = call i32 @ColorFade_IsOutDone() #4, !dbg !223
  %59 = icmp eq i32 %58, 0, !dbg !225
  br i1 %59, label %60, label %101, !dbg !226

60:                                               ; preds = %57
  %61 = load ptr addrspace(271), ptr @gLogo, align 4, !dbg !227
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 8, !dbg !229
  %63 = load i32, ptr addrspace(271) %62, align 4, !dbg !229
  %64 = and i32 %63, 1, !dbg !230
  %65 = icmp eq i32 %64, 0, !dbg !231
  br i1 %65, label %80, label %66, !dbg !232

66:                                               ; preds = %60
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 16, !dbg !233
  %68 = load i32, ptr addrspace(271) %67, align 4, !dbg !235
  %69 = add nsw i32 %68, 1, !dbg !236
  store i32 %69, ptr addrspace(271) %67, align 4, !dbg !237
  %70 = load ptr addrspace(271), ptr @gLogo, align 4, !dbg !238
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %70, i32 16, !dbg !240
  %72 = load i32, ptr addrspace(271) %71, align 4, !dbg !240
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %70, i32 12, !dbg !241
  %74 = load i32, ptr addrspace(271) %73, align 4, !dbg !241
  %75 = add nsw i32 %74, 2, !dbg !242
  %76 = icmp slt i32 %72, %75, !dbg !243
  br i1 %76, label %80, label %77, !dbg !244

77:                                               ; preds = %66
  br i1 %41, label %79, label %78, !dbg !245

78:                                               ; preds = %77
  call void @ColorFade_StartOut(i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef %3) #4, !dbg !248
  br label %80, !dbg !250

79:                                               ; preds = %77
  call void @ColorFade_StartOut(i32 noundef 255, i32 noundef 255, i32 noundef 255, i32 noundef %3) #4, !dbg !251
  br label %80

80:                                               ; preds = %66, %79, %78, %60
  switch i32 %4, label %81 [
    i32 1, label %82
    i32 2, label %89
  ], !dbg !253

81:                                               ; preds = %80, %87, %88, %82, %94, %100, %99, %89, %54
  br label %43, !dbg !196

82:                                               ; preds = %80
  %83 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !254
  %84 = and i32 %83, 4608, !dbg !257
  %85 = icmp eq i32 %84, 0, !dbg !258
  br i1 %85, label %81, label %86, !dbg !259

86:                                               ; preds = %82
  br i1 %41, label %88, label %87, !dbg !260

87:                                               ; preds = %86
  call void @ColorFade_StartOut(i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef %42) #4, !dbg !263
  br label %81, !dbg !265

88:                                               ; preds = %86
  call void @ColorFade_StartOut(i32 noundef 255, i32 noundef 255, i32 noundef 255, i32 noundef %42) #4, !dbg !266
  br label %81

89:                                               ; preds = %80
  %90 = load ptr addrspace(271), ptr @gLogo, align 4, !dbg !268
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %90, i32 16, !dbg !270
  %92 = load i32, ptr addrspace(271) %91, align 4, !dbg !270
  %93 = icmp sgt i32 %92, 59, !dbg !271
  br i1 %93, label %94, label %81, !dbg !272

94:                                               ; preds = %89
  %95 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !273
  %96 = and i32 %95, 4608, !dbg !276
  %97 = icmp eq i32 %96, 0, !dbg !277
  br i1 %97, label %81, label %98, !dbg !278

98:                                               ; preds = %94
  br i1 %41, label %100, label %99, !dbg !279

99:                                               ; preds = %98
  call void @ColorFade_StartOut(i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef %3) #4, !dbg !282
  br label %81, !dbg !284

100:                                              ; preds = %98
  call void @ColorFade_StartOut(i32 noundef 255, i32 noundef 255, i32 noundef 255, i32 noundef %3) #4, !dbg !285
  br label %81

101:                                              ; preds = %57
  %102 = call i32 @sceGsSyncPath(i32 noundef 0, i16 noundef 0) #4, !dbg !287
  %103 = load ptr addrspace(271), ptr @gLogo, align 4, !dbg !288
  %104 = icmp eq ptr addrspace(271) %103, null, !dbg !290
  br i1 %104, label %107, label %105, !dbg !291

105:                                              ; preds = %101
  %106 = addrspacecast ptr addrspace(271) %103 to ptr, !dbg !292
  call void @Heap_Free(ptr noundef %106) #4, !dbg !293
  store ptr addrspace(271) null, ptr @gLogo, align 4, !dbg !294
  br label %107, !dbg !295

107:                                              ; preds = %101, %105
  call void @Dma_ResetBuffers() #4, !dbg !296
  ret void, !dbg !297
}

; Function Attrs: noimplicitfloat
declare !dbg !298 dso_local void @Port_ModStartupLog(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !301 dso_local void @ColorFade_StartOut(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !304 dso_local void @Gfx_BeginFrame() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !305 dso_local void @Pad_Update() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !307 dso_local void @ColorFade_Update() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !308 dso_local void @File_WaitPartitionTimeout(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !311 dso_local void @ColorFade_Draw() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !312 dso_local void @Gfx_EndFrame(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !313 dso_local void @Dma_Flush() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !314 dso_local void @File_Stub264D90() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !315 dso_local i32 @ColorFade_IsFadingOut() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !318 dso_local i32 @ColorFade_IsOutDone() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !319 dso_local void @ColorFade_StartIn(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !320 dso_local void @Sprite_DrawPicture(ptr noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !323 dso_local i32 @ColorFade_IsInDone() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !324 dso_local i32 @sceGsSyncPath(i32 noundef, i16 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !329 dso_local void @Dma_ResetBuffers() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Logo_ShowAll(ptr noundef %0) local_unnamed_addr #0 !dbg !330 {
    #dbg_value(ptr %0, !334, !DIExpression(), !335)
  %2 = load i32, ptr %0, align 4, !dbg !336
  %3 = icmp ugt i32 %2, 9, !dbg !338
  br i1 %3, label %4, label %5, !dbg !339

4:                                                ; preds = %1
  tail call void @Logo_Show(ptr noundef nonnull %0, i32 noundef 9, i32 noundef 120, i32 noundef 60, i32 noundef 1, i32 noundef 1, i32 noundef 0, i32 noundef 0) #5, !dbg !340
  tail call void @Logo_Show(ptr noundef nonnull %0, i32 noundef 10, i32 noundef 120, i32 noundef 60, i32 noundef 1, i32 noundef 0, i32 noundef 0, i32 noundef 0) #5, !dbg !342
  br label %5, !dbg !343

5:                                                ; preds = %4, %1
  tail call void @Logo_Show(ptr noundef nonnull %0, i32 noundef 6, i32 noundef 120, i32 noundef 60, i32 noundef 1, i32 noundef 1, i32 noundef 0, i32 noundef 0) #5, !dbg !344
  tail call void @Logo_Show(ptr noundef nonnull %0, i32 noundef 7, i32 noundef 120, i32 noundef 60, i32 noundef 1, i32 noundef 0, i32 noundef 0, i32 noundef 0) #5, !dbg !345
  tail call void @Logo_Show(ptr noundef nonnull %0, i32 noundef 8, i32 noundef 120, i32 noundef 60, i32 noundef 1, i32 noundef 0, i32 noundef 0, i32 noundef 0) #5, !dbg !346
  tail call void @Logo_Show(ptr noundef nonnull %0, i32 noundef 3, i32 noundef 120, i32 noundef 60, i32 noundef 1, i32 noundef 0, i32 noundef 0, i32 noundef 0) #5, !dbg !347
  tail call void @Logo_Show(ptr noundef nonnull %0, i32 noundef 4, i32 noundef 120, i32 noundef 60, i32 noundef 1, i32 noundef 0, i32 noundef 0, i32 noundef 0) #5, !dbg !348
  tail call void @Logo_Show(ptr noundef nonnull %0, i32 noundef 5, i32 noundef 120, i32 noundef 60, i32 noundef 0, i32 noundef 0, i32 noundef 1, i32 noundef 0) #5, !dbg !349
  ret void, !dbg !350
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @FirstRun_WaitPartition(i32 noundef %0) local_unnamed_addr #0 !dbg !351 {
    #dbg_value(i32 %0, !353, !DIExpression(), !355)
    #dbg_value(i32 0, !354, !DIExpression(), !355)
  %2 = tail call i32 @File_IsPartitionLoaded(i32 noundef %0) #4, !dbg !356
  %3 = icmp eq i32 %2, 0, !dbg !358
  br i1 %3, label %4, label %22, !dbg !359

4:                                                ; preds = %1
  tail call void @Dma_ResetBuffers() #4, !dbg !360
  tail call void @Load_InitScreen() #4, !dbg !361
  tail call void @ColorFade_StartIn(i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 15) #4, !dbg !362
  br label %5, !dbg !363

5:                                                ; preds = %17, %4
  %6 = phi i32 [ 0, %4 ], [ %20, %17 ], !dbg !355
    #dbg_value(i32 poison, !354, !DIExpression(), !355)
  tail call void @Snd_Update() #4, !dbg !364
  tail call void @Gfx_BeginFrame() #4, !dbg !366
  tail call void @Pad_Update() #4, !dbg !367
  tail call void @ColorFade_Update() #4, !dbg !368
  tail call void @File_WaitPartitionTimeout(i32 noundef %0) #4, !dbg !369
  %7 = tail call i32 @File_IsPartitionLoaded(i32 noundef %0) #4, !dbg !370
  %8 = icmp ne i32 %7, 0, !dbg !372
  %9 = icmp eq i32 %6, 1, !dbg !373
  %10 = select i1 %8, i1 %9, i1 false, !dbg !373
  br i1 %10, label %11, label %12, !dbg !373

11:                                               ; preds = %5
  tail call void @ColorFade_StartOut(i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 15) #4, !dbg !374
    #dbg_value(i32 3, !354, !DIExpression(), !355)
  br label %12, !dbg !380

12:                                               ; preds = %11, %5
  %13 = phi i32 [ %6, %5 ], [ 3, %11 ], !dbg !355
    #dbg_value(i32 %13, !354, !DIExpression(), !355)
  tail call void @Load_UpdateScreen() #4, !dbg !381
  tail call void @Load_DrawScreen() #4, !dbg !382
  tail call void @ColorFade_Draw() #4, !dbg !383
  tail call void @Gfx_EndFrame(i32 noundef 2) #4, !dbg !384
  tail call void @Dma_Flush() #4, !dbg !385
  %14 = tail call i32 @ColorFade_IsInDone() #4, !dbg !386
    #dbg_value(i32 poison, !354, !DIExpression(), !355)
  %15 = tail call i32 @ColorFade_IsOutDone() #4, !dbg !388
  %16 = icmp eq i32 %15, 0, !dbg !390
  br i1 %16, label %17, label %21, !dbg !391

17:                                               ; preds = %12
  %18 = icmp ne i32 %14, 0, !dbg !392
  %19 = zext i1 %18 to i32, !dbg !393
  %20 = or i32 %13, %19, !dbg !393
    #dbg_value(i32 %20, !354, !DIExpression(), !355)
  tail call void @Load_ReadInput() #4, !dbg !394
  br label %5, !dbg !363, !llvm.loop !395

21:                                               ; preds = %12
  tail call void @Dma_ResetBuffers() #4, !dbg !397
  br label %22, !dbg !398

22:                                               ; preds = %1, %21
  ret void, !dbg !399
}

; Function Attrs: noimplicitfloat
declare !dbg !400 dso_local i32 @File_IsPartitionLoaded(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !403 dso_local void @Load_InitScreen() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !404 dso_local void @Snd_Update() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !405 dso_local void @Load_UpdateScreen() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !406 dso_local void @Load_DrawScreen() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !407 dso_local void @Load_ReadInput() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef i32 @FirstRun_Main() local_unnamed_addr #0 !dbg !408 {
  %1 = tail call i32 @File_LoadPartitionNw(i32 noundef 2) #4, !dbg !414
  %2 = tail call i32 @FirstRun_WaitPad() #5, !dbg !415
  tail call void @PadWatch_SetEnabled(i32 noundef 0) #4, !dbg !416
  %3 = load ptr addrspace(271), ptr @gMenuArc0, align 4, !dbg !417
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !419
  br i1 %4, label %5, label %12, !dbg !420

5:                                                ; preds = %0
  %6 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !421
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 4, !dbg !423
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !423
  %9 = add nsw i32 %8, 25, !dbg !424
  %10 = tail call ptr @File_LoadSync(i32 noundef %9, ptr noundef null, i32 noundef 0) #4, !dbg !425
  %11 = addrspacecast ptr %10 to ptr addrspace(271), !dbg !426
  store ptr addrspace(271) %11, ptr @gMenuArc0, align 4, !dbg !427
  br label %12, !dbg !428

12:                                               ; preds = %5, %0
  %13 = tail call i32 @BootCard_Run(i32 noundef 2) #4, !dbg !429
  %14 = load ptr addrspace(271), ptr @gMenuArc0, align 4, !dbg !430
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 12, !dbg !431
  %16 = load i32, ptr addrspace(271) %15, align 4, !dbg !431
  %17 = and i32 %16, -4, !dbg !432
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 %17, !dbg !433
  %19 = addrspacecast ptr addrspace(271) %18 to ptr, !dbg !434
  %20 = tail call ptr @Sprite_Unpack(ptr noundef %19, ptr noundef null, ptr noundef null) #4, !dbg !435
  %21 = addrspacecast ptr %20 to ptr addrspace(271), !dbg !436
    #dbg_value(ptr addrspace(271) %21, !410, !DIExpression(), !437)
  %22 = tail call i32 @Port_NetFixedStart() #4, !dbg !438
  %23 = icmp eq i32 %22, 0, !dbg !440
  br i1 %23, label %24, label %27, !dbg !441

24:                                               ; preds = %12
  %25 = tail call i32 @Port_Setting(ptr noundef nonnull @.str, i32 noundef 0) #4, !dbg !442
  %26 = icmp eq i32 %25, 0, !dbg !443
  br i1 %26, label %27, label %28, !dbg !444

27:                                               ; preds = %24, %12
  tail call void @Logo_ShowAll(ptr noundef %20) #5, !dbg !445
  br label %28, !dbg !447

28:                                               ; preds = %27, %24
  %29 = tail call i32 @Port_NetFixedStart() #4, !dbg !448
  %30 = icmp eq i32 %29, 0, !dbg !449
  br i1 %30, label %31, label %39, !dbg !450

31:                                               ; preds = %28
  %32 = tail call i32 @Port_Setting(ptr noundef nonnull @.str.1, i32 noundef 1) #4, !dbg !451
  %33 = icmp eq i32 %32, 0, !dbg !452
  br i1 %33, label %39, label %34, !dbg !453

34:                                               ; preds = %31, %34
  %35 = phi i32 [ %36, %34 ], [ 1, %31 ]
    #dbg_value(i32 %35, !411, !DIExpression(), !454)
  tail call void @Port_StartupCreditsFrame(i32 noundef %35) #4, !dbg !455
  tail call void @Gfx_BeginFrame() #4, !dbg !458
  tail call void @Pad_Update() #4, !dbg !459
  tail call void @File_WaitPartitionTimeout(i32 noundef 2) #4, !dbg !460
  tail call void @ColorFade_Draw() #4, !dbg !461
  tail call void @Gfx_EndFrame(i32 noundef 1) #4, !dbg !462
  tail call void @Dma_Flush() #4, !dbg !463
  tail call void @File_Stub264D90() #4, !dbg !464
  %36 = add nuw nsw i32 %35, 1, !dbg !465
    #dbg_value(i32 %36, !411, !DIExpression(), !454)
  %37 = icmp eq i32 %36, 241, !dbg !466
  br i1 %37, label %38, label %34, !dbg !467, !llvm.loop !468

38:                                               ; preds = %34
  tail call void @Port_StartupCreditsFrame(i32 noundef 0) #4, !dbg !471
  tail call void @Dma_ResetBuffers() #4, !dbg !472
  br label %39, !dbg !473

39:                                               ; preds = %38, %31, %28
  %40 = icmp eq ptr addrspace(271) %21, null, !dbg !474
  br i1 %40, label %42, label %41, !dbg !476

41:                                               ; preds = %39
  tail call void @Heap_Free(ptr noundef %20) #4, !dbg !477
  br label %42, !dbg !479

42:                                               ; preds = %41, %39
  %43 = load ptr addrspace(271), ptr @gMenuArc0, align 4, !dbg !480
  %44 = icmp eq ptr addrspace(271) %43, null, !dbg !482
  br i1 %44, label %47, label %45, !dbg !483

45:                                               ; preds = %42
  %46 = addrspacecast ptr addrspace(271) %43 to ptr, !dbg !484
  tail call void @Heap_Free(ptr noundef %46) #4, !dbg !486
  store ptr addrspace(271) null, ptr @gMenuArc0, align 4, !dbg !487
  br label %47, !dbg !488

47:                                               ; preds = %45, %42
  tail call void @FirstRun_WaitPartition(i32 noundef 2) #5, !dbg !489
  %48 = tail call i32 @Port_NetFixedStart() #4, !dbg !490
  %49 = icmp eq i32 %48, 0, !dbg !492
  br i1 %49, label %50, label %53, !dbg !493

50:                                               ; preds = %47
  %51 = tail call i32 @Port_Setting(ptr noundef nonnull @.str.2, i32 noundef 0) #4, !dbg !494
  %52 = icmp eq i32 %51, 0, !dbg !495
  br i1 %52, label %53, label %54, !dbg !496

53:                                               ; preds = %50, %47
  tail call void @Movie_PlayOpening() #4, !dbg !497
  br label %54, !dbg !499

54:                                               ; preds = %53, %50
  tail call void @PadWatch_SetEnabled(i32 noundef 1) #4, !dbg !500
  ret i32 1, !dbg !501
}

; Function Attrs: noimplicitfloat
declare !dbg !502 dso_local i32 @File_LoadPartitionNw(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !503 dso_local void @PadWatch_SetEnabled(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !504 dso_local ptr @File_LoadSync(i32 noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !507 dso_local i32 @BootCard_Run(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !508 dso_local ptr @Sprite_Unpack(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !512 dso_local i32 @Port_NetFixedStart() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !515 dso_local i32 @Port_Setting(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !520 dso_local void @Port_StartupCreditsFrame(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !521 dso_local void @Movie_PlayOpening() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef i32 @FirstRun_WaitPad() local_unnamed_addr #0 !dbg !522 {
  tail call void @Pad_Update() #4, !dbg !523
  %1 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 384), align 16, !dbg !524
  %2 = icmp eq i32 %1, 255, !dbg !526
  br i1 %2, label %3, label %7, !dbg !527

3:                                                ; preds = %0, %3
  tail call void @Gfx_BeginFrame() #4, !dbg !528
  tail call void @Pad_Update() #4, !dbg !531
  tail call void @File_WaitPartitionTimeout(i32 noundef 2) #4, !dbg !532
  tail call void @ColorFade_Draw() #4, !dbg !533
  tail call void @Gfx_EndFrame(i32 noundef 1) #4, !dbg !534
  tail call void @Dma_Flush() #4, !dbg !535
  tail call void @File_Stub264D90() #4, !dbg !536
  %4 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 384), align 16, !dbg !537
  %5 = icmp eq i32 %4, 255, !dbg !538
  br i1 %5, label %3, label %6, !dbg !539, !llvm.loop !540

6:                                                ; preds = %3
  tail call void @Dma_ResetBuffers() #4, !dbg !543
  br label %7, !dbg !544

7:                                                ; preds = %6, %0
  %8 = tail call i32 @sceGsSyncPath(i32 noundef 0, i16 noundef 0) #4, !dbg !545
  ret i32 1, !dbg !546
}

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { nounwind }
attributes #4 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #5 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!51, !52, !53, !54, !55, !56, !57}
!llvm.ident = !{!58}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "gLogo", scope: !2, file: !27, line: 5, type: !39, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C89, file: !3, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !24, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/src/src/menu/menu_i_c.c", directory: "/src")
!4 = !{!5, !18, !21}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !6, size: 32)
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "MTexRes", file: !7, line: 50, baseType: !8)
!7 = !DIFile(filename: "include/menu/menu_a.h", directory: "/src")
!8 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MTexRes", file: !7, line: 47, size: 160, elements: !9)
!9 = !{!10, !17}
!10 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !8, file: !7, line: 48, baseType: !11, size: 128)
!11 = !DICompositeType(tag: DW_TAG_array_type, baseType: !12, size: 128, elements: !15)
!12 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !13, line: 17, baseType: !14)
!13 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!14 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!15 = !{!16}
!16 = !DISubrange(count: 4)
!17 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !8, file: !7, line: 49, baseType: !18, size: 32, offset: 128)
!18 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !19, size: 32)
!19 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !13, line: 14, baseType: !20)
!20 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!21 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !22, size: 32)
!22 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !13, line: 18, baseType: !23)
!23 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!24 = !{!0, !25, !32, !37}
!25 = !DIGlobalVariableExpression(var: !26, expr: !DIExpression())
!26 = distinct !DIGlobalVariable(scope: null, file: !27, line: 201, type: !28, isLocal: true, isDefinition: true)
!27 = !DIFile(filename: "src/menu/menu_i_c.c", directory: "/src")
!28 = !DICompositeType(tag: DW_TAG_array_type, baseType: !29, size: 88, elements: !30)
!29 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!30 = !{!31}
!31 = !DISubrange(count: 11)
!32 = !DIGlobalVariableExpression(var: !33, expr: !DIExpression())
!33 = distinct !DIGlobalVariable(scope: null, file: !27, line: 206, type: !34, isLocal: true, isDefinition: true)
!34 = !DICompositeType(tag: DW_TAG_array_type, baseType: !29, size: 192, elements: !35)
!35 = !{!36}
!36 = !DISubrange(count: 24)
!37 = !DIGlobalVariableExpression(var: !38, expr: !DIExpression())
!38 = distinct !DIGlobalVariable(scope: null, file: !27, line: 231, type: !28, isLocal: true, isDefinition: true)
!39 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !40, size: 32)
!40 = !DIDerivedType(tag: DW_TAG_typedef, name: "Logo", file: !41, line: 265, baseType: !42)
!41 = !DIFile(filename: "include/menu/menu_i.h", directory: "/src")
!42 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Logo", file: !41, line: 258, size: 288, elements: !43)
!43 = !{!44, !46, !47, !48, !49, !50}
!44 = !DIDerivedType(tag: DW_TAG_member, name: "pic", scope: !42, file: !41, line: 259, baseType: !45, size: 32)
!45 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!46 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !42, file: !41, line: 260, baseType: !12, size: 32, offset: 32)
!47 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !42, file: !41, line: 261, baseType: !12, size: 32, offset: 64)
!48 = !DIDerivedType(tag: DW_TAG_member, name: "frames", scope: !42, file: !41, line: 262, baseType: !12, size: 32, offset: 96)
!49 = !DIDerivedType(tag: DW_TAG_member, name: "timer", scope: !42, file: !41, line: 263, baseType: !12, size: 32, offset: 128)
!50 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !42, file: !41, line: 264, baseType: !11, size: 128, offset: 160)
!51 = !{i32 7, !"Dwarf Version", i32 4}
!52 = !{i32 2, !"Debug Info Version", i32 3}
!53 = !{i32 1, !"wchar_size", i32 2}
!54 = !{i32 8, !"PIC Level", i32 2}
!55 = !{i32 7, !"uwtable", i32 2}
!56 = !{i32 1, !"MaxTLSAlign", i32 65536}
!57 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!58 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!59 = distinct !DISubprogram(name: "Logo_Init", scope: !27, file: !27, line: 15, type: !60, scopeLine: 15, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !63, keyInstructions: true)
!60 = !DISubroutineType(types: !61)
!61 = !{null, !62, !12, !12}
!62 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !22, size: 64)
!63 = !{!64, !65, !66, !67}
!64 = !DILocalVariable(name: "pack", arg: 1, scope: !59, file: !27, line: 15, type: !62)
!65 = !DILocalVariable(name: "section", arg: 2, scope: !59, file: !27, line: 15, type: !12)
!66 = !DILocalVariable(name: "frames", arg: 3, scope: !59, file: !27, line: 15, type: !12)
!67 = !DILocalVariable(name: "res", scope: !59, file: !27, line: 16, type: !5)
!68 = distinct !DIAssignID()
!69 = !DILocation(line: 0, scope: !59)
!70 = !DILocation(line: 16, column: 5, scope: !59)
!71 = distinct !DIAssignID()
!72 = !DILocation(line: 18, column: 13, scope: !59, atomGroup: 2, atomRank: 3)
!73 = !DILocation(line: 18, column: 13, scope: !59, atomGroup: 2, atomRank: 2)
!74 = !DILocation(line: 18, column: 11, scope: !59, atomGroup: 2, atomRank: 1)
!75 = !DILocation(line: 19, column: 5, scope: !59)
!76 = !DILocation(line: 20, column: 39, scope: !59)
!77 = !DILocation(line: 20, column: 72, scope: !59)
!78 = !DILocation(line: 20, column: 119, scope: !59)
!79 = !DILocation(line: 20, column: 68, scope: !59, atomGroup: 3, atomRank: 2)
!80 = !DILocation(line: 20, column: 9, scope: !59, atomGroup: 3, atomRank: 1)
!81 = distinct !DIAssignID()
!82 = !DILocation(line: 21, column: 31, scope: !59)
!83 = !DILocation(line: 21, column: 5, scope: !59)
!84 = !DILocation(line: 22, column: 18, scope: !59, atomGroup: 4, atomRank: 2)
!85 = !DILocation(line: 22, column: 5, scope: !59)
!86 = !DILocation(line: 22, column: 16, scope: !59, atomGroup: 4, atomRank: 1)
!87 = !DILocation(line: 23, column: 5, scope: !59)
!88 = !DILocation(line: 23, column: 12, scope: !59)
!89 = !DILocation(line: 23, column: 19, scope: !59, atomGroup: 5, atomRank: 1)
!90 = !DILocation(line: 24, column: 1, scope: !59)
!91 = !DILocation(line: 24, column: 1, scope: !59, atomGroup: 6, atomRank: 1)
!92 = !DISubprogram(name: "Heap_Alloc", scope: !7, file: !7, line: 90, type: !93, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!93 = !DISubroutineType(types: !94)
!94 = !{!95, !12, !22, !12, !12}
!95 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!96 = !DISubprogram(name: "memset", scope: !7, file: !7, line: 88, type: !97, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!97 = !DISubroutineType(types: !98)
!98 = !{!95, !95, !12, !22}
!99 = !DISubprogram(name: "Res_RelocateOffsets", scope: !7, file: !7, line: 94, type: !100, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!100 = !DISubroutineType(types: !101)
!101 = !{null, !95, !95, !95}
!102 = distinct !DISubprogram(name: "Logo_Term", scope: !27, file: !27, line: 27, type: !103, scopeLine: 27, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!103 = !DISubroutineType(types: !104)
!104 = !{null}
!105 = !DILocation(line: 28, column: 9, scope: !106)
!106 = distinct !DILexicalBlock(scope: !102, file: !27, line: 28, column: 9)
!107 = !DILocation(line: 28, column: 15, scope: !106, atomGroup: 1, atomRank: 2)
!108 = !DILocation(line: 28, column: 15, scope: !106, atomGroup: 1, atomRank: 1)
!109 = !DILocation(line: 29, column: 19, scope: !110)
!110 = distinct !DILexicalBlock(scope: !106, file: !27, line: 28, column: 21)
!111 = !DILocation(line: 29, column: 9, scope: !110)
!112 = !DILocation(line: 30, column: 15, scope: !110, atomGroup: 2, atomRank: 1)
!113 = !DILocation(line: 31, column: 5, scope: !110)
!114 = !DILocation(line: 32, column: 1, scope: !102, atomGroup: 3, atomRank: 1)
!115 = !DISubprogram(name: "Heap_Free", scope: !7, file: !7, line: 91, type: !116, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!116 = !DISubroutineType(types: !117)
!117 = !{null, !95}
!118 = distinct !DISubprogram(name: "Logo_Show", scope: !27, file: !27, line: 45, type: !119, scopeLine: 45, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !121, keyInstructions: true)
!119 = !DISubroutineType(types: !120)
!120 = !{null, !62, !12, !12, !12, !12, !12, !12, !12}
!121 = !{!122, !123, !124, !125, !126, !127, !128, !129}
!122 = !DILocalVariable(name: "pack", arg: 1, scope: !118, file: !27, line: 45, type: !62)
!123 = !DILocalVariable(name: "section", arg: 2, scope: !118, file: !27, line: 45, type: !12)
!124 = !DILocalVariable(name: "frames", arg: 3, scope: !118, file: !27, line: 45, type: !12)
!125 = !DILocalVariable(name: "fade", arg: 4, scope: !118, file: !27, line: 45, type: !12)
!126 = !DILocalVariable(name: "skip", arg: 5, scope: !118, file: !27, line: 45, type: !12)
!127 = !DILocalVariable(name: "inBlack", arg: 6, scope: !118, file: !27, line: 45, type: !12)
!128 = !DILocalVariable(name: "outBlack", arg: 7, scope: !118, file: !27, line: 45, type: !12)
!129 = !DILocalVariable(name: "fadeFirst", arg: 8, scope: !118, file: !27, line: 45, type: !12)
!130 = distinct !DIAssignID()
!131 = !DILocation(line: 0, scope: !118)
!132 = !DILocation(line: 48, column: 5, scope: !118)
!133 = !DILocation(line: 0, scope: !59, inlinedAt: !134)
!134 = distinct !DILocation(line: 50, column: 5, scope: !118)
!135 = !DILocation(line: 16, column: 5, scope: !59, inlinedAt: !134)
!136 = distinct !DIAssignID()
!137 = !DILocation(line: 18, column: 13, scope: !59, inlinedAt: !134, atomGroup: 2, atomRank: 3)
!138 = !DILocation(line: 18, column: 13, scope: !59, inlinedAt: !134, atomGroup: 2, atomRank: 2)
!139 = !DILocation(line: 18, column: 11, scope: !59, inlinedAt: !134, atomGroup: 2, atomRank: 1)
!140 = !DILocation(line: 19, column: 5, scope: !59, inlinedAt: !134)
!141 = !DILocation(line: 20, column: 39, scope: !59, inlinedAt: !134)
!142 = !DILocation(line: 20, column: 72, scope: !59, inlinedAt: !134)
!143 = !DILocation(line: 20, column: 119, scope: !59, inlinedAt: !134)
!144 = !DILocation(line: 20, column: 68, scope: !59, inlinedAt: !134, atomGroup: 3, atomRank: 2)
!145 = !DILocation(line: 20, column: 9, scope: !59, inlinedAt: !134, atomGroup: 3, atomRank: 1)
!146 = distinct !DIAssignID()
!147 = !DILocation(line: 21, column: 31, scope: !59, inlinedAt: !134)
!148 = !DILocation(line: 21, column: 5, scope: !59, inlinedAt: !134)
!149 = !DILocation(line: 22, column: 18, scope: !59, inlinedAt: !134, atomGroup: 4, atomRank: 2)
!150 = !DILocation(line: 22, column: 5, scope: !59, inlinedAt: !134)
!151 = !DILocation(line: 22, column: 16, scope: !59, inlinedAt: !134, atomGroup: 4, atomRank: 1)
!152 = !DILocation(line: 23, column: 5, scope: !59, inlinedAt: !134)
!153 = !DILocation(line: 23, column: 12, scope: !59, inlinedAt: !134)
!154 = !DILocation(line: 23, column: 19, scope: !59, inlinedAt: !134, atomGroup: 5, atomRank: 1)
!155 = !DILocation(line: 24, column: 1, scope: !59, inlinedAt: !134)
!156 = !DILocation(line: 51, column: 9, scope: !157, atomGroup: 1, atomRank: 2)
!157 = distinct !DILexicalBlock(scope: !118, file: !27, line: 51, column: 9)
!158 = !DILocation(line: 51, column: 9, scope: !157, atomGroup: 1, atomRank: 1)
!159 = !DILocation(line: 52, column: 13, scope: !160, atomGroup: 2, atomRank: 2)
!160 = distinct !DILexicalBlock(scope: !161, file: !27, line: 52, column: 13)
!161 = distinct !DILexicalBlock(scope: !157, file: !27, line: 51, column: 20)
!162 = !DILocation(line: 52, column: 13, scope: !160, atomGroup: 2, atomRank: 1)
!163 = !DILocation(line: 52, column: 24, scope: !164)
!164 = distinct !DILexicalBlock(scope: !160, file: !27, line: 52, column: 22)
!165 = !DILocation(line: 52, column: 59, scope: !164)
!166 = !DILocation(line: 52, column: 68, scope: !167)
!167 = distinct !DILexicalBlock(scope: !160, file: !27, line: 52, column: 66)
!168 = !DILocation(line: 63, column: 13, scope: !169, atomGroup: 4, atomRank: 1)
!169 = distinct !DILexicalBlock(scope: !170, file: !27, line: 54, column: 16)
!170 = distinct !DILexicalBlock(scope: !161, file: !27, line: 53, column: 12)
!171 = !DILocation(line: 55, column: 17, scope: !169)
!172 = !DILocation(line: 56, column: 17, scope: !169)
!173 = !DILocation(line: 57, column: 17, scope: !169)
!174 = !DILocation(line: 58, column: 17, scope: !169)
!175 = !DILocation(line: 59, column: 17, scope: !169)
!176 = !DILocation(line: 60, column: 17, scope: !169)
!177 = !DILocation(line: 61, column: 17, scope: !169)
!178 = !DILocation(line: 62, column: 17, scope: !169)
!179 = !DILocation(line: 63, column: 22, scope: !170)
!180 = !DILocation(line: 63, column: 13, scope: !169, atomGroup: 3, atomRank: 1)
!181 = distinct !{!181, !182, !183}
!182 = !DILocation(line: 53, column: 9, scope: !161)
!183 = !DILocation(line: 64, column: 40, scope: !161)
!184 = !DILocation(line: 64, column: 19, scope: !161)
!185 = !DILocation(line: 64, column: 18, scope: !161)
!186 = !DILocation(line: 64, column: 9, scope: !170, atomGroup: 6, atomRank: 1)
!187 = !DILocation(line: 66, column: 9, scope: !188, atomGroup: 7, atomRank: 2)
!188 = distinct !DILexicalBlock(scope: !118, file: !27, line: 66, column: 9)
!189 = !DILocation(line: 66, column: 9, scope: !188, atomGroup: 7, atomRank: 1)
!190 = !DILocation(line: 67, column: 9, scope: !191)
!191 = distinct !DILexicalBlock(scope: !188, file: !27, line: 66, column: 18)
!192 = !DILocation(line: 68, column: 5, scope: !191)
!193 = !DILocation(line: 69, column: 9, scope: !194)
!194 = distinct !DILexicalBlock(scope: !188, file: !27, line: 68, column: 12)
!195 = !DILocation(line: 71, column: 5, scope: !118)
!196 = !DILocation(line: 72, column: 9, scope: !197)
!197 = distinct !DILexicalBlock(scope: !118, file: !27, line: 71, column: 15)
!198 = !DILocation(line: 73, column: 9, scope: !197)
!199 = !DILocation(line: 74, column: 9, scope: !197)
!200 = !DILocation(line: 75, column: 28, scope: !197)
!201 = !DILocation(line: 75, column: 35, scope: !197)
!202 = !DILocation(line: 75, column: 9, scope: !197)
!203 = !DILocation(line: 76, column: 9, scope: !197)
!204 = !DILocation(line: 77, column: 9, scope: !197)
!205 = !DILocation(line: 78, column: 9, scope: !197)
!206 = !DILocation(line: 79, column: 9, scope: !197)
!207 = !DILocation(line: 80, column: 9, scope: !197)
!208 = !DILocation(line: 81, column: 13, scope: !209)
!209 = distinct !DILexicalBlock(scope: !197, file: !27, line: 81, column: 13)
!210 = !DILocation(line: 81, column: 13, scope: !209, atomGroup: 8, atomRank: 2)
!211 = !DILocation(line: 81, column: 13, scope: !209, atomGroup: 8, atomRank: 1)
!212 = !DILocation(line: 82, column: 13, scope: !213)
!213 = distinct !DILexicalBlock(scope: !209, file: !27, line: 81, column: 35)
!214 = !DILocation(line: 82, column: 20, scope: !213)
!215 = !DILocation(line: 82, column: 26, scope: !213)
!216 = !DILocation(line: 82, column: 26, scope: !213, atomGroup: 9, atomRank: 2)
!217 = !DILocation(line: 82, column: 26, scope: !213, atomGroup: 9, atomRank: 1)
!218 = !DILocation(line: 83, column: 9, scope: !213)
!219 = !DILocation(line: 84, column: 13, scope: !220)
!220 = distinct !DILexicalBlock(scope: !197, file: !27, line: 84, column: 13)
!221 = !DILocation(line: 84, column: 13, scope: !220, atomGroup: 10, atomRank: 2)
!222 = !DILocation(line: 84, column: 13, scope: !220, atomGroup: 10, atomRank: 1)
!223 = !DILocation(line: 87, column: 13, scope: !224)
!224 = distinct !DILexicalBlock(scope: !197, file: !27, line: 87, column: 13)
!225 = !DILocation(line: 87, column: 13, scope: !224, atomGroup: 12, atomRank: 2)
!226 = !DILocation(line: 87, column: 13, scope: !224, atomGroup: 12, atomRank: 1)
!227 = !DILocation(line: 90, column: 13, scope: !228)
!228 = distinct !DILexicalBlock(scope: !197, file: !27, line: 90, column: 13)
!229 = !DILocation(line: 90, column: 20, scope: !228)
!230 = !DILocation(line: 90, column: 26, scope: !228)
!231 = !DILocation(line: 90, column: 26, scope: !228, atomGroup: 14, atomRank: 2)
!232 = !DILocation(line: 90, column: 26, scope: !228, atomGroup: 14, atomRank: 1)
!233 = !DILocation(line: 91, column: 20, scope: !234)
!234 = distinct !DILexicalBlock(scope: !228, file: !27, line: 90, column: 31)
!235 = !DILocation(line: 91, column: 25, scope: !234)
!236 = !DILocation(line: 91, column: 25, scope: !234, atomGroup: 15, atomRank: 2)
!237 = !DILocation(line: 91, column: 25, scope: !234, atomGroup: 15, atomRank: 1)
!238 = !DILocation(line: 92, column: 17, scope: !239)
!239 = distinct !DILexicalBlock(scope: !234, file: !27, line: 92, column: 17)
!240 = !DILocation(line: 92, column: 24, scope: !239)
!241 = !DILocation(line: 92, column: 40, scope: !239)
!242 = !DILocation(line: 92, column: 47, scope: !239)
!243 = !DILocation(line: 92, column: 30, scope: !239, atomGroup: 16, atomRank: 2)
!244 = !DILocation(line: 92, column: 30, scope: !239, atomGroup: 16, atomRank: 1)
!245 = !DILocation(line: 93, column: 21, scope: !246, atomGroup: 17, atomRank: 1)
!246 = distinct !DILexicalBlock(scope: !247, file: !27, line: 93, column: 21)
!247 = distinct !DILexicalBlock(scope: !239, file: !27, line: 92, column: 52)
!248 = !DILocation(line: 93, column: 33, scope: !249)
!249 = distinct !DILexicalBlock(scope: !246, file: !27, line: 93, column: 31)
!250 = !DILocation(line: 93, column: 68, scope: !249)
!251 = !DILocation(line: 93, column: 77, scope: !252)
!252 = distinct !DILexicalBlock(scope: !246, file: !27, line: 93, column: 75)
!253 = !DILocation(line: 96, column: 9, scope: !197, atomGroup: 18, atomRank: 1)
!254 = !DILocation(line: 98, column: 25, scope: !255)
!255 = distinct !DILexicalBlock(scope: !256, file: !27, line: 98, column: 17)
!256 = distinct !DILexicalBlock(scope: !197, file: !27, line: 96, column: 23)
!257 = !DILocation(line: 98, column: 37, scope: !255)
!258 = !DILocation(line: 98, column: 37, scope: !255, atomGroup: 19, atomRank: 2)
!259 = !DILocation(line: 98, column: 37, scope: !255, atomGroup: 19, atomRank: 1)
!260 = !DILocation(line: 99, column: 21, scope: !261, atomGroup: 20, atomRank: 1)
!261 = distinct !DILexicalBlock(scope: !262, file: !27, line: 99, column: 21)
!262 = distinct !DILexicalBlock(scope: !255, file: !27, line: 98, column: 66)
!263 = !DILocation(line: 99, column: 33, scope: !264)
!264 = distinct !DILexicalBlock(scope: !261, file: !27, line: 99, column: 31)
!265 = !DILocation(line: 99, column: 72, scope: !264)
!266 = !DILocation(line: 99, column: 81, scope: !267)
!267 = distinct !DILexicalBlock(scope: !261, file: !27, line: 99, column: 79)
!268 = !DILocation(line: 103, column: 17, scope: !269)
!269 = distinct !DILexicalBlock(scope: !256, file: !27, line: 103, column: 17)
!270 = !DILocation(line: 103, column: 24, scope: !269)
!271 = !DILocation(line: 103, column: 30, scope: !269, atomGroup: 22, atomRank: 2)
!272 = !DILocation(line: 103, column: 30, scope: !269, atomGroup: 22, atomRank: 1)
!273 = !DILocation(line: 104, column: 29, scope: !274)
!274 = distinct !DILexicalBlock(scope: !275, file: !27, line: 104, column: 21)
!275 = distinct !DILexicalBlock(scope: !269, file: !27, line: 103, column: 37)
!276 = !DILocation(line: 104, column: 41, scope: !274)
!277 = !DILocation(line: 104, column: 41, scope: !274, atomGroup: 23, atomRank: 2)
!278 = !DILocation(line: 104, column: 41, scope: !274, atomGroup: 23, atomRank: 1)
!279 = !DILocation(line: 105, column: 25, scope: !280, atomGroup: 24, atomRank: 1)
!280 = distinct !DILexicalBlock(scope: !281, file: !27, line: 105, column: 25)
!281 = distinct !DILexicalBlock(scope: !274, file: !27, line: 104, column: 70)
!282 = !DILocation(line: 105, column: 37, scope: !283)
!283 = distinct !DILexicalBlock(scope: !280, file: !27, line: 105, column: 35)
!284 = !DILocation(line: 105, column: 72, scope: !283)
!285 = !DILocation(line: 105, column: 81, scope: !286)
!286 = distinct !DILexicalBlock(scope: !280, file: !27, line: 105, column: 79)
!287 = !DILocation(line: 111, column: 5, scope: !118)
!288 = !DILocation(line: 28, column: 9, scope: !106, inlinedAt: !289)
!289 = distinct !DILocation(line: 112, column: 5, scope: !118)
!290 = !DILocation(line: 28, column: 15, scope: !106, inlinedAt: !289, atomGroup: 1, atomRank: 2)
!291 = !DILocation(line: 28, column: 15, scope: !106, inlinedAt: !289, atomGroup: 1, atomRank: 1)
!292 = !DILocation(line: 29, column: 19, scope: !110, inlinedAt: !289)
!293 = !DILocation(line: 29, column: 9, scope: !110, inlinedAt: !289)
!294 = !DILocation(line: 30, column: 15, scope: !110, inlinedAt: !289, atomGroup: 2, atomRank: 1)
!295 = !DILocation(line: 31, column: 5, scope: !110, inlinedAt: !289)
!296 = !DILocation(line: 113, column: 5, scope: !118)
!297 = !DILocation(line: 114, column: 1, scope: !118, atomGroup: 26, atomRank: 1)
!298 = !DISubprogram(name: "Port_ModStartupLog", scope: !27, file: !27, line: 47, type: !299, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!299 = !DISubroutineType(types: !300)
!300 = !{null, !14}
!301 = !DISubprogram(name: "ColorFade_StartOut", scope: !7, file: !7, line: 140, type: !302, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!302 = !DISubroutineType(types: !303)
!303 = !{null, !12, !12, !12, !12}
!304 = !DISubprogram(name: "Gfx_BeginFrame", scope: !7, file: !7, line: 133, type: !103, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!305 = !DISubprogram(name: "Pad_Update", scope: !306, file: !306, line: 145, type: !103, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!306 = !DIFile(filename: "include/sys/pad.h", directory: "/src")
!307 = !DISubprogram(name: "ColorFade_Update", scope: !7, file: !7, line: 141, type: !103, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!308 = !DISubprogram(name: "File_WaitPartitionTimeout", scope: !41, file: !41, line: 33, type: !309, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!309 = !DISubroutineType(types: !310)
!310 = !{null, !12}
!311 = !DISubprogram(name: "ColorFade_Draw", scope: !7, file: !7, line: 142, type: !103, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!312 = !DISubprogram(name: "Gfx_EndFrame", scope: !7, file: !7, line: 134, type: !309, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!313 = !DISubprogram(name: "Dma_Flush", scope: !7, file: !7, line: 135, type: !103, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!314 = !DISubprogram(name: "File_Stub264D90", scope: !7, file: !7, line: 137, type: !103, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!315 = !DISubprogram(name: "ColorFade_IsFadingOut", scope: !7, file: !7, line: 145, type: !316, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!316 = !DISubroutineType(types: !317)
!317 = !{!12}
!318 = !DISubprogram(name: "ColorFade_IsOutDone", scope: !7, file: !7, line: 144, type: !316, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!319 = !DISubprogram(name: "ColorFade_StartIn", scope: !7, file: !7, line: 139, type: !302, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!320 = !DISubprogram(name: "Sprite_DrawPicture", scope: !7, file: !7, line: 93, type: !321, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!321 = !DISubroutineType(types: !322)
!322 = !{null, !95, !12, !12, !12}
!323 = !DISubprogram(name: "ColorFade_IsInDone", scope: !7, file: !7, line: 143, type: !316, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!324 = !DISubprogram(name: "sceGsSyncPath", scope: !7, file: !7, line: 138, type: !325, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!325 = !DISubroutineType(types: !326)
!326 = !{!12, !12, !327}
!327 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !13, line: 16, baseType: !328)
!328 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!329 = !DISubprogram(name: "Dma_ResetBuffers", scope: !7, file: !7, line: 136, type: !103, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!330 = distinct !DISubprogram(name: "Logo_ShowAll", scope: !27, file: !27, line: 117, type: !331, scopeLine: 117, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !333, keyInstructions: true)
!331 = !DISubroutineType(types: !332)
!332 = !{null, !62}
!333 = !{!334}
!334 = !DILocalVariable(name: "pack", arg: 1, scope: !330, file: !27, line: 117, type: !62)
!335 = !DILocation(line: 0, scope: !330)
!336 = !DILocation(line: 121, column: 9, scope: !337)
!337 = distinct !DILexicalBlock(scope: !330, file: !27, line: 121, column: 9)
!338 = !DILocation(line: 121, column: 17, scope: !337, atomGroup: 1, atomRank: 2)
!339 = !DILocation(line: 121, column: 17, scope: !337, atomGroup: 1, atomRank: 1)
!340 = !DILocation(line: 122, column: 9, scope: !341)
!341 = distinct !DILexicalBlock(scope: !337, file: !27, line: 121, column: 24)
!342 = !DILocation(line: 123, column: 9, scope: !341)
!343 = !DILocation(line: 124, column: 5, scope: !341)
!344 = !DILocation(line: 126, column: 5, scope: !330)
!345 = !DILocation(line: 127, column: 5, scope: !330)
!346 = !DILocation(line: 128, column: 5, scope: !330)
!347 = !DILocation(line: 129, column: 5, scope: !330)
!348 = !DILocation(line: 130, column: 5, scope: !330)
!349 = !DILocation(line: 131, column: 5, scope: !330)
!350 = !DILocation(line: 132, column: 1, scope: !330, atomGroup: 2, atomRank: 1)
!351 = distinct !DISubprogram(name: "FirstRun_WaitPartition", scope: !27, file: !27, line: 135, type: !309, scopeLine: 135, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !352, keyInstructions: true)
!352 = !{!353, !354}
!353 = !DILocalVariable(name: "pt", arg: 1, scope: !351, file: !27, line: 135, type: !12)
!354 = !DILocalVariable(name: "flags", scope: !351, file: !27, line: 136, type: !12)
!355 = !DILocation(line: 0, scope: !351)
!356 = !DILocation(line: 138, column: 9, scope: !357)
!357 = distinct !DILexicalBlock(scope: !351, file: !27, line: 138, column: 9)
!358 = !DILocation(line: 138, column: 9, scope: !357, atomGroup: 2, atomRank: 2)
!359 = !DILocation(line: 138, column: 9, scope: !357, atomGroup: 2, atomRank: 1)
!360 = !DILocation(line: 141, column: 5, scope: !351)
!361 = !DILocation(line: 142, column: 5, scope: !351)
!362 = !DILocation(line: 143, column: 5, scope: !351)
!363 = !DILocation(line: 144, column: 5, scope: !351)
!364 = !DILocation(line: 145, column: 9, scope: !365)
!365 = distinct !DILexicalBlock(scope: !351, file: !27, line: 144, column: 15)
!366 = !DILocation(line: 146, column: 9, scope: !365)
!367 = !DILocation(line: 147, column: 9, scope: !365)
!368 = !DILocation(line: 148, column: 9, scope: !365)
!369 = !DILocation(line: 149, column: 9, scope: !365)
!370 = !DILocation(line: 150, column: 13, scope: !371)
!371 = distinct !DILexicalBlock(scope: !365, file: !27, line: 150, column: 13)
!372 = !DILocation(line: 150, column: 13, scope: !371, atomGroup: 4, atomRank: 2)
!373 = !DILocation(line: 150, column: 13, scope: !371, atomGroup: 4, atomRank: 1)
!374 = !DILocation(line: 153, column: 21, scope: !375)
!375 = distinct !DILexicalBlock(scope: !376, file: !27, line: 152, column: 35)
!376 = distinct !DILexicalBlock(scope: !377, file: !27, line: 152, column: 21)
!377 = distinct !DILexicalBlock(scope: !378, file: !27, line: 151, column: 28)
!378 = distinct !DILexicalBlock(scope: !379, file: !27, line: 151, column: 17)
!379 = distinct !DILexicalBlock(scope: !371, file: !27, line: 150, column: 41)
!380 = !DILocation(line: 155, column: 17, scope: !375)
!381 = !DILocation(line: 158, column: 9, scope: !365)
!382 = !DILocation(line: 159, column: 9, scope: !365)
!383 = !DILocation(line: 160, column: 9, scope: !365)
!384 = !DILocation(line: 161, column: 9, scope: !365)
!385 = !DILocation(line: 162, column: 9, scope: !365)
!386 = !DILocation(line: 163, column: 13, scope: !387)
!387 = distinct !DILexicalBlock(scope: !365, file: !27, line: 163, column: 13)
!388 = !DILocation(line: 166, column: 13, scope: !389)
!389 = distinct !DILexicalBlock(scope: !365, file: !27, line: 166, column: 13)
!390 = !DILocation(line: 166, column: 13, scope: !389, atomGroup: 10, atomRank: 2)
!391 = !DILocation(line: 166, column: 13, scope: !389, atomGroup: 10, atomRank: 1)
!392 = !DILocation(line: 163, column: 13, scope: !387, atomGroup: 8, atomRank: 2)
!393 = !DILocation(line: 163, column: 13, scope: !387, atomGroup: 8, atomRank: 1)
!394 = !DILocation(line: 169, column: 9, scope: !365)
!395 = distinct !{!395, !363, !396}
!396 = !DILocation(line: 170, column: 5, scope: !351)
!397 = !DILocation(line: 171, column: 5, scope: !351)
!398 = !DILocation(line: 172, column: 1, scope: !351)
!399 = !DILocation(line: 172, column: 1, scope: !351, atomGroup: 12, atomRank: 1)
!400 = !DISubprogram(name: "File_IsPartitionLoaded", scope: !41, file: !41, line: 32, type: !401, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!401 = !DISubroutineType(types: !402)
!402 = !{!12, !12}
!403 = !DISubprogram(name: "Load_InitScreen", scope: !41, file: !41, line: 34, type: !103, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!404 = !DISubprogram(name: "Snd_Update", scope: !7, file: !7, line: 131, type: !103, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!405 = !DISubprogram(name: "Load_UpdateScreen", scope: !41, file: !41, line: 35, type: !103, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!406 = !DISubprogram(name: "Load_DrawScreen", scope: !41, file: !41, line: 36, type: !103, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!407 = !DISubprogram(name: "Load_ReadInput", scope: !41, file: !41, line: 37, type: !103, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!408 = distinct !DISubprogram(name: "FirstRun_Main", scope: !27, file: !27, line: 190, type: !316, scopeLine: 190, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !409, keyInstructions: true)
!409 = !{!410, !411}
!410 = !DILocalVariable(name: "res", scope: !408, file: !27, line: 191, type: !21)
!411 = !DILocalVariable(name: "frame", scope: !412, file: !27, line: 208, type: !12)
!412 = distinct !DILexicalBlock(scope: !413, file: !27, line: 206, column: 78)
!413 = distinct !DILexicalBlock(scope: !408, file: !27, line: 206, column: 9)
!414 = !DILocation(line: 193, column: 5, scope: !408)
!415 = !DILocation(line: 194, column: 5, scope: !408)
!416 = !DILocation(line: 195, column: 5, scope: !408)
!417 = !DILocation(line: 196, column: 9, scope: !418)
!418 = distinct !DILexicalBlock(scope: !408, file: !27, line: 196, column: 9)
!419 = !DILocation(line: 196, column: 19, scope: !418, atomGroup: 1, atomRank: 2)
!420 = !DILocation(line: 196, column: 19, scope: !418, atomGroup: 1, atomRank: 1)
!421 = !DILocation(line: 197, column: 35, scope: !422)
!422 = distinct !DILexicalBlock(scope: !418, file: !27, line: 196, column: 25)
!423 = !DILocation(line: 197, column: 46, scope: !422)
!424 = !DILocation(line: 197, column: 55, scope: !422)
!425 = !DILocation(line: 197, column: 21, scope: !422, atomGroup: 2, atomRank: 3)
!426 = !DILocation(line: 197, column: 21, scope: !422, atomGroup: 2, atomRank: 2)
!427 = !DILocation(line: 197, column: 19, scope: !422, atomGroup: 2, atomRank: 1)
!428 = !DILocation(line: 198, column: 5, scope: !422)
!429 = !DILocation(line: 199, column: 5, scope: !408)
!430 = !DILocation(line: 200, column: 49, scope: !408)
!431 = !DILocation(line: 200, column: 64, scope: !408)
!432 = !DILocation(line: 200, column: 110, scope: !408)
!433 = !DILocation(line: 200, column: 60, scope: !408)
!434 = !DILocation(line: 200, column: 25, scope: !408)
!435 = !DILocation(line: 200, column: 11, scope: !408, atomGroup: 3, atomRank: 3)
!436 = !DILocation(line: 200, column: 11, scope: !408, atomGroup: 3, atomRank: 2)
!437 = !DILocation(line: 0, scope: !408)
!438 = !DILocation(line: 201, column: 10, scope: !439)
!439 = distinct !DILexicalBlock(scope: !408, file: !27, line: 201, column: 9)
!440 = !DILocation(line: 201, column: 10, scope: !439, atomGroup: 4, atomRank: 2)
!441 = !DILocation(line: 201, column: 31, scope: !439, atomGroup: 4, atomRank: 1)
!442 = !DILocation(line: 201, column: 35, scope: !439)
!443 = !DILocation(line: 201, column: 35, scope: !439, atomGroup: 5, atomRank: 2)
!444 = !DILocation(line: 201, column: 9, scope: !439, atomGroup: 5, atomRank: 1)
!445 = !DILocation(line: 202, column: 9, scope: !446)
!446 = distinct !DILexicalBlock(scope: !439, file: !27, line: 201, column: 67)
!447 = !DILocation(line: 203, column: 5, scope: !446)
!448 = !DILocation(line: 206, column: 10, scope: !413)
!449 = !DILocation(line: 206, column: 10, scope: !413, atomGroup: 6, atomRank: 2)
!450 = !DILocation(line: 206, column: 31, scope: !413, atomGroup: 6, atomRank: 1)
!451 = !DILocation(line: 206, column: 34, scope: !413)
!452 = !DILocation(line: 206, column: 34, scope: !413, atomGroup: 7, atomRank: 2)
!453 = !DILocation(line: 206, column: 31, scope: !413, atomGroup: 7, atomRank: 1)
!454 = !DILocation(line: 0, scope: !412)
!455 = !DILocation(line: 210, column: 13, scope: !456)
!456 = distinct !DILexicalBlock(scope: !457, file: !27, line: 209, column: 48)
!457 = distinct !DILexicalBlock(scope: !412, file: !27, line: 209, column: 9)
!458 = !DILocation(line: 211, column: 13, scope: !456)
!459 = !DILocation(line: 212, column: 13, scope: !456)
!460 = !DILocation(line: 213, column: 13, scope: !456)
!461 = !DILocation(line: 214, column: 13, scope: !456)
!462 = !DILocation(line: 215, column: 13, scope: !456)
!463 = !DILocation(line: 216, column: 13, scope: !456)
!464 = !DILocation(line: 217, column: 13, scope: !456)
!465 = !DILocation(line: 209, column: 44, scope: !457, atomGroup: 11, atomRank: 2)
!466 = !DILocation(line: 209, column: 31, scope: !457, atomGroup: 9, atomRank: 1)
!467 = !DILocation(line: 209, column: 9, scope: !412, atomGroup: 10, atomRank: 1)
!468 = distinct !{!468, !469, !470}
!469 = !DILocation(line: 209, column: 9, scope: !412)
!470 = !DILocation(line: 218, column: 9, scope: !412)
!471 = !DILocation(line: 219, column: 9, scope: !412)
!472 = !DILocation(line: 220, column: 9, scope: !412)
!473 = !DILocation(line: 221, column: 5, scope: !412)
!474 = !DILocation(line: 223, column: 13, scope: !475, atomGroup: 13, atomRank: 2)
!475 = distinct !DILexicalBlock(scope: !408, file: !27, line: 223, column: 9)
!476 = !DILocation(line: 223, column: 13, scope: !475, atomGroup: 13, atomRank: 1)
!477 = !DILocation(line: 224, column: 9, scope: !478)
!478 = distinct !DILexicalBlock(scope: !475, file: !27, line: 223, column: 19)
!479 = !DILocation(line: 225, column: 5, scope: !478)
!480 = !DILocation(line: 226, column: 9, scope: !481)
!481 = distinct !DILexicalBlock(scope: !408, file: !27, line: 226, column: 9)
!482 = !DILocation(line: 226, column: 19, scope: !481, atomGroup: 14, atomRank: 2)
!483 = !DILocation(line: 226, column: 19, scope: !481, atomGroup: 14, atomRank: 1)
!484 = !DILocation(line: 227, column: 19, scope: !485)
!485 = distinct !DILexicalBlock(scope: !481, file: !27, line: 226, column: 25)
!486 = !DILocation(line: 227, column: 9, scope: !485)
!487 = !DILocation(line: 228, column: 19, scope: !485, atomGroup: 15, atomRank: 1)
!488 = !DILocation(line: 229, column: 5, scope: !485)
!489 = !DILocation(line: 230, column: 5, scope: !408)
!490 = !DILocation(line: 231, column: 10, scope: !491)
!491 = distinct !DILexicalBlock(scope: !408, file: !27, line: 231, column: 9)
!492 = !DILocation(line: 231, column: 10, scope: !491, atomGroup: 16, atomRank: 2)
!493 = !DILocation(line: 231, column: 31, scope: !491, atomGroup: 16, atomRank: 1)
!494 = !DILocation(line: 231, column: 35, scope: !491)
!495 = !DILocation(line: 231, column: 35, scope: !491, atomGroup: 17, atomRank: 2)
!496 = !DILocation(line: 231, column: 9, scope: !491, atomGroup: 17, atomRank: 1)
!497 = !DILocation(line: 232, column: 9, scope: !498)
!498 = distinct !DILexicalBlock(scope: !491, file: !27, line: 231, column: 67)
!499 = !DILocation(line: 233, column: 5, scope: !498)
!500 = !DILocation(line: 234, column: 5, scope: !408)
!501 = !DILocation(line: 235, column: 5, scope: !408, atomGroup: 19, atomRank: 1)
!502 = !DISubprogram(name: "File_LoadPartitionNw", scope: !41, file: !41, line: 31, type: !401, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!503 = !DISubprogram(name: "PadWatch_SetEnabled", scope: !7, file: !7, line: 157, type: !309, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!504 = !DISubprogram(name: "File_LoadSync", scope: !7, file: !7, line: 89, type: !505, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!505 = !DISubroutineType(types: !506)
!506 = !{!95, !12, !95, !12}
!507 = !DISubprogram(name: "BootCard_Run", scope: !41, file: !41, line: 254, type: !401, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!508 = !DISubprogram(name: "Sprite_Unpack", scope: !7, file: !7, line: 92, type: !509, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!509 = !DISubroutineType(types: !510)
!510 = !{!95, !95, !95, !511}
!511 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !12, size: 64)
!512 = !DISubprogram(name: "Port_NetFixedStart", scope: !27, file: !27, line: 183, type: !513, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!513 = !DISubroutineType(types: !514)
!514 = !{!14}
!515 = !DISubprogram(name: "Port_Setting", scope: !27, file: !27, line: 182, type: !516, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!516 = !DISubroutineType(types: !517)
!517 = !{!14, !518, !14}
!518 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !519, size: 64)
!519 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !29)
!520 = !DISubprogram(name: "Port_StartupCreditsFrame", scope: !27, file: !27, line: 207, type: !299, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!521 = !DISubprogram(name: "Movie_PlayOpening", scope: !7, file: !7, line: 162, type: !103, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!522 = distinct !DISubprogram(name: "FirstRun_WaitPad", scope: !27, file: !27, line: 239, type: !316, scopeLine: 239, flags: DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!523 = !DILocation(line: 240, column: 5, scope: !522)
!524 = !DILocation(line: 241, column: 17, scope: !525)
!525 = distinct !DILexicalBlock(scope: !522, file: !27, line: 241, column: 9)
!526 = !DILocation(line: 241, column: 24, scope: !525, atomGroup: 1, atomRank: 2)
!527 = !DILocation(line: 241, column: 24, scope: !525, atomGroup: 1, atomRank: 1)
!528 = !DILocation(line: 243, column: 13, scope: !529)
!529 = distinct !DILexicalBlock(scope: !530, file: !27, line: 242, column: 12)
!530 = distinct !DILexicalBlock(scope: !525, file: !27, line: 241, column: 33)
!531 = !DILocation(line: 244, column: 13, scope: !529)
!532 = !DILocation(line: 245, column: 13, scope: !529)
!533 = !DILocation(line: 246, column: 13, scope: !529)
!534 = !DILocation(line: 247, column: 13, scope: !529)
!535 = !DILocation(line: 248, column: 13, scope: !529)
!536 = !DILocation(line: 249, column: 13, scope: !529)
!537 = !DILocation(line: 250, column: 26, scope: !530)
!538 = !DILocation(line: 250, column: 33, scope: !530, atomGroup: 2, atomRank: 1)
!539 = !DILocation(line: 250, column: 9, scope: !529, atomGroup: 3, atomRank: 1)
!540 = distinct !{!540, !541, !542}
!541 = !DILocation(line: 242, column: 9, scope: !530)
!542 = !DILocation(line: 250, column: 40, scope: !530)
!543 = !DILocation(line: 251, column: 9, scope: !530)
!544 = !DILocation(line: 252, column: 5, scope: !530)
!545 = !DILocation(line: 253, column: 5, scope: !522)
!546 = !DILocation(line: 254, column: 5, scope: !522, atomGroup: 4, atomRank: 1)
