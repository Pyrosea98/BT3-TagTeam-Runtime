; ModuleID = '/src/src/sys/adx.c'
source_filename = "/src/src/sys/adx.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.AdxPlayer = type { i32, i32, i32, i32, i32 }

@sStoryMusicHeld = internal unnamed_addr global i1 false, align 4, !dbg !0
@gAdxPlayerTbl = external local_unnamed_addr global [0 x %struct.AdxPlayer], align 4
@sBeamSeWant = internal unnamed_addr global [2 x i32] zeroinitializer, align 4, !dbg !20
@sBeamSeId = internal unnamed_addr global [2 x i32] [i32 -1, i32 -1], align 4, !dbg !28
@gAdxChannelGainTbl = external local_unnamed_addr global [0 x i32], align 4
@gSaveData = external local_unnamed_addr global i32, align 4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_StoryMusicStart(i32 noundef %0) local_unnamed_addr #0 !dbg !38 {
    #dbg_value(i32 %0, !42, !DIExpression(), !43)
  %2 = load i1, ptr @sStoryMusicHeld, align 4, !dbg !44
  br i1 %2, label %13, label %3, !dbg !46

3:                                                ; preds = %1
  %4 = icmp sgt i32 %0, -1, !dbg !47
  br i1 %4, label %5, label %12, !dbg !49

5:                                                ; preds = %3
    #dbg_value(i32 %0, !50, !DIExpression(), !53)
    #dbg_value(i32 %0, !56, !DIExpression(), !63)
    #dbg_value(i32 64, !61, !DIExpression(), !63)
    #dbg_value(i32 0, !62, !DIExpression(), !63)
    #dbg_value(i32 0, !65, !DIExpression(), !73)
    #dbg_value(i32 %0, !70, !DIExpression(), !73)
    #dbg_value(i32 64, !71, !DIExpression(), !73)
    #dbg_value(i32 0, !72, !DIExpression(), !73)
    #dbg_value(i32 0, !75, !DIExpression(), !89)
    #dbg_value(i32 0, !78, !DIExpression(), !89)
    #dbg_value(i32 0, !79, !DIExpression(), !89)
    #dbg_value(i32 0, !80, !DIExpression(), !91)
  %6 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gAdxPlayerTbl, i64 16), align 4, !dbg !92
    #dbg_value(ptr addrspace(271) %6, !82, !DIExpression(), !91)
  tail call void @ADXT_SetOutPan(ptr addrspace(271) noundef %6, i32 noundef 0, i32 noundef 0) #5, !dbg !93
    #dbg_value(i32 0, !86, !DIExpression(), !94)
  %7 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gAdxPlayerTbl, i64 16), align 4, !dbg !95
    #dbg_value(ptr addrspace(271) %7, !88, !DIExpression(), !94)
  tail call void @ADXT_SetOutPan(ptr addrspace(271) noundef %7, i32 noundef 1, i32 noundef 0) #5, !dbg !96
  tail call void @Adx_SetVolume(i32 noundef 0, i32 noundef 64) #6, !dbg !97
  %8 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gAdxPlayerTbl, i64 16), align 4, !dbg !98
  tail call void @ADXT_Pause(ptr addrspace(271) noundef %8, i32 noundef 0) #5, !dbg !99
  %9 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gAdxPlayerTbl, i64 16), align 4, !dbg !100
  tail call void @File_StartAdxById(ptr addrspace(271) noundef %9, i32 noundef %0) #5, !dbg !101
  %10 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gAdxPlayerTbl, i64 16), align 4, !dbg !102
  %11 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !103
  tail call void @Port_AdxOnce(ptr noundef %11) #5, !dbg !104
  br label %12, !dbg !105

12:                                               ; preds = %5, %3
  store i1 true, ptr @sStoryMusicHeld, align 4, !dbg !106
  br label %13, !dbg !107

13:                                               ; preds = %1, %12
  ret void, !dbg !108
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Bgm_Play(i32 noundef %0) local_unnamed_addr #0 !dbg !51 {
    #dbg_value(i32 %0, !50, !DIExpression(), !109)
    #dbg_value(i32 %0, !56, !DIExpression(), !110)
    #dbg_value(i32 64, !61, !DIExpression(), !110)
    #dbg_value(i32 0, !62, !DIExpression(), !110)
    #dbg_value(i32 0, !65, !DIExpression(), !112)
    #dbg_value(i32 %0, !70, !DIExpression(), !112)
    #dbg_value(i32 64, !71, !DIExpression(), !112)
    #dbg_value(i32 0, !72, !DIExpression(), !112)
  %2 = load i1, ptr @sStoryMusicHeld, align 4
  br i1 %2, label %8, label %3, !dbg !114

3:                                                ; preds = %1
    #dbg_value(i32 0, !75, !DIExpression(), !116)
    #dbg_value(i32 0, !78, !DIExpression(), !116)
    #dbg_value(i32 0, !79, !DIExpression(), !116)
    #dbg_value(i32 0, !80, !DIExpression(), !118)
  %4 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gAdxPlayerTbl, i64 16), align 4, !dbg !119
    #dbg_value(ptr addrspace(271) %4, !82, !DIExpression(), !118)
  tail call void @ADXT_SetOutPan(ptr addrspace(271) noundef %4, i32 noundef 0, i32 noundef 0) #5, !dbg !120
    #dbg_value(i32 0, !86, !DIExpression(), !121)
  %5 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gAdxPlayerTbl, i64 16), align 4, !dbg !122
    #dbg_value(ptr addrspace(271) %5, !88, !DIExpression(), !121)
  tail call void @ADXT_SetOutPan(ptr addrspace(271) noundef %5, i32 noundef 1, i32 noundef 0) #5, !dbg !123
  tail call void @Adx_SetVolume(i32 noundef 0, i32 noundef 64) #6, !dbg !124
  %6 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gAdxPlayerTbl, i64 16), align 4, !dbg !125
  tail call void @ADXT_Pause(ptr addrspace(271) noundef %6, i32 noundef 0) #5, !dbg !126
  %7 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gAdxPlayerTbl, i64 16), align 4, !dbg !127
  tail call void @File_StartAdxById(ptr addrspace(271) noundef %7, i32 noundef %0) #5, !dbg !128
    #dbg_value(i32 0, !129, !DIExpression(), !138)
    #dbg_value(i32 %0, !134, !DIExpression(), !138)
  br label %8, !dbg !140

8:                                                ; preds = %1, %3
  ret void, !dbg !141
}

; Function Attrs: noimplicitfloat
declare !dbg !142 dso_local void @Port_AdxOnce(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_StoryMusicEnd() local_unnamed_addr #0 !dbg !146 {
  %1 = load i1, ptr @sStoryMusicHeld, align 4, !dbg !149
  br i1 %1, label %2, label %4, !dbg !151

2:                                                ; preds = %0
  store i1 false, ptr @sStoryMusicHeld, align 4, !dbg !152
    #dbg_value(i32 0, !154, !DIExpression(), !157)
  %3 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gAdxPlayerTbl, i64 16), align 4, !dbg !161
  tail call void @ADXT_Stop(ptr addrspace(271) noundef %3) #5, !dbg !162
  br label %4, !dbg !163

4:                                                ; preds = %2, %0
  ret void, !dbg !164
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Bgm_Stop() local_unnamed_addr #0 !dbg !159 {
    #dbg_value(i32 0, !154, !DIExpression(), !165)
  %1 = load i1, ptr @sStoryMusicHeld, align 4
  br i1 %1, label %4, label %2, !dbg !167

2:                                                ; preds = %0
  %3 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gAdxPlayerTbl, i64 16), align 4, !dbg !169
  tail call void @ADXT_Stop(ptr addrspace(271) noundef %3) #5, !dbg !170
  br label %4, !dbg !171

4:                                                ; preds = %0, %2
  ret void, !dbg !172
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_StreamBeamLoop(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !173 {
    #dbg_value(i32 %0, !175, !DIExpression(), !177)
    #dbg_value(i32 %1, !176, !DIExpression(), !177)
  %3 = icmp ugt i32 %0, 1, !dbg !178
  br i1 %3, label %22, label %4, !dbg !180

4:                                                ; preds = %2
  %5 = icmp ne i32 %1, 0, !dbg !181
  %6 = zext i1 %5 to i32, !dbg !182
  %7 = zext nneg i32 %0 to i64, !dbg !183
  %8 = getelementptr inbounds nuw i32, ptr @sBeamSeWant, i64 %7, !dbg !183
  store i32 %6, ptr %8, align 4, !dbg !184
  %9 = getelementptr inbounds nuw i32, ptr @sBeamSeId, i64 %7, !dbg !185
  %10 = load i32, ptr %9, align 4, !dbg !185
  %11 = icmp eq i32 %10, 36144, !dbg !187
  br i1 %11, label %12, label %22, !dbg !188

12:                                               ; preds = %4
  br i1 %5, label %13, label %18, !dbg !189

13:                                               ; preds = %12
  %14 = getelementptr inbounds nuw %struct.AdxPlayer, ptr @gAdxPlayerTbl, i64 %7, !dbg !192
  %15 = getelementptr inbounds nuw i8, ptr %14, i64 56, !dbg !193
  %16 = load ptr addrspace(271), ptr %15, align 4, !dbg !193
  %17 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !192
  tail call void @Port_AdxRepeat(ptr noundef %17) #5, !dbg !194
  br label %22, !dbg !194

18:                                               ; preds = %12
    #dbg_value(i32 %0, !154, !DIExpression(DW_OP_constu, 2, DW_OP_or, DW_OP_stack_value), !195)
  store i32 0, ptr %8, align 4, !dbg !197
  store i32 -1, ptr %9, align 4, !dbg !200
  %19 = getelementptr inbounds nuw %struct.AdxPlayer, ptr @gAdxPlayerTbl, i64 %7, !dbg !201
  %20 = getelementptr inbounds nuw i8, ptr %19, i64 56, !dbg !202
  %21 = load ptr addrspace(271), ptr %20, align 4, !dbg !202
  tail call void @ADXT_Stop(ptr addrspace(271) noundef %21) #5, !dbg !203
  br label %22

22:                                               ; preds = %13, %18, %2, %4
  ret void, !dbg !204
}

; Function Attrs: noimplicitfloat
declare !dbg !205 dso_local void @Port_AdxRepeat(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Adx_Stop(i32 noundef %0) local_unnamed_addr #0 !dbg !155 {
    #dbg_value(i32 %0, !154, !DIExpression(), !206)
  %2 = icmp eq i32 %0, 0, !dbg !207
  %3 = load i1, ptr @sStoryMusicHeld, align 4
  %4 = select i1 %2, i1 %3, i1 false, !dbg !208
  br i1 %4, label %18, label %5, !dbg !208

5:                                                ; preds = %1
  %6 = and i32 %0, -2, !dbg !209
  %7 = icmp eq i32 %6, 2, !dbg !209
  br i1 %7, label %8, label %13, !dbg !209

8:                                                ; preds = %5
  %9 = add nsw i32 %0, -2, !dbg !210
  %10 = zext nneg i32 %9 to i64, !dbg !211
  %11 = getelementptr inbounds nuw i32, ptr @sBeamSeWant, i64 %10, !dbg !211
  store i32 0, ptr %11, align 4, !dbg !212
  %12 = getelementptr inbounds nuw i32, ptr @sBeamSeId, i64 %10, !dbg !213
  store i32 -1, ptr %12, align 4, !dbg !214
  br label %13, !dbg !215

13:                                               ; preds = %8, %5
  %14 = sext i32 %0 to i64, !dbg !216
  %15 = getelementptr inbounds %struct.AdxPlayer, ptr @gAdxPlayerTbl, i64 %14, !dbg !216
  %16 = getelementptr inbounds nuw i8, ptr %15, i64 16, !dbg !217
  %17 = load ptr addrspace(271), ptr %16, align 4, !dbg !217
  tail call void @ADXT_Stop(ptr addrspace(271) noundef %17) #5, !dbg !218
  br label %18, !dbg !219

18:                                               ; preds = %1, %13
  ret void, !dbg !220
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @Adx_CalcOutVol(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !221 {
    #dbg_value(i32 %0, !225, !DIExpression(), !234)
    #dbg_value(i32 %1, !226, !DIExpression(), !234)
  %3 = icmp ult i32 %0, 2, !dbg !235
  %4 = select i1 %3, i32 1, i32 2, !dbg !236
    #dbg_value(i64 poison, !227, !DIExpression(), !234)
  %5 = sext i32 %0 to i64, !dbg !238
  %6 = getelementptr inbounds i32, ptr @gAdxChannelGainTbl, i64 %5, !dbg !238
  %7 = load i32, ptr %6, align 4, !dbg !238
  %8 = mul nsw i32 %7, %1, !dbg !239
  %9 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !240
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 5796, !dbg !241
  %11 = getelementptr inbounds nuw i32, ptr addrspace(271) %10, i32 %4, !dbg !240
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !240
  %13 = mul nsw i32 %8, %12, !dbg !242
    #dbg_value(i32 %13, !226, !DIExpression(), !234)
    #dbg_value(i32 %13, !226, !DIExpression(DW_OP_constu, 1152, DW_OP_div, DW_OP_stack_value), !234)
    #dbg_value(i32 poison, !228, !DIExpression(), !234)
    #dbg_value(i32 poison, !226, !DIExpression(), !234)
  %14 = icmp slt i32 %13, 1152, !dbg !243
  br i1 %14, label %25, label %15, !dbg !244

15:                                               ; preds = %2
  %16 = udiv i32 %13, 1152, !dbg !245
    #dbg_value(i32 %16, !226, !DIExpression(), !234)
    #dbg_value(i32 poison, !228, !DIExpression(), !234)
    #dbg_value(i32 poison, !226, !DIExpression(), !234)
  %17 = tail call i32 @llvm.usub.sat.i32(i32 128, i32 %16), !dbg !246
  %18 = uitofp nneg i32 %17 to float, !dbg !247
  %19 = fmul float %18, 7.812500e-03, !dbg !248
  %20 = tail call float @Mathf_Sin(float noundef %19) #5, !dbg !249
    #dbg_value(float %20, !229, !DIExpression(), !250)
  %21 = fmul float %20, %20, !dbg !251
  %22 = fmul float %21, 0x3FD1EB8500000000, !dbg !252
  %23 = fmul float %22, -9.600000e+02, !dbg !253
  %24 = fptosi float %23 to i32, !dbg !254
    #dbg_value(i32 %24, !226, !DIExpression(), !234)
  br label %25

25:                                               ; preds = %2, %15
  %26 = phi i32 [ %24, %15 ], [ -960, %2 ], !dbg !255
    #dbg_value(i32 %26, !226, !DIExpression(), !234)
  ret i32 %26, !dbg !256
}

; Function Attrs: noimplicitfloat
declare !dbg !257 dso_local float @Mathf_Sin(float noundef) local_unnamed_addr #1

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local range(i32 -16, 16) i32 @Adx_ConvPan(i32 noundef %0) local_unnamed_addr #2 !dbg !260 {
    #dbg_value(i32 %0, !264, !DIExpression(), !266)
  %2 = tail call i32 @llvm.smax.i32(i32 %0, i32 -64), !dbg !267
  %3 = tail call i32 @llvm.smin.i32(i32 %2, i32 64), !dbg !267
    #dbg_value(i32 %3, !265, !DIExpression(), !266)
    #dbg_value(i32 %3, !264, !DIExpression(), !266)
  %4 = trunc nsw i32 %3 to i8, !dbg !268
  %5 = add nsw i8 %4, -1, !dbg !268
  %6 = sdiv i8 %5, 4, !dbg !268
  %7 = sext i8 %6 to i32, !dbg !268
  ret i32 %7, !dbg !269
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 129) i32 @Adx_CalcVolume(i32 noundef %0, i32 noundef %1) local_unnamed_addr #3 !dbg !270 {
    #dbg_value(i32 %0, !272, !DIExpression(), !276)
    #dbg_value(i32 %1, !273, !DIExpression(), !276)
  %3 = icmp ult i32 %0, 2, !dbg !277
  %4 = select i1 %3, i32 1, i32 2, !dbg !278
    #dbg_value(i64 poison, !274, !DIExpression(), !276)
  %5 = sext i32 %0 to i64, !dbg !280
  %6 = getelementptr inbounds i32, ptr @gAdxChannelGainTbl, i64 %5, !dbg !280
  %7 = load i32, ptr %6, align 4, !dbg !280
  %8 = mul nsw i32 %7, %1, !dbg !281
  %9 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !282
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 5796, !dbg !283
  %11 = getelementptr inbounds nuw i32, ptr addrspace(271) %10, i32 %4, !dbg !282
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !282
  %13 = mul nsw i32 %8, %12, !dbg !284
    #dbg_value(i32 %13, !273, !DIExpression(), !276)
  %14 = sdiv i32 %13, 1152, !dbg !285
    #dbg_value(i32 %14, !273, !DIExpression(), !276)
  %15 = tail call i32 @llvm.smax.i32(i32 %14, i32 0), !dbg !286
  %16 = tail call i32 @llvm.umin.i32(i32 %15, i32 128), !dbg !286
    #dbg_value(i32 %16, !275, !DIExpression(), !276)
    #dbg_value(i32 %16, !273, !DIExpression(), !276)
  ret i32 %16, !dbg !287
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @Adx_Stub265720() local_unnamed_addr #2 !dbg !288 {
  ret i32 0, !dbg !291
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Adx_StopAll() local_unnamed_addr #0 !dbg !292 {
  %1 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gAdxPlayerTbl, i64 56), align 4, !dbg !296
  tail call void @ADXT_Pause(ptr addrspace(271) noundef %1, i32 noundef 0) #5, !dbg !299
  %2 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gAdxPlayerTbl, i64 76), align 4, !dbg !300
  tail call void @ADXT_Pause(ptr addrspace(271) noundef %2, i32 noundef 0) #5, !dbg !301
  %3 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gAdxPlayerTbl, i64 96), align 4, !dbg !302
  tail call void @ADXT_Pause(ptr addrspace(271) noundef %3, i32 noundef 0) #5, !dbg !303
  %4 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gAdxPlayerTbl, i64 116), align 4, !dbg !304
  tail call void @ADXT_Pause(ptr addrspace(271) noundef %4, i32 noundef 0) #5, !dbg !305
    #dbg_value(i64 0, !294, !DIExpression(), !306)
    #dbg_value(i64 0, !154, !DIExpression(), !307)
  %5 = load i1, ptr @sStoryMusicHeld, align 4
  br i1 %5, label %8, label %6, !dbg !311

6:                                                ; preds = %0
  %7 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gAdxPlayerTbl, i64 16), align 4, !dbg !312
  tail call void @ADXT_Stop(ptr addrspace(271) noundef %7) #5, !dbg !313
  br label %8, !dbg !314

8:                                                ; preds = %6, %0
    #dbg_value(i64 1, !294, !DIExpression(), !306)
    #dbg_value(i64 1, !154, !DIExpression(), !307)
  %9 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gAdxPlayerTbl, i64 36), align 4, !dbg !312
  tail call void @ADXT_Stop(ptr addrspace(271) noundef %9) #5, !dbg !313
    #dbg_value(i64 2, !294, !DIExpression(), !306)
    #dbg_value(i64 2, !154, !DIExpression(), !307)
  store i32 0, ptr @sBeamSeWant, align 4, !dbg !315
  store i32 -1, ptr @sBeamSeId, align 4, !dbg !316
  %10 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gAdxPlayerTbl, i64 56), align 4, !dbg !312
  tail call void @ADXT_Stop(ptr addrspace(271) noundef %10) #5, !dbg !313
    #dbg_value(i64 3, !294, !DIExpression(), !306)
    #dbg_value(i64 3, !154, !DIExpression(), !307)
  store i32 0, ptr getelementptr inbounds nuw (i8, ptr @sBeamSeWant, i64 4), align 4, !dbg !317
  store i32 -1, ptr getelementptr inbounds nuw (i8, ptr @sBeamSeId, i64 4), align 4, !dbg !318
  %11 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gAdxPlayerTbl, i64 76), align 4, !dbg !312
  tail call void @ADXT_Stop(ptr addrspace(271) noundef %11) #5, !dbg !313
    #dbg_value(i64 4, !294, !DIExpression(), !306)
    #dbg_value(i64 4, !154, !DIExpression(), !307)
  %12 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gAdxPlayerTbl, i64 96), align 4, !dbg !312
  tail call void @ADXT_Stop(ptr addrspace(271) noundef %12) #5, !dbg !313
    #dbg_value(i64 5, !294, !DIExpression(), !306)
    #dbg_value(i64 5, !154, !DIExpression(), !307)
  %13 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gAdxPlayerTbl, i64 116), align 4, !dbg !312
  tail call void @ADXT_Stop(ptr addrspace(271) noundef %13) #5, !dbg !313
    #dbg_value(i64 6, !294, !DIExpression(), !306)
  br label %14, !dbg !319

14:                                               ; preds = %8, %41
    #dbg_value(i32 1, !295, !DIExpression(), !306)
    #dbg_value(i64 0, !294, !DIExpression(), !306)
  %15 = load i1, ptr @sStoryMusicHeld, align 4
  br i1 %15, label %20, label %16, !dbg !320

16:                                               ; preds = %14
    #dbg_value(i64 0, !325, !DIExpression(), !328)
  %17 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gAdxPlayerTbl, i64 16), align 4, !dbg !331
  %18 = tail call i32 @ADXT_GetStat(ptr addrspace(271) noundef %17) #5, !dbg !332
  %19 = icmp eq i32 %18, 0, !dbg !333
  br i1 %19, label %20, label %41, !dbg !334

20:                                               ; preds = %14, %16
    #dbg_value(i64 1, !294, !DIExpression(), !306)
    #dbg_value(i64 1, !325, !DIExpression(), !328)
  %21 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gAdxPlayerTbl, i64 36), align 4, !dbg !331
  %22 = tail call i32 @ADXT_GetStat(ptr addrspace(271) noundef %21) #5, !dbg !335
  %23 = icmp eq i32 %22, 0, !dbg !336
  br i1 %23, label %24, label %41, !dbg !337

24:                                               ; preds = %20
    #dbg_value(i64 2, !294, !DIExpression(), !306)
    #dbg_value(i64 2, !325, !DIExpression(), !328)
  %25 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gAdxPlayerTbl, i64 56), align 4, !dbg !331
  %26 = tail call i32 @ADXT_GetStat(ptr addrspace(271) noundef %25) #5, !dbg !338
  %27 = icmp eq i32 %26, 0, !dbg !339
  br i1 %27, label %28, label %41, !dbg !340

28:                                               ; preds = %24
    #dbg_value(i64 3, !294, !DIExpression(), !306)
    #dbg_value(i64 3, !325, !DIExpression(), !328)
  %29 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gAdxPlayerTbl, i64 76), align 4, !dbg !331
  %30 = tail call i32 @ADXT_GetStat(ptr addrspace(271) noundef %29) #5, !dbg !341
  %31 = icmp eq i32 %30, 0, !dbg !342
  br i1 %31, label %32, label %41, !dbg !343

32:                                               ; preds = %28
    #dbg_value(i64 4, !294, !DIExpression(), !306)
    #dbg_value(i64 4, !325, !DIExpression(), !328)
  %33 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gAdxPlayerTbl, i64 96), align 4, !dbg !331
  %34 = tail call i32 @ADXT_GetStat(ptr addrspace(271) noundef %33) #5, !dbg !344
  %35 = icmp eq i32 %34, 0, !dbg !345
  br i1 %35, label %36, label %41, !dbg !346

36:                                               ; preds = %32
    #dbg_value(i64 5, !294, !DIExpression(), !306)
    #dbg_value(i64 5, !325, !DIExpression(), !328)
  %37 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gAdxPlayerTbl, i64 116), align 4, !dbg !331
  %38 = tail call i32 @ADXT_GetStat(ptr addrspace(271) noundef %37) #5, !dbg !347
  %39 = icmp eq i32 %38, 0, !dbg !348
  br i1 %39, label %40, label %41, !dbg !349

40:                                               ; preds = %36
    #dbg_value(i64 6, !294, !DIExpression(), !306)
  ret void, !dbg !350

41:                                               ; preds = %36, %32, %28, %24, %20, %16
    #dbg_value(i32 poison, !295, !DIExpression(), !306)
  tail call void @ADXM_ExecMain() #5, !dbg !351
  br label %14, !dbg !319, !llvm.loop !352
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Adx_ResumeSeVoice() local_unnamed_addr #0 !dbg !297 {
  %1 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gAdxPlayerTbl, i64 56), align 4, !dbg !354
  tail call void @ADXT_Pause(ptr addrspace(271) noundef %1, i32 noundef 0) #5, !dbg !355
  %2 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gAdxPlayerTbl, i64 76), align 4, !dbg !356
  tail call void @ADXT_Pause(ptr addrspace(271) noundef %2, i32 noundef 0) #5, !dbg !357
  %3 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gAdxPlayerTbl, i64 96), align 4, !dbg !358
  tail call void @ADXT_Pause(ptr addrspace(271) noundef %3, i32 noundef 0) #5, !dbg !359
  %4 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gAdxPlayerTbl, i64 116), align 4, !dbg !360
  tail call void @ADXT_Pause(ptr addrspace(271) noundef %4, i32 noundef 0) #5, !dbg !361
  ret void, !dbg !362
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @Adx_GetStat(i32 noundef %0) local_unnamed_addr #0 !dbg !326 {
    #dbg_value(i32 %0, !325, !DIExpression(), !363)
  %2 = sext i32 %0 to i64, !dbg !364
  %3 = getelementptr inbounds %struct.AdxPlayer, ptr @gAdxPlayerTbl, i64 %2, !dbg !364
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 16, !dbg !365
  %5 = load ptr addrspace(271), ptr %4, align 4, !dbg !365
  %6 = tail call i32 @ADXT_GetStat(ptr addrspace(271) noundef %5) #5, !dbg !366
  ret i32 %6, !dbg !367
}

; Function Attrs: noimplicitfloat
declare !dbg !368 dso_local void @ADXM_ExecMain() local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Adx_PauseSeVoice() local_unnamed_addr #0 !dbg !369 {
  %1 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gAdxPlayerTbl, i64 56), align 4, !dbg !370
  tail call void @ADXT_Pause(ptr addrspace(271) noundef %1, i32 noundef 1) #5, !dbg !371
  %2 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gAdxPlayerTbl, i64 76), align 4, !dbg !372
  tail call void @ADXT_Pause(ptr addrspace(271) noundef %2, i32 noundef 1) #5, !dbg !373
  %3 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gAdxPlayerTbl, i64 96), align 4, !dbg !374
  tail call void @ADXT_Pause(ptr addrspace(271) noundef %3, i32 noundef 1) #5, !dbg !375
  %4 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gAdxPlayerTbl, i64 116), align 4, !dbg !376
  tail call void @ADXT_Pause(ptr addrspace(271) noundef %4, i32 noundef 1) #5, !dbg !377
  ret void, !dbg !378
}

; Function Attrs: noimplicitfloat
declare !dbg !379 dso_local void @ADXT_Pause(ptr addrspace(271) noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Adx_Play(i32 noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #0 !dbg !66 {
    #dbg_value(i32 %0, !65, !DIExpression(), !382)
    #dbg_value(i32 %1, !70, !DIExpression(), !382)
    #dbg_value(i32 %2, !71, !DIExpression(), !382)
    #dbg_value(i32 %3, !72, !DIExpression(), !382)
  %5 = icmp eq i32 %0, 0, !dbg !383
  %6 = load i1, ptr @sStoryMusicHeld, align 4
  %7 = select i1 %5, i1 %6, i1 false, !dbg !384
  br i1 %7, label %52, label %8, !dbg !384

8:                                                ; preds = %4
  switch i32 %0, label %21 [
    i32 4, label %9
    i32 5, label %15
  ], !dbg !385

9:                                                ; preds = %8
  %10 = tail call i32 @BtlScript_IsSlotBusy(i32 noundef 0, i32 noundef 0) #5, !dbg !386
  %11 = icmp eq i32 %10, 0, !dbg !389
  br i1 %11, label %12, label %52, !dbg !390

12:                                               ; preds = %9
  %13 = tail call i32 @BtlScript_IsSlotBusy(i32 noundef 0, i32 noundef 1) #5, !dbg !391
  %14 = icmp eq i32 %13, 0, !dbg !393
  br i1 %14, label %21, label %52, !dbg !394

15:                                               ; preds = %8
  %16 = tail call i32 @BtlScript_IsSlotBusy(i32 noundef 1, i32 noundef 0) #5, !dbg !395
  %17 = icmp eq i32 %16, 0, !dbg !397
  br i1 %17, label %18, label %52, !dbg !398

18:                                               ; preds = %15
  %19 = tail call i32 @BtlScript_IsSlotBusy(i32 noundef 1, i32 noundef 1) #5, !dbg !399
  %20 = icmp eq i32 %19, 0, !dbg !401
  br i1 %20, label %21, label %52, !dbg !402

21:                                               ; preds = %18, %12, %8
    #dbg_value(i32 %0, !75, !DIExpression(), !403)
    #dbg_value(i32 %3, !78, !DIExpression(), !403)
    #dbg_value(i32 %3, !79, !DIExpression(), !403)
    #dbg_value(i32 %3, !264, !DIExpression(), !405)
  %22 = tail call i32 @llvm.smax.i32(i32 %3, i32 -64), !dbg !407
  %23 = tail call i32 @llvm.smin.i32(i32 %22, i32 64), !dbg !407
    #dbg_value(i32 %23, !265, !DIExpression(), !405)
    #dbg_value(i32 %23, !264, !DIExpression(), !405)
  %24 = trunc nsw i32 %23 to i8, !dbg !408
  %25 = add nsw i8 %24, -1, !dbg !408
  %26 = sdiv i8 %25, 4, !dbg !408
  %27 = sext i8 %26 to i32, !dbg !408
    #dbg_value(i32 %27, !80, !DIExpression(), !409)
  %28 = sext i32 %0 to i64, !dbg !410
  %29 = getelementptr inbounds %struct.AdxPlayer, ptr @gAdxPlayerTbl, i64 %28, !dbg !410
  %30 = getelementptr inbounds nuw i8, ptr %29, i64 16, !dbg !411
  %31 = load ptr addrspace(271), ptr %30, align 4, !dbg !412
    #dbg_value(ptr addrspace(271) %31, !82, !DIExpression(), !409)
  tail call void @ADXT_SetOutPan(ptr addrspace(271) noundef %31, i32 noundef 0, i32 noundef %27) #5, !dbg !413
    #dbg_value(i32 %23, !265, !DIExpression(), !414)
    #dbg_value(i32 %23, !264, !DIExpression(), !414)
    #dbg_value(i32 %27, !86, !DIExpression(), !416)
  %32 = load ptr addrspace(271), ptr %30, align 4, !dbg !417
    #dbg_value(ptr addrspace(271) %32, !88, !DIExpression(), !416)
  tail call void @ADXT_SetOutPan(ptr addrspace(271) noundef %32, i32 noundef 1, i32 noundef %27) #5, !dbg !418
  tail call void @Adx_SetVolume(i32 noundef %0, i32 noundef %2) #6, !dbg !419
  %33 = load ptr addrspace(271), ptr %30, align 4, !dbg !420
  tail call void @ADXT_Pause(ptr addrspace(271) noundef %33, i32 noundef 0) #5, !dbg !421
  %34 = load ptr addrspace(271), ptr %30, align 4, !dbg !422
  tail call void @File_StartAdxById(ptr addrspace(271) noundef %34, i32 noundef %1) #5, !dbg !423
    #dbg_value(i32 %0, !129, !DIExpression(), !424)
    #dbg_value(i32 %1, !134, !DIExpression(), !424)
  %35 = and i32 %0, -2, !dbg !426
  %36 = icmp eq i32 %35, 2, !dbg !426
  br i1 %36, label %37, label %52, !dbg !426

37:                                               ; preds = %21
  %38 = add nsw i32 %0, -2, !dbg !427
    #dbg_value(i32 %38, !135, !DIExpression(), !428)
  %39 = zext nneg i32 %38 to i64, !dbg !429
  %40 = getelementptr inbounds nuw i32, ptr @sBeamSeId, i64 %39, !dbg !429
  store i32 %1, ptr %40, align 4, !dbg !430
  %41 = icmp eq i32 %1, 36144, !dbg !431
  br i1 %41, label %42, label %52, !dbg !433

42:                                               ; preds = %37
  %43 = getelementptr inbounds nuw i32, ptr @sBeamSeWant, i64 %39, !dbg !434
  %44 = load i32, ptr %43, align 4, !dbg !434
  %45 = icmp eq i32 %44, 0, !dbg !435
  br i1 %45, label %52, label %46, !dbg !436

46:                                               ; preds = %42
  %47 = zext nneg i32 %0 to i64, !dbg !437
  %48 = getelementptr inbounds nuw %struct.AdxPlayer, ptr @gAdxPlayerTbl, i64 %47, !dbg !437
  %49 = getelementptr inbounds nuw i8, ptr %48, i64 16, !dbg !438
  %50 = load ptr addrspace(271), ptr %49, align 4, !dbg !438
  %51 = addrspacecast ptr addrspace(271) %50 to ptr, !dbg !437
  tail call void @Port_AdxRepeat(ptr noundef %51) #5, !dbg !439
  br label %52, !dbg !439

52:                                               ; preds = %46, %42, %37, %21, %18, %15, %12, %9, %4
  ret void, !dbg !440
}

; Function Attrs: noimplicitfloat
declare !dbg !441 dso_local i32 @BtlScript_IsSlotBusy(i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Adx_SetPan(i32 noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !76 {
    #dbg_value(i32 %0, !75, !DIExpression(), !442)
    #dbg_value(i32 %1, !78, !DIExpression(), !442)
    #dbg_value(i32 %2, !79, !DIExpression(), !442)
    #dbg_value(i32 %1, !264, !DIExpression(), !443)
  %4 = tail call i32 @llvm.smax.i32(i32 %1, i32 -64), !dbg !445
  %5 = tail call i32 @llvm.smin.i32(i32 %4, i32 64), !dbg !445
    #dbg_value(i32 %5, !265, !DIExpression(), !443)
    #dbg_value(i32 %5, !264, !DIExpression(), !443)
  %6 = trunc nsw i32 %5 to i8, !dbg !446
  %7 = add nsw i8 %6, -1, !dbg !446
  %8 = sdiv i8 %7, 4, !dbg !446
  %9 = sext i8 %8 to i32, !dbg !446
    #dbg_value(i32 %9, !80, !DIExpression(), !447)
  %10 = sext i32 %0 to i64, !dbg !448
  %11 = getelementptr inbounds %struct.AdxPlayer, ptr @gAdxPlayerTbl, i64 %10, !dbg !448
  %12 = getelementptr inbounds nuw i8, ptr %11, i64 16, !dbg !449
  %13 = load ptr addrspace(271), ptr %12, align 4, !dbg !450
    #dbg_value(ptr addrspace(271) %13, !82, !DIExpression(), !447)
  tail call void @ADXT_SetOutPan(ptr addrspace(271) noundef %13, i32 noundef 0, i32 noundef %9) #5, !dbg !451
    #dbg_value(i32 %2, !264, !DIExpression(), !452)
  %14 = tail call i32 @llvm.smax.i32(i32 %2, i32 -64), !dbg !454
  %15 = tail call i32 @llvm.smin.i32(i32 %14, i32 64), !dbg !454
    #dbg_value(i32 %15, !265, !DIExpression(), !452)
    #dbg_value(i32 %15, !264, !DIExpression(), !452)
  %16 = trunc nsw i32 %15 to i8, !dbg !455
  %17 = add nsw i8 %16, -1, !dbg !455
  %18 = sdiv i8 %17, 4, !dbg !455
  %19 = sext i8 %18 to i32, !dbg !455
    #dbg_value(i32 %19, !86, !DIExpression(), !456)
  %20 = load ptr addrspace(271), ptr %12, align 4, !dbg !457
    #dbg_value(ptr addrspace(271) %20, !88, !DIExpression(), !456)
  tail call void @ADXT_SetOutPan(ptr addrspace(271) noundef %20, i32 noundef 1, i32 noundef %19) #5, !dbg !458
  ret void, !dbg !459
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Adx_SetVolume(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !460 {
    #dbg_value(i32 %0, !462, !DIExpression(), !468)
    #dbg_value(i32 %1, !463, !DIExpression(), !468)
  %3 = sext i32 %0 to i64, !dbg !469
  %4 = getelementptr inbounds %struct.AdxPlayer, ptr @gAdxPlayerTbl, i64 %3, !dbg !469
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 16, !dbg !470
  %6 = load ptr addrspace(271), ptr %5, align 4, !dbg !471
    #dbg_value(ptr addrspace(271) %6, !464, !DIExpression(), !468)
    #dbg_value(i32 %0, !225, !DIExpression(), !472)
    #dbg_value(i32 %1, !226, !DIExpression(), !472)
  %7 = icmp ult i32 %0, 2, !dbg !474
  %8 = select i1 %7, i32 1, i32 2, !dbg !475
    #dbg_value(i64 poison, !227, !DIExpression(), !472)
  %9 = getelementptr inbounds i32, ptr @gAdxChannelGainTbl, i64 %3, !dbg !476
  %10 = load i32, ptr %9, align 4, !dbg !476
  %11 = mul nsw i32 %10, %1, !dbg !477
  %12 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !478
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 5796, !dbg !479
  %14 = getelementptr inbounds nuw i32, ptr addrspace(271) %13, i32 %8, !dbg !478
  %15 = load i32, ptr addrspace(271) %14, align 4, !dbg !478
  %16 = mul nsw i32 %11, %15, !dbg !480
    #dbg_value(i32 %16, !226, !DIExpression(), !472)
    #dbg_value(i32 %16, !226, !DIExpression(DW_OP_constu, 1152, DW_OP_div, DW_OP_stack_value), !472)
    #dbg_value(i32 poison, !228, !DIExpression(), !472)
    #dbg_value(i32 poison, !226, !DIExpression(), !472)
  %17 = icmp slt i32 %16, 1152, !dbg !481
  br i1 %17, label %28, label %18, !dbg !482

18:                                               ; preds = %2
  %19 = udiv i32 %16, 1152, !dbg !483
    #dbg_value(i32 %19, !226, !DIExpression(), !472)
    #dbg_value(i32 poison, !228, !DIExpression(), !472)
    #dbg_value(i32 poison, !226, !DIExpression(), !472)
  %20 = tail call i32 @llvm.usub.sat.i32(i32 128, i32 %19), !dbg !484
  %21 = uitofp nneg i32 %20 to float, !dbg !485
  %22 = fmul float %21, 7.812500e-03, !dbg !486
  %23 = tail call float @Mathf_Sin(float noundef %22) #5, !dbg !487
    #dbg_value(float %23, !229, !DIExpression(), !488)
  %24 = fmul float %23, %23, !dbg !489
  %25 = fmul float %24, 0x3FD1EB8500000000, !dbg !490
  %26 = fmul float %25, -9.600000e+02, !dbg !491
  %27 = fptosi float %26 to i32, !dbg !492
    #dbg_value(i32 %27, !226, !DIExpression(), !472)
  br label %28

28:                                               ; preds = %2, %18
  %29 = phi i32 [ %27, %18 ], [ -960, %2 ], !dbg !493
    #dbg_value(i32 %29, !226, !DIExpression(), !472)
    #dbg_value(i32 %29, !465, !DIExpression(), !494)
    #dbg_value(ptr addrspace(271) %6, !467, !DIExpression(), !494)
  tail call void @ADXT_SetOutVol(ptr addrspace(271) noundef %6, i32 noundef %29) #5, !dbg !495
  ret void, !dbg !496
}

; Function Attrs: noimplicitfloat
declare !dbg !497 dso_local void @File_StartAdxById(ptr addrspace(271) noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !498 dso_local void @ADXT_Stop(ptr addrspace(271) noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Adx_PlayPaused(i32 noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #0 !dbg !501 {
    #dbg_value(i32 %0, !503, !DIExpression(), !507)
    #dbg_value(i32 %1, !504, !DIExpression(), !507)
    #dbg_value(i32 %2, !505, !DIExpression(), !507)
    #dbg_value(i32 %3, !506, !DIExpression(), !507)
    #dbg_value(i32 %0, !75, !DIExpression(), !508)
    #dbg_value(i32 %3, !78, !DIExpression(), !508)
    #dbg_value(i32 %3, !79, !DIExpression(), !508)
    #dbg_value(i32 %3, !264, !DIExpression(), !510)
  %5 = tail call i32 @llvm.smax.i32(i32 %3, i32 -64), !dbg !512
  %6 = tail call i32 @llvm.smin.i32(i32 %5, i32 64), !dbg !512
    #dbg_value(i32 %6, !265, !DIExpression(), !510)
    #dbg_value(i32 %6, !264, !DIExpression(), !510)
  %7 = trunc nsw i32 %6 to i8, !dbg !513
  %8 = add nsw i8 %7, -1, !dbg !513
  %9 = sdiv i8 %8, 4, !dbg !513
  %10 = sext i8 %9 to i32, !dbg !513
    #dbg_value(i32 %10, !80, !DIExpression(), !514)
  %11 = sext i32 %0 to i64, !dbg !515
  %12 = getelementptr inbounds %struct.AdxPlayer, ptr @gAdxPlayerTbl, i64 %11, !dbg !515
  %13 = getelementptr inbounds nuw i8, ptr %12, i64 16, !dbg !516
  %14 = load ptr addrspace(271), ptr %13, align 4, !dbg !517
    #dbg_value(ptr addrspace(271) %14, !82, !DIExpression(), !514)
  tail call void @ADXT_SetOutPan(ptr addrspace(271) noundef %14, i32 noundef 0, i32 noundef %10) #5, !dbg !518
    #dbg_value(i32 %3, !264, !DIExpression(), !519)
    #dbg_value(i32 %6, !265, !DIExpression(), !519)
    #dbg_value(i32 %6, !264, !DIExpression(), !519)
    #dbg_value(i32 %10, !86, !DIExpression(), !521)
  %15 = load ptr addrspace(271), ptr %13, align 4, !dbg !522
    #dbg_value(ptr addrspace(271) %15, !88, !DIExpression(), !521)
  tail call void @ADXT_SetOutPan(ptr addrspace(271) noundef %15, i32 noundef 1, i32 noundef %10) #5, !dbg !523
  tail call void @Adx_SetVolume(i32 noundef %0, i32 noundef %2) #6, !dbg !524
  %16 = load ptr addrspace(271), ptr %13, align 4, !dbg !525
  tail call void @ADXT_Pause(ptr addrspace(271) noundef %16, i32 noundef 1) #5, !dbg !526
  %17 = load ptr addrspace(271), ptr %13, align 4, !dbg !527
  tail call void @File_StartAdxById(ptr addrspace(271) noundef %17, i32 noundef %1) #5, !dbg !528
    #dbg_value(i32 %0, !129, !DIExpression(), !529)
    #dbg_value(i32 %1, !134, !DIExpression(), !529)
  %18 = and i32 %0, -2, !dbg !531
  %19 = icmp eq i32 %18, 2, !dbg !531
  br i1 %19, label %20, label %35, !dbg !531

20:                                               ; preds = %4
  %21 = add nsw i32 %0, -2, !dbg !532
    #dbg_value(i32 %21, !135, !DIExpression(), !533)
  %22 = zext nneg i32 %21 to i64, !dbg !534
  %23 = getelementptr inbounds nuw i32, ptr @sBeamSeId, i64 %22, !dbg !534
  store i32 %1, ptr %23, align 4, !dbg !535
  %24 = icmp eq i32 %1, 36144, !dbg !536
  br i1 %24, label %25, label %35, !dbg !537

25:                                               ; preds = %20
  %26 = getelementptr inbounds nuw i32, ptr @sBeamSeWant, i64 %22, !dbg !538
  %27 = load i32, ptr %26, align 4, !dbg !538
  %28 = icmp eq i32 %27, 0, !dbg !539
  br i1 %28, label %35, label %29, !dbg !540

29:                                               ; preds = %25
  %30 = zext nneg i32 %0 to i64, !dbg !541
  %31 = getelementptr inbounds nuw %struct.AdxPlayer, ptr @gAdxPlayerTbl, i64 %30, !dbg !541
  %32 = getelementptr inbounds nuw i8, ptr %31, i64 16, !dbg !542
  %33 = load ptr addrspace(271), ptr %32, align 4, !dbg !542
  %34 = addrspacecast ptr addrspace(271) %33 to ptr, !dbg !541
  tail call void @Port_AdxRepeat(ptr noundef %34) #5, !dbg !543
  br label %35, !dbg !543

35:                                               ; preds = %4, %20, %25, %29
  ret void, !dbg !544
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Adx_PlayFilePaused(i32 noundef %0, ptr noundef %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #0 !dbg !545 {
    #dbg_value(i32 %0, !551, !DIExpression(), !555)
    #dbg_value(ptr %1, !552, !DIExpression(), !555)
    #dbg_value(i32 %2, !553, !DIExpression(), !555)
    #dbg_value(i32 %3, !554, !DIExpression(), !555)
    #dbg_value(i32 %0, !75, !DIExpression(), !556)
    #dbg_value(i32 %3, !78, !DIExpression(), !556)
    #dbg_value(i32 %3, !79, !DIExpression(), !556)
    #dbg_value(i32 %3, !264, !DIExpression(), !558)
  %5 = tail call i32 @llvm.smax.i32(i32 %3, i32 -64), !dbg !560
  %6 = tail call i32 @llvm.smin.i32(i32 %5, i32 64), !dbg !560
    #dbg_value(i32 %6, !265, !DIExpression(), !558)
    #dbg_value(i32 %6, !264, !DIExpression(), !558)
  %7 = trunc nsw i32 %6 to i8, !dbg !561
  %8 = add nsw i8 %7, -1, !dbg !561
  %9 = sdiv i8 %8, 4, !dbg !561
  %10 = sext i8 %9 to i32, !dbg !561
    #dbg_value(i32 %10, !80, !DIExpression(), !562)
  %11 = sext i32 %0 to i64, !dbg !563
  %12 = getelementptr inbounds %struct.AdxPlayer, ptr @gAdxPlayerTbl, i64 %11, !dbg !563
  %13 = getelementptr inbounds nuw i8, ptr %12, i64 16, !dbg !564
  %14 = load ptr addrspace(271), ptr %13, align 4, !dbg !565
    #dbg_value(ptr addrspace(271) %14, !82, !DIExpression(), !562)
  tail call void @ADXT_SetOutPan(ptr addrspace(271) noundef %14, i32 noundef 0, i32 noundef %10) #5, !dbg !566
    #dbg_value(i32 %3, !264, !DIExpression(), !567)
    #dbg_value(i32 %6, !265, !DIExpression(), !567)
    #dbg_value(i32 %6, !264, !DIExpression(), !567)
    #dbg_value(i32 %10, !86, !DIExpression(), !569)
  %15 = load ptr addrspace(271), ptr %13, align 4, !dbg !570
    #dbg_value(ptr addrspace(271) %15, !88, !DIExpression(), !569)
  tail call void @ADXT_SetOutPan(ptr addrspace(271) noundef %15, i32 noundef 1, i32 noundef %10) #5, !dbg !571
  tail call void @Adx_SetVolume(i32 noundef %0, i32 noundef %2) #6, !dbg !572
  %16 = load ptr addrspace(271), ptr %13, align 4, !dbg !573
  tail call void @ADXT_Pause(ptr addrspace(271) noundef %16, i32 noundef 1) #5, !dbg !574
  %17 = load ptr addrspace(271), ptr %13, align 4, !dbg !575
  tail call void @ADXT_StartFname(ptr addrspace(271) noundef %17, ptr noundef %1) #5, !dbg !576
    #dbg_value(i32 %0, !129, !DIExpression(), !577)
    #dbg_value(i32 -1, !134, !DIExpression(), !577)
  %18 = and i32 %0, -2, !dbg !579
  %19 = icmp eq i32 %18, 2, !dbg !579
  br i1 %19, label %20, label %24, !dbg !579

20:                                               ; preds = %4
    #dbg_value(i32 %0, !135, !DIExpression(DW_OP_constu, 2, DW_OP_minus, DW_OP_stack_value), !580)
  %21 = zext nneg i32 %0 to i64, !dbg !581
  %22 = getelementptr i32, ptr @sBeamSeId, i64 %21, !dbg !581
  %23 = getelementptr i8, ptr %22, i64 -8, !dbg !581
  store i32 -1, ptr %23, align 4, !dbg !582
  br label %24, !dbg !583

24:                                               ; preds = %4, %20
  ret void, !dbg !584
}

; Function Attrs: noimplicitfloat
declare !dbg !585 dso_local void @ADXT_StartFname(ptr addrspace(271) noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Adx_Resume(i32 noundef %0) local_unnamed_addr #0 !dbg !588 {
    #dbg_value(i32 %0, !590, !DIExpression(), !591)
  %2 = sext i32 %0 to i64, !dbg !592
  %3 = getelementptr inbounds %struct.AdxPlayer, ptr @gAdxPlayerTbl, i64 %2, !dbg !592
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 16, !dbg !593
  %5 = load ptr addrspace(271), ptr %4, align 4, !dbg !593
  tail call void @ADXT_Pause(ptr addrspace(271) noundef %5, i32 noundef 0) #5, !dbg !594
  ret void, !dbg !595
}

; Function Attrs: noimplicitfloat
declare !dbg !596 dso_local void @ADXT_SetOutVol(ptr addrspace(271) noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !597 dso_local i32 @ADXT_GetStat(ptr addrspace(271) noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @Adx_IsStopped(i32 noundef %0) local_unnamed_addr #0 !dbg !600 {
    #dbg_value(i32 %0, !602, !DIExpression(), !604)
    #dbg_value(i32 %0, !325, !DIExpression(), !605)
  %2 = sext i32 %0 to i64, !dbg !607
  %3 = getelementptr inbounds %struct.AdxPlayer, ptr @gAdxPlayerTbl, i64 %2, !dbg !607
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 16, !dbg !608
  %5 = load ptr addrspace(271), ptr %4, align 4, !dbg !608
  %6 = tail call i32 @ADXT_GetStat(ptr addrspace(271) noundef %5) #5, !dbg !609
  %7 = icmp eq i32 %6, 0, !dbg !610
  %8 = icmp eq i32 %6, 5, !dbg !610
  %9 = or i1 %7, %8, !dbg !610
  %10 = zext i1 %9 to i32, !dbg !610
    #dbg_value(i32 %10, !603, !DIExpression(), !604)
  ret i32 %10, !dbg !611
}

; Function Attrs: noimplicitfloat
declare !dbg !612 dso_local void @ADXT_SetOutPan(ptr addrspace(271) noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Adx_FadeOutStep(i32 noundef %0) local_unnamed_addr #0 !dbg !615 {
    #dbg_value(i32 %0, !617, !DIExpression(), !620)
  %2 = icmp eq i32 %0, 0, !dbg !621
  %3 = load i1, ptr @sStoryMusicHeld, align 4
  %4 = select i1 %2, i1 %3, i1 false, !dbg !623
  br i1 %4, label %16, label %5, !dbg !623

5:                                                ; preds = %1
    #dbg_value(i32 -960, !618, !DIExpression(), !620)
  %6 = sext i32 %0 to i64, !dbg !624
  %7 = getelementptr inbounds %struct.AdxPlayer, ptr @gAdxPlayerTbl, i64 %6, !dbg !624
  %8 = getelementptr inbounds nuw i8, ptr %7, i64 16, !dbg !625
  %9 = load ptr addrspace(271), ptr %8, align 4, !dbg !625
  %10 = tail call i32 @ADXT_GetOutVol(ptr addrspace(271) noundef %9) #5, !dbg !626
    #dbg_value(i32 %10, !619, !DIExpression(), !620)
  %11 = icmp sgt i32 %10, -960, !dbg !627
  br i1 %11, label %12, label %16, !dbg !629

12:                                               ; preds = %5
    #dbg_value(i32 %10, !619, !DIExpression(DW_OP_constu, 120, DW_OP_minus, DW_OP_stack_value), !620)
  %13 = tail call i32 @llvm.smax.i32(i32 %10, i32 -840), !dbg !630
  %14 = add nsw i32 %13, -120, !dbg !630
    #dbg_value(i32 %14, !619, !DIExpression(), !620)
  %15 = load ptr addrspace(271), ptr %8, align 4, !dbg !633
  tail call void @ADXT_SetOutVol(ptr addrspace(271) noundef %15, i32 noundef %14) #5, !dbg !634
  br label %16, !dbg !635

16:                                               ; preds = %5, %12, %1
  ret void, !dbg !636
}

; Function Attrs: noimplicitfloat
declare !dbg !637 dso_local i32 @ADXT_GetOutVol(ptr addrspace(271) noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Adx_SetMono(i32 noundef %0) local_unnamed_addr #0 !dbg !638 {
    #dbg_value(i32 %0, !640, !DIExpression(), !641)
  %2 = icmp ne i32 %0, 0, !dbg !642
  %3 = zext i1 %2 to i32, !dbg !642
  tail call void @ADXT_SetOutputMono(i32 noundef %3) #5, !dbg !643
  ret void, !dbg !644
}

; Function Attrs: noimplicitfloat
declare !dbg !645 dso_local void @ADXT_SetOutputMono(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Bgm_PlayEx(i32 noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !57 {
    #dbg_value(i32 %0, !56, !DIExpression(), !646)
    #dbg_value(i32 %1, !61, !DIExpression(), !646)
    #dbg_value(i32 %2, !62, !DIExpression(), !646)
    #dbg_value(i32 0, !65, !DIExpression(), !647)
    #dbg_value(i32 %0, !70, !DIExpression(), !647)
    #dbg_value(i32 %1, !71, !DIExpression(), !647)
    #dbg_value(i32 %2, !72, !DIExpression(), !647)
  %4 = load i1, ptr @sStoryMusicHeld, align 4
  br i1 %4, label %16, label %5, !dbg !649

5:                                                ; preds = %3
    #dbg_value(i32 0, !75, !DIExpression(), !650)
    #dbg_value(i32 %2, !78, !DIExpression(), !650)
    #dbg_value(i32 %2, !79, !DIExpression(), !650)
    #dbg_value(i32 %2, !264, !DIExpression(), !652)
  %6 = tail call i32 @llvm.smax.i32(i32 %2, i32 -64), !dbg !654
  %7 = tail call i32 @llvm.smin.i32(i32 %6, i32 64), !dbg !654
    #dbg_value(i32 %7, !265, !DIExpression(), !652)
    #dbg_value(i32 %7, !264, !DIExpression(), !652)
  %8 = trunc nsw i32 %7 to i8, !dbg !655
  %9 = add nsw i8 %8, -1, !dbg !655
  %10 = sdiv i8 %9, 4, !dbg !655
  %11 = sext i8 %10 to i32, !dbg !655
    #dbg_value(i32 %11, !80, !DIExpression(), !656)
  %12 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gAdxPlayerTbl, i64 16), align 4, !dbg !657
    #dbg_value(ptr addrspace(271) %12, !82, !DIExpression(), !656)
  tail call void @ADXT_SetOutPan(ptr addrspace(271) noundef %12, i32 noundef 0, i32 noundef %11) #5, !dbg !658
    #dbg_value(i32 %7, !265, !DIExpression(), !659)
    #dbg_value(i32 %7, !264, !DIExpression(), !659)
    #dbg_value(i32 %11, !86, !DIExpression(), !661)
  %13 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gAdxPlayerTbl, i64 16), align 4, !dbg !662
    #dbg_value(ptr addrspace(271) %13, !88, !DIExpression(), !661)
  tail call void @ADXT_SetOutPan(ptr addrspace(271) noundef %13, i32 noundef 1, i32 noundef %11) #5, !dbg !663
  tail call void @Adx_SetVolume(i32 noundef 0, i32 noundef %1) #6, !dbg !664
  %14 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gAdxPlayerTbl, i64 16), align 4, !dbg !665
  tail call void @ADXT_Pause(ptr addrspace(271) noundef %14, i32 noundef 0) #5, !dbg !666
  %15 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gAdxPlayerTbl, i64 16), align 4, !dbg !667
  tail call void @File_StartAdxById(ptr addrspace(271) noundef %15, i32 noundef %0) #5, !dbg !668
    #dbg_value(i32 0, !129, !DIExpression(), !669)
    #dbg_value(i32 %0, !134, !DIExpression(), !669)
  br label %16, !dbg !671

16:                                               ; preds = %3, %5
  ret void, !dbg !672
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Bgm_SetVolume(i32 noundef %0) local_unnamed_addr #0 !dbg !673 {
    #dbg_value(i32 %0, !675, !DIExpression(), !676)
  tail call void @Adx_SetVolume(i32 noundef 0, i32 noundef %0) #6, !dbg !677
  ret void, !dbg !678
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @Bgm_GetStat() local_unnamed_addr #0 !dbg !679 {
    #dbg_value(i32 0, !325, !DIExpression(), !680)
  %1 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gAdxPlayerTbl, i64 16), align 4, !dbg !682
  %2 = tail call i32 @ADXT_GetStat(ptr addrspace(271) noundef %1) #5, !dbg !683
  ret i32 %2, !dbg !684
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @Bgm_IsStopped() local_unnamed_addr #0 !dbg !685 {
    #dbg_value(i32 0, !602, !DIExpression(), !686)
    #dbg_value(i32 0, !325, !DIExpression(), !688)
  %1 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gAdxPlayerTbl, i64 16), align 4, !dbg !690
  %2 = tail call i32 @ADXT_GetStat(ptr addrspace(271) noundef %1) #5, !dbg !691
  %3 = icmp eq i32 %2, 0, !dbg !692
  %4 = icmp eq i32 %2, 5, !dbg !692
  %5 = or i1 %3, %4, !dbg !692
  %6 = zext i1 %5 to i32, !dbg !692
    #dbg_value(i32 %6, !603, !DIExpression(), !686)
  ret i32 %6, !dbg !693
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Bgm_FadeOutStep() local_unnamed_addr #0 !dbg !694 {
    #dbg_value(i32 0, !617, !DIExpression(), !695)
  %1 = load i1, ptr @sStoryMusicHeld, align 4
  br i1 %1, label %10, label %2, !dbg !697

2:                                                ; preds = %0
    #dbg_value(i32 -960, !618, !DIExpression(), !695)
  %3 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gAdxPlayerTbl, i64 16), align 4, !dbg !698
  %4 = tail call i32 @ADXT_GetOutVol(ptr addrspace(271) noundef %3) #5, !dbg !699
    #dbg_value(i32 %4, !619, !DIExpression(), !695)
  %5 = icmp sgt i32 %4, -960, !dbg !700
  br i1 %5, label %6, label %10, !dbg !701

6:                                                ; preds = %2
    #dbg_value(i32 %4, !619, !DIExpression(DW_OP_constu, 120, DW_OP_minus, DW_OP_stack_value), !695)
  %7 = tail call i32 @llvm.smax.i32(i32 %4, i32 -840), !dbg !702
  %8 = add nsw i32 %7, -120, !dbg !702
    #dbg_value(i32 %8, !619, !DIExpression(), !695)
  %9 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gAdxPlayerTbl, i64 16), align 4, !dbg !703
  tail call void @ADXT_SetOutVol(ptr addrspace(271) noundef %9, i32 noundef %8) #5, !dbg !704
  br label %10, !dbg !705

10:                                               ; preds = %0, %2, %6
  ret void, !dbg !706
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @MapBgm_PlayEx(i32 noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !707 {
    #dbg_value(i32 %0, !709, !DIExpression(), !712)
    #dbg_value(i32 %1, !710, !DIExpression(), !712)
    #dbg_value(i32 %2, !711, !DIExpression(), !712)
    #dbg_value(i32 1, !65, !DIExpression(), !713)
    #dbg_value(i32 %0, !70, !DIExpression(), !713)
    #dbg_value(i32 %1, !71, !DIExpression(), !713)
    #dbg_value(i32 %2, !72, !DIExpression(), !713)
    #dbg_value(i32 1, !75, !DIExpression(), !715)
    #dbg_value(i32 %2, !78, !DIExpression(), !715)
    #dbg_value(i32 %2, !79, !DIExpression(), !715)
    #dbg_value(i32 %2, !264, !DIExpression(), !717)
  %4 = tail call i32 @llvm.smax.i32(i32 %2, i32 -64), !dbg !719
  %5 = tail call i32 @llvm.smin.i32(i32 %4, i32 64), !dbg !719
    #dbg_value(i32 %5, !265, !DIExpression(), !717)
    #dbg_value(i32 %5, !264, !DIExpression(), !717)
  %6 = trunc nsw i32 %5 to i8, !dbg !720
  %7 = add nsw i8 %6, -1, !dbg !720
  %8 = sdiv i8 %7, 4, !dbg !720
  %9 = sext i8 %8 to i32, !dbg !720
    #dbg_value(i32 %9, !80, !DIExpression(), !721)
  %10 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gAdxPlayerTbl, i64 36), align 4, !dbg !722
    #dbg_value(ptr addrspace(271) %10, !82, !DIExpression(), !721)
  tail call void @ADXT_SetOutPan(ptr addrspace(271) noundef %10, i32 noundef 0, i32 noundef %9) #5, !dbg !723
    #dbg_value(i32 %5, !265, !DIExpression(), !724)
    #dbg_value(i32 %5, !264, !DIExpression(), !724)
    #dbg_value(i32 %9, !86, !DIExpression(), !726)
  %11 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gAdxPlayerTbl, i64 36), align 4, !dbg !727
    #dbg_value(ptr addrspace(271) %11, !88, !DIExpression(), !726)
  tail call void @ADXT_SetOutPan(ptr addrspace(271) noundef %11, i32 noundef 1, i32 noundef %9) #5, !dbg !728
  tail call void @Adx_SetVolume(i32 noundef 1, i32 noundef %1) #6, !dbg !729
  %12 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gAdxPlayerTbl, i64 36), align 4, !dbg !730
  tail call void @ADXT_Pause(ptr addrspace(271) noundef %12, i32 noundef 0) #5, !dbg !731
  %13 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gAdxPlayerTbl, i64 36), align 4, !dbg !732
  tail call void @File_StartAdxById(ptr addrspace(271) noundef %13, i32 noundef %0) #5, !dbg !733
  ret void, !dbg !734
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @MapBgm_Play(i32 noundef %0) local_unnamed_addr #0 !dbg !735 {
    #dbg_value(i32 %0, !737, !DIExpression(), !738)
    #dbg_value(i32 %0, !709, !DIExpression(), !739)
    #dbg_value(i32 64, !710, !DIExpression(), !739)
    #dbg_value(i32 0, !711, !DIExpression(), !739)
    #dbg_value(i32 1, !65, !DIExpression(), !741)
    #dbg_value(i32 %0, !70, !DIExpression(), !741)
    #dbg_value(i32 64, !71, !DIExpression(), !741)
    #dbg_value(i32 0, !72, !DIExpression(), !741)
    #dbg_value(i32 1, !75, !DIExpression(), !743)
    #dbg_value(i32 0, !78, !DIExpression(), !743)
    #dbg_value(i32 0, !79, !DIExpression(), !743)
    #dbg_value(i32 0, !80, !DIExpression(), !745)
  %2 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gAdxPlayerTbl, i64 36), align 4, !dbg !746
    #dbg_value(ptr addrspace(271) %2, !82, !DIExpression(), !745)
  tail call void @ADXT_SetOutPan(ptr addrspace(271) noundef %2, i32 noundef 0, i32 noundef 0) #5, !dbg !747
    #dbg_value(i32 0, !86, !DIExpression(), !748)
  %3 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gAdxPlayerTbl, i64 36), align 4, !dbg !749
    #dbg_value(ptr addrspace(271) %3, !88, !DIExpression(), !748)
  tail call void @ADXT_SetOutPan(ptr addrspace(271) noundef %3, i32 noundef 1, i32 noundef 0) #5, !dbg !750
  tail call void @Adx_SetVolume(i32 noundef 1, i32 noundef 64) #6, !dbg !751
  %4 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gAdxPlayerTbl, i64 36), align 4, !dbg !752
  tail call void @ADXT_Pause(ptr addrspace(271) noundef %4, i32 noundef 0) #5, !dbg !753
  %5 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gAdxPlayerTbl, i64 36), align 4, !dbg !754
  tail call void @File_StartAdxById(ptr addrspace(271) noundef %5, i32 noundef %0) #5, !dbg !755
  ret void, !dbg !756
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @MapBgm_Stop() local_unnamed_addr #0 !dbg !757 {
    #dbg_value(i32 1, !154, !DIExpression(), !758)
  %1 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gAdxPlayerTbl, i64 36), align 4, !dbg !760
  tail call void @ADXT_Stop(ptr addrspace(271) noundef %1) #5, !dbg !761
  ret void, !dbg !762
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @MapBgm_SetVolume(i32 noundef %0) local_unnamed_addr #0 !dbg !763 {
    #dbg_value(i32 %0, !765, !DIExpression(), !766)
  tail call void @Adx_SetVolume(i32 noundef 1, i32 noundef %0) #6, !dbg !767
  ret void, !dbg !768
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @MapBgm_GetStat() local_unnamed_addr #0 !dbg !769 {
    #dbg_value(i32 1, !325, !DIExpression(), !770)
  %1 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gAdxPlayerTbl, i64 36), align 4, !dbg !772
  %2 = tail call i32 @ADXT_GetStat(ptr addrspace(271) noundef %1) #5, !dbg !773
  ret i32 %2, !dbg !774
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @MapBgm_IsStopped() local_unnamed_addr #0 !dbg !775 {
    #dbg_value(i32 1, !602, !DIExpression(), !776)
    #dbg_value(i32 1, !325, !DIExpression(), !778)
  %1 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gAdxPlayerTbl, i64 36), align 4, !dbg !780
  %2 = tail call i32 @ADXT_GetStat(ptr addrspace(271) noundef %1) #5, !dbg !781
  %3 = icmp eq i32 %2, 0, !dbg !782
  %4 = icmp eq i32 %2, 5, !dbg !782
  %5 = or i1 %3, %4, !dbg !782
  %6 = zext i1 %5 to i32, !dbg !782
    #dbg_value(i32 %6, !603, !DIExpression(), !776)
  ret i32 %6, !dbg !783
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @MapBgm_FadeOutStep() local_unnamed_addr #0 !dbg !784 {
    #dbg_value(i32 1, !617, !DIExpression(), !785)
    #dbg_value(i32 -960, !618, !DIExpression(), !785)
  %1 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gAdxPlayerTbl, i64 36), align 4, !dbg !787
  %2 = tail call i32 @ADXT_GetOutVol(ptr addrspace(271) noundef %1) #5, !dbg !788
    #dbg_value(i32 %2, !619, !DIExpression(), !785)
  %3 = icmp sgt i32 %2, -960, !dbg !789
  br i1 %3, label %4, label %8, !dbg !790

4:                                                ; preds = %0
    #dbg_value(i32 %2, !619, !DIExpression(DW_OP_constu, 120, DW_OP_minus, DW_OP_stack_value), !785)
  %5 = tail call i32 @llvm.smax.i32(i32 %2, i32 -840), !dbg !791
  %6 = add nsw i32 %5, -120, !dbg !791
    #dbg_value(i32 %6, !619, !DIExpression(), !785)
  %7 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gAdxPlayerTbl, i64 36), align 4, !dbg !792
  tail call void @ADXT_SetOutVol(ptr addrspace(271) noundef %7, i32 noundef %6) #5, !dbg !793
  br label %8, !dbg !794

8:                                                ; preds = %0, %4
  ret void, !dbg !795
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Voice_PlayCharaEx(i32 noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4) local_unnamed_addr #0 !dbg !796 {
    #dbg_value(i32 %0, !800, !DIExpression(), !806)
    #dbg_value(i32 %1, !801, !DIExpression(), !806)
    #dbg_value(i32 %2, !802, !DIExpression(), !806)
    #dbg_value(i32 %3, !803, !DIExpression(), !806)
    #dbg_value(i32 %4, !804, !DIExpression(), !806)
  %6 = icmp sgt i32 %0, 1, !dbg !807
  br i1 %6, label %18, label %7, !dbg !809

7:                                                ; preds = %5
  %8 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !810
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 5640, !dbg !812
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !812
  %11 = and i32 %10, 1, !dbg !813
  %12 = icmp eq i32 %11, 0, !dbg !814
  %13 = mul nsw i32 %1, 100, !dbg !815
    #dbg_value(i32 %16, !805, !DIExpression(), !806)
    #dbg_value(i32 %16, !805, !DIExpression(), !806)
  %14 = select i1 %12, i32 36174, i32 52274
  %15 = add i32 %2, %14, !dbg !815
  %16 = add i32 %15, %13, !dbg !815
    #dbg_value(i32 %16, !805, !DIExpression(), !806)
  %17 = add nsw i32 %0, 4, !dbg !816
  tail call void @Adx_Play(i32 noundef %17, i32 noundef %16, i32 noundef %3, i32 noundef %4) #6, !dbg !817
  br label %18, !dbg !818

18:                                               ; preds = %5, %7
  ret void, !dbg !819
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Voice_PlayChara(i32 noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !820 {
    #dbg_value(i32 %0, !822, !DIExpression(), !825)
    #dbg_value(i32 %1, !823, !DIExpression(), !825)
    #dbg_value(i32 %2, !824, !DIExpression(), !825)
  %4 = icmp sgt i32 %0, 1, !dbg !826
  br i1 %4, label %16, label %5, !dbg !828

5:                                                ; preds = %3
    #dbg_value(i32 %0, !800, !DIExpression(), !829)
    #dbg_value(i32 %1, !801, !DIExpression(), !829)
    #dbg_value(i32 %2, !802, !DIExpression(), !829)
    #dbg_value(i32 128, !803, !DIExpression(), !829)
    #dbg_value(i32 0, !804, !DIExpression(), !829)
  %6 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !831
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 5640, !dbg !832
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !832
  %9 = and i32 %8, 1, !dbg !833
  %10 = icmp eq i32 %9, 0, !dbg !834
  %11 = mul nsw i32 %1, 100, !dbg !835
    #dbg_value(i32 %14, !805, !DIExpression(), !829)
  %12 = select i1 %10, i32 36174, i32 52274
  %13 = add i32 %11, %2, !dbg !835
  %14 = add i32 %13, %12, !dbg !835
  %15 = add nsw i32 %0, 4, !dbg !836
  tail call void @Adx_Play(i32 noundef %15, i32 noundef %14, i32 noundef 128, i32 noundef 0) #6, !dbg !837
  br label %16, !dbg !838

16:                                               ; preds = %3, %5
  ret void, !dbg !839
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Voice_Play(i32 noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #0 !dbg !840 {
    #dbg_value(i32 %0, !842, !DIExpression(), !846)
    #dbg_value(i32 %1, !843, !DIExpression(), !846)
    #dbg_value(i32 %2, !844, !DIExpression(), !846)
    #dbg_value(i32 %3, !845, !DIExpression(), !846)
  %5 = icmp sgt i32 %0, 1, !dbg !847
  br i1 %5, label %8, label %6, !dbg !849

6:                                                ; preds = %4
  %7 = add nsw i32 %0, 4, !dbg !850
  tail call void @Adx_Play(i32 noundef %7, i32 noundef %1, i32 noundef %2, i32 noundef %3) #6, !dbg !851
  br label %8, !dbg !852

8:                                                ; preds = %4, %6
  ret void, !dbg !853
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Voice_PlayDefault(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !854 {
    #dbg_value(i32 %0, !856, !DIExpression(), !858)
    #dbg_value(i32 %1, !857, !DIExpression(), !858)
  %3 = icmp sgt i32 %0, 1, !dbg !859
  br i1 %3, label %6, label %4, !dbg !861

4:                                                ; preds = %2
    #dbg_value(i32 %0, !842, !DIExpression(), !862)
    #dbg_value(i32 %1, !843, !DIExpression(), !862)
    #dbg_value(i32 128, !844, !DIExpression(), !862)
    #dbg_value(i32 0, !845, !DIExpression(), !862)
  %5 = add nsw i32 %0, 4, !dbg !864
  tail call void @Adx_Play(i32 noundef %5, i32 noundef %1, i32 noundef 128, i32 noundef 0) #6, !dbg !865
  br label %6, !dbg !866

6:                                                ; preds = %2, %4
  ret void, !dbg !867
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Voice_PlayPaused(i32 noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #0 !dbg !868 {
    #dbg_value(i32 %0, !870, !DIExpression(), !874)
    #dbg_value(i32 %1, !871, !DIExpression(), !874)
    #dbg_value(i32 %2, !872, !DIExpression(), !874)
    #dbg_value(i32 %3, !873, !DIExpression(), !874)
  %5 = icmp sgt i32 %0, 1, !dbg !875
  br i1 %5, label %8, label %6, !dbg !877

6:                                                ; preds = %4
  %7 = add nsw i32 %0, 4, !dbg !878
  tail call void @Adx_PlayPaused(i32 noundef %7, i32 noundef %1, i32 noundef %2, i32 noundef %3) #6, !dbg !879
  br label %8, !dbg !880

8:                                                ; preds = %4, %6
  ret void, !dbg !881
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Voice_PlayPausedDefault(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !882 {
    #dbg_value(i32 %0, !884, !DIExpression(), !886)
    #dbg_value(i32 %1, !885, !DIExpression(), !886)
  %3 = icmp sgt i32 %0, 1, !dbg !887
  br i1 %3, label %6, label %4, !dbg !889

4:                                                ; preds = %2
    #dbg_value(i32 %0, !870, !DIExpression(), !890)
    #dbg_value(i32 %1, !871, !DIExpression(), !890)
    #dbg_value(i32 128, !872, !DIExpression(), !890)
    #dbg_value(i32 0, !873, !DIExpression(), !890)
  %5 = add nsw i32 %0, 4, !dbg !892
  tail call void @Adx_PlayPaused(i32 noundef %5, i32 noundef %1, i32 noundef 128, i32 noundef 0) #6, !dbg !893
  br label %6, !dbg !894

6:                                                ; preds = %2, %4
  ret void, !dbg !895
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Voice_Resume(i32 noundef %0) local_unnamed_addr #0 !dbg !896 {
    #dbg_value(i32 %0, !898, !DIExpression(), !899)
  %2 = icmp sgt i32 %0, 1, !dbg !900
  br i1 %2, label %8, label %3, !dbg !902

3:                                                ; preds = %1
    #dbg_value(i32 %0, !590, !DIExpression(DW_OP_plus_uconst, 4, DW_OP_stack_value), !903)
  %4 = sext i32 %0 to i64, !dbg !905
  %5 = getelementptr %struct.AdxPlayer, ptr @gAdxPlayerTbl, i64 %4, !dbg !905
  %6 = getelementptr i8, ptr %5, i64 96, !dbg !906
  %7 = load ptr addrspace(271), ptr %6, align 4, !dbg !906
  tail call void @ADXT_Pause(ptr addrspace(271) noundef %7, i32 noundef 0) #5, !dbg !907
  br label %8, !dbg !908

8:                                                ; preds = %1, %3
  ret void, !dbg !909
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Voice_Stop(i32 noundef %0) local_unnamed_addr #0 !dbg !910 {
    #dbg_value(i32 %0, !912, !DIExpression(), !913)
  %2 = icmp sgt i32 %0, 1, !dbg !914
  br i1 %2, label %21, label %3, !dbg !916

3:                                                ; preds = %1
  %4 = add nsw i32 %0, 4, !dbg !917
    #dbg_value(i32 %4, !154, !DIExpression(), !918)
  %5 = icmp eq i32 %4, 0, !dbg !920
  %6 = load i1, ptr @sStoryMusicHeld, align 4
  %7 = select i1 %5, i1 %6, i1 false, !dbg !921
  br i1 %7, label %21, label %8, !dbg !921

8:                                                ; preds = %3
  %9 = and i32 %4, -2, !dbg !922
  %10 = icmp eq i32 %9, 2, !dbg !922
  br i1 %10, label %11, label %16, !dbg !922

11:                                               ; preds = %8
  %12 = add nsw i32 %0, 2, !dbg !923
  %13 = zext nneg i32 %12 to i64, !dbg !924
  %14 = getelementptr inbounds nuw i32, ptr @sBeamSeWant, i64 %13, !dbg !924
  store i32 0, ptr %14, align 4, !dbg !925
  %15 = getelementptr inbounds nuw i32, ptr @sBeamSeId, i64 %13, !dbg !926
  store i32 -1, ptr %15, align 4, !dbg !927
  br label %16, !dbg !928

16:                                               ; preds = %11, %8
  %17 = sext i32 %4 to i64, !dbg !929
  %18 = getelementptr inbounds %struct.AdxPlayer, ptr @gAdxPlayerTbl, i64 %17, !dbg !929
  %19 = getelementptr inbounds nuw i8, ptr %18, i64 16, !dbg !930
  %20 = load ptr addrspace(271), ptr %19, align 4, !dbg !930
  tail call void @ADXT_Stop(ptr addrspace(271) noundef %20) #5, !dbg !931
  br label %21, !dbg !932

21:                                               ; preds = %16, %3, %1
  ret void, !dbg !933
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @Voice_GetStat(i32 noundef %0) local_unnamed_addr #0 !dbg !934 {
    #dbg_value(i32 %0, !936, !DIExpression(), !937)
  %2 = icmp sgt i32 %0, 1, !dbg !938
  br i1 %2, label %9, label %3, !dbg !940

3:                                                ; preds = %1
    #dbg_value(i32 %0, !325, !DIExpression(DW_OP_plus_uconst, 4, DW_OP_stack_value), !941)
  %4 = sext i32 %0 to i64, !dbg !943
  %5 = getelementptr %struct.AdxPlayer, ptr @gAdxPlayerTbl, i64 %4, !dbg !943
  %6 = getelementptr i8, ptr %5, i64 96, !dbg !944
  %7 = load ptr addrspace(271), ptr %6, align 4, !dbg !944
  %8 = tail call i32 @ADXT_GetStat(ptr addrspace(271) noundef %7) #5, !dbg !945
  br label %9, !dbg !946

9:                                                ; preds = %1, %3
  %10 = phi i32 [ %8, %3 ], [ 0, %1 ], !dbg !937
  ret i32 %10, !dbg !947
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @Voice_IsStopped(i32 noundef %0) local_unnamed_addr #0 !dbg !948 {
    #dbg_value(i32 %0, !950, !DIExpression(), !951)
  %2 = icmp sgt i32 %0, 1, !dbg !952
  br i1 %2, label %13, label %3, !dbg !954

3:                                                ; preds = %1
    #dbg_value(i32 %0, !602, !DIExpression(DW_OP_plus_uconst, 4, DW_OP_stack_value), !955)
    #dbg_value(i32 %0, !325, !DIExpression(DW_OP_plus_uconst, 4, DW_OP_stack_value), !957)
  %4 = sext i32 %0 to i64, !dbg !959
  %5 = getelementptr %struct.AdxPlayer, ptr @gAdxPlayerTbl, i64 %4, !dbg !959
  %6 = getelementptr i8, ptr %5, i64 96, !dbg !960
  %7 = load ptr addrspace(271), ptr %6, align 4, !dbg !960
  %8 = tail call i32 @ADXT_GetStat(ptr addrspace(271) noundef %7) #5, !dbg !961
  %9 = icmp eq i32 %8, 0, !dbg !962
  %10 = icmp eq i32 %8, 5, !dbg !962
  %11 = or i1 %9, %10, !dbg !962
  %12 = zext i1 %11 to i32, !dbg !962
    #dbg_value(i32 %12, !603, !DIExpression(), !955)
  br label %13, !dbg !963

13:                                               ; preds = %1, %3
  %14 = phi i32 [ %12, %3 ], [ 1, %1 ], !dbg !951
  ret i32 %14, !dbg !964
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Voice_FadeOutStep(i32 noundef %0) local_unnamed_addr #0 !dbg !965 {
    #dbg_value(i32 %0, !967, !DIExpression(), !968)
  %2 = icmp sgt i32 %0, 1, !dbg !969
  br i1 %2, label %19, label %3, !dbg !971

3:                                                ; preds = %1
  %4 = add nsw i32 %0, 4, !dbg !972
    #dbg_value(i32 %4, !617, !DIExpression(), !973)
  %5 = icmp eq i32 %4, 0, !dbg !975
  %6 = load i1, ptr @sStoryMusicHeld, align 4
  %7 = select i1 %5, i1 %6, i1 false, !dbg !976
  br i1 %7, label %19, label %8, !dbg !976

8:                                                ; preds = %3
    #dbg_value(i32 -960, !618, !DIExpression(), !973)
  %9 = sext i32 %4 to i64, !dbg !977
  %10 = getelementptr inbounds %struct.AdxPlayer, ptr @gAdxPlayerTbl, i64 %9, !dbg !977
  %11 = getelementptr inbounds nuw i8, ptr %10, i64 16, !dbg !978
  %12 = load ptr addrspace(271), ptr %11, align 4, !dbg !978
  %13 = tail call i32 @ADXT_GetOutVol(ptr addrspace(271) noundef %12) #5, !dbg !979
    #dbg_value(i32 %13, !619, !DIExpression(), !973)
  %14 = icmp sgt i32 %13, -960, !dbg !980
  br i1 %14, label %15, label %19, !dbg !981

15:                                               ; preds = %8
    #dbg_value(i32 %13, !619, !DIExpression(DW_OP_constu, 120, DW_OP_minus, DW_OP_stack_value), !973)
  %16 = tail call i32 @llvm.smax.i32(i32 %13, i32 -840), !dbg !982
  %17 = add nsw i32 %16, -120, !dbg !982
    #dbg_value(i32 %17, !619, !DIExpression(), !973)
  %18 = load ptr addrspace(271), ptr %11, align 4, !dbg !983
  tail call void @ADXT_SetOutVol(ptr addrspace(271) noundef %18, i32 noundef %17) #5, !dbg !984
  br label %19, !dbg !985

19:                                               ; preds = %15, %8, %3, %1
  ret void, !dbg !986
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StreamSe_Play(i32 noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #0 !dbg !987 {
    #dbg_value(i32 %0, !989, !DIExpression(), !993)
    #dbg_value(i32 %1, !990, !DIExpression(), !993)
    #dbg_value(i32 %2, !991, !DIExpression(), !993)
    #dbg_value(i32 %3, !992, !DIExpression(), !993)
  %5 = icmp sgt i32 %0, 1, !dbg !994
  br i1 %5, label %8, label %6, !dbg !996

6:                                                ; preds = %4
  %7 = add nsw i32 %0, 2, !dbg !997
  tail call void @Adx_Play(i32 noundef %7, i32 noundef %1, i32 noundef %2, i32 noundef %3) #6, !dbg !998
  br label %8, !dbg !999

8:                                                ; preds = %4, %6
  ret void, !dbg !1000
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StreamSe_PlayDefault(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !1001 {
    #dbg_value(i32 %0, !1003, !DIExpression(), !1005)
    #dbg_value(i32 %1, !1004, !DIExpression(), !1005)
  %3 = icmp sgt i32 %0, 1, !dbg !1006
  br i1 %3, label %6, label %4, !dbg !1008

4:                                                ; preds = %2
    #dbg_value(i32 %0, !989, !DIExpression(), !1009)
    #dbg_value(i32 %1, !990, !DIExpression(), !1009)
    #dbg_value(i32 64, !991, !DIExpression(), !1009)
    #dbg_value(i32 0, !992, !DIExpression(), !1009)
  %5 = add nsw i32 %0, 2, !dbg !1011
  tail call void @Adx_Play(i32 noundef %5, i32 noundef %1, i32 noundef 64, i32 noundef 0) #6, !dbg !1012
  br label %6, !dbg !1013

6:                                                ; preds = %2, %4
  ret void, !dbg !1014
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StreamSe_PlayPaused(i32 noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #0 !dbg !1015 {
    #dbg_value(i32 %0, !1017, !DIExpression(), !1021)
    #dbg_value(i32 %1, !1018, !DIExpression(), !1021)
    #dbg_value(i32 %2, !1019, !DIExpression(), !1021)
    #dbg_value(i32 %3, !1020, !DIExpression(), !1021)
  %5 = icmp sgt i32 %0, 1, !dbg !1022
  br i1 %5, label %8, label %6, !dbg !1024

6:                                                ; preds = %4
  %7 = add nsw i32 %0, 2, !dbg !1025
  tail call void @Adx_PlayPaused(i32 noundef %7, i32 noundef %1, i32 noundef %2, i32 noundef %3) #6, !dbg !1026
  br label %8, !dbg !1027

8:                                                ; preds = %4, %6
  ret void, !dbg !1028
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StreamSe_PlayPausedDefault(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !1029 {
    #dbg_value(i32 %0, !1031, !DIExpression(), !1033)
    #dbg_value(i32 %1, !1032, !DIExpression(), !1033)
  %3 = icmp sgt i32 %0, 1, !dbg !1034
  br i1 %3, label %6, label %4, !dbg !1036

4:                                                ; preds = %2
    #dbg_value(i32 %0, !1017, !DIExpression(), !1037)
    #dbg_value(i32 %1, !1018, !DIExpression(), !1037)
    #dbg_value(i32 64, !1019, !DIExpression(), !1037)
    #dbg_value(i32 0, !1020, !DIExpression(), !1037)
  %5 = add nsw i32 %0, 2, !dbg !1039
  tail call void @Adx_PlayPaused(i32 noundef %5, i32 noundef %1, i32 noundef 64, i32 noundef 0) #6, !dbg !1040
  br label %6, !dbg !1041

6:                                                ; preds = %2, %4
  ret void, !dbg !1042
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StreamSe_Resume(i32 noundef %0) local_unnamed_addr #0 !dbg !1043 {
    #dbg_value(i32 %0, !1045, !DIExpression(), !1046)
  %2 = icmp sgt i32 %0, 1, !dbg !1047
  br i1 %2, label %8, label %3, !dbg !1049

3:                                                ; preds = %1
    #dbg_value(i32 %0, !590, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !1050)
  %4 = sext i32 %0 to i64, !dbg !1052
  %5 = getelementptr %struct.AdxPlayer, ptr @gAdxPlayerTbl, i64 %4, !dbg !1052
  %6 = getelementptr i8, ptr %5, i64 56, !dbg !1053
  %7 = load ptr addrspace(271), ptr %6, align 4, !dbg !1053
  tail call void @ADXT_Pause(ptr addrspace(271) noundef %7, i32 noundef 0) #5, !dbg !1054
  br label %8, !dbg !1055

8:                                                ; preds = %1, %3
  ret void, !dbg !1056
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StreamSe_Stop(i32 noundef %0) local_unnamed_addr #0 !dbg !1057 {
    #dbg_value(i32 %0, !1059, !DIExpression(), !1060)
  %2 = icmp sgt i32 %0, 1, !dbg !1061
  br i1 %2, label %20, label %3, !dbg !1063

3:                                                ; preds = %1
  %4 = add nsw i32 %0, 2, !dbg !1064
    #dbg_value(i32 %4, !154, !DIExpression(), !1065)
  %5 = icmp eq i32 %4, 0, !dbg !1067
  %6 = load i1, ptr @sStoryMusicHeld, align 4
  %7 = select i1 %5, i1 %6, i1 false, !dbg !1068
  br i1 %7, label %20, label %8, !dbg !1068

8:                                                ; preds = %3
  %9 = and i32 %4, -2, !dbg !1069
  %10 = icmp eq i32 %9, 2, !dbg !1069
  br i1 %10, label %11, label %15, !dbg !1069

11:                                               ; preds = %8
  %12 = zext nneg i32 %0 to i64, !dbg !1070
  %13 = getelementptr inbounds nuw i32, ptr @sBeamSeWant, i64 %12, !dbg !1070
  store i32 0, ptr %13, align 4, !dbg !1071
  %14 = getelementptr inbounds nuw i32, ptr @sBeamSeId, i64 %12, !dbg !1072
  store i32 -1, ptr %14, align 4, !dbg !1073
  br label %15, !dbg !1074

15:                                               ; preds = %11, %8
  %16 = sext i32 %4 to i64, !dbg !1075
  %17 = getelementptr inbounds %struct.AdxPlayer, ptr @gAdxPlayerTbl, i64 %16, !dbg !1075
  %18 = getelementptr inbounds nuw i8, ptr %17, i64 16, !dbg !1076
  %19 = load ptr addrspace(271), ptr %18, align 4, !dbg !1076
  tail call void @ADXT_Stop(ptr addrspace(271) noundef %19) #5, !dbg !1077
  br label %20, !dbg !1078

20:                                               ; preds = %15, %3, %1
  ret void, !dbg !1079
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @StreamSe_GetStat(i32 noundef %0) local_unnamed_addr #0 !dbg !1080 {
    #dbg_value(i32 %0, !1082, !DIExpression(), !1083)
  %2 = icmp sgt i32 %0, 1, !dbg !1084
  br i1 %2, label %9, label %3, !dbg !1086

3:                                                ; preds = %1
    #dbg_value(i32 %0, !325, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !1087)
  %4 = sext i32 %0 to i64, !dbg !1089
  %5 = getelementptr %struct.AdxPlayer, ptr @gAdxPlayerTbl, i64 %4, !dbg !1089
  %6 = getelementptr i8, ptr %5, i64 56, !dbg !1090
  %7 = load ptr addrspace(271), ptr %6, align 4, !dbg !1090
  %8 = tail call i32 @ADXT_GetStat(ptr addrspace(271) noundef %7) #5, !dbg !1091
  br label %9, !dbg !1092

9:                                                ; preds = %1, %3
  %10 = phi i32 [ %8, %3 ], [ 0, %1 ], !dbg !1083
  ret i32 %10, !dbg !1093
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @StreamSe_IsStopped(i32 noundef %0) local_unnamed_addr #0 !dbg !1094 {
    #dbg_value(i32 %0, !1096, !DIExpression(), !1097)
  %2 = icmp sgt i32 %0, 1, !dbg !1098
  br i1 %2, label %13, label %3, !dbg !1100

3:                                                ; preds = %1
    #dbg_value(i32 %0, !602, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !1101)
    #dbg_value(i32 %0, !325, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !1103)
  %4 = sext i32 %0 to i64, !dbg !1105
  %5 = getelementptr %struct.AdxPlayer, ptr @gAdxPlayerTbl, i64 %4, !dbg !1105
  %6 = getelementptr i8, ptr %5, i64 56, !dbg !1106
  %7 = load ptr addrspace(271), ptr %6, align 4, !dbg !1106
  %8 = tail call i32 @ADXT_GetStat(ptr addrspace(271) noundef %7) #5, !dbg !1107
  %9 = icmp eq i32 %8, 0, !dbg !1108
  %10 = icmp eq i32 %8, 5, !dbg !1108
  %11 = or i1 %9, %10, !dbg !1108
  %12 = zext i1 %11 to i32, !dbg !1108
    #dbg_value(i32 %12, !603, !DIExpression(), !1101)
  br label %13, !dbg !1109

13:                                               ; preds = %1, %3
  %14 = phi i32 [ %12, %3 ], [ 1, %1 ], !dbg !1097
  ret i32 %14, !dbg !1110
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StreamSe_FadeOutStep(i32 noundef %0) local_unnamed_addr #0 !dbg !1111 {
    #dbg_value(i32 %0, !1113, !DIExpression(), !1114)
  %2 = icmp sgt i32 %0, 1, !dbg !1115
  br i1 %2, label %19, label %3, !dbg !1117

3:                                                ; preds = %1
  %4 = add nsw i32 %0, 2, !dbg !1118
    #dbg_value(i32 %4, !617, !DIExpression(), !1119)
  %5 = icmp eq i32 %4, 0, !dbg !1121
  %6 = load i1, ptr @sStoryMusicHeld, align 4
  %7 = select i1 %5, i1 %6, i1 false, !dbg !1122
  br i1 %7, label %19, label %8, !dbg !1122

8:                                                ; preds = %3
    #dbg_value(i32 -960, !618, !DIExpression(), !1119)
  %9 = sext i32 %4 to i64, !dbg !1123
  %10 = getelementptr inbounds %struct.AdxPlayer, ptr @gAdxPlayerTbl, i64 %9, !dbg !1123
  %11 = getelementptr inbounds nuw i8, ptr %10, i64 16, !dbg !1124
  %12 = load ptr addrspace(271), ptr %11, align 4, !dbg !1124
  %13 = tail call i32 @ADXT_GetOutVol(ptr addrspace(271) noundef %12) #5, !dbg !1125
    #dbg_value(i32 %13, !619, !DIExpression(), !1119)
  %14 = icmp sgt i32 %13, -960, !dbg !1126
  br i1 %14, label %15, label %19, !dbg !1127

15:                                               ; preds = %8
    #dbg_value(i32 %13, !619, !DIExpression(DW_OP_constu, 120, DW_OP_minus, DW_OP_stack_value), !1119)
  %16 = tail call i32 @llvm.smax.i32(i32 %13, i32 -840), !dbg !1128
  %17 = add nsw i32 %16, -120, !dbg !1128
    #dbg_value(i32 %17, !619, !DIExpression(), !1119)
  %18 = load ptr addrspace(271), ptr %11, align 4, !dbg !1129
  tail call void @ADXT_SetOutVol(ptr addrspace(271) noundef %18, i32 noundef %17) #5, !dbg !1130
  br label %19, !dbg !1131

19:                                               ; preds = %15, %8, %3, %1
  ret void, !dbg !1132
}

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smin.i32(i32, i32) #4

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #4

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.umin.i32(i32, i32) #4

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.usub.sat.i32(i32, i32) #4

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #5 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #6 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!30, !31, !32, !33, !34, !35, !36}
!llvm.ident = !{!37}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression(DW_OP_deref_size, 1, DW_OP_constu, 1, DW_OP_mul, DW_OP_constu, 0, DW_OP_plus, DW_OP_stack_value))
!1 = distinct !DIGlobalVariable(name: "sStoryMusicHeld", scope: !2, file: !22, line: 28, type: !24, isLocal: true, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C89, file: !3, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !15, globals: !18, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/src/src/sys/adx.c", directory: "/src")
!4 = !{!5}
!5 = !DICompositeType(tag: DW_TAG_enumeration_type, file: !6, line: 8, baseType: !7, size: 32, elements: !8)
!6 = !DIFile(filename: "include/sys/adx.h", directory: "/src")
!7 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!8 = !{!9, !10, !11, !12, !13, !14}
!9 = !DIEnumerator(name: "ADX_CH_BGM", value: 0)
!10 = !DIEnumerator(name: "ADX_CH_MAP", value: 1)
!11 = !DIEnumerator(name: "ADX_CH_SE0", value: 2)
!12 = !DIEnumerator(name: "ADX_CH_SE1", value: 3)
!13 = !DIEnumerator(name: "ADX_CH_VOICE0", value: 4)
!14 = !DIEnumerator(name: "ADX_CH_VOICE1", value: 5)
!15 = !{!16}
!16 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !17, line: 18, baseType: !7)
!17 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!18 = !{!19, !20, !28}
!19 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!20 = !DIGlobalVariableExpression(var: !21, expr: !DIExpression())
!21 = distinct !DIGlobalVariable(name: "sBeamSeWant", scope: !2, file: !22, line: 31, type: !23, isLocal: true, isDefinition: true)
!22 = !DIFile(filename: "src/sys/adx.c", directory: "/src")
!23 = !DICompositeType(tag: DW_TAG_array_type, baseType: !24, size: 64, elements: !26)
!24 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !17, line: 17, baseType: !25)
!25 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!26 = !{!27}
!27 = !DISubrange(count: 2)
!28 = !DIGlobalVariableExpression(var: !29, expr: !DIExpression())
!29 = distinct !DIGlobalVariable(name: "sBeamSeId", scope: !2, file: !22, line: 31, type: !23, isLocal: true, isDefinition: true)
!30 = !{i32 7, !"Dwarf Version", i32 4}
!31 = !{i32 2, !"Debug Info Version", i32 3}
!32 = !{i32 1, !"wchar_size", i32 2}
!33 = !{i32 8, !"PIC Level", i32 2}
!34 = !{i32 7, !"uwtable", i32 2}
!35 = !{i32 1, !"MaxTLSAlign", i32 65536}
!36 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!37 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!38 = distinct !DISubprogram(name: "Port_StoryMusicStart", scope: !22, file: !22, line: 29, type: !39, scopeLine: 29, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !41, keyInstructions: true)
!39 = !DISubroutineType(types: !40)
!40 = !{null, !24}
!41 = !{!42}
!42 = !DILocalVariable(name: "id", arg: 1, scope: !38, file: !22, line: 29, type: !24)
!43 = !DILocation(line: 0, scope: !38)
!44 = !DILocation(line: 29, column: 70, scope: !45)
!45 = distinct !DILexicalBlock(scope: !38, file: !22, line: 29, column: 70)
!46 = !DILocation(line: 29, column: 70, scope: !45, atomGroup: 1, atomRank: 1)
!47 = !DILocation(line: 29, column: 98, scope: !48, atomGroup: 3, atomRank: 2)
!48 = distinct !DILexicalBlock(scope: !38, file: !22, line: 29, column: 96)
!49 = !DILocation(line: 29, column: 98, scope: !48, atomGroup: 3, atomRank: 1)
!50 = !DILocalVariable(name: "id", arg: 1, scope: !51, file: !22, line: 279, type: !24)
!51 = distinct !DISubprogram(name: "Bgm_Play", scope: !22, file: !22, line: 279, type: !39, scopeLine: 279, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !52, keyInstructions: true)
!52 = !{!50}
!53 = !DILocation(line: 0, scope: !51, inlinedAt: !54)
!54 = distinct !DILocation(line: 29, column: 103, scope: !55)
!55 = distinct !DILexicalBlock(scope: !48, file: !22, line: 29, column: 102)
!56 = !DILocalVariable(name: "id", arg: 1, scope: !57, file: !22, line: 274, type: !24)
!57 = distinct !DISubprogram(name: "Bgm_PlayEx", scope: !22, file: !22, line: 274, type: !58, scopeLine: 274, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !60, keyInstructions: true)
!58 = !DISubroutineType(types: !59)
!59 = !{null, !24, !24, !24}
!60 = !{!56, !61, !62}
!61 = !DILocalVariable(name: "vol", arg: 2, scope: !57, file: !22, line: 274, type: !24)
!62 = !DILocalVariable(name: "pan", arg: 3, scope: !57, file: !22, line: 274, type: !24)
!63 = !DILocation(line: 0, scope: !57, inlinedAt: !64)
!64 = distinct !DILocation(line: 280, column: 5, scope: !51, inlinedAt: !54)
!65 = !DILocalVariable(name: "ch", arg: 1, scope: !66, file: !22, line: 148, type: !24)
!66 = distinct !DISubprogram(name: "Adx_Play", scope: !22, file: !22, line: 148, type: !67, scopeLine: 148, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !69, keyInstructions: true)
!67 = !DISubroutineType(types: !68)
!68 = !{null, !24, !24, !24, !24}
!69 = !{!65, !70, !71, !72}
!70 = !DILocalVariable(name: "id", arg: 2, scope: !66, file: !22, line: 148, type: !24)
!71 = !DILocalVariable(name: "vol", arg: 3, scope: !66, file: !22, line: 148, type: !24)
!72 = !DILocalVariable(name: "pan", arg: 4, scope: !66, file: !22, line: 148, type: !24)
!73 = !DILocation(line: 0, scope: !66, inlinedAt: !74)
!74 = distinct !DILocation(line: 275, column: 5, scope: !57, inlinedAt: !64)
!75 = !DILocalVariable(name: "ch", arg: 1, scope: !76, file: !22, line: 246, type: !24)
!76 = distinct !DISubprogram(name: "Adx_SetPan", scope: !22, file: !22, line: 246, type: !58, scopeLine: 246, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !77, keyInstructions: true)
!77 = !{!75, !78, !79, !80, !82, !86, !88}
!78 = !DILocalVariable(name: "pan0", arg: 2, scope: !76, file: !22, line: 246, type: !24)
!79 = !DILocalVariable(name: "pan1", arg: 3, scope: !76, file: !22, line: 246, type: !24)
!80 = !DILocalVariable(name: "__r2l3", scope: !81, file: !22, line: 247, type: !24)
!81 = distinct !DILexicalBlock(scope: !76, file: !22, line: 247, column: 6)
!82 = !DILocalVariable(name: "__r2l4", scope: !81, file: !22, line: 247, type: !83)
!83 = !DIDerivedType(tag: DW_TAG_typedef, name: "ADXT_HN", file: !84, line: 24, baseType: !85)
!84 = !DIFile(filename: "include/sys/file.h", directory: "/src")
!85 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!86 = !DILocalVariable(name: "__r2l5", scope: !87, file: !22, line: 248, type: !24)
!87 = distinct !DILexicalBlock(scope: !76, file: !22, line: 248, column: 6)
!88 = !DILocalVariable(name: "__r2l6", scope: !87, file: !22, line: 248, type: !83)
!89 = !DILocation(line: 0, scope: !76, inlinedAt: !90)
!90 = distinct !DILocation(line: 170, column: 5, scope: !66, inlinedAt: !74)
!91 = !DILocation(line: 0, scope: !81, inlinedAt: !90)
!92 = !DILocation(line: 247, column: 90, scope: !81, inlinedAt: !90, atomGroup: 2, atomRank: 2)
!93 = !DILocation(line: 247, column: 97, scope: !81, inlinedAt: !90)
!94 = !DILocation(line: 0, scope: !87, inlinedAt: !90)
!95 = !DILocation(line: 248, column: 90, scope: !87, inlinedAt: !90, atomGroup: 4, atomRank: 2)
!96 = !DILocation(line: 248, column: 97, scope: !87, inlinedAt: !90)
!97 = !DILocation(line: 171, column: 5, scope: !66, inlinedAt: !74)
!98 = !DILocation(line: 172, column: 34, scope: !66, inlinedAt: !74)
!99 = !DILocation(line: 172, column: 5, scope: !66, inlinedAt: !74)
!100 = !DILocation(line: 173, column: 41, scope: !66, inlinedAt: !74)
!101 = !DILocation(line: 173, column: 5, scope: !66, inlinedAt: !74)
!102 = !DILocation(line: 29, column: 155, scope: !55)
!103 = !DILocation(line: 29, column: 129, scope: !55)
!104 = !DILocation(line: 29, column: 116, scope: !55)
!105 = !DILocation(line: 29, column: 161, scope: !55)
!106 = !DILocation(line: 29, column: 177, scope: !38, atomGroup: 4, atomRank: 1)
!107 = !DILocation(line: 29, column: 180, scope: !38)
!108 = !DILocation(line: 29, column: 180, scope: !38, atomGroup: 5, atomRank: 1)
!109 = !DILocation(line: 0, scope: !51)
!110 = !DILocation(line: 0, scope: !57, inlinedAt: !111)
!111 = distinct !DILocation(line: 280, column: 5, scope: !51)
!112 = !DILocation(line: 0, scope: !66, inlinedAt: !113)
!113 = distinct !DILocation(line: 275, column: 5, scope: !57, inlinedAt: !111)
!114 = !DILocation(line: 150, column: 22, scope: !115, inlinedAt: !113, atomGroup: 1, atomRank: 1)
!115 = distinct !DILexicalBlock(scope: !66, file: !22, line: 150, column: 8)
!116 = !DILocation(line: 0, scope: !76, inlinedAt: !117)
!117 = distinct !DILocation(line: 170, column: 5, scope: !66, inlinedAt: !113)
!118 = !DILocation(line: 0, scope: !81, inlinedAt: !117)
!119 = !DILocation(line: 247, column: 90, scope: !81, inlinedAt: !117, atomGroup: 2, atomRank: 2)
!120 = !DILocation(line: 247, column: 97, scope: !81, inlinedAt: !117)
!121 = !DILocation(line: 0, scope: !87, inlinedAt: !117)
!122 = !DILocation(line: 248, column: 90, scope: !87, inlinedAt: !117, atomGroup: 4, atomRank: 2)
!123 = !DILocation(line: 248, column: 97, scope: !87, inlinedAt: !117)
!124 = !DILocation(line: 171, column: 5, scope: !66, inlinedAt: !113)
!125 = !DILocation(line: 172, column: 34, scope: !66, inlinedAt: !113)
!126 = !DILocation(line: 172, column: 5, scope: !66, inlinedAt: !113)
!127 = !DILocation(line: 173, column: 41, scope: !66, inlinedAt: !113)
!128 = !DILocation(line: 173, column: 5, scope: !66, inlinedAt: !113)
!129 = !DILocalVariable(name: "ch", arg: 1, scope: !130, file: !22, line: 37, type: !24)
!130 = distinct !DISubprogram(name: "port_stream_started", scope: !22, file: !22, line: 37, type: !131, scopeLine: 37, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !133, keyInstructions: true)
!131 = !DISubroutineType(types: !132)
!132 = !{null, !24, !24}
!133 = !{!129, !134, !135}
!134 = !DILocalVariable(name: "id", arg: 2, scope: !130, file: !22, line: 37, type: !24)
!135 = !DILocalVariable(name: "se", scope: !136, file: !22, line: 38, type: !24)
!136 = distinct !DILexicalBlock(scope: !137, file: !22, line: 38, column: 36)
!137 = distinct !DILexicalBlock(scope: !130, file: !22, line: 38, column: 5)
!138 = !DILocation(line: 0, scope: !130, inlinedAt: !139)
!139 = distinct !DILocation(line: 175, column: 5, scope: !66, inlinedAt: !113)
!140 = !DILocation(line: 38, column: 19, scope: !137, inlinedAt: !139, atomGroup: 1, atomRank: 1)
!141 = !DILocation(line: 281, column: 1, scope: !51, atomGroup: 1, atomRank: 1)
!142 = !DISubprogram(name: "Port_AdxOnce", scope: !22, file: !22, line: 29, type: !143, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!143 = !DISubroutineType(types: !144)
!144 = !{null, !145}
!145 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!146 = distinct !DISubprogram(name: "Port_StoryMusicEnd", scope: !22, file: !22, line: 30, type: !147, scopeLine: 30, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!147 = !DISubroutineType(types: !148)
!148 = !{null}
!149 = !DILocation(line: 30, column: 34, scope: !150)
!150 = distinct !DILexicalBlock(scope: !146, file: !22, line: 30, column: 34)
!151 = !DILocation(line: 30, column: 34, scope: !150, atomGroup: 1, atomRank: 1)
!152 = !DILocation(line: 30, column: 66, scope: !153, atomGroup: 2, atomRank: 1)
!153 = distinct !DILexicalBlock(scope: !150, file: !22, line: 30, column: 50)
!154 = !DILocalVariable(name: "ch", arg: 1, scope: !155, file: !22, line: 180, type: !24)
!155 = distinct !DISubprogram(name: "Adx_Stop", scope: !22, file: !22, line: 180, type: !39, scopeLine: 180, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !156, keyInstructions: true)
!156 = !{!154}
!157 = !DILocation(line: 0, scope: !155, inlinedAt: !158)
!158 = distinct !DILocation(line: 285, column: 5, scope: !159, inlinedAt: !160)
!159 = distinct !DISubprogram(name: "Bgm_Stop", scope: !22, file: !22, line: 284, type: !147, scopeLine: 284, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!160 = distinct !DILocation(line: 30, column: 69, scope: !153)
!161 = !DILocation(line: 187, column: 33, scope: !155, inlinedAt: !158)
!162 = !DILocation(line: 187, column: 5, scope: !155, inlinedAt: !158)
!163 = !DILocation(line: 30, column: 80, scope: !153)
!164 = !DILocation(line: 30, column: 81, scope: !146, atomGroup: 3, atomRank: 1)
!165 = !DILocation(line: 0, scope: !155, inlinedAt: !166)
!166 = distinct !DILocation(line: 285, column: 5, scope: !159)
!167 = !DILocation(line: 182, column: 22, scope: !168, inlinedAt: !166, atomGroup: 1, atomRank: 1)
!168 = distinct !DILexicalBlock(scope: !155, file: !22, line: 182, column: 8)
!169 = !DILocation(line: 187, column: 33, scope: !155, inlinedAt: !166)
!170 = !DILocation(line: 187, column: 5, scope: !155, inlinedAt: !166)
!171 = !DILocation(line: 188, column: 1, scope: !155, inlinedAt: !166)
!172 = !DILocation(line: 286, column: 1, scope: !159, atomGroup: 1, atomRank: 1)
!173 = distinct !DISubprogram(name: "Port_StreamBeamLoop", scope: !22, file: !22, line: 33, type: !131, scopeLine: 33, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !174, keyInstructions: true)
!174 = !{!175, !176}
!175 = !DILocalVariable(name: "se", arg: 1, scope: !173, file: !22, line: 33, type: !24)
!176 = !DILocalVariable(name: "on", arg: 2, scope: !173, file: !22, line: 33, type: !24)
!177 = !DILocation(line: 0, scope: !173)
!178 = !DILocation(line: 34, column: 12, scope: !179, atomGroup: 1, atomRank: 2)
!179 = distinct !DILexicalBlock(scope: !173, file: !22, line: 34, column: 5)
!180 = !DILocation(line: 34, column: 12, scope: !179, atomGroup: 1, atomRank: 1)
!181 = !DILocation(line: 34, column: 41, scope: !173, atomGroup: 3, atomRank: 3)
!182 = !DILocation(line: 34, column: 41, scope: !173, atomGroup: 3, atomRank: 2)
!183 = !DILocation(line: 34, column: 23, scope: !173)
!184 = !DILocation(line: 34, column: 38, scope: !173, atomGroup: 3, atomRank: 1)
!185 = !DILocation(line: 35, column: 5, scope: !186)
!186 = distinct !DILexicalBlock(scope: !173, file: !22, line: 35, column: 5)
!187 = !DILocation(line: 35, column: 18, scope: !186, atomGroup: 4, atomRank: 2)
!188 = !DILocation(line: 35, column: 18, scope: !186, atomGroup: 4, atomRank: 1)
!189 = !DILocation(line: 35, column: 31, scope: !190, atomGroup: 5, atomRank: 1)
!190 = distinct !DILexicalBlock(scope: !191, file: !22, line: 35, column: 31)
!191 = distinct !DILexicalBlock(scope: !186, file: !22, line: 35, column: 27)
!192 = !DILocation(line: 35, column: 49, scope: !190)
!193 = !DILocation(line: 35, column: 78, scope: !190)
!194 = !DILocation(line: 35, column: 34, scope: !190)
!195 = !DILocation(line: 0, scope: !155, inlinedAt: !196)
!196 = distinct !DILocation(line: 35, column: 89, scope: !190)
!197 = !DILocation(line: 185, column: 66, scope: !198, inlinedAt: !196, atomGroup: 6, atomRank: 1)
!198 = distinct !DILexicalBlock(scope: !199, file: !22, line: 185, column: 39)
!199 = distinct !DILexicalBlock(scope: !155, file: !22, line: 185, column: 8)
!200 = !DILocation(line: 185, column: 93, scope: !198, inlinedAt: !196, atomGroup: 7, atomRank: 1)
!201 = !DILocation(line: 187, column: 15, scope: !155, inlinedAt: !196)
!202 = !DILocation(line: 187, column: 33, scope: !155, inlinedAt: !196)
!203 = !DILocation(line: 187, column: 5, scope: !155, inlinedAt: !196)
!204 = !DILocation(line: 36, column: 1, scope: !173, atomGroup: 6, atomRank: 1)
!205 = !DISubprogram(name: "Port_AdxRepeat", scope: !22, file: !22, line: 32, type: !143, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!206 = !DILocation(line: 0, scope: !155)
!207 = !DILocation(line: 182, column: 10, scope: !168, atomGroup: 1, atomRank: 2)
!208 = !DILocation(line: 182, column: 22, scope: !168, atomGroup: 1, atomRank: 1)
!209 = !DILocation(line: 185, column: 22, scope: !199, atomGroup: 4, atomRank: 1)
!210 = !DILocation(line: 185, column: 54, scope: !198)
!211 = !DILocation(line: 185, column: 40, scope: !198)
!212 = !DILocation(line: 185, column: 66, scope: !198, atomGroup: 6, atomRank: 1)
!213 = !DILocation(line: 185, column: 69, scope: !198)
!214 = !DILocation(line: 185, column: 93, scope: !198, atomGroup: 7, atomRank: 1)
!215 = !DILocation(line: 185, column: 97, scope: !198)
!216 = !DILocation(line: 187, column: 15, scope: !155)
!217 = !DILocation(line: 187, column: 33, scope: !155)
!218 = !DILocation(line: 187, column: 5, scope: !155)
!219 = !DILocation(line: 188, column: 1, scope: !155)
!220 = !DILocation(line: 188, column: 1, scope: !155, atomGroup: 8, atomRank: 1)
!221 = distinct !DISubprogram(name: "Adx_CalcOutVol", scope: !22, file: !22, line: 43, type: !222, scopeLine: 43, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !224, keyInstructions: true)
!222 = !DISubroutineType(types: !223)
!223 = !{!24, !24, !24}
!224 = !{!225, !226, !227, !228, !229}
!225 = !DILocalVariable(name: "ch", arg: 1, scope: !221, file: !22, line: 43, type: !24)
!226 = !DILocalVariable(name: "vol", arg: 2, scope: !221, file: !22, line: 43, type: !24)
!227 = !DILocalVariable(name: "kind", scope: !221, file: !22, line: 44, type: !24)
!228 = !DILocalVariable(name: "v", scope: !221, file: !22, line: 45, type: !24)
!229 = !DILocalVariable(name: "s", scope: !230, file: !22, line: 63, type: !232)
!230 = distinct !DILexicalBlock(scope: !231, file: !22, line: 62, column: 12)
!231 = distinct !DILexicalBlock(scope: !221, file: !22, line: 60, column: 9)
!232 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !17, line: 21, baseType: !233)
!233 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!234 = !DILocation(line: 0, scope: !221)
!235 = !DILocation(line: 47, column: 5, scope: !221, atomGroup: 1, atomRank: 1)
!236 = !DILocation(line: 0, scope: !237)
!237 = distinct !DILexicalBlock(scope: !221, file: !22, line: 47, column: 17)
!238 = !DILocation(line: 56, column: 17, scope: !221)
!239 = !DILocation(line: 56, column: 15, scope: !221)
!240 = !DILocation(line: 56, column: 42, scope: !221)
!241 = !DILocation(line: 56, column: 53, scope: !221)
!242 = !DILocation(line: 56, column: 40, scope: !221, atomGroup: 6, atomRank: 2)
!243 = !DILocation(line: 60, column: 13, scope: !231, atomGroup: 12, atomRank: 2)
!244 = !DILocation(line: 60, column: 13, scope: !231, atomGroup: 12, atomRank: 1)
!245 = !DILocation(line: 57, column: 15, scope: !221, atomGroup: 7, atomRank: 2)
!246 = !DILocation(line: 63, column: 33, scope: !230)
!247 = !DILocation(line: 63, column: 27, scope: !230)
!248 = !DILocation(line: 63, column: 40, scope: !230)
!249 = !DILocation(line: 63, column: 17, scope: !230, atomGroup: 14, atomRank: 2)
!250 = !DILocation(line: 0, scope: !230)
!251 = !DILocation(line: 65, column: 17, scope: !230)
!252 = !DILocation(line: 65, column: 21, scope: !230)
!253 = !DILocation(line: 65, column: 37, scope: !230, atomGroup: 15, atomRank: 3)
!254 = !DILocation(line: 65, column: 15, scope: !230, atomGroup: 15, atomRank: 2)
!255 = !DILocation(line: 0, scope: !231)
!256 = !DILocation(line: 67, column: 5, scope: !221, atomGroup: 17, atomRank: 1)
!257 = !DISubprogram(name: "Mathf_Sin", scope: !22, file: !22, line: 16, type: !258, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!258 = !DISubroutineType(types: !259)
!259 = !{!232, !232}
!260 = distinct !DISubprogram(name: "Adx_ConvPan", scope: !22, file: !22, line: 71, type: !261, scopeLine: 71, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !263, keyInstructions: true)
!261 = !DISubroutineType(types: !262)
!262 = !{!24, !24}
!263 = !{!264, !265}
!264 = !DILocalVariable(name: "pan", arg: 1, scope: !260, file: !22, line: 71, type: !24)
!265 = !DILocalVariable(name: "p", scope: !260, file: !22, line: 72, type: !24)
!266 = !DILocation(line: 0, scope: !260)
!267 = !DILocation(line: 72, column: 14, scope: !260, atomGroup: 2, atomRank: 1)
!268 = !DILocation(line: 75, column: 22, scope: !260, atomGroup: 6, atomRank: 2)
!269 = !DILocation(line: 75, column: 5, scope: !260, atomGroup: 6, atomRank: 1)
!270 = distinct !DISubprogram(name: "Adx_CalcVolume", scope: !22, file: !22, line: 79, type: !222, scopeLine: 79, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !271, keyInstructions: true)
!271 = !{!272, !273, !274, !275}
!272 = !DILocalVariable(name: "ch", arg: 1, scope: !270, file: !22, line: 79, type: !24)
!273 = !DILocalVariable(name: "vol", arg: 2, scope: !270, file: !22, line: 79, type: !24)
!274 = !DILocalVariable(name: "kind", scope: !270, file: !22, line: 80, type: !24)
!275 = !DILocalVariable(name: "v", scope: !270, file: !22, line: 81, type: !24)
!276 = !DILocation(line: 0, scope: !270)
!277 = !DILocation(line: 83, column: 5, scope: !270, atomGroup: 1, atomRank: 1)
!278 = !DILocation(line: 0, scope: !279)
!279 = distinct !DILexicalBlock(scope: !270, file: !22, line: 83, column: 17)
!280 = !DILocation(line: 92, column: 17, scope: !270)
!281 = !DILocation(line: 92, column: 15, scope: !270)
!282 = !DILocation(line: 92, column: 42, scope: !270)
!283 = !DILocation(line: 92, column: 53, scope: !270)
!284 = !DILocation(line: 92, column: 40, scope: !270, atomGroup: 6, atomRank: 2)
!285 = !DILocation(line: 93, column: 15, scope: !270, atomGroup: 7, atomRank: 2)
!286 = !DILocation(line: 94, column: 10, scope: !270, atomGroup: 9, atomRank: 1)
!287 = !DILocation(line: 96, column: 5, scope: !270, atomGroup: 13, atomRank: 1)
!288 = distinct !DISubprogram(name: "Adx_Stub265720", scope: !22, file: !22, line: 100, type: !289, scopeLine: 100, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!289 = !DISubroutineType(types: !290)
!290 = !{!24}
!291 = !DILocation(line: 101, column: 5, scope: !288, atomGroup: 1, atomRank: 1)
!292 = distinct !DISubprogram(name: "Adx_StopAll", scope: !22, file: !22, line: 105, type: !147, scopeLine: 105, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !293, keyInstructions: true)
!293 = !{!294, !295}
!294 = !DILocalVariable(name: "i", scope: !292, file: !22, line: 106, type: !24)
!295 = !DILocalVariable(name: "done", scope: !292, file: !22, line: 107, type: !24)
!296 = !DILocation(line: 141, column: 42, scope: !297, inlinedAt: !298)
!297 = distinct !DISubprogram(name: "Adx_ResumeSeVoice", scope: !22, file: !22, line: 140, type: !147, scopeLine: 140, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!298 = distinct !DILocation(line: 109, column: 5, scope: !292)
!299 = !DILocation(line: 141, column: 5, scope: !297, inlinedAt: !298)
!300 = !DILocation(line: 142, column: 42, scope: !297, inlinedAt: !298)
!301 = !DILocation(line: 142, column: 5, scope: !297, inlinedAt: !298)
!302 = !DILocation(line: 143, column: 45, scope: !297, inlinedAt: !298)
!303 = !DILocation(line: 143, column: 5, scope: !297, inlinedAt: !298)
!304 = !DILocation(line: 144, column: 45, scope: !297, inlinedAt: !298)
!305 = !DILocation(line: 144, column: 5, scope: !297, inlinedAt: !298)
!306 = !DILocation(line: 0, scope: !292)
!307 = !DILocation(line: 0, scope: !155, inlinedAt: !308)
!308 = distinct !DILocation(line: 111, column: 9, scope: !309)
!309 = distinct !DILexicalBlock(scope: !310, file: !22, line: 110, column: 29)
!310 = distinct !DILexicalBlock(scope: !292, file: !22, line: 110, column: 5)
!311 = !DILocation(line: 182, column: 22, scope: !168, inlinedAt: !308, atomGroup: 1, atomRank: 1)
!312 = !DILocation(line: 187, column: 33, scope: !155, inlinedAt: !308)
!313 = !DILocation(line: 187, column: 5, scope: !155, inlinedAt: !308)
!314 = !DILocation(line: 188, column: 1, scope: !155, inlinedAt: !308)
!315 = !DILocation(line: 185, column: 66, scope: !198, inlinedAt: !308, atomGroup: 34, atomRank: 1)
!316 = !DILocation(line: 185, column: 93, scope: !198, inlinedAt: !308, atomGroup: 35, atomRank: 1)
!317 = !DILocation(line: 185, column: 66, scope: !198, inlinedAt: !308, atomGroup: 41, atomRank: 1)
!318 = !DILocation(line: 185, column: 93, scope: !198, inlinedAt: !308, atomGroup: 42, atomRank: 1)
!319 = !DILocation(line: 113, column: 5, scope: !292)
!320 = !DILocation(line: 117, column: 29, scope: !321, atomGroup: 10, atomRank: 1)
!321 = distinct !DILexicalBlock(scope: !322, file: !22, line: 117, column: 16)
!322 = distinct !DILexicalBlock(scope: !323, file: !22, line: 115, column: 33)
!323 = distinct !DILexicalBlock(scope: !324, file: !22, line: 115, column: 9)
!324 = distinct !DILexicalBlock(scope: !292, file: !22, line: 113, column: 15)
!325 = !DILocalVariable(name: "ch", arg: 1, scope: !326, file: !22, line: 225, type: !24)
!326 = distinct !DISubprogram(name: "Adx_GetStat", scope: !22, file: !22, line: 225, type: !261, scopeLine: 225, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !327, keyInstructions: true)
!327 = !{!325}
!328 = !DILocation(line: 0, scope: !326, inlinedAt: !329)
!329 = distinct !DILocation(line: 119, column: 17, scope: !330)
!330 = distinct !DILexicalBlock(scope: !322, file: !22, line: 119, column: 17)
!331 = !DILocation(line: 226, column: 43, scope: !326, inlinedAt: !329)
!332 = !DILocation(line: 226, column: 12, scope: !326, inlinedAt: !329, atomGroup: 1, atomRank: 2)
!333 = !DILocation(line: 119, column: 32, scope: !330, atomGroup: 13, atomRank: 2)
!334 = !DILocation(line: 119, column: 32, scope: !330, atomGroup: 13, atomRank: 1)
!335 = !DILocation(line: 226, column: 12, scope: !326, inlinedAt: !329, atomGroup: 61, atomRank: 2)
!336 = !DILocation(line: 119, column: 32, scope: !330, atomGroup: 62, atomRank: 2)
!337 = !DILocation(line: 119, column: 32, scope: !330, atomGroup: 62, atomRank: 1)
!338 = !DILocation(line: 226, column: 12, scope: !326, inlinedAt: !329, atomGroup: 67, atomRank: 2)
!339 = !DILocation(line: 119, column: 32, scope: !330, atomGroup: 68, atomRank: 2)
!340 = !DILocation(line: 119, column: 32, scope: !330, atomGroup: 68, atomRank: 1)
!341 = !DILocation(line: 226, column: 12, scope: !326, inlinedAt: !329, atomGroup: 73, atomRank: 2)
!342 = !DILocation(line: 119, column: 32, scope: !330, atomGroup: 74, atomRank: 2)
!343 = !DILocation(line: 119, column: 32, scope: !330, atomGroup: 74, atomRank: 1)
!344 = !DILocation(line: 226, column: 12, scope: !326, inlinedAt: !329, atomGroup: 79, atomRank: 2)
!345 = !DILocation(line: 119, column: 32, scope: !330, atomGroup: 80, atomRank: 2)
!346 = !DILocation(line: 119, column: 32, scope: !330, atomGroup: 80, atomRank: 1)
!347 = !DILocation(line: 226, column: 12, scope: !326, inlinedAt: !329, atomGroup: 85, atomRank: 2)
!348 = !DILocation(line: 119, column: 32, scope: !330, atomGroup: 86, atomRank: 2)
!349 = !DILocation(line: 119, column: 32, scope: !330, atomGroup: 86, atomRank: 1)
!350 = !DILocation(line: 129, column: 1, scope: !292, atomGroup: 20, atomRank: 1)
!351 = !DILocation(line: 127, column: 9, scope: !324)
!352 = distinct !{!352, !319, !353}
!353 = !DILocation(line: 128, column: 5, scope: !292)
!354 = !DILocation(line: 141, column: 42, scope: !297)
!355 = !DILocation(line: 141, column: 5, scope: !297)
!356 = !DILocation(line: 142, column: 42, scope: !297)
!357 = !DILocation(line: 142, column: 5, scope: !297)
!358 = !DILocation(line: 143, column: 45, scope: !297)
!359 = !DILocation(line: 143, column: 5, scope: !297)
!360 = !DILocation(line: 144, column: 45, scope: !297)
!361 = !DILocation(line: 144, column: 5, scope: !297)
!362 = !DILocation(line: 145, column: 1, scope: !297, atomGroup: 1, atomRank: 1)
!363 = !DILocation(line: 0, scope: !326)
!364 = !DILocation(line: 226, column: 25, scope: !326)
!365 = !DILocation(line: 226, column: 43, scope: !326)
!366 = !DILocation(line: 226, column: 12, scope: !326, atomGroup: 1, atomRank: 2)
!367 = !DILocation(line: 226, column: 5, scope: !326, atomGroup: 1, atomRank: 1)
!368 = !DISubprogram(name: "ADXM_ExecMain", scope: !22, file: !22, line: 5, type: !147, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!369 = distinct !DISubprogram(name: "Adx_PauseSeVoice", scope: !22, file: !22, line: 132, type: !147, scopeLine: 132, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!370 = !DILocation(line: 133, column: 42, scope: !369)
!371 = !DILocation(line: 133, column: 5, scope: !369)
!372 = !DILocation(line: 134, column: 42, scope: !369)
!373 = !DILocation(line: 134, column: 5, scope: !369)
!374 = !DILocation(line: 135, column: 45, scope: !369)
!375 = !DILocation(line: 135, column: 5, scope: !369)
!376 = !DILocation(line: 136, column: 45, scope: !369)
!377 = !DILocation(line: 136, column: 5, scope: !369)
!378 = !DILocation(line: 137, column: 1, scope: !369, atomGroup: 1, atomRank: 1)
!379 = !DISubprogram(name: "ADXT_Pause", scope: !22, file: !22, line: 8, type: !380, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!380 = !DISubroutineType(types: !381)
!381 = !{null, !83, !24}
!382 = !DILocation(line: 0, scope: !66)
!383 = !DILocation(line: 150, column: 10, scope: !115, atomGroup: 1, atomRank: 2)
!384 = !DILocation(line: 150, column: 22, scope: !115, atomGroup: 1, atomRank: 1)
!385 = !DILocation(line: 152, column: 5, scope: !66, atomGroup: 4, atomRank: 1)
!386 = !DILocation(line: 154, column: 13, scope: !387)
!387 = distinct !DILexicalBlock(scope: !388, file: !22, line: 154, column: 13)
!388 = distinct !DILexicalBlock(scope: !66, file: !22, line: 152, column: 17)
!389 = !DILocation(line: 154, column: 13, scope: !387, atomGroup: 5, atomRank: 2)
!390 = !DILocation(line: 154, column: 13, scope: !387, atomGroup: 5, atomRank: 1)
!391 = !DILocation(line: 157, column: 13, scope: !392)
!392 = distinct !DILexicalBlock(scope: !388, file: !22, line: 157, column: 13)
!393 = !DILocation(line: 157, column: 13, scope: !392, atomGroup: 7, atomRank: 2)
!394 = !DILocation(line: 157, column: 13, scope: !392, atomGroup: 7, atomRank: 1)
!395 = !DILocation(line: 162, column: 13, scope: !396)
!396 = distinct !DILexicalBlock(scope: !388, file: !22, line: 162, column: 13)
!397 = !DILocation(line: 162, column: 13, scope: !396, atomGroup: 10, atomRank: 2)
!398 = !DILocation(line: 162, column: 13, scope: !396, atomGroup: 10, atomRank: 1)
!399 = !DILocation(line: 165, column: 13, scope: !400)
!400 = distinct !DILexicalBlock(scope: !388, file: !22, line: 165, column: 13)
!401 = !DILocation(line: 165, column: 13, scope: !400, atomGroup: 12, atomRank: 2)
!402 = !DILocation(line: 165, column: 13, scope: !400, atomGroup: 12, atomRank: 1)
!403 = !DILocation(line: 0, scope: !76, inlinedAt: !404)
!404 = distinct !DILocation(line: 170, column: 5, scope: !66)
!405 = !DILocation(line: 0, scope: !260, inlinedAt: !406)
!406 = distinct !DILocation(line: 247, column: 30, scope: !81, inlinedAt: !404)
!407 = !DILocation(line: 72, column: 14, scope: !260, inlinedAt: !406, atomGroup: 2, atomRank: 1)
!408 = !DILocation(line: 75, column: 22, scope: !260, inlinedAt: !406, atomGroup: 6, atomRank: 2)
!409 = !DILocation(line: 0, scope: !81, inlinedAt: !404)
!410 = !DILocation(line: 247, column: 72, scope: !81, inlinedAt: !404)
!411 = !DILocation(line: 247, column: 90, scope: !81, inlinedAt: !404)
!412 = !DILocation(line: 247, column: 90, scope: !81, inlinedAt: !404, atomGroup: 2, atomRank: 2)
!413 = !DILocation(line: 247, column: 97, scope: !81, inlinedAt: !404)
!414 = !DILocation(line: 0, scope: !260, inlinedAt: !415)
!415 = distinct !DILocation(line: 248, column: 30, scope: !87, inlinedAt: !404)
!416 = !DILocation(line: 0, scope: !87, inlinedAt: !404)
!417 = !DILocation(line: 248, column: 90, scope: !87, inlinedAt: !404, atomGroup: 4, atomRank: 2)
!418 = !DILocation(line: 248, column: 97, scope: !87, inlinedAt: !404)
!419 = !DILocation(line: 171, column: 5, scope: !66)
!420 = !DILocation(line: 172, column: 34, scope: !66)
!421 = !DILocation(line: 172, column: 5, scope: !66)
!422 = !DILocation(line: 173, column: 41, scope: !66)
!423 = !DILocation(line: 173, column: 5, scope: !66)
!424 = !DILocation(line: 0, scope: !130, inlinedAt: !425)
!425 = distinct !DILocation(line: 175, column: 5, scope: !66)
!426 = !DILocation(line: 38, column: 19, scope: !137, inlinedAt: !425, atomGroup: 1, atomRank: 1)
!427 = !DILocation(line: 38, column: 46, scope: !136, inlinedAt: !425, atomGroup: 3, atomRank: 2)
!428 = !DILocation(line: 0, scope: !136, inlinedAt: !425)
!429 = !DILocation(line: 38, column: 58, scope: !136, inlinedAt: !425)
!430 = !DILocation(line: 38, column: 71, scope: !136, inlinedAt: !425, atomGroup: 4, atomRank: 1)
!431 = !DILocation(line: 38, column: 80, scope: !432, inlinedAt: !425, atomGroup: 5, atomRank: 2)
!432 = distinct !DILexicalBlock(scope: !136, file: !22, line: 38, column: 78)
!433 = !DILocation(line: 38, column: 88, scope: !432, inlinedAt: !425, atomGroup: 5, atomRank: 1)
!434 = !DILocation(line: 38, column: 90, scope: !432, inlinedAt: !425)
!435 = !DILocation(line: 38, column: 90, scope: !432, inlinedAt: !425, atomGroup: 6, atomRank: 2)
!436 = !DILocation(line: 38, column: 88, scope: !432, inlinedAt: !425, atomGroup: 6, atomRank: 1)
!437 = !DILocation(line: 38, column: 121, scope: !432, inlinedAt: !425)
!438 = !DILocation(line: 38, column: 139, scope: !432, inlinedAt: !425)
!439 = !DILocation(line: 38, column: 106, scope: !432, inlinedAt: !425)
!440 = !DILocation(line: 177, column: 1, scope: !66, atomGroup: 15, atomRank: 1)
!441 = !DISubprogram(name: "BtlScript_IsSlotBusy", scope: !22, file: !22, line: 17, type: !222, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!442 = !DILocation(line: 0, scope: !76)
!443 = !DILocation(line: 0, scope: !260, inlinedAt: !444)
!444 = distinct !DILocation(line: 247, column: 30, scope: !81)
!445 = !DILocation(line: 72, column: 14, scope: !260, inlinedAt: !444, atomGroup: 2, atomRank: 1)
!446 = !DILocation(line: 75, column: 22, scope: !260, inlinedAt: !444, atomGroup: 6, atomRank: 2)
!447 = !DILocation(line: 0, scope: !81)
!448 = !DILocation(line: 247, column: 72, scope: !81)
!449 = !DILocation(line: 247, column: 90, scope: !81)
!450 = !DILocation(line: 247, column: 90, scope: !81, atomGroup: 2, atomRank: 2)
!451 = !DILocation(line: 247, column: 97, scope: !81)
!452 = !DILocation(line: 0, scope: !260, inlinedAt: !453)
!453 = distinct !DILocation(line: 248, column: 30, scope: !87)
!454 = !DILocation(line: 72, column: 14, scope: !260, inlinedAt: !453, atomGroup: 2, atomRank: 1)
!455 = !DILocation(line: 75, column: 22, scope: !260, inlinedAt: !453, atomGroup: 6, atomRank: 2)
!456 = !DILocation(line: 0, scope: !87)
!457 = !DILocation(line: 248, column: 90, scope: !87, atomGroup: 4, atomRank: 2)
!458 = !DILocation(line: 248, column: 97, scope: !87)
!459 = !DILocation(line: 249, column: 1, scope: !76, atomGroup: 5, atomRank: 1)
!460 = distinct !DISubprogram(name: "Adx_SetVolume", scope: !22, file: !22, line: 218, type: !131, scopeLine: 218, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !461, keyInstructions: true)
!461 = !{!462, !463, !464, !465, !467}
!462 = !DILocalVariable(name: "ch", arg: 1, scope: !460, file: !22, line: 218, type: !24)
!463 = !DILocalVariable(name: "vol", arg: 2, scope: !460, file: !22, line: 218, type: !24)
!464 = !DILocalVariable(name: "adxt", scope: !460, file: !22, line: 219, type: !83)
!465 = !DILocalVariable(name: "__r2l1", scope: !466, file: !22, line: 221, type: !24)
!466 = distinct !DILexicalBlock(scope: !460, file: !22, line: 221, column: 6)
!467 = !DILocalVariable(name: "__r2l2", scope: !466, file: !22, line: 221, type: !83)
!468 = !DILocation(line: 0, scope: !460)
!469 = !DILocation(line: 219, column: 20, scope: !460)
!470 = !DILocation(line: 219, column: 38, scope: !460)
!471 = !DILocation(line: 219, column: 38, scope: !460, atomGroup: 1, atomRank: 2)
!472 = !DILocation(line: 0, scope: !221, inlinedAt: !473)
!473 = distinct !DILocation(line: 221, column: 30, scope: !466)
!474 = !DILocation(line: 47, column: 5, scope: !221, inlinedAt: !473, atomGroup: 1, atomRank: 1)
!475 = !DILocation(line: 0, scope: !237, inlinedAt: !473)
!476 = !DILocation(line: 56, column: 17, scope: !221, inlinedAt: !473)
!477 = !DILocation(line: 56, column: 15, scope: !221, inlinedAt: !473)
!478 = !DILocation(line: 56, column: 42, scope: !221, inlinedAt: !473)
!479 = !DILocation(line: 56, column: 53, scope: !221, inlinedAt: !473)
!480 = !DILocation(line: 56, column: 40, scope: !221, inlinedAt: !473, atomGroup: 6, atomRank: 2)
!481 = !DILocation(line: 60, column: 13, scope: !231, inlinedAt: !473, atomGroup: 12, atomRank: 2)
!482 = !DILocation(line: 60, column: 13, scope: !231, inlinedAt: !473, atomGroup: 12, atomRank: 1)
!483 = !DILocation(line: 57, column: 15, scope: !221, inlinedAt: !473, atomGroup: 7, atomRank: 2)
!484 = !DILocation(line: 63, column: 33, scope: !230, inlinedAt: !473)
!485 = !DILocation(line: 63, column: 27, scope: !230, inlinedAt: !473)
!486 = !DILocation(line: 63, column: 40, scope: !230, inlinedAt: !473)
!487 = !DILocation(line: 63, column: 17, scope: !230, inlinedAt: !473, atomGroup: 14, atomRank: 2)
!488 = !DILocation(line: 0, scope: !230, inlinedAt: !473)
!489 = !DILocation(line: 65, column: 17, scope: !230, inlinedAt: !473)
!490 = !DILocation(line: 65, column: 21, scope: !230, inlinedAt: !473)
!491 = !DILocation(line: 65, column: 37, scope: !230, inlinedAt: !473, atomGroup: 15, atomRank: 3)
!492 = !DILocation(line: 65, column: 15, scope: !230, inlinedAt: !473, atomGroup: 15, atomRank: 2)
!493 = !DILocation(line: 0, scope: !231, inlinedAt: !473)
!494 = !DILocation(line: 0, scope: !466)
!495 = !DILocation(line: 221, column: 85, scope: !466)
!496 = !DILocation(line: 222, column: 1, scope: !460, atomGroup: 4, atomRank: 1)
!497 = !DISubprogram(name: "File_StartAdxById", scope: !84, file: !84, line: 116, type: !380, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!498 = !DISubprogram(name: "ADXT_Stop", scope: !22, file: !22, line: 6, type: !499, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!499 = !DISubroutineType(types: !500)
!500 = !{null, !83}
!501 = distinct !DISubprogram(name: "Adx_PlayPaused", scope: !22, file: !22, line: 191, type: !67, scopeLine: 191, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !502, keyInstructions: true)
!502 = !{!503, !504, !505, !506}
!503 = !DILocalVariable(name: "ch", arg: 1, scope: !501, file: !22, line: 191, type: !24)
!504 = !DILocalVariable(name: "id", arg: 2, scope: !501, file: !22, line: 191, type: !24)
!505 = !DILocalVariable(name: "vol", arg: 3, scope: !501, file: !22, line: 191, type: !24)
!506 = !DILocalVariable(name: "pan", arg: 4, scope: !501, file: !22, line: 191, type: !24)
!507 = !DILocation(line: 0, scope: !501)
!508 = !DILocation(line: 0, scope: !76, inlinedAt: !509)
!509 = distinct !DILocation(line: 192, column: 5, scope: !501)
!510 = !DILocation(line: 0, scope: !260, inlinedAt: !511)
!511 = distinct !DILocation(line: 247, column: 30, scope: !81, inlinedAt: !509)
!512 = !DILocation(line: 72, column: 14, scope: !260, inlinedAt: !511, atomGroup: 2, atomRank: 1)
!513 = !DILocation(line: 75, column: 22, scope: !260, inlinedAt: !511, atomGroup: 6, atomRank: 2)
!514 = !DILocation(line: 0, scope: !81, inlinedAt: !509)
!515 = !DILocation(line: 247, column: 72, scope: !81, inlinedAt: !509)
!516 = !DILocation(line: 247, column: 90, scope: !81, inlinedAt: !509)
!517 = !DILocation(line: 247, column: 90, scope: !81, inlinedAt: !509, atomGroup: 2, atomRank: 2)
!518 = !DILocation(line: 247, column: 97, scope: !81, inlinedAt: !509)
!519 = !DILocation(line: 0, scope: !260, inlinedAt: !520)
!520 = distinct !DILocation(line: 248, column: 30, scope: !87, inlinedAt: !509)
!521 = !DILocation(line: 0, scope: !87, inlinedAt: !509)
!522 = !DILocation(line: 248, column: 90, scope: !87, inlinedAt: !509, atomGroup: 4, atomRank: 2)
!523 = !DILocation(line: 248, column: 97, scope: !87, inlinedAt: !509)
!524 = !DILocation(line: 193, column: 5, scope: !501)
!525 = !DILocation(line: 194, column: 34, scope: !501)
!526 = !DILocation(line: 194, column: 5, scope: !501)
!527 = !DILocation(line: 195, column: 41, scope: !501)
!528 = !DILocation(line: 195, column: 5, scope: !501)
!529 = !DILocation(line: 0, scope: !130, inlinedAt: !530)
!530 = distinct !DILocation(line: 197, column: 5, scope: !501)
!531 = !DILocation(line: 38, column: 19, scope: !137, inlinedAt: !530, atomGroup: 1, atomRank: 1)
!532 = !DILocation(line: 38, column: 46, scope: !136, inlinedAt: !530, atomGroup: 3, atomRank: 2)
!533 = !DILocation(line: 0, scope: !136, inlinedAt: !530)
!534 = !DILocation(line: 38, column: 58, scope: !136, inlinedAt: !530)
!535 = !DILocation(line: 38, column: 71, scope: !136, inlinedAt: !530, atomGroup: 4, atomRank: 1)
!536 = !DILocation(line: 38, column: 80, scope: !432, inlinedAt: !530, atomGroup: 5, atomRank: 2)
!537 = !DILocation(line: 38, column: 88, scope: !432, inlinedAt: !530, atomGroup: 5, atomRank: 1)
!538 = !DILocation(line: 38, column: 90, scope: !432, inlinedAt: !530)
!539 = !DILocation(line: 38, column: 90, scope: !432, inlinedAt: !530, atomGroup: 6, atomRank: 2)
!540 = !DILocation(line: 38, column: 88, scope: !432, inlinedAt: !530, atomGroup: 6, atomRank: 1)
!541 = !DILocation(line: 38, column: 121, scope: !432, inlinedAt: !530)
!542 = !DILocation(line: 38, column: 139, scope: !432, inlinedAt: !530)
!543 = !DILocation(line: 38, column: 106, scope: !432, inlinedAt: !530)
!544 = !DILocation(line: 199, column: 1, scope: !501, atomGroup: 1, atomRank: 1)
!545 = distinct !DISubprogram(name: "Adx_PlayFilePaused", scope: !22, file: !22, line: 202, type: !546, scopeLine: 202, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !550, keyInstructions: true)
!546 = !DISubroutineType(types: !547)
!547 = !{null, !24, !548, !24, !24}
!548 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !549, size: 64)
!549 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!550 = !{!551, !552, !553, !554}
!551 = !DILocalVariable(name: "ch", arg: 1, scope: !545, file: !22, line: 202, type: !24)
!552 = !DILocalVariable(name: "fname", arg: 2, scope: !545, file: !22, line: 202, type: !548)
!553 = !DILocalVariable(name: "vol", arg: 3, scope: !545, file: !22, line: 202, type: !24)
!554 = !DILocalVariable(name: "pan", arg: 4, scope: !545, file: !22, line: 202, type: !24)
!555 = !DILocation(line: 0, scope: !545)
!556 = !DILocation(line: 0, scope: !76, inlinedAt: !557)
!557 = distinct !DILocation(line: 203, column: 5, scope: !545)
!558 = !DILocation(line: 0, scope: !260, inlinedAt: !559)
!559 = distinct !DILocation(line: 247, column: 30, scope: !81, inlinedAt: !557)
!560 = !DILocation(line: 72, column: 14, scope: !260, inlinedAt: !559, atomGroup: 2, atomRank: 1)
!561 = !DILocation(line: 75, column: 22, scope: !260, inlinedAt: !559, atomGroup: 6, atomRank: 2)
!562 = !DILocation(line: 0, scope: !81, inlinedAt: !557)
!563 = !DILocation(line: 247, column: 72, scope: !81, inlinedAt: !557)
!564 = !DILocation(line: 247, column: 90, scope: !81, inlinedAt: !557)
!565 = !DILocation(line: 247, column: 90, scope: !81, inlinedAt: !557, atomGroup: 2, atomRank: 2)
!566 = !DILocation(line: 247, column: 97, scope: !81, inlinedAt: !557)
!567 = !DILocation(line: 0, scope: !260, inlinedAt: !568)
!568 = distinct !DILocation(line: 248, column: 30, scope: !87, inlinedAt: !557)
!569 = !DILocation(line: 0, scope: !87, inlinedAt: !557)
!570 = !DILocation(line: 248, column: 90, scope: !87, inlinedAt: !557, atomGroup: 4, atomRank: 2)
!571 = !DILocation(line: 248, column: 97, scope: !87, inlinedAt: !557)
!572 = !DILocation(line: 204, column: 5, scope: !545)
!573 = !DILocation(line: 205, column: 34, scope: !545)
!574 = !DILocation(line: 205, column: 5, scope: !545)
!575 = !DILocation(line: 206, column: 39, scope: !545)
!576 = !DILocation(line: 206, column: 5, scope: !545)
!577 = !DILocation(line: 0, scope: !130, inlinedAt: !578)
!578 = distinct !DILocation(line: 208, column: 5, scope: !545)
!579 = !DILocation(line: 38, column: 19, scope: !137, inlinedAt: !578, atomGroup: 1, atomRank: 1)
!580 = !DILocation(line: 0, scope: !136, inlinedAt: !578)
!581 = !DILocation(line: 38, column: 58, scope: !136, inlinedAt: !578)
!582 = !DILocation(line: 38, column: 71, scope: !136, inlinedAt: !578, atomGroup: 4, atomRank: 1)
!583 = !DILocation(line: 38, column: 88, scope: !432, inlinedAt: !578, atomGroup: 5, atomRank: 1)
!584 = !DILocation(line: 210, column: 1, scope: !545, atomGroup: 1, atomRank: 1)
!585 = !DISubprogram(name: "ADXT_StartFname", scope: !22, file: !22, line: 12, type: !586, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!586 = !DISubroutineType(types: !587)
!587 = !{null, !83, !548}
!588 = distinct !DISubprogram(name: "Adx_Resume", scope: !22, file: !22, line: 213, type: !39, scopeLine: 213, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !589, keyInstructions: true)
!589 = !{!590}
!590 = !DILocalVariable(name: "ch", arg: 1, scope: !588, file: !22, line: 213, type: !24)
!591 = !DILocation(line: 0, scope: !588)
!592 = !DILocation(line: 214, column: 16, scope: !588)
!593 = !DILocation(line: 214, column: 34, scope: !588)
!594 = !DILocation(line: 214, column: 5, scope: !588)
!595 = !DILocation(line: 215, column: 1, scope: !588, atomGroup: 1, atomRank: 1)
!596 = !DISubprogram(name: "ADXT_SetOutVol", scope: !22, file: !22, line: 9, type: !380, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!597 = !DISubprogram(name: "ADXT_GetStat", scope: !22, file: !22, line: 7, type: !598, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!598 = !DISubroutineType(types: !599)
!599 = !{!24, !83}
!600 = distinct !DISubprogram(name: "Adx_IsStopped", scope: !22, file: !22, line: 230, type: !261, scopeLine: 230, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !601, keyInstructions: true)
!601 = !{!602, !603}
!602 = !DILocalVariable(name: "ch", arg: 1, scope: !600, file: !22, line: 230, type: !24)
!603 = !DILocalVariable(name: "stopped", scope: !600, file: !22, line: 231, type: !24)
!604 = !DILocation(line: 0, scope: !600)
!605 = !DILocation(line: 0, scope: !326, inlinedAt: !606)
!606 = distinct !DILocation(line: 233, column: 13, scope: !600)
!607 = !DILocation(line: 226, column: 25, scope: !326, inlinedAt: !606)
!608 = !DILocation(line: 226, column: 43, scope: !326, inlinedAt: !606)
!609 = !DILocation(line: 226, column: 12, scope: !326, inlinedAt: !606, atomGroup: 1, atomRank: 2)
!610 = !DILocation(line: 233, column: 5, scope: !600, atomGroup: 1, atomRank: 1)
!611 = !DILocation(line: 242, column: 5, scope: !600, atomGroup: 7, atomRank: 1)
!612 = !DISubprogram(name: "ADXT_SetOutPan", scope: !22, file: !22, line: 11, type: !613, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!613 = !DISubroutineType(types: !614)
!614 = !{null, !83, !24, !24}
!615 = distinct !DISubprogram(name: "Adx_FadeOutStep", scope: !22, file: !22, line: 252, type: !39, scopeLine: 252, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !616, keyInstructions: true)
!616 = !{!617, !618, !619}
!617 = !DILocalVariable(name: "ch", arg: 1, scope: !615, file: !22, line: 252, type: !24)
!618 = !DILocalVariable(name: "min", scope: !615, file: !22, line: 256, type: !24)
!619 = !DILocalVariable(name: "vol", scope: !615, file: !22, line: 257, type: !24)
!620 = !DILocation(line: 0, scope: !615)
!621 = !DILocation(line: 254, column: 10, scope: !622, atomGroup: 1, atomRank: 2)
!622 = distinct !DILexicalBlock(scope: !615, file: !22, line: 254, column: 8)
!623 = !DILocation(line: 254, column: 22, scope: !622, atomGroup: 1, atomRank: 1)
!624 = !DILocation(line: 257, column: 30, scope: !615)
!625 = !DILocation(line: 257, column: 48, scope: !615)
!626 = !DILocation(line: 257, column: 15, scope: !615, atomGroup: 5, atomRank: 2)
!627 = !DILocation(line: 259, column: 13, scope: !628, atomGroup: 6, atomRank: 2)
!628 = distinct !DILexicalBlock(scope: !615, file: !22, line: 259, column: 9)
!629 = !DILocation(line: 259, column: 13, scope: !628, atomGroup: 6, atomRank: 1)
!630 = !DILocation(line: 261, column: 17, scope: !631, atomGroup: 8, atomRank: 1)
!631 = distinct !DILexicalBlock(scope: !632, file: !22, line: 261, column: 13)
!632 = distinct !DILexicalBlock(scope: !628, file: !22, line: 259, column: 20)
!633 = !DILocation(line: 264, column: 42, scope: !632)
!634 = !DILocation(line: 264, column: 9, scope: !632)
!635 = !DILocation(line: 265, column: 5, scope: !632)
!636 = !DILocation(line: 266, column: 1, scope: !615, atomGroup: 10, atomRank: 1)
!637 = !DISubprogram(name: "ADXT_GetOutVol", scope: !22, file: !22, line: 10, type: !598, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!638 = distinct !DISubprogram(name: "Adx_SetMono", scope: !22, file: !22, line: 269, type: !39, scopeLine: 269, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !639, keyInstructions: true)
!639 = !{!640}
!640 = !DILocalVariable(name: "mono", arg: 1, scope: !638, file: !22, line: 269, type: !24)
!641 = !DILocation(line: 0, scope: !638)
!642 = !DILocation(line: 270, column: 29, scope: !638)
!643 = !DILocation(line: 270, column: 5, scope: !638)
!644 = !DILocation(line: 271, column: 1, scope: !638, atomGroup: 1, atomRank: 1)
!645 = !DISubprogram(name: "ADXT_SetOutputMono", scope: !22, file: !22, line: 13, type: !39, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!646 = !DILocation(line: 0, scope: !57)
!647 = !DILocation(line: 0, scope: !66, inlinedAt: !648)
!648 = distinct !DILocation(line: 275, column: 5, scope: !57)
!649 = !DILocation(line: 150, column: 22, scope: !115, inlinedAt: !648, atomGroup: 1, atomRank: 1)
!650 = !DILocation(line: 0, scope: !76, inlinedAt: !651)
!651 = distinct !DILocation(line: 170, column: 5, scope: !66, inlinedAt: !648)
!652 = !DILocation(line: 0, scope: !260, inlinedAt: !653)
!653 = distinct !DILocation(line: 247, column: 30, scope: !81, inlinedAt: !651)
!654 = !DILocation(line: 72, column: 14, scope: !260, inlinedAt: !653, atomGroup: 2, atomRank: 1)
!655 = !DILocation(line: 75, column: 22, scope: !260, inlinedAt: !653, atomGroup: 6, atomRank: 2)
!656 = !DILocation(line: 0, scope: !81, inlinedAt: !651)
!657 = !DILocation(line: 247, column: 90, scope: !81, inlinedAt: !651, atomGroup: 2, atomRank: 2)
!658 = !DILocation(line: 247, column: 97, scope: !81, inlinedAt: !651)
!659 = !DILocation(line: 0, scope: !260, inlinedAt: !660)
!660 = distinct !DILocation(line: 248, column: 30, scope: !87, inlinedAt: !651)
!661 = !DILocation(line: 0, scope: !87, inlinedAt: !651)
!662 = !DILocation(line: 248, column: 90, scope: !87, inlinedAt: !651, atomGroup: 4, atomRank: 2)
!663 = !DILocation(line: 248, column: 97, scope: !87, inlinedAt: !651)
!664 = !DILocation(line: 171, column: 5, scope: !66, inlinedAt: !648)
!665 = !DILocation(line: 172, column: 34, scope: !66, inlinedAt: !648)
!666 = !DILocation(line: 172, column: 5, scope: !66, inlinedAt: !648)
!667 = !DILocation(line: 173, column: 41, scope: !66, inlinedAt: !648)
!668 = !DILocation(line: 173, column: 5, scope: !66, inlinedAt: !648)
!669 = !DILocation(line: 0, scope: !130, inlinedAt: !670)
!670 = distinct !DILocation(line: 175, column: 5, scope: !66, inlinedAt: !648)
!671 = !DILocation(line: 38, column: 19, scope: !137, inlinedAt: !670, atomGroup: 1, atomRank: 1)
!672 = !DILocation(line: 276, column: 1, scope: !57, atomGroup: 1, atomRank: 1)
!673 = distinct !DISubprogram(name: "Bgm_SetVolume", scope: !22, file: !22, line: 289, type: !39, scopeLine: 289, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !674, keyInstructions: true)
!674 = !{!675}
!675 = !DILocalVariable(name: "vol", arg: 1, scope: !673, file: !22, line: 289, type: !24)
!676 = !DILocation(line: 0, scope: !673)
!677 = !DILocation(line: 290, column: 5, scope: !673)
!678 = !DILocation(line: 291, column: 1, scope: !673, atomGroup: 1, atomRank: 1)
!679 = distinct !DISubprogram(name: "Bgm_GetStat", scope: !22, file: !22, line: 294, type: !289, scopeLine: 294, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!680 = !DILocation(line: 0, scope: !326, inlinedAt: !681)
!681 = distinct !DILocation(line: 295, column: 12, scope: !679)
!682 = !DILocation(line: 226, column: 43, scope: !326, inlinedAt: !681)
!683 = !DILocation(line: 226, column: 12, scope: !326, inlinedAt: !681, atomGroup: 1, atomRank: 2)
!684 = !DILocation(line: 295, column: 5, scope: !679, atomGroup: 1, atomRank: 1)
!685 = distinct !DISubprogram(name: "Bgm_IsStopped", scope: !22, file: !22, line: 299, type: !289, scopeLine: 299, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!686 = !DILocation(line: 0, scope: !600, inlinedAt: !687)
!687 = distinct !DILocation(line: 300, column: 12, scope: !685)
!688 = !DILocation(line: 0, scope: !326, inlinedAt: !689)
!689 = distinct !DILocation(line: 233, column: 13, scope: !600, inlinedAt: !687)
!690 = !DILocation(line: 226, column: 43, scope: !326, inlinedAt: !689)
!691 = !DILocation(line: 226, column: 12, scope: !326, inlinedAt: !689, atomGroup: 1, atomRank: 2)
!692 = !DILocation(line: 233, column: 5, scope: !600, inlinedAt: !687, atomGroup: 1, atomRank: 1)
!693 = !DILocation(line: 300, column: 5, scope: !685, atomGroup: 1, atomRank: 1)
!694 = distinct !DISubprogram(name: "Bgm_FadeOutStep", scope: !22, file: !22, line: 304, type: !147, scopeLine: 304, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!695 = !DILocation(line: 0, scope: !615, inlinedAt: !696)
!696 = distinct !DILocation(line: 305, column: 5, scope: !694)
!697 = !DILocation(line: 254, column: 22, scope: !622, inlinedAt: !696, atomGroup: 1, atomRank: 1)
!698 = !DILocation(line: 257, column: 48, scope: !615, inlinedAt: !696)
!699 = !DILocation(line: 257, column: 15, scope: !615, inlinedAt: !696, atomGroup: 5, atomRank: 2)
!700 = !DILocation(line: 259, column: 13, scope: !628, inlinedAt: !696, atomGroup: 6, atomRank: 2)
!701 = !DILocation(line: 259, column: 13, scope: !628, inlinedAt: !696, atomGroup: 6, atomRank: 1)
!702 = !DILocation(line: 261, column: 17, scope: !631, inlinedAt: !696, atomGroup: 8, atomRank: 1)
!703 = !DILocation(line: 264, column: 42, scope: !632, inlinedAt: !696)
!704 = !DILocation(line: 264, column: 9, scope: !632, inlinedAt: !696)
!705 = !DILocation(line: 265, column: 5, scope: !632, inlinedAt: !696)
!706 = !DILocation(line: 306, column: 1, scope: !694, atomGroup: 1, atomRank: 1)
!707 = distinct !DISubprogram(name: "MapBgm_PlayEx", scope: !22, file: !22, line: 309, type: !58, scopeLine: 309, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !708, keyInstructions: true)
!708 = !{!709, !710, !711}
!709 = !DILocalVariable(name: "id", arg: 1, scope: !707, file: !22, line: 309, type: !24)
!710 = !DILocalVariable(name: "vol", arg: 2, scope: !707, file: !22, line: 309, type: !24)
!711 = !DILocalVariable(name: "pan", arg: 3, scope: !707, file: !22, line: 309, type: !24)
!712 = !DILocation(line: 0, scope: !707)
!713 = !DILocation(line: 0, scope: !66, inlinedAt: !714)
!714 = distinct !DILocation(line: 310, column: 5, scope: !707)
!715 = !DILocation(line: 0, scope: !76, inlinedAt: !716)
!716 = distinct !DILocation(line: 170, column: 5, scope: !66, inlinedAt: !714)
!717 = !DILocation(line: 0, scope: !260, inlinedAt: !718)
!718 = distinct !DILocation(line: 247, column: 30, scope: !81, inlinedAt: !716)
!719 = !DILocation(line: 72, column: 14, scope: !260, inlinedAt: !718, atomGroup: 2, atomRank: 1)
!720 = !DILocation(line: 75, column: 22, scope: !260, inlinedAt: !718, atomGroup: 6, atomRank: 2)
!721 = !DILocation(line: 0, scope: !81, inlinedAt: !716)
!722 = !DILocation(line: 247, column: 90, scope: !81, inlinedAt: !716, atomGroup: 2, atomRank: 2)
!723 = !DILocation(line: 247, column: 97, scope: !81, inlinedAt: !716)
!724 = !DILocation(line: 0, scope: !260, inlinedAt: !725)
!725 = distinct !DILocation(line: 248, column: 30, scope: !87, inlinedAt: !716)
!726 = !DILocation(line: 0, scope: !87, inlinedAt: !716)
!727 = !DILocation(line: 248, column: 90, scope: !87, inlinedAt: !716, atomGroup: 4, atomRank: 2)
!728 = !DILocation(line: 248, column: 97, scope: !87, inlinedAt: !716)
!729 = !DILocation(line: 171, column: 5, scope: !66, inlinedAt: !714)
!730 = !DILocation(line: 172, column: 34, scope: !66, inlinedAt: !714)
!731 = !DILocation(line: 172, column: 5, scope: !66, inlinedAt: !714)
!732 = !DILocation(line: 173, column: 41, scope: !66, inlinedAt: !714)
!733 = !DILocation(line: 173, column: 5, scope: !66, inlinedAt: !714)
!734 = !DILocation(line: 311, column: 1, scope: !707, atomGroup: 1, atomRank: 1)
!735 = distinct !DISubprogram(name: "MapBgm_Play", scope: !22, file: !22, line: 314, type: !39, scopeLine: 314, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !736, keyInstructions: true)
!736 = !{!737}
!737 = !DILocalVariable(name: "id", arg: 1, scope: !735, file: !22, line: 314, type: !24)
!738 = !DILocation(line: 0, scope: !735)
!739 = !DILocation(line: 0, scope: !707, inlinedAt: !740)
!740 = distinct !DILocation(line: 315, column: 5, scope: !735)
!741 = !DILocation(line: 0, scope: !66, inlinedAt: !742)
!742 = distinct !DILocation(line: 310, column: 5, scope: !707, inlinedAt: !740)
!743 = !DILocation(line: 0, scope: !76, inlinedAt: !744)
!744 = distinct !DILocation(line: 170, column: 5, scope: !66, inlinedAt: !742)
!745 = !DILocation(line: 0, scope: !81, inlinedAt: !744)
!746 = !DILocation(line: 247, column: 90, scope: !81, inlinedAt: !744, atomGroup: 2, atomRank: 2)
!747 = !DILocation(line: 247, column: 97, scope: !81, inlinedAt: !744)
!748 = !DILocation(line: 0, scope: !87, inlinedAt: !744)
!749 = !DILocation(line: 248, column: 90, scope: !87, inlinedAt: !744, atomGroup: 4, atomRank: 2)
!750 = !DILocation(line: 248, column: 97, scope: !87, inlinedAt: !744)
!751 = !DILocation(line: 171, column: 5, scope: !66, inlinedAt: !742)
!752 = !DILocation(line: 172, column: 34, scope: !66, inlinedAt: !742)
!753 = !DILocation(line: 172, column: 5, scope: !66, inlinedAt: !742)
!754 = !DILocation(line: 173, column: 41, scope: !66, inlinedAt: !742)
!755 = !DILocation(line: 173, column: 5, scope: !66, inlinedAt: !742)
!756 = !DILocation(line: 316, column: 1, scope: !735, atomGroup: 1, atomRank: 1)
!757 = distinct !DISubprogram(name: "MapBgm_Stop", scope: !22, file: !22, line: 319, type: !147, scopeLine: 319, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!758 = !DILocation(line: 0, scope: !155, inlinedAt: !759)
!759 = distinct !DILocation(line: 320, column: 5, scope: !757)
!760 = !DILocation(line: 187, column: 33, scope: !155, inlinedAt: !759)
!761 = !DILocation(line: 187, column: 5, scope: !155, inlinedAt: !759)
!762 = !DILocation(line: 321, column: 1, scope: !757, atomGroup: 1, atomRank: 1)
!763 = distinct !DISubprogram(name: "MapBgm_SetVolume", scope: !22, file: !22, line: 324, type: !39, scopeLine: 324, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !764, keyInstructions: true)
!764 = !{!765}
!765 = !DILocalVariable(name: "vol", arg: 1, scope: !763, file: !22, line: 324, type: !24)
!766 = !DILocation(line: 0, scope: !763)
!767 = !DILocation(line: 325, column: 5, scope: !763)
!768 = !DILocation(line: 326, column: 1, scope: !763, atomGroup: 1, atomRank: 1)
!769 = distinct !DISubprogram(name: "MapBgm_GetStat", scope: !22, file: !22, line: 329, type: !289, scopeLine: 329, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!770 = !DILocation(line: 0, scope: !326, inlinedAt: !771)
!771 = distinct !DILocation(line: 330, column: 12, scope: !769)
!772 = !DILocation(line: 226, column: 43, scope: !326, inlinedAt: !771)
!773 = !DILocation(line: 226, column: 12, scope: !326, inlinedAt: !771, atomGroup: 1, atomRank: 2)
!774 = !DILocation(line: 330, column: 5, scope: !769, atomGroup: 1, atomRank: 1)
!775 = distinct !DISubprogram(name: "MapBgm_IsStopped", scope: !22, file: !22, line: 334, type: !289, scopeLine: 334, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!776 = !DILocation(line: 0, scope: !600, inlinedAt: !777)
!777 = distinct !DILocation(line: 335, column: 12, scope: !775)
!778 = !DILocation(line: 0, scope: !326, inlinedAt: !779)
!779 = distinct !DILocation(line: 233, column: 13, scope: !600, inlinedAt: !777)
!780 = !DILocation(line: 226, column: 43, scope: !326, inlinedAt: !779)
!781 = !DILocation(line: 226, column: 12, scope: !326, inlinedAt: !779, atomGroup: 1, atomRank: 2)
!782 = !DILocation(line: 233, column: 5, scope: !600, inlinedAt: !777, atomGroup: 1, atomRank: 1)
!783 = !DILocation(line: 335, column: 5, scope: !775, atomGroup: 1, atomRank: 1)
!784 = distinct !DISubprogram(name: "MapBgm_FadeOutStep", scope: !22, file: !22, line: 339, type: !147, scopeLine: 339, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!785 = !DILocation(line: 0, scope: !615, inlinedAt: !786)
!786 = distinct !DILocation(line: 340, column: 5, scope: !784)
!787 = !DILocation(line: 257, column: 48, scope: !615, inlinedAt: !786)
!788 = !DILocation(line: 257, column: 15, scope: !615, inlinedAt: !786, atomGroup: 5, atomRank: 2)
!789 = !DILocation(line: 259, column: 13, scope: !628, inlinedAt: !786, atomGroup: 6, atomRank: 2)
!790 = !DILocation(line: 259, column: 13, scope: !628, inlinedAt: !786, atomGroup: 6, atomRank: 1)
!791 = !DILocation(line: 261, column: 17, scope: !631, inlinedAt: !786, atomGroup: 8, atomRank: 1)
!792 = !DILocation(line: 264, column: 42, scope: !632, inlinedAt: !786)
!793 = !DILocation(line: 264, column: 9, scope: !632, inlinedAt: !786)
!794 = !DILocation(line: 265, column: 5, scope: !632, inlinedAt: !786)
!795 = !DILocation(line: 341, column: 1, scope: !784, atomGroup: 1, atomRank: 1)
!796 = distinct !DISubprogram(name: "Voice_PlayCharaEx", scope: !22, file: !22, line: 344, type: !797, scopeLine: 344, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !799, keyInstructions: true)
!797 = !DISubroutineType(types: !798)
!798 = !{null, !24, !24, !24, !24, !24}
!799 = !{!800, !801, !802, !803, !804, !805}
!800 = !DILocalVariable(name: "voice", arg: 1, scope: !796, file: !22, line: 344, type: !24)
!801 = !DILocalVariable(name: "chara", arg: 2, scope: !796, file: !22, line: 344, type: !24)
!802 = !DILocalVariable(name: "line", arg: 3, scope: !796, file: !22, line: 344, type: !24)
!803 = !DILocalVariable(name: "vol", arg: 4, scope: !796, file: !22, line: 344, type: !24)
!804 = !DILocalVariable(name: "pan", arg: 5, scope: !796, file: !22, line: 344, type: !24)
!805 = !DILocalVariable(name: "id", scope: !796, file: !22, line: 350, type: !24)
!806 = !DILocation(line: 0, scope: !796)
!807 = !DILocation(line: 346, column: 15, scope: !808, atomGroup: 1, atomRank: 2)
!808 = distinct !DILexicalBlock(scope: !796, file: !22, line: 346, column: 9)
!809 = !DILocation(line: 346, column: 15, scope: !808, atomGroup: 1, atomRank: 1)
!810 = !DILocation(line: 352, column: 9, scope: !811)
!811 = distinct !DILexicalBlock(scope: !796, file: !22, line: 352, column: 9)
!812 = !DILocation(line: 352, column: 20, scope: !811)
!813 = !DILocation(line: 352, column: 26, scope: !811)
!814 = !DILocation(line: 352, column: 26, scope: !811, atomGroup: 3, atomRank: 2)
!815 = !DILocation(line: 0, scope: !811)
!816 = !DILocation(line: 357, column: 20, scope: !796)
!817 = !DILocation(line: 357, column: 5, scope: !796)
!818 = !DILocation(line: 358, column: 1, scope: !796)
!819 = !DILocation(line: 358, column: 1, scope: !796, atomGroup: 6, atomRank: 1)
!820 = distinct !DISubprogram(name: "Voice_PlayChara", scope: !22, file: !22, line: 361, type: !58, scopeLine: 361, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !821, keyInstructions: true)
!821 = !{!822, !823, !824}
!822 = !DILocalVariable(name: "voice", arg: 1, scope: !820, file: !22, line: 361, type: !24)
!823 = !DILocalVariable(name: "chara", arg: 2, scope: !820, file: !22, line: 361, type: !24)
!824 = !DILocalVariable(name: "line", arg: 3, scope: !820, file: !22, line: 361, type: !24)
!825 = !DILocation(line: 0, scope: !820)
!826 = !DILocation(line: 363, column: 15, scope: !827, atomGroup: 1, atomRank: 2)
!827 = distinct !DILexicalBlock(scope: !820, file: !22, line: 363, column: 9)
!828 = !DILocation(line: 363, column: 15, scope: !827, atomGroup: 1, atomRank: 1)
!829 = !DILocation(line: 0, scope: !796, inlinedAt: !830)
!830 = distinct !DILocation(line: 367, column: 5, scope: !820)
!831 = !DILocation(line: 352, column: 9, scope: !811, inlinedAt: !830)
!832 = !DILocation(line: 352, column: 20, scope: !811, inlinedAt: !830)
!833 = !DILocation(line: 352, column: 26, scope: !811, inlinedAt: !830)
!834 = !DILocation(line: 352, column: 26, scope: !811, inlinedAt: !830, atomGroup: 3, atomRank: 2)
!835 = !DILocation(line: 0, scope: !811, inlinedAt: !830)
!836 = !DILocation(line: 357, column: 20, scope: !796, inlinedAt: !830)
!837 = !DILocation(line: 357, column: 5, scope: !796, inlinedAt: !830)
!838 = !DILocation(line: 368, column: 1, scope: !820)
!839 = !DILocation(line: 368, column: 1, scope: !820, atomGroup: 3, atomRank: 1)
!840 = distinct !DISubprogram(name: "Voice_Play", scope: !22, file: !22, line: 371, type: !67, scopeLine: 371, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !841, keyInstructions: true)
!841 = !{!842, !843, !844, !845}
!842 = !DILocalVariable(name: "voice", arg: 1, scope: !840, file: !22, line: 371, type: !24)
!843 = !DILocalVariable(name: "id", arg: 2, scope: !840, file: !22, line: 371, type: !24)
!844 = !DILocalVariable(name: "vol", arg: 3, scope: !840, file: !22, line: 371, type: !24)
!845 = !DILocalVariable(name: "pan", arg: 4, scope: !840, file: !22, line: 371, type: !24)
!846 = !DILocation(line: 0, scope: !840)
!847 = !DILocation(line: 373, column: 15, scope: !848, atomGroup: 1, atomRank: 2)
!848 = distinct !DILexicalBlock(scope: !840, file: !22, line: 373, column: 9)
!849 = !DILocation(line: 373, column: 15, scope: !848, atomGroup: 1, atomRank: 1)
!850 = !DILocation(line: 377, column: 20, scope: !840)
!851 = !DILocation(line: 377, column: 5, scope: !840)
!852 = !DILocation(line: 378, column: 1, scope: !840)
!853 = !DILocation(line: 378, column: 1, scope: !840, atomGroup: 3, atomRank: 1)
!854 = distinct !DISubprogram(name: "Voice_PlayDefault", scope: !22, file: !22, line: 381, type: !131, scopeLine: 381, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !855, keyInstructions: true)
!855 = !{!856, !857}
!856 = !DILocalVariable(name: "voice", arg: 1, scope: !854, file: !22, line: 381, type: !24)
!857 = !DILocalVariable(name: "id", arg: 2, scope: !854, file: !22, line: 381, type: !24)
!858 = !DILocation(line: 0, scope: !854)
!859 = !DILocation(line: 383, column: 15, scope: !860, atomGroup: 1, atomRank: 2)
!860 = distinct !DILexicalBlock(scope: !854, file: !22, line: 383, column: 9)
!861 = !DILocation(line: 383, column: 15, scope: !860, atomGroup: 1, atomRank: 1)
!862 = !DILocation(line: 0, scope: !840, inlinedAt: !863)
!863 = distinct !DILocation(line: 387, column: 5, scope: !854)
!864 = !DILocation(line: 377, column: 20, scope: !840, inlinedAt: !863)
!865 = !DILocation(line: 377, column: 5, scope: !840, inlinedAt: !863)
!866 = !DILocation(line: 388, column: 1, scope: !854)
!867 = !DILocation(line: 388, column: 1, scope: !854, atomGroup: 3, atomRank: 1)
!868 = distinct !DISubprogram(name: "Voice_PlayPaused", scope: !22, file: !22, line: 391, type: !67, scopeLine: 391, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !869, keyInstructions: true)
!869 = !{!870, !871, !872, !873}
!870 = !DILocalVariable(name: "voice", arg: 1, scope: !868, file: !22, line: 391, type: !24)
!871 = !DILocalVariable(name: "id", arg: 2, scope: !868, file: !22, line: 391, type: !24)
!872 = !DILocalVariable(name: "vol", arg: 3, scope: !868, file: !22, line: 391, type: !24)
!873 = !DILocalVariable(name: "pan", arg: 4, scope: !868, file: !22, line: 391, type: !24)
!874 = !DILocation(line: 0, scope: !868)
!875 = !DILocation(line: 393, column: 15, scope: !876, atomGroup: 1, atomRank: 2)
!876 = distinct !DILexicalBlock(scope: !868, file: !22, line: 393, column: 9)
!877 = !DILocation(line: 393, column: 15, scope: !876, atomGroup: 1, atomRank: 1)
!878 = !DILocation(line: 397, column: 26, scope: !868)
!879 = !DILocation(line: 397, column: 5, scope: !868)
!880 = !DILocation(line: 398, column: 1, scope: !868)
!881 = !DILocation(line: 398, column: 1, scope: !868, atomGroup: 3, atomRank: 1)
!882 = distinct !DISubprogram(name: "Voice_PlayPausedDefault", scope: !22, file: !22, line: 401, type: !131, scopeLine: 401, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !883, keyInstructions: true)
!883 = !{!884, !885}
!884 = !DILocalVariable(name: "voice", arg: 1, scope: !882, file: !22, line: 401, type: !24)
!885 = !DILocalVariable(name: "id", arg: 2, scope: !882, file: !22, line: 401, type: !24)
!886 = !DILocation(line: 0, scope: !882)
!887 = !DILocation(line: 403, column: 15, scope: !888, atomGroup: 1, atomRank: 2)
!888 = distinct !DILexicalBlock(scope: !882, file: !22, line: 403, column: 9)
!889 = !DILocation(line: 403, column: 15, scope: !888, atomGroup: 1, atomRank: 1)
!890 = !DILocation(line: 0, scope: !868, inlinedAt: !891)
!891 = distinct !DILocation(line: 407, column: 5, scope: !882)
!892 = !DILocation(line: 397, column: 26, scope: !868, inlinedAt: !891)
!893 = !DILocation(line: 397, column: 5, scope: !868, inlinedAt: !891)
!894 = !DILocation(line: 408, column: 1, scope: !882)
!895 = !DILocation(line: 408, column: 1, scope: !882, atomGroup: 3, atomRank: 1)
!896 = distinct !DISubprogram(name: "Voice_Resume", scope: !22, file: !22, line: 411, type: !39, scopeLine: 411, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !897, keyInstructions: true)
!897 = !{!898}
!898 = !DILocalVariable(name: "voice", arg: 1, scope: !896, file: !22, line: 411, type: !24)
!899 = !DILocation(line: 0, scope: !896)
!900 = !DILocation(line: 413, column: 15, scope: !901, atomGroup: 1, atomRank: 2)
!901 = distinct !DILexicalBlock(scope: !896, file: !22, line: 413, column: 9)
!902 = !DILocation(line: 413, column: 15, scope: !901, atomGroup: 1, atomRank: 1)
!903 = !DILocation(line: 0, scope: !588, inlinedAt: !904)
!904 = distinct !DILocation(line: 417, column: 5, scope: !896)
!905 = !DILocation(line: 214, column: 16, scope: !588, inlinedAt: !904)
!906 = !DILocation(line: 214, column: 34, scope: !588, inlinedAt: !904)
!907 = !DILocation(line: 214, column: 5, scope: !588, inlinedAt: !904)
!908 = !DILocation(line: 418, column: 1, scope: !896)
!909 = !DILocation(line: 418, column: 1, scope: !896, atomGroup: 3, atomRank: 1)
!910 = distinct !DISubprogram(name: "Voice_Stop", scope: !22, file: !22, line: 421, type: !39, scopeLine: 421, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !911, keyInstructions: true)
!911 = !{!912}
!912 = !DILocalVariable(name: "voice", arg: 1, scope: !910, file: !22, line: 421, type: !24)
!913 = !DILocation(line: 0, scope: !910)
!914 = !DILocation(line: 423, column: 15, scope: !915, atomGroup: 1, atomRank: 2)
!915 = distinct !DILexicalBlock(scope: !910, file: !22, line: 423, column: 9)
!916 = !DILocation(line: 423, column: 15, scope: !915, atomGroup: 1, atomRank: 1)
!917 = !DILocation(line: 427, column: 20, scope: !910)
!918 = !DILocation(line: 0, scope: !155, inlinedAt: !919)
!919 = distinct !DILocation(line: 427, column: 5, scope: !910)
!920 = !DILocation(line: 182, column: 10, scope: !168, inlinedAt: !919, atomGroup: 1, atomRank: 2)
!921 = !DILocation(line: 182, column: 22, scope: !168, inlinedAt: !919, atomGroup: 1, atomRank: 1)
!922 = !DILocation(line: 185, column: 22, scope: !199, inlinedAt: !919, atomGroup: 4, atomRank: 1)
!923 = !DILocation(line: 185, column: 54, scope: !198, inlinedAt: !919)
!924 = !DILocation(line: 185, column: 40, scope: !198, inlinedAt: !919)
!925 = !DILocation(line: 185, column: 66, scope: !198, inlinedAt: !919, atomGroup: 6, atomRank: 1)
!926 = !DILocation(line: 185, column: 69, scope: !198, inlinedAt: !919)
!927 = !DILocation(line: 185, column: 93, scope: !198, inlinedAt: !919, atomGroup: 7, atomRank: 1)
!928 = !DILocation(line: 185, column: 97, scope: !198, inlinedAt: !919)
!929 = !DILocation(line: 187, column: 15, scope: !155, inlinedAt: !919)
!930 = !DILocation(line: 187, column: 33, scope: !155, inlinedAt: !919)
!931 = !DILocation(line: 187, column: 5, scope: !155, inlinedAt: !919)
!932 = !DILocation(line: 188, column: 1, scope: !155, inlinedAt: !919)
!933 = !DILocation(line: 428, column: 1, scope: !910, atomGroup: 3, atomRank: 1)
!934 = distinct !DISubprogram(name: "Voice_GetStat", scope: !22, file: !22, line: 431, type: !261, scopeLine: 431, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !935, keyInstructions: true)
!935 = !{!936}
!936 = !DILocalVariable(name: "voice", arg: 1, scope: !934, file: !22, line: 431, type: !24)
!937 = !DILocation(line: 0, scope: !934)
!938 = !DILocation(line: 433, column: 15, scope: !939, atomGroup: 1, atomRank: 2)
!939 = distinct !DILexicalBlock(scope: !934, file: !22, line: 433, column: 9)
!940 = !DILocation(line: 433, column: 15, scope: !939, atomGroup: 1, atomRank: 1)
!941 = !DILocation(line: 0, scope: !326, inlinedAt: !942)
!942 = distinct !DILocation(line: 437, column: 12, scope: !934)
!943 = !DILocation(line: 226, column: 25, scope: !326, inlinedAt: !942)
!944 = !DILocation(line: 226, column: 43, scope: !326, inlinedAt: !942)
!945 = !DILocation(line: 226, column: 12, scope: !326, inlinedAt: !942, atomGroup: 1, atomRank: 2)
!946 = !DILocation(line: 437, column: 5, scope: !934, atomGroup: 3, atomRank: 1)
!947 = !DILocation(line: 438, column: 1, scope: !934, atomGroup: 4, atomRank: 1)
!948 = distinct !DISubprogram(name: "Voice_IsStopped", scope: !22, file: !22, line: 441, type: !261, scopeLine: 441, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !949, keyInstructions: true)
!949 = !{!950}
!950 = !DILocalVariable(name: "voice", arg: 1, scope: !948, file: !22, line: 441, type: !24)
!951 = !DILocation(line: 0, scope: !948)
!952 = !DILocation(line: 443, column: 15, scope: !953, atomGroup: 1, atomRank: 2)
!953 = distinct !DILexicalBlock(scope: !948, file: !22, line: 443, column: 9)
!954 = !DILocation(line: 443, column: 15, scope: !953, atomGroup: 1, atomRank: 1)
!955 = !DILocation(line: 0, scope: !600, inlinedAt: !956)
!956 = distinct !DILocation(line: 447, column: 12, scope: !948)
!957 = !DILocation(line: 0, scope: !326, inlinedAt: !958)
!958 = distinct !DILocation(line: 233, column: 13, scope: !600, inlinedAt: !956)
!959 = !DILocation(line: 226, column: 25, scope: !326, inlinedAt: !958)
!960 = !DILocation(line: 226, column: 43, scope: !326, inlinedAt: !958)
!961 = !DILocation(line: 226, column: 12, scope: !326, inlinedAt: !958, atomGroup: 1, atomRank: 2)
!962 = !DILocation(line: 233, column: 5, scope: !600, inlinedAt: !956, atomGroup: 1, atomRank: 1)
!963 = !DILocation(line: 447, column: 5, scope: !948, atomGroup: 3, atomRank: 1)
!964 = !DILocation(line: 448, column: 1, scope: !948, atomGroup: 4, atomRank: 1)
!965 = distinct !DISubprogram(name: "Voice_FadeOutStep", scope: !22, file: !22, line: 451, type: !39, scopeLine: 451, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !966, keyInstructions: true)
!966 = !{!967}
!967 = !DILocalVariable(name: "voice", arg: 1, scope: !965, file: !22, line: 451, type: !24)
!968 = !DILocation(line: 0, scope: !965)
!969 = !DILocation(line: 453, column: 15, scope: !970, atomGroup: 1, atomRank: 2)
!970 = distinct !DILexicalBlock(scope: !965, file: !22, line: 453, column: 9)
!971 = !DILocation(line: 453, column: 15, scope: !970, atomGroup: 1, atomRank: 1)
!972 = !DILocation(line: 457, column: 27, scope: !965)
!973 = !DILocation(line: 0, scope: !615, inlinedAt: !974)
!974 = distinct !DILocation(line: 457, column: 5, scope: !965)
!975 = !DILocation(line: 254, column: 10, scope: !622, inlinedAt: !974, atomGroup: 1, atomRank: 2)
!976 = !DILocation(line: 254, column: 22, scope: !622, inlinedAt: !974, atomGroup: 1, atomRank: 1)
!977 = !DILocation(line: 257, column: 30, scope: !615, inlinedAt: !974)
!978 = !DILocation(line: 257, column: 48, scope: !615, inlinedAt: !974)
!979 = !DILocation(line: 257, column: 15, scope: !615, inlinedAt: !974, atomGroup: 5, atomRank: 2)
!980 = !DILocation(line: 259, column: 13, scope: !628, inlinedAt: !974, atomGroup: 6, atomRank: 2)
!981 = !DILocation(line: 259, column: 13, scope: !628, inlinedAt: !974, atomGroup: 6, atomRank: 1)
!982 = !DILocation(line: 261, column: 17, scope: !631, inlinedAt: !974, atomGroup: 8, atomRank: 1)
!983 = !DILocation(line: 264, column: 42, scope: !632, inlinedAt: !974)
!984 = !DILocation(line: 264, column: 9, scope: !632, inlinedAt: !974)
!985 = !DILocation(line: 265, column: 5, scope: !632, inlinedAt: !974)
!986 = !DILocation(line: 458, column: 1, scope: !965, atomGroup: 3, atomRank: 1)
!987 = distinct !DISubprogram(name: "StreamSe_Play", scope: !22, file: !22, line: 461, type: !67, scopeLine: 461, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !988, keyInstructions: true)
!988 = !{!989, !990, !991, !992}
!989 = !DILocalVariable(name: "se", arg: 1, scope: !987, file: !22, line: 461, type: !24)
!990 = !DILocalVariable(name: "id", arg: 2, scope: !987, file: !22, line: 461, type: !24)
!991 = !DILocalVariable(name: "vol", arg: 3, scope: !987, file: !22, line: 461, type: !24)
!992 = !DILocalVariable(name: "pan", arg: 4, scope: !987, file: !22, line: 461, type: !24)
!993 = !DILocation(line: 0, scope: !987)
!994 = !DILocation(line: 463, column: 12, scope: !995, atomGroup: 1, atomRank: 2)
!995 = distinct !DILexicalBlock(scope: !987, file: !22, line: 463, column: 9)
!996 = !DILocation(line: 463, column: 12, scope: !995, atomGroup: 1, atomRank: 1)
!997 = !DILocation(line: 467, column: 17, scope: !987)
!998 = !DILocation(line: 467, column: 5, scope: !987)
!999 = !DILocation(line: 468, column: 1, scope: !987)
!1000 = !DILocation(line: 468, column: 1, scope: !987, atomGroup: 3, atomRank: 1)
!1001 = distinct !DISubprogram(name: "StreamSe_PlayDefault", scope: !22, file: !22, line: 471, type: !131, scopeLine: 471, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1002, keyInstructions: true)
!1002 = !{!1003, !1004}
!1003 = !DILocalVariable(name: "se", arg: 1, scope: !1001, file: !22, line: 471, type: !24)
!1004 = !DILocalVariable(name: "id", arg: 2, scope: !1001, file: !22, line: 471, type: !24)
!1005 = !DILocation(line: 0, scope: !1001)
!1006 = !DILocation(line: 473, column: 12, scope: !1007, atomGroup: 1, atomRank: 2)
!1007 = distinct !DILexicalBlock(scope: !1001, file: !22, line: 473, column: 9)
!1008 = !DILocation(line: 473, column: 12, scope: !1007, atomGroup: 1, atomRank: 1)
!1009 = !DILocation(line: 0, scope: !987, inlinedAt: !1010)
!1010 = distinct !DILocation(line: 477, column: 5, scope: !1001)
!1011 = !DILocation(line: 467, column: 17, scope: !987, inlinedAt: !1010)
!1012 = !DILocation(line: 467, column: 5, scope: !987, inlinedAt: !1010)
!1013 = !DILocation(line: 478, column: 1, scope: !1001)
!1014 = !DILocation(line: 478, column: 1, scope: !1001, atomGroup: 3, atomRank: 1)
!1015 = distinct !DISubprogram(name: "StreamSe_PlayPaused", scope: !22, file: !22, line: 481, type: !67, scopeLine: 481, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1016, keyInstructions: true)
!1016 = !{!1017, !1018, !1019, !1020}
!1017 = !DILocalVariable(name: "se", arg: 1, scope: !1015, file: !22, line: 481, type: !24)
!1018 = !DILocalVariable(name: "id", arg: 2, scope: !1015, file: !22, line: 481, type: !24)
!1019 = !DILocalVariable(name: "vol", arg: 3, scope: !1015, file: !22, line: 481, type: !24)
!1020 = !DILocalVariable(name: "pan", arg: 4, scope: !1015, file: !22, line: 481, type: !24)
!1021 = !DILocation(line: 0, scope: !1015)
!1022 = !DILocation(line: 483, column: 12, scope: !1023, atomGroup: 1, atomRank: 2)
!1023 = distinct !DILexicalBlock(scope: !1015, file: !22, line: 483, column: 9)
!1024 = !DILocation(line: 483, column: 12, scope: !1023, atomGroup: 1, atomRank: 1)
!1025 = !DILocation(line: 487, column: 23, scope: !1015)
!1026 = !DILocation(line: 487, column: 5, scope: !1015)
!1027 = !DILocation(line: 488, column: 1, scope: !1015)
!1028 = !DILocation(line: 488, column: 1, scope: !1015, atomGroup: 3, atomRank: 1)
!1029 = distinct !DISubprogram(name: "StreamSe_PlayPausedDefault", scope: !22, file: !22, line: 491, type: !131, scopeLine: 491, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1030, keyInstructions: true)
!1030 = !{!1031, !1032}
!1031 = !DILocalVariable(name: "se", arg: 1, scope: !1029, file: !22, line: 491, type: !24)
!1032 = !DILocalVariable(name: "id", arg: 2, scope: !1029, file: !22, line: 491, type: !24)
!1033 = !DILocation(line: 0, scope: !1029)
!1034 = !DILocation(line: 493, column: 12, scope: !1035, atomGroup: 1, atomRank: 2)
!1035 = distinct !DILexicalBlock(scope: !1029, file: !22, line: 493, column: 9)
!1036 = !DILocation(line: 493, column: 12, scope: !1035, atomGroup: 1, atomRank: 1)
!1037 = !DILocation(line: 0, scope: !1015, inlinedAt: !1038)
!1038 = distinct !DILocation(line: 497, column: 5, scope: !1029)
!1039 = !DILocation(line: 487, column: 23, scope: !1015, inlinedAt: !1038)
!1040 = !DILocation(line: 487, column: 5, scope: !1015, inlinedAt: !1038)
!1041 = !DILocation(line: 498, column: 1, scope: !1029)
!1042 = !DILocation(line: 498, column: 1, scope: !1029, atomGroup: 3, atomRank: 1)
!1043 = distinct !DISubprogram(name: "StreamSe_Resume", scope: !22, file: !22, line: 501, type: !39, scopeLine: 501, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1044, keyInstructions: true)
!1044 = !{!1045}
!1045 = !DILocalVariable(name: "se", arg: 1, scope: !1043, file: !22, line: 501, type: !24)
!1046 = !DILocation(line: 0, scope: !1043)
!1047 = !DILocation(line: 503, column: 12, scope: !1048, atomGroup: 1, atomRank: 2)
!1048 = distinct !DILexicalBlock(scope: !1043, file: !22, line: 503, column: 9)
!1049 = !DILocation(line: 503, column: 12, scope: !1048, atomGroup: 1, atomRank: 1)
!1050 = !DILocation(line: 0, scope: !588, inlinedAt: !1051)
!1051 = distinct !DILocation(line: 507, column: 5, scope: !1043)
!1052 = !DILocation(line: 214, column: 16, scope: !588, inlinedAt: !1051)
!1053 = !DILocation(line: 214, column: 34, scope: !588, inlinedAt: !1051)
!1054 = !DILocation(line: 214, column: 5, scope: !588, inlinedAt: !1051)
!1055 = !DILocation(line: 508, column: 1, scope: !1043)
!1056 = !DILocation(line: 508, column: 1, scope: !1043, atomGroup: 3, atomRank: 1)
!1057 = distinct !DISubprogram(name: "StreamSe_Stop", scope: !22, file: !22, line: 511, type: !39, scopeLine: 511, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1058, keyInstructions: true)
!1058 = !{!1059}
!1059 = !DILocalVariable(name: "se", arg: 1, scope: !1057, file: !22, line: 511, type: !24)
!1060 = !DILocation(line: 0, scope: !1057)
!1061 = !DILocation(line: 513, column: 12, scope: !1062, atomGroup: 1, atomRank: 2)
!1062 = distinct !DILexicalBlock(scope: !1057, file: !22, line: 513, column: 9)
!1063 = !DILocation(line: 513, column: 12, scope: !1062, atomGroup: 1, atomRank: 1)
!1064 = !DILocation(line: 517, column: 17, scope: !1057)
!1065 = !DILocation(line: 0, scope: !155, inlinedAt: !1066)
!1066 = distinct !DILocation(line: 517, column: 5, scope: !1057)
!1067 = !DILocation(line: 182, column: 10, scope: !168, inlinedAt: !1066, atomGroup: 1, atomRank: 2)
!1068 = !DILocation(line: 182, column: 22, scope: !168, inlinedAt: !1066, atomGroup: 1, atomRank: 1)
!1069 = !DILocation(line: 185, column: 22, scope: !199, inlinedAt: !1066, atomGroup: 4, atomRank: 1)
!1070 = !DILocation(line: 185, column: 40, scope: !198, inlinedAt: !1066)
!1071 = !DILocation(line: 185, column: 66, scope: !198, inlinedAt: !1066, atomGroup: 6, atomRank: 1)
!1072 = !DILocation(line: 185, column: 69, scope: !198, inlinedAt: !1066)
!1073 = !DILocation(line: 185, column: 93, scope: !198, inlinedAt: !1066, atomGroup: 7, atomRank: 1)
!1074 = !DILocation(line: 185, column: 97, scope: !198, inlinedAt: !1066)
!1075 = !DILocation(line: 187, column: 15, scope: !155, inlinedAt: !1066)
!1076 = !DILocation(line: 187, column: 33, scope: !155, inlinedAt: !1066)
!1077 = !DILocation(line: 187, column: 5, scope: !155, inlinedAt: !1066)
!1078 = !DILocation(line: 188, column: 1, scope: !155, inlinedAt: !1066)
!1079 = !DILocation(line: 518, column: 1, scope: !1057, atomGroup: 3, atomRank: 1)
!1080 = distinct !DISubprogram(name: "StreamSe_GetStat", scope: !22, file: !22, line: 521, type: !261, scopeLine: 521, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1081, keyInstructions: true)
!1081 = !{!1082}
!1082 = !DILocalVariable(name: "se", arg: 1, scope: !1080, file: !22, line: 521, type: !24)
!1083 = !DILocation(line: 0, scope: !1080)
!1084 = !DILocation(line: 523, column: 12, scope: !1085, atomGroup: 1, atomRank: 2)
!1085 = distinct !DILexicalBlock(scope: !1080, file: !22, line: 523, column: 9)
!1086 = !DILocation(line: 523, column: 12, scope: !1085, atomGroup: 1, atomRank: 1)
!1087 = !DILocation(line: 0, scope: !326, inlinedAt: !1088)
!1088 = distinct !DILocation(line: 527, column: 12, scope: !1080)
!1089 = !DILocation(line: 226, column: 25, scope: !326, inlinedAt: !1088)
!1090 = !DILocation(line: 226, column: 43, scope: !326, inlinedAt: !1088)
!1091 = !DILocation(line: 226, column: 12, scope: !326, inlinedAt: !1088, atomGroup: 1, atomRank: 2)
!1092 = !DILocation(line: 527, column: 5, scope: !1080, atomGroup: 3, atomRank: 1)
!1093 = !DILocation(line: 528, column: 1, scope: !1080, atomGroup: 4, atomRank: 1)
!1094 = distinct !DISubprogram(name: "StreamSe_IsStopped", scope: !22, file: !22, line: 531, type: !261, scopeLine: 531, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1095, keyInstructions: true)
!1095 = !{!1096}
!1096 = !DILocalVariable(name: "se", arg: 1, scope: !1094, file: !22, line: 531, type: !24)
!1097 = !DILocation(line: 0, scope: !1094)
!1098 = !DILocation(line: 533, column: 12, scope: !1099, atomGroup: 1, atomRank: 2)
!1099 = distinct !DILexicalBlock(scope: !1094, file: !22, line: 533, column: 9)
!1100 = !DILocation(line: 533, column: 12, scope: !1099, atomGroup: 1, atomRank: 1)
!1101 = !DILocation(line: 0, scope: !600, inlinedAt: !1102)
!1102 = distinct !DILocation(line: 537, column: 12, scope: !1094)
!1103 = !DILocation(line: 0, scope: !326, inlinedAt: !1104)
!1104 = distinct !DILocation(line: 233, column: 13, scope: !600, inlinedAt: !1102)
!1105 = !DILocation(line: 226, column: 25, scope: !326, inlinedAt: !1104)
!1106 = !DILocation(line: 226, column: 43, scope: !326, inlinedAt: !1104)
!1107 = !DILocation(line: 226, column: 12, scope: !326, inlinedAt: !1104, atomGroup: 1, atomRank: 2)
!1108 = !DILocation(line: 233, column: 5, scope: !600, inlinedAt: !1102, atomGroup: 1, atomRank: 1)
!1109 = !DILocation(line: 537, column: 5, scope: !1094, atomGroup: 3, atomRank: 1)
!1110 = !DILocation(line: 538, column: 1, scope: !1094, atomGroup: 4, atomRank: 1)
!1111 = distinct !DISubprogram(name: "StreamSe_FadeOutStep", scope: !22, file: !22, line: 541, type: !39, scopeLine: 541, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1112, keyInstructions: true)
!1112 = !{!1113}
!1113 = !DILocalVariable(name: "se", arg: 1, scope: !1111, file: !22, line: 541, type: !24)
!1114 = !DILocation(line: 0, scope: !1111)
!1115 = !DILocation(line: 543, column: 12, scope: !1116, atomGroup: 1, atomRank: 2)
!1116 = distinct !DILexicalBlock(scope: !1111, file: !22, line: 543, column: 9)
!1117 = !DILocation(line: 543, column: 12, scope: !1116, atomGroup: 1, atomRank: 1)
!1118 = !DILocation(line: 547, column: 24, scope: !1111)
!1119 = !DILocation(line: 0, scope: !615, inlinedAt: !1120)
!1120 = distinct !DILocation(line: 547, column: 5, scope: !1111)
!1121 = !DILocation(line: 254, column: 10, scope: !622, inlinedAt: !1120, atomGroup: 1, atomRank: 2)
!1122 = !DILocation(line: 254, column: 22, scope: !622, inlinedAt: !1120, atomGroup: 1, atomRank: 1)
!1123 = !DILocation(line: 257, column: 30, scope: !615, inlinedAt: !1120)
!1124 = !DILocation(line: 257, column: 48, scope: !615, inlinedAt: !1120)
!1125 = !DILocation(line: 257, column: 15, scope: !615, inlinedAt: !1120, atomGroup: 5, atomRank: 2)
!1126 = !DILocation(line: 259, column: 13, scope: !628, inlinedAt: !1120, atomGroup: 6, atomRank: 2)
!1127 = !DILocation(line: 259, column: 13, scope: !628, inlinedAt: !1120, atomGroup: 6, atomRank: 1)
!1128 = !DILocation(line: 261, column: 17, scope: !631, inlinedAt: !1120, atomGroup: 8, atomRank: 1)
!1129 = !DILocation(line: 264, column: 42, scope: !632, inlinedAt: !1120)
!1130 = !DILocation(line: 264, column: 9, scope: !632, inlinedAt: !1120)
!1131 = !DILocation(line: 265, column: 5, scope: !632, inlinedAt: !1120)
!1132 = !DILocation(line: 548, column: 1, scope: !1111, atomGroup: 3, atomRank: 1)
