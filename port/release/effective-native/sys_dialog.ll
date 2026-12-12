; ModuleID = '/tmp/bt3/src/sys/dialog.c'
source_filename = "/tmp/bt3/src/sys/dialog.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.Pad = type { [256 x i8], i32, i32, i32, [4 x i8], i32, [18 x i8], i32, i16, [2 x i8], [2 x float], [2 x float], i32, i32, i32, i32, i32, i32, i32, i32, float, i32, [24 x i8], i32, i32, i32, i32, i32, i32, i32, i32, i32, [2 x float], [2 x float], [12 x i8] }
%struct.DialogFlashRef = type { i32, i32 }
%struct.DialogFlash = type { [2 x i32], i32, [8 x i32] }
%struct.DialogRect = type { i32, i32, i32, i32 }

@gDialog = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [16 x i8] c"mc_dummy_text_1\00", align 1, !dbg !26
@.str.1 = private unnamed_addr constant [16 x i8] c"mc_dummy_text_4\00", align 1, !dbg !30
@.str.2 = private unnamed_addr constant [16 x i8] c"mc_dummy_text_2\00", align 1, !dbg !32
@.str.3 = private unnamed_addr constant [16 x i8] c"mc_dummy_text_3\00", align 1, !dbg !34
@.str.4 = private unnamed_addr constant [17 x i8] c"mc_menu_plate_%d\00", align 1, !dbg !36
@.str.5 = private unnamed_addr constant [12 x i8] c"fl_on_start\00", align 1, !dbg !41
@.str.6 = private unnamed_addr constant [17 x i8] c"mc_menu_text_off\00", align 1, !dbg !46
@.str.7 = private unnamed_addr constant [16 x i8] c"mc_menu_text_on\00", align 1, !dbg !48
@.str.8 = private unnamed_addr constant [15 x i8] c"fl_window_s_in\00", align 1, !dbg !50
@.str.9 = private unnamed_addr constant [15 x i8] c"fl_window_l_in\00", align 1, !dbg !55
@.str.10 = private unnamed_addr constant [16 x i8] c"fl_window_s_out\00", align 1, !dbg !57
@.str.11 = private unnamed_addr constant [16 x i8] c"fl_window_l_out\00", align 1, !dbg !59
@.str.12 = private unnamed_addr constant [17 x i8] c"fl_window_s_open\00", align 1, !dbg !61
@.str.13 = private unnamed_addr constant [17 x i8] c"fl_window_l_open\00", align 1, !dbg !63
@gProgress = external local_unnamed_addr global i32, align 4
@gPad = external local_unnamed_addr global [2 x %struct.Pad], align 16
@.str.14 = private unnamed_addr constant [13 x i8] c"fl_off_start\00", align 1, !dbg !65
@.str.15 = private unnamed_addr constant [6 x i8] c"fl_ok\00", align 1, !dbg !70
@switch.table.Dialog_DrawBody = private unnamed_addr constant [5 x i32] [i32 40, i32 32, i32 20, i32 10, i32 4], align 4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Dialog_DrawText() local_unnamed_addr #0 !dbg !136 {
  %1 = alloca %struct.DialogFlashRef, align 4, !DIAssignID !155
    #dbg_assign(i1 poison, !140, !DIExpression(), !155, ptr %1, !DIExpression(), !156)
  %2 = alloca i32, align 4, !DIAssignID !157
    #dbg_assign(i1 poison, !146, !DIExpression(), !157, ptr %2, !DIExpression(), !156)
  %3 = alloca i32, align 4, !DIAssignID !158
    #dbg_assign(i1 poison, !147, !DIExpression(), !158, ptr %3, !DIExpression(), !156)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #5, !dbg !159
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #5, !dbg !160
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #5, !dbg !161
  %4 = load ptr addrspace(271), ptr @gDialog, align 4, !dbg !162
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4, !dbg !164
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !164
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !165
  br i1 %7, label %63, label %8, !dbg !166

8:                                                ; preds = %0
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 108, !dbg !167
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !167
  %11 = icmp slt i32 %10, 0, !dbg !169
  br i1 %11, label %63, label %12, !dbg !170

12:                                               ; preds = %8
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 8, !dbg !171
    #dbg_value(ptr addrspace(271) %13, !148, !DIExpression(), !156)
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 116, !dbg !172
  %15 = load i32, ptr addrspace(271) %14, align 4, !dbg !173
  switch i32 %15, label %20 [
    i32 0, label %17
    i32 1, label %16
  ], !dbg !174

16:                                               ; preds = %12
  br label %17, !dbg !175

17:                                               ; preds = %12, %16
  %18 = phi ptr [ @.str.1, %16 ], [ @.str, %12 ]
  %19 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !177
  call void @Flash_FindLabel(ptr noundef %19, ptr noundef null, ptr noundef nonnull %18, ptr noundef nonnull %1) #6, !dbg !177
  br label %20, !dbg !178

20:                                               ; preds = %17, %12
  %21 = load i32, ptr %1, align 4, !dbg !178
  %22 = icmp slt i32 %21, 0, !dbg !180
  br i1 %22, label %63, label %23, !dbg !181

23:                                               ; preds = %20
  %24 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !182
  call void @Flash_ClipGetPos(ptr noundef %24, ptr noundef nonnull %1, ptr noundef nonnull %2, ptr noundef nonnull %3) #6, !dbg !183
  %25 = call float @Flash_ClipGetAlpha(ptr noundef %24, ptr noundef nonnull %1) #6, !dbg !184
    #dbg_value(float %25, !151, !DIExpression(), !156)
  %26 = load ptr addrspace(271), ptr @gDialog, align 4, !dbg !185
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 4, !dbg !186
  %28 = load ptr addrspace(271), ptr addrspace(271) %27, align 4, !dbg !186
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 108, !dbg !187
  %30 = load i32, ptr addrspace(271) %29, align 4, !dbg !187
  %31 = getelementptr i32, ptr addrspace(271) %28, i32 %30, !dbg !188
  %32 = getelementptr i8, ptr addrspace(271) %31, i32 4, !dbg !188
  %33 = load i32, ptr addrspace(271) %32, align 4, !dbg !188
  %34 = and i32 %33, -4, !dbg !189
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 %34, !dbg !190
    #dbg_value(ptr addrspace(271) %35, !150, !DIExpression(), !156)
  %36 = addrspacecast ptr addrspace(271) %35 to ptr, !dbg !191
  %37 = call i32 @Font_CountLines(ptr noundef %36) #6, !dbg !192
    #dbg_value(i32 %37, !154, !DIExpression(), !156)
  %38 = load ptr addrspace(271), ptr @gDialog, align 4, !dbg !193
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 116, !dbg !194
  %40 = load i32, ptr addrspace(271) %39, align 4, !dbg !195
  switch i32 %40, label %53 [
    i32 0, label %41
    i32 1, label %44
  ], !dbg !196

41:                                               ; preds = %23
  %42 = add i32 %37, -1, !dbg !197
  %43 = icmp ult i32 %42, 5, !dbg !197
  br i1 %43, label %46, label %53, !dbg !197

44:                                               ; preds = %23
  switch i32 %37, label %53 [
    i32 6, label %49
    i32 7, label %45
  ], !dbg !199

45:                                               ; preds = %44
    #dbg_assign(i32 %52, !147, !DIExpression(), !200, ptr %3, !DIExpression(), !156)
  br label %49, !dbg !201

46:                                               ; preds = %41
  %47 = mul nsw i32 %42, -13, !dbg !197
  %48 = add nsw i32 %47, 65, !dbg !197
  br label %49, !dbg !197

49:                                               ; preds = %44, %46, %45
  %50 = phi i32 [ %48, %46 ], [ 13, %45 ], [ 26, %44 ]
  %51 = load i32, ptr %3, align 4, !dbg !203
  %52 = add nsw i32 %51, %50, !dbg !203
  store i32 %52, ptr %3, align 4, !dbg !203, !DIAssignID !200
  br label %53, !dbg !204

53:                                               ; preds = %41, %49, %44, %23
  call void @Font_PushStyle() #6, !dbg !204
  call void @Font_SetAlign(i32 noundef 1) #6, !dbg !205
  call void @Font_SetScaleXY(float noundef 1.000000e+00, float noundef 1.000000e+00) #6, !dbg !206
  %54 = fmul float %25, 1.280000e+02, !dbg !207
  %55 = fptoui float %54 to i32, !dbg !208
  %56 = and i32 %55, 255, !dbg !209
  call void @Font_SetColorRGBA(i32 noundef 255, i32 noundef 255, i32 noundef 255, i32 noundef %56) #6, !dbg !210
  call void @Font_SetShadowMode(i32 noundef 2) #6, !dbg !211
  call void @Font_SetShadowOffset(i32 noundef 1, i32 noundef 2) #6, !dbg !212
  %57 = fmul float %25, 6.400000e+01, !dbg !213
  %58 = fptoui float %57 to i32, !dbg !214
  %59 = shl i32 %58, 24, !dbg !215
  %60 = or disjoint i32 %59, 2105376, !dbg !216
  call void @Font_SetShadowColor(i32 noundef %60) #6, !dbg !217
  %61 = load i32, ptr %2, align 4, !dbg !218
  %62 = load i32, ptr %3, align 4, !dbg !219
  call void @Font_PrintAt(i32 noundef %61, i32 noundef %62, ptr noundef %36) #6, !dbg !220
  call void @Font_PopStyle() #6, !dbg !221
  br label %63, !dbg !222

63:                                               ; preds = %20, %8, %0, %53
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #5, !dbg !222
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #5, !dbg !222
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #5, !dbg !222
  ret void, !dbg !223
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !224 dso_local void @Flash_FindLabel(ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !230 dso_local void @Flash_ClipGetPos(ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !234 dso_local float @Flash_ClipGetAlpha(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !237 dso_local i32 @Font_CountLines(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !241 dso_local void @Font_PushStyle() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !242 dso_local void @Font_SetAlign(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !245 dso_local void @Font_SetScaleXY(float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !248 dso_local void @Font_SetColorRGBA(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !251 dso_local void @Font_SetShadowMode(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !252 dso_local void @Font_SetShadowOffset(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !255 dso_local void @Font_SetShadowColor(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !258 dso_local void @Font_PrintAt(i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !261 dso_local void @Font_PopStyle() local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Dialog_DrawTitle() local_unnamed_addr #0 !dbg !262 {
  %1 = alloca %struct.DialogFlashRef, align 4, !DIAssignID !270
    #dbg_assign(i1 poison, !264, !DIExpression(), !270, ptr %1, !DIExpression(), !271)
  %2 = alloca i32, align 4, !DIAssignID !272
    #dbg_assign(i1 poison, !265, !DIExpression(), !272, ptr %2, !DIExpression(), !271)
  %3 = alloca i32, align 4, !DIAssignID !273
    #dbg_assign(i1 poison, !266, !DIExpression(), !273, ptr %3, !DIExpression(), !271)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #5, !dbg !274
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #5, !dbg !275
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #5, !dbg !276
  %4 = load ptr addrspace(271), ptr @gDialog, align 4, !dbg !277
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !279
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !280
  br i1 %6, label %37, label %7, !dbg !281

7:                                                ; preds = %0
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 124, !dbg !282
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !282
  %10 = icmp slt i32 %9, 0, !dbg !284
  br i1 %10, label %37, label %11, !dbg !285

11:                                               ; preds = %7
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 8, !dbg !286
    #dbg_value(ptr addrspace(271) %12, !267, !DIExpression(), !271)
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !287
  call void @Flash_FindLabel(ptr noundef %13, ptr noundef null, ptr noundef nonnull @.str.2, ptr noundef nonnull %1) #6, !dbg !288
  %14 = load i32, ptr %1, align 4, !dbg !289
  %15 = icmp slt i32 %14, 0, !dbg !291
  br i1 %15, label %37, label %16, !dbg !292

16:                                               ; preds = %11
  call void @Flash_ClipGetPos(ptr noundef %13, ptr noundef nonnull %1, ptr noundef nonnull %2, ptr noundef nonnull %3) #6, !dbg !293
  %17 = call float @Flash_ClipGetAlpha(ptr noundef %13, ptr noundef nonnull %1) #6, !dbg !294
    #dbg_value(float %17, !269, !DIExpression(), !271)
  %18 = load ptr addrspace(271), ptr @gDialog, align 4, !dbg !295
  %19 = load ptr addrspace(271), ptr addrspace(271) %18, align 4, !dbg !296
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 124, !dbg !297
  %21 = load i32, ptr addrspace(271) %20, align 4, !dbg !297
  %22 = getelementptr i32, ptr addrspace(271) %19, i32 %21, !dbg !298
  %23 = getelementptr i8, ptr addrspace(271) %22, i32 4, !dbg !298
  %24 = load i32, ptr addrspace(271) %23, align 4, !dbg !298
  %25 = and i32 %24, -4, !dbg !299
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 %25, !dbg !300
    #dbg_value(ptr addrspace(271) %26, !268, !DIExpression(), !271)
  call void @Font_PushStyle() #6, !dbg !301
  call void @Font_SetAlign(i32 noundef 1) #6, !dbg !302
  call void @Font_SetScaleXY(float noundef 1.000000e+00, float noundef 1.000000e+00) #6, !dbg !303
  %27 = fmul float %17, 1.280000e+02, !dbg !304
  %28 = fptoui float %27 to i32, !dbg !305
  %29 = and i32 %28, 255, !dbg !306
  call void @Font_SetColorRGBA(i32 noundef 255, i32 noundef 255, i32 noundef 255, i32 noundef %29) #6, !dbg !307
  call void @Font_SetShadowMode(i32 noundef 2) #6, !dbg !308
  call void @Font_SetShadowOffset(i32 noundef 1, i32 noundef 2) #6, !dbg !309
  %30 = fmul float %17, 6.400000e+01, !dbg !310
  %31 = fptoui float %30 to i32, !dbg !311
  %32 = shl i32 %31, 24, !dbg !312
  %33 = or disjoint i32 %32, 2105376, !dbg !313
  call void @Font_SetShadowColor(i32 noundef %33) #6, !dbg !314
  %34 = load i32, ptr %2, align 4, !dbg !315
  %35 = load i32, ptr %3, align 4, !dbg !316
  %36 = addrspacecast ptr addrspace(271) %26 to ptr, !dbg !317
  call void @Font_PrintAt(i32 noundef %34, i32 noundef %35, ptr noundef %36) #6, !dbg !318
  call void @Font_PopStyle() #6, !dbg !319
  br label %37, !dbg !320

37:                                               ; preds = %11, %7, %0, %16
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #5, !dbg !320
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #5, !dbg !320
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #5, !dbg !320
  ret void, !dbg !321
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Dialog_DrawBody() local_unnamed_addr #0 !dbg !322 {
  %1 = alloca %struct.DialogFlashRef, align 4, !DIAssignID !331
    #dbg_assign(i1 poison, !324, !DIExpression(), !331, ptr %1, !DIExpression(), !332)
  %2 = alloca i32, align 4, !DIAssignID !333
    #dbg_assign(i1 poison, !325, !DIExpression(), !333, ptr %2, !DIExpression(), !332)
  %3 = alloca i32, align 4, !DIAssignID !334
    #dbg_assign(i1 poison, !326, !DIExpression(), !334, ptr %3, !DIExpression(), !332)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #5, !dbg !335
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #5, !dbg !336
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #5, !dbg !337
  %4 = load ptr addrspace(271), ptr @gDialog, align 4, !dbg !338
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !340
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !341
  br i1 %6, label %48, label %7, !dbg !342

7:                                                ; preds = %0
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 108, !dbg !343
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !343
  %10 = icmp slt i32 %9, 0, !dbg !345
  br i1 %10, label %48, label %11, !dbg !346

11:                                               ; preds = %7
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 8, !dbg !347
    #dbg_value(ptr addrspace(271) %12, !327, !DIExpression(), !332)
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !348
  call void @Flash_FindLabel(ptr noundef %13, ptr noundef null, ptr noundef nonnull @.str.3, ptr noundef nonnull %1) #6, !dbg !349
  %14 = load i32, ptr %1, align 4, !dbg !350
  %15 = icmp slt i32 %14, 0, !dbg !352
  br i1 %15, label %48, label %16, !dbg !353

16:                                               ; preds = %11
  call void @Flash_ClipGetPos(ptr noundef %13, ptr noundef nonnull %1, ptr noundef nonnull %2, ptr noundef nonnull %3) #6, !dbg !354
  %17 = call float @Flash_ClipGetAlpha(ptr noundef %13, ptr noundef nonnull %1) #6, !dbg !355
    #dbg_value(float %17, !329, !DIExpression(), !332)
  %18 = load ptr addrspace(271), ptr @gDialog, align 4, !dbg !356
  %19 = load ptr addrspace(271), ptr addrspace(271) %18, align 4, !dbg !357
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 108, !dbg !358
  %21 = load i32, ptr addrspace(271) %20, align 4, !dbg !358
  %22 = getelementptr i32, ptr addrspace(271) %19, i32 %21, !dbg !359
  %23 = getelementptr i8, ptr addrspace(271) %22, i32 4, !dbg !359
  %24 = load i32, ptr addrspace(271) %23, align 4, !dbg !359
  %25 = and i32 %24, -4, !dbg !360
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 %25, !dbg !361
    #dbg_value(ptr addrspace(271) %26, !328, !DIExpression(), !332)
  %27 = addrspacecast ptr addrspace(271) %26 to ptr, !dbg !362
  %28 = call i32 @Font_CountLines(ptr noundef %27) #6, !dbg !363
  %29 = add i32 %28, -1, !dbg !364
  %30 = icmp ult i32 %29, 5, !dbg !364
  br i1 %30, label %31, label %37, !dbg !364

31:                                               ; preds = %16
  %32 = zext nneg i32 %29 to i64, !dbg !364
  %33 = getelementptr inbounds nuw i32, ptr @switch.table.Dialog_DrawBody, i64 %32, !dbg !364
  %34 = load i32, ptr %33, align 4, !dbg !364
  %35 = load i32, ptr %3, align 4, !dbg !365
  %36 = add nsw i32 %35, %34, !dbg !365
  store i32 %36, ptr %3, align 4, !dbg !365, !DIAssignID !367
  br label %37, !dbg !368

37:                                               ; preds = %16, %31
    #dbg_value(float 1.000000e+00, !330, !DIExpression(), !332)
  %38 = call i32 @Font_GetWidth(ptr noundef %27) #6, !dbg !368
  call void @Font_PushStyle() #6, !dbg !369
  call void @Font_SetAlign(i32 noundef 1) #6, !dbg !370
  call void @Font_SetScaleXY(float noundef 1.000000e+00, float noundef 1.000000e+00) #6, !dbg !371
  %39 = fmul float %17, 1.280000e+02, !dbg !372
  %40 = fptoui float %39 to i32, !dbg !373
  %41 = and i32 %40, 255, !dbg !374
  call void @Font_SetColorRGBA(i32 noundef 255, i32 noundef 255, i32 noundef 255, i32 noundef %41) #6, !dbg !375
  call void @Font_SetShadowMode(i32 noundef 2) #6, !dbg !376
  call void @Font_SetShadowOffset(i32 noundef 1, i32 noundef 2) #6, !dbg !377
  %42 = fmul float %17, 6.400000e+01, !dbg !378
  %43 = fptoui float %42 to i32, !dbg !379
  %44 = shl i32 %43, 24, !dbg !380
  %45 = or disjoint i32 %44, 2105376, !dbg !381
  call void @Font_SetShadowColor(i32 noundef %45) #6, !dbg !382
  %46 = load i32, ptr %2, align 4, !dbg !383
  %47 = load i32, ptr %3, align 4, !dbg !384
  call void @Font_PrintAt(i32 noundef %46, i32 noundef %47, ptr noundef %27) #6, !dbg !385
  call void @Font_PopStyle() #6, !dbg !386
  br label %48, !dbg !387

48:                                               ; preds = %11, %7, %0, %37
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #5, !dbg !387
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #5, !dbg !387
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #5, !dbg !387
  ret void, !dbg !388
}

; Function Attrs: noimplicitfloat
declare !dbg !389 dso_local i32 @Font_GetWidth(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Dialog_PlayCursorPlate(i32 noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !390 {
  %3 = alloca %struct.DialogFlashRef, align 4, !DIAssignID !404
    #dbg_assign(i1 poison, !398, !DIExpression(), !404, ptr %3, !DIExpression(), !405)
  %4 = alloca [64 x i8], align 16, !DIAssignID !406
    #dbg_assign(i1 poison, !399, !DIExpression(), !406, ptr %4, !DIExpression(), !405)
    #dbg_value(i32 %0, !396, !DIExpression(), !405)
    #dbg_value(ptr %1, !397, !DIExpression(), !405)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #5, !dbg !407
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #5, !dbg !408
  %5 = load ptr addrspace(271), ptr @gDialog, align 4, !dbg !409
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 8, !dbg !410
  %7 = getelementptr inbounds %struct.DialogFlash, ptr addrspace(271) %6, i32 %0, !dbg !411
    #dbg_value(ptr addrspace(271) %7, !403, !DIExpression(), !405)
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 104, !dbg !412
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !412
  %10 = add nsw i32 %9, 1, !dbg !413
  %11 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %4, ptr noundef nonnull @.str.4, i32 noundef %10) #6, !dbg !414
  %12 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !415
  call void @Flash_FindLabel(ptr noundef %12, ptr noundef null, ptr noundef nonnull %4, ptr noundef nonnull %3) #6, !dbg !416
  call void @Flash_ClipGotoLabel(ptr noundef %12, ptr noundef nonnull %3, ptr noundef %1) #6, !dbg !417
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #5, !dbg !418
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #5, !dbg !418
  ret void, !dbg !419
}

; Function Attrs: noimplicitfloat
declare !dbg !420 dso_local i32 @sprintf(ptr noundef, ptr noundef, ...) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !423 dso_local void @Flash_ClipGotoLabel(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Dialog_Init(ptr noundef %0, ptr noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !426 {
  %4 = alloca ptr addrspace(271), align 4, !DIAssignID !435
    #dbg_assign(i1 poison, !434, !DIExpression(), !435, ptr %4, !DIExpression(), !436)
    #dbg_value(ptr %0, !431, !DIExpression(), !436)
    #dbg_value(ptr %1, !432, !DIExpression(), !436)
    #dbg_value(i32 %2, !433, !DIExpression(), !436)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #5, !dbg !437
    #dbg_assign(ptr addrspace(271) null, !434, !DIExpression(), !438, ptr %4, !DIExpression(), !436)
  %5 = tail call ptr @Heap_Alloc(i32 noundef 140, i32 noundef 32, i32 noundef 0, i32 noundef 2) #6, !dbg !439
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !440
  store ptr addrspace(271) %6, ptr @gDialog, align 4, !dbg !441
  %7 = tail call ptr @memset(ptr noundef %5, i32 noundef 0, i32 noundef 140) #6, !dbg !442
  %8 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !443
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !444
  %10 = load i32, ptr %9, align 4, !dbg !444
  %11 = and i32 %10, -4, !dbg !445
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 %11, !dbg !446
  store ptr addrspace(271) %12, ptr %4, align 4, !dbg !447, !DIAssignID !448
    #dbg_assign(ptr addrspace(271) %12, !434, !DIExpression(), !448, ptr %4, !DIExpression(), !436)
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !449
  call void @Res_RelocateOffsets(ptr noundef nonnull %4, ptr noundef %13, ptr noundef %13) #6, !dbg !450
  %14 = load ptr addrspace(271), ptr %4, align 4, !dbg !451
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 16, !dbg !452
  %16 = load ptr addrspace(271), ptr addrspace(271) %15, align 4, !dbg !453
  %17 = load ptr addrspace(271), ptr @gDialog, align 4, !dbg !454
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 52, !dbg !455
  store ptr addrspace(271) %16, ptr addrspace(271) %18, align 4, !dbg !456
  %19 = load ptr addrspace(271), ptr %4, align 4, !dbg !457
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 16, !dbg !458
  %21 = load ptr addrspace(271), ptr addrspace(271) %20, align 4, !dbg !459
  %22 = load ptr addrspace(271), ptr @gDialog, align 4, !dbg !460
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 96, !dbg !461
  store ptr addrspace(271) %21, ptr addrspace(271) %23, align 4, !dbg !462
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !463
  %25 = load i32, ptr %24, align 4, !dbg !463
  %26 = and i32 %25, -4, !dbg !464
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 %26, !dbg !465
  store ptr addrspace(271) %27, ptr %4, align 4, !dbg !466, !DIAssignID !467
    #dbg_assign(ptr addrspace(271) %27, !434, !DIExpression(), !467, ptr %4, !DIExpression(), !436)
  %28 = addrspacecast ptr addrspace(271) %27 to ptr, !dbg !468
  call void @Res_RelocateOffsets(ptr noundef nonnull %4, ptr noundef %28, ptr noundef %28) #6, !dbg !469
  %29 = load ptr addrspace(271), ptr %4, align 4, !dbg !470
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 16, !dbg !471
  %31 = load ptr addrspace(271), ptr addrspace(271) %30, align 4, !dbg !472
  %32 = load ptr addrspace(271), ptr @gDialog, align 4, !dbg !473
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 56, !dbg !474
  store ptr addrspace(271) %31, ptr addrspace(271) %33, align 4, !dbg !475
  %34 = load ptr addrspace(271), ptr %4, align 4, !dbg !476
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 16, !dbg !477
  %36 = load ptr addrspace(271), ptr addrspace(271) %35, align 4, !dbg !477
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 64, !dbg !478
  %38 = load ptr addrspace(271), ptr @gDialog, align 4, !dbg !479
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 60, !dbg !480
  store ptr addrspace(271) %37, ptr addrspace(271) %39, align 4, !dbg !481
  %40 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !482
  %41 = load i32, ptr %40, align 4, !dbg !482
  %42 = and i32 %41, -4, !dbg !483
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 %42, !dbg !484
  store ptr addrspace(271) %43, ptr %4, align 4, !dbg !485, !DIAssignID !486
    #dbg_assign(ptr addrspace(271) %43, !434, !DIExpression(), !486, ptr %4, !DIExpression(), !436)
  %44 = addrspacecast ptr addrspace(271) %43 to ptr, !dbg !487
  call void @Res_RelocateOffsets(ptr noundef nonnull %4, ptr noundef %44, ptr noundef %44) #6, !dbg !488
  %45 = load ptr addrspace(271), ptr %4, align 4, !dbg !489
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %45, i32 16, !dbg !490
  %47 = load ptr addrspace(271), ptr addrspace(271) %46, align 4, !dbg !491
  %48 = load ptr addrspace(271), ptr @gDialog, align 4, !dbg !492
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 76, !dbg !493
  store ptr addrspace(271) %47, ptr addrspace(271) %49, align 4, !dbg !494
  %50 = load ptr addrspace(271), ptr %4, align 4, !dbg !495
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 16, !dbg !496
  %52 = load ptr addrspace(271), ptr addrspace(271) %51, align 4, !dbg !496
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 64, !dbg !497
  %54 = load ptr addrspace(271), ptr @gDialog, align 4, !dbg !498
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %54, i32 84, !dbg !499
  store ptr addrspace(271) %53, ptr addrspace(271) %55, align 4, !dbg !500
  %56 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !501
  %57 = load i32, ptr %56, align 4, !dbg !501
  %58 = and i32 %57, -4, !dbg !502
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 %58, !dbg !503
  store ptr addrspace(271) %59, ptr %4, align 4, !dbg !504, !DIAssignID !505
    #dbg_assign(ptr addrspace(271) %59, !434, !DIExpression(), !505, ptr %4, !DIExpression(), !436)
  %60 = addrspacecast ptr addrspace(271) %59 to ptr, !dbg !506
  call void @Res_RelocateOffsets(ptr noundef nonnull %4, ptr noundef %60, ptr noundef %60) #6, !dbg !507
  %61 = load ptr addrspace(271), ptr %4, align 4, !dbg !508
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 16, !dbg !509
  %63 = load ptr addrspace(271), ptr addrspace(271) %62, align 4, !dbg !510
  %64 = load ptr addrspace(271), ptr @gDialog, align 4, !dbg !511
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 80, !dbg !512
  store ptr addrspace(271) %63, ptr addrspace(271) %65, align 4, !dbg !513
  %66 = load ptr addrspace(271), ptr %4, align 4, !dbg !514
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %66, i32 16, !dbg !515
  %68 = load ptr addrspace(271), ptr addrspace(271) %67, align 4, !dbg !515
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 64, !dbg !516
  %70 = load ptr addrspace(271), ptr @gDialog, align 4, !dbg !517
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %70, i32 88, !dbg !518
  store ptr addrspace(271) %69, ptr addrspace(271) %71, align 4, !dbg !519
  %72 = load ptr addrspace(271), ptr @gDialog, align 4, !dbg !520
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %72, i32 8, !dbg !521
  %74 = addrspacecast ptr addrspace(271) %73 to ptr, !dbg !520
  %75 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !522
  %76 = load i32, ptr %75, align 4, !dbg !522
  %77 = and i32 %76, -4, !dbg !523
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 %77, !dbg !524
  %79 = addrspacecast ptr addrspace(271) %78 to ptr, !dbg !525
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %72, i32 52, !dbg !526
  %81 = addrspacecast ptr addrspace(271) %80 to ptr, !dbg !527
  call void @Flash_Create(ptr noundef %74, ptr noundef %79, ptr noundef %81) #6, !dbg !528
  %82 = load ptr addrspace(271), ptr @gDialog, align 4, !dbg !529
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %82, i32 8, !dbg !530
  %84 = addrspacecast ptr addrspace(271) %83 to ptr, !dbg !529
  call void @Flash_Play(ptr noundef %84, i32 noundef 1) #6, !dbg !531
  %85 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !532
  %86 = load i32, ptr %85, align 4, !dbg !532
  %87 = and i32 %86, -4, !dbg !533
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 %87, !dbg !534
  %89 = load ptr addrspace(271), ptr @gDialog, align 4, !dbg !535
  store ptr addrspace(271) %88, ptr addrspace(271) %89, align 4, !dbg !536
  %90 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !537
  %91 = load ptr addrspace(271), ptr @gDialog, align 4, !dbg !538
  %92 = getelementptr inbounds nuw i8, ptr addrspace(271) %91, i32 4, !dbg !539
  store ptr addrspace(271) %90, ptr addrspace(271) %92, align 4, !dbg !540
  %93 = load ptr addrspace(271), ptr @gDialog, align 4, !dbg !541
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %93, i32 108, !dbg !542
  store i32 -1, ptr addrspace(271) %94, align 4, !dbg !543
  %95 = load ptr addrspace(271), ptr @gDialog, align 4, !dbg !544
  %96 = getelementptr inbounds nuw i8, ptr addrspace(271) %95, i32 124, !dbg !545
  store i32 -1, ptr addrspace(271) %96, align 4, !dbg !546
  %97 = load ptr addrspace(271), ptr @gDialog, align 4, !dbg !547
  %98 = getelementptr inbounds nuw i8, ptr addrspace(271) %97, i32 136, !dbg !548
  store i32 0, ptr addrspace(271) %98, align 4, !dbg !549
  %99 = load ptr addrspace(271), ptr @gDialog, align 4, !dbg !550
  %100 = getelementptr inbounds nuw i8, ptr addrspace(271) %99, i32 116, !dbg !551
  store i32 %2, ptr addrspace(271) %100, align 4, !dbg !552
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #5, !dbg !553
  ret void, !dbg !554
}

; Function Attrs: noimplicitfloat
declare !dbg !555 dso_local ptr @Heap_Alloc(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !560 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !563 dso_local void @Res_RelocateOffsets(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !566 dso_local void @Flash_Create(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !570 dso_local void @Flash_Play(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Dialog_Term() local_unnamed_addr #0 !dbg !573 {
  %1 = load ptr addrspace(271), ptr @gDialog, align 4, !dbg !574
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 8, !dbg !575
  %3 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !574
  tail call void @Flash_Destroy(ptr noundef %3) #6, !dbg !576
  %4 = load ptr addrspace(271), ptr @gDialog, align 4, !dbg !577
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !579
  br i1 %5, label %8, label %6, !dbg !580

6:                                                ; preds = %0
  %7 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !581
  tail call void @Heap_Free(ptr noundef %7) #6, !dbg !583
  store ptr addrspace(271) null, ptr @gDialog, align 4, !dbg !584
  br label %8, !dbg !585

8:                                                ; preds = %6, %0
  ret void, !dbg !586
}

; Function Attrs: noimplicitfloat
declare !dbg !587 dso_local void @Flash_Destroy(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !590 dso_local void @Heap_Free(ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @Port_SimDialogCursor() local_unnamed_addr #3 !dbg !593 {
  %1 = load ptr addrspace(271), ptr @gDialog, align 4, !dbg !596
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 104, !dbg !597
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !598
  ret i32 %3, !dbg !599
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Dialog_Draw(i32 noundef %0) local_unnamed_addr #0 !dbg !600 {
  %2 = alloca %struct.DialogFlashRef, align 4, !DIAssignID !616
    #dbg_assign(i1 poison, !398, !DIExpression(), !616, ptr %2, !DIExpression(), !617)
  %3 = alloca [64 x i8], align 16, !DIAssignID !621
  %4 = alloca %struct.DialogFlashRef, align 4, !DIAssignID !622
    #dbg_assign(i1 poison, !603, !DIExpression(), !622, ptr %4, !DIExpression(), !623)
  %5 = alloca %struct.DialogRect, align 4, !DIAssignID !624
    #dbg_assign(i1 poison, !604, !DIExpression(), !624, ptr %5, !DIExpression(), !623)
  %6 = alloca [64 x i8], align 16, !DIAssignID !625
    #dbg_assign(i1 poison, !613, !DIExpression(), !625, ptr %6, !DIExpression(), !623)
    #dbg_value(i32 %0, !602, !DIExpression(), !623)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #5, !dbg !626
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #5, !dbg !627
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #5, !dbg !628
  %7 = load ptr addrspace(271), ptr @gDialog, align 4, !dbg !629
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 8, !dbg !630
  %9 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !629
  tail call void @Flash_Advance(ptr noundef %9) #6, !dbg !631
  %10 = load ptr addrspace(271), ptr @gDialog, align 4, !dbg !632
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 100, !dbg !634
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !634
  %13 = and i32 %12, 8, !dbg !635
  %14 = icmp eq i32 %13, 0, !dbg !636
  br i1 %14, label %25, label %15, !dbg !637

15:                                               ; preds = %1
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 16, !dbg !638
  %17 = load i32, ptr addrspace(271) %16, align 4, !dbg !638
  %18 = and i32 %17, 8, !dbg !639
  %19 = icmp eq i32 %18, 0, !dbg !640
  br i1 %19, label %25, label %20, !dbg !641

20:                                               ; preds = %15
  %21 = or i32 %12, 2, !dbg !642
  store i32 %21, ptr addrspace(271) %11, align 4, !dbg !644
  %22 = load ptr addrspace(271), ptr @gDialog, align 4, !dbg !645
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 100
  %24 = load i32, ptr addrspace(271) %23, align 4, !dbg !646
  br label %25, !dbg !647

25:                                               ; preds = %20, %15, %1
  %26 = phi i32 [ %24, %20 ], [ %12, %15 ], [ %12, %1 ], !dbg !646
  %27 = phi ptr addrspace(271) [ %22, %20 ], [ %10, %15 ], [ %10, %1 ], !dbg !645
  %28 = and i32 %26, 16, !dbg !648
  %29 = icmp eq i32 %28, 0, !dbg !649
  br i1 %29, label %30, label %46, !dbg !650

30:                                               ; preds = %25
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 16, !dbg !651
  %32 = load i32, ptr addrspace(271) %31, align 4, !dbg !651
  %33 = and i32 %32, 2, !dbg !652
  %34 = icmp eq i32 %33, 0, !dbg !653
  br i1 %34, label %46, label %35, !dbg !654

35:                                               ; preds = %30
    #dbg_assign(i1 poison, !399, !DIExpression(), !621, ptr %3, !DIExpression(), !617)
    #dbg_value(i32 0, !396, !DIExpression(), !617)
    #dbg_value(ptr @.str.5, !397, !DIExpression(), !617)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #5, !dbg !655
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #5, !dbg !656
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 8, !dbg !657
    #dbg_value(ptr addrspace(271) %36, !403, !DIExpression(), !617)
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 104, !dbg !658
  %38 = load i32, ptr addrspace(271) %37, align 4, !dbg !658
  %39 = add nsw i32 %38, 1, !dbg !659
  %40 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.4, i32 noundef %39) #6, !dbg !660
  %41 = addrspacecast ptr addrspace(271) %36 to ptr, !dbg !661
  call void @Flash_FindLabel(ptr noundef %41, ptr noundef null, ptr noundef nonnull %3, ptr noundef nonnull %2) #6, !dbg !662
  call void @Flash_ClipGotoLabel(ptr noundef %41, ptr noundef nonnull %2, ptr noundef nonnull @.str.5) #6, !dbg !663
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #5, !dbg !664
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #5, !dbg !664
  %42 = load ptr addrspace(271), ptr @gDialog, align 4, !dbg !665
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 100, !dbg !666
  %44 = load i32, ptr addrspace(271) %43, align 4, !dbg !667
  %45 = or i32 %44, 16, !dbg !668
  store i32 %45, ptr addrspace(271) %43, align 4, !dbg !669
  br label %46, !dbg !670

46:                                               ; preds = %35, %30, %25
  %47 = icmp slt i32 %0, 0, !dbg !671
  br i1 %47, label %88, label %48, !dbg !673

48:                                               ; preds = %46
  %49 = load ptr addrspace(271), ptr @gDialog, align 4, !dbg !674
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 8, !dbg !675
    #dbg_value(ptr addrspace(271) %50, !614, !DIExpression(), !623)
    #dbg_value(i32 0, !615, !DIExpression(), !623)
  %51 = addrspacecast ptr addrspace(271) %50 to ptr
  %52 = getelementptr inbounds nuw i8, ptr %5, i64 4
  %53 = getelementptr inbounds nuw i8, ptr %5, i64 8
  %54 = getelementptr inbounds nuw i8, ptr %5, i64 12
    #dbg_value(i32 0, !615, !DIExpression(), !623)
  %55 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %6, ptr noundef nonnull @.str.4, i32 noundef 1) #6, !dbg !676
  %56 = load ptr addrspace(271), ptr @gDialog, align 4, !dbg !679
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 132, !dbg !681
  %58 = load i32, ptr addrspace(271) %57, align 4, !dbg !681
  %59 = icmp eq i32 %58, 0, !dbg !682
  call void @Flash_FindLabel(ptr noundef %51, ptr noundef null, ptr noundef nonnull %6, ptr noundef nonnull %4) #6, !dbg !683
  br i1 %59, label %61, label %60, !dbg !684

60:                                               ; preds = %48
  call void @Flash_ClipSetFlags(ptr noundef %51, ptr noundef nonnull %4, i32 noundef 2, i32 noundef 1) #6, !dbg !685
  store i32 0, ptr %52, align 4, !dbg !687, !DIAssignID !688
    #dbg_assign(i32 0, !604, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !688, ptr %52, !DIExpression(), !623)
  store i32 0, ptr %5, align 4, !dbg !689, !DIAssignID !690
    #dbg_assign(i32 0, !604, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !690, ptr %5, !DIExpression(), !623)
  store i32 128, ptr %53, align 4, !dbg !691, !DIAssignID !692
    #dbg_assign(i32 128, !604, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !692, ptr %53, !DIExpression(), !623)
  store i32 32, ptr %54, align 4, !dbg !693, !DIAssignID !694
    #dbg_assign(i32 32, !604, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !694, ptr %54, !DIExpression(), !623)
  call void @Flash_FindLabel(ptr noundef %51, ptr noundef nonnull %6, ptr noundef nonnull @.str.6, ptr noundef nonnull %4) #6, !dbg !695
  call void @Flash_ClipSetUv(ptr noundef %51, ptr noundef nonnull %4, ptr noundef nonnull %5) #6, !dbg !696
  call void @Flash_FindLabel(ptr noundef %51, ptr noundef nonnull %6, ptr noundef nonnull @.str.7, ptr noundef nonnull %4) #6, !dbg !697
  call void @Flash_ClipSetUv(ptr noundef %51, ptr noundef nonnull %4, ptr noundef nonnull %5) #6, !dbg !698
  br label %62, !dbg !699

61:                                               ; preds = %48
  call void @Flash_ClipSetFlags(ptr noundef %51, ptr noundef nonnull %4, i32 noundef 2, i32 noundef 0) #6, !dbg !700
  br label %62

62:                                               ; preds = %60, %61
    #dbg_value(i32 1, !615, !DIExpression(), !623)
  %63 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %6, ptr noundef nonnull @.str.4, i32 noundef 2) #6, !dbg !676
  %64 = load ptr addrspace(271), ptr @gDialog, align 4, !dbg !679
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 132, !dbg !681
  %66 = load i32, ptr addrspace(271) %65, align 4, !dbg !681
  %67 = icmp eq i32 %66, 0, !dbg !702
  call void @Flash_FindLabel(ptr noundef %51, ptr noundef null, ptr noundef nonnull %6, ptr noundef nonnull %4) #6, !dbg !683
  br i1 %67, label %69, label %68, !dbg !703

68:                                               ; preds = %62
  call void @Flash_ClipSetFlags(ptr noundef %51, ptr noundef nonnull %4, i32 noundef 2, i32 noundef 1) #6, !dbg !685
  store i32 32, ptr %52, align 4, !dbg !704, !DIAssignID !688
    #dbg_assign(i32 32, !604, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !688, ptr %52, !DIExpression(), !623)
  store i32 0, ptr %5, align 4, !dbg !705, !DIAssignID !690
    #dbg_assign(i32 0, !604, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !690, ptr %5, !DIExpression(), !623)
  store i32 128, ptr %53, align 4, !dbg !706, !DIAssignID !692
    #dbg_assign(i32 128, !604, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !692, ptr %53, !DIExpression(), !623)
  store i32 64, ptr %54, align 4, !dbg !707, !DIAssignID !694
    #dbg_assign(i32 64, !604, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !694, ptr %54, !DIExpression(), !623)
  call void @Flash_FindLabel(ptr noundef %51, ptr noundef nonnull %6, ptr noundef nonnull @.str.6, ptr noundef nonnull %4) #6, !dbg !695
  call void @Flash_ClipSetUv(ptr noundef %51, ptr noundef nonnull %4, ptr noundef nonnull %5) #6, !dbg !696
  call void @Flash_FindLabel(ptr noundef %51, ptr noundef nonnull %6, ptr noundef nonnull @.str.7, ptr noundef nonnull %4) #6, !dbg !697
  call void @Flash_ClipSetUv(ptr noundef %51, ptr noundef nonnull %4, ptr noundef nonnull %5) #6, !dbg !698
  br label %70, !dbg !699

69:                                               ; preds = %62
  call void @Flash_ClipSetFlags(ptr noundef %51, ptr noundef nonnull %4, i32 noundef 2, i32 noundef 0) #6, !dbg !700
  br label %70

70:                                               ; preds = %69, %68
    #dbg_value(i32 2, !615, !DIExpression(), !623)
  %71 = load ptr addrspace(271), ptr @gDialog, align 4, !dbg !708
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 120, !dbg !709
  %73 = load i32, ptr addrspace(271) %72, align 4, !dbg !710
  switch i32 %73, label %76 [
    i32 0, label %74
    i32 1, label %75
  ], !dbg !711

74:                                               ; preds = %70
  call void @Dialog_DrawText() #7, !dbg !712
  br label %76, !dbg !714

75:                                               ; preds = %70
  call void @Dialog_DrawTitle() #7, !dbg !715
  call void @Dialog_DrawBody() #7, !dbg !716
  br label %76, !dbg !717

76:                                               ; preds = %70, %75, %74
  %77 = icmp eq i32 %0, 0, !dbg !718
  %78 = load ptr addrspace(271), ptr @gDialog, align 4, !dbg !719
  br i1 %77, label %82, label %79, !dbg !720

79:                                               ; preds = %76
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %78, i32 96, !dbg !721
  %81 = load ptr addrspace(271), ptr addrspace(271) %80, align 4, !dbg !721
  br label %82, !dbg !722

82:                                               ; preds = %76, %79
  %83 = phi ptr addrspace(271) [ %81, %79 ], [ null, %76 ], !dbg !723
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %78, i32 52, !dbg !724
  store ptr addrspace(271) %83, ptr addrspace(271) %84, align 4, !dbg !725
  %85 = load ptr addrspace(271), ptr @gDialog, align 4, !dbg !726
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %85, i32 8, !dbg !727
  %87 = addrspacecast ptr addrspace(271) %86 to ptr, !dbg !726
  call void @Flash_Draw(ptr noundef %87) #6, !dbg !728
  call void @Font_FlushAll() #6, !dbg !729
  br label %88, !dbg !730

88:                                               ; preds = %46, %82
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #5, !dbg !730
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #5, !dbg !730
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #5, !dbg !730
  ret void, !dbg !731
}

; Function Attrs: noimplicitfloat
declare !dbg !732 dso_local void @Flash_Advance(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !733 dso_local void @Flash_ClipSetFlags(ptr noundef, ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !736 dso_local void @Flash_ClipSetUv(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !740 dso_local void @Flash_Draw(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !741 dso_local void @Font_FlushAll() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Dialog_Start(i32 noundef %0) local_unnamed_addr #0 !dbg !742 {
    #dbg_value(i32 %0, !744, !DIExpression(), !745)
  switch i32 %0, label %59 [
    i32 0, label %2
    i32 1, label %22
    i32 2, label %43
  ], !dbg !746

2:                                                ; preds = %1
  %3 = load ptr addrspace(271), ptr @gDialog, align 4, !dbg !747
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 100, !dbg !750
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !750
  %6 = and i32 %5, 4, !dbg !751
  %7 = icmp eq i32 %6, 0, !dbg !752
  br i1 %7, label %8, label %59, !dbg !753

8:                                                ; preds = %2
  store i32 4, ptr addrspace(271) %4, align 4, !dbg !754
  %9 = load ptr addrspace(271), ptr @gDialog, align 4, !dbg !755
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 112, !dbg !756
  %11 = load i32, ptr addrspace(271) %10, align 4, !dbg !757
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 104, !dbg !758
  store i32 %11, ptr addrspace(271) %12, align 4, !dbg !759
  %13 = load ptr addrspace(271), ptr @gDialog, align 4, !dbg !760
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 116, !dbg !761
  %15 = load i32, ptr addrspace(271) %14, align 4, !dbg !762
  switch i32 %15, label %21 [
    i32 0, label %17
    i32 1, label %16
  ], !dbg !763

16:                                               ; preds = %8
  br label %17, !dbg !764

17:                                               ; preds = %8, %16
  %18 = phi ptr [ @.str.9, %16 ], [ @.str.8, %8 ]
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 8, !dbg !766
  %20 = addrspacecast ptr addrspace(271) %19 to ptr, !dbg !766
  tail call void @Flash_GotoLabel(ptr noundef %20, ptr noundef nonnull %18, i32 noundef 1) #6, !dbg !766
  br label %21, !dbg !767

21:                                               ; preds = %17, %8
  tail call void @Snd_PlaySe(i32 noundef 1, i32 noundef 4) #6, !dbg !767
  br label %59, !dbg !768

22:                                               ; preds = %1
  %23 = load ptr addrspace(271), ptr @gDialog, align 4, !dbg !769
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 100, !dbg !771
  %25 = load i32, ptr addrspace(271) %24, align 4, !dbg !771
  %26 = and i32 %25, 8, !dbg !772
  %27 = icmp eq i32 %26, 0, !dbg !773
  br i1 %27, label %28, label %59, !dbg !774

28:                                               ; preds = %22
  %29 = or disjoint i32 %25, 8, !dbg !775
  store i32 %29, ptr addrspace(271) %24, align 4, !dbg !776
  %30 = load ptr addrspace(271), ptr @gDialog, align 4, !dbg !777
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 100, !dbg !778
  %32 = load i32, ptr addrspace(271) %31, align 4, !dbg !779
  %33 = and i32 %32, -5, !dbg !780
  store i32 %33, ptr addrspace(271) %31, align 4, !dbg !781
  %34 = load ptr addrspace(271), ptr @gDialog, align 4, !dbg !782
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 116, !dbg !783
  %36 = load i32, ptr addrspace(271) %35, align 4, !dbg !784
  switch i32 %36, label %42 [
    i32 0, label %38
    i32 1, label %37
  ], !dbg !785

37:                                               ; preds = %28
  br label %38, !dbg !786

38:                                               ; preds = %28, %37
  %39 = phi ptr [ @.str.11, %37 ], [ @.str.10, %28 ]
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 8, !dbg !788
  %41 = addrspacecast ptr addrspace(271) %40 to ptr, !dbg !788
  tail call void @Flash_GotoLabel(ptr noundef %41, ptr noundef nonnull %39, i32 noundef 1) #6, !dbg !788
  br label %42, !dbg !789

42:                                               ; preds = %38, %28
  tail call void @Snd_PlaySe(i32 noundef 1, i32 noundef 5) #6, !dbg !789
  br label %59, !dbg !790

43:                                               ; preds = %1
  %44 = load ptr addrspace(271), ptr @gDialog, align 4, !dbg !791
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 100, !dbg !792
  store i32 4, ptr addrspace(271) %45, align 4, !dbg !793
  %46 = load ptr addrspace(271), ptr @gDialog, align 4, !dbg !794
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 112, !dbg !795
  %48 = load i32, ptr addrspace(271) %47, align 4, !dbg !796
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 104, !dbg !797
  store i32 %48, ptr addrspace(271) %49, align 4, !dbg !798
  %50 = load ptr addrspace(271), ptr @gDialog, align 4, !dbg !799
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 116, !dbg !800
  %52 = load i32, ptr addrspace(271) %51, align 4, !dbg !801
  switch i32 %52, label %59 [
    i32 0, label %53
    i32 1, label %56
  ], !dbg !802

53:                                               ; preds = %43
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 8, !dbg !803
  %55 = addrspacecast ptr addrspace(271) %54 to ptr, !dbg !805
  tail call void @Flash_GotoLabel(ptr noundef %55, ptr noundef nonnull @.str.12, i32 noundef 1) #6, !dbg !806
  br label %59, !dbg !807

56:                                               ; preds = %43
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 8, !dbg !808
  %58 = addrspacecast ptr addrspace(271) %57 to ptr, !dbg !809
  tail call void @Flash_GotoLabel(ptr noundef %58, ptr noundef nonnull @.str.13, i32 noundef 1) #6, !dbg !810
  br label %59, !dbg !811

59:                                               ; preds = %43, %22, %2, %21, %42, %53, %56, %1
  ret void, !dbg !812
}

; Function Attrs: noimplicitfloat
declare !dbg !813 dso_local void @Flash_GotoLabel(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !816 dso_local void @Snd_PlaySe(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 -2, 2) i32 @Dialog_Input(i32 noundef %0) local_unnamed_addr #0 !dbg !819 {
  %2 = alloca %struct.DialogFlashRef, align 4, !DIAssignID !825
    #dbg_assign(i1 poison, !398, !DIExpression(), !825, ptr %2, !DIExpression(), !826)
  %3 = alloca [64 x i8], align 16, !DIAssignID !831
  %4 = alloca %struct.DialogFlashRef, align 4, !DIAssignID !832
    #dbg_assign(i1 poison, !398, !DIExpression(), !832, ptr %4, !DIExpression(), !833)
  %5 = alloca [64 x i8], align 16, !DIAssignID !835
  %6 = alloca %struct.DialogFlashRef, align 4, !DIAssignID !836
    #dbg_assign(i1 poison, !398, !DIExpression(), !836, ptr %6, !DIExpression(), !837)
  %7 = alloca [64 x i8], align 16, !DIAssignID !840
  %8 = alloca %struct.DialogFlashRef, align 4, !DIAssignID !841
    #dbg_assign(i1 poison, !398, !DIExpression(), !841, ptr %8, !DIExpression(), !842)
  %9 = alloca [64 x i8], align 16, !DIAssignID !844
    #dbg_value(i32 %0, !823, !DIExpression(), !845)
    #dbg_value(i32 0, !824, !DIExpression(), !845)
  %10 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !846
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 20, !dbg !848
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !848
  %13 = and i32 %12, 256, !dbg !849
  %14 = icmp eq i32 %13, 0, !dbg !850
  br i1 %14, label %15, label %111, !dbg !851

15:                                               ; preds = %1
  %16 = load ptr addrspace(271), ptr @gDialog, align 4, !dbg !852
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 16, !dbg !854
  %18 = load i32, ptr addrspace(271) %17, align 4, !dbg !854
  %19 = and i32 %18, 2, !dbg !855
  %20 = icmp eq i32 %19, 0, !dbg !856
  br i1 %20, label %111, label %21, !dbg !857

21:                                               ; preds = %15
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 132, !dbg !858
  %23 = load i32, ptr addrspace(271) %22, align 4, !dbg !858
  %24 = icmp eq i32 %23, 0, !dbg !860
  br i1 %24, label %111, label %25, !dbg !861

25:                                               ; preds = %21
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 136, !dbg !862
  %27 = load i32, ptr addrspace(271) %26, align 4, !dbg !862
  %28 = sext i32 %27 to i64, !dbg !863
  %29 = getelementptr inbounds %struct.Pad, ptr @gPad, i64 %28, !dbg !863
  %30 = getelementptr inbounds nuw i8, ptr %29, i64 400, !dbg !864
  %31 = load i32, ptr %30, align 16, !dbg !864
  %32 = and i32 %31, 1, !dbg !865
  %33 = icmp eq i32 %32, 0, !dbg !866
  br i1 %33, label %60, label %34, !dbg !867

34:                                               ; preds = %25
    #dbg_assign(i1 poison, !399, !DIExpression(), !844, ptr %9, !DIExpression(), !842)
    #dbg_value(i32 0, !396, !DIExpression(), !842)
    #dbg_value(ptr @.str.14, !397, !DIExpression(), !842)
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #5, !dbg !868
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #5, !dbg !869
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 8, !dbg !870
    #dbg_value(ptr addrspace(271) %35, !403, !DIExpression(), !842)
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 104, !dbg !871
  %37 = load i32, ptr addrspace(271) %36, align 4, !dbg !871
  %38 = add nsw i32 %37, 1, !dbg !872
  %39 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %9, ptr noundef nonnull @.str.4, i32 noundef %38) #6, !dbg !873
  %40 = addrspacecast ptr addrspace(271) %35 to ptr, !dbg !874
  call void @Flash_FindLabel(ptr noundef %40, ptr noundef null, ptr noundef nonnull %9, ptr noundef nonnull %8) #6, !dbg !875
  call void @Flash_ClipGotoLabel(ptr noundef %40, ptr noundef nonnull %8, ptr noundef nonnull @.str.14) #6, !dbg !876
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #5, !dbg !877
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #5, !dbg !877
  %41 = load ptr addrspace(271), ptr @gDialog, align 4, !dbg !878
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 104, !dbg !879
  %43 = load i32, ptr addrspace(271) %42, align 4, !dbg !880
  %44 = add nsw i32 %43, -1, !dbg !881
  store i32 %44, ptr addrspace(271) %42, align 4, !dbg !882
  %45 = load ptr addrspace(271), ptr @gDialog, align 4, !dbg !883
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %45, i32 104, !dbg !885
  %47 = load i32, ptr addrspace(271) %46, align 4, !dbg !885
  %48 = icmp slt i32 %47, 0, !dbg !886
  br i1 %48, label %49, label %53, !dbg !887

49:                                               ; preds = %34
  store i32 1, ptr addrspace(271) %46, align 4, !dbg !888
  %50 = load ptr addrspace(271), ptr @gDialog, align 4, !dbg !890
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 104
  %52 = load i32, ptr addrspace(271) %51, align 4, !dbg !891
  br label %53, !dbg !892

53:                                               ; preds = %49, %34
  %54 = phi i32 [ %52, %49 ], [ %47, %34 ], !dbg !891
  %55 = phi ptr addrspace(271) [ %50, %49 ], [ %45, %34 ], !dbg !890
    #dbg_assign(i1 poison, !399, !DIExpression(), !840, ptr %7, !DIExpression(), !837)
    #dbg_value(i32 0, !396, !DIExpression(), !837)
    #dbg_value(ptr @.str.5, !397, !DIExpression(), !837)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #5, !dbg !893
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #5, !dbg !894
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %55, i32 8, !dbg !895
    #dbg_value(ptr addrspace(271) %56, !403, !DIExpression(), !837)
  %57 = add nsw i32 %54, 1, !dbg !896
  %58 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %7, ptr noundef nonnull @.str.4, i32 noundef %57) #6, !dbg !897
  %59 = addrspacecast ptr addrspace(271) %56 to ptr, !dbg !898
  call void @Flash_FindLabel(ptr noundef %59, ptr noundef null, ptr noundef nonnull %7, ptr noundef nonnull %6) #6, !dbg !899
  call void @Flash_ClipGotoLabel(ptr noundef %59, ptr noundef nonnull %6, ptr noundef nonnull @.str.5) #6, !dbg !900
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #5, !dbg !901
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #5, !dbg !901
  call void @Snd_PlaySe(i32 noundef 1, i32 noundef 0) #6, !dbg !902
  br label %111, !dbg !903

60:                                               ; preds = %25
  %61 = and i32 %31, 2, !dbg !904
  %62 = icmp eq i32 %61, 0, !dbg !905
  br i1 %62, label %89, label %63, !dbg !906

63:                                               ; preds = %60
    #dbg_assign(i1 poison, !399, !DIExpression(), !835, ptr %5, !DIExpression(), !833)
    #dbg_value(i32 0, !396, !DIExpression(), !833)
    #dbg_value(ptr @.str.14, !397, !DIExpression(), !833)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #5, !dbg !907
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #5, !dbg !908
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 8, !dbg !909
    #dbg_value(ptr addrspace(271) %64, !403, !DIExpression(), !833)
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 104, !dbg !910
  %66 = load i32, ptr addrspace(271) %65, align 4, !dbg !910
  %67 = add nsw i32 %66, 1, !dbg !911
  %68 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %5, ptr noundef nonnull @.str.4, i32 noundef %67) #6, !dbg !912
  %69 = addrspacecast ptr addrspace(271) %64 to ptr, !dbg !913
  call void @Flash_FindLabel(ptr noundef %69, ptr noundef null, ptr noundef nonnull %5, ptr noundef nonnull %4) #6, !dbg !914
  call void @Flash_ClipGotoLabel(ptr noundef %69, ptr noundef nonnull %4, ptr noundef nonnull @.str.14) #6, !dbg !915
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #5, !dbg !916
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #5, !dbg !916
  %70 = load ptr addrspace(271), ptr @gDialog, align 4, !dbg !917
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %70, i32 104, !dbg !918
  %72 = load i32, ptr addrspace(271) %71, align 4, !dbg !919
  %73 = add nsw i32 %72, 1, !dbg !920
  store i32 %73, ptr addrspace(271) %71, align 4, !dbg !921
  %74 = load ptr addrspace(271), ptr @gDialog, align 4, !dbg !922
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %74, i32 104, !dbg !924
  %76 = load i32, ptr addrspace(271) %75, align 4, !dbg !924
  %77 = icmp sgt i32 %76, 1, !dbg !925
  br i1 %77, label %78, label %82, !dbg !926

78:                                               ; preds = %63
  store i32 0, ptr addrspace(271) %75, align 4, !dbg !927
  %79 = load ptr addrspace(271), ptr @gDialog, align 4, !dbg !929
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %79, i32 104
  %81 = load i32, ptr addrspace(271) %80, align 4, !dbg !930
  br label %82, !dbg !931

82:                                               ; preds = %78, %63
  %83 = phi i32 [ %81, %78 ], [ %76, %63 ], !dbg !930
  %84 = phi ptr addrspace(271) [ %79, %78 ], [ %74, %63 ], !dbg !929
    #dbg_assign(i1 poison, !399, !DIExpression(), !831, ptr %3, !DIExpression(), !826)
    #dbg_value(i32 0, !396, !DIExpression(), !826)
    #dbg_value(ptr @.str.5, !397, !DIExpression(), !826)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #5, !dbg !932
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #5, !dbg !933
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %84, i32 8, !dbg !934
    #dbg_value(ptr addrspace(271) %85, !403, !DIExpression(), !826)
  %86 = add nsw i32 %83, 1, !dbg !935
  %87 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.4, i32 noundef %86) #6, !dbg !936
  %88 = addrspacecast ptr addrspace(271) %85 to ptr, !dbg !937
  call void @Flash_FindLabel(ptr noundef %88, ptr noundef null, ptr noundef nonnull %3, ptr noundef nonnull %2) #6, !dbg !938
  call void @Flash_ClipGotoLabel(ptr noundef %88, ptr noundef nonnull %2, ptr noundef nonnull @.str.5) #6, !dbg !939
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #5, !dbg !940
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #5, !dbg !940
  call void @Snd_PlaySe(i32 noundef 1, i32 noundef 0) #6, !dbg !941
  br label %111, !dbg !942

89:                                               ; preds = %60
  %90 = getelementptr inbounds nuw i8, ptr %29, i64 396, !dbg !943
  %91 = load i32, ptr %90, align 4, !dbg !943
  %92 = and i32 %91, 512, !dbg !945
  %93 = icmp eq i32 %92, 0, !dbg !946
  br i1 %93, label %105, label %94, !dbg !947

94:                                               ; preds = %89
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 104, !dbg !948
  %96 = load i32, ptr addrspace(271) %95, align 4, !dbg !950
  switch i32 %96, label %103 [
    i32 0, label %98
    i32 1, label %97
  ], !dbg !951

97:                                               ; preds = %94
    #dbg_value(i32 -2, !824, !DIExpression(), !845)
  br label %98, !dbg !952

98:                                               ; preds = %94, %97
  %99 = phi i32 [ -2, %97 ], [ 1, %94 ]
  %100 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 100, !dbg !954
  %101 = load i32, ptr addrspace(271) %100, align 4, !dbg !954
  %102 = or i32 %101, 1, !dbg !954
  store i32 %102, ptr addrspace(271) %100, align 4, !dbg !954
  br label %103, !dbg !955

103:                                              ; preds = %98, %94
  %104 = phi i32 [ 0, %94 ], [ %99, %98 ], !dbg !845
    #dbg_value(i32 %104, !824, !DIExpression(), !845)
  tail call void @Dialog_PlayCursorPlate(i32 noundef 0, ptr noundef nonnull @.str.15) #7, !dbg !955
  tail call void @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #6, !dbg !956
  br label %111, !dbg !957

105:                                              ; preds = %89
  %106 = and i32 %91, 1024, !dbg !958
  %107 = icmp ne i32 %106, 0, !dbg !960
  %108 = icmp ne i32 %0, 0
  %109 = and i1 %108, %107, !dbg !961
  br i1 %109, label %110, label %111, !dbg !961

110:                                              ; preds = %105
  tail call void @Dialog_PlayCursorPlate(i32 noundef 0, ptr noundef nonnull @.str.14) #7, !dbg !962
    #dbg_value(i32 -1, !824, !DIExpression(), !845)
  tail call void @Snd_PlaySe(i32 noundef 1, i32 noundef 2) #6, !dbg !966
  br label %111, !dbg !967

111:                                              ; preds = %53, %103, %110, %105, %82, %21, %15, %1
  %112 = phi i32 [ 0, %1 ], [ 0, %15 ], [ 0, %21 ], [ 0, %53 ], [ 0, %82 ], [ %104, %103 ], [ -1, %110 ], [ 0, %105 ], !dbg !845
  ret i32 %112, !dbg !968
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Dialog_SetChoices(i32 noundef %0) local_unnamed_addr #4 !dbg !969 {
    #dbg_value(i32 %0, !971, !DIExpression(), !972)
  %2 = load ptr addrspace(271), ptr @gDialog, align 4, !dbg !973
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 132, !dbg !974
  store i32 %0, ptr addrspace(271) %3, align 4, !dbg !975
  ret void, !dbg !976
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Dialog_SetPort(i32 noundef %0) local_unnamed_addr #4 !dbg !977 {
    #dbg_value(i32 %0, !979, !DIExpression(), !980)
  %2 = load ptr addrspace(271), ptr @gDialog, align 4, !dbg !981
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 136, !dbg !982
  store i32 %0, ptr addrspace(271) %3, align 4, !dbg !983
  ret void, !dbg !984
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Dialog_SetLayout(i32 noundef %0) local_unnamed_addr #4 !dbg !985 {
    #dbg_value(i32 %0, !987, !DIExpression(), !988)
  %2 = load ptr addrspace(271), ptr @gDialog, align 4, !dbg !989
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 120, !dbg !990
  store i32 %0, ptr addrspace(271) %3, align 4, !dbg !991
  ret void, !dbg !992
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Dialog_SetMsgTable(ptr noundef %0) local_unnamed_addr #4 !dbg !993 {
    #dbg_value(ptr %0, !997, !DIExpression(), !998)
  %2 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !999
  %3 = load ptr addrspace(271), ptr @gDialog, align 4, !dbg !1000
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4, !dbg !1001
  store ptr addrspace(271) %2, ptr addrspace(271) %4, align 4, !dbg !1002
  ret void, !dbg !1003
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Dialog_SetMsg(i32 noundef %0) local_unnamed_addr #4 !dbg !1004 {
    #dbg_value(i32 %0, !1006, !DIExpression(), !1007)
  %2 = load ptr addrspace(271), ptr @gDialog, align 4, !dbg !1008
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 108, !dbg !1009
  store i32 %0, ptr addrspace(271) %3, align 4, !dbg !1010
  ret void, !dbg !1011
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Dialog_SetTitle(i32 noundef %0) local_unnamed_addr #4 !dbg !1012 {
    #dbg_value(i32 %0, !1014, !DIExpression(), !1015)
  %2 = load ptr addrspace(271), ptr @gDialog, align 4, !dbg !1016
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 124, !dbg !1017
  store i32 %0, ptr addrspace(271) %3, align 4, !dbg !1018
  ret void, !dbg !1019
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Dialog_SetCursor(i32 noundef %0) local_unnamed_addr #0 !dbg !1020 {
  %2 = alloca %struct.DialogFlashRef, align 4, !DIAssignID !1024
    #dbg_assign(i1 poison, !398, !DIExpression(), !1024, ptr %2, !DIExpression(), !1025)
  %3 = alloca [64 x i8], align 16, !DIAssignID !1027
  %4 = alloca %struct.DialogFlashRef, align 4, !DIAssignID !1028
    #dbg_assign(i1 poison, !398, !DIExpression(), !1028, ptr %4, !DIExpression(), !1029)
  %5 = alloca [64 x i8], align 16, !DIAssignID !1033
    #dbg_value(i32 %0, !1022, !DIExpression(), !1034)
  %6 = load ptr addrspace(271), ptr @gDialog, align 4, !dbg !1035
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 104, !dbg !1036
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !1037
    #dbg_value(i32 %8, !1023, !DIExpression(), !1034)
  %9 = xor i32 %8, %0, !dbg !1038
  %10 = icmp eq i32 %9, 1, !dbg !1038
  br i1 %10, label %11, label %17, !dbg !1039

11:                                               ; preds = %1
    #dbg_assign(i1 poison, !399, !DIExpression(), !1033, ptr %5, !DIExpression(), !1029)
    #dbg_value(i32 0, !396, !DIExpression(), !1029)
    #dbg_value(ptr @.str.14, !397, !DIExpression(), !1029)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #5, !dbg !1040
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #5, !dbg !1041
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 8, !dbg !1042
    #dbg_value(ptr addrspace(271) %12, !403, !DIExpression(), !1029)
  %13 = add nsw i32 %8, 1, !dbg !1043
  %14 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %5, ptr noundef nonnull @.str.4, i32 noundef %13) #6, !dbg !1044
  %15 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !1045
  call void @Flash_FindLabel(ptr noundef %15, ptr noundef null, ptr noundef nonnull %5, ptr noundef nonnull %4) #6, !dbg !1046
  call void @Flash_ClipGotoLabel(ptr noundef %15, ptr noundef nonnull %4, ptr noundef nonnull @.str.14) #6, !dbg !1047
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #5, !dbg !1048
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #5, !dbg !1048
  %16 = load ptr addrspace(271), ptr @gDialog, align 4, !dbg !1049
  br label %17, !dbg !1050

17:                                               ; preds = %1, %11
  %18 = phi ptr addrspace(271) [ %6, %1 ], [ %16, %11 ], !dbg !1049
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 112, !dbg !1051
  store i32 %0, ptr addrspace(271) %19, align 4, !dbg !1052
  %20 = load ptr addrspace(271), ptr @gDialog, align 4, !dbg !1053
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 104, !dbg !1054
  store i32 %0, ptr addrspace(271) %21, align 4, !dbg !1055
    #dbg_assign(i1 poison, !399, !DIExpression(), !1027, ptr %3, !DIExpression(), !1025)
    #dbg_value(i32 0, !396, !DIExpression(), !1025)
    #dbg_value(ptr @.str.5, !397, !DIExpression(), !1025)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #5, !dbg !1056
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #5, !dbg !1057
  %22 = load ptr addrspace(271), ptr @gDialog, align 4, !dbg !1058
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 8, !dbg !1059
    #dbg_value(ptr addrspace(271) %23, !403, !DIExpression(), !1025)
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 104, !dbg !1060
  %25 = load i32, ptr addrspace(271) %24, align 4, !dbg !1060
  %26 = add nsw i32 %25, 1, !dbg !1061
  %27 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.4, i32 noundef %26) #6, !dbg !1062
  %28 = addrspacecast ptr addrspace(271) %23 to ptr, !dbg !1063
  call void @Flash_FindLabel(ptr noundef %28, ptr noundef null, ptr noundef nonnull %3, ptr noundef nonnull %2) #6, !dbg !1064
  call void @Flash_ClipGotoLabel(ptr noundef %28, ptr noundef nonnull %2, ptr noundef nonnull @.str.5) #6, !dbg !1065
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #5, !dbg !1066
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #5, !dbg !1066
  ret void, !dbg !1067
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @Dialog_IsClosed() local_unnamed_addr #3 !dbg !1068 {
  %1 = load ptr addrspace(271), ptr @gDialog, align 4, !dbg !1069
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 100, !dbg !1070
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !1070
  %4 = lshr i32 %3, 1, !dbg !1071
  %5 = and i32 %4, 1, !dbg !1072
  ret i32 %5, !dbg !1073
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @Dialog_IsOpen() local_unnamed_addr #3 !dbg !1074 {
  %1 = load ptr addrspace(271), ptr @gDialog, align 4, !dbg !1075
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 16, !dbg !1076
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !1076
  %4 = lshr i32 %3, 1, !dbg !1077
  %5 = and i32 %4, 1, !dbg !1078
  ret i32 %5, !dbg !1079
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @Dialog_GetTitleTable() local_unnamed_addr #3 !dbg !1080 {
  %1 = load ptr addrspace(271), ptr @gDialog, align 4, !dbg !1083
  %2 = load ptr addrspace(271), ptr addrspace(271) %1, align 4, !dbg !1084
  %3 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !1085
  ret ptr %3, !dbg !1086
}

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { nounwind }
attributes #6 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #7 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!128, !129, !130, !131, !132, !133, !134}
!llvm.ident = !{!135}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "gDialog", scope: !2, file: !16, line: 23, type: !75, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C89, file: !3, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !25, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/tmp/bt3/src/sys/dialog.c", directory: "/tmp/bt3")
!4 = !{!5, !9, !10, !12, !14, !24}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !6, size: 32)
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !7, line: 16, baseType: !8)
!7 = !DIFile(filename: "port/include/port_compat.h", directory: "/tmp/bt3")
!8 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!9 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !10, size: 32)
!10 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !7, line: 14, baseType: !11)
!11 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!12 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !7, line: 18, baseType: !13)
!13 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!14 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !15, size: 32)
!15 = !DIDerivedType(tag: DW_TAG_typedef, name: "DialogResHdr", file: !16, line: 18, baseType: !17)
!16 = !DIFile(filename: "src/sys/dialog.c", directory: "/tmp/bt3")
!17 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "DialogResHdr", file: !16, line: 15, size: 160, elements: !18)
!18 = !{!19, !23}
!19 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !17, file: !16, line: 16, baseType: !20, size: 128)
!20 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 128, elements: !21)
!21 = !{!22}
!22 = !DISubrange(count: 16)
!23 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !17, file: !16, line: 17, baseType: !9, size: 32, offset: 128)
!24 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !12, size: 32)
!25 = !{!0, !26, !30, !32, !34, !36, !41, !46, !48, !50, !55, !57, !59, !61, !63, !65, !70}
!26 = !DIGlobalVariableExpression(var: !27, expr: !DIExpression())
!27 = distinct !DIGlobalVariable(scope: null, file: !16, line: 76, type: !28, isLocal: true, isDefinition: true)
!28 = !DICompositeType(tag: DW_TAG_array_type, baseType: !29, size: 128, elements: !21)
!29 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!30 = !DIGlobalVariableExpression(var: !31, expr: !DIExpression())
!31 = distinct !DIGlobalVariable(scope: null, file: !16, line: 79, type: !28, isLocal: true, isDefinition: true)
!32 = !DIGlobalVariableExpression(var: !33, expr: !DIExpression())
!33 = distinct !DIGlobalVariable(scope: null, file: !16, line: 151, type: !28, isLocal: true, isDefinition: true)
!34 = !DIGlobalVariableExpression(var: !35, expr: !DIExpression())
!35 = distinct !DIGlobalVariable(scope: null, file: !16, line: 186, type: !28, isLocal: true, isDefinition: true)
!36 = !DIGlobalVariableExpression(var: !37, expr: !DIExpression())
!37 = distinct !DIGlobalVariable(scope: null, file: !16, line: 231, type: !38, isLocal: true, isDefinition: true)
!38 = !DICompositeType(tag: DW_TAG_array_type, baseType: !29, size: 136, elements: !39)
!39 = !{!40}
!40 = !DISubrange(count: 17)
!41 = !DIGlobalVariableExpression(var: !42, expr: !DIExpression())
!42 = distinct !DIGlobalVariable(scope: null, file: !16, line: 296, type: !43, isLocal: true, isDefinition: true)
!43 = !DICompositeType(tag: DW_TAG_array_type, baseType: !29, size: 96, elements: !44)
!44 = !{!45}
!45 = !DISubrange(count: 12)
!46 = !DIGlobalVariableExpression(var: !47, expr: !DIExpression())
!47 = distinct !DIGlobalVariable(scope: null, file: !16, line: 313, type: !38, isLocal: true, isDefinition: true)
!48 = !DIGlobalVariableExpression(var: !49, expr: !DIExpression())
!49 = distinct !DIGlobalVariable(scope: null, file: !16, line: 315, type: !28, isLocal: true, isDefinition: true)
!50 = !DIGlobalVariableExpression(var: !51, expr: !DIExpression())
!51 = distinct !DIGlobalVariable(scope: null, file: !16, line: 347, type: !52, isLocal: true, isDefinition: true)
!52 = !DICompositeType(tag: DW_TAG_array_type, baseType: !29, size: 120, elements: !53)
!53 = !{!54}
!54 = !DISubrange(count: 15)
!55 = !DIGlobalVariableExpression(var: !56, expr: !DIExpression())
!56 = distinct !DIGlobalVariable(scope: null, file: !16, line: 350, type: !52, isLocal: true, isDefinition: true)
!57 = !DIGlobalVariableExpression(var: !58, expr: !DIExpression())
!58 = distinct !DIGlobalVariable(scope: null, file: !16, line: 363, type: !28, isLocal: true, isDefinition: true)
!59 = !DIGlobalVariableExpression(var: !60, expr: !DIExpression())
!60 = distinct !DIGlobalVariable(scope: null, file: !16, line: 366, type: !28, isLocal: true, isDefinition: true)
!61 = !DIGlobalVariableExpression(var: !62, expr: !DIExpression())
!62 = distinct !DIGlobalVariable(scope: null, file: !16, line: 376, type: !38, isLocal: true, isDefinition: true)
!63 = !DIGlobalVariableExpression(var: !64, expr: !DIExpression())
!64 = distinct !DIGlobalVariable(scope: null, file: !16, line: 379, type: !38, isLocal: true, isDefinition: true)
!65 = !DIGlobalVariableExpression(var: !66, expr: !DIExpression())
!66 = distinct !DIGlobalVariable(scope: null, file: !16, line: 405, type: !67, isLocal: true, isDefinition: true)
!67 = !DICompositeType(tag: DW_TAG_array_type, baseType: !29, size: 104, elements: !68)
!68 = !{!69}
!69 = !DISubrange(count: 13)
!70 = !DIGlobalVariableExpression(var: !71, expr: !DIExpression())
!71 = distinct !DIGlobalVariable(scope: null, file: !16, line: 431, type: !72, isLocal: true, isDefinition: true)
!72 = !DICompositeType(tag: DW_TAG_array_type, baseType: !29, size: 48, elements: !73)
!73 = !{!74}
!74 = !DISubrange(count: 6)
!75 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !76, size: 32)
!76 = !DIDerivedType(tag: DW_TAG_typedef, name: "Dialog", file: !77, line: 79, baseType: !78)
!77 = !DIFile(filename: "include/sys/dialog.h", directory: "/tmp/bt3")
!78 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Dialog", file: !77, line: 63, size: 1120, elements: !79)
!79 = !{!80, !81, !82, !100, !117, !118, !119, !120, !121, !122, !123, !124, !125, !126, !127}
!80 = !DIDerivedType(tag: DW_TAG_member, name: "titleTbl", scope: !78, file: !77, line: 64, baseType: !24, size: 32)
!81 = !DIDerivedType(tag: DW_TAG_member, name: "msgTbl", scope: !78, file: !77, line: 65, baseType: !24, size: 32, offset: 32)
!82 = !DIDerivedType(tag: DW_TAG_member, name: "flash", scope: !78, file: !77, line: 66, baseType: !83, size: 352, offset: 64)
!83 = !DICompositeType(tag: DW_TAG_array_type, baseType: !84, size: 352, elements: !98)
!84 = !DIDerivedType(tag: DW_TAG_typedef, name: "DialogFlash", file: !77, line: 24, baseType: !85)
!85 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "DialogFlash", file: !77, line: 20, size: 352, elements: !86)
!86 = !{!87, !93, !94}
!87 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !85, file: !77, line: 21, baseType: !88, size: 64)
!88 = !DICompositeType(tag: DW_TAG_array_type, baseType: !89, size: 64, elements: !91)
!89 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !7, line: 17, baseType: !90)
!90 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!91 = !{!92}
!92 = !DISubrange(count: 2)
!93 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !85, file: !77, line: 22, baseType: !89, size: 32, offset: 64)
!94 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !85, file: !77, line: 23, baseType: !95, size: 256, offset: 96)
!95 = !DICompositeType(tag: DW_TAG_array_type, baseType: !89, size: 256, elements: !96)
!96 = !{!97}
!97 = !DISubrange(count: 8)
!98 = !{!99}
!99 = !DISubrange(count: 1)
!100 = !DIDerivedType(tag: DW_TAG_member, name: "res", scope: !78, file: !77, line: 67, baseType: !101, size: 352, offset: 416)
!101 = !DIDerivedType(tag: DW_TAG_typedef, name: "DialogFlashRes", file: !77, line: 43, baseType: !102)
!102 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "DialogFlashRes", file: !77, line: 33, size: 352, elements: !103)
!103 = !{!104, !106, !107, !108, !112, !113, !114, !115, !116}
!104 = !DIDerivedType(tag: DW_TAG_member, name: "tex0", scope: !102, file: !77, line: 34, baseType: !105, size: 32)
!105 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!106 = !DIDerivedType(tag: DW_TAG_member, name: "tex1", scope: !102, file: !77, line: 35, baseType: !105, size: 32, offset: 32)
!107 = !DIDerivedType(tag: DW_TAG_member, name: "clut1", scope: !102, file: !77, line: 36, baseType: !105, size: 32, offset: 64)
!108 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !102, file: !77, line: 37, baseType: !109, size: 96, offset: 96)
!109 = !DICompositeType(tag: DW_TAG_array_type, baseType: !89, size: 96, elements: !110)
!110 = !{!111}
!111 = !DISubrange(count: 3)
!112 = !DIDerivedType(tag: DW_TAG_member, name: "tex2", scope: !102, file: !77, line: 38, baseType: !105, size: 32, offset: 192)
!113 = !DIDerivedType(tag: DW_TAG_member, name: "tex3", scope: !102, file: !77, line: 39, baseType: !105, size: 32, offset: 224)
!114 = !DIDerivedType(tag: DW_TAG_member, name: "clut2", scope: !102, file: !77, line: 40, baseType: !105, size: 32, offset: 256)
!115 = !DIDerivedType(tag: DW_TAG_member, name: "clut3", scope: !102, file: !77, line: 41, baseType: !105, size: 32, offset: 288)
!116 = !DIDerivedType(tag: DW_TAG_member, name: "unk28", scope: !102, file: !77, line: 42, baseType: !89, size: 32, offset: 320)
!117 = !DIDerivedType(tag: DW_TAG_member, name: "tex0", scope: !78, file: !77, line: 68, baseType: !105, size: 32, offset: 768)
!118 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !78, file: !77, line: 69, baseType: !89, size: 32, offset: 800)
!119 = !DIDerivedType(tag: DW_TAG_member, name: "cursor", scope: !78, file: !77, line: 70, baseType: !89, size: 32, offset: 832)
!120 = !DIDerivedType(tag: DW_TAG_member, name: "msgIdx", scope: !78, file: !77, line: 71, baseType: !89, size: 32, offset: 864)
!121 = !DIDerivedType(tag: DW_TAG_member, name: "defCursor", scope: !78, file: !77, line: 72, baseType: !89, size: 32, offset: 896)
!122 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !78, file: !77, line: 73, baseType: !89, size: 32, offset: 928)
!123 = !DIDerivedType(tag: DW_TAG_member, name: "layout", scope: !78, file: !77, line: 74, baseType: !89, size: 32, offset: 960)
!124 = !DIDerivedType(tag: DW_TAG_member, name: "titleIdx", scope: !78, file: !77, line: 75, baseType: !89, size: 32, offset: 992)
!125 = !DIDerivedType(tag: DW_TAG_member, name: "unk80", scope: !78, file: !77, line: 76, baseType: !89, size: 32, offset: 1024)
!126 = !DIDerivedType(tag: DW_TAG_member, name: "choices", scope: !78, file: !77, line: 77, baseType: !89, size: 32, offset: 1056)
!127 = !DIDerivedType(tag: DW_TAG_member, name: "port", scope: !78, file: !77, line: 78, baseType: !89, size: 32, offset: 1088)
!128 = !{i32 7, !"Dwarf Version", i32 4}
!129 = !{i32 2, !"Debug Info Version", i32 3}
!130 = !{i32 1, !"wchar_size", i32 2}
!131 = !{i32 8, !"PIC Level", i32 2}
!132 = !{i32 7, !"uwtable", i32 2}
!133 = !{i32 1, !"MaxTLSAlign", i32 65536}
!134 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!135 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!136 = distinct !DISubprogram(name: "Dialog_DrawText", scope: !16, file: !16, line: 58, type: !137, scopeLine: 58, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !139, keyInstructions: true)
!137 = !DISubroutineType(types: !138)
!138 = !{null}
!139 = !{!140, !146, !147, !148, !150, !151, !154}
!140 = !DILocalVariable(name: "ref", scope: !136, file: !16, line: 59, type: !141)
!141 = !DIDerivedType(tag: DW_TAG_typedef, name: "DialogFlashRef", file: !77, line: 30, baseType: !142)
!142 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "DialogFlashRef", file: !77, line: 27, size: 64, elements: !143)
!143 = !{!144, !145}
!144 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !142, file: !77, line: 28, baseType: !89, size: 32)
!145 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !142, file: !77, line: 29, baseType: !89, size: 32, offset: 32)
!146 = !DILocalVariable(name: "x", scope: !136, file: !16, line: 60, type: !89)
!147 = !DILocalVariable(name: "y", scope: !136, file: !16, line: 61, type: !89)
!148 = !DILocalVariable(name: "flash", scope: !136, file: !16, line: 62, type: !149)
!149 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !84, size: 32)
!150 = !DILocalVariable(name: "str", scope: !136, file: !16, line: 63, type: !5)
!151 = !DILocalVariable(name: "alpha", scope: !136, file: !16, line: 64, type: !152)
!152 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !7, line: 21, baseType: !153)
!153 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!154 = !DILocalVariable(name: "lines", scope: !136, file: !16, line: 65, type: !89)
!155 = distinct !DIAssignID()
!156 = !DILocation(line: 0, scope: !136)
!157 = distinct !DIAssignID()
!158 = distinct !DIAssignID()
!159 = !DILocation(line: 59, column: 5, scope: !136)
!160 = !DILocation(line: 60, column: 5, scope: !136)
!161 = !DILocation(line: 61, column: 5, scope: !136)
!162 = !DILocation(line: 67, column: 9, scope: !163)
!163 = distinct !DILexicalBlock(scope: !136, file: !16, line: 67, column: 9)
!164 = !DILocation(line: 67, column: 18, scope: !163)
!165 = !DILocation(line: 67, column: 25, scope: !163, atomGroup: 1, atomRank: 2)
!166 = !DILocation(line: 67, column: 25, scope: !163, atomGroup: 1, atomRank: 1)
!167 = !DILocation(line: 70, column: 18, scope: !168)
!168 = distinct !DILexicalBlock(scope: !136, file: !16, line: 70, column: 9)
!169 = !DILocation(line: 70, column: 25, scope: !168, atomGroup: 3, atomRank: 2)
!170 = !DILocation(line: 70, column: 25, scope: !168, atomGroup: 3, atomRank: 1)
!171 = !DILocation(line: 73, column: 22, scope: !136)
!172 = !DILocation(line: 74, column: 22, scope: !136)
!173 = !DILocation(line: 74, column: 22, scope: !136, atomGroup: 6, atomRank: 2)
!174 = !DILocation(line: 74, column: 5, scope: !136, atomGroup: 6, atomRank: 1)
!175 = !DILocation(line: 80, column: 9, scope: !176, atomGroup: 8, atomRank: 1)
!176 = distinct !DILexicalBlock(scope: !136, file: !16, line: 74, column: 28)
!177 = !DILocation(line: 0, scope: !176)
!178 = !DILocation(line: 82, column: 13, scope: !179)
!179 = distinct !DILexicalBlock(scope: !136, file: !16, line: 82, column: 9)
!180 = !DILocation(line: 82, column: 16, scope: !179, atomGroup: 9, atomRank: 2)
!181 = !DILocation(line: 82, column: 16, scope: !179, atomGroup: 9, atomRank: 1)
!182 = !DILocation(line: 85, column: 22, scope: !136)
!183 = !DILocation(line: 85, column: 5, scope: !136)
!184 = !DILocation(line: 86, column: 13, scope: !136, atomGroup: 11, atomRank: 2)
!185 = !DILocation(line: 87, column: 59, scope: !136)
!186 = !DILocation(line: 87, column: 68, scope: !136)
!187 = !DILocation(line: 87, column: 107, scope: !136)
!188 = !DILocation(line: 87, column: 79, scope: !136)
!189 = !DILocation(line: 87, column: 124, scope: !136)
!190 = !DILocation(line: 87, column: 76, scope: !136, atomGroup: 12, atomRank: 2)
!191 = !DILocation(line: 88, column: 29, scope: !136)
!192 = !DILocation(line: 88, column: 13, scope: !136, atomGroup: 13, atomRank: 2)
!193 = !DILocation(line: 89, column: 13, scope: !136)
!194 = !DILocation(line: 89, column: 22, scope: !136)
!195 = !DILocation(line: 89, column: 22, scope: !136, atomGroup: 14, atomRank: 2)
!196 = !DILocation(line: 89, column: 5, scope: !136, atomGroup: 14, atomRank: 1)
!197 = !DILocation(line: 91, column: 9, scope: !198, atomGroup: 15, atomRank: 1)
!198 = distinct !DILexicalBlock(scope: !136, file: !16, line: 89, column: 28)
!199 = !DILocation(line: 112, column: 9, scope: !198, atomGroup: 27, atomRank: 1)
!200 = distinct !DIAssignID()
!201 = !DILocation(line: 118, column: 13, scope: !202, atomGroup: 31, atomRank: 1)
!202 = distinct !DILexicalBlock(scope: !198, file: !16, line: 112, column: 24)
!203 = !DILocation(line: 0, scope: !198)
!204 = !DILocation(line: 124, column: 5, scope: !136)
!205 = !DILocation(line: 125, column: 5, scope: !136)
!206 = !DILocation(line: 126, column: 5, scope: !136)
!207 = !DILocation(line: 127, column: 57, scope: !136)
!208 = !DILocation(line: 127, column: 45, scope: !136)
!209 = !DILocation(line: 127, column: 41, scope: !136)
!210 = !DILocation(line: 127, column: 5, scope: !136)
!211 = !DILocation(line: 128, column: 5, scope: !136)
!212 = !DILocation(line: 129, column: 5, scope: !136)
!213 = !DILocation(line: 130, column: 38, scope: !136)
!214 = !DILocation(line: 130, column: 26, scope: !136)
!215 = !DILocation(line: 130, column: 55, scope: !136)
!216 = !DILocation(line: 130, column: 62, scope: !136)
!217 = !DILocation(line: 130, column: 5, scope: !136)
!218 = !DILocation(line: 131, column: 18, scope: !136)
!219 = !DILocation(line: 131, column: 21, scope: !136)
!220 = !DILocation(line: 131, column: 5, scope: !136)
!221 = !DILocation(line: 132, column: 5, scope: !136)
!222 = !DILocation(line: 133, column: 1, scope: !136)
!223 = !DILocation(line: 133, column: 1, scope: !136, atomGroup: 33, atomRank: 1)
!224 = !DISubprogram(name: "Flash_FindLabel", scope: !16, file: !16, line: 30, type: !225, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!225 = !DISubroutineType(types: !226)
!226 = !{null, !227, !228, !228, !229}
!227 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !84, size: 64)
!228 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !29, size: 64)
!229 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !141, size: 64)
!230 = !DISubprogram(name: "Flash_ClipGetPos", scope: !16, file: !16, line: 39, type: !231, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!231 = !DISubroutineType(types: !232)
!232 = !{null, !227, !229, !233, !233}
!233 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !89, size: 64)
!234 = !DISubprogram(name: "Flash_ClipGetAlpha", scope: !16, file: !16, line: 40, type: !235, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!235 = !DISubroutineType(types: !236)
!236 = !{!152, !227, !229}
!237 = !DISubprogram(name: "Font_CountLines", scope: !16, file: !16, line: 43, type: !238, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!238 = !DISubroutineType(types: !239)
!239 = !{!89, !240}
!240 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !6, size: 64)
!241 = !DISubprogram(name: "Font_PushStyle", scope: !16, file: !16, line: 45, type: !137, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!242 = !DISubprogram(name: "Font_SetAlign", scope: !16, file: !16, line: 48, type: !243, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!243 = !DISubroutineType(types: !244)
!244 = !{null, !89}
!245 = !DISubprogram(name: "Font_SetScaleXY", scope: !16, file: !16, line: 47, type: !246, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!246 = !DISubroutineType(types: !247)
!247 = !{null, !152, !152}
!248 = !DISubprogram(name: "Font_SetColorRGBA", scope: !16, file: !16, line: 52, type: !249, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!249 = !DISubroutineType(types: !250)
!250 = !{null, !89, !89, !89, !89}
!251 = !DISubprogram(name: "Font_SetShadowMode", scope: !16, file: !16, line: 49, type: !243, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!252 = !DISubprogram(name: "Font_SetShadowOffset", scope: !16, file: !16, line: 51, type: !253, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!253 = !DISubroutineType(types: !254)
!254 = !{null, !89, !89}
!255 = !DISubprogram(name: "Font_SetShadowColor", scope: !16, file: !16, line: 50, type: !256, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!256 = !DISubroutineType(types: !257)
!257 = !{null, !12}
!258 = !DISubprogram(name: "Font_PrintAt", scope: !16, file: !16, line: 44, type: !259, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!259 = !DISubroutineType(types: !260)
!260 = !{null, !89, !89, !240}
!261 = !DISubprogram(name: "Font_PopStyle", scope: !16, file: !16, line: 46, type: !137, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!262 = distinct !DISubprogram(name: "Dialog_DrawTitle", scope: !16, file: !16, line: 136, type: !137, scopeLine: 136, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !263, keyInstructions: true)
!263 = !{!264, !265, !266, !267, !268, !269}
!264 = !DILocalVariable(name: "ref", scope: !262, file: !16, line: 137, type: !141)
!265 = !DILocalVariable(name: "x", scope: !262, file: !16, line: 138, type: !89)
!266 = !DILocalVariable(name: "y", scope: !262, file: !16, line: 139, type: !89)
!267 = !DILocalVariable(name: "flash", scope: !262, file: !16, line: 140, type: !149)
!268 = !DILocalVariable(name: "str", scope: !262, file: !16, line: 141, type: !5)
!269 = !DILocalVariable(name: "alpha", scope: !262, file: !16, line: 142, type: !152)
!270 = distinct !DIAssignID()
!271 = !DILocation(line: 0, scope: !262)
!272 = distinct !DIAssignID()
!273 = distinct !DIAssignID()
!274 = !DILocation(line: 137, column: 5, scope: !262)
!275 = !DILocation(line: 138, column: 5, scope: !262)
!276 = !DILocation(line: 139, column: 5, scope: !262)
!277 = !DILocation(line: 144, column: 9, scope: !278)
!278 = distinct !DILexicalBlock(scope: !262, file: !16, line: 144, column: 9)
!279 = !DILocation(line: 144, column: 18, scope: !278)
!280 = !DILocation(line: 144, column: 27, scope: !278, atomGroup: 1, atomRank: 2)
!281 = !DILocation(line: 144, column: 27, scope: !278, atomGroup: 1, atomRank: 1)
!282 = !DILocation(line: 147, column: 18, scope: !283)
!283 = distinct !DILexicalBlock(scope: !262, file: !16, line: 147, column: 9)
!284 = !DILocation(line: 147, column: 27, scope: !283, atomGroup: 3, atomRank: 2)
!285 = !DILocation(line: 147, column: 27, scope: !283, atomGroup: 3, atomRank: 1)
!286 = !DILocation(line: 150, column: 22, scope: !262)
!287 = !DILocation(line: 151, column: 21, scope: !262)
!288 = !DILocation(line: 151, column: 5, scope: !262)
!289 = !DILocation(line: 152, column: 13, scope: !290)
!290 = distinct !DILexicalBlock(scope: !262, file: !16, line: 152, column: 9)
!291 = !DILocation(line: 152, column: 16, scope: !290, atomGroup: 6, atomRank: 2)
!292 = !DILocation(line: 152, column: 16, scope: !290, atomGroup: 6, atomRank: 1)
!293 = !DILocation(line: 155, column: 5, scope: !262)
!294 = !DILocation(line: 156, column: 13, scope: !262, atomGroup: 8, atomRank: 2)
!295 = !DILocation(line: 157, column: 59, scope: !262)
!296 = !DILocation(line: 157, column: 68, scope: !262)
!297 = !DILocation(line: 157, column: 111, scope: !262)
!298 = !DILocation(line: 157, column: 81, scope: !262)
!299 = !DILocation(line: 157, column: 130, scope: !262)
!300 = !DILocation(line: 157, column: 78, scope: !262, atomGroup: 9, atomRank: 2)
!301 = !DILocation(line: 158, column: 5, scope: !262)
!302 = !DILocation(line: 159, column: 5, scope: !262)
!303 = !DILocation(line: 160, column: 5, scope: !262)
!304 = !DILocation(line: 161, column: 57, scope: !262)
!305 = !DILocation(line: 161, column: 45, scope: !262)
!306 = !DILocation(line: 161, column: 41, scope: !262)
!307 = !DILocation(line: 161, column: 5, scope: !262)
!308 = !DILocation(line: 162, column: 5, scope: !262)
!309 = !DILocation(line: 163, column: 5, scope: !262)
!310 = !DILocation(line: 164, column: 38, scope: !262)
!311 = !DILocation(line: 164, column: 26, scope: !262)
!312 = !DILocation(line: 164, column: 55, scope: !262)
!313 = !DILocation(line: 164, column: 62, scope: !262)
!314 = !DILocation(line: 164, column: 5, scope: !262)
!315 = !DILocation(line: 165, column: 18, scope: !262)
!316 = !DILocation(line: 165, column: 21, scope: !262)
!317 = !DILocation(line: 165, column: 24, scope: !262)
!318 = !DILocation(line: 165, column: 5, scope: !262)
!319 = !DILocation(line: 166, column: 5, scope: !262)
!320 = !DILocation(line: 167, column: 1, scope: !262)
!321 = !DILocation(line: 167, column: 1, scope: !262, atomGroup: 10, atomRank: 1)
!322 = distinct !DISubprogram(name: "Dialog_DrawBody", scope: !16, file: !16, line: 170, type: !137, scopeLine: 170, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !323, keyInstructions: true)
!323 = !{!324, !325, !326, !327, !328, !329, !330}
!324 = !DILocalVariable(name: "ref", scope: !322, file: !16, line: 171, type: !141)
!325 = !DILocalVariable(name: "x", scope: !322, file: !16, line: 172, type: !89)
!326 = !DILocalVariable(name: "y", scope: !322, file: !16, line: 173, type: !89)
!327 = !DILocalVariable(name: "flash", scope: !322, file: !16, line: 174, type: !149)
!328 = !DILocalVariable(name: "str", scope: !322, file: !16, line: 175, type: !5)
!329 = !DILocalVariable(name: "alpha", scope: !322, file: !16, line: 176, type: !152)
!330 = !DILocalVariable(name: "scale", scope: !322, file: !16, line: 177, type: !152)
!331 = distinct !DIAssignID()
!332 = !DILocation(line: 0, scope: !322)
!333 = distinct !DIAssignID()
!334 = distinct !DIAssignID()
!335 = !DILocation(line: 171, column: 5, scope: !322)
!336 = !DILocation(line: 172, column: 5, scope: !322)
!337 = !DILocation(line: 173, column: 5, scope: !322)
!338 = !DILocation(line: 179, column: 9, scope: !339)
!339 = distinct !DILexicalBlock(scope: !322, file: !16, line: 179, column: 9)
!340 = !DILocation(line: 179, column: 18, scope: !339)
!341 = !DILocation(line: 179, column: 27, scope: !339, atomGroup: 1, atomRank: 2)
!342 = !DILocation(line: 179, column: 27, scope: !339, atomGroup: 1, atomRank: 1)
!343 = !DILocation(line: 182, column: 18, scope: !344)
!344 = distinct !DILexicalBlock(scope: !322, file: !16, line: 182, column: 9)
!345 = !DILocation(line: 182, column: 25, scope: !344, atomGroup: 3, atomRank: 2)
!346 = !DILocation(line: 182, column: 25, scope: !344, atomGroup: 3, atomRank: 1)
!347 = !DILocation(line: 185, column: 22, scope: !322)
!348 = !DILocation(line: 186, column: 21, scope: !322)
!349 = !DILocation(line: 186, column: 5, scope: !322)
!350 = !DILocation(line: 187, column: 13, scope: !351)
!351 = distinct !DILexicalBlock(scope: !322, file: !16, line: 187, column: 9)
!352 = !DILocation(line: 187, column: 16, scope: !351, atomGroup: 6, atomRank: 2)
!353 = !DILocation(line: 187, column: 16, scope: !351, atomGroup: 6, atomRank: 1)
!354 = !DILocation(line: 190, column: 5, scope: !322)
!355 = !DILocation(line: 191, column: 13, scope: !322, atomGroup: 8, atomRank: 2)
!356 = !DILocation(line: 192, column: 59, scope: !322)
!357 = !DILocation(line: 192, column: 68, scope: !322)
!358 = !DILocation(line: 192, column: 111, scope: !322)
!359 = !DILocation(line: 192, column: 81, scope: !322)
!360 = !DILocation(line: 192, column: 128, scope: !322)
!361 = !DILocation(line: 192, column: 78, scope: !322, atomGroup: 9, atomRank: 2)
!362 = !DILocation(line: 193, column: 29, scope: !322)
!363 = !DILocation(line: 193, column: 13, scope: !322, atomGroup: 10, atomRank: 2)
!364 = !DILocation(line: 193, column: 5, scope: !322, atomGroup: 10, atomRank: 1)
!365 = !DILocation(line: 0, scope: !366)
!366 = distinct !DILexicalBlock(scope: !322, file: !16, line: 193, column: 35)
!367 = distinct !DIAssignID()
!368 = !DILocation(line: 213, column: 5, scope: !322)
!369 = !DILocation(line: 214, column: 5, scope: !322)
!370 = !DILocation(line: 215, column: 5, scope: !322)
!371 = !DILocation(line: 216, column: 5, scope: !322)
!372 = !DILocation(line: 217, column: 57, scope: !322)
!373 = !DILocation(line: 217, column: 45, scope: !322)
!374 = !DILocation(line: 217, column: 41, scope: !322)
!375 = !DILocation(line: 217, column: 5, scope: !322)
!376 = !DILocation(line: 218, column: 5, scope: !322)
!377 = !DILocation(line: 219, column: 5, scope: !322)
!378 = !DILocation(line: 220, column: 38, scope: !322)
!379 = !DILocation(line: 220, column: 26, scope: !322)
!380 = !DILocation(line: 220, column: 55, scope: !322)
!381 = !DILocation(line: 220, column: 62, scope: !322)
!382 = !DILocation(line: 220, column: 5, scope: !322)
!383 = !DILocation(line: 221, column: 18, scope: !322)
!384 = !DILocation(line: 221, column: 21, scope: !322)
!385 = !DILocation(line: 221, column: 5, scope: !322)
!386 = !DILocation(line: 222, column: 5, scope: !322)
!387 = !DILocation(line: 223, column: 1, scope: !322)
!388 = !DILocation(line: 223, column: 1, scope: !322, atomGroup: 22, atomRank: 1)
!389 = !DISubprogram(name: "Font_GetWidth", scope: !16, file: !16, line: 42, type: !238, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!390 = distinct !DISubprogram(name: "Dialog_PlayCursorPlate", scope: !16, file: !16, line: 226, type: !391, scopeLine: 226, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !395, keyInstructions: true)
!391 = !DISubroutineType(types: !392)
!392 = !{null, !89, !393}
!393 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !394, size: 64)
!394 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !29)
!395 = !{!396, !397, !398, !399, !403}
!396 = !DILocalVariable(name: "flash", arg: 1, scope: !390, file: !16, line: 226, type: !89)
!397 = !DILocalVariable(name: "label", arg: 2, scope: !390, file: !16, line: 226, type: !393)
!398 = !DILocalVariable(name: "ref", scope: !390, file: !16, line: 227, type: !141)
!399 = !DILocalVariable(name: "name", scope: !390, file: !16, line: 228, type: !400)
!400 = !DICompositeType(tag: DW_TAG_array_type, baseType: !29, size: 512, elements: !401)
!401 = !{!402}
!402 = !DISubrange(count: 64)
!403 = !DILocalVariable(name: "obj", scope: !390, file: !16, line: 229, type: !149)
!404 = distinct !DIAssignID()
!405 = !DILocation(line: 0, scope: !390)
!406 = distinct !DIAssignID()
!407 = !DILocation(line: 227, column: 5, scope: !390)
!408 = !DILocation(line: 228, column: 5, scope: !390)
!409 = !DILocation(line: 229, column: 41, scope: !390)
!410 = !DILocation(line: 229, column: 50, scope: !390)
!411 = !DILocation(line: 229, column: 41, scope: !390, atomGroup: 1, atomRank: 2)
!412 = !DILocation(line: 231, column: 48, scope: !390)
!413 = !DILocation(line: 231, column: 55, scope: !390)
!414 = !DILocation(line: 231, column: 5, scope: !390)
!415 = !DILocation(line: 232, column: 21, scope: !390)
!416 = !DILocation(line: 232, column: 5, scope: !390)
!417 = !DILocation(line: 233, column: 5, scope: !390)
!418 = !DILocation(line: 234, column: 1, scope: !390)
!419 = !DILocation(line: 234, column: 1, scope: !390, atomGroup: 2, atomRank: 1)
!420 = !DISubprogram(name: "sprintf", scope: !16, file: !16, line: 26, type: !421, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!421 = !DISubroutineType(types: !422)
!422 = !{!89, !228, !393, null}
!423 = !DISubprogram(name: "Flash_ClipGotoLabel", scope: !16, file: !16, line: 36, type: !424, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!424 = !DISubroutineType(types: !425)
!425 = !{null, !227, !229, !393}
!426 = distinct !DISubprogram(name: "Dialog_Init", scope: !16, file: !16, line: 237, type: !427, scopeLine: 237, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !430, keyInstructions: true)
!427 = !DISubroutineType(types: !428)
!428 = !{null, !429, !429, !89}
!429 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !12, size: 64)
!430 = !{!431, !432, !433, !434}
!431 = !DILocalVariable(name: "file", arg: 1, scope: !426, file: !16, line: 237, type: !429)
!432 = !DILocalVariable(name: "msgTbl", arg: 2, scope: !426, file: !16, line: 237, type: !429)
!433 = !DILocalVariable(name: "size", arg: 3, scope: !426, file: !16, line: 237, type: !89)
!434 = !DILocalVariable(name: "hdr", scope: !426, file: !16, line: 238, type: !14)
!435 = distinct !DIAssignID()
!436 = !DILocation(line: 0, scope: !426)
!437 = !DILocation(line: 238, column: 5, scope: !426)
!438 = distinct !DIAssignID()
!439 = !DILocation(line: 240, column: 15, scope: !426, atomGroup: 2, atomRank: 3)
!440 = !DILocation(line: 240, column: 15, scope: !426, atomGroup: 2, atomRank: 2)
!441 = !DILocation(line: 240, column: 13, scope: !426, atomGroup: 2, atomRank: 1)
!442 = !DILocation(line: 241, column: 5, scope: !426)
!443 = !DILocation(line: 242, column: 45, scope: !426)
!444 = !DILocation(line: 242, column: 77, scope: !426)
!445 = !DILocation(line: 242, column: 91, scope: !426)
!446 = !DILocation(line: 242, column: 74, scope: !426, atomGroup: 3, atomRank: 2)
!447 = !DILocation(line: 242, column: 9, scope: !426, atomGroup: 3, atomRank: 1)
!448 = distinct !DIAssignID()
!449 = !DILocation(line: 243, column: 31, scope: !426)
!450 = !DILocation(line: 243, column: 5, scope: !426)
!451 = !DILocation(line: 244, column: 25, scope: !426)
!452 = !DILocation(line: 244, column: 30, scope: !426)
!453 = !DILocation(line: 244, column: 30, scope: !426, atomGroup: 4, atomRank: 2)
!454 = !DILocation(line: 244, column: 5, scope: !426)
!455 = !DILocation(line: 244, column: 14, scope: !426)
!456 = !DILocation(line: 244, column: 23, scope: !426, atomGroup: 4, atomRank: 1)
!457 = !DILocation(line: 245, column: 21, scope: !426)
!458 = !DILocation(line: 245, column: 26, scope: !426)
!459 = !DILocation(line: 245, column: 26, scope: !426, atomGroup: 5, atomRank: 2)
!460 = !DILocation(line: 245, column: 5, scope: !426)
!461 = !DILocation(line: 245, column: 14, scope: !426)
!462 = !DILocation(line: 245, column: 19, scope: !426, atomGroup: 5, atomRank: 1)
!463 = !DILocation(line: 246, column: 77, scope: !426)
!464 = !DILocation(line: 246, column: 91, scope: !426)
!465 = !DILocation(line: 246, column: 74, scope: !426, atomGroup: 6, atomRank: 2)
!466 = !DILocation(line: 246, column: 9, scope: !426, atomGroup: 6, atomRank: 1)
!467 = distinct !DIAssignID()
!468 = !DILocation(line: 247, column: 31, scope: !426)
!469 = !DILocation(line: 247, column: 5, scope: !426)
!470 = !DILocation(line: 248, column: 25, scope: !426)
!471 = !DILocation(line: 248, column: 30, scope: !426)
!472 = !DILocation(line: 248, column: 30, scope: !426, atomGroup: 7, atomRank: 2)
!473 = !DILocation(line: 248, column: 5, scope: !426)
!474 = !DILocation(line: 248, column: 18, scope: !426)
!475 = !DILocation(line: 248, column: 23, scope: !426, atomGroup: 7, atomRank: 1)
!476 = !DILocation(line: 249, column: 26, scope: !426)
!477 = !DILocation(line: 249, column: 31, scope: !426)
!478 = !DILocation(line: 249, column: 36, scope: !426, atomGroup: 8, atomRank: 2)
!479 = !DILocation(line: 249, column: 5, scope: !426)
!480 = !DILocation(line: 249, column: 18, scope: !426)
!481 = !DILocation(line: 249, column: 24, scope: !426, atomGroup: 8, atomRank: 1)
!482 = !DILocation(line: 250, column: 77, scope: !426)
!483 = !DILocation(line: 250, column: 91, scope: !426)
!484 = !DILocation(line: 250, column: 74, scope: !426, atomGroup: 9, atomRank: 2)
!485 = !DILocation(line: 250, column: 9, scope: !426, atomGroup: 9, atomRank: 1)
!486 = distinct !DIAssignID()
!487 = !DILocation(line: 251, column: 31, scope: !426)
!488 = !DILocation(line: 251, column: 5, scope: !426)
!489 = !DILocation(line: 252, column: 25, scope: !426)
!490 = !DILocation(line: 252, column: 30, scope: !426)
!491 = !DILocation(line: 252, column: 30, scope: !426, atomGroup: 10, atomRank: 2)
!492 = !DILocation(line: 252, column: 5, scope: !426)
!493 = !DILocation(line: 252, column: 18, scope: !426)
!494 = !DILocation(line: 252, column: 23, scope: !426, atomGroup: 10, atomRank: 1)
!495 = !DILocation(line: 253, column: 26, scope: !426)
!496 = !DILocation(line: 253, column: 31, scope: !426)
!497 = !DILocation(line: 253, column: 36, scope: !426, atomGroup: 11, atomRank: 2)
!498 = !DILocation(line: 253, column: 5, scope: !426)
!499 = !DILocation(line: 253, column: 18, scope: !426)
!500 = !DILocation(line: 253, column: 24, scope: !426, atomGroup: 11, atomRank: 1)
!501 = !DILocation(line: 254, column: 77, scope: !426)
!502 = !DILocation(line: 254, column: 91, scope: !426)
!503 = !DILocation(line: 254, column: 74, scope: !426, atomGroup: 12, atomRank: 2)
!504 = !DILocation(line: 254, column: 9, scope: !426, atomGroup: 12, atomRank: 1)
!505 = distinct !DIAssignID()
!506 = !DILocation(line: 255, column: 31, scope: !426)
!507 = !DILocation(line: 255, column: 5, scope: !426)
!508 = !DILocation(line: 256, column: 25, scope: !426)
!509 = !DILocation(line: 256, column: 30, scope: !426)
!510 = !DILocation(line: 256, column: 30, scope: !426, atomGroup: 13, atomRank: 2)
!511 = !DILocation(line: 256, column: 5, scope: !426)
!512 = !DILocation(line: 256, column: 18, scope: !426)
!513 = !DILocation(line: 256, column: 23, scope: !426, atomGroup: 13, atomRank: 1)
!514 = !DILocation(line: 257, column: 26, scope: !426)
!515 = !DILocation(line: 257, column: 31, scope: !426)
!516 = !DILocation(line: 257, column: 36, scope: !426, atomGroup: 14, atomRank: 2)
!517 = !DILocation(line: 257, column: 5, scope: !426)
!518 = !DILocation(line: 257, column: 18, scope: !426)
!519 = !DILocation(line: 257, column: 24, scope: !426, atomGroup: 14, atomRank: 1)
!520 = !DILocation(line: 258, column: 18, scope: !426)
!521 = !DILocation(line: 258, column: 27, scope: !426)
!522 = !DILocation(line: 258, column: 100, scope: !426)
!523 = !DILocation(line: 258, column: 114, scope: !426)
!524 = !DILocation(line: 258, column: 97, scope: !426)
!525 = !DILocation(line: 258, column: 34, scope: !426)
!526 = !DILocation(line: 258, column: 132, scope: !426)
!527 = !DILocation(line: 258, column: 122, scope: !426)
!528 = !DILocation(line: 258, column: 5, scope: !426)
!529 = !DILocation(line: 259, column: 16, scope: !426)
!530 = !DILocation(line: 259, column: 25, scope: !426)
!531 = !DILocation(line: 259, column: 5, scope: !426)
!532 = !DILocation(line: 260, column: 114, scope: !426)
!533 = !DILocation(line: 260, column: 128, scope: !426)
!534 = !DILocation(line: 260, column: 111, scope: !426, atomGroup: 15, atomRank: 2)
!535 = !DILocation(line: 260, column: 5, scope: !426)
!536 = !DILocation(line: 260, column: 23, scope: !426, atomGroup: 15, atomRank: 1)
!537 = !DILocation(line: 261, column: 23, scope: !426, atomGroup: 16, atomRank: 2)
!538 = !DILocation(line: 261, column: 5, scope: !426)
!539 = !DILocation(line: 261, column: 14, scope: !426)
!540 = !DILocation(line: 261, column: 21, scope: !426, atomGroup: 16, atomRank: 1)
!541 = !DILocation(line: 262, column: 5, scope: !426)
!542 = !DILocation(line: 262, column: 14, scope: !426)
!543 = !DILocation(line: 262, column: 21, scope: !426, atomGroup: 17, atomRank: 1)
!544 = !DILocation(line: 263, column: 5, scope: !426)
!545 = !DILocation(line: 263, column: 14, scope: !426)
!546 = !DILocation(line: 263, column: 23, scope: !426, atomGroup: 18, atomRank: 1)
!547 = !DILocation(line: 264, column: 5, scope: !426)
!548 = !DILocation(line: 264, column: 14, scope: !426)
!549 = !DILocation(line: 264, column: 19, scope: !426, atomGroup: 19, atomRank: 1)
!550 = !DILocation(line: 265, column: 5, scope: !426)
!551 = !DILocation(line: 265, column: 14, scope: !426)
!552 = !DILocation(line: 265, column: 19, scope: !426, atomGroup: 20, atomRank: 1)
!553 = !DILocation(line: 266, column: 1, scope: !426)
!554 = !DILocation(line: 266, column: 1, scope: !426, atomGroup: 21, atomRank: 1)
!555 = !DISubprogram(name: "Heap_Alloc", scope: !556, file: !556, line: 23, type: !557, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!556 = !DIFile(filename: "include/sys/heap.h", directory: "/tmp/bt3")
!557 = !DISubroutineType(types: !558)
!558 = !{!559, !89, !12, !89, !89}
!559 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!560 = !DISubprogram(name: "memset", scope: !16, file: !16, line: 25, type: !561, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!561 = !DISubroutineType(types: !562)
!562 = !{!559, !559, !89, !12}
!563 = !DISubprogram(name: "Res_RelocateOffsets", scope: !16, file: !16, line: 28, type: !564, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!564 = !DISubroutineType(types: !565)
!565 = !{null, !559, !559, !559}
!566 = !DISubprogram(name: "Flash_Create", scope: !16, file: !16, line: 29, type: !567, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!567 = !DISubroutineType(types: !568)
!568 = !{null, !227, !559, !569}
!569 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !101, size: 64)
!570 = !DISubprogram(name: "Flash_Play", scope: !16, file: !16, line: 34, type: !571, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!571 = !DISubroutineType(types: !572)
!572 = !{null, !227, !89}
!573 = distinct !DISubprogram(name: "Dialog_Term", scope: !16, file: !16, line: 269, type: !137, scopeLine: 269, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!574 = !DILocation(line: 270, column: 19, scope: !573)
!575 = !DILocation(line: 270, column: 28, scope: !573)
!576 = !DILocation(line: 270, column: 5, scope: !573)
!577 = !DILocation(line: 271, column: 9, scope: !578)
!578 = distinct !DILexicalBlock(scope: !573, file: !16, line: 271, column: 9)
!579 = !DILocation(line: 271, column: 17, scope: !578, atomGroup: 1, atomRank: 2)
!580 = !DILocation(line: 271, column: 17, scope: !578, atomGroup: 1, atomRank: 1)
!581 = !DILocation(line: 272, column: 19, scope: !582)
!582 = distinct !DILexicalBlock(scope: !578, file: !16, line: 271, column: 23)
!583 = !DILocation(line: 272, column: 9, scope: !582)
!584 = !DILocation(line: 273, column: 17, scope: !582, atomGroup: 2, atomRank: 1)
!585 = !DILocation(line: 274, column: 5, scope: !582)
!586 = !DILocation(line: 275, column: 1, scope: !573, atomGroup: 3, atomRank: 1)
!587 = !DISubprogram(name: "Flash_Destroy", scope: !16, file: !16, line: 31, type: !588, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!588 = !DISubroutineType(types: !589)
!589 = !{null, !227}
!590 = !DISubprogram(name: "Heap_Free", scope: !556, file: !556, line: 24, type: !591, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!591 = !DISubroutineType(types: !592)
!592 = !{null, !559}
!593 = distinct !DISubprogram(name: "Port_SimDialogCursor", scope: !16, file: !16, line: 280, type: !594, scopeLine: 280, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!594 = !DISubroutineType(types: !595)
!595 = !{!89}
!596 = !DILocation(line: 280, column: 41, scope: !593)
!597 = !DILocation(line: 280, column: 50, scope: !593)
!598 = !DILocation(line: 280, column: 50, scope: !593, atomGroup: 1, atomRank: 2)
!599 = !DILocation(line: 280, column: 34, scope: !593, atomGroup: 1, atomRank: 1)
!600 = distinct !DISubprogram(name: "Dialog_Draw", scope: !16, file: !16, line: 283, type: !243, scopeLine: 283, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !601, keyInstructions: true)
!601 = !{!602, !603, !604, !612, !613, !614, !615}
!602 = !DILocalVariable(name: "visible", arg: 1, scope: !600, file: !16, line: 283, type: !89)
!603 = !DILocalVariable(name: "ref", scope: !600, file: !16, line: 284, type: !141)
!604 = !DILocalVariable(name: "rect", scope: !600, file: !16, line: 285, type: !605)
!605 = !DIDerivedType(tag: DW_TAG_typedef, name: "DialogRect", file: !16, line: 13, baseType: !606)
!606 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "DialogRect", file: !16, line: 11, size: 128, elements: !607)
!607 = !{!608, !609, !610, !611}
!608 = !DIDerivedType(tag: DW_TAG_member, name: "x0", scope: !606, file: !16, line: 12, baseType: !89, size: 32)
!609 = !DIDerivedType(tag: DW_TAG_member, name: "y0", scope: !606, file: !16, line: 12, baseType: !89, size: 32, offset: 32)
!610 = !DIDerivedType(tag: DW_TAG_member, name: "x1", scope: !606, file: !16, line: 12, baseType: !89, size: 32, offset: 64)
!611 = !DIDerivedType(tag: DW_TAG_member, name: "y1", scope: !606, file: !16, line: 12, baseType: !89, size: 32, offset: 96)
!612 = !DILocalVariable(name: "unused", scope: !600, file: !16, line: 286, type: !605)
!613 = !DILocalVariable(name: "name", scope: !600, file: !16, line: 287, type: !400)
!614 = !DILocalVariable(name: "flash", scope: !600, file: !16, line: 288, type: !149)
!615 = !DILocalVariable(name: "i", scope: !600, file: !16, line: 289, type: !89)
!616 = distinct !DIAssignID()
!617 = !DILocation(line: 0, scope: !390, inlinedAt: !618)
!618 = distinct !DILocation(line: 296, column: 9, scope: !619)
!619 = distinct !DILexicalBlock(scope: !620, file: !16, line: 295, column: 68)
!620 = distinct !DILexicalBlock(scope: !600, file: !16, line: 295, column: 9)
!621 = distinct !DIAssignID()
!622 = distinct !DIAssignID()
!623 = !DILocation(line: 0, scope: !600)
!624 = distinct !DIAssignID()
!625 = distinct !DIAssignID()
!626 = !DILocation(line: 284, column: 5, scope: !600)
!627 = !DILocation(line: 285, column: 5, scope: !600)
!628 = !DILocation(line: 287, column: 5, scope: !600)
!629 = !DILocation(line: 291, column: 19, scope: !600)
!630 = !DILocation(line: 291, column: 28, scope: !600)
!631 = !DILocation(line: 291, column: 5, scope: !600)
!632 = !DILocation(line: 292, column: 10, scope: !633)
!633 = distinct !DILexicalBlock(scope: !600, file: !16, line: 292, column: 9)
!634 = !DILocation(line: 292, column: 19, scope: !633)
!635 = !DILocation(line: 292, column: 25, scope: !633)
!636 = !DILocation(line: 292, column: 25, scope: !633, atomGroup: 1, atomRank: 2)
!637 = !DILocation(line: 292, column: 33, scope: !633, atomGroup: 1, atomRank: 1)
!638 = !DILocation(line: 292, column: 55, scope: !633)
!639 = !DILocation(line: 292, column: 61, scope: !633)
!640 = !DILocation(line: 292, column: 61, scope: !633, atomGroup: 2, atomRank: 2)
!641 = !DILocation(line: 292, column: 33, scope: !633, atomGroup: 2, atomRank: 1)
!642 = !DILocation(line: 293, column: 24, scope: !643, atomGroup: 3, atomRank: 2)
!643 = distinct !DILexicalBlock(scope: !633, file: !16, line: 292, column: 67)
!644 = !DILocation(line: 293, column: 24, scope: !643, atomGroup: 3, atomRank: 1)
!645 = !DILocation(line: 295, column: 11, scope: !620)
!646 = !DILocation(line: 295, column: 20, scope: !620)
!647 = !DILocation(line: 294, column: 5, scope: !643)
!648 = !DILocation(line: 295, column: 26, scope: !620)
!649 = !DILocation(line: 295, column: 26, scope: !620, atomGroup: 4, atomRank: 2)
!650 = !DILocation(line: 295, column: 34, scope: !620, atomGroup: 4, atomRank: 1)
!651 = !DILocation(line: 295, column: 56, scope: !620)
!652 = !DILocation(line: 295, column: 62, scope: !620)
!653 = !DILocation(line: 295, column: 62, scope: !620, atomGroup: 5, atomRank: 2)
!654 = !DILocation(line: 295, column: 34, scope: !620, atomGroup: 5, atomRank: 1)
!655 = !DILocation(line: 227, column: 5, scope: !390, inlinedAt: !618)
!656 = !DILocation(line: 228, column: 5, scope: !390, inlinedAt: !618)
!657 = !DILocation(line: 229, column: 50, scope: !390, inlinedAt: !618)
!658 = !DILocation(line: 231, column: 48, scope: !390, inlinedAt: !618)
!659 = !DILocation(line: 231, column: 55, scope: !390, inlinedAt: !618)
!660 = !DILocation(line: 231, column: 5, scope: !390, inlinedAt: !618)
!661 = !DILocation(line: 232, column: 21, scope: !390, inlinedAt: !618)
!662 = !DILocation(line: 232, column: 5, scope: !390, inlinedAt: !618)
!663 = !DILocation(line: 233, column: 5, scope: !390, inlinedAt: !618)
!664 = !DILocation(line: 234, column: 1, scope: !390, inlinedAt: !618)
!665 = !DILocation(line: 297, column: 9, scope: !619)
!666 = !DILocation(line: 297, column: 18, scope: !619)
!667 = !DILocation(line: 297, column: 24, scope: !619)
!668 = !DILocation(line: 297, column: 24, scope: !619, atomGroup: 6, atomRank: 2)
!669 = !DILocation(line: 297, column: 24, scope: !619, atomGroup: 6, atomRank: 1)
!670 = !DILocation(line: 298, column: 5, scope: !619)
!671 = !DILocation(line: 301, column: 17, scope: !672, atomGroup: 7, atomRank: 2)
!672 = distinct !DILexicalBlock(scope: !600, file: !16, line: 301, column: 9)
!673 = !DILocation(line: 301, column: 17, scope: !672, atomGroup: 7, atomRank: 1)
!674 = !DILocation(line: 303, column: 13, scope: !600)
!675 = !DILocation(line: 303, column: 22, scope: !600)
!676 = !DILocation(line: 305, column: 9, scope: !677)
!677 = distinct !DILexicalBlock(scope: !678, file: !16, line: 304, column: 29)
!678 = distinct !DILexicalBlock(scope: !600, file: !16, line: 304, column: 5)
!679 = !DILocation(line: 306, column: 13, scope: !680)
!680 = distinct !DILexicalBlock(scope: !677, file: !16, line: 306, column: 13)
!681 = !DILocation(line: 306, column: 22, scope: !680)
!682 = !DILocation(line: 306, column: 30, scope: !680, atomGroup: 13, atomRank: 2)
!683 = !DILocation(line: 0, scope: !680)
!684 = !DILocation(line: 306, column: 30, scope: !680, atomGroup: 13, atomRank: 1)
!685 = !DILocation(line: 308, column: 13, scope: !686)
!686 = distinct !DILexicalBlock(scope: !680, file: !16, line: 306, column: 36)
!687 = !DILocation(line: 309, column: 9, scope: !686, atomGroup: 14, atomRank: 1)
!688 = distinct !DIAssignID()
!689 = !DILocation(line: 310, column: 21, scope: !686, atomGroup: 15, atomRank: 1)
!690 = distinct !DIAssignID()
!691 = !DILocation(line: 311, column: 21, scope: !686, atomGroup: 16, atomRank: 1)
!692 = distinct !DIAssignID()
!693 = !DILocation(line: 312, column: 21, scope: !686, atomGroup: 17, atomRank: 1)
!694 = distinct !DIAssignID()
!695 = !DILocation(line: 313, column: 13, scope: !686)
!696 = !DILocation(line: 314, column: 13, scope: !686)
!697 = !DILocation(line: 315, column: 13, scope: !686)
!698 = !DILocation(line: 316, column: 13, scope: !686)
!699 = !DILocation(line: 317, column: 9, scope: !686)
!700 = !DILocation(line: 319, column: 13, scope: !701)
!701 = distinct !DILexicalBlock(scope: !680, file: !16, line: 317, column: 16)
!702 = !DILocation(line: 306, column: 30, scope: !680, atomGroup: 36, atomRank: 2)
!703 = !DILocation(line: 306, column: 30, scope: !680, atomGroup: 36, atomRank: 1)
!704 = !DILocation(line: 309, column: 9, scope: !686, atomGroup: 37, atomRank: 1)
!705 = !DILocation(line: 310, column: 21, scope: !686, atomGroup: 38, atomRank: 1)
!706 = !DILocation(line: 311, column: 21, scope: !686, atomGroup: 39, atomRank: 1)
!707 = !DILocation(line: 312, column: 21, scope: !686, atomGroup: 40, atomRank: 1)
!708 = !DILocation(line: 322, column: 13, scope: !600)
!709 = !DILocation(line: 322, column: 22, scope: !600)
!710 = !DILocation(line: 322, column: 22, scope: !600, atomGroup: 20, atomRank: 2)
!711 = !DILocation(line: 322, column: 5, scope: !600, atomGroup: 20, atomRank: 1)
!712 = !DILocation(line: 324, column: 9, scope: !713)
!713 = distinct !DILexicalBlock(scope: !600, file: !16, line: 322, column: 30)
!714 = !DILocation(line: 325, column: 9, scope: !713, atomGroup: 21, atomRank: 1)
!715 = !DILocation(line: 327, column: 9, scope: !713)
!716 = !DILocation(line: 328, column: 9, scope: !713)
!717 = !DILocation(line: 329, column: 9, scope: !713, atomGroup: 22, atomRank: 1)
!718 = !DILocation(line: 331, column: 33, scope: !600, atomGroup: 24, atomRank: 2)
!719 = !DILocation(line: 331, column: 5, scope: !600)
!720 = !DILocation(line: 331, column: 25, scope: !600, atomGroup: 24, atomRank: 1)
!721 = !DILocation(line: 331, column: 49, scope: !600)
!722 = !DILocation(line: 331, column: 25, scope: !600)
!723 = !DILocation(line: 331, column: 25, scope: !600, atomGroup: 23, atomRank: 2)
!724 = !DILocation(line: 331, column: 14, scope: !600)
!725 = !DILocation(line: 331, column: 23, scope: !600, atomGroup: 23, atomRank: 1)
!726 = !DILocation(line: 332, column: 16, scope: !600)
!727 = !DILocation(line: 332, column: 25, scope: !600)
!728 = !DILocation(line: 332, column: 5, scope: !600)
!729 = !DILocation(line: 333, column: 5, scope: !600)
!730 = !DILocation(line: 334, column: 1, scope: !600)
!731 = !DILocation(line: 334, column: 1, scope: !600, atomGroup: 25, atomRank: 1)
!732 = !DISubprogram(name: "Flash_Advance", scope: !16, file: !16, line: 32, type: !588, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!733 = !DISubprogram(name: "Flash_ClipSetFlags", scope: !16, file: !16, line: 37, type: !734, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!734 = !DISubroutineType(types: !735)
!735 = !{null, !227, !229, !89, !89}
!736 = !DISubprogram(name: "Flash_ClipSetUv", scope: !16, file: !16, line: 38, type: !737, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!737 = !DISubroutineType(types: !738)
!738 = !{null, !227, !229, !739}
!739 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !605, size: 64)
!740 = !DISubprogram(name: "Flash_Draw", scope: !16, file: !16, line: 33, type: !588, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!741 = !DISubprogram(name: "Font_FlushAll", scope: !16, file: !16, line: 41, type: !137, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!742 = distinct !DISubprogram(name: "Dialog_Start", scope: !16, file: !16, line: 337, type: !243, scopeLine: 337, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !743, keyInstructions: true)
!743 = !{!744}
!744 = !DILocalVariable(name: "cmd", arg: 1, scope: !742, file: !16, line: 337, type: !89)
!745 = !DILocation(line: 0, scope: !742)
!746 = !DILocation(line: 338, column: 5, scope: !742, atomGroup: 1, atomRank: 1)
!747 = !DILocation(line: 340, column: 13, scope: !748)
!748 = distinct !DILexicalBlock(scope: !749, file: !16, line: 340, column: 13)
!749 = distinct !DILexicalBlock(scope: !742, file: !16, line: 338, column: 18)
!750 = !DILocation(line: 340, column: 22, scope: !748)
!751 = !DILocation(line: 340, column: 28, scope: !748)
!752 = !DILocation(line: 340, column: 28, scope: !748, atomGroup: 2, atomRank: 2)
!753 = !DILocation(line: 340, column: 28, scope: !748, atomGroup: 2, atomRank: 1)
!754 = !DILocation(line: 343, column: 24, scope: !749, atomGroup: 4, atomRank: 1)
!755 = !DILocation(line: 344, column: 27, scope: !749)
!756 = !DILocation(line: 344, column: 36, scope: !749)
!757 = !DILocation(line: 344, column: 36, scope: !749, atomGroup: 5, atomRank: 2)
!758 = !DILocation(line: 344, column: 18, scope: !749)
!759 = !DILocation(line: 344, column: 25, scope: !749, atomGroup: 5, atomRank: 1)
!760 = !DILocation(line: 345, column: 17, scope: !749)
!761 = !DILocation(line: 345, column: 26, scope: !749)
!762 = !DILocation(line: 345, column: 26, scope: !749, atomGroup: 6, atomRank: 2)
!763 = !DILocation(line: 345, column: 9, scope: !749, atomGroup: 6, atomRank: 1)
!764 = !DILocation(line: 351, column: 13, scope: !765, atomGroup: 8, atomRank: 1)
!765 = distinct !DILexicalBlock(scope: !749, file: !16, line: 345, column: 32)
!766 = !DILocation(line: 0, scope: !765)
!767 = !DILocation(line: 353, column: 9, scope: !749)
!768 = !DILocation(line: 354, column: 9, scope: !749, atomGroup: 9, atomRank: 1)
!769 = !DILocation(line: 356, column: 13, scope: !770)
!770 = distinct !DILexicalBlock(scope: !749, file: !16, line: 356, column: 13)
!771 = !DILocation(line: 356, column: 22, scope: !770)
!772 = !DILocation(line: 356, column: 28, scope: !770)
!773 = !DILocation(line: 356, column: 28, scope: !770, atomGroup: 10, atomRank: 2)
!774 = !DILocation(line: 356, column: 28, scope: !770, atomGroup: 10, atomRank: 1)
!775 = !DILocation(line: 359, column: 24, scope: !749, atomGroup: 12, atomRank: 2)
!776 = !DILocation(line: 359, column: 24, scope: !749, atomGroup: 12, atomRank: 1)
!777 = !DILocation(line: 360, column: 9, scope: !749)
!778 = !DILocation(line: 360, column: 18, scope: !749)
!779 = !DILocation(line: 360, column: 24, scope: !749)
!780 = !DILocation(line: 360, column: 24, scope: !749, atomGroup: 13, atomRank: 2)
!781 = !DILocation(line: 360, column: 24, scope: !749, atomGroup: 13, atomRank: 1)
!782 = !DILocation(line: 361, column: 17, scope: !749)
!783 = !DILocation(line: 361, column: 26, scope: !749)
!784 = !DILocation(line: 361, column: 26, scope: !749, atomGroup: 14, atomRank: 2)
!785 = !DILocation(line: 361, column: 9, scope: !749, atomGroup: 14, atomRank: 1)
!786 = !DILocation(line: 367, column: 13, scope: !787, atomGroup: 16, atomRank: 1)
!787 = distinct !DILexicalBlock(scope: !749, file: !16, line: 361, column: 32)
!788 = !DILocation(line: 0, scope: !787)
!789 = !DILocation(line: 369, column: 9, scope: !749)
!790 = !DILocation(line: 370, column: 9, scope: !749, atomGroup: 17, atomRank: 1)
!791 = !DILocation(line: 372, column: 9, scope: !749)
!792 = !DILocation(line: 372, column: 18, scope: !749)
!793 = !DILocation(line: 372, column: 24, scope: !749, atomGroup: 18, atomRank: 1)
!794 = !DILocation(line: 373, column: 27, scope: !749)
!795 = !DILocation(line: 373, column: 36, scope: !749)
!796 = !DILocation(line: 373, column: 36, scope: !749, atomGroup: 19, atomRank: 2)
!797 = !DILocation(line: 373, column: 18, scope: !749)
!798 = !DILocation(line: 373, column: 25, scope: !749, atomGroup: 19, atomRank: 1)
!799 = !DILocation(line: 374, column: 17, scope: !749)
!800 = !DILocation(line: 374, column: 26, scope: !749)
!801 = !DILocation(line: 374, column: 26, scope: !749, atomGroup: 20, atomRank: 2)
!802 = !DILocation(line: 374, column: 9, scope: !749, atomGroup: 20, atomRank: 1)
!803 = !DILocation(line: 376, column: 38, scope: !804)
!804 = distinct !DILexicalBlock(scope: !749, file: !16, line: 374, column: 32)
!805 = !DILocation(line: 376, column: 29, scope: !804)
!806 = !DILocation(line: 376, column: 13, scope: !804)
!807 = !DILocation(line: 377, column: 13, scope: !804, atomGroup: 21, atomRank: 1)
!808 = !DILocation(line: 379, column: 38, scope: !804)
!809 = !DILocation(line: 379, column: 29, scope: !804)
!810 = !DILocation(line: 379, column: 13, scope: !804)
!811 = !DILocation(line: 380, column: 13, scope: !804, atomGroup: 22, atomRank: 1)
!812 = !DILocation(line: 384, column: 1, scope: !742, atomGroup: 24, atomRank: 1)
!813 = !DISubprogram(name: "Flash_GotoLabel", scope: !16, file: !16, line: 35, type: !814, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!814 = !DISubroutineType(types: !815)
!815 = !{null, !227, !228, !89}
!816 = !DISubprogram(name: "Snd_PlaySe", scope: !16, file: !16, line: 27, type: !817, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!817 = !DISubroutineType(types: !818)
!818 = !{null, !12, !89}
!819 = distinct !DISubprogram(name: "Dialog_Input", scope: !16, file: !16, line: 392, type: !820, scopeLine: 392, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !822, keyInstructions: true)
!820 = !DISubroutineType(types: !821)
!821 = !{!89, !89}
!822 = !{!823, !824}
!823 = !DILocalVariable(name: "allowCancel", arg: 1, scope: !819, file: !16, line: 392, type: !89)
!824 = !DILocalVariable(name: "result", scope: !819, file: !16, line: 393, type: !89)
!825 = distinct !DIAssignID()
!826 = !DILocation(line: 0, scope: !390, inlinedAt: !827)
!827 = distinct !DILocation(line: 418, column: 9, scope: !828)
!828 = distinct !DILexicalBlock(scope: !829, file: !16, line: 412, column: 52)
!829 = distinct !DILexicalBlock(scope: !830, file: !16, line: 412, column: 16)
!830 = distinct !DILexicalBlock(scope: !819, file: !16, line: 404, column: 9)
!831 = distinct !DIAssignID()
!832 = distinct !DIAssignID()
!833 = !DILocation(line: 0, scope: !390, inlinedAt: !834)
!834 = distinct !DILocation(line: 413, column: 9, scope: !828)
!835 = distinct !DIAssignID()
!836 = distinct !DIAssignID()
!837 = !DILocation(line: 0, scope: !390, inlinedAt: !838)
!838 = distinct !DILocation(line: 410, column: 9, scope: !839)
!839 = distinct !DILexicalBlock(scope: !830, file: !16, line: 404, column: 45)
!840 = distinct !DIAssignID()
!841 = distinct !DIAssignID()
!842 = !DILocation(line: 0, scope: !390, inlinedAt: !843)
!843 = distinct !DILocation(line: 405, column: 9, scope: !839)
!844 = distinct !DIAssignID()
!845 = !DILocation(line: 0, scope: !819)
!846 = !DILocation(line: 395, column: 9, scope: !847)
!847 = distinct !DILexicalBlock(scope: !819, file: !16, line: 395, column: 9)
!848 = !DILocation(line: 395, column: 20, scope: !847)
!849 = !DILocation(line: 395, column: 26, scope: !847)
!850 = !DILocation(line: 395, column: 26, scope: !847, atomGroup: 2, atomRank: 2)
!851 = !DILocation(line: 395, column: 26, scope: !847, atomGroup: 2, atomRank: 1)
!852 = !DILocation(line: 398, column: 11, scope: !853)
!853 = distinct !DILexicalBlock(scope: !819, file: !16, line: 398, column: 9)
!854 = !DILocation(line: 398, column: 29, scope: !853)
!855 = !DILocation(line: 398, column: 35, scope: !853)
!856 = !DILocation(line: 398, column: 35, scope: !853, atomGroup: 4, atomRank: 2)
!857 = !DILocation(line: 398, column: 9, scope: !853, atomGroup: 4, atomRank: 1)
!858 = !DILocation(line: 401, column: 18, scope: !859)
!859 = distinct !DILexicalBlock(scope: !819, file: !16, line: 401, column: 9)
!860 = !DILocation(line: 401, column: 26, scope: !859, atomGroup: 6, atomRank: 2)
!861 = !DILocation(line: 401, column: 26, scope: !859, atomGroup: 6, atomRank: 1)
!862 = !DILocation(line: 404, column: 23, scope: !830)
!863 = !DILocation(line: 404, column: 9, scope: !830)
!864 = !DILocation(line: 404, column: 29, scope: !830)
!865 = !DILocation(line: 404, column: 40, scope: !830)
!866 = !DILocation(line: 404, column: 40, scope: !830, atomGroup: 8, atomRank: 2)
!867 = !DILocation(line: 404, column: 40, scope: !830, atomGroup: 8, atomRank: 1)
!868 = !DILocation(line: 227, column: 5, scope: !390, inlinedAt: !843)
!869 = !DILocation(line: 228, column: 5, scope: !390, inlinedAt: !843)
!870 = !DILocation(line: 229, column: 50, scope: !390, inlinedAt: !843)
!871 = !DILocation(line: 231, column: 48, scope: !390, inlinedAt: !843)
!872 = !DILocation(line: 231, column: 55, scope: !390, inlinedAt: !843)
!873 = !DILocation(line: 231, column: 5, scope: !390, inlinedAt: !843)
!874 = !DILocation(line: 232, column: 21, scope: !390, inlinedAt: !843)
!875 = !DILocation(line: 232, column: 5, scope: !390, inlinedAt: !843)
!876 = !DILocation(line: 233, column: 5, scope: !390, inlinedAt: !843)
!877 = !DILocation(line: 234, column: 1, scope: !390, inlinedAt: !843)
!878 = !DILocation(line: 406, column: 9, scope: !839)
!879 = !DILocation(line: 406, column: 18, scope: !839)
!880 = !DILocation(line: 406, column: 24, scope: !839)
!881 = !DILocation(line: 406, column: 24, scope: !839, atomGroup: 9, atomRank: 2)
!882 = !DILocation(line: 406, column: 24, scope: !839, atomGroup: 9, atomRank: 1)
!883 = !DILocation(line: 407, column: 13, scope: !884)
!884 = distinct !DILexicalBlock(scope: !839, file: !16, line: 407, column: 13)
!885 = !DILocation(line: 407, column: 22, scope: !884)
!886 = !DILocation(line: 407, column: 29, scope: !884, atomGroup: 10, atomRank: 2)
!887 = !DILocation(line: 407, column: 29, scope: !884, atomGroup: 10, atomRank: 1)
!888 = !DILocation(line: 408, column: 29, scope: !889, atomGroup: 11, atomRank: 1)
!889 = distinct !DILexicalBlock(scope: !884, file: !16, line: 407, column: 34)
!890 = !DILocation(line: 229, column: 41, scope: !390, inlinedAt: !838)
!891 = !DILocation(line: 231, column: 48, scope: !390, inlinedAt: !838)
!892 = !DILocation(line: 409, column: 9, scope: !889)
!893 = !DILocation(line: 227, column: 5, scope: !390, inlinedAt: !838)
!894 = !DILocation(line: 228, column: 5, scope: !390, inlinedAt: !838)
!895 = !DILocation(line: 229, column: 50, scope: !390, inlinedAt: !838)
!896 = !DILocation(line: 231, column: 55, scope: !390, inlinedAt: !838)
!897 = !DILocation(line: 231, column: 5, scope: !390, inlinedAt: !838)
!898 = !DILocation(line: 232, column: 21, scope: !390, inlinedAt: !838)
!899 = !DILocation(line: 232, column: 5, scope: !390, inlinedAt: !838)
!900 = !DILocation(line: 233, column: 5, scope: !390, inlinedAt: !838)
!901 = !DILocation(line: 234, column: 1, scope: !390, inlinedAt: !838)
!902 = !DILocation(line: 411, column: 9, scope: !839)
!903 = !DILocation(line: 412, column: 5, scope: !839)
!904 = !DILocation(line: 412, column: 47, scope: !829)
!905 = !DILocation(line: 412, column: 47, scope: !829, atomGroup: 12, atomRank: 2)
!906 = !DILocation(line: 412, column: 47, scope: !829, atomGroup: 12, atomRank: 1)
!907 = !DILocation(line: 227, column: 5, scope: !390, inlinedAt: !834)
!908 = !DILocation(line: 228, column: 5, scope: !390, inlinedAt: !834)
!909 = !DILocation(line: 229, column: 50, scope: !390, inlinedAt: !834)
!910 = !DILocation(line: 231, column: 48, scope: !390, inlinedAt: !834)
!911 = !DILocation(line: 231, column: 55, scope: !390, inlinedAt: !834)
!912 = !DILocation(line: 231, column: 5, scope: !390, inlinedAt: !834)
!913 = !DILocation(line: 232, column: 21, scope: !390, inlinedAt: !834)
!914 = !DILocation(line: 232, column: 5, scope: !390, inlinedAt: !834)
!915 = !DILocation(line: 233, column: 5, scope: !390, inlinedAt: !834)
!916 = !DILocation(line: 234, column: 1, scope: !390, inlinedAt: !834)
!917 = !DILocation(line: 414, column: 9, scope: !828)
!918 = !DILocation(line: 414, column: 18, scope: !828)
!919 = !DILocation(line: 414, column: 24, scope: !828)
!920 = !DILocation(line: 414, column: 24, scope: !828, atomGroup: 13, atomRank: 2)
!921 = !DILocation(line: 414, column: 24, scope: !828, atomGroup: 13, atomRank: 1)
!922 = !DILocation(line: 415, column: 13, scope: !923)
!923 = distinct !DILexicalBlock(scope: !828, file: !16, line: 415, column: 13)
!924 = !DILocation(line: 415, column: 22, scope: !923)
!925 = !DILocation(line: 415, column: 29, scope: !923, atomGroup: 14, atomRank: 2)
!926 = !DILocation(line: 415, column: 29, scope: !923, atomGroup: 14, atomRank: 1)
!927 = !DILocation(line: 416, column: 29, scope: !928, atomGroup: 15, atomRank: 1)
!928 = distinct !DILexicalBlock(scope: !923, file: !16, line: 415, column: 35)
!929 = !DILocation(line: 229, column: 41, scope: !390, inlinedAt: !827)
!930 = !DILocation(line: 231, column: 48, scope: !390, inlinedAt: !827)
!931 = !DILocation(line: 417, column: 9, scope: !928)
!932 = !DILocation(line: 227, column: 5, scope: !390, inlinedAt: !827)
!933 = !DILocation(line: 228, column: 5, scope: !390, inlinedAt: !827)
!934 = !DILocation(line: 229, column: 50, scope: !390, inlinedAt: !827)
!935 = !DILocation(line: 231, column: 55, scope: !390, inlinedAt: !827)
!936 = !DILocation(line: 231, column: 5, scope: !390, inlinedAt: !827)
!937 = !DILocation(line: 232, column: 21, scope: !390, inlinedAt: !827)
!938 = !DILocation(line: 232, column: 5, scope: !390, inlinedAt: !827)
!939 = !DILocation(line: 233, column: 5, scope: !390, inlinedAt: !827)
!940 = !DILocation(line: 234, column: 1, scope: !390, inlinedAt: !827)
!941 = !DILocation(line: 419, column: 9, scope: !828)
!942 = !DILocation(line: 420, column: 5, scope: !828)
!943 = !DILocation(line: 420, column: 36, scope: !944)
!944 = distinct !DILexicalBlock(scope: !829, file: !16, line: 420, column: 16)
!945 = !DILocation(line: 420, column: 48, scope: !944)
!946 = !DILocation(line: 420, column: 48, scope: !944, atomGroup: 16, atomRank: 2)
!947 = !DILocation(line: 420, column: 48, scope: !944, atomGroup: 16, atomRank: 1)
!948 = !DILocation(line: 421, column: 26, scope: !949)
!949 = distinct !DILexicalBlock(scope: !944, file: !16, line: 420, column: 57)
!950 = !DILocation(line: 421, column: 26, scope: !949, atomGroup: 17, atomRank: 2)
!951 = !DILocation(line: 421, column: 9, scope: !949, atomGroup: 17, atomRank: 1)
!952 = !DILocation(line: 429, column: 13, scope: !953, atomGroup: 23, atomRank: 1)
!953 = distinct !DILexicalBlock(scope: !949, file: !16, line: 421, column: 34)
!954 = !DILocation(line: 0, scope: !953)
!955 = !DILocation(line: 431, column: 9, scope: !949)
!956 = !DILocation(line: 432, column: 9, scope: !949)
!957 = !DILocation(line: 433, column: 5, scope: !949)
!958 = !DILocation(line: 433, column: 48, scope: !959)
!959 = distinct !DILexicalBlock(scope: !944, file: !16, line: 433, column: 16)
!960 = !DILocation(line: 433, column: 48, scope: !959, atomGroup: 24, atomRank: 2)
!961 = !DILocation(line: 433, column: 48, scope: !959, atomGroup: 24, atomRank: 1)
!962 = !DILocation(line: 435, column: 13, scope: !963)
!963 = distinct !DILexicalBlock(scope: !964, file: !16, line: 434, column: 31)
!964 = distinct !DILexicalBlock(scope: !965, file: !16, line: 434, column: 13)
!965 = distinct !DILexicalBlock(scope: !959, file: !16, line: 433, column: 57)
!966 = !DILocation(line: 437, column: 13, scope: !963)
!967 = !DILocation(line: 438, column: 9, scope: !963)
!968 = !DILocation(line: 441, column: 1, scope: !819, atomGroup: 28, atomRank: 1)
!969 = distinct !DISubprogram(name: "Dialog_SetChoices", scope: !16, file: !16, line: 444, type: !243, scopeLine: 444, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !970, keyInstructions: true)
!970 = !{!971}
!971 = !DILocalVariable(name: "on", arg: 1, scope: !969, file: !16, line: 444, type: !89)
!972 = !DILocation(line: 0, scope: !969)
!973 = !DILocation(line: 445, column: 5, scope: !969)
!974 = !DILocation(line: 445, column: 14, scope: !969)
!975 = !DILocation(line: 445, column: 22, scope: !969, atomGroup: 1, atomRank: 1)
!976 = !DILocation(line: 446, column: 1, scope: !969, atomGroup: 2, atomRank: 1)
!977 = distinct !DISubprogram(name: "Dialog_SetPort", scope: !16, file: !16, line: 449, type: !243, scopeLine: 449, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !978, keyInstructions: true)
!978 = !{!979}
!979 = !DILocalVariable(name: "port", arg: 1, scope: !977, file: !16, line: 449, type: !89)
!980 = !DILocation(line: 0, scope: !977)
!981 = !DILocation(line: 450, column: 5, scope: !977)
!982 = !DILocation(line: 450, column: 14, scope: !977)
!983 = !DILocation(line: 450, column: 19, scope: !977, atomGroup: 1, atomRank: 1)
!984 = !DILocation(line: 451, column: 1, scope: !977, atomGroup: 2, atomRank: 1)
!985 = distinct !DISubprogram(name: "Dialog_SetLayout", scope: !16, file: !16, line: 454, type: !243, scopeLine: 454, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !986, keyInstructions: true)
!986 = !{!987}
!987 = !DILocalVariable(name: "layout", arg: 1, scope: !985, file: !16, line: 454, type: !89)
!988 = !DILocation(line: 0, scope: !985)
!989 = !DILocation(line: 455, column: 5, scope: !985)
!990 = !DILocation(line: 455, column: 14, scope: !985)
!991 = !DILocation(line: 455, column: 21, scope: !985, atomGroup: 1, atomRank: 1)
!992 = !DILocation(line: 456, column: 1, scope: !985, atomGroup: 2, atomRank: 1)
!993 = distinct !DISubprogram(name: "Dialog_SetMsgTable", scope: !16, file: !16, line: 459, type: !994, scopeLine: 459, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !996, keyInstructions: true)
!994 = !DISubroutineType(types: !995)
!995 = !{null, !429}
!996 = !{!997}
!997 = !DILocalVariable(name: "tbl", arg: 1, scope: !993, file: !16, line: 459, type: !429)
!998 = !DILocation(line: 0, scope: !993)
!999 = !DILocation(line: 460, column: 23, scope: !993, atomGroup: 1, atomRank: 2)
!1000 = !DILocation(line: 460, column: 5, scope: !993)
!1001 = !DILocation(line: 460, column: 14, scope: !993)
!1002 = !DILocation(line: 460, column: 21, scope: !993, atomGroup: 1, atomRank: 1)
!1003 = !DILocation(line: 461, column: 1, scope: !993, atomGroup: 2, atomRank: 1)
!1004 = distinct !DISubprogram(name: "Dialog_SetMsg", scope: !16, file: !16, line: 464, type: !243, scopeLine: 464, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1005, keyInstructions: true)
!1005 = !{!1006}
!1006 = !DILocalVariable(name: "idx", arg: 1, scope: !1004, file: !16, line: 464, type: !89)
!1007 = !DILocation(line: 0, scope: !1004)
!1008 = !DILocation(line: 465, column: 5, scope: !1004)
!1009 = !DILocation(line: 465, column: 14, scope: !1004)
!1010 = !DILocation(line: 465, column: 21, scope: !1004, atomGroup: 1, atomRank: 1)
!1011 = !DILocation(line: 466, column: 1, scope: !1004, atomGroup: 2, atomRank: 1)
!1012 = distinct !DISubprogram(name: "Dialog_SetTitle", scope: !16, file: !16, line: 469, type: !243, scopeLine: 469, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1013, keyInstructions: true)
!1013 = !{!1014}
!1014 = !DILocalVariable(name: "idx", arg: 1, scope: !1012, file: !16, line: 469, type: !89)
!1015 = !DILocation(line: 0, scope: !1012)
!1016 = !DILocation(line: 470, column: 5, scope: !1012)
!1017 = !DILocation(line: 470, column: 14, scope: !1012)
!1018 = !DILocation(line: 470, column: 23, scope: !1012, atomGroup: 1, atomRank: 1)
!1019 = !DILocation(line: 471, column: 1, scope: !1012, atomGroup: 2, atomRank: 1)
!1020 = distinct !DISubprogram(name: "Dialog_SetCursor", scope: !16, file: !16, line: 485, type: !243, scopeLine: 485, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1021, keyInstructions: true)
!1021 = !{!1022, !1023}
!1022 = !DILocalVariable(name: "choice", arg: 1, scope: !1020, file: !16, line: 485, type: !89)
!1023 = !DILocalVariable(name: "old", scope: !1020, file: !16, line: 486, type: !89)
!1024 = distinct !DIAssignID()
!1025 = !DILocation(line: 0, scope: !390, inlinedAt: !1026)
!1026 = distinct !DILocation(line: 494, column: 5, scope: !1020)
!1027 = distinct !DIAssignID()
!1028 = distinct !DIAssignID()
!1029 = !DILocation(line: 0, scope: !390, inlinedAt: !1030)
!1030 = distinct !DILocation(line: 489, column: 9, scope: !1031)
!1031 = distinct !DILexicalBlock(scope: !1032, file: !16, line: 488, column: 30)
!1032 = distinct !DILexicalBlock(scope: !1020, file: !16, line: 488, column: 9)
!1033 = distinct !DIAssignID()
!1034 = !DILocation(line: 0, scope: !1020)
!1035 = !DILocation(line: 486, column: 15, scope: !1020)
!1036 = !DILocation(line: 486, column: 24, scope: !1020)
!1037 = !DILocation(line: 486, column: 24, scope: !1020, atomGroup: 1, atomRank: 2)
!1038 = !DILocation(line: 488, column: 13, scope: !1032, atomGroup: 2, atomRank: 2)
!1039 = !DILocation(line: 488, column: 13, scope: !1032, atomGroup: 2, atomRank: 1)
!1040 = !DILocation(line: 227, column: 5, scope: !390, inlinedAt: !1030)
!1041 = !DILocation(line: 228, column: 5, scope: !390, inlinedAt: !1030)
!1042 = !DILocation(line: 229, column: 50, scope: !390, inlinedAt: !1030)
!1043 = !DILocation(line: 231, column: 55, scope: !390, inlinedAt: !1030)
!1044 = !DILocation(line: 231, column: 5, scope: !390, inlinedAt: !1030)
!1045 = !DILocation(line: 232, column: 21, scope: !390, inlinedAt: !1030)
!1046 = !DILocation(line: 232, column: 5, scope: !390, inlinedAt: !1030)
!1047 = !DILocation(line: 233, column: 5, scope: !390, inlinedAt: !1030)
!1048 = !DILocation(line: 234, column: 1, scope: !390, inlinedAt: !1030)
!1049 = !DILocation(line: 493, column: 23, scope: !1020)
!1050 = !DILocation(line: 490, column: 5, scope: !1031)
!1051 = !DILocation(line: 493, column: 32, scope: !1020)
!1052 = !DILocation(line: 493, column: 42, scope: !1020, atomGroup: 6, atomRank: 1)
!1053 = !DILocation(line: 493, column: 5, scope: !1020)
!1054 = !DILocation(line: 493, column: 14, scope: !1020)
!1055 = !DILocation(line: 493, column: 21, scope: !1020, atomGroup: 5, atomRank: 1)
!1056 = !DILocation(line: 227, column: 5, scope: !390, inlinedAt: !1026)
!1057 = !DILocation(line: 228, column: 5, scope: !390, inlinedAt: !1026)
!1058 = !DILocation(line: 229, column: 41, scope: !390, inlinedAt: !1026)
!1059 = !DILocation(line: 229, column: 50, scope: !390, inlinedAt: !1026)
!1060 = !DILocation(line: 231, column: 48, scope: !390, inlinedAt: !1026)
!1061 = !DILocation(line: 231, column: 55, scope: !390, inlinedAt: !1026)
!1062 = !DILocation(line: 231, column: 5, scope: !390, inlinedAt: !1026)
!1063 = !DILocation(line: 232, column: 21, scope: !390, inlinedAt: !1026)
!1064 = !DILocation(line: 232, column: 5, scope: !390, inlinedAt: !1026)
!1065 = !DILocation(line: 233, column: 5, scope: !390, inlinedAt: !1026)
!1066 = !DILocation(line: 234, column: 1, scope: !390, inlinedAt: !1026)
!1067 = !DILocation(line: 495, column: 1, scope: !1020, atomGroup: 7, atomRank: 1)
!1068 = distinct !DISubprogram(name: "Dialog_IsClosed", scope: !16, file: !16, line: 498, type: !594, scopeLine: 498, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!1069 = !DILocation(line: 499, column: 13, scope: !1068)
!1070 = !DILocation(line: 499, column: 22, scope: !1068)
!1071 = !DILocation(line: 499, column: 28, scope: !1068)
!1072 = !DILocation(line: 499, column: 34, scope: !1068, atomGroup: 1, atomRank: 2)
!1073 = !DILocation(line: 499, column: 5, scope: !1068, atomGroup: 1, atomRank: 1)
!1074 = distinct !DISubprogram(name: "Dialog_IsOpen", scope: !16, file: !16, line: 503, type: !594, scopeLine: 503, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!1075 = !DILocation(line: 504, column: 13, scope: !1074)
!1076 = !DILocation(line: 504, column: 31, scope: !1074)
!1077 = !DILocation(line: 504, column: 37, scope: !1074)
!1078 = !DILocation(line: 504, column: 43, scope: !1074, atomGroup: 1, atomRank: 2)
!1079 = !DILocation(line: 504, column: 5, scope: !1074, atomGroup: 1, atomRank: 1)
!1080 = distinct !DISubprogram(name: "Dialog_GetTitleTable", scope: !16, file: !16, line: 508, type: !1081, scopeLine: 508, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!1081 = !DISubroutineType(types: !1082)
!1082 = !{!429}
!1083 = !DILocation(line: 509, column: 12, scope: !1080)
!1084 = !DILocation(line: 509, column: 21, scope: !1080, atomGroup: 1, atomRank: 3)
!1085 = !DILocation(line: 509, column: 12, scope: !1080, atomGroup: 1, atomRank: 2)
!1086 = !DILocation(line: 509, column: 5, scope: !1080, atomGroup: 1, atomRank: 1)
