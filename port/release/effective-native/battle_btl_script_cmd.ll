; ModuleID = '/src/src/battle/btl_script_cmd.c'
source_filename = "/src/src/battle/btl_script_cmd.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BtlScriptWork = type { i32, i32, i32, [320 x i8], [52 x %struct.BtlScriptEvent], %struct.BtlScriptStart, i16, i16, float, %struct.BtlScriptCam, i32, %struct.BtlScriptTalk, [4 x i32], [8 x i8] }
%struct.BtlScriptEvent = type { i8 }
%struct.BtlScriptStart = type { i32, i32 }
%struct.BtlScriptCam = type { i32, i32, i32, i32, [9 x %struct.BtlScriptCamKey] }
%struct.BtlScriptCamKey = type { i32, float, [2 x i32], %struct.Vec4, %struct.Vec4 }
%struct.Vec4 = type { float, float, float, float }
%struct.BtlScriptTalk = type { [2 x %struct.BtlScriptWindow], [300 x %struct.BtlScriptSpeaker], [50 x %struct.BtlScriptRequest], i32 }
%struct.BtlScriptWindow = type { [72 x i8], i32, i32 }
%struct.BtlScriptSpeaker = type { i16, i16 }
%struct.BtlScriptRequest = type { i32, i32, %union.anon }
%union.anon = type { %struct.BtlScriptLine }
%struct.BtlScriptLine = type { i8, i8, i16, i32 }
%struct.Pad = type { [256 x i8], i32, i32, i32, [4 x i8], i32, [18 x i8], i32, i16, [2 x i8], [2 x float], [2 x float], i32, i32, i32, i32, i32, i32, i32, i32, float, i32, [24 x i8], i32, i32, i32, i32, i32, i32, i32, i32, i32, [2 x float], [2 x float], [12 x i8] }
%struct.BtlScriptCmdItems = type { [8 x i32] }

@gBtlScript = external global %struct.BtlScriptWork, align 4
@gProgress = external local_unnamed_addr global i32, align 4
@gSaveData = external local_unnamed_addr global i32, align 4
@gPad = external local_unnamed_addr global [2 x %struct.Pad], align 16

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlScriptCmd_SetCamera(i32 noundef %0, ptr noundef readnone captures(none) %1) local_unnamed_addr #0 !dbg !108 {
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !120
    #dbg_assign(i1 poison, !116, !DIExpression(), !120, ptr %3, !DIExpression(), !121)
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !122
    #dbg_assign(i1 poison, !117, !DIExpression(), !122, ptr %4, !DIExpression(), !121)
    #dbg_value(i32 %0, !114, !DIExpression(), !121)
    #dbg_value(ptr %1, !115, !DIExpression(), !121)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #5, !dbg !123
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #5, !dbg !124
    #dbg_value(ptr addrspace(271) poison, !118, !DIExpression(), !121)
    #dbg_value(i32 0, !119, !DIExpression(), !121)
  switch i32 %0, label %22 [
    i32 0, label %5
    i32 4, label %5
  ], !dbg !125

5:                                                ; preds = %2, %2
  store i32 0, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @gBtlScript, i64 400) to ptr addrspace(271)), align 4, !dbg !126
  store i32 0, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @gBtlScript, i64 400) to ptr addrspace(271)), i32 4), align 4, !dbg !128
  store i32 0, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @gBtlScript, i64 400) to ptr addrspace(271)), i32 8), align 4, !dbg !129
  %6 = tail call float @Gsc_GetFloat() #6, !dbg !130
  store float %6, ptr %3, align 4, !dbg !131, !DIAssignID !132
    #dbg_assign(float %6, !116, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !132, ptr %3, !DIExpression(), !121)
  %7 = tail call float @Gsc_GetFloat() #6, !dbg !133
  %8 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !134
  store float %7, ptr %8, align 4, !dbg !135, !DIAssignID !136
    #dbg_assign(float %7, !116, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !136, ptr %8, !DIExpression(), !121)
  %9 = tail call float @Gsc_GetFloat() #6, !dbg !137
  %10 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !138
  store float %9, ptr %10, align 4, !dbg !139, !DIAssignID !140
    #dbg_assign(float %9, !116, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !140, ptr %10, !DIExpression(), !121)
  %11 = tail call float @Gsc_GetFloat() #6, !dbg !141
  %12 = fmul float %11, 0x400921FB40000000, !dbg !142
  %13 = fdiv float %12, 1.800000e+02, !dbg !143
  store float %13, ptr %4, align 4, !dbg !144, !DIAssignID !145
    #dbg_assign(float %13, !117, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !145, ptr %4, !DIExpression(), !121)
  %14 = tail call float @Gsc_GetFloat() #6, !dbg !146
  %15 = fmul float %14, 0x400921FB40000000, !dbg !147
  %16 = fdiv float %15, 1.800000e+02, !dbg !148
  %17 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !149
  store float %16, ptr %17, align 4, !dbg !150, !DIAssignID !151
    #dbg_assign(float %16, !117, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !151, ptr %17, !DIExpression(), !121)
  %18 = tail call float @Gsc_GetFloat() #6, !dbg !152
  %19 = fmul float %18, 0x400921FB40000000, !dbg !153
  %20 = fdiv float %19, 1.800000e+02, !dbg !154
  %21 = getelementptr inbounds nuw i8, ptr %4, i64 8, !dbg !155
  store float %20, ptr %21, align 4, !dbg !156, !DIAssignID !157
    #dbg_assign(float %20, !117, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !157, ptr %21, !DIExpression(), !121)
  call void @BtlFacade_SetFixedCamera(ptr noundef nonnull %3, ptr noundef nonnull %4) #6, !dbg !158
    #dbg_value(i32 1, !119, !DIExpression(), !121)
  br label %22, !dbg !159

22:                                               ; preds = %2, %5
  %23 = phi i32 [ 0, %2 ], [ 1, %5 ], !dbg !121
    #dbg_value(i32 %23, !119, !DIExpression(), !121)
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #5, !dbg !160
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #5, !dbg !160
  ret i32 %23, !dbg !161
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !162 dso_local float @Gsc_GetFloat() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !166 dso_local void @BtlFacade_SetFixedCamera(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef i32 @BtlScriptCmd_ClearCamera(i32 noundef %0, ptr noundef readnone captures(none) %1) local_unnamed_addr #0 !dbg !170 {
    #dbg_value(i32 %0, !172, !DIExpression(), !174)
    #dbg_value(ptr %1, !173, !DIExpression(), !174)
  %3 = and i32 %0, -5, !dbg !175
  %4 = icmp eq i32 %3, 0, !dbg !175
  br i1 %4, label %5, label %6, !dbg !175

5:                                                ; preds = %2
  tail call void @BtlFacade_ClearFixedCamera() #6, !dbg !177
  br label %6, !dbg !179

6:                                                ; preds = %2, %5
  ret i32 1, !dbg !180
}

; Function Attrs: noimplicitfloat
declare !dbg !181 dso_local void @BtlFacade_ClearFixedCamera() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlScriptCmd_ShakeCamera(i32 noundef %0, ptr noundef readnone captures(none) %1) local_unnamed_addr #0 !dbg !184 {
    #dbg_value(i32 %0, !186, !DIExpression(), !190)
    #dbg_value(ptr %1, !187, !DIExpression(), !190)
    #dbg_value(i32 0, !188, !DIExpression(), !190)
  switch i32 %0, label %10 [
    i32 0, label %3
    i32 4, label %9
  ], !dbg !191

3:                                                ; preds = %2
  %4 = tail call float @Gsc_GetFloat() #6, !dbg !192
    #dbg_value(float %4, !189, !DIExpression(), !190)
  %5 = tail call i32 @BtlFacade_ShakeCamera(float noundef %4) #6, !dbg !194
  %6 = tail call i32 @Gsc_FindOption(i8 noundef 108) #6, !dbg !195
  %7 = icmp eq i32 %6, 0, !dbg !197
  br i1 %7, label %10, label %8, !dbg !198

8:                                                ; preds = %3
  store float %4, ptr getelementptr inbounds nuw (i8, ptr @gBtlScript, i64 396), align 4, !dbg !199
  br label %10, !dbg !201

9:                                                ; preds = %2
    #dbg_value(i32 1, !188, !DIExpression(), !190)
  br label %10, !dbg !202

10:                                               ; preds = %3, %8, %2, %9
  %11 = phi i32 [ 0, %2 ], [ 1, %9 ], [ 1, %8 ], [ 1, %3 ], !dbg !190
    #dbg_value(i32 %11, !188, !DIExpression(), !190)
  ret i32 %11, !dbg !203
}

; Function Attrs: noimplicitfloat
declare !dbg !204 dso_local i32 @BtlFacade_ShakeCamera(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !207 dso_local i32 @Gsc_FindOption(i8 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef i32 @BtlScriptCmd_StopShake(i32 noundef %0, ptr noundef readnone captures(none) %1) local_unnamed_addr #0 !dbg !212 {
    #dbg_value(i32 %0, !214, !DIExpression(), !308)
    #dbg_value(ptr %1, !215, !DIExpression(), !308)
  %3 = and i32 %0, -5, !dbg !309
  %4 = icmp eq i32 %3, 0, !dbg !309
  br i1 %4, label %5, label %7, !dbg !309

5:                                                ; preds = %2
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), !216, !DIExpression(), !310)
  store float 0.000000e+00, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 396), align 4, !dbg !311
  %6 = tail call i32 @BtlFacade_ShakeCamera(float noundef 0.000000e+00) #6, !dbg !312
  br label %7, !dbg !313

7:                                                ; preds = %2, %5
  ret i32 1, !dbg !314
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlScriptCmd_MoveCamera(i32 noundef %0, ptr noundef readnone captures(none) %1) local_unnamed_addr #0 !dbg !315 {
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !329
    #dbg_assign(i1 poison, !319, !DIExpression(), !329, ptr %3, !DIExpression(), !330)
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !331
    #dbg_assign(i1 poison, !320, !DIExpression(), !331, ptr %4, !DIExpression(), !330)
  %5 = alloca %struct.Vec4, align 4, !DIAssignID !332
    #dbg_assign(i1 poison, !321, !DIExpression(), !332, ptr %5, !DIExpression(), !330)
  %6 = alloca %struct.Vec4, align 4, !DIAssignID !333
    #dbg_assign(i1 poison, !322, !DIExpression(), !333, ptr %6, !DIExpression(), !330)
    #dbg_value(i32 %0, !317, !DIExpression(), !330)
    #dbg_value(ptr %1, !318, !DIExpression(), !330)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #5, !dbg !334
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #5, !dbg !335
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #5, !dbg !336
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #5, !dbg !337
    #dbg_value(ptr addrspace(271) poison, !323, !DIExpression(), !330)
    #dbg_value(i32 0, !324, !DIExpression(), !330)
  switch i32 %0, label %64 [
    i32 0, label %7
    i32 2, label %50
    i32 4, label %53
  ], !dbg !338

7:                                                ; preds = %2
  store i32 0, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @gBtlScript, i64 400) to ptr addrspace(271)), align 4, !dbg !339
  store i32 0, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @gBtlScript, i64 400) to ptr addrspace(271)), i32 4), align 4, !dbg !341
  store i32 0, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @gBtlScript, i64 400) to ptr addrspace(271)), i32 8), align 4, !dbg !342
    #dbg_value(i32 8, !325, !DIExpression(), !330)
  store i32 0, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @gBtlScript, i64 400) to ptr addrspace(271)), i32 400), align 4, !dbg !343
    #dbg_value(i32 7, !325, !DIExpression(), !330)
  store i32 0, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @gBtlScript, i64 400) to ptr addrspace(271)), i32 352), align 4, !dbg !346
    #dbg_value(i32 6, !325, !DIExpression(), !330)
  store i32 0, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @gBtlScript, i64 400) to ptr addrspace(271)), i32 304), align 4, !dbg !347
    #dbg_value(i32 5, !325, !DIExpression(), !330)
  store i32 0, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @gBtlScript, i64 400) to ptr addrspace(271)), i32 256), align 4, !dbg !348
    #dbg_value(i32 4, !325, !DIExpression(), !330)
  store i32 0, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @gBtlScript, i64 400) to ptr addrspace(271)), i32 208), align 4, !dbg !349
    #dbg_value(i32 3, !325, !DIExpression(), !330)
  store i32 0, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @gBtlScript, i64 400) to ptr addrspace(271)), i32 160), align 4, !dbg !350
    #dbg_value(i32 2, !325, !DIExpression(), !330)
  store i32 0, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @gBtlScript, i64 400) to ptr addrspace(271)), i32 112), align 4, !dbg !351
    #dbg_value(i32 1, !325, !DIExpression(), !330)
  store i32 0, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @gBtlScript, i64 400) to ptr addrspace(271)), i32 64), align 4, !dbg !352
    #dbg_value(i32 0, !325, !DIExpression(), !330)
  store i32 0, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @gBtlScript, i64 400) to ptr addrspace(271)), i32 16), align 4, !dbg !353
    #dbg_value(i32 -1, !325, !DIExpression(), !330)
  %8 = tail call i32 @Gsc_FindOption(i8 noundef 108) #6, !dbg !354
  %9 = icmp eq i32 %8, 0, !dbg !356
  br i1 %9, label %47, label %10, !dbg !357

10:                                               ; preds = %7
  call void @BtlFacade_GetFixedCamera(ptr noundef nonnull %5, ptr noundef nonnull %6) #6, !dbg !358
  call void @Vec4_Copy(ptr noundef addrspacecast (ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @gBtlScript, i64 400) to ptr addrspace(271)), i32 32) to ptr), ptr noundef nonnull %5) #6, !dbg !360
  call void @Vec4_Copy(ptr noundef addrspacecast (ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @gBtlScript, i64 400) to ptr addrspace(271)), i32 48) to ptr), ptr noundef nonnull %6) #6, !dbg !361
  store float 0.000000e+00, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @gBtlScript, i64 400) to ptr addrspace(271)), i32 20), align 4, !dbg !362
  store i32 1, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @gBtlScript, i64 400) to ptr addrspace(271)), i32 16), align 4, !dbg !363
    #dbg_value(i32 0, !325, !DIExpression(), !330)
    #dbg_value(ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @gBtlScript, i64 400) to ptr addrspace(271)), !326, !DIExpression(), !330)
  %11 = call i32 @Gsc_FindOptionN(i8 noundef 108, i32 noundef 0) #6, !dbg !364
  %12 = icmp eq i32 %11, 0, !dbg !366
  br i1 %12, label %46, label %13, !dbg !367

13:                                               ; preds = %10
  %14 = getelementptr inbounds nuw i8, ptr %3, i64 4
  %15 = getelementptr inbounds nuw i8, ptr %3, i64 8
  %16 = getelementptr inbounds nuw i8, ptr %4, i64 4
  %17 = getelementptr inbounds nuw i8, ptr %4, i64 8
  br label %18, !dbg !367

18:                                               ; preds = %13, %18
  %19 = phi ptr addrspace(271) [ addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @gBtlScript, i64 400) to ptr addrspace(271)), %13 ], [ %41, %18 ]
  %20 = phi i32 [ 0, %13 ], [ %21, %18 ]
    #dbg_value(ptr addrspace(271) %19, !326, !DIExpression(), !330)
    #dbg_value(i32 %20, !325, !DIExpression(), !330)
  %21 = add nuw nsw i32 %20, 1, !dbg !368
    #dbg_value(i32 %21, !325, !DIExpression(), !330)
  %22 = call float @Gsc_GetFloat() #6, !dbg !370
    #dbg_value(float %22, !328, !DIExpression(), !330)
  %23 = call float @Gsc_GetFloat() #6, !dbg !371
  store float %23, ptr %3, align 4, !dbg !372, !DIAssignID !373
    #dbg_assign(float %23, !319, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !373, ptr %3, !DIExpression(), !330)
  %24 = call float @Gsc_GetFloat() #6, !dbg !374
  store float %24, ptr %14, align 4, !dbg !375, !DIAssignID !376
    #dbg_assign(float %24, !319, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !376, ptr %14, !DIExpression(), !330)
  %25 = call float @Gsc_GetFloat() #6, !dbg !377
  store float %25, ptr %15, align 4, !dbg !378, !DIAssignID !379
    #dbg_assign(float %25, !319, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !379, ptr %15, !DIExpression(), !330)
  %26 = call float @Gsc_GetFloat() #6, !dbg !380
  %27 = fmul float %26, 0x400921FB40000000, !dbg !381
  %28 = fdiv float %27, 1.800000e+02, !dbg !382
  store float %28, ptr %4, align 4, !dbg !383, !DIAssignID !384
    #dbg_assign(float %28, !320, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !384, ptr %4, !DIExpression(), !330)
  %29 = call float @Gsc_GetFloat() #6, !dbg !385
  %30 = fmul float %29, 0x400921FB40000000, !dbg !386
  %31 = fdiv float %30, 1.800000e+02, !dbg !387
  store float %31, ptr %16, align 4, !dbg !388, !DIAssignID !389
    #dbg_assign(float %31, !320, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !389, ptr %16, !DIExpression(), !330)
  %32 = call float @Gsc_GetFloat() #6, !dbg !390
  %33 = fmul float %32, 0x400921FB40000000, !dbg !391
  %34 = fdiv float %33, 1.800000e+02, !dbg !392
  store float %34, ptr %17, align 4, !dbg !393, !DIAssignID !394
    #dbg_assign(float %34, !320, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !394, ptr %17, !DIExpression(), !330)
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 64, !dbg !395
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 80, !dbg !396
  %37 = addrspacecast ptr addrspace(271) %36 to ptr, !dbg !397
  call void @Vec4_Copy(ptr noundef %37, ptr noundef nonnull %3) #6, !dbg !398
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 96, !dbg !399
  %39 = addrspacecast ptr addrspace(271) %38 to ptr, !dbg !400
  call void @Vec4_Copy(ptr noundef %39, ptr noundef nonnull %4) #6, !dbg !401
  store i32 1, ptr addrspace(271) %35, align 4, !dbg !402
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 68, !dbg !403
  store float %22, ptr addrspace(271) %40, align 4, !dbg !404
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 48, !dbg !405
    #dbg_value(ptr addrspace(271) %41, !326, !DIExpression(), !330)
  %42 = call i32 @Gsc_FindOptionN(i8 noundef 108, i32 noundef %21) #6, !dbg !364
  %43 = icmp ne i32 %42, 0, !dbg !406
  %44 = icmp samesign ult i32 %20, 7, !dbg !407
  %45 = select i1 %43, i1 %44, i1 false, !dbg !407
  br i1 %45, label %18, label %46, !dbg !408, !llvm.loop !409

46:                                               ; preds = %18, %10
  store i32 1, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @gBtlScript, i64 400) to ptr addrspace(271)), align 4, !dbg !412
  br label %47, !dbg !413

47:                                               ; preds = %46, %7
  %48 = call i32 @Gsc_FindOption(i8 noundef 119) #6, !dbg !414
  %49 = icmp eq i32 %48, 0, !dbg !416
  br label %64, !dbg !417

50:                                               ; preds = %2
  %51 = load i32, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @gBtlScript, i64 400) to ptr addrspace(271)), align 4, !dbg !418
  %52 = icmp eq i32 %51, 0, !dbg !420
  br label %64, !dbg !421

53:                                               ; preds = %2
  store i32 0, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @gBtlScript, i64 400) to ptr addrspace(271)), align 4, !dbg !422
    #dbg_value(ptr addrspace(271) poison, !327, !DIExpression(), !330)
  br label %54, !dbg !423

54:                                               ; preds = %54, %53
  %55 = phi ptr addrspace(271) [ addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @gBtlScript, i64 400) to ptr addrspace(271)), %53 ], [ %59, %54 ], !dbg !424
    #dbg_value(ptr addrspace(271) %55, !327, !DIExpression(), !330)
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %55, i32 64, !dbg !425
  %57 = load i32, ptr addrspace(271) %56, align 4, !dbg !429
  %58 = icmp eq i32 %57, 0, !dbg !430
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %55, i32 48, !dbg !431
    #dbg_value(ptr addrspace(271) %59, !327, !DIExpression(), !330)
  br i1 %58, label %60, label %54, !dbg !432, !llvm.loop !433

60:                                               ; preds = %54
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %55, i32 32, !dbg !436
  %62 = addrspacecast ptr addrspace(271) %61 to ptr, !dbg !438
  %63 = addrspacecast ptr addrspace(271) %59 to ptr, !dbg !439
  tail call void @BtlFacade_GetFixedCamera(ptr noundef %62, ptr noundef %63) #6, !dbg !440
  br label %64, !dbg !441

64:                                               ; preds = %50, %47, %2, %60
  %65 = phi i1 [ false, %2 ], [ false, %60 ], [ %52, %50 ], [ %49, %47 ]
  %66 = zext i1 %65 to i32, !dbg !330
    #dbg_value(i32 %66, !324, !DIExpression(), !330)
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #5, !dbg !442
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #5, !dbg !442
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #5, !dbg !442
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #5, !dbg !442
  ret i32 %66, !dbg !443
}

; Function Attrs: noimplicitfloat
declare !dbg !444 dso_local void @BtlFacade_GetFixedCamera(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !445 dso_local void @Vec4_Copy(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !449 dso_local i32 @Gsc_FindOptionN(i8 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef i32 @BtlScriptCmd_PlaceChar(i32 noundef %0, ptr noundef readnone captures(none) %1) local_unnamed_addr #0 !dbg !452 {
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !461
    #dbg_assign(i1 poison, !456, !DIExpression(), !461, ptr %3, !DIExpression(), !462)
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !463
    #dbg_assign(i1 poison, !459, !DIExpression(), !463, ptr %4, !DIExpression(), !462)
    #dbg_value(i32 %0, !454, !DIExpression(), !464)
    #dbg_value(ptr %1, !455, !DIExpression(), !464)
  %5 = and i32 %0, -5, !dbg !465
  %6 = icmp eq i32 %5, 0, !dbg !465
  br i1 %6, label %7, label %29, !dbg !465

7:                                                ; preds = %2
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #5, !dbg !466
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #5, !dbg !467
  %8 = tail call i32 @Gsc_GetInt() #6, !dbg !468
  %9 = lshr i32 %8, 15, !dbg !469
  %10 = and i32 %9, 1, !dbg !470
    #dbg_value(i32 %10, !460, !DIExpression(), !462)
  %11 = tail call float @Gsc_GetFloat() #6, !dbg !471
  store float %11, ptr %3, align 4, !dbg !472, !DIAssignID !473
    #dbg_assign(float %11, !456, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !473, ptr %3, !DIExpression(), !462)
  %12 = tail call float @Gsc_GetFloat() #6, !dbg !474
  %13 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !475
  store float %12, ptr %13, align 4, !dbg !476, !DIAssignID !477
    #dbg_assign(float %12, !456, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !477, ptr %13, !DIExpression(), !462)
  %14 = tail call float @Gsc_GetFloat() #6, !dbg !478
  %15 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !479
  store float %14, ptr %15, align 4, !dbg !480, !DIAssignID !481
    #dbg_assign(float %14, !456, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !481, ptr %15, !DIExpression(), !462)
  %16 = getelementptr inbounds nuw i8, ptr %3, i64 12, !dbg !482
  store float 1.000000e+00, ptr %16, align 4, !dbg !483, !DIAssignID !484
    #dbg_assign(float 1.000000e+00, !456, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !484, ptr %16, !DIExpression(), !462)
  %17 = tail call float @Gsc_GetFloat() #6, !dbg !485
  %18 = fmul float %17, 0x400921FB40000000, !dbg !486
  %19 = fdiv float %18, 1.800000e+02, !dbg !487
  store float %19, ptr %4, align 4, !dbg !488, !DIAssignID !489
    #dbg_assign(float %19, !459, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !489, ptr %4, !DIExpression(), !462)
  %20 = tail call float @Gsc_GetFloat() #6, !dbg !490
  %21 = fmul float %20, 0x400921FB40000000, !dbg !491
  %22 = fdiv float %21, 1.800000e+02, !dbg !492
  %23 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !493
  store float %22, ptr %23, align 4, !dbg !494, !DIAssignID !495
    #dbg_assign(float %22, !459, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !495, ptr %23, !DIExpression(), !462)
  %24 = tail call float @Gsc_GetFloat() #6, !dbg !496
  %25 = fmul float %24, 0x400921FB40000000, !dbg !497
  %26 = fdiv float %25, 1.800000e+02, !dbg !498
  %27 = getelementptr inbounds nuw i8, ptr %4, i64 8, !dbg !499
  store float %26, ptr %27, align 4, !dbg !500, !DIAssignID !501
    #dbg_assign(float %26, !459, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !501, ptr %27, !DIExpression(), !462)
  %28 = getelementptr inbounds nuw i8, ptr %4, i64 12, !dbg !502
  store float 1.000000e+00, ptr %28, align 4, !dbg !503, !DIAssignID !504
    #dbg_assign(float 1.000000e+00, !459, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !504, ptr %28, !DIExpression(), !462)
  call void @BtlFacade_SetCharPos(i32 noundef %10, ptr noundef nonnull %3) #6, !dbg !505
  call void @BtlFacade_SetCharRot(i32 noundef %10, ptr noundef nonnull %4) #6, !dbg !506
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #5, !dbg !507
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #5, !dbg !507
  br label %29, !dbg !508

29:                                               ; preds = %2, %7
  ret i32 1, !dbg !509
}

; Function Attrs: noimplicitfloat
declare !dbg !510 dso_local i32 @Gsc_GetInt() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !513 dso_local void @BtlFacade_SetCharPos(i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !516 dso_local void @BtlFacade_SetCharRot(i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef i32 @BtlScriptCmd_SetCharPos(i32 noundef %0, ptr noundef readnone captures(none) %1) local_unnamed_addr #0 !dbg !517 {
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !525
    #dbg_assign(i1 poison, !521, !DIExpression(), !525, ptr %3, !DIExpression(), !526)
    #dbg_value(i32 %0, !519, !DIExpression(), !527)
    #dbg_value(ptr %1, !520, !DIExpression(), !527)
  %4 = and i32 %0, -5, !dbg !528
  %5 = icmp eq i32 %4, 0, !dbg !528
  br i1 %5, label %6, label %16, !dbg !528

6:                                                ; preds = %2
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #5, !dbg !529
  %7 = tail call i32 @Gsc_GetInt() #6, !dbg !530
  %8 = lshr i32 %7, 15, !dbg !531
  %9 = and i32 %8, 1, !dbg !532
    #dbg_value(i32 %9, !524, !DIExpression(), !526)
  %10 = tail call float @Gsc_GetFloat() #6, !dbg !533
  store float %10, ptr %3, align 4, !dbg !534, !DIAssignID !535
    #dbg_assign(float %10, !521, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !535, ptr %3, !DIExpression(), !526)
  %11 = tail call float @Gsc_GetFloat() #6, !dbg !536
  %12 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !537
  store float %11, ptr %12, align 4, !dbg !538, !DIAssignID !539
    #dbg_assign(float %11, !521, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !539, ptr %12, !DIExpression(), !526)
  %13 = tail call float @Gsc_GetFloat() #6, !dbg !540
  %14 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !541
  store float %13, ptr %14, align 4, !dbg !542, !DIAssignID !543
    #dbg_assign(float %13, !521, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !543, ptr %14, !DIExpression(), !526)
  %15 = getelementptr inbounds nuw i8, ptr %3, i64 12, !dbg !544
  store float 1.000000e+00, ptr %15, align 4, !dbg !545, !DIAssignID !546
    #dbg_assign(float 1.000000e+00, !521, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !546, ptr %15, !DIExpression(), !526)
  call void @BtlFacade_SetCharPos(i32 noundef %9, ptr noundef nonnull %3) #6, !dbg !547
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #5, !dbg !548
  br label %16, !dbg !549

16:                                               ; preds = %2, %6
  ret i32 1, !dbg !550
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef i32 @BtlScriptCmd_SetCharDir(i32 noundef %0, ptr noundef readnone captures(none) %1) local_unnamed_addr #0 !dbg !551 {
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !559
    #dbg_assign(i1 poison, !555, !DIExpression(), !559, ptr %3, !DIExpression(), !560)
    #dbg_value(i32 %0, !553, !DIExpression(), !561)
    #dbg_value(ptr %1, !554, !DIExpression(), !561)
  %4 = and i32 %0, -5, !dbg !562
  %5 = icmp eq i32 %4, 0, !dbg !562
  br i1 %5, label %6, label %22, !dbg !562

6:                                                ; preds = %2
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #5, !dbg !563
  %7 = tail call i32 @Gsc_GetInt() #6, !dbg !564
  %8 = lshr i32 %7, 15, !dbg !565
  %9 = and i32 %8, 1, !dbg !566
    #dbg_value(i32 %9, !558, !DIExpression(), !560)
  %10 = tail call float @Gsc_GetFloat() #6, !dbg !567
  %11 = fmul float %10, 0x400921FB40000000, !dbg !568
  %12 = fdiv float %11, 1.800000e+02, !dbg !569
  store float %12, ptr %3, align 4, !dbg !570, !DIAssignID !571
    #dbg_assign(float %12, !555, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !571, ptr %3, !DIExpression(), !560)
  %13 = tail call float @Gsc_GetFloat() #6, !dbg !572
  %14 = fmul float %13, 0x400921FB40000000, !dbg !573
  %15 = fdiv float %14, 1.800000e+02, !dbg !574
  %16 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !575
  store float %15, ptr %16, align 4, !dbg !576, !DIAssignID !577
    #dbg_assign(float %15, !555, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !577, ptr %16, !DIExpression(), !560)
  %17 = tail call float @Gsc_GetFloat() #6, !dbg !578
  %18 = fmul float %17, 0x400921FB40000000, !dbg !579
  %19 = fdiv float %18, 1.800000e+02, !dbg !580
  %20 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !581
  store float %19, ptr %20, align 4, !dbg !582, !DIAssignID !583
    #dbg_assign(float %19, !555, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !583, ptr %20, !DIExpression(), !560)
  %21 = getelementptr inbounds nuw i8, ptr %3, i64 12, !dbg !584
  store float 1.000000e+00, ptr %21, align 4, !dbg !585, !DIAssignID !586
    #dbg_assign(float 1.000000e+00, !555, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !586, ptr %21, !DIExpression(), !560)
  call void @BtlFacade_SetCharRot(i32 noundef %9, ptr noundef nonnull %3) #6, !dbg !587
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #5, !dbg !588
  br label %22, !dbg !589

22:                                               ; preds = %2, %6
  ret i32 1, !dbg !590
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef i32 @BtlScriptCmd_ClearCtrl100(i32 noundef %0, ptr noundef readnone captures(none) %1) local_unnamed_addr #0 !dbg !591 {
    #dbg_value(i32 %0, !593, !DIExpression(), !595)
    #dbg_value(ptr %1, !594, !DIExpression(), !595)
  %3 = and i32 %0, -5, !dbg !596
  %4 = icmp eq i32 %3, 0, !dbg !596
  br i1 %4, label %5, label %9, !dbg !596

5:                                                ; preds = %2
  %6 = tail call i32 @Gsc_GetInt() #6, !dbg !598
  %7 = lshr i32 %6, 15, !dbg !600
  %8 = and i32 %7, 1, !dbg !601
  tail call void @BtlFacade_ClearCtrl100(i32 noundef %8) #6, !dbg !602
  br label %9, !dbg !603

9:                                                ; preds = %2, %5
  ret i32 1, !dbg !604
}

; Function Attrs: noimplicitfloat
declare !dbg !605 dso_local void @BtlFacade_ClearCtrl100(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef i32 @BtlScriptCmd_SetCtrl100(i32 noundef %0, ptr noundef readnone captures(none) %1) local_unnamed_addr #0 !dbg !608 {
    #dbg_value(i32 %0, !610, !DIExpression(), !612)
    #dbg_value(ptr %1, !611, !DIExpression(), !612)
  %3 = and i32 %0, -5, !dbg !613
  %4 = icmp eq i32 %3, 0, !dbg !613
  br i1 %4, label %5, label %9, !dbg !613

5:                                                ; preds = %2
  %6 = tail call i32 @Gsc_GetInt() #6, !dbg !615
  %7 = lshr i32 %6, 15, !dbg !617
  %8 = and i32 %7, 1, !dbg !618
  tail call void @BtlFacade_SetCtrl100(i32 noundef %8) #6, !dbg !619
  br label %9, !dbg !620

9:                                                ; preds = %2, %5
  ret i32 1, !dbg !621
}

; Function Attrs: noimplicitfloat
declare !dbg !622 dso_local void @BtlFacade_SetCtrl100(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef i32 @BtlScriptCmd_SetCtrlFE(i32 noundef %0, ptr noundef readnone captures(none) %1) local_unnamed_addr #0 !dbg !623 {
    #dbg_value(i32 %0, !625, !DIExpression(), !627)
    #dbg_value(ptr %1, !626, !DIExpression(), !627)
  %3 = and i32 %0, -5, !dbg !628
  %4 = icmp eq i32 %3, 0, !dbg !628
  br i1 %4, label %5, label %9, !dbg !628

5:                                                ; preds = %2
  %6 = tail call i32 @Gsc_GetInt() #6, !dbg !630
  %7 = lshr i32 %6, 15, !dbg !632
  %8 = and i32 %7, 1, !dbg !633
  tail call void @BtlFacade_SetCtrlFE(i32 noundef %8) #6, !dbg !634
  br label %9, !dbg !635

9:                                                ; preds = %2, %5
  ret i32 1, !dbg !636
}

; Function Attrs: noimplicitfloat
declare !dbg !637 dso_local void @BtlFacade_SetCtrlFE(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef i32 @BtlScriptCmd_SetCtrlFF(i32 noundef %0, ptr noundef readnone captures(none) %1) local_unnamed_addr #0 !dbg !638 {
    #dbg_value(i32 %0, !640, !DIExpression(), !642)
    #dbg_value(ptr %1, !641, !DIExpression(), !642)
  %3 = and i32 %0, -5, !dbg !643
  %4 = icmp eq i32 %3, 0, !dbg !643
  br i1 %4, label %5, label %9, !dbg !643

5:                                                ; preds = %2
  %6 = tail call i32 @Gsc_GetInt() #6, !dbg !645
  %7 = lshr i32 %6, 15, !dbg !647
  %8 = and i32 %7, 1, !dbg !648
  tail call void @BtlFacade_SetCtrlFF(i32 noundef %8) #6, !dbg !649
  br label %9, !dbg !650

9:                                                ; preds = %2, %5
  ret i32 1, !dbg !651
}

; Function Attrs: noimplicitfloat
declare !dbg !652 dso_local void @BtlFacade_SetCtrlFF(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef i32 @BtlScriptCmd_SetCtrl101(i32 noundef %0, ptr noundef readnone captures(none) %1) local_unnamed_addr #0 !dbg !653 {
    #dbg_value(i32 %0, !655, !DIExpression(), !657)
    #dbg_value(ptr %1, !656, !DIExpression(), !657)
  %3 = icmp eq i32 %0, 0, !dbg !658
  br i1 %3, label %4, label %8, !dbg !660

4:                                                ; preds = %2
  %5 = tail call i32 @Gsc_GetInt() #6, !dbg !661
  %6 = lshr i32 %5, 15, !dbg !663
  %7 = and i32 %6, 1, !dbg !664
  tail call void @BtlFacade_SetCtrl101(i32 noundef %7) #6, !dbg !665
  br label %8, !dbg !666

8:                                                ; preds = %4, %2
  ret i32 1, !dbg !667
}

; Function Attrs: noimplicitfloat
declare !dbg !668 dso_local void @BtlFacade_SetCtrl101(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef i32 @BtlScriptCmd_ClearCtrl101(i32 noundef %0, ptr noundef readnone captures(none) %1) local_unnamed_addr #0 !dbg !669 {
    #dbg_value(i32 %0, !671, !DIExpression(), !673)
    #dbg_value(ptr %1, !672, !DIExpression(), !673)
  %3 = and i32 %0, -5, !dbg !674
  %4 = icmp eq i32 %3, 0, !dbg !674
  br i1 %4, label %5, label %9, !dbg !674

5:                                                ; preds = %2
  %6 = tail call i32 @Gsc_GetInt() #6, !dbg !676
  %7 = lshr i32 %6, 15, !dbg !678
  %8 = and i32 %7, 1, !dbg !679
  tail call void @BtlFacade_ClearCtrl101(i32 noundef %8) #6, !dbg !680
  br label %9, !dbg !681

9:                                                ; preds = %2, %5
  ret i32 1, !dbg !682
}

; Function Attrs: noimplicitfloat
declare !dbg !683 dso_local void @BtlFacade_ClearCtrl101(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef i32 @BtlScriptCmd_SetCtrl102(i32 noundef %0, ptr noundef readnone captures(none) %1) local_unnamed_addr #0 !dbg !684 {
    #dbg_value(i32 %0, !686, !DIExpression(), !688)
    #dbg_value(ptr %1, !687, !DIExpression(), !688)
  %3 = and i32 %0, -5, !dbg !689
  %4 = icmp eq i32 %3, 0, !dbg !689
  br i1 %4, label %5, label %9, !dbg !689

5:                                                ; preds = %2
  %6 = tail call i32 @Gsc_GetInt() #6, !dbg !691
  %7 = lshr i32 %6, 15, !dbg !693
  %8 = and i32 %7, 1, !dbg !694
  tail call void @BtlFacade_SetCtrl102(i32 noundef %8) #6, !dbg !695
  br label %9, !dbg !696

9:                                                ; preds = %2, %5
  ret i32 1, !dbg !697
}

; Function Attrs: noimplicitfloat
declare !dbg !698 dso_local void @BtlFacade_SetCtrl102(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlScriptCmd_MoveChar(i32 noundef %0, ptr noundef captures(none) %1) local_unnamed_addr #0 !dbg !699 {
    #dbg_value(i32 %0, !701, !DIExpression(), !711)
    #dbg_value(ptr %1, !702, !DIExpression(), !711)
  %3 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !712
    #dbg_value(ptr addrspace(271) %3, !703, !DIExpression(), !711)
    #dbg_value(i32 0, !705, !DIExpression(), !711)
  switch i32 %0, label %28 [
    i32 0, label %4
    i32 4, label %4
    i32 2, label %23
  ], !dbg !713

4:                                                ; preds = %2, %2
  %5 = tail call i32 @Gsc_GetInt() #6, !dbg !714
  %6 = lshr i32 %5, 15, !dbg !716
  %7 = and i32 %6, 1, !dbg !717
    #dbg_value(i32 %7, !706, !DIExpression(), !711)
    #dbg_value(float 0.000000e+00, !710, !DIExpression(), !711)
  %8 = tail call i32 @Gsc_GetInt() #6, !dbg !718
    #dbg_value(i32 %8, !707, !DIExpression(), !711)
  %9 = tail call i32 @Gsc_FindOption(i8 noundef 116) #6, !dbg !719
  %10 = icmp eq i32 %9, 0, !dbg !721
  br i1 %10, label %13, label %11, !dbg !722

11:                                               ; preds = %4
  %12 = tail call float @Gsc_GetFloat() #6, !dbg !723
    #dbg_value(float %12, !710, !DIExpression(), !711)
  br label %13, !dbg !725

13:                                               ; preds = %11, %4
  %14 = phi float [ %12, %11 ], [ 0.000000e+00, %4 ], !dbg !726
    #dbg_value(float %14, !710, !DIExpression(), !711)
    #dbg_value(i32 1, !709, !DIExpression(), !711)
  %15 = tail call i32 @Gsc_FindOption(i8 noundef 108) #6, !dbg !727
  %16 = icmp ne i32 %15, 0, !dbg !728
  %17 = zext i1 %16 to i32, !dbg !729
    #dbg_value(i32 %17, !708, !DIExpression(), !711)
  %18 = tail call i32 @Gsc_FindOption(i8 noundef 119) #6, !dbg !730
  %19 = icmp eq i32 %18, 0, !dbg !732
    #dbg_value(i32 poison, !705, !DIExpression(), !711)
  tail call void @BtlFacade_ClearCtrl100(i32 noundef %7) #6, !dbg !733
  store i32 %7, ptr addrspace(271) %3, align 4, !dbg !734
  tail call void @BtlFacade_PlayCharMotion(i32 noundef %7, i32 noundef %8, i32 noundef %17, float noundef %14) #6, !dbg !735
  %20 = icmp eq i32 %0, 4, !dbg !736
  %21 = select i1 %20, i1 true, i1 %19, !dbg !738
  %22 = select i1 %21, i32 1, i32 %17, !dbg !738
  br label %28, !dbg !738

23:                                               ; preds = %2
  %24 = load i32, ptr addrspace(271) %3, align 4, !dbg !739
  %25 = tail call i32 @BtlFacade_IsCharMotionPlaying(i32 noundef %24) #6, !dbg !740
  %26 = icmp eq i32 %25, 0, !dbg !741
  %27 = zext i1 %26 to i32, !dbg !742
    #dbg_value(i32 %27, !705, !DIExpression(), !711)
  br label %28, !dbg !743

28:                                               ; preds = %13, %2, %23
  %29 = phi i32 [ 0, %2 ], [ %27, %23 ], [ %22, %13 ], !dbg !711
    #dbg_value(i32 %29, !705, !DIExpression(), !711)
  ret i32 %29, !dbg !744
}

; Function Attrs: noimplicitfloat
declare !dbg !745 dso_local void @BtlFacade_PlayCharMotion(i32 noundef, i32 noundef, i32 noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !748 dso_local i32 @BtlFacade_IsCharMotionPlaying(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef i32 @BtlScriptCmd_StopCharMoves(i32 noundef %0, ptr noundef readnone captures(none) %1) local_unnamed_addr #0 !dbg !751 {
    #dbg_value(i32 %0, !753, !DIExpression(), !755)
    #dbg_value(ptr %1, !754, !DIExpression(), !755)
  %3 = and i32 %0, -5, !dbg !756
  %4 = icmp eq i32 %3, 0, !dbg !756
  br i1 %4, label %5, label %6, !dbg !756

5:                                                ; preds = %2
  tail call void @BtlFacade_StopCharMotion(i32 noundef 0) #6, !dbg !758
  tail call void @BtlFacade_StopCharMotion(i32 noundef 1) #6, !dbg !760
  br label %6, !dbg !761

6:                                                ; preds = %2, %5
  ret i32 1, !dbg !762
}

; Function Attrs: noimplicitfloat
declare !dbg !763 dso_local void @BtlFacade_StopCharMotion(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlScriptCmd_FadeIn(i32 noundef %0, ptr noundef captures(none) %1) local_unnamed_addr #0 !dbg !764 {
    #dbg_value(i32 %0, !766, !DIExpression(), !778)
    #dbg_value(ptr %1, !767, !DIExpression(), !778)
  %3 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !779
    #dbg_value(ptr addrspace(271) %3, !768, !DIExpression(), !778)
    #dbg_value(i32 0, !776, !DIExpression(), !778)
  switch i32 %0, label %28 [
    i32 0, label %4
    i32 4, label %4
    i32 2, label %13
    i32 1, label %22
  ], !dbg !780

4:                                                ; preds = %2, %2
  %5 = tail call float @Gsc_GetFloat() #6, !dbg !781
    #dbg_value(float %5, !777, !DIExpression(), !778)
  %6 = tail call i32 @Gsc_FindOption(i8 noundef 87) #6, !dbg !783
  %7 = icmp ne i32 %6, 0, !dbg !785
  %8 = zext i1 %7 to i32
  store i32 %8, ptr addrspace(271) %3, align 4, !dbg !786
  tail call void @Fade_Start(i32 noundef %8, i32 noundef 1, float noundef %5) #6, !dbg !787
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4, !dbg !788
  store i32 0, ptr addrspace(271) %9, align 4, !dbg !789
  %10 = tail call i32 @Gsc_FindOption(i8 noundef 119) #6, !dbg !790
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 8, !dbg !791
  store i32 %10, ptr addrspace(271) %11, align 4, !dbg !792
  %12 = icmp eq i32 %10, 0, !dbg !793
  br label %28, !dbg !795

13:                                               ; preds = %2
  %14 = load i32, ptr addrspace(271) %3, align 4, !dbg !796
  %15 = tail call i32 @Fade_IsDone(i32 noundef %14) #6, !dbg !798
  %16 = icmp eq i32 %15, 0, !dbg !799
  br i1 %16, label %28, label %17, !dbg !800

17:                                               ; preds = %13
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4, !dbg !801
  %19 = load i32, ptr addrspace(271) %18, align 4, !dbg !801
  %20 = icmp sgt i32 %19, 0, !dbg !803
    #dbg_value(i1 %20, !776, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !778)
  %21 = add nsw i32 %19, 1, !dbg !804
  store i32 %21, ptr addrspace(271) %18, align 4, !dbg !805
  br label %28, !dbg !806

22:                                               ; preds = %2
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 8, !dbg !807
  %24 = load i32, ptr addrspace(271) %23, align 4, !dbg !807
  %25 = icmp eq i32 %24, 0, !dbg !809
  br i1 %25, label %28, label %26, !dbg !810

26:                                               ; preds = %22
  %27 = load i32, ptr addrspace(271) %3, align 4, !dbg !811
  tail call void @Fade_Reset(i32 noundef %27) #6, !dbg !813
  br label %28, !dbg !814

28:                                               ; preds = %4, %22, %26, %13, %17, %2
  %29 = phi i1 [ false, %2 ], [ false, %22 ], [ %12, %4 ], [ %20, %17 ], [ false, %13 ], [ false, %26 ]
  %30 = zext i1 %29 to i32, !dbg !778
    #dbg_value(i32 %30, !776, !DIExpression(), !778)
  ret i32 %30, !dbg !815
}

; Function Attrs: noimplicitfloat
declare !dbg !816 dso_local void @Fade_Start(i32 noundef, i32 noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !820 dso_local i32 @Fade_IsDone(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !821 dso_local void @Fade_Reset(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlScriptCmd_FadeOut(i32 noundef %0, ptr noundef captures(none) %1) local_unnamed_addr #0 !dbg !822 {
    #dbg_value(i32 %0, !824, !DIExpression(), !829)
    #dbg_value(ptr %1, !825, !DIExpression(), !829)
  %3 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !830
    #dbg_value(ptr addrspace(271) %3, !826, !DIExpression(), !829)
    #dbg_value(i32 0, !827, !DIExpression(), !829)
  switch i32 %0, label %28 [
    i32 0, label %4
    i32 4, label %4
    i32 2, label %13
    i32 1, label %22
  ], !dbg !831

4:                                                ; preds = %2, %2
  %5 = tail call float @Gsc_GetFloat() #6, !dbg !832
    #dbg_value(float %5, !828, !DIExpression(), !829)
  %6 = tail call i32 @Gsc_FindOption(i8 noundef 87) #6, !dbg !834
  %7 = icmp ne i32 %6, 0, !dbg !836
  %8 = zext i1 %7 to i32
  store i32 %8, ptr addrspace(271) %3, align 4, !dbg !837
  tail call void @Fade_Start(i32 noundef %8, i32 noundef 0, float noundef %5) #6, !dbg !838
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4, !dbg !839
  store i32 0, ptr addrspace(271) %9, align 4, !dbg !840
  %10 = tail call i32 @Gsc_FindOption(i8 noundef 119) #6, !dbg !841
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 8, !dbg !842
  store i32 %10, ptr addrspace(271) %11, align 4, !dbg !843
  %12 = icmp eq i32 %10, 0, !dbg !844
  br label %28, !dbg !846

13:                                               ; preds = %2
  %14 = load i32, ptr addrspace(271) %3, align 4, !dbg !847
  %15 = tail call i32 @Fade_IsDone(i32 noundef %14) #6, !dbg !849
  %16 = icmp eq i32 %15, 0, !dbg !850
  br i1 %16, label %28, label %17, !dbg !851

17:                                               ; preds = %13
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4, !dbg !852
  %19 = load i32, ptr addrspace(271) %18, align 4, !dbg !852
  %20 = icmp sgt i32 %19, 0, !dbg !854
    #dbg_value(i1 %20, !827, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !829)
  %21 = add nsw i32 %19, 1, !dbg !855
  store i32 %21, ptr addrspace(271) %18, align 4, !dbg !856
  br label %28, !dbg !857

22:                                               ; preds = %2
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 8, !dbg !858
  %24 = load i32, ptr addrspace(271) %23, align 4, !dbg !858
  %25 = icmp eq i32 %24, 0, !dbg !860
  br i1 %25, label %28, label %26, !dbg !861

26:                                               ; preds = %22
  %27 = load i32, ptr addrspace(271) %3, align 4, !dbg !862
  tail call void @Fade_Reset(i32 noundef %27) #6, !dbg !864
  br label %28, !dbg !865

28:                                               ; preds = %4, %22, %26, %13, %17, %2
  %29 = phi i1 [ false, %2 ], [ false, %22 ], [ %12, %4 ], [ %20, %17 ], [ false, %13 ], [ false, %26 ]
  %30 = zext i1 %29 to i32, !dbg !829
    #dbg_value(i32 %30, !827, !DIExpression(), !829)
  ret i32 %30, !dbg !866
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef i32 @BtlScriptCmd_ResetFades(i32 noundef %0, ptr noundef readnone captures(none) %1) local_unnamed_addr #0 !dbg !867 {
    #dbg_value(i32 %0, !869, !DIExpression(), !871)
    #dbg_value(ptr %1, !870, !DIExpression(), !871)
  %3 = and i32 %0, -5, !dbg !872
  %4 = icmp eq i32 %3, 0, !dbg !872
  br i1 %4, label %5, label %6, !dbg !872

5:                                                ; preds = %2
  tail call void @Fade_Reset(i32 noundef 0) #6, !dbg !874
  tail call void @Fade_Reset(i32 noundef 1) #6, !dbg !876
  br label %6, !dbg !877

6:                                                ; preds = %2, %5
  ret i32 1, !dbg !878
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @BtlScriptCmd_Nop1301(i32 noundef %0, ptr noundef readnone captures(none) %1) local_unnamed_addr #3 !dbg !879 {
    #dbg_value(i32 %0, !881, !DIExpression(), !883)
    #dbg_value(ptr %1, !882, !DIExpression(), !883)
  ret i32 1, !dbg !884
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef i32 @BtlScriptCmd_LoadText(i32 noundef %0, ptr noundef readnone captures(none) %1) local_unnamed_addr #0 !dbg !885 {
    #dbg_value(i32 %0, !887, !DIExpression(), !892)
    #dbg_value(ptr %1, !888, !DIExpression(), !892)
  %3 = and i32 %0, -5, !dbg !893
  %4 = icmp eq i32 %3, 0, !dbg !893
  br i1 %4, label %5, label %14, !dbg !893

5:                                                ; preds = %2
    #dbg_value(i32 -1, !889, !DIExpression(), !894)
  %6 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !895
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !896
  %8 = icmp eq i32 %7, 1, !dbg !897
  %9 = select i1 %8, i32 611, i32 -1, !dbg !897
  %10 = icmp eq i32 %7, 0, !dbg !897
  %11 = select i1 %10, i32 561, i32 %9, !dbg !897
    #dbg_value(i32 %11, !889, !DIExpression(), !894)
  %12 = tail call i32 @BtlScript_GetStory() #6, !dbg !898
  %13 = add nsw i32 %11, %12, !dbg !899
  tail call void @BtlScript_RequestTextFile(i32 noundef %13) #6, !dbg !900
  br label %14, !dbg !901

14:                                               ; preds = %2, %5
  ret i32 1, !dbg !902
}

; Function Attrs: noimplicitfloat
declare !dbg !903 dso_local void @BtlScript_RequestTextFile(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !904 dso_local i32 @BtlScript_GetStory() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef i32 @BtlScriptCmd_LoadFile8(i32 noundef %0, ptr noundef readnone captures(none) %1) local_unnamed_addr #0 !dbg !905 {
    #dbg_value(i32 %0, !907, !DIExpression(), !912)
    #dbg_value(ptr %1, !908, !DIExpression(), !912)
  %3 = and i32 %0, -5, !dbg !913
  %4 = icmp eq i32 %3, 0, !dbg !913
  br i1 %4, label %5, label %14, !dbg !913

5:                                                ; preds = %2
  %6 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !914
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 5640, !dbg !916
  %8 = load i32, ptr addrspace(271) %7, align 8, !dbg !916
  %9 = and i32 %8, 1, !dbg !917
  %10 = icmp eq i32 %9, 0, !dbg !918
  %11 = select i1 %10, i32 661, i32 711
    #dbg_value(i32 %11, !909, !DIExpression(), !919)
  %12 = tail call i32 @BtlScript_GetStory() #6, !dbg !920
  %13 = add nsw i32 %11, %12, !dbg !921
  tail call void @BtlScript_RequestFile8(i32 noundef %13) #6, !dbg !922
  br label %14, !dbg !923

14:                                               ; preds = %2, %5
  ret i32 1, !dbg !924
}

; Function Attrs: noimplicitfloat
declare !dbg !925 dso_local void @BtlScript_RequestFile8(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef i32 @BtlScriptCmd_SetWindow(i32 noundef %0, ptr noundef readnone captures(none) %1) local_unnamed_addr #0 !dbg !926 {
    #dbg_value(i32 %0, !928, !DIExpression(), !937)
    #dbg_value(ptr %1, !929, !DIExpression(), !937)
  %3 = and i32 %0, -5, !dbg !938
  %4 = icmp eq i32 %3, 0, !dbg !938
  br i1 %4, label %5, label %75, !dbg !938

5:                                                ; preds = %2
  %6 = tail call i32 @Gsc_FindOption(i8 noundef 108) #6, !dbg !939
  %7 = tail call i32 @Gsc_GetInt() #6, !dbg !940
  %8 = icmp eq i32 %7, 1, !dbg !942
  br i1 %8, label %9, label %75, !dbg !943

9:                                                ; preds = %5
  %10 = tail call i32 @Gsc_FindOption(i8 noundef 110) #6, !dbg !944
  %11 = tail call i32 @Gsc_GetIntOr(i32 noundef 0) #6, !dbg !946
  %12 = tail call ptr @BtlScript_GetWindow(i32 noundef %11) #6, !dbg !947
  %13 = addrspacecast ptr %12 to ptr addrspace(271), !dbg !948
    #dbg_value(ptr addrspace(271) %13, !930, !DIExpression(), !949)
  %14 = tail call ptr @Font_GetStyle() #6, !dbg !950
  %p32fix.1 = addrspacecast ptr addrspace(271) %13 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 4 dereferenceable(80) %p32fix.1, ptr noundef nonnull align 4 dereferenceable(80) %14, i64 80, i1 false), !dbg !951
  %15 = tail call i32 @Gsc_FindOption(i8 noundef 100) #6, !dbg !952
  %16 = tail call i32 @Gsc_GetIntOr(i32 noundef 0) #6, !dbg !953
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 72, !dbg !954
  store i32 %16, ptr addrspace(271) %17, align 4, !dbg !955
  %18 = tail call i32 @Gsc_GetIntOr(i32 noundef 0) #6, !dbg !956
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 76, !dbg !957
  store i32 %18, ptr addrspace(271) %19, align 4, !dbg !958
  %20 = tail call i32 @Gsc_FindOption(i8 noundef 97) #6, !dbg !959
  %21 = tail call float @Gsc_GetFloatOr(float noundef 1.000000e+00) #6, !dbg !960
  store float %21, ptr addrspace(271) %13, align 4, !dbg !961
  %22 = tail call float @Gsc_GetFloatOr(float noundef 1.000000e+00) #6, !dbg !962
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 4, !dbg !963
  store float %22, ptr addrspace(271) %23, align 4, !dbg !964
  %24 = tail call i32 @Gsc_FindOption(i8 noundef 115) #6, !dbg !965
  %25 = tail call float @Gsc_GetFloatOr(float noundef 1.000000e+00) #6, !dbg !966
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 8, !dbg !967
  store float %25, ptr addrspace(271) %26, align 4, !dbg !968
  %27 = tail call i32 @Gsc_FindOption(i8 noundef 99) #6, !dbg !969
  %28 = tail call i32 @Gsc_GetIntOr(i32 noundef 255) #6, !dbg !970
    #dbg_value(i32 %28, !933, !DIExpression(DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !949)
  %29 = tail call i32 @Gsc_GetIntOr(i32 noundef 255) #6, !dbg !971
    #dbg_value(i32 %29, !934, !DIExpression(DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !949)
  %30 = tail call i32 @Gsc_GetIntOr(i32 noundef 255) #6, !dbg !972
    #dbg_value(i32 %30, !935, !DIExpression(DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !949)
  %31 = tail call i32 @Gsc_GetIntOr(i32 noundef 128) #6, !dbg !973
    #dbg_value(i32 %31, !936, !DIExpression(), !949)
  %32 = and i32 %28, 255, !dbg !974
  %33 = shl i32 %31, 24, !dbg !975
  %34 = or disjoint i32 %33, %32, !dbg !976
  %35 = shl i32 %30, 16, !dbg !977
  %36 = and i32 %35, 16711680, !dbg !977
  %37 = shl i32 %29, 8, !dbg !978
  %38 = and i32 %37, 65280, !dbg !978
  %39 = or disjoint i32 %38, %36, !dbg !979
  %40 = or disjoint i32 %34, %39, !dbg !980
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 12, !dbg !981
  store i32 %40, ptr addrspace(271) %41, align 4, !dbg !982
  %42 = tail call i32 @Gsc_FindOption(i8 noundef 112) #6, !dbg !983
  %43 = tail call i32 @Gsc_GetIntOr(i32 noundef 2) #6, !dbg !984
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 20, !dbg !985
  store i32 %43, ptr addrspace(271) %44, align 4, !dbg !986
  %45 = tail call i32 @Gsc_GetIntOr(i32 noundef 5) #6, !dbg !987
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 24, !dbg !988
  store i32 %45, ptr addrspace(271) %46, align 4, !dbg !989
  %47 = tail call i32 @Gsc_FindOption(i8 noundef 119) #6, !dbg !990
  %48 = tail call i32 @Gsc_GetIntOr(i32 noundef 0) #6, !dbg !991
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 28, !dbg !992
  store i32 %48, ptr addrspace(271) %49, align 4, !dbg !993
  %50 = tail call i32 @Gsc_FindOption(i8 noundef 84) #6, !dbg !994
  %51 = tail call i32 @Gsc_GetIntOr(i32 noundef 2) #6, !dbg !995
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 36, !dbg !996
  store i32 %51, ptr addrspace(271) %52, align 4, !dbg !997
  %53 = tail call i32 @Gsc_FindOption(i8 noundef 79) #6, !dbg !998
  %54 = tail call i32 @Gsc_GetIntOr(i32 noundef 1) #6, !dbg !999
  %55 = trunc i32 %54 to i16, !dbg !1000
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 44, !dbg !1001
  store i16 %55, ptr addrspace(271) %56, align 4, !dbg !1002
  %57 = tail call i32 @Gsc_GetIntOr(i32 noundef 2) #6, !dbg !1003
  %58 = trunc i32 %57 to i16, !dbg !1004
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 46, !dbg !1005
  store i16 %58, ptr addrspace(271) %59, align 2, !dbg !1006
  %60 = tail call i32 @Gsc_FindOption(i8 noundef 67) #6, !dbg !1007
  %61 = tail call i32 @Gsc_GetIntOr(i32 noundef 255) #6, !dbg !1008
    #dbg_value(i32 %61, !933, !DIExpression(DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !949)
  %62 = tail call i32 @Gsc_GetIntOr(i32 noundef 255) #6, !dbg !1009
    #dbg_value(i32 %62, !934, !DIExpression(DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !949)
  %63 = tail call i32 @Gsc_GetIntOr(i32 noundef 255) #6, !dbg !1010
    #dbg_value(i32 %63, !935, !DIExpression(DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !949)
  %64 = tail call i32 @Gsc_GetIntOr(i32 noundef 128) #6, !dbg !1011
    #dbg_value(i32 %64, !936, !DIExpression(), !949)
  %65 = and i32 %61, 255, !dbg !1012
  %66 = shl i32 %64, 24, !dbg !1013
  %67 = or disjoint i32 %66, %65, !dbg !1014
  %68 = shl i32 %63, 16, !dbg !1015
  %69 = and i32 %68, 16711680, !dbg !1015
  %70 = shl i32 %62, 8, !dbg !1016
  %71 = and i32 %70, 65280, !dbg !1016
  %72 = or disjoint i32 %71, %69, !dbg !1017
  %73 = or disjoint i32 %67, %72, !dbg !1018
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 40, !dbg !1019
  store i32 %73, ptr addrspace(271) %74, align 4, !dbg !1020
  br label %75, !dbg !1021

75:                                               ; preds = %5, %9, %2
  ret i32 1, !dbg !1022
}

; Function Attrs: noimplicitfloat
declare !dbg !1023 dso_local ptr @BtlScript_GetWindow(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1027 dso_local i32 @Gsc_GetIntOr(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1028 dso_local ptr @Font_GetStyle() local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p271.p0.i64(ptr addrspace(271) noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #4

; Function Attrs: noimplicitfloat
declare !dbg !1032 dso_local float @Gsc_GetFloatOr(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef i32 @BtlScriptCmd_PlayBgm(i32 noundef %0, ptr noundef readnone captures(none) %1) local_unnamed_addr #0 !dbg !1035 {
    #dbg_value(i32 %0, !1037, !DIExpression(), !1039)
    #dbg_value(ptr %1, !1038, !DIExpression(), !1039)
  %3 = and i32 %0, -5, !dbg !1040
  %4 = icmp eq i32 %3, 0, !dbg !1040
  br i1 %4, label %5, label %8, !dbg !1040

5:                                                ; preds = %2
  %6 = tail call i32 @Gsc_GetInt() #6, !dbg !1042
  %7 = add nsw i32 %6, 68374, !dbg !1044
  tail call void @Bgm_Play(i32 noundef %7) #6, !dbg !1045
  br label %8, !dbg !1046

8:                                                ; preds = %2, %5
  ret i32 1, !dbg !1047
}

; Function Attrs: noimplicitfloat
declare !dbg !1048 dso_local void @Bgm_Play(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlScriptCmd_StopBgm(i32 noundef %0, ptr noundef readnone captures(none) %1) local_unnamed_addr #0 !dbg !1050 {
    #dbg_value(i32 %0, !1052, !DIExpression(), !1055)
    #dbg_value(ptr %1, !1053, !DIExpression(), !1055)
    #dbg_value(i32 0, !1054, !DIExpression(), !1055)
  switch i32 %0, label %9 [
    i32 0, label %3
    i32 4, label %3
    i32 2, label %6
  ], !dbg !1056

3:                                                ; preds = %2, %2
  tail call void @Bgm_FadeOutStep() #6, !dbg !1057
  %4 = tail call i32 @Gsc_FindOption(i8 noundef 119) #6, !dbg !1059
  %5 = icmp eq i32 %4, 0, !dbg !1061
  br label %9, !dbg !1062

6:                                                ; preds = %2
  %7 = tail call i32 @Bgm_IsStopped() #6, !dbg !1063
  %8 = icmp ne i32 %7, 0, !dbg !1064
    #dbg_value(i1 %8, !1054, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1055)
  br label %9, !dbg !1065

9:                                                ; preds = %3, %2, %6
  %10 = phi i1 [ false, %2 ], [ %8, %6 ], [ %5, %3 ]
  %11 = zext i1 %10 to i32, !dbg !1055
    #dbg_value(i32 %11, !1054, !DIExpression(), !1055)
  ret i32 %11, !dbg !1066
}

; Function Attrs: noimplicitfloat
declare !dbg !1067 dso_local void @Bgm_FadeOutStep() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1068 dso_local i32 @Bgm_IsStopped() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef i32 @BtlScriptCmd_PlaySe(i32 noundef %0, ptr noundef readnone captures(none) %1) local_unnamed_addr #0 !dbg !1069 {
    #dbg_value(i32 %0, !1071, !DIExpression(), !1077)
    #dbg_value(ptr %1, !1072, !DIExpression(), !1077)
  %3 = icmp eq i32 %0, 0, !dbg !1078
  br i1 %3, label %4, label %7, !dbg !1079

4:                                                ; preds = %2
  %5 = tail call i32 @Gsc_GetInt() #6, !dbg !1080
    #dbg_value(i32 %5, !1073, !DIExpression(), !1081)
  %6 = tail call i32 @Snd_PlaySe(i32 noundef 4, i32 noundef %5) #6, !dbg !1082
  br label %7, !dbg !1083

7:                                                ; preds = %4, %2
  ret i32 1, !dbg !1084
}

; Function Attrs: noimplicitfloat
declare !dbg !1085 dso_local i32 @Snd_PlaySe(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlScriptCmd_PlayVoice(i32 noundef %0, ptr noundef captures(none) %1) local_unnamed_addr #0 !dbg !1089 {
    #dbg_value(i32 %0, !1091, !DIExpression(), !1099)
    #dbg_value(ptr %1, !1092, !DIExpression(), !1099)
  %3 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !1100
    #dbg_value(ptr addrspace(271) %3, !1093, !DIExpression(), !1099)
    #dbg_value(i32 0, !1094, !DIExpression(), !1099)
  switch i32 %0, label %23 [
    i32 0, label %4
    i32 2, label %14
    i32 4, label %18
  ], !dbg !1101

4:                                                ; preds = %2
  %5 = tail call i32 @Gsc_GetInt() #6, !dbg !1102
    #dbg_value(i32 %5, !1095, !DIExpression(), !1099)
  %6 = tail call i32 @Gsc_FindOption(i8 noundef 104) #6, !dbg !1103
  %7 = icmp eq i32 %6, 0, !dbg !1105
  br i1 %7, label %10, label %8, !dbg !1106

8:                                                ; preds = %4
  %9 = tail call i32 @Gsc_GetInt() #6, !dbg !1107
  store i32 %9, ptr addrspace(271) %3, align 4, !dbg !1109
  br label %10, !dbg !1110

10:                                               ; preds = %8, %4
  %11 = tail call i32 @Gsc_FindOption(i8 noundef 119) #6, !dbg !1111
  %12 = icmp eq i32 %11, 0, !dbg !1112
    #dbg_value(i1 %12, !1094, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1099)
  store i32 0, ptr addrspace(271) %3, align 4, !dbg !1113
  %13 = tail call i32 @BtlScript_GetVoiceFile(i32 noundef %5) #6, !dbg !1114
    #dbg_value(i32 %13, !1096, !DIExpression(), !1115)
  tail call void @Voice_PlayDefault(i32 noundef 0, i32 noundef %13) #6, !dbg !1116
  br label %23, !dbg !1117

14:                                               ; preds = %2
  %15 = load i32, ptr addrspace(271) %3, align 4, !dbg !1118
  %16 = tail call i32 @Voice_IsStopped(i32 noundef %15) #6, !dbg !1120
  %17 = icmp ne i32 %16, 0, !dbg !1121
  br label %23, !dbg !1122

18:                                               ; preds = %2
  %19 = tail call i32 @Gsc_IsCurrentBegun() #6, !dbg !1123
  %20 = icmp eq i32 %19, 0, !dbg !1125
  br i1 %20, label %23, label %21, !dbg !1126

21:                                               ; preds = %18
  %22 = load i32, ptr addrspace(271) %3, align 4, !dbg !1127
  tail call void @Voice_Stop(i32 noundef %22) #6, !dbg !1129
  br label %23, !dbg !1130

23:                                               ; preds = %14, %18, %21, %2, %10
  %24 = phi i1 [ false, %2 ], [ %12, %10 ], [ true, %18 ], [ %17, %14 ], [ true, %21 ]
  %25 = zext i1 %24 to i32, !dbg !1099
    #dbg_value(i32 %25, !1094, !DIExpression(), !1099)
  ret i32 %25, !dbg !1131
}

; Function Attrs: noimplicitfloat
declare !dbg !1132 dso_local i32 @BtlScript_GetVoiceFile(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1133 dso_local void @Voice_PlayDefault(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1136 dso_local i32 @Voice_IsStopped(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1137 dso_local i32 @Gsc_IsCurrentBegun() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1138 dso_local void @Voice_Stop(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlScriptCmd_Talk(i32 noundef %0, ptr noundef captures(none) %1) local_unnamed_addr #0 !dbg !1139 {
    #dbg_value(i32 %0, !1141, !DIExpression(), !1164)
    #dbg_value(ptr %1, !1142, !DIExpression(), !1164)
  %3 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !1165
    #dbg_value(ptr addrspace(271) %3, !1143, !DIExpression(), !1164)
    #dbg_value(i32 0, !1159, !DIExpression(), !1164)
  switch i32 %0, label %71 [
    i32 0, label %4
    i32 2, label %32
    i32 1, label %61
    i32 4, label %64
  ], !dbg !1166

4:                                                ; preds = %2
    #dbg_value(i32 0, !1158, !DIExpression(), !1164)
  %5 = tail call i32 @Gsc_GetInt() #6, !dbg !1167
    #dbg_value(i32 %5, !1154, !DIExpression(), !1164)
  %6 = and i32 %5, 4095, !dbg !1168
    #dbg_value(i32 %6, !1156, !DIExpression(), !1164)
  %7 = lshr i32 %5, 15, !dbg !1169
  %8 = and i32 %7, 1, !dbg !1170
    #dbg_value(i32 %8, !1155, !DIExpression(), !1164)
  %9 = tail call i32 @Gsc_GetInt() #6, !dbg !1171
    #dbg_value(i32 %9, !1157, !DIExpression(), !1164)
  %10 = tail call i32 @Gsc_FindOption(i8 noundef 104) #6, !dbg !1172
  %11 = icmp eq i32 %10, 0, !dbg !1174
  br i1 %11, label %14, label %12, !dbg !1175

12:                                               ; preds = %4
  %13 = tail call i32 @Gsc_GetInt() #6, !dbg !1176
    #dbg_value(i32 %13, !1158, !DIExpression(), !1164)
  br label %14, !dbg !1178

14:                                               ; preds = %12, %4
  %15 = phi i32 [ %13, %12 ], [ 0, %4 ], !dbg !1179
    #dbg_value(i32 %15, !1158, !DIExpression(), !1164)
  %16 = tail call i32 @Gsc_FindOption(i8 noundef 119) #6, !dbg !1180
  %17 = icmp eq i32 %16, 0, !dbg !1181
    #dbg_value(i1 %17, !1159, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1164)
  %18 = tail call i32 @BtlFacade_GetActiveMember(i32 noundef %8) #6, !dbg !1182
  %19 = icmp ne i32 %18, %6, !dbg !1184
  %20 = zext i1 %19 to i32
  tail call void @BtlScript_SetText(i32 noundef %20, i32 noundef %9) #6, !dbg !1185
  store i32 %15, ptr addrspace(271) %3, align 4, !dbg !1186
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 8, !dbg !1187
  store i32 600, ptr addrspace(271) %21, align 4, !dbg !1188
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4, !dbg !1189
  store i32 %9, ptr addrspace(271) %22, align 4, !dbg !1190
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 12, !dbg !1191
  store i32 %8, ptr addrspace(271) %23, align 4, !dbg !1192
  %24 = tail call i32 @BtlScript_GetVoiceFile(i32 noundef %9) #6, !dbg !1193
    #dbg_value(i32 %24, !1160, !DIExpression(), !1194)
    #dbg_value(i32 %15, !1163, !DIExpression(), !1194)
  tail call void @Voice_PlayDefault(i32 noundef %15, i32 noundef %24) #6, !dbg !1195
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 16, !dbg !1196
  store ptr addrspace(271) null, ptr addrspace(271) %25, align 4, !dbg !1197
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 20, !dbg !1198
  store i32 0, ptr addrspace(271) %26, align 4, !dbg !1199
  %27 = tail call i32 @BtlFacade_GetActiveMember(i32 noundef %8) #6, !dbg !1200
  %28 = icmp eq i32 %27, %6, !dbg !1202
  br i1 %28, label %29, label %71, !dbg !1203

29:                                               ; preds = %14
  %30 = tail call ptr @BtlScript_GetFile8Entry(i32 noundef %9) #6, !dbg !1204
  %31 = addrspacecast ptr %30 to ptr addrspace(271), !dbg !1206
  store ptr addrspace(271) %31, ptr addrspace(271) %25, align 4, !dbg !1207
  br label %71, !dbg !1208

32:                                               ; preds = %2
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 16, !dbg !1209
  %34 = load ptr addrspace(271), ptr addrspace(271) %33, align 4, !dbg !1209
  %35 = icmp eq ptr addrspace(271) %34, null, !dbg !1211
  br i1 %35, label %50, label %36, !dbg !1212

36:                                               ; preds = %32
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 20, !dbg !1213
  %38 = load i32, ptr addrspace(271) %37, align 4, !dbg !1213
  %39 = icmp eq i32 %38, 0, !dbg !1214
  br i1 %39, label %40, label %50, !dbg !1215

40:                                               ; preds = %36
  %41 = load i32, ptr addrspace(271) %3, align 4, !dbg !1216
  %42 = add nsw i32 %41, 4, !dbg !1217
  %43 = tail call i32 @Adx_GetStat(i32 noundef %42) #6, !dbg !1218
  %44 = icmp eq i32 %43, 3, !dbg !1219
  br i1 %44, label %45, label %50, !dbg !1220

45:                                               ; preds = %40
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 12, !dbg !1221
  %47 = load i32, ptr addrspace(271) %46, align 4, !dbg !1221
  %48 = load ptr addrspace(271), ptr addrspace(271) %33, align 4, !dbg !1223
  %49 = ptrtoint ptr addrspace(271) %48 to i32, !dbg !1224
  tail call void @BtlFacade_SetObjSubState14(i32 noundef %47, i32 noundef %49) #6, !dbg !1225
  store i32 1, ptr addrspace(271) %37, align 4, !dbg !1226
  br label %50, !dbg !1227

50:                                               ; preds = %45, %40, %36, %32
  %51 = load i32, ptr addrspace(271) %3, align 4, !dbg !1228
  %52 = tail call i32 @Voice_IsStopped(i32 noundef %51) #6, !dbg !1230
  %53 = icmp eq i32 %52, 0, !dbg !1231
  br i1 %53, label %71, label %54, !dbg !1232

54:                                               ; preds = %50
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 12, !dbg !1233
  %56 = load i32, ptr addrspace(271) %55, align 4, !dbg !1233
  tail call void @BtlFacade_EndObjSubState3(i32 noundef %56) #6, !dbg !1235
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 8, !dbg !1236
  %58 = load i32, ptr addrspace(271) %57, align 4, !dbg !1237
  %59 = add nsw i32 %58, -10, !dbg !1238
  store i32 %59, ptr addrspace(271) %57, align 4, !dbg !1239
  %60 = icmp slt i32 %58, 11, !dbg !1240
  br label %71, !dbg !1242

61:                                               ; preds = %2
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4, !dbg !1243
  %63 = load i32, ptr addrspace(271) %62, align 4, !dbg !1243
  tail call void @BtlScript_ClearText(i32 noundef %63) #6, !dbg !1244
  br label %71, !dbg !1245

64:                                               ; preds = %2
  %65 = tail call i32 @Gsc_IsCurrentBegun() #6, !dbg !1246
  %66 = icmp eq i32 %65, 0, !dbg !1248
  br i1 %66, label %71, label %67, !dbg !1249

67:                                               ; preds = %64
  %68 = load i32, ptr addrspace(271) %3, align 4, !dbg !1250
  tail call void @Voice_Stop(i32 noundef %68) #6, !dbg !1252
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 12, !dbg !1253
  %70 = load i32, ptr addrspace(271) %69, align 4, !dbg !1253
  tail call void @BtlFacade_EndObjSubState3(i32 noundef %70) #6, !dbg !1254
  br label %71, !dbg !1255

71:                                               ; preds = %54, %64, %67, %50, %14, %29, %2, %61
  %72 = phi i1 [ false, %2 ], [ %17, %29 ], [ %17, %14 ], [ true, %64 ], [ %60, %54 ], [ false, %50 ], [ false, %61 ], [ true, %67 ]
  %73 = zext i1 %72 to i32, !dbg !1164
    #dbg_value(i32 %73, !1159, !DIExpression(), !1164)
  ret i32 %73, !dbg !1256
}

; Function Attrs: noimplicitfloat
declare !dbg !1257 dso_local i32 @BtlFacade_GetActiveMember(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1258 dso_local void @BtlScript_SetText(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1259 dso_local ptr @BtlScript_GetFile8Entry(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1262 dso_local i32 @Adx_GetStat(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1263 dso_local void @BtlFacade_SetObjSubState14(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1264 dso_local void @BtlFacade_EndObjSubState3(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1265 dso_local void @BtlScript_ClearText(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlScriptCmd_Wait(i32 noundef %0, ptr noundef readnone captures(none) %1) local_unnamed_addr #0 !dbg !1266 {
    #dbg_value(i32 %0, !1268, !DIExpression(), !1271)
    #dbg_value(ptr %1, !1269, !DIExpression(), !1271)
    #dbg_value(i32 0, !1270, !DIExpression(), !1271)
  switch i32 %0, label %10 [
    i32 2, label %3
    i32 4, label %9
  ], !dbg !1272

3:                                                ; preds = %2
  %4 = tail call i32 @Gsc_GetCurrentTime() #6, !dbg !1273
  %5 = tail call float @Gsc_GetFloat() #6, !dbg !1276
  %6 = fmul float %5, 3.000000e+02, !dbg !1277
  %7 = fptosi float %6 to i32, !dbg !1278
  %8 = icmp slt i32 %4, %7, !dbg !1279
  br i1 %8, label %10, label %9, !dbg !1280

9:                                                ; preds = %3, %2
    #dbg_value(i32 1, !1270, !DIExpression(), !1271)
  br label %10, !dbg !1281

10:                                               ; preds = %3, %2, %9
  %11 = phi i32 [ 0, %2 ], [ 0, %3 ], [ 1, %9 ], !dbg !1271
    #dbg_value(i32 %11, !1270, !DIExpression(), !1271)
  ret i32 %11, !dbg !1282
}

; Function Attrs: noimplicitfloat
declare !dbg !1283 dso_local i32 @Gsc_GetCurrentTime() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlScriptCmd_WaitButton(i32 noundef %0, ptr noundef captures(none) %1) local_unnamed_addr #0 !dbg !1284 {
    #dbg_value(i32 %0, !1286, !DIExpression(), !1296)
    #dbg_value(ptr %1, !1287, !DIExpression(), !1296)
  %3 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !1297
    #dbg_value(ptr addrspace(271) %3, !1288, !DIExpression(), !1296)
    #dbg_value(i32 0, !1295, !DIExpression(), !1296)
  switch i32 %0, label %19 [
    i32 0, label %4
    i32 2, label %7
    i32 4, label %18
  ], !dbg !1298

4:                                                ; preds = %2
  %5 = tail call i32 @Gsc_GetInt() #6, !dbg !1299
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4, !dbg !1301
  store i32 %5, ptr addrspace(271) %6, align 4, !dbg !1302
  store i32 0, ptr addrspace(271) %3, align 4, !dbg !1303
  br label %19, !dbg !1304

7:                                                ; preds = %2
  %8 = load i32, ptr addrspace(271) %3, align 4, !dbg !1305
  %9 = icmp eq i32 %8, 0, !dbg !1307
  br i1 %9, label %10, label %19, !dbg !1308

10:                                               ; preds = %7
  %11 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !1309
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4, !dbg !1311
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !1311
  %14 = shl nuw i32 1, %13, !dbg !1312
  %15 = and i32 %14, %11, !dbg !1313
  %16 = icmp eq i32 %15, 0, !dbg !1314
  br i1 %16, label %19, label %17, !dbg !1315

17:                                               ; preds = %10
  store i32 1, ptr addrspace(271) %3, align 4, !dbg !1316
  br label %19, !dbg !1318

18:                                               ; preds = %2
    #dbg_value(i32 1, !1295, !DIExpression(), !1296)
  br label %19, !dbg !1319

19:                                               ; preds = %7, %17, %10, %2, %18, %4
  %20 = phi i32 [ 0, %2 ], [ 0, %4 ], [ 1, %18 ], [ 0, %17 ], [ 0, %10 ], [ 1, %7 ], !dbg !1296
    #dbg_value(i32 %20, !1295, !DIExpression(), !1296)
  ret i32 %20, !dbg !1320
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef i32 @BtlScriptCmd_SetStory(i32 noundef %0, ptr noundef readnone captures(none) %1) local_unnamed_addr #0 !dbg !1321 {
    #dbg_value(i32 %0, !1323, !DIExpression(), !1325)
    #dbg_value(ptr %1, !1324, !DIExpression(), !1325)
  %3 = and i32 %0, -5, !dbg !1326
  %4 = icmp eq i32 %3, 0, !dbg !1326
  br i1 %4, label %5, label %7, !dbg !1326

5:                                                ; preds = %2
  %6 = tail call i32 @Gsc_GetInt() #6, !dbg !1328
  tail call void @BtlScript_SetStory(i32 noundef %6) #6, !dbg !1330
  br label %7, !dbg !1331

7:                                                ; preds = %2, %5
  ret i32 1, !dbg !1332
}

; Function Attrs: noimplicitfloat
declare !dbg !1333 dso_local void @BtlScript_SetStory(i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @BtlScriptCmd_Nop3(i32 noundef %0, ptr noundef readnone captures(none) %1) local_unnamed_addr #3 !dbg !1334 {
    #dbg_value(i32 %0, !1336, !DIExpression(), !1338)
    #dbg_value(ptr %1, !1337, !DIExpression(), !1338)
  ret i32 1, !dbg !1339
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef i32 @BtlScriptCmd_EndEvent(i32 noundef %0, ptr noundef readnone captures(none) %1) local_unnamed_addr #0 !dbg !1340 {
    #dbg_value(i32 %0, !1342, !DIExpression(), !1345)
    #dbg_value(ptr %1, !1343, !DIExpression(), !1345)
  %3 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gBtlScript, i64 388), align 4, !dbg !1346
    #dbg_value(ptr addrspace(271) %3, !1344, !DIExpression(), !1345)
  %4 = and i32 %0, -5, !dbg !1347
  %5 = icmp eq i32 %4, 0, !dbg !1347
  br i1 %5, label %6, label %16, !dbg !1347

6:                                                ; preds = %2
  %7 = icmp eq ptr addrspace(271) %3, null, !dbg !1349
  br i1 %7, label %15, label %8, !dbg !1352

8:                                                ; preds = %6
  %9 = load i8, ptr addrspace(271) %3, align 1, !dbg !1353
  %10 = and i8 %9, 14, !dbg !1354
  %11 = icmp eq i8 %10, 0, !dbg !1354
  %12 = and i8 %9, 16
  %13 = icmp eq i8 %12, 0
  %14 = or i1 %11, %13, !dbg !1355
  br i1 %14, label %15, label %16, !dbg !1355

15:                                               ; preds = %8, %6
  tail call void @BtlFacade_StopCharMotion(i32 noundef 0) #6, !dbg !1356
  tail call void @BtlFacade_StopCharMotion(i32 noundef 1) #6, !dbg !1358
  tail call void @BtlFacade_ClearFixedCamera() #6, !dbg !1359
  br label %16, !dbg !1360

16:                                               ; preds = %8, %15, %2
  ret i32 1, !dbg !1361
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef i32 @BtlScriptCmd_BeginScene(i32 noundef %0, ptr noundef readnone captures(none) %1) local_unnamed_addr #0 !dbg !1362 {
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !1371
    #dbg_assign(i1 poison, !1366, !DIExpression(), !1371, ptr %3, !DIExpression(), !1372)
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !1373
    #dbg_assign(i1 poison, !1367, !DIExpression(), !1373, ptr %4, !DIExpression(), !1372)
  %5 = alloca %struct.Vec4, align 4, !DIAssignID !1374
    #dbg_assign(i1 poison, !1368, !DIExpression(), !1374, ptr %5, !DIExpression(), !1372)
  %6 = alloca %struct.Vec4, align 4, !DIAssignID !1375
    #dbg_assign(i1 poison, !1369, !DIExpression(), !1375, ptr %6, !DIExpression(), !1372)
    #dbg_value(i32 %0, !1364, !DIExpression(), !1372)
    #dbg_value(ptr %1, !1365, !DIExpression(), !1372)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #5, !dbg !1376
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #5, !dbg !1377
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #5, !dbg !1378
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #5, !dbg !1379
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), !1370, !DIExpression(), !1372)
  %7 = and i32 %0, -5, !dbg !1380
  %8 = icmp eq i32 %7, 0, !dbg !1380
  br i1 %8, label %9, label %20, !dbg !1380

9:                                                ; preds = %2
  %10 = load ptr addrspace(271), ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 388), align 4, !dbg !1382
  %11 = icmp eq ptr addrspace(271) %10, null, !dbg !1385
  br i1 %11, label %19, label %12, !dbg !1386

12:                                               ; preds = %9
  %13 = load i8, ptr addrspace(271) %10, align 1, !dbg !1387
  %14 = and i8 %13, 16, !dbg !1388
  %15 = icmp eq i8 %14, 0, !dbg !1388
  br i1 %15, label %20, label %16, !dbg !1389

16:                                               ; preds = %12
  tail call void @BtlFacade_BeginInterrupt() #6, !dbg !1390
  tail call void @BtlScene_Reset(i32 noundef 2) #6, !dbg !1392
  tail call void @BtlScene_Reset(i32 noundef 3) #6, !dbg !1393
  call void @BtlStage_GetStartPlace(i32 noundef 0, ptr noundef nonnull %3, ptr noundef nonnull %5, i32 noundef 0) #6, !dbg !1394
  call void @BtlStage_GetStartPlace(i32 noundef 1, ptr noundef nonnull %4, ptr noundef nonnull %6, i32 noundef 0) #6, !dbg !1395
  call void @BtlFacade_SetCharPos(i32 noundef 0, ptr noundef nonnull %3) #6, !dbg !1396
  call void @BtlFacade_SetCharRot(i32 noundef 0, ptr noundef nonnull %5) #6, !dbg !1397
  call void @BtlFacade_SetCharPos(i32 noundef 1, ptr noundef nonnull %4) #6, !dbg !1398
  call void @BtlFacade_SetCharRot(i32 noundef 1, ptr noundef nonnull %6) #6, !dbg !1399
  call void @BtlFacade_PlayCharMotion(i32 noundef 0, i32 noundef 0, i32 noundef 1, float noundef 0.000000e+00) #6, !dbg !1400
  call void @BtlFacade_PlayCharMotion(i32 noundef 1, i32 noundef 0, i32 noundef 1, float noundef 0.000000e+00) #6, !dbg !1401
  %17 = load ptr addrspace(271), ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 388), align 4, !dbg !1402
  %18 = icmp eq ptr addrspace(271) %17, null, !dbg !1404
  br i1 %18, label %19, label %20, !dbg !1405

19:                                               ; preds = %9, %16
  call void @BtlStage_GetStartPlace(i32 noundef 0, ptr noundef nonnull %3, ptr noundef nonnull %5, i32 noundef 0) #6, !dbg !1406
  call void @BtlStage_GetStartPlace(i32 noundef 1, ptr noundef nonnull %4, ptr noundef nonnull %6, i32 noundef 0) #6, !dbg !1408
  call void @BtlFacade_SetCharPos(i32 noundef 0, ptr noundef nonnull %3) #6, !dbg !1409
  call void @BtlFacade_SetCharRot(i32 noundef 0, ptr noundef nonnull %5) #6, !dbg !1410
  call void @BtlFacade_SetCharPos(i32 noundef 1, ptr noundef nonnull %4) #6, !dbg !1411
  call void @BtlFacade_SetCharRot(i32 noundef 1, ptr noundef nonnull %6) #6, !dbg !1412
  call void @BtlFacade_PlayCharMotion(i32 noundef 0, i32 noundef 0, i32 noundef 1, float noundef 0.000000e+00) #6, !dbg !1413
  call void @BtlFacade_PlayCharMotion(i32 noundef 1, i32 noundef 0, i32 noundef 1, float noundef 0.000000e+00) #6, !dbg !1414
  br label %20, !dbg !1415

20:                                               ; preds = %12, %16, %19, %2
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #5, !dbg !1416
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #5, !dbg !1416
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #5, !dbg !1416
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #5, !dbg !1416
  ret i32 1, !dbg !1417
}

; Function Attrs: noimplicitfloat
declare !dbg !1418 dso_local void @BtlFacade_BeginInterrupt() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1419 dso_local void @BtlScene_Reset(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1421 dso_local void @BtlStage_GetStartPlace(i32 noundef, ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef i32 @BtlScriptCmd_EndScene(i32 noundef %0, ptr noundef readnone captures(none) %1) local_unnamed_addr #0 !dbg !1424 {
    #dbg_value(i32 %0, !1426, !DIExpression(), !1429)
    #dbg_value(ptr %1, !1427, !DIExpression(), !1429)
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), !1428, !DIExpression(), !1429)
  %3 = and i32 %0, -5, !dbg !1430
  %4 = icmp eq i32 %3, 0, !dbg !1430
  br i1 %4, label %5, label %18, !dbg !1430

5:                                                ; preds = %2
  %6 = load ptr addrspace(271), ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 388), align 4, !dbg !1432
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !1435
  br i1 %7, label %16, label %8, !dbg !1436

8:                                                ; preds = %5
  %9 = load i8, ptr addrspace(271) %6, align 1, !dbg !1437
  %10 = and i8 %9, 16, !dbg !1438
  %11 = icmp eq i8 %10, 0, !dbg !1438
  br i1 %11, label %18, label %12, !dbg !1439

12:                                               ; preds = %8
  tail call void @BtlFacade_SetCtrlFF(i32 noundef 0) #6, !dbg !1440
  tail call void @BtlFacade_SetCtrlFF(i32 noundef 1) #6, !dbg !1442
  tail call void @BtlFacade_ClearCtrl101(i32 noundef 0) #6, !dbg !1443
  tail call void @BtlFacade_ClearCtrl101(i32 noundef 1) #6, !dbg !1444
  %13 = tail call i32 @BtlFacade_ShakeCamera(float noundef 0.000000e+00) #6, !dbg !1445
  tail call void @BtlFacade_EndInterrupt() #6, !dbg !1446
  %14 = load ptr addrspace(271), ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 388), align 4, !dbg !1447
  %15 = icmp eq ptr addrspace(271) %14, null, !dbg !1449
  br i1 %15, label %16, label %18, !dbg !1450

16:                                               ; preds = %5, %12
  tail call void @BtlFacade_SetCtrlFF(i32 noundef 0) #6, !dbg !1451
  tail call void @BtlFacade_SetCtrlFF(i32 noundef 1) #6, !dbg !1453
  tail call void @BtlFacade_ClearCtrl101(i32 noundef 0) #6, !dbg !1454
  tail call void @BtlFacade_ClearCtrl101(i32 noundef 1) #6, !dbg !1455
  %17 = tail call i32 @BtlFacade_ShakeCamera(float noundef 0.000000e+00) #6, !dbg !1456
  br label %18, !dbg !1457

18:                                               ; preds = %8, %12, %16, %2
  ret i32 1, !dbg !1458
}

; Function Attrs: noimplicitfloat
declare !dbg !1459 dso_local void @BtlFacade_EndInterrupt() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef i32 @BtlScriptCmd_Battle(i32 noundef %0, ptr noundef readnone captures(none) %1) local_unnamed_addr #0 !dbg !1460 {
    #dbg_value(i32 %0, !1462, !DIExpression(), !1469)
    #dbg_value(ptr %1, !1463, !DIExpression(), !1469)
  %3 = and i32 %0, -5, !dbg !1470
  %4 = icmp eq i32 %3, 0, !dbg !1470
  br i1 %4, label %5, label %38, !dbg !1470

5:                                                ; preds = %2
  tail call void @BtlFacade_BeginWait() #6, !dbg !1471
  %6 = tail call i32 @Gsc_GetInt() #6, !dbg !1472
    #dbg_value(i32 %6, !1464, !DIExpression(), !1473)
  %7 = tail call i32 @Gsc_GetInt() #6, !dbg !1474
    #dbg_value(i32 %7, !1467, !DIExpression(), !1473)
  %8 = lshr i32 %6, 15, !dbg !1475
  %9 = and i32 %8, 1, !dbg !1476
    #dbg_value(i32 %9, !1468, !DIExpression(), !1473)
  %10 = and i32 %6, 4095, !dbg !1477
  switch i32 %10, label %36 [
    i32 29, label %35
    i32 1, label %11
    i32 2, label %13
    i32 3, label %15
    i32 4, label %16
    i32 5, label %17
    i32 6, label %17
    i32 7, label %17
    i32 8, label %18
    i32 9, label %19
    i32 10, label %20
    i32 11, label %21
    i32 12, label %22
    i32 28, label %34
    i32 27, label %33
    i32 26, label %32
    i32 16, label %23
    i32 17, label %24
    i32 18, label %25
    i32 19, label %26
    i32 20, label %27
    i32 21, label %28
    i32 22, label %28
    i32 23, label %29
    i32 24, label %30
    i32 25, label %31
  ], !dbg !1478

11:                                               ; preds = %5
  %12 = tail call i32 @BtlFacade_CallSeqExtra() #6, !dbg !1479
  br label %36, !dbg !1481

13:                                               ; preds = %5
  %14 = tail call i32 @BtlFacade_CallSeqExtra2() #6, !dbg !1482
  br label %36, !dbg !1483

15:                                               ; preds = %5
  tail call void @BtlFacade_RequestStageChange() #6, !dbg !1484
  br label %36, !dbg !1485

16:                                               ; preds = %5
  tail call void @BtlFacade_ForceBoth110() #6, !dbg !1486
  br label %36, !dbg !1487

17:                                               ; preds = %5, %5, %5
  tail call void @BtlFacade_ForceBoth111() #6, !dbg !1488
  br label %36, !dbg !1489

18:                                               ; preds = %5
  tail call void @BtlFacade_ForceActions(i32 noundef 2, i32 noundef 2) #6, !dbg !1490
  br label %36, !dbg !1491

19:                                               ; preds = %5
  tail call void @BtlFacade_ForceActions(i32 noundef 2, i32 noundef 3) #6, !dbg !1492
  br label %36, !dbg !1493

20:                                               ; preds = %5
  tail call void @BtlFacade_ForceActions(i32 noundef 3, i32 noundef 2) #6, !dbg !1494
  br label %36, !dbg !1495

21:                                               ; preds = %5
  tail call void @BtlFacade_ForceActions(i32 noundef 3, i32 noundef 3) #6, !dbg !1496
  br label %36, !dbg !1497

22:                                               ; preds = %5
  tail call void @BtlFacade_ForceActions(i32 noundef 4, i32 noundef 4) #6, !dbg !1498
  br label %36, !dbg !1499

23:                                               ; preds = %5
  tail call void @BtlFacade_ChangeMember(i32 noundef %9, i32 noundef 0) #6, !dbg !1500
  br label %36, !dbg !1501

24:                                               ; preds = %5
  tail call void @BtlFacade_ChangeMember(i32 noundef %9, i32 noundef 1) #6, !dbg !1502
  br label %36, !dbg !1503

25:                                               ; preds = %5
  tail call void @BtlFacade_ChangeMember(i32 noundef %9, i32 noundef 2) #6, !dbg !1504
  br label %36, !dbg !1505

26:                                               ; preds = %5
  tail call void @BtlFacade_ChangeMember(i32 noundef %9, i32 noundef 3) #6, !dbg !1506
  br label %36, !dbg !1507

27:                                               ; preds = %5
  tail call void @BtlFacade_ChangeMember(i32 noundef %9, i32 noundef 4) #6, !dbg !1508
  br label %36, !dbg !1509

28:                                               ; preds = %5, %5
  tail call void @BtlFacade_Transform(i32 noundef %9, i32 noundef %7) #6, !dbg !1510
  br label %36, !dbg !1511

29:                                               ; preds = %5
  tail call void @BtlFacade_Fuse(i32 noundef %9, i32 noundef %7) #6, !dbg !1512
  br label %36, !dbg !1513

30:                                               ; preds = %5
  tail call void @BtlFacade_SetMaxPower(i32 noundef %9, i32 noundef 1) #6, !dbg !1514
  br label %36, !dbg !1515

31:                                               ; preds = %5
  tail call void @BtlFacade_ForceAction01(i32 noundef %9, i32 noundef 0) #6, !dbg !1516
  br label %36, !dbg !1517

32:                                               ; preds = %5
  tail call void @BtlFacade_ForceAction01(i32 noundef %9, i32 noundef 1) #6, !dbg !1518
  br label %36, !dbg !1519

33:                                               ; preds = %5
  tail call void @BtlFacade_ForceAction23(i32 noundef %9, i32 noundef 0) #6, !dbg !1520
  br label %36, !dbg !1521

34:                                               ; preds = %5
  tail call void @BtlFacade_ForceAction23(i32 noundef %9, i32 noundef 1) #6, !dbg !1522
  br label %36, !dbg !1523

35:                                               ; preds = %5
  tail call void @BtlFacade_ForceAction4(i32 noundef %9) #6, !dbg !1524
  br label %36, !dbg !1525

36:                                               ; preds = %5, %35, %34, %33, %32, %31, %30, %29, %28, %27, %26, %25, %24, %23, %22, %21, %20, %19, %18, %17, %16, %15, %13, %11
  %37 = tail call i32 @BtlFacade_ResetSubClock() #6, !dbg !1526
  br label %38, !dbg !1527

38:                                               ; preds = %2, %36
  ret i32 1, !dbg !1528
}

; Function Attrs: noimplicitfloat
declare !dbg !1529 dso_local void @BtlFacade_BeginWait() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1530 dso_local i32 @BtlFacade_CallSeqExtra() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1531 dso_local i32 @BtlFacade_CallSeqExtra2() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1532 dso_local void @BtlFacade_RequestStageChange() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1533 dso_local void @BtlFacade_ForceBoth110() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1534 dso_local void @BtlFacade_ForceBoth111() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1535 dso_local void @BtlFacade_ForceActions(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1536 dso_local void @BtlFacade_ChangeMember(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1537 dso_local void @BtlFacade_Transform(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1538 dso_local void @BtlFacade_Fuse(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1539 dso_local void @BtlFacade_SetMaxPower(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1540 dso_local void @BtlFacade_ForceAction01(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1541 dso_local void @BtlFacade_ForceAction23(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1542 dso_local void @BtlFacade_ForceAction4(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1543 dso_local i32 @BtlFacade_ResetSubClock() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlScriptCmd_SetResult(i32 noundef %0, ptr noundef captures(none) %1) local_unnamed_addr #0 !dbg !1544 {
    #dbg_value(i32 %0, !1546, !DIExpression(), !1551)
    #dbg_value(ptr %1, !1547, !DIExpression(), !1551)
  %3 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !1552
    #dbg_value(ptr addrspace(271) %3, !1548, !DIExpression(), !1551)
    #dbg_value(i32 0, !1549, !DIExpression(), !1551)
  switch i32 %0, label %16 [
    i32 0, label %4
    i32 4, label %4
    i32 2, label %8
  ], !dbg !1553

4:                                                ; preds = %2, %2
  store i32 0, ptr addrspace(271) %3, align 4, !dbg !1554
  %5 = tail call i32 @Gsc_GetInt() #6, !dbg !1556
    #dbg_value(i32 %5, !1550, !DIExpression(), !1551)
  %6 = icmp sgt i32 %5, -1, !dbg !1557
  br i1 %6, label %7, label %16, !dbg !1559

7:                                                ; preds = %4
  tail call void @BtlFacade_SetResult(i32 noundef %5) #6, !dbg !1560
  br label %16, !dbg !1562

8:                                                ; preds = %2
  %9 = tail call i32 @BtlFacade_IsNotFinished() #6, !dbg !1563
  %10 = icmp eq i32 %9, 0, !dbg !1565
  br i1 %10, label %16, label %11, !dbg !1566

11:                                               ; preds = %8
  %12 = load i32, ptr addrspace(271) %3, align 4, !dbg !1567
  %13 = icmp sgt i32 %12, 0, !dbg !1569
  %14 = zext i1 %13 to i32, !dbg !1570
    #dbg_value(i32 %14, !1549, !DIExpression(), !1551)
  %15 = add nsw i32 %12, 1, !dbg !1571
  store i32 %15, ptr addrspace(271) %3, align 4, !dbg !1572
  br label %16, !dbg !1573

16:                                               ; preds = %4, %8, %11, %7, %2
  %17 = phi i32 [ 0, %2 ], [ 0, %7 ], [ 0, %8 ], [ %14, %11 ], [ 1, %4 ], !dbg !1551
    #dbg_value(i32 %17, !1549, !DIExpression(), !1551)
  ret i32 %17, !dbg !1574
}

; Function Attrs: noimplicitfloat
declare !dbg !1575 dso_local void @BtlFacade_SetResult(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1576 dso_local i32 @BtlFacade_IsNotFinished() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef i32 @BtlScriptCmd_SetTriggers(i32 noundef %0, ptr noundef readnone captures(none) %1) local_unnamed_addr #0 !dbg !1577 {
    #dbg_value(i32 %0, !1579, !DIExpression(), !1599)
    #dbg_value(ptr %1, !1580, !DIExpression(), !1599)
  %3 = and i32 %0, -5, !dbg !1600
  %4 = icmp eq i32 %3, 0, !dbg !1600
  br i1 %4, label %5, label %25, !dbg !1600

5:                                                ; preds = %2
  tail call void @BtlScript_ResetView() #6, !dbg !1601
    #dbg_value(i32 0, !1581, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1602)
    #dbg_value(i32 0, !1585, !DIExpression(), !1603)
    #dbg_value(i32 97, !1587, !DIExpression(), !1603)
  %6 = tail call i32 @Gsc_FindOptionN(i8 noundef 97, i32 noundef 0) #6, !dbg !1604
  %7 = icmp eq i32 %6, 0, !dbg !1605
  br i1 %7, label %8, label %11, !dbg !1606

8:                                                ; preds = %11, %5
    #dbg_value(i32 0, !1581, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1602)
    #dbg_value(i32 0, !1592, !DIExpression(), !1607)
    #dbg_value(i32 118, !1594, !DIExpression(), !1607)
  %9 = tail call i32 @Gsc_FindOptionN(i8 noundef 118, i32 noundef 0) #6, !dbg !1608
  %10 = icmp eq i32 %9, 0, !dbg !1609
  br i1 %10, label %25, label %18, !dbg !1610

11:                                               ; preds = %5, %11
  %12 = phi i32 [ %13, %11 ], [ 0, %5 ]
    #dbg_value(i32 %12, !1581, !DIExpression(), !1602)
  %13 = add nuw nsw i32 %12, 1, !dbg !1611
    #dbg_value(i32 %13, !1581, !DIExpression(), !1602)
  %14 = tail call i32 @Gsc_GetInt() #6, !dbg !1612
    #dbg_value(i32 %14, !1584, !DIExpression(), !1602)
  %15 = tail call i32 @Gsc_GetInt() #6, !dbg !1613
    #dbg_value(i32 %15, !1588, !DIExpression(), !1614)
    #dbg_value(i32 %14, !1591, !DIExpression(), !1614)
  tail call void @BtlScript_AddEvent(i32 noundef %14, i32 noundef %15) #6, !dbg !1615
    #dbg_value(i32 %13, !1581, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1602)
    #dbg_value(i32 %13, !1585, !DIExpression(), !1603)
    #dbg_value(i32 97, !1587, !DIExpression(), !1603)
  %16 = tail call i32 @Gsc_FindOptionN(i8 noundef 97, i32 noundef %13) #6, !dbg !1604
  %17 = icmp eq i32 %16, 0, !dbg !1616
  br i1 %17, label %8, label %11, !dbg !1617, !llvm.loop !1618

18:                                               ; preds = %8, %18
  %19 = phi i32 [ %20, %18 ], [ 0, %8 ]
    #dbg_value(i32 %19, !1581, !DIExpression(), !1602)
  %20 = add nuw nsw i32 %19, 1, !dbg !1621
    #dbg_value(i32 %20, !1581, !DIExpression(), !1602)
  %21 = tail call i32 @Gsc_GetInt() #6, !dbg !1622
    #dbg_value(i32 %21, !1584, !DIExpression(), !1602)
  %22 = tail call i32 @Gsc_GetInt() #6, !dbg !1623
    #dbg_value(i32 %22, !1595, !DIExpression(), !1624)
    #dbg_value(i32 %21, !1598, !DIExpression(), !1624)
  tail call void @BtlScript_AddLine(i32 noundef %21, i32 noundef %22, i32 noundef 1) #6, !dbg !1625
    #dbg_value(i32 %20, !1581, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1602)
    #dbg_value(i32 %20, !1592, !DIExpression(), !1607)
    #dbg_value(i32 118, !1594, !DIExpression(), !1607)
  %23 = tail call i32 @Gsc_FindOptionN(i8 noundef 118, i32 noundef %20) #6, !dbg !1608
  %24 = icmp eq i32 %23, 0, !dbg !1626
  br i1 %24, label %25, label %18, !dbg !1627, !llvm.loop !1628

25:                                               ; preds = %18, %8, %2
  ret i32 1, !dbg !1631
}

; Function Attrs: noimplicitfloat
declare !dbg !1632 dso_local void @BtlScript_ResetView() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1633 dso_local void @BtlScript_AddEvent(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1634 dso_local void @BtlScript_AddLine(i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef i32 @BtlScriptCmd_SetRule(i32 noundef %0, ptr noundef readnone captures(none) %1) local_unnamed_addr #0 !dbg !1637 {
    #dbg_value(i32 %0, !1639, !DIExpression(), !1648)
    #dbg_value(ptr %1, !1640, !DIExpression(), !1648)
  %3 = and i32 %0, -5, !dbg !1649
  %4 = icmp eq i32 %3, 0, !dbg !1649
  br i1 %4, label %5, label %11, !dbg !1649

5:                                                ; preds = %2
  %6 = tail call i32 @Gsc_GetInt() #6, !dbg !1650
    #dbg_value(i32 %6, !1641, !DIExpression(), !1651)
  %7 = tail call i32 @Gsc_GetInt() #6, !dbg !1652
    #dbg_value(i32 %7, !1644, !DIExpression(), !1651)
  %8 = tail call i32 @Gsc_GetInt() #6, !dbg !1653
    #dbg_value(i32 %8, !1645, !DIExpression(), !1651)
  %9 = tail call i32 @Gsc_GetInt() #6, !dbg !1654
    #dbg_value(i32 %9, !1646, !DIExpression(), !1651)
  %10 = tail call i32 @Gsc_GetInt() #6, !dbg !1655
    #dbg_value(i32 %10, !1647, !DIExpression(), !1651)
  tail call void @Battle_ClearWork() #6, !dbg !1656
  tail call void @BattleSetup_SetRule(i32 noundef 0, i32 noundef 1, i32 noundef %7, i32 noundef %8, i32 noundef %9, i32 noundef %6, i32 noundef %10) #6, !dbg !1657
  br label %11, !dbg !1658

11:                                               ; preds = %2, %5
  ret i32 1, !dbg !1659
}

; Function Attrs: noimplicitfloat
declare !dbg !1660 dso_local void @Battle_ClearWork() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1662 dso_local void @BattleSetup_SetRule(i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef i32 @BtlScriptCmd_SetSide(i32 noundef %0, ptr noundef readnone captures(none) %1) local_unnamed_addr #0 !dbg !1666 {
    #dbg_value(i32 %0, !1668, !DIExpression(), !1674)
    #dbg_value(ptr %1, !1669, !DIExpression(), !1674)
  %3 = and i32 %0, -5, !dbg !1675
  %4 = icmp eq i32 %3, 0, !dbg !1675
  br i1 %4, label %5, label %10, !dbg !1675

5:                                                ; preds = %2
  %6 = tail call i32 @Gsc_GetInt() #6, !dbg !1676
    #dbg_value(i32 %6, !1670, !DIExpression(), !1677)
  %7 = tail call i32 @Gsc_GetInt() #6, !dbg !1678
    #dbg_value(i32 %7, !1673, !DIExpression(), !1677)
  %8 = icmp eq i32 %6, 0, !dbg !1679
  %9 = select i1 %8, i32 0, i32 2, !dbg !1680
  tail call void @BattleSetup_SetSide(i32 noundef %6, i32 noundef %9, i32 noundef 0, i32 noundef %7, i32 noundef 0, i32 noundef 0, i32 noundef 0, ptr noundef null) #6, !dbg !1681
  br label %10, !dbg !1682

10:                                               ; preds = %2, %5
  ret i32 1, !dbg !1683
}

; Function Attrs: noimplicitfloat
declare !dbg !1684 dso_local void @BattleSetup_SetSide(i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef i32 @BtlScriptCmd_SetMember(i32 noundef %0, ptr noundef readnone captures(none) %1) local_unnamed_addr #0 !dbg !1696 {
  %3 = alloca %struct.BtlScriptCmdItems, align 4, !DIAssignID !1713
    #dbg_assign(i1 poison, !1700, !DIExpression(), !1713, ptr %3, !DIExpression(), !1714)
    #dbg_value(i32 %0, !1698, !DIExpression(), !1714)
    #dbg_value(ptr %1, !1699, !DIExpression(), !1714)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #5, !dbg !1715
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), !1701, !DIExpression(), !1714)
  %4 = and i32 %0, -5, !dbg !1716
  %5 = icmp eq i32 %4, 0, !dbg !1716
  br i1 %5, label %6, label %45, !dbg !1716

6:                                                ; preds = %2
  %7 = tail call i32 @Gsc_GetInt() #6, !dbg !1717
    #dbg_value(i32 %7, !1702, !DIExpression(), !1718)
  %8 = and i32 %7, 4095, !dbg !1719
    #dbg_value(i32 %8, !1705, !DIExpression(), !1718)
  %9 = lshr i32 %7, 15, !dbg !1720
  %10 = and i32 %9, 1, !dbg !1721
    #dbg_value(i32 %10, !1706, !DIExpression(), !1718)
  %11 = tail call i32 @Gsc_GetInt() #6, !dbg !1722
    #dbg_value(i32 %11, !1707, !DIExpression(), !1718)
  %12 = tail call i32 @Gsc_GetInt() #6, !dbg !1723
    #dbg_value(i32 %12, !1708, !DIExpression(), !1718)
  %13 = tail call i32 @Gsc_GetInt() #6, !dbg !1724
    #dbg_value(i32 %13, !1709, !DIExpression(), !1718)
  %14 = tail call i32 @Gsc_GetInt() #6, !dbg !1725
    #dbg_value(i32 %14, !1710, !DIExpression(), !1718)
  %15 = tail call i32 @Gsc_GetInt() #6, !dbg !1726
    #dbg_value(i32 %15, !1711, !DIExpression(), !1718)
  %16 = tail call i32 @Gsc_GetInt() #6, !dbg !1727
    #dbg_value(i32 %16, !1712, !DIExpression(), !1718)
  %17 = tail call i32 @Gsc_GetInt() #6, !dbg !1728
  store i32 %17, ptr %3, align 4, !dbg !1729, !DIAssignID !1730
    #dbg_assign(i32 %17, !1700, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1730, ptr %3, !DIExpression(), !1714)
  %18 = tail call i32 @Gsc_GetInt() #6, !dbg !1731
  %19 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !1732
  store i32 %18, ptr %19, align 4, !dbg !1733, !DIAssignID !1734
    #dbg_assign(i32 %18, !1700, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1734, ptr %19, !DIExpression(), !1714)
  %20 = tail call i32 @Gsc_GetInt() #6, !dbg !1735
  %21 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !1736
  store i32 %20, ptr %21, align 4, !dbg !1737, !DIAssignID !1738
    #dbg_assign(i32 %20, !1700, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1738, ptr %21, !DIExpression(), !1714)
  %22 = tail call i32 @Gsc_GetInt() #6, !dbg !1739
  %23 = getelementptr inbounds nuw i8, ptr %3, i64 12, !dbg !1740
  store i32 %22, ptr %23, align 4, !dbg !1741, !DIAssignID !1742
    #dbg_assign(i32 %22, !1700, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1742, ptr %23, !DIExpression(), !1714)
  %24 = tail call i32 @Gsc_GetInt() #6, !dbg !1743
  %25 = getelementptr inbounds nuw i8, ptr %3, i64 16, !dbg !1744
  store i32 %24, ptr %25, align 4, !dbg !1745, !DIAssignID !1746
    #dbg_assign(i32 %24, !1700, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !1746, ptr %25, !DIExpression(), !1714)
  %26 = tail call i32 @Gsc_GetInt() #6, !dbg !1747
  %27 = getelementptr inbounds nuw i8, ptr %3, i64 20, !dbg !1748
  store i32 %26, ptr %27, align 4, !dbg !1749, !DIAssignID !1750
    #dbg_assign(i32 %26, !1700, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !1750, ptr %27, !DIExpression(), !1714)
  %28 = tail call i32 @Gsc_GetInt() #6, !dbg !1751
  %29 = getelementptr inbounds nuw i8, ptr %3, i64 24, !dbg !1752
  store i32 %28, ptr %29, align 4, !dbg !1753, !DIAssignID !1754
    #dbg_assign(i32 %28, !1700, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !1754, ptr %29, !DIExpression(), !1714)
  %30 = getelementptr inbounds nuw i8, ptr %3, i64 28, !dbg !1755
  store i32 %15, ptr %30, align 4, !dbg !1756, !DIAssignID !1757
    #dbg_assign(i32 %15, !1700, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !1757, ptr %30, !DIExpression(), !1714)
  %31 = icmp sgt i32 %11, -1, !dbg !1758
  br i1 %31, label %32, label %45, !dbg !1760

32:                                               ; preds = %6
  %33 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !1761
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 60, !dbg !1763
  %35 = load i32, ptr addrspace(271) %34, align 4, !dbg !1764
  switch i32 %35, label %40 [
    i32 1, label %36
    i32 2, label %38
  ], !dbg !1765

36:                                               ; preds = %32
  %37 = add nsw i32 %14, 6, !dbg !1766
    #dbg_value(i32 %37, !1710, !DIExpression(), !1718)
  br label %40, !dbg !1768

38:                                               ; preds = %32
  %39 = add nsw i32 %14, 9, !dbg !1769
    #dbg_value(i32 %39, !1710, !DIExpression(), !1718)
  br label %40, !dbg !1770

40:                                               ; preds = %32, %38, %36
  %41 = phi i32 [ %14, %32 ], [ %37, %36 ], [ %39, %38 ], !dbg !1718
    #dbg_value(i32 %41, !1710, !DIExpression(), !1718)
  %42 = sitofp i32 %16 to float, !dbg !1771
  call void @BattleSetup_SetMemberByItemIds(i32 noundef %10, i32 noundef %8, i32 noundef %11, i32 noundef %12, i32 noundef %13, i32 noundef %41, float noundef %42, ptr noundef nonnull %3) #6, !dbg !1772
  %43 = getelementptr inbounds nuw [5 x %struct.BtlScriptCmdItems], ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 12), i32 %10, !dbg !1773
  %44 = getelementptr inbounds nuw %struct.BtlScriptCmdItems, ptr addrspace(271) %43, i32 %8, !dbg !1773
  %p32fix.2 = addrspacecast ptr addrspace(271) %44 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(32) %p32fix.2, ptr noundef nonnull align 4 dereferenceable(32) %3, i64 32, i1 false), !dbg !1774
  br label %45, !dbg !1775

45:                                               ; preds = %6, %40, %2
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #5, !dbg !1776
  ret i32 1, !dbg !1777
}

; Function Attrs: noimplicitfloat
declare !dbg !1778 dso_local void @BattleSetup_SetMemberByItemIds(i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, float noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef i32 @BtlScriptCmd_SetStatus0(i32 noundef %0, ptr noundef readnone captures(none) %1) local_unnamed_addr #0 !dbg !1782 {
    #dbg_value(i32 %0, !1784, !DIExpression(), !1808)
    #dbg_value(ptr %1, !1785, !DIExpression(), !1808)
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), !1786, !DIExpression(), !1808)
  %3 = and i32 %0, -5, !dbg !1809
  %4 = icmp eq i32 %3, 0, !dbg !1809
  br i1 %4, label %5, label %101, !dbg !1809

5:                                                ; preds = %2
  %6 = tail call i32 @BtlFacade_GetActiveMember(i32 noundef 0) #6, !dbg !1810
    #dbg_value(i32 %6, !1787, !DIExpression(), !1811)
  %7 = tail call i32 @Gsc_FindOption(i8 noundef 67) #6, !dbg !1812
  %8 = icmp eq i32 %7, 0, !dbg !1814
  br i1 %8, label %11, label %9, !dbg !1815

9:                                                ; preds = %5
  %10 = tail call i32 @Gsc_GetInt() #6, !dbg !1816
    #dbg_value(i32 %10, !1787, !DIExpression(), !1811)
  br label %11, !dbg !1818

11:                                               ; preds = %9, %5
  %12 = phi i32 [ %10, %9 ], [ %6, %5 ], !dbg !1811
    #dbg_value(i32 %12, !1787, !DIExpression(), !1811)
  %13 = tail call i32 @Gsc_FindOption(i8 noundef 104) #6, !dbg !1819
  %14 = icmp eq i32 %13, 0, !dbg !1821
  br i1 %14, label %23, label %15, !dbg !1822

15:                                               ; preds = %11
  %16 = tail call i32 @Gsc_GetInt() #6, !dbg !1823
    #dbg_value(i32 %16, !1790, !DIExpression(), !1811)
  %17 = icmp sgt i32 %16, 0, !dbg !1825
  br i1 %17, label %18, label %20, !dbg !1827

18:                                               ; preds = %15
  %19 = uitofp nneg i32 %16 to float, !dbg !1828
  tail call void @BtlFacade_RaiseHp(i32 noundef 0, i32 noundef %12, float noundef %19) #6, !dbg !1830
  br label %23, !dbg !1831

20:                                               ; preds = %15
  %21 = sub nsw i32 0, %16, !dbg !1832
  %22 = uitofp nneg i32 %21 to float, !dbg !1832
  tail call void @BtlFacade_LowerHp(i32 noundef 0, i32 noundef %12, float noundef %22) #6, !dbg !1834
  br label %23

23:                                               ; preds = %18, %20, %11
  %24 = tail call i32 @Gsc_FindOption(i8 noundef 72) #6, !dbg !1835
  %25 = icmp eq i32 %24, 0, !dbg !1836
  br i1 %25, label %29, label %26, !dbg !1837

26:                                               ; preds = %23
  %27 = tail call i32 @Gsc_GetInt() #6, !dbg !1838
    #dbg_value(i32 %27, !1793, !DIExpression(), !1839)
    #dbg_value(i32 %12, !1797, !DIExpression(), !1839)
  %28 = sitofp i32 %27 to float, !dbg !1840
  tail call void @BtlFacade_AddHp(i32 noundef 0, i32 noundef %12, float noundef %28) #6, !dbg !1841
  br label %29, !dbg !1842

29:                                               ; preds = %26, %23
  %30 = tail call i32 @Gsc_FindOption(i8 noundef 102) #6, !dbg !1843
  %31 = icmp eq i32 %30, 0, !dbg !1845
  br i1 %31, label %38, label %32, !dbg !1846

32:                                               ; preds = %29
  %33 = tail call i32 @Gsc_GetInt() #6, !dbg !1847
    #dbg_value(i32 %33, !1790, !DIExpression(), !1811)
  %34 = icmp sgt i32 %33, 0, !dbg !1849
  br i1 %34, label %35, label %36, !dbg !1851

35:                                               ; preds = %32
  tail call void @BtlFacade_RaiseGaugeC(i32 noundef 0, i32 noundef %12, i32 noundef %33) #6, !dbg !1852
  br label %38, !dbg !1854

36:                                               ; preds = %32
  %37 = sub nsw i32 0, %33, !dbg !1855
  tail call void @BtlFacade_LowerGaugeC(i32 noundef 0, i32 noundef %12, i32 noundef %37) #6, !dbg !1857
  br label %38

38:                                               ; preds = %35, %36, %29
  %39 = tail call i32 @Gsc_FindOption(i8 noundef 70) #6, !dbg !1858
  %40 = icmp eq i32 %39, 0, !dbg !1859
  br i1 %40, label %43, label %41, !dbg !1860

41:                                               ; preds = %38
  %42 = tail call i32 @Gsc_GetInt() #6, !dbg !1861
    #dbg_value(i32 %42, !1798, !DIExpression(), !1862)
    #dbg_value(i32 %12, !1802, !DIExpression(), !1862)
  tail call void @BtlFacade_AddGaugeC(i32 noundef 0, i32 noundef %12, i32 noundef %42) #6, !dbg !1863
  br label %43, !dbg !1864

43:                                               ; preds = %41, %38
  %44 = tail call i32 @Gsc_FindOption(i8 noundef 98) #6, !dbg !1865
  %45 = icmp eq i32 %44, 0, !dbg !1867
  br i1 %45, label %52, label %46, !dbg !1868

46:                                               ; preds = %43
  %47 = tail call i32 @Gsc_GetInt() #6, !dbg !1869
    #dbg_value(i32 %47, !1790, !DIExpression(), !1811)
  %48 = icmp sgt i32 %47, 0, !dbg !1871
  br i1 %48, label %49, label %50, !dbg !1873

49:                                               ; preds = %46
  tail call void @BtlFacade_RaiseGauge14(i32 noundef 0, i32 noundef %12, i32 noundef %47) #6, !dbg !1874
  br label %52, !dbg !1876

50:                                               ; preds = %46
  %51 = sub nsw i32 0, %47, !dbg !1877
  tail call void @BtlFacade_LowerGauge14(i32 noundef 0, i32 noundef %12, i32 noundef %51) #6, !dbg !1879
  br label %52

52:                                               ; preds = %49, %50, %43
  %53 = tail call i32 @Gsc_FindOption(i8 noundef 66) #6, !dbg !1880
  %54 = icmp eq i32 %53, 0, !dbg !1881
  br i1 %54, label %57, label %55, !dbg !1882

55:                                               ; preds = %52
  %56 = tail call i32 @Gsc_GetInt() #6, !dbg !1883
    #dbg_value(i32 %56, !1803, !DIExpression(), !1884)
    #dbg_value(i32 %12, !1807, !DIExpression(), !1884)
  tail call void @BtlFacade_AddGaugeC(i32 noundef 0, i32 noundef %12, i32 noundef %56) #6, !dbg !1885
  br label %57, !dbg !1886

57:                                               ; preds = %55, %52
  %58 = getelementptr inbounds %struct.BtlScriptCmdItems, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 12), i32 %12, !dbg !1887
    #dbg_value(ptr addrspace(271) %58, !1791, !DIExpression(), !1811)
  %59 = tail call i32 @Gsc_FindOption(i8 noundef 48) #6, !dbg !1888
  %60 = icmp eq i32 %59, 0, !dbg !1890
  br i1 %60, label %63, label %61, !dbg !1891

61:                                               ; preds = %57
  %62 = tail call i32 @Gsc_GetInt() #6, !dbg !1892
  store i32 %62, ptr addrspace(271) %58, align 4, !dbg !1894
  br label %63, !dbg !1895

63:                                               ; preds = %61, %57
  %64 = tail call i32 @Gsc_FindOption(i8 noundef 49) #6, !dbg !1896
  %65 = icmp eq i32 %64, 0, !dbg !1898
  br i1 %65, label %69, label %66, !dbg !1899

66:                                               ; preds = %63
  %67 = tail call i32 @Gsc_GetInt() #6, !dbg !1900
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 4, !dbg !1902
  store i32 %67, ptr addrspace(271) %68, align 4, !dbg !1903
  br label %69, !dbg !1904

69:                                               ; preds = %66, %63
  %70 = tail call i32 @Gsc_FindOption(i8 noundef 50) #6, !dbg !1905
  %71 = icmp eq i32 %70, 0, !dbg !1907
  br i1 %71, label %75, label %72, !dbg !1908

72:                                               ; preds = %69
  %73 = tail call i32 @Gsc_GetInt() #6, !dbg !1909
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 8, !dbg !1911
  store i32 %73, ptr addrspace(271) %74, align 4, !dbg !1912
  br label %75, !dbg !1913

75:                                               ; preds = %72, %69
  %76 = tail call i32 @Gsc_FindOption(i8 noundef 51) #6, !dbg !1914
  %77 = icmp eq i32 %76, 0, !dbg !1916
  br i1 %77, label %81, label %78, !dbg !1917

78:                                               ; preds = %75
  %79 = tail call i32 @Gsc_GetInt() #6, !dbg !1918
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 12, !dbg !1920
  store i32 %79, ptr addrspace(271) %80, align 4, !dbg !1921
  br label %81, !dbg !1922

81:                                               ; preds = %78, %75
  %82 = tail call i32 @Gsc_FindOption(i8 noundef 52) #6, !dbg !1923
  %83 = icmp eq i32 %82, 0, !dbg !1925
  br i1 %83, label %87, label %84, !dbg !1926

84:                                               ; preds = %81
  %85 = tail call i32 @Gsc_GetInt() #6, !dbg !1927
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 16, !dbg !1929
  store i32 %85, ptr addrspace(271) %86, align 4, !dbg !1930
  br label %87, !dbg !1931

87:                                               ; preds = %84, %81
  %88 = tail call i32 @Gsc_FindOption(i8 noundef 53) #6, !dbg !1932
  %89 = icmp eq i32 %88, 0, !dbg !1934
  br i1 %89, label %93, label %90, !dbg !1935

90:                                               ; preds = %87
  %91 = tail call i32 @Gsc_GetInt() #6, !dbg !1936
  %92 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 20, !dbg !1938
  store i32 %91, ptr addrspace(271) %92, align 4, !dbg !1939
  br label %93, !dbg !1940

93:                                               ; preds = %90, %87
  %94 = tail call i32 @Gsc_FindOption(i8 noundef 54) #6, !dbg !1941
  %95 = icmp eq i32 %94, 0, !dbg !1943
  br i1 %95, label %99, label %96, !dbg !1944

96:                                               ; preds = %93
  %97 = tail call i32 @Gsc_GetInt() #6, !dbg !1945
  %98 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 24, !dbg !1947
  store i32 %97, ptr addrspace(271) %98, align 4, !dbg !1948
  br label %99, !dbg !1949

99:                                               ; preds = %96, %93
  %100 = addrspacecast ptr addrspace(271) %58 to ptr, !dbg !1950
  tail call void @BtlFacade_SetMemberItems(i32 noundef 0, i32 noundef %12, ptr noundef %100) #6, !dbg !1951
  br label %101, !dbg !1952

101:                                              ; preds = %2, %99
  ret i32 1, !dbg !1953
}

; Function Attrs: noimplicitfloat
declare !dbg !1954 dso_local void @BtlFacade_RaiseHp(i32 noundef, i32 noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1955 dso_local void @BtlFacade_LowerHp(i32 noundef, i32 noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1956 dso_local void @BtlFacade_AddHp(i32 noundef, i32 noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1957 dso_local void @BtlFacade_RaiseGaugeC(i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1958 dso_local void @BtlFacade_LowerGaugeC(i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1959 dso_local void @BtlFacade_AddGaugeC(i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1960 dso_local void @BtlFacade_RaiseGauge14(i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1961 dso_local void @BtlFacade_LowerGauge14(i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1962 dso_local void @BtlFacade_SetMemberItems(i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef i32 @BtlScriptCmd_SetStatus1(i32 noundef %0, ptr noundef readnone captures(none) %1) local_unnamed_addr #0 !dbg !1966 {
    #dbg_value(i32 %0, !1968, !DIExpression(), !1995)
    #dbg_value(ptr %1, !1969, !DIExpression(), !1995)
    #dbg_value(i32 1, !1970, !DIExpression(), !1995)
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), !1971, !DIExpression(), !1995)
  %3 = and i32 %0, -5, !dbg !1996
  %4 = icmp eq i32 %3, 0, !dbg !1996
  br i1 %4, label %5, label %121, !dbg !1996

5:                                                ; preds = %2
  %6 = tail call i32 @BtlFacade_GetActiveMember(i32 noundef 1) #6, !dbg !1997
    #dbg_value(i32 %6, !1972, !DIExpression(), !1998)
  %7 = tail call i32 @Gsc_FindOption(i8 noundef 67) #6, !dbg !1999
  %8 = icmp eq i32 %7, 0, !dbg !2001
  br i1 %8, label %11, label %9, !dbg !2002

9:                                                ; preds = %5
  %10 = tail call i32 @Gsc_GetInt() #6, !dbg !2003
    #dbg_value(i32 %10, !1972, !DIExpression(), !1998)
  br label %11, !dbg !2005

11:                                               ; preds = %9, %5
  %12 = phi i32 [ %10, %9 ], [ %6, %5 ], !dbg !1998
    #dbg_value(i32 %12, !1972, !DIExpression(), !1998)
  %13 = tail call i32 @Gsc_FindOption(i8 noundef 108) #6, !dbg !2006
  %14 = icmp eq i32 %13, 0, !dbg !2008
  br i1 %14, label %26, label %15, !dbg !2009

15:                                               ; preds = %11
  %16 = tail call i32 @Gsc_GetInt() #6, !dbg !2010
    #dbg_value(i32 %16, !1975, !DIExpression(), !1998)
  %17 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !2012
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 60, !dbg !2013
  %19 = load i32, ptr addrspace(271) %18, align 4, !dbg !2014
  switch i32 %19, label %24 [
    i32 1, label %20
    i32 2, label %22
  ], !dbg !2015

20:                                               ; preds = %15
  %21 = add nsw i32 %16, 6, !dbg !2016
    #dbg_value(i32 %21, !1975, !DIExpression(), !1998)
  br label %24, !dbg !2018

22:                                               ; preds = %15
  %23 = add nsw i32 %16, 9, !dbg !2019
    #dbg_value(i32 %23, !1975, !DIExpression(), !1998)
  br label %24, !dbg !2020

24:                                               ; preds = %15, %22, %20
  %25 = phi i32 [ %16, %15 ], [ %21, %20 ], [ %23, %22 ], !dbg !2021
    #dbg_value(i32 %25, !1975, !DIExpression(), !1998)
  tail call void @BtlFacade_SetCpuParam8(i32 noundef %25, i32 noundef 0) #6, !dbg !2022
  br label %26, !dbg !2023

26:                                               ; preds = %24, %11
  %27 = tail call i32 @Gsc_FindOption(i8 noundef 104) #6, !dbg !2024
  %28 = icmp eq i32 %27, 0, !dbg !2026
  br i1 %28, label %37, label %29, !dbg !2027

29:                                               ; preds = %26
  %30 = tail call i32 @Gsc_GetInt() #6, !dbg !2028
    #dbg_value(i32 %30, !1975, !DIExpression(), !1998)
  %31 = icmp sgt i32 %30, 0, !dbg !2030
  br i1 %31, label %32, label %34, !dbg !2032

32:                                               ; preds = %29
  %33 = uitofp nneg i32 %30 to float, !dbg !2033
  tail call void @BtlFacade_RaiseHp(i32 noundef 1, i32 noundef %12, float noundef %33) #6, !dbg !2035
  br label %37, !dbg !2036

34:                                               ; preds = %29
  %35 = sub nsw i32 0, %30, !dbg !2037
  %36 = uitofp nneg i32 %35 to float, !dbg !2037
  tail call void @BtlFacade_LowerHp(i32 noundef 1, i32 noundef %12, float noundef %36) #6, !dbg !2039
  br label %37

37:                                               ; preds = %32, %34, %26
  %38 = tail call i32 @Gsc_FindOption(i8 noundef 72) #6, !dbg !2040
  %39 = icmp eq i32 %38, 0, !dbg !2041
  br i1 %39, label %43, label %40, !dbg !2042

40:                                               ; preds = %37
  %41 = tail call i32 @Gsc_GetInt() #6, !dbg !2043
    #dbg_value(i32 %41, !1977, !DIExpression(), !2044)
    #dbg_value(i32 %12, !1981, !DIExpression(), !2044)
    #dbg_value(i32 1, !1982, !DIExpression(), !2044)
  %42 = sitofp i32 %41 to float, !dbg !2045
  tail call void @BtlFacade_AddHp(i32 noundef 1, i32 noundef %12, float noundef %42) #6, !dbg !2046
  br label %43, !dbg !2047

43:                                               ; preds = %40, %37
  %44 = tail call i32 @Gsc_FindOption(i8 noundef 102) #6, !dbg !2048
  %45 = icmp eq i32 %44, 0, !dbg !2050
  br i1 %45, label %52, label %46, !dbg !2051

46:                                               ; preds = %43
  %47 = tail call i32 @Gsc_GetInt() #6, !dbg !2052
    #dbg_value(i32 %47, !1975, !DIExpression(), !1998)
  %48 = icmp sgt i32 %47, 0, !dbg !2054
  br i1 %48, label %49, label %50, !dbg !2056

49:                                               ; preds = %46
  tail call void @BtlFacade_RaiseGaugeC(i32 noundef 1, i32 noundef %12, i32 noundef %47) #6, !dbg !2057
  br label %52, !dbg !2059

50:                                               ; preds = %46
  %51 = sub nsw i32 0, %47, !dbg !2060
  tail call void @BtlFacade_LowerGaugeC(i32 noundef 1, i32 noundef %12, i32 noundef %51) #6, !dbg !2062
  br label %52

52:                                               ; preds = %49, %50, %43
  %53 = tail call i32 @Gsc_FindOption(i8 noundef 70) #6, !dbg !2063
  %54 = icmp eq i32 %53, 0, !dbg !2064
  br i1 %54, label %57, label %55, !dbg !2065

55:                                               ; preds = %52
  %56 = tail call i32 @Gsc_GetInt() #6, !dbg !2066
    #dbg_value(i32 %56, !1983, !DIExpression(), !2067)
    #dbg_value(i32 %12, !1987, !DIExpression(), !2067)
    #dbg_value(i32 1, !1988, !DIExpression(), !2067)
  tail call void @BtlFacade_AddGaugeC(i32 noundef 1, i32 noundef %12, i32 noundef %56) #6, !dbg !2068
  br label %57, !dbg !2069

57:                                               ; preds = %55, %52
  %58 = tail call i32 @Gsc_FindOption(i8 noundef 98) #6, !dbg !2070
  %59 = icmp eq i32 %58, 0, !dbg !2072
  br i1 %59, label %66, label %60, !dbg !2073

60:                                               ; preds = %57
  %61 = tail call i32 @Gsc_GetInt() #6, !dbg !2074
    #dbg_value(i32 %61, !1975, !DIExpression(), !1998)
  %62 = icmp sgt i32 %61, 0, !dbg !2076
  br i1 %62, label %63, label %64, !dbg !2078

63:                                               ; preds = %60
  tail call void @BtlFacade_RaiseGauge14(i32 noundef 1, i32 noundef %12, i32 noundef %61) #6, !dbg !2079
  br label %66, !dbg !2081

64:                                               ; preds = %60
  %65 = sub nsw i32 0, %61, !dbg !2082
  tail call void @BtlFacade_LowerGauge14(i32 noundef 1, i32 noundef %12, i32 noundef %65) #6, !dbg !2084
  br label %66

66:                                               ; preds = %63, %64, %57
  %67 = tail call i32 @Gsc_FindOption(i8 noundef 66) #6, !dbg !2085
  %68 = icmp eq i32 %67, 0, !dbg !2086
  br i1 %68, label %71, label %69, !dbg !2087

69:                                               ; preds = %66
  %70 = tail call i32 @Gsc_GetInt() #6, !dbg !2088
    #dbg_value(i32 %70, !1989, !DIExpression(), !2089)
    #dbg_value(i32 %12, !1993, !DIExpression(), !2089)
    #dbg_value(i32 1, !1994, !DIExpression(), !2089)
  tail call void @BtlFacade_AddGaugeC(i32 noundef 1, i32 noundef %12, i32 noundef %70) #6, !dbg !2090
  br label %71, !dbg !2091

71:                                               ; preds = %69, %66
  %72 = getelementptr inbounds %struct.BtlScriptCmdItems, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gBtlScript to ptr addrspace(271)), i32 172), i32 %12, !dbg !2092
    #dbg_value(ptr addrspace(271) %72, !1976, !DIExpression(), !1998)
  %73 = tail call i32 @Gsc_FindOption(i8 noundef 48) #6, !dbg !2093
  %74 = icmp eq i32 %73, 0, !dbg !2095
  br i1 %74, label %77, label %75, !dbg !2096

75:                                               ; preds = %71
  %76 = tail call i32 @Gsc_GetInt() #6, !dbg !2097
  store i32 %76, ptr addrspace(271) %72, align 4, !dbg !2099
  br label %77, !dbg !2100

77:                                               ; preds = %75, %71
  %78 = tail call i32 @Gsc_FindOption(i8 noundef 49) #6, !dbg !2101
  %79 = icmp eq i32 %78, 0, !dbg !2103
  br i1 %79, label %83, label %80, !dbg !2104

80:                                               ; preds = %77
  %81 = tail call i32 @Gsc_GetInt() #6, !dbg !2105
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %72, i32 4, !dbg !2107
  store i32 %81, ptr addrspace(271) %82, align 4, !dbg !2108
  br label %83, !dbg !2109

83:                                               ; preds = %80, %77
  %84 = tail call i32 @Gsc_FindOption(i8 noundef 50) #6, !dbg !2110
  %85 = icmp eq i32 %84, 0, !dbg !2112
  br i1 %85, label %89, label %86, !dbg !2113

86:                                               ; preds = %83
  %87 = tail call i32 @Gsc_GetInt() #6, !dbg !2114
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %72, i32 8, !dbg !2116
  store i32 %87, ptr addrspace(271) %88, align 4, !dbg !2117
  br label %89, !dbg !2118

89:                                               ; preds = %86, %83
  %90 = tail call i32 @Gsc_FindOption(i8 noundef 51) #6, !dbg !2119
  %91 = icmp eq i32 %90, 0, !dbg !2121
  br i1 %91, label %95, label %92, !dbg !2122

92:                                               ; preds = %89
  %93 = tail call i32 @Gsc_GetInt() #6, !dbg !2123
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %72, i32 12, !dbg !2125
  store i32 %93, ptr addrspace(271) %94, align 4, !dbg !2126
  br label %95, !dbg !2127

95:                                               ; preds = %92, %89
  %96 = tail call i32 @Gsc_FindOption(i8 noundef 52) #6, !dbg !2128
  %97 = icmp eq i32 %96, 0, !dbg !2130
  br i1 %97, label %101, label %98, !dbg !2131

98:                                               ; preds = %95
  %99 = tail call i32 @Gsc_GetInt() #6, !dbg !2132
  %100 = getelementptr inbounds nuw i8, ptr addrspace(271) %72, i32 16, !dbg !2134
  store i32 %99, ptr addrspace(271) %100, align 4, !dbg !2135
  br label %101, !dbg !2136

101:                                              ; preds = %98, %95
  %102 = tail call i32 @Gsc_FindOption(i8 noundef 53) #6, !dbg !2137
  %103 = icmp eq i32 %102, 0, !dbg !2139
  br i1 %103, label %107, label %104, !dbg !2140

104:                                              ; preds = %101
  %105 = tail call i32 @Gsc_GetInt() #6, !dbg !2141
  %106 = getelementptr inbounds nuw i8, ptr addrspace(271) %72, i32 20, !dbg !2143
  store i32 %105, ptr addrspace(271) %106, align 4, !dbg !2144
  br label %107, !dbg !2145

107:                                              ; preds = %104, %101
  %108 = tail call i32 @Gsc_FindOption(i8 noundef 54) #6, !dbg !2146
  %109 = icmp eq i32 %108, 0, !dbg !2148
  br i1 %109, label %113, label %110, !dbg !2149

110:                                              ; preds = %107
  %111 = tail call i32 @Gsc_GetInt() #6, !dbg !2150
  %112 = getelementptr inbounds nuw i8, ptr addrspace(271) %72, i32 24, !dbg !2152
  store i32 %111, ptr addrspace(271) %112, align 4, !dbg !2153
  br label %113, !dbg !2154

113:                                              ; preds = %110, %107
  %114 = tail call i32 @Gsc_FindOption(i8 noundef 97) #6, !dbg !2155
  %115 = icmp eq i32 %114, 0, !dbg !2157
  br i1 %115, label %119, label %116, !dbg !2158

116:                                              ; preds = %113
  %117 = tail call i32 @Gsc_GetInt() #6, !dbg !2159
  %118 = getelementptr inbounds nuw i8, ptr addrspace(271) %72, i32 28, !dbg !2161
  store i32 %117, ptr addrspace(271) %118, align 4, !dbg !2162
  br label %119, !dbg !2163

119:                                              ; preds = %116, %113
  %120 = addrspacecast ptr addrspace(271) %72 to ptr, !dbg !2164
  tail call void @BtlFacade_SetMemberItems(i32 noundef 1, i32 noundef %12, ptr noundef %120) #6, !dbg !2165
  br label %121, !dbg !2166

121:                                              ; preds = %2, %119
  ret i32 1, !dbg !2167
}

; Function Attrs: noimplicitfloat
declare !dbg !2168 dso_local void @BtlFacade_SetCpuParam8(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef i32 @BtlScriptCmd_SetSpeakers(i32 noundef %0, ptr noundef readnone captures(none) %1) local_unnamed_addr #0 !dbg !2169 {
    #dbg_value(i32 %0, !2171, !DIExpression(), !2184)
    #dbg_value(ptr %1, !2172, !DIExpression(), !2184)
  %3 = and i32 %0, -5, !dbg !2185
  %4 = icmp eq i32 %3, 0, !dbg !2185
  br i1 %4, label %5, label %15, !dbg !2185

5:                                                ; preds = %2
    #dbg_value(i32 0, !2173, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2186)
    #dbg_value(i32 0, !2177, !DIExpression(), !2187)
    #dbg_value(i32 118, !2179, !DIExpression(), !2187)
  %6 = tail call i32 @Gsc_FindOptionN(i8 noundef 118, i32 noundef 0) #6, !dbg !2188
  %7 = icmp eq i32 %6, 0, !dbg !2189
  br i1 %7, label %15, label %8, !dbg !2190

8:                                                ; preds = %5, %8
  %9 = phi i32 [ %10, %8 ], [ 0, %5 ]
    #dbg_value(i32 %9, !2173, !DIExpression(), !2186)
  %10 = add nuw nsw i32 %9, 1, !dbg !2191
    #dbg_value(i32 %10, !2173, !DIExpression(), !2186)
  %11 = tail call i32 @Gsc_GetInt() #6, !dbg !2192
    #dbg_value(i32 %11, !2176, !DIExpression(), !2186)
  %12 = tail call i32 @Gsc_GetInt() #6, !dbg !2193
    #dbg_value(i32 %12, !2180, !DIExpression(), !2194)
    #dbg_value(i32 %11, !2183, !DIExpression(), !2194)
  tail call void @BtlScript_SetSpeaker(i32 noundef %11, i32 noundef %12) #6, !dbg !2195
    #dbg_value(i32 %10, !2173, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2186)
    #dbg_value(i32 %10, !2177, !DIExpression(), !2187)
    #dbg_value(i32 118, !2179, !DIExpression(), !2187)
  %13 = tail call i32 @Gsc_FindOptionN(i8 noundef 118, i32 noundef %10) #6, !dbg !2188
  %14 = icmp eq i32 %13, 0, !dbg !2196
  br i1 %14, label %15, label %8, !dbg !2197, !llvm.loop !2198

15:                                               ; preds = %8, %5, %2
  ret i32 1, !dbg !2201
}

; Function Attrs: noimplicitfloat
declare !dbg !2202 dso_local void @BtlScript_SetSpeaker(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef i32 @BtlScriptCmd_SetRewards(i32 noundef %0, ptr noundef readnone captures(none) %1) local_unnamed_addr #0 !dbg !2203 {
    #dbg_value(i32 %0, !2205, !DIExpression(), !2220)
    #dbg_value(ptr %1, !2206, !DIExpression(), !2220)
    #dbg_value(ptr addrspace(271) poison, !2207, !DIExpression(DW_OP_plus_uconst, 64, DW_OP_stack_value), !2220)
  %3 = and i32 %0, -5, !dbg !2221
  %4 = icmp eq i32 %3, 0, !dbg !2221
  br i1 %4, label %5, label %37, !dbg !2221

5:                                                ; preds = %2
  %6 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !2223
    #dbg_value(ptr addrspace(271) %6, !2207, !DIExpression(DW_OP_plus_uconst, 64, DW_OP_stack_value), !2220)
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 64, !dbg !2224
    #dbg_value(ptr addrspace(271) %7, !2207, !DIExpression(), !2220)
  %8 = tail call i32 @Gsc_GetInt() #6, !dbg !2225
  store i32 %8, ptr addrspace(271) %7, align 4, !dbg !2227
  %9 = tail call i32 @Gsc_GetInt() #6, !dbg !2228
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 68, !dbg !2229
  store i32 %9, ptr addrspace(271) %10, align 4, !dbg !2230
  %11 = tail call i32 @Gsc_GetInt() #6, !dbg !2231
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 72, !dbg !2232
  store i32 %11, ptr addrspace(271) %12, align 4, !dbg !2233
  %13 = tail call i32 @Gsc_GetInt() #6, !dbg !2234
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 76, !dbg !2235
  store i32 %13, ptr addrspace(271) %14, align 4, !dbg !2236
  %15 = tail call i32 @Gsc_GetInt() #6, !dbg !2237
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 80, !dbg !2238
  store i32 %15, ptr addrspace(271) %16, align 4, !dbg !2239
  %17 = tail call i32 @Gsc_GetInt() #6, !dbg !2240
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 84, !dbg !2241
  store i32 %17, ptr addrspace(271) %18, align 4, !dbg !2242
  %19 = tail call i32 @Gsc_GetInt() #6, !dbg !2243
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 100, !dbg !2244
  store i32 %19, ptr addrspace(271) %20, align 4, !dbg !2245
  %21 = tail call i32 @Gsc_GetInt() #6, !dbg !2246
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 104, !dbg !2247
  store i32 %21, ptr addrspace(271) %22, align 4, !dbg !2248
  %23 = tail call i32 @Gsc_GetInt() #6, !dbg !2249
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 108, !dbg !2250
  store i32 %23, ptr addrspace(271) %24, align 4, !dbg !2251
  %25 = tail call i32 @Gsc_GetInt() #6, !dbg !2252
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 88, !dbg !2253
  store i32 %25, ptr addrspace(271) %26, align 4, !dbg !2254
  %27 = tail call i32 @Gsc_GetInt() #6, !dbg !2255
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 92, !dbg !2256
  store i32 %27, ptr addrspace(271) %28, align 4, !dbg !2257
  %29 = tail call i32 @Gsc_GetInt() #6, !dbg !2258
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 96, !dbg !2259
  store i32 %29, ptr addrspace(271) %30, align 4, !dbg !2260
  %31 = tail call i32 @Gsc_GetInt() #6, !dbg !2261
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 112, !dbg !2262
  store i32 %31, ptr addrspace(271) %32, align 4, !dbg !2263
  %33 = tail call i32 @Gsc_GetInt() #6, !dbg !2264
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 116, !dbg !2265
  store i32 %33, ptr addrspace(271) %34, align 4, !dbg !2266
  %35 = tail call i32 @Gsc_GetInt() #6, !dbg !2267
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 120, !dbg !2268
  store i32 %35, ptr addrspace(271) %36, align 4, !dbg !2269
  br label %37, !dbg !2270

37:                                               ; preds = %2, %5
  ret i32 1, !dbg !2271
}

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #5 = { nounwind }
attributes #6 = { nobuiltin noimplicitfloat nounwind "no-builtins" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!100, !101, !102, !103, !104, !105, !106}
!llvm.ident = !{!107}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !2, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/src/battle/btl_script_cmd.c", directory: "/src")
!2 = !{!3, !40, !43, !9, !71, !90, !91}
!3 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 32)
!4 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlScriptCam", file: !5, line: 43, baseType: !6)
!5 = !DIFile(filename: "include/battle/btl_script.h", directory: "/src")
!6 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlScriptCam", file: !5, line: 37, size: 3584, elements: !7)
!7 = !{!8, !12, !13, !14, !15}
!8 = !DIDerivedType(tag: DW_TAG_member, name: "active", scope: !6, file: !5, line: 38, baseType: !9, size: 32)
!9 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !10, line: 17, baseType: !11)
!10 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!11 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!12 = !DIDerivedType(tag: DW_TAG_member, name: "time", scope: !6, file: !5, line: 39, baseType: !9, size: 32, offset: 32)
!13 = !DIDerivedType(tag: DW_TAG_member, name: "index", scope: !6, file: !5, line: 40, baseType: !9, size: 32, offset: 64)
!14 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !6, file: !5, line: 41, baseType: !9, size: 32, offset: 96)
!15 = !DIDerivedType(tag: DW_TAG_member, name: "key", scope: !6, file: !5, line: 42, baseType: !16, size: 3456, offset: 128)
!16 = !DICompositeType(tag: DW_TAG_array_type, baseType: !17, size: 3456, elements: !38)
!17 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlScriptCamKey", file: !5, line: 34, baseType: !18)
!18 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlScriptCamKey", file: !5, line: 28, size: 384, elements: !19)
!19 = !{!20, !21, !24, !28, !37}
!20 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !18, file: !5, line: 29, baseType: !9, size: 32)
!21 = !DIDerivedType(tag: DW_TAG_member, name: "time", scope: !18, file: !5, line: 30, baseType: !22, size: 32, offset: 32)
!22 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !10, line: 21, baseType: !23)
!23 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!24 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !18, file: !5, line: 31, baseType: !25, size: 64, offset: 64)
!25 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 64, elements: !26)
!26 = !{!27}
!27 = !DISubrange(count: 2)
!28 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !18, file: !5, line: 32, baseType: !29, size: 128, offset: 128)
!29 = !DIDerivedType(tag: DW_TAG_typedef, name: "Vec4", file: !30, line: 13, baseType: !31)
!30 = !DIFile(filename: "include/sys/math3d.h", directory: "/src")
!31 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Vec4", file: !30, line: 8, size: 128, elements: !32)
!32 = !{!33, !34, !35, !36}
!33 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !31, file: !30, line: 9, baseType: !23, size: 32)
!34 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !31, file: !30, line: 10, baseType: !23, size: 32, offset: 32)
!35 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !31, file: !30, line: 11, baseType: !23, size: 32, offset: 64)
!36 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !31, file: !30, line: 12, baseType: !23, size: 32, offset: 96)
!37 = !DIDerivedType(tag: DW_TAG_member, name: "rot", scope: !18, file: !5, line: 33, baseType: !29, size: 128, offset: 256)
!38 = !{!39}
!39 = !DISubrange(count: 9)
!40 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !41, size: 32)
!41 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !10, line: 14, baseType: !42)
!42 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!43 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !44, size: 32)
!44 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlScriptCmdWindow", file: !45, line: 125, baseType: !46)
!45 = !DIFile(filename: "include/battle/btl_script_cmd.h", directory: "/src")
!46 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlScriptCmdWindow", file: !45, line: 108, size: 640, elements: !47)
!47 = !{!48, !49, !50, !51, !54, !55, !56, !57, !58, !59, !60, !61, !64, !65, !69, !70}
!48 = !DIDerivedType(tag: DW_TAG_member, name: "scaleX", scope: !46, file: !45, line: 109, baseType: !22, size: 32)
!49 = !DIDerivedType(tag: DW_TAG_member, name: "scaleY", scope: !46, file: !45, line: 110, baseType: !22, size: 32, offset: 32)
!50 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !46, file: !45, line: 111, baseType: !22, size: 32, offset: 64)
!51 = !DIDerivedType(tag: DW_TAG_member, name: "color", scope: !46, file: !45, line: 112, baseType: !52, size: 32, offset: 96)
!52 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !10, line: 18, baseType: !53)
!53 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!54 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !46, file: !45, line: 113, baseType: !9, size: 32, offset: 128)
!55 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !46, file: !45, line: 114, baseType: !9, size: 32, offset: 160)
!56 = !DIDerivedType(tag: DW_TAG_member, name: "unk18", scope: !46, file: !45, line: 115, baseType: !9, size: 32, offset: 192)
!57 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C", scope: !46, file: !45, line: 116, baseType: !9, size: 32, offset: 224)
!58 = !DIDerivedType(tag: DW_TAG_member, name: "unk20", scope: !46, file: !45, line: 117, baseType: !9, size: 32, offset: 256)
!59 = !DIDerivedType(tag: DW_TAG_member, name: "unk24", scope: !46, file: !45, line: 118, baseType: !9, size: 32, offset: 288)
!60 = !DIDerivedType(tag: DW_TAG_member, name: "color28", scope: !46, file: !45, line: 119, baseType: !52, size: 32, offset: 320)
!61 = !DIDerivedType(tag: DW_TAG_member, name: "unk2C", scope: !46, file: !45, line: 120, baseType: !62, size: 16, offset: 352)
!62 = !DIDerivedType(tag: DW_TAG_typedef, name: "s16", file: !10, line: 15, baseType: !63)
!63 = !DIBasicType(name: "short", size: 16, encoding: DW_ATE_signed)
!64 = !DIDerivedType(tag: DW_TAG_member, name: "unk2E", scope: !46, file: !45, line: 121, baseType: !62, size: 16, offset: 368)
!65 = !DIDerivedType(tag: DW_TAG_member, name: "unk30", scope: !46, file: !45, line: 122, baseType: !66, size: 192, offset: 384)
!66 = !DICompositeType(tag: DW_TAG_array_type, baseType: !41, size: 192, elements: !67)
!67 = !{!68}
!68 = !DISubrange(count: 24)
!69 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !46, file: !45, line: 123, baseType: !9, size: 32, offset: 576)
!70 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !46, file: !45, line: 124, baseType: !9, size: 32, offset: 608)
!71 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !72, size: 32)
!72 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlScriptCmdWork", file: !45, line: 139, baseType: !73)
!73 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlScriptCmdWork", file: !45, line: 134, size: 2656, elements: !74)
!74 = !{!75, !76, !78, !79}
!75 = !DIDerivedType(tag: DW_TAG_member, name: "story", scope: !73, file: !45, line: 135, baseType: !9, size: 32)
!76 = !DIDerivedType(tag: DW_TAG_member, name: "textFile", scope: !73, file: !45, line: 136, baseType: !77, size: 32, offset: 32)
!77 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!78 = !DIDerivedType(tag: DW_TAG_member, name: "file8", scope: !73, file: !45, line: 137, baseType: !77, size: 32, offset: 64)
!79 = !DIDerivedType(tag: DW_TAG_member, name: "items", scope: !73, file: !45, line: 138, baseType: !80, size: 2560, offset: 96)
!80 = !DICompositeType(tag: DW_TAG_array_type, baseType: !81, size: 2560, elements: !88)
!81 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlScriptCmdItems", file: !45, line: 130, baseType: !82)
!82 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlScriptCmdItems", file: !45, line: 128, size: 256, elements: !83)
!83 = !{!84}
!84 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !82, file: !45, line: 129, baseType: !85, size: 256)
!85 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 256, elements: !86)
!86 = !{!87}
!87 = !DISubrange(count: 8)
!88 = !{!27, !89}
!89 = !DISubrange(count: 5)
!90 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !52, size: 32)
!91 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !92, size: 32)
!92 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlFacadeItem", file: !93, line: 46, baseType: !94)
!93 = !DIFile(filename: "include/battle/btl_facade.h", directory: "/src")
!94 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlFacadeItem", file: !93, line: 43, size: 32, elements: !95)
!95 = !{!96, !99}
!96 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !94, file: !93, line: 44, baseType: !97, size: 16)
!97 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !10, line: 16, baseType: !98)
!98 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!99 = !DIDerivedType(tag: DW_TAG_member, name: "unk2", scope: !94, file: !93, line: 45, baseType: !97, size: 16, offset: 16)
!100 = !{i32 7, !"Dwarf Version", i32 4}
!101 = !{i32 2, !"Debug Info Version", i32 3}
!102 = !{i32 1, !"wchar_size", i32 2}
!103 = !{i32 8, !"PIC Level", i32 2}
!104 = !{i32 7, !"uwtable", i32 2}
!105 = !{i32 1, !"MaxTLSAlign", i32 65536}
!106 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!107 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!108 = distinct !DISubprogram(name: "BtlScriptCmd_SetCamera", scope: !109, file: !109, line: 58, type: !110, scopeLine: 58, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !113, keyInstructions: true)
!109 = !DIFile(filename: "src/battle/btl_script_cmd.c", directory: "/src")
!110 = !DISubroutineType(types: !111)
!111 = !{!9, !52, !112}
!112 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!113 = !{!114, !115, !116, !117, !118, !119}
!114 = !DILocalVariable(name: "phase", arg: 1, scope: !108, file: !109, line: 58, type: !52)
!115 = !DILocalVariable(name: "taskWork", arg: 2, scope: !108, file: !109, line: 58, type: !112)
!116 = !DILocalVariable(name: "pos", scope: !108, file: !109, line: 59, type: !29)
!117 = !DILocalVariable(name: "rot", scope: !108, file: !109, line: 60, type: !29)
!118 = !DILocalVariable(name: "cam", scope: !108, file: !109, line: 61, type: !3)
!119 = !DILocalVariable(name: "ret", scope: !108, file: !109, line: 62, type: !9)
!120 = distinct !DIAssignID()
!121 = !DILocation(line: 0, scope: !108)
!122 = distinct !DIAssignID()
!123 = !DILocation(line: 59, column: 5, scope: !108)
!124 = !DILocation(line: 60, column: 5, scope: !108)
!125 = !DILocation(line: 64, column: 5, scope: !108, atomGroup: 3, atomRank: 1)
!126 = !DILocation(line: 67, column: 21, scope: !127, atomGroup: 4, atomRank: 1)
!127 = distinct !DILexicalBlock(scope: !108, file: !109, line: 64, column: 20)
!128 = !DILocation(line: 68, column: 19, scope: !127, atomGroup: 5, atomRank: 1)
!129 = !DILocation(line: 69, column: 20, scope: !127, atomGroup: 6, atomRank: 1)
!130 = !DILocation(line: 70, column: 17, scope: !127, atomGroup: 7, atomRank: 2)
!131 = !DILocation(line: 70, column: 15, scope: !127, atomGroup: 7, atomRank: 1)
!132 = distinct !DIAssignID()
!133 = !DILocation(line: 71, column: 17, scope: !127, atomGroup: 8, atomRank: 2)
!134 = !DILocation(line: 71, column: 13, scope: !127)
!135 = !DILocation(line: 71, column: 15, scope: !127, atomGroup: 8, atomRank: 1)
!136 = distinct !DIAssignID()
!137 = !DILocation(line: 72, column: 17, scope: !127, atomGroup: 9, atomRank: 2)
!138 = !DILocation(line: 72, column: 13, scope: !127)
!139 = !DILocation(line: 72, column: 15, scope: !127, atomGroup: 9, atomRank: 1)
!140 = distinct !DIAssignID()
!141 = !DILocation(line: 73, column: 19, scope: !127)
!142 = !DILocation(line: 73, column: 35, scope: !127)
!143 = !DILocation(line: 73, column: 51, scope: !127, atomGroup: 10, atomRank: 2)
!144 = !DILocation(line: 73, column: 15, scope: !127, atomGroup: 10, atomRank: 1)
!145 = distinct !DIAssignID()
!146 = !DILocation(line: 74, column: 19, scope: !127)
!147 = !DILocation(line: 74, column: 35, scope: !127)
!148 = !DILocation(line: 74, column: 51, scope: !127, atomGroup: 11, atomRank: 2)
!149 = !DILocation(line: 74, column: 13, scope: !127)
!150 = !DILocation(line: 74, column: 15, scope: !127, atomGroup: 11, atomRank: 1)
!151 = distinct !DIAssignID()
!152 = !DILocation(line: 75, column: 19, scope: !127)
!153 = !DILocation(line: 75, column: 35, scope: !127)
!154 = !DILocation(line: 75, column: 51, scope: !127, atomGroup: 12, atomRank: 2)
!155 = !DILocation(line: 75, column: 13, scope: !127)
!156 = !DILocation(line: 75, column: 15, scope: !127, atomGroup: 12, atomRank: 1)
!157 = distinct !DIAssignID()
!158 = !DILocation(line: 76, column: 9, scope: !127)
!159 = !DILocation(line: 78, column: 9, scope: !127, atomGroup: 14, atomRank: 1)
!160 = !DILocation(line: 85, column: 1, scope: !108)
!161 = !DILocation(line: 84, column: 5, scope: !108, atomGroup: 17, atomRank: 1)
!162 = !DISubprogram(name: "Gsc_GetFloat", scope: !163, file: !163, line: 116, type: !164, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!163 = !DIFile(filename: "include/sys/gsc.h", directory: "/src")
!164 = !DISubroutineType(types: !165)
!165 = !{!22}
!166 = !DISubprogram(name: "BtlFacade_SetFixedCamera", scope: !93, file: !93, line: 58, type: !167, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!167 = !DISubroutineType(types: !168)
!168 = !{null, !169, !169}
!169 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !31, size: 64)
!170 = distinct !DISubprogram(name: "BtlScriptCmd_ClearCamera", scope: !109, file: !109, line: 88, type: !110, scopeLine: 88, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !171, keyInstructions: true)
!171 = !{!172, !173}
!172 = !DILocalVariable(name: "phase", arg: 1, scope: !170, file: !109, line: 88, type: !52)
!173 = !DILocalVariable(name: "taskWork", arg: 2, scope: !170, file: !109, line: 88, type: !112)
!174 = !DILocation(line: 0, scope: !170)
!175 = !DILocation(line: 89, column: 20, scope: !176, atomGroup: 1, atomRank: 1)
!176 = distinct !DILexicalBlock(scope: !170, file: !109, line: 89, column: 9)
!177 = !DILocation(line: 90, column: 9, scope: !178)
!178 = distinct !DILexicalBlock(scope: !176, file: !109, line: 89, column: 35)
!179 = !DILocation(line: 91, column: 5, scope: !178)
!180 = !DILocation(line: 92, column: 5, scope: !170, atomGroup: 3, atomRank: 1)
!181 = !DISubprogram(name: "BtlFacade_ClearFixedCamera", scope: !93, file: !93, line: 60, type: !182, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!182 = !DISubroutineType(types: !183)
!183 = !{null}
!184 = distinct !DISubprogram(name: "BtlScriptCmd_ShakeCamera", scope: !109, file: !109, line: 96, type: !110, scopeLine: 96, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !185, keyInstructions: true)
!185 = !{!186, !187, !188, !189}
!186 = !DILocalVariable(name: "phase", arg: 1, scope: !184, file: !109, line: 96, type: !52)
!187 = !DILocalVariable(name: "taskWork", arg: 2, scope: !184, file: !109, line: 96, type: !112)
!188 = !DILocalVariable(name: "ret", scope: !184, file: !109, line: 97, type: !9)
!189 = !DILocalVariable(name: "time", scope: !184, file: !109, line: 98, type: !22)
!190 = !DILocation(line: 0, scope: !184)
!191 = !DILocation(line: 100, column: 5, scope: !184, atomGroup: 2, atomRank: 1)
!192 = !DILocation(line: 102, column: 16, scope: !193, atomGroup: 3, atomRank: 2)
!193 = distinct !DILexicalBlock(scope: !184, file: !109, line: 100, column: 20)
!194 = !DILocation(line: 103, column: 9, scope: !193)
!195 = !DILocation(line: 104, column: 13, scope: !196)
!196 = distinct !DILexicalBlock(scope: !193, file: !109, line: 104, column: 13)
!197 = !DILocation(line: 104, column: 13, scope: !196, atomGroup: 4, atomRank: 2)
!198 = !DILocation(line: 104, column: 13, scope: !196, atomGroup: 4, atomRank: 1)
!199 = !DILocation(line: 105, column: 34, scope: !200, atomGroup: 5, atomRank: 1)
!200 = distinct !DILexicalBlock(scope: !196, file: !109, line: 104, column: 34)
!201 = !DILocation(line: 106, column: 9, scope: !200)
!202 = !DILocation(line: 111, column: 9, scope: !193, atomGroup: 9, atomRank: 1)
!203 = !DILocation(line: 117, column: 5, scope: !184, atomGroup: 12, atomRank: 1)
!204 = !DISubprogram(name: "BtlFacade_ShakeCamera", scope: !93, file: !93, line: 57, type: !205, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!205 = !DISubroutineType(types: !206)
!206 = !{!9, !22}
!207 = !DISubprogram(name: "Gsc_FindOption", scope: !163, file: !163, line: 123, type: !208, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!208 = !DISubroutineType(types: !209)
!209 = !{!9, !210}
!210 = !DIDerivedType(tag: DW_TAG_typedef, name: "s8", file: !10, line: 13, baseType: !211)
!211 = !DIBasicType(name: "signed char", size: 8, encoding: DW_ATE_signed_char)
!212 = distinct !DISubprogram(name: "BtlScriptCmd_StopShake", scope: !109, file: !109, line: 121, type: !110, scopeLine: 121, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !213, keyInstructions: true)
!213 = !{!214, !215, !216}
!214 = !DILocalVariable(name: "phase", arg: 1, scope: !212, file: !109, line: 121, type: !52)
!215 = !DILocalVariable(name: "taskWork", arg: 2, scope: !212, file: !109, line: 121, type: !112)
!216 = !DILocalVariable(name: "work", scope: !217, file: !109, line: 123, type: !219)
!217 = distinct !DILexicalBlock(scope: !218, file: !109, line: 122, column: 35)
!218 = distinct !DILexicalBlock(scope: !212, file: !109, line: 122, column: 9)
!219 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !220, size: 32)
!220 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlScriptWork", file: !5, line: 111, baseType: !221)
!221 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlScriptWork", file: !5, line: 96, size: 24320, elements: !222)
!222 = !{!223, !224, !225, !226, !230, !242, !249, !250, !251, !252, !253, !272, !301, !306}
!223 = !DIDerivedType(tag: DW_TAG_member, name: "story", scope: !221, file: !5, line: 97, baseType: !9, size: 32)
!224 = !DIDerivedType(tag: DW_TAG_member, name: "textFile", scope: !221, file: !5, line: 98, baseType: !77, size: 32, offset: 32)
!225 = !DIDerivedType(tag: DW_TAG_member, name: "file8", scope: !221, file: !5, line: 99, baseType: !77, size: 32, offset: 64)
!226 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !221, file: !5, line: 100, baseType: !227, size: 2560, offset: 96)
!227 = !DICompositeType(tag: DW_TAG_array_type, baseType: !41, size: 2560, elements: !228)
!228 = !{!229}
!229 = !DISubrange(count: 320)
!230 = !DIDerivedType(tag: DW_TAG_member, name: "events", scope: !221, file: !5, line: 101, baseType: !231, size: 416, offset: 2656)
!231 = !DICompositeType(tag: DW_TAG_array_type, baseType: !232, size: 416, elements: !240)
!232 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlScriptEvent", file: !5, line: 25, baseType: !233)
!233 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlScriptEvent", file: !5, line: 19, size: 8, elements: !234)
!234 = !{!235, !236, !237, !238, !239}
!235 = !DIDerivedType(tag: DW_TAG_member, name: "present", scope: !233, file: !5, line: 20, baseType: !41, size: 1, flags: DIFlagBitField, extraData: i64 0)
!236 = !DIDerivedType(tag: DW_TAG_member, name: "group", scope: !233, file: !5, line: 21, baseType: !41, size: 3, offset: 1, flags: DIFlagBitField, extraData: i64 0)
!237 = !DIDerivedType(tag: DW_TAG_member, name: "cmd4B1", scope: !233, file: !5, line: 22, baseType: !41, size: 1, offset: 4, flags: DIFlagBitField, extraData: i64 0)
!238 = !DIDerivedType(tag: DW_TAG_member, name: "side", scope: !233, file: !5, line: 23, baseType: !41, size: 1, offset: 5, flags: DIFlagBitField, extraData: i64 0)
!239 = !DIDerivedType(tag: DW_TAG_member, name: "kind", scope: !233, file: !5, line: 24, baseType: !41, size: 2, offset: 6, flags: DIFlagBitField, extraData: i64 0)
!240 = !{!241}
!241 = !DISubrange(count: 52)
!242 = !DIDerivedType(tag: DW_TAG_member, name: "cur", scope: !221, file: !5, line: 102, baseType: !243, size: 64, offset: 3072)
!243 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlScriptStart", file: !5, line: 75, baseType: !244)
!244 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlScriptStart", file: !5, line: 72, size: 64, elements: !245)
!245 = !{!246, !247}
!246 = !DIDerivedType(tag: DW_TAG_member, name: "action", scope: !244, file: !5, line: 73, baseType: !9, size: 32)
!247 = !DIDerivedType(tag: DW_TAG_member, name: "event", scope: !244, file: !5, line: 74, baseType: !248, size: 32, offset: 32)
!248 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !232, size: 32)
!249 = !DIDerivedType(tag: DW_TAG_member, name: "textWindow", scope: !221, file: !5, line: 103, baseType: !62, size: 16, offset: 3136)
!250 = !DIDerivedType(tag: DW_TAG_member, name: "textId", scope: !221, file: !5, line: 104, baseType: !62, size: 16, offset: 3152)
!251 = !DIDerivedType(tag: DW_TAG_member, name: "shakeTime", scope: !221, file: !5, line: 105, baseType: !22, size: 32, offset: 3168)
!252 = !DIDerivedType(tag: DW_TAG_member, name: "cam", scope: !221, file: !5, line: 106, baseType: !4, size: 3584, offset: 3200)
!253 = !DIDerivedType(tag: DW_TAG_member, name: "pending", scope: !221, file: !5, line: 107, baseType: !254, size: 32, offset: 6784)
!254 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !255, size: 32)
!255 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlScriptRequest", file: !5, line: 85, baseType: !256)
!256 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlScriptRequest", file: !5, line: 78, size: 128, elements: !257)
!257 = !{!258, !259, !260}
!258 = !DIDerivedType(tag: DW_TAG_member, name: "kind", scope: !256, file: !5, line: 79, baseType: !9, size: 32)
!259 = !DIDerivedType(tag: DW_TAG_member, name: "trigger", scope: !256, file: !5, line: 80, baseType: !9, size: 32, offset: 32)
!260 = !DIDerivedType(tag: DW_TAG_member, name: "u", scope: !256, file: !5, line: 84, baseType: !261, size: 64, offset: 64)
!261 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !256, file: !5, line: 81, size: 64, elements: !262)
!262 = !{!263, !271}
!263 = !DIDerivedType(tag: DW_TAG_member, name: "line", scope: !261, file: !5, line: 82, baseType: !264, size: 64)
!264 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlScriptLine", file: !5, line: 69, baseType: !265)
!265 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlScriptLine", file: !5, line: 64, size: 64, elements: !266)
!266 = !{!267, !268, !269, !270}
!267 = !DIDerivedType(tag: DW_TAG_member, name: "enabled", scope: !265, file: !5, line: 65, baseType: !210, size: 8)
!268 = !DIDerivedType(tag: DW_TAG_member, name: "once", scope: !265, file: !5, line: 66, baseType: !210, size: 8, offset: 8)
!269 = !DIDerivedType(tag: DW_TAG_member, name: "timer", scope: !265, file: !5, line: 67, baseType: !62, size: 16, offset: 16)
!270 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !265, file: !5, line: 68, baseType: !9, size: 32, offset: 32)
!271 = !DIDerivedType(tag: DW_TAG_member, name: "start", scope: !261, file: !5, line: 83, baseType: !243, size: 64)
!272 = !DIDerivedType(tag: DW_TAG_member, name: "talk", scope: !221, file: !5, line: 108, baseType: !273, size: 17312, offset: 6816)
!273 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlScriptTalk", file: !5, line: 93, baseType: !274)
!274 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlScriptTalk", file: !5, line: 88, size: 17312, elements: !275)
!275 = !{!276, !287, !296, !300}
!276 = !DIDerivedType(tag: DW_TAG_member, name: "windows", scope: !274, file: !5, line: 89, baseType: !277, size: 1280)
!277 = !DICompositeType(tag: DW_TAG_array_type, baseType: !278, size: 1280, elements: !26)
!278 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlScriptWindow", file: !5, line: 50, baseType: !279)
!279 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlScriptWindow", file: !5, line: 46, size: 640, elements: !280)
!280 = !{!281, !285, !286}
!281 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !279, file: !5, line: 47, baseType: !282, size: 576)
!282 = !DICompositeType(tag: DW_TAG_array_type, baseType: !41, size: 576, elements: !283)
!283 = !{!284}
!284 = !DISubrange(count: 72)
!285 = !DIDerivedType(tag: DW_TAG_member, name: "unk48", scope: !279, file: !5, line: 48, baseType: !9, size: 32, offset: 576)
!286 = !DIDerivedType(tag: DW_TAG_member, name: "unk4C", scope: !279, file: !5, line: 49, baseType: !9, size: 32, offset: 608)
!287 = !DIDerivedType(tag: DW_TAG_member, name: "speakers", scope: !274, file: !5, line: 90, baseType: !288, size: 9600, offset: 1280)
!288 = !DICompositeType(tag: DW_TAG_array_type, baseType: !289, size: 9600, elements: !294)
!289 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlScriptSpeaker", file: !5, line: 61, baseType: !290)
!290 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlScriptSpeaker", file: !5, line: 58, size: 32, elements: !291)
!291 = !{!292, !293}
!292 = !DIDerivedType(tag: DW_TAG_member, name: "side", scope: !290, file: !5, line: 59, baseType: !62, size: 16)
!293 = !DIDerivedType(tag: DW_TAG_member, name: "member", scope: !290, file: !5, line: 60, baseType: !62, size: 16, offset: 16)
!294 = !{!295}
!295 = !DISubrange(count: 300)
!296 = !DIDerivedType(tag: DW_TAG_member, name: "requests", scope: !274, file: !5, line: 91, baseType: !297, size: 6400, offset: 10880)
!297 = !DICompositeType(tag: DW_TAG_array_type, baseType: !255, size: 6400, elements: !298)
!298 = !{!299}
!299 = !DISubrange(count: 50)
!300 = !DIDerivedType(tag: DW_TAG_member, name: "requestCount", scope: !274, file: !5, line: 92, baseType: !9, size: 32, offset: 17280)
!301 = !DIDerivedType(tag: DW_TAG_member, name: "voice", scope: !221, file: !5, line: 109, baseType: !302, size: 128, offset: 24128)
!302 = !DICompositeType(tag: DW_TAG_array_type, baseType: !303, size: 128, elements: !304)
!303 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !264, size: 32)
!304 = !{!305}
!305 = !DISubrange(count: 4)
!306 = !DIDerivedType(tag: DW_TAG_member, name: "unkBD8", scope: !221, file: !5, line: 110, baseType: !307, size: 64, offset: 24256)
!307 = !DICompositeType(tag: DW_TAG_array_type, baseType: !41, size: 64, elements: !86)
!308 = !DILocation(line: 0, scope: !212)
!309 = !DILocation(line: 122, column: 20, scope: !218, atomGroup: 1, atomRank: 1)
!310 = !DILocation(line: 0, scope: !217)
!311 = !DILocation(line: 125, column: 25, scope: !217, atomGroup: 4, atomRank: 1)
!312 = !DILocation(line: 126, column: 9, scope: !217)
!313 = !DILocation(line: 127, column: 5, scope: !217)
!314 = !DILocation(line: 128, column: 5, scope: !212, atomGroup: 5, atomRank: 1)
!315 = distinct !DISubprogram(name: "BtlScriptCmd_MoveCamera", scope: !109, file: !109, line: 133, type: !110, scopeLine: 133, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !316, keyInstructions: true)
!316 = !{!317, !318, !319, !320, !321, !322, !323, !324, !325, !326, !327, !328}
!317 = !DILocalVariable(name: "phase", arg: 1, scope: !315, file: !109, line: 133, type: !52)
!318 = !DILocalVariable(name: "taskWork", arg: 2, scope: !315, file: !109, line: 133, type: !112)
!319 = !DILocalVariable(name: "pos", scope: !315, file: !109, line: 134, type: !29)
!320 = !DILocalVariable(name: "rot", scope: !315, file: !109, line: 135, type: !29)
!321 = !DILocalVariable(name: "curPos", scope: !315, file: !109, line: 136, type: !29)
!322 = !DILocalVariable(name: "curRot", scope: !315, file: !109, line: 137, type: !29)
!323 = !DILocalVariable(name: "cam", scope: !315, file: !109, line: 138, type: !3)
!324 = !DILocalVariable(name: "ret", scope: !315, file: !109, line: 139, type: !9)
!325 = !DILocalVariable(name: "i", scope: !315, file: !109, line: 140, type: !9)
!326 = !DILocalVariable(name: "p", scope: !315, file: !109, line: 141, type: !3)
!327 = !DILocalVariable(name: "last", scope: !315, file: !109, line: 142, type: !3)
!328 = !DILocalVariable(name: "time", scope: !315, file: !109, line: 143, type: !22)
!329 = distinct !DIAssignID()
!330 = !DILocation(line: 0, scope: !315)
!331 = distinct !DIAssignID()
!332 = distinct !DIAssignID()
!333 = distinct !DIAssignID()
!334 = !DILocation(line: 134, column: 5, scope: !315)
!335 = !DILocation(line: 135, column: 5, scope: !315)
!336 = !DILocation(line: 136, column: 5, scope: !315)
!337 = !DILocation(line: 137, column: 5, scope: !315)
!338 = !DILocation(line: 145, column: 5, scope: !315, atomGroup: 3, atomRank: 1)
!339 = !DILocation(line: 147, column: 21, scope: !340, atomGroup: 4, atomRank: 1)
!340 = distinct !DILexicalBlock(scope: !315, file: !109, line: 145, column: 20)
!341 = !DILocation(line: 148, column: 19, scope: !340, atomGroup: 5, atomRank: 1)
!342 = !DILocation(line: 149, column: 20, scope: !340, atomGroup: 6, atomRank: 1)
!343 = !DILocation(line: 151, column: 31, scope: !344, atomGroup: 10, atomRank: 1)
!344 = distinct !DILexicalBlock(scope: !345, file: !109, line: 150, column: 34)
!345 = distinct !DILexicalBlock(scope: !340, file: !109, line: 150, column: 9)
!346 = !DILocation(line: 151, column: 31, scope: !344, atomGroup: 59, atomRank: 1)
!347 = !DILocation(line: 151, column: 31, scope: !344, atomGroup: 63, atomRank: 1)
!348 = !DILocation(line: 151, column: 31, scope: !344, atomGroup: 67, atomRank: 1)
!349 = !DILocation(line: 151, column: 31, scope: !344, atomGroup: 71, atomRank: 1)
!350 = !DILocation(line: 151, column: 31, scope: !344, atomGroup: 75, atomRank: 1)
!351 = !DILocation(line: 151, column: 31, scope: !344, atomGroup: 79, atomRank: 1)
!352 = !DILocation(line: 151, column: 31, scope: !344, atomGroup: 83, atomRank: 1)
!353 = !DILocation(line: 151, column: 31, scope: !344, atomGroup: 87, atomRank: 1)
!354 = !DILocation(line: 153, column: 13, scope: !355)
!355 = distinct !DILexicalBlock(scope: !340, file: !109, line: 153, column: 13)
!356 = !DILocation(line: 153, column: 13, scope: !355, atomGroup: 13, atomRank: 2)
!357 = !DILocation(line: 153, column: 13, scope: !355, atomGroup: 13, atomRank: 1)
!358 = !DILocation(line: 154, column: 13, scope: !359)
!359 = distinct !DILexicalBlock(scope: !355, file: !109, line: 153, column: 34)
!360 = !DILocation(line: 155, column: 13, scope: !359)
!361 = !DILocation(line: 156, column: 13, scope: !359)
!362 = !DILocation(line: 157, column: 30, scope: !359, atomGroup: 14, atomRank: 1)
!363 = !DILocation(line: 158, column: 31, scope: !359, atomGroup: 15, atomRank: 1)
!364 = !DILocation(line: 160, column: 25, scope: !365)
!365 = distinct !DILexicalBlock(scope: !359, file: !109, line: 160, column: 13)
!366 = !DILocation(line: 160, column: 25, scope: !365, atomGroup: 57, atomRank: 2)
!367 = !DILocation(line: 160, column: 13, scope: !359, atomGroup: 58, atomRank: 1)
!368 = !DILocation(line: 161, column: 18, scope: !369, atomGroup: 20, atomRank: 2)
!369 = distinct !DILexicalBlock(scope: !365, file: !109, line: 160, column: 60)
!370 = !DILocation(line: 162, column: 24, scope: !369, atomGroup: 21, atomRank: 2)
!371 = !DILocation(line: 163, column: 25, scope: !369, atomGroup: 22, atomRank: 2)
!372 = !DILocation(line: 163, column: 23, scope: !369, atomGroup: 22, atomRank: 1)
!373 = distinct !DIAssignID()
!374 = !DILocation(line: 164, column: 25, scope: !369, atomGroup: 23, atomRank: 2)
!375 = !DILocation(line: 164, column: 23, scope: !369, atomGroup: 23, atomRank: 1)
!376 = distinct !DIAssignID()
!377 = !DILocation(line: 165, column: 25, scope: !369, atomGroup: 24, atomRank: 2)
!378 = !DILocation(line: 165, column: 23, scope: !369, atomGroup: 24, atomRank: 1)
!379 = distinct !DIAssignID()
!380 = !DILocation(line: 166, column: 27, scope: !369)
!381 = !DILocation(line: 166, column: 43, scope: !369)
!382 = !DILocation(line: 166, column: 59, scope: !369, atomGroup: 25, atomRank: 2)
!383 = !DILocation(line: 166, column: 23, scope: !369, atomGroup: 25, atomRank: 1)
!384 = distinct !DIAssignID()
!385 = !DILocation(line: 167, column: 27, scope: !369)
!386 = !DILocation(line: 167, column: 43, scope: !369)
!387 = !DILocation(line: 167, column: 59, scope: !369, atomGroup: 26, atomRank: 2)
!388 = !DILocation(line: 167, column: 23, scope: !369, atomGroup: 26, atomRank: 1)
!389 = distinct !DIAssignID()
!390 = !DILocation(line: 168, column: 27, scope: !369)
!391 = !DILocation(line: 168, column: 43, scope: !369)
!392 = !DILocation(line: 168, column: 59, scope: !369, atomGroup: 27, atomRank: 2)
!393 = !DILocation(line: 168, column: 23, scope: !369, atomGroup: 27, atomRank: 1)
!394 = distinct !DIAssignID()
!395 = !DILocation(line: 169, column: 28, scope: !369)
!396 = !DILocation(line: 169, column: 38, scope: !369)
!397 = !DILocation(line: 169, column: 27, scope: !369)
!398 = !DILocation(line: 169, column: 17, scope: !369)
!399 = !DILocation(line: 170, column: 38, scope: !369)
!400 = !DILocation(line: 170, column: 27, scope: !369)
!401 = !DILocation(line: 170, column: 17, scope: !369)
!402 = !DILocation(line: 171, column: 33, scope: !369, atomGroup: 28, atomRank: 1)
!403 = !DILocation(line: 172, column: 27, scope: !369)
!404 = !DILocation(line: 172, column: 32, scope: !369, atomGroup: 29, atomRank: 1)
!405 = !DILocation(line: 173, column: 81, scope: !369, atomGroup: 30, atomRank: 2)
!406 = !DILocation(line: 160, column: 25, scope: !365, atomGroup: 18, atomRank: 2)
!407 = !DILocation(line: 160, column: 49, scope: !365, atomGroup: 18, atomRank: 1)
!408 = !DILocation(line: 160, column: 13, scope: !359, atomGroup: 19, atomRank: 1)
!409 = distinct !{!409, !410, !411}
!410 = !DILocation(line: 160, column: 13, scope: !359)
!411 = !DILocation(line: 174, column: 13, scope: !359)
!412 = !DILocation(line: 175, column: 25, scope: !359, atomGroup: 32, atomRank: 1)
!413 = !DILocation(line: 176, column: 9, scope: !359)
!414 = !DILocation(line: 177, column: 13, scope: !415)
!415 = distinct !DILexicalBlock(scope: !340, file: !109, line: 177, column: 13)
!416 = !DILocation(line: 177, column: 33, scope: !415, atomGroup: 33, atomRank: 2)
!417 = !DILocation(line: 177, column: 33, scope: !415, atomGroup: 33, atomRank: 1)
!418 = !DILocation(line: 182, column: 18, scope: !419)
!419 = distinct !DILexicalBlock(scope: !340, file: !109, line: 182, column: 13)
!420 = !DILocation(line: 182, column: 25, scope: !419, atomGroup: 36, atomRank: 2)
!421 = !DILocation(line: 182, column: 25, scope: !419, atomGroup: 36, atomRank: 1)
!422 = !DILocation(line: 187, column: 21, scope: !340, atomGroup: 39, atomRank: 1)
!423 = !DILocation(line: 188, column: 14, scope: !340)
!424 = !DILocation(line: 188, scope: !340, atomGroup: 40, atomRank: 1)
!425 = !DILocation(line: 189, column: 17, scope: !426)
!426 = distinct !DILexicalBlock(scope: !427, file: !109, line: 189, column: 17)
!427 = distinct !DILexicalBlock(scope: !428, file: !109, line: 188, column: 126)
!428 = distinct !DILexicalBlock(scope: !340, file: !109, line: 188, column: 9)
!429 = !DILocation(line: 189, column: 30, scope: !426)
!430 = !DILocation(line: 189, column: 36, scope: !426, atomGroup: 41, atomRank: 2)
!431 = !DILocation(line: 188, column: 97, scope: !428, atomGroup: 43, atomRank: 2)
!432 = !DILocation(line: 189, column: 36, scope: !426, atomGroup: 41, atomRank: 1)
!433 = distinct !{!433, !434, !435}
!434 = !DILocation(line: 188, column: 9, scope: !340)
!435 = !DILocation(line: 193, column: 9, scope: !340)
!436 = !DILocation(line: 190, column: 56, scope: !437)
!437 = distinct !DILexicalBlock(scope: !426, file: !109, line: 189, column: 42)
!438 = !DILocation(line: 190, column: 42, scope: !437)
!439 = !DILocation(line: 190, column: 61, scope: !437)
!440 = !DILocation(line: 190, column: 17, scope: !437)
!441 = !DILocation(line: 194, column: 9, scope: !340, atomGroup: 45, atomRank: 1)
!442 = !DILocation(line: 200, column: 1, scope: !315)
!443 = !DILocation(line: 199, column: 5, scope: !315, atomGroup: 48, atomRank: 1)
!444 = !DISubprogram(name: "BtlFacade_GetFixedCamera", scope: !93, file: !93, line: 59, type: !167, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!445 = !DISubprogram(name: "Vec4_Copy", scope: !109, file: !109, line: 30, type: !446, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!446 = !DISubroutineType(types: !447)
!447 = !{null, !448, !448}
!448 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !29, size: 64)
!449 = !DISubprogram(name: "Gsc_FindOptionN", scope: !163, file: !163, line: 124, type: !450, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!450 = !DISubroutineType(types: !451)
!451 = !{!9, !210, !9}
!452 = distinct !DISubprogram(name: "BtlScriptCmd_PlaceChar", scope: !109, file: !109, line: 203, type: !110, scopeLine: 203, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !453, keyInstructions: true)
!453 = !{!454, !455, !456, !459, !460}
!454 = !DILocalVariable(name: "phase", arg: 1, scope: !452, file: !109, line: 203, type: !52)
!455 = !DILocalVariable(name: "taskWork", arg: 2, scope: !452, file: !109, line: 203, type: !112)
!456 = !DILocalVariable(name: "pos", scope: !457, file: !109, line: 205, type: !29)
!457 = distinct !DILexicalBlock(scope: !458, file: !109, line: 204, column: 35)
!458 = distinct !DILexicalBlock(scope: !452, file: !109, line: 204, column: 9)
!459 = !DILocalVariable(name: "rot", scope: !457, file: !109, line: 206, type: !29)
!460 = !DILocalVariable(name: "side", scope: !457, file: !109, line: 207, type: !9)
!461 = distinct !DIAssignID()
!462 = !DILocation(line: 0, scope: !457)
!463 = distinct !DIAssignID()
!464 = !DILocation(line: 0, scope: !452)
!465 = !DILocation(line: 204, column: 20, scope: !458, atomGroup: 1, atomRank: 1)
!466 = !DILocation(line: 205, column: 9, scope: !457)
!467 = !DILocation(line: 206, column: 9, scope: !457)
!468 = !DILocation(line: 207, column: 23, scope: !457)
!469 = !DILocation(line: 207, column: 37, scope: !457)
!470 = !DILocation(line: 207, column: 44, scope: !457, atomGroup: 3, atomRank: 2)
!471 = !DILocation(line: 209, column: 17, scope: !457, atomGroup: 4, atomRank: 2)
!472 = !DILocation(line: 209, column: 15, scope: !457, atomGroup: 4, atomRank: 1)
!473 = distinct !DIAssignID()
!474 = !DILocation(line: 210, column: 17, scope: !457, atomGroup: 5, atomRank: 2)
!475 = !DILocation(line: 210, column: 13, scope: !457)
!476 = !DILocation(line: 210, column: 15, scope: !457, atomGroup: 5, atomRank: 1)
!477 = distinct !DIAssignID()
!478 = !DILocation(line: 211, column: 17, scope: !457, atomGroup: 6, atomRank: 2)
!479 = !DILocation(line: 211, column: 13, scope: !457)
!480 = !DILocation(line: 211, column: 15, scope: !457, atomGroup: 6, atomRank: 1)
!481 = distinct !DIAssignID()
!482 = !DILocation(line: 212, column: 13, scope: !457)
!483 = !DILocation(line: 212, column: 15, scope: !457, atomGroup: 7, atomRank: 1)
!484 = distinct !DIAssignID()
!485 = !DILocation(line: 213, column: 19, scope: !457)
!486 = !DILocation(line: 213, column: 35, scope: !457)
!487 = !DILocation(line: 213, column: 51, scope: !457, atomGroup: 8, atomRank: 2)
!488 = !DILocation(line: 213, column: 15, scope: !457, atomGroup: 8, atomRank: 1)
!489 = distinct !DIAssignID()
!490 = !DILocation(line: 214, column: 19, scope: !457)
!491 = !DILocation(line: 214, column: 35, scope: !457)
!492 = !DILocation(line: 214, column: 51, scope: !457, atomGroup: 9, atomRank: 2)
!493 = !DILocation(line: 214, column: 13, scope: !457)
!494 = !DILocation(line: 214, column: 15, scope: !457, atomGroup: 9, atomRank: 1)
!495 = distinct !DIAssignID()
!496 = !DILocation(line: 215, column: 19, scope: !457)
!497 = !DILocation(line: 215, column: 35, scope: !457)
!498 = !DILocation(line: 215, column: 51, scope: !457, atomGroup: 10, atomRank: 2)
!499 = !DILocation(line: 215, column: 13, scope: !457)
!500 = !DILocation(line: 215, column: 15, scope: !457, atomGroup: 10, atomRank: 1)
!501 = distinct !DIAssignID()
!502 = !DILocation(line: 216, column: 13, scope: !457)
!503 = !DILocation(line: 216, column: 15, scope: !457, atomGroup: 11, atomRank: 1)
!504 = distinct !DIAssignID()
!505 = !DILocation(line: 217, column: 9, scope: !457)
!506 = !DILocation(line: 218, column: 9, scope: !457)
!507 = !DILocation(line: 219, column: 5, scope: !458)
!508 = !DILocation(line: 219, column: 5, scope: !457)
!509 = !DILocation(line: 220, column: 5, scope: !452, atomGroup: 12, atomRank: 1)
!510 = !DISubprogram(name: "Gsc_GetInt", scope: !163, file: !163, line: 115, type: !511, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!511 = !DISubroutineType(types: !512)
!512 = !{!9}
!513 = !DISubprogram(name: "BtlFacade_SetCharPos", scope: !93, file: !93, line: 69, type: !514, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!514 = !DISubroutineType(types: !515)
!515 = !{null, !9, !169}
!516 = !DISubprogram(name: "BtlFacade_SetCharRot", scope: !93, file: !93, line: 70, type: !514, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!517 = distinct !DISubprogram(name: "BtlScriptCmd_SetCharPos", scope: !109, file: !109, line: 224, type: !110, scopeLine: 224, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !518, keyInstructions: true)
!518 = !{!519, !520, !521, !524}
!519 = !DILocalVariable(name: "phase", arg: 1, scope: !517, file: !109, line: 224, type: !52)
!520 = !DILocalVariable(name: "taskWork", arg: 2, scope: !517, file: !109, line: 224, type: !112)
!521 = !DILocalVariable(name: "pos", scope: !522, file: !109, line: 226, type: !29)
!522 = distinct !DILexicalBlock(scope: !523, file: !109, line: 225, column: 35)
!523 = distinct !DILexicalBlock(scope: !517, file: !109, line: 225, column: 9)
!524 = !DILocalVariable(name: "side", scope: !522, file: !109, line: 227, type: !9)
!525 = distinct !DIAssignID()
!526 = !DILocation(line: 0, scope: !522)
!527 = !DILocation(line: 0, scope: !517)
!528 = !DILocation(line: 225, column: 20, scope: !523, atomGroup: 1, atomRank: 1)
!529 = !DILocation(line: 226, column: 9, scope: !522)
!530 = !DILocation(line: 227, column: 23, scope: !522)
!531 = !DILocation(line: 227, column: 37, scope: !522)
!532 = !DILocation(line: 227, column: 44, scope: !522, atomGroup: 3, atomRank: 2)
!533 = !DILocation(line: 229, column: 17, scope: !522, atomGroup: 4, atomRank: 2)
!534 = !DILocation(line: 229, column: 15, scope: !522, atomGroup: 4, atomRank: 1)
!535 = distinct !DIAssignID()
!536 = !DILocation(line: 230, column: 17, scope: !522, atomGroup: 5, atomRank: 2)
!537 = !DILocation(line: 230, column: 13, scope: !522)
!538 = !DILocation(line: 230, column: 15, scope: !522, atomGroup: 5, atomRank: 1)
!539 = distinct !DIAssignID()
!540 = !DILocation(line: 231, column: 17, scope: !522, atomGroup: 6, atomRank: 2)
!541 = !DILocation(line: 231, column: 13, scope: !522)
!542 = !DILocation(line: 231, column: 15, scope: !522, atomGroup: 6, atomRank: 1)
!543 = distinct !DIAssignID()
!544 = !DILocation(line: 232, column: 13, scope: !522)
!545 = !DILocation(line: 232, column: 15, scope: !522, atomGroup: 7, atomRank: 1)
!546 = distinct !DIAssignID()
!547 = !DILocation(line: 233, column: 9, scope: !522)
!548 = !DILocation(line: 234, column: 5, scope: !523)
!549 = !DILocation(line: 234, column: 5, scope: !522)
!550 = !DILocation(line: 235, column: 5, scope: !517, atomGroup: 8, atomRank: 1)
!551 = distinct !DISubprogram(name: "BtlScriptCmd_SetCharDir", scope: !109, file: !109, line: 239, type: !110, scopeLine: 239, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !552, keyInstructions: true)
!552 = !{!553, !554, !555, !558}
!553 = !DILocalVariable(name: "phase", arg: 1, scope: !551, file: !109, line: 239, type: !52)
!554 = !DILocalVariable(name: "taskWork", arg: 2, scope: !551, file: !109, line: 239, type: !112)
!555 = !DILocalVariable(name: "rot", scope: !556, file: !109, line: 241, type: !29)
!556 = distinct !DILexicalBlock(scope: !557, file: !109, line: 240, column: 35)
!557 = distinct !DILexicalBlock(scope: !551, file: !109, line: 240, column: 9)
!558 = !DILocalVariable(name: "side", scope: !556, file: !109, line: 242, type: !9)
!559 = distinct !DIAssignID()
!560 = !DILocation(line: 0, scope: !556)
!561 = !DILocation(line: 0, scope: !551)
!562 = !DILocation(line: 240, column: 20, scope: !557, atomGroup: 1, atomRank: 1)
!563 = !DILocation(line: 241, column: 9, scope: !556)
!564 = !DILocation(line: 242, column: 23, scope: !556)
!565 = !DILocation(line: 242, column: 37, scope: !556)
!566 = !DILocation(line: 242, column: 44, scope: !556, atomGroup: 3, atomRank: 2)
!567 = !DILocation(line: 244, column: 19, scope: !556)
!568 = !DILocation(line: 244, column: 35, scope: !556)
!569 = !DILocation(line: 244, column: 51, scope: !556, atomGroup: 4, atomRank: 2)
!570 = !DILocation(line: 244, column: 15, scope: !556, atomGroup: 4, atomRank: 1)
!571 = distinct !DIAssignID()
!572 = !DILocation(line: 245, column: 19, scope: !556)
!573 = !DILocation(line: 245, column: 35, scope: !556)
!574 = !DILocation(line: 245, column: 51, scope: !556, atomGroup: 5, atomRank: 2)
!575 = !DILocation(line: 245, column: 13, scope: !556)
!576 = !DILocation(line: 245, column: 15, scope: !556, atomGroup: 5, atomRank: 1)
!577 = distinct !DIAssignID()
!578 = !DILocation(line: 246, column: 19, scope: !556)
!579 = !DILocation(line: 246, column: 35, scope: !556)
!580 = !DILocation(line: 246, column: 51, scope: !556, atomGroup: 6, atomRank: 2)
!581 = !DILocation(line: 246, column: 13, scope: !556)
!582 = !DILocation(line: 246, column: 15, scope: !556, atomGroup: 6, atomRank: 1)
!583 = distinct !DIAssignID()
!584 = !DILocation(line: 247, column: 13, scope: !556)
!585 = !DILocation(line: 247, column: 15, scope: !556, atomGroup: 7, atomRank: 1)
!586 = distinct !DIAssignID()
!587 = !DILocation(line: 248, column: 9, scope: !556)
!588 = !DILocation(line: 249, column: 5, scope: !557)
!589 = !DILocation(line: 249, column: 5, scope: !556)
!590 = !DILocation(line: 250, column: 5, scope: !551, atomGroup: 8, atomRank: 1)
!591 = distinct !DISubprogram(name: "BtlScriptCmd_ClearCtrl100", scope: !109, file: !109, line: 254, type: !110, scopeLine: 254, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !592, keyInstructions: true)
!592 = !{!593, !594}
!593 = !DILocalVariable(name: "phase", arg: 1, scope: !591, file: !109, line: 254, type: !52)
!594 = !DILocalVariable(name: "taskWork", arg: 2, scope: !591, file: !109, line: 254, type: !112)
!595 = !DILocation(line: 0, scope: !591)
!596 = !DILocation(line: 255, column: 20, scope: !597, atomGroup: 1, atomRank: 1)
!597 = distinct !DILexicalBlock(scope: !591, file: !109, line: 255, column: 9)
!598 = !DILocation(line: 256, column: 35, scope: !599)
!599 = distinct !DILexicalBlock(scope: !597, file: !109, line: 255, column: 35)
!600 = !DILocation(line: 256, column: 49, scope: !599)
!601 = !DILocation(line: 256, column: 56, scope: !599)
!602 = !DILocation(line: 256, column: 9, scope: !599)
!603 = !DILocation(line: 257, column: 5, scope: !599)
!604 = !DILocation(line: 258, column: 5, scope: !591, atomGroup: 3, atomRank: 1)
!605 = !DISubprogram(name: "BtlFacade_ClearCtrl100", scope: !93, file: !93, line: 80, type: !606, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!606 = !DISubroutineType(types: !607)
!607 = !{null, !9}
!608 = distinct !DISubprogram(name: "BtlScriptCmd_SetCtrl100", scope: !109, file: !109, line: 262, type: !110, scopeLine: 262, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !609, keyInstructions: true)
!609 = !{!610, !611}
!610 = !DILocalVariable(name: "phase", arg: 1, scope: !608, file: !109, line: 262, type: !52)
!611 = !DILocalVariable(name: "taskWork", arg: 2, scope: !608, file: !109, line: 262, type: !112)
!612 = !DILocation(line: 0, scope: !608)
!613 = !DILocation(line: 263, column: 20, scope: !614, atomGroup: 1, atomRank: 1)
!614 = distinct !DILexicalBlock(scope: !608, file: !109, line: 263, column: 9)
!615 = !DILocation(line: 264, column: 33, scope: !616)
!616 = distinct !DILexicalBlock(scope: !614, file: !109, line: 263, column: 35)
!617 = !DILocation(line: 264, column: 47, scope: !616)
!618 = !DILocation(line: 264, column: 54, scope: !616)
!619 = !DILocation(line: 264, column: 9, scope: !616)
!620 = !DILocation(line: 265, column: 5, scope: !616)
!621 = !DILocation(line: 266, column: 5, scope: !608, atomGroup: 3, atomRank: 1)
!622 = !DISubprogram(name: "BtlFacade_SetCtrl100", scope: !93, file: !93, line: 81, type: !606, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!623 = distinct !DISubprogram(name: "BtlScriptCmd_SetCtrlFE", scope: !109, file: !109, line: 270, type: !110, scopeLine: 270, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !624, keyInstructions: true)
!624 = !{!625, !626}
!625 = !DILocalVariable(name: "phase", arg: 1, scope: !623, file: !109, line: 270, type: !52)
!626 = !DILocalVariable(name: "taskWork", arg: 2, scope: !623, file: !109, line: 270, type: !112)
!627 = !DILocation(line: 0, scope: !623)
!628 = !DILocation(line: 271, column: 20, scope: !629, atomGroup: 1, atomRank: 1)
!629 = distinct !DILexicalBlock(scope: !623, file: !109, line: 271, column: 9)
!630 = !DILocation(line: 272, column: 32, scope: !631)
!631 = distinct !DILexicalBlock(scope: !629, file: !109, line: 271, column: 35)
!632 = !DILocation(line: 272, column: 46, scope: !631)
!633 = !DILocation(line: 272, column: 53, scope: !631)
!634 = !DILocation(line: 272, column: 9, scope: !631)
!635 = !DILocation(line: 273, column: 5, scope: !631)
!636 = !DILocation(line: 274, column: 5, scope: !623, atomGroup: 3, atomRank: 1)
!637 = !DISubprogram(name: "BtlFacade_SetCtrlFE", scope: !93, file: !93, line: 75, type: !606, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!638 = distinct !DISubprogram(name: "BtlScriptCmd_SetCtrlFF", scope: !109, file: !109, line: 278, type: !110, scopeLine: 278, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !639, keyInstructions: true)
!639 = !{!640, !641}
!640 = !DILocalVariable(name: "phase", arg: 1, scope: !638, file: !109, line: 278, type: !52)
!641 = !DILocalVariable(name: "taskWork", arg: 2, scope: !638, file: !109, line: 278, type: !112)
!642 = !DILocation(line: 0, scope: !638)
!643 = !DILocation(line: 279, column: 20, scope: !644, atomGroup: 1, atomRank: 1)
!644 = distinct !DILexicalBlock(scope: !638, file: !109, line: 279, column: 9)
!645 = !DILocation(line: 280, column: 32, scope: !646)
!646 = distinct !DILexicalBlock(scope: !644, file: !109, line: 279, column: 35)
!647 = !DILocation(line: 280, column: 46, scope: !646)
!648 = !DILocation(line: 280, column: 53, scope: !646)
!649 = !DILocation(line: 280, column: 9, scope: !646)
!650 = !DILocation(line: 281, column: 5, scope: !646)
!651 = !DILocation(line: 282, column: 5, scope: !638, atomGroup: 3, atomRank: 1)
!652 = !DISubprogram(name: "BtlFacade_SetCtrlFF", scope: !93, file: !93, line: 76, type: !606, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!653 = distinct !DISubprogram(name: "BtlScriptCmd_SetCtrl101", scope: !109, file: !109, line: 286, type: !110, scopeLine: 286, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !654, keyInstructions: true)
!654 = !{!655, !656}
!655 = !DILocalVariable(name: "phase", arg: 1, scope: !653, file: !109, line: 286, type: !52)
!656 = !DILocalVariable(name: "taskWork", arg: 2, scope: !653, file: !109, line: 286, type: !112)
!657 = !DILocation(line: 0, scope: !653)
!658 = !DILocation(line: 287, column: 15, scope: !659, atomGroup: 1, atomRank: 2)
!659 = distinct !DILexicalBlock(scope: !653, file: !109, line: 287, column: 9)
!660 = !DILocation(line: 287, column: 15, scope: !659, atomGroup: 1, atomRank: 1)
!661 = !DILocation(line: 288, column: 33, scope: !662)
!662 = distinct !DILexicalBlock(scope: !659, file: !109, line: 287, column: 21)
!663 = !DILocation(line: 288, column: 47, scope: !662)
!664 = !DILocation(line: 288, column: 54, scope: !662)
!665 = !DILocation(line: 288, column: 9, scope: !662)
!666 = !DILocation(line: 289, column: 5, scope: !662)
!667 = !DILocation(line: 290, column: 5, scope: !653, atomGroup: 2, atomRank: 1)
!668 = !DISubprogram(name: "BtlFacade_SetCtrl101", scope: !93, file: !93, line: 77, type: !606, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!669 = distinct !DISubprogram(name: "BtlScriptCmd_ClearCtrl101", scope: !109, file: !109, line: 294, type: !110, scopeLine: 294, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !670, keyInstructions: true)
!670 = !{!671, !672}
!671 = !DILocalVariable(name: "phase", arg: 1, scope: !669, file: !109, line: 294, type: !52)
!672 = !DILocalVariable(name: "taskWork", arg: 2, scope: !669, file: !109, line: 294, type: !112)
!673 = !DILocation(line: 0, scope: !669)
!674 = !DILocation(line: 295, column: 20, scope: !675, atomGroup: 1, atomRank: 1)
!675 = distinct !DILexicalBlock(scope: !669, file: !109, line: 295, column: 9)
!676 = !DILocation(line: 296, column: 35, scope: !677)
!677 = distinct !DILexicalBlock(scope: !675, file: !109, line: 295, column: 35)
!678 = !DILocation(line: 296, column: 49, scope: !677)
!679 = !DILocation(line: 296, column: 56, scope: !677)
!680 = !DILocation(line: 296, column: 9, scope: !677)
!681 = !DILocation(line: 297, column: 5, scope: !677)
!682 = !DILocation(line: 298, column: 5, scope: !669, atomGroup: 3, atomRank: 1)
!683 = !DISubprogram(name: "BtlFacade_ClearCtrl101", scope: !93, file: !93, line: 78, type: !606, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!684 = distinct !DISubprogram(name: "BtlScriptCmd_SetCtrl102", scope: !109, file: !109, line: 302, type: !110, scopeLine: 302, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !685, keyInstructions: true)
!685 = !{!686, !687}
!686 = !DILocalVariable(name: "phase", arg: 1, scope: !684, file: !109, line: 302, type: !52)
!687 = !DILocalVariable(name: "taskWork", arg: 2, scope: !684, file: !109, line: 302, type: !112)
!688 = !DILocation(line: 0, scope: !684)
!689 = !DILocation(line: 303, column: 20, scope: !690, atomGroup: 1, atomRank: 1)
!690 = distinct !DILexicalBlock(scope: !684, file: !109, line: 303, column: 9)
!691 = !DILocation(line: 304, column: 33, scope: !692)
!692 = distinct !DILexicalBlock(scope: !690, file: !109, line: 303, column: 35)
!693 = !DILocation(line: 304, column: 47, scope: !692)
!694 = !DILocation(line: 304, column: 54, scope: !692)
!695 = !DILocation(line: 304, column: 9, scope: !692)
!696 = !DILocation(line: 305, column: 5, scope: !692)
!697 = !DILocation(line: 306, column: 5, scope: !684, atomGroup: 3, atomRank: 1)
!698 = !DISubprogram(name: "BtlFacade_SetCtrl102", scope: !93, file: !93, line: 79, type: !606, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!699 = distinct !DISubprogram(name: "BtlScriptCmd_MoveChar", scope: !109, file: !109, line: 313, type: !110, scopeLine: 313, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !700, keyInstructions: true)
!700 = !{!701, !702, !703, !705, !706, !707, !708, !709, !710}
!701 = !DILocalVariable(name: "phase", arg: 1, scope: !699, file: !109, line: 313, type: !52)
!702 = !DILocalVariable(name: "taskWork", arg: 2, scope: !699, file: !109, line: 313, type: !112)
!703 = !DILocalVariable(name: "work", scope: !699, file: !109, line: 314, type: !704)
!704 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !9, size: 32)
!705 = !DILocalVariable(name: "ret", scope: !699, file: !109, line: 315, type: !9)
!706 = !DILocalVariable(name: "side", scope: !699, file: !109, line: 316, type: !9)
!707 = !DILocalVariable(name: "type", scope: !699, file: !109, line: 317, type: !9)
!708 = !DILocalVariable(name: "loop", scope: !699, file: !109, line: 318, type: !9)
!709 = !DILocalVariable(name: "done", scope: !699, file: !109, line: 319, type: !9)
!710 = !DILocalVariable(name: "value", scope: !699, file: !109, line: 320, type: !22)
!711 = !DILocation(line: 0, scope: !699)
!712 = !DILocation(line: 314, column: 33, scope: !699, atomGroup: 1, atomRank: 2)
!713 = !DILocation(line: 322, column: 5, scope: !699, atomGroup: 3, atomRank: 1)
!714 = !DILocation(line: 325, column: 19, scope: !715)
!715 = distinct !DILexicalBlock(scope: !699, file: !109, line: 322, column: 20)
!716 = !DILocation(line: 325, column: 33, scope: !715)
!717 = !DILocation(line: 325, column: 40, scope: !715, atomGroup: 4, atomRank: 2)
!718 = !DILocation(line: 327, column: 16, scope: !715, atomGroup: 6, atomRank: 2)
!719 = !DILocation(line: 328, column: 13, scope: !720)
!720 = distinct !DILexicalBlock(scope: !715, file: !109, line: 328, column: 13)
!721 = !DILocation(line: 328, column: 13, scope: !720, atomGroup: 7, atomRank: 2)
!722 = !DILocation(line: 328, column: 13, scope: !720, atomGroup: 7, atomRank: 1)
!723 = !DILocation(line: 329, column: 21, scope: !724, atomGroup: 8, atomRank: 2)
!724 = distinct !DILexicalBlock(scope: !720, file: !109, line: 328, column: 34)
!725 = !DILocation(line: 330, column: 9, scope: !724)
!726 = !DILocation(line: 0, scope: !715)
!727 = !DILocation(line: 332, column: 16, scope: !715)
!728 = !DILocation(line: 332, column: 36, scope: !715, atomGroup: 10, atomRank: 3)
!729 = !DILocation(line: 332, column: 36, scope: !715, atomGroup: 10, atomRank: 2)
!730 = !DILocation(line: 333, column: 13, scope: !731)
!731 = distinct !DILexicalBlock(scope: !715, file: !109, line: 333, column: 13)
!732 = !DILocation(line: 333, column: 13, scope: !731, atomGroup: 11, atomRank: 2)
!733 = !DILocation(line: 338, column: 9, scope: !715)
!734 = !DILocation(line: 339, column: 17, scope: !715, atomGroup: 14, atomRank: 1)
!735 = !DILocation(line: 340, column: 9, scope: !715)
!736 = !DILocation(line: 341, column: 19, scope: !737, atomGroup: 15, atomRank: 2)
!737 = distinct !DILexicalBlock(scope: !715, file: !109, line: 341, column: 13)
!738 = !DILocation(line: 341, column: 19, scope: !737, atomGroup: 15, atomRank: 1)
!739 = !DILocation(line: 346, column: 45, scope: !715)
!740 = !DILocation(line: 346, column: 15, scope: !715)
!741 = !DILocation(line: 346, column: 54, scope: !715, atomGroup: 18, atomRank: 3)
!742 = !DILocation(line: 346, column: 54, scope: !715, atomGroup: 18, atomRank: 2)
!743 = !DILocation(line: 347, column: 9, scope: !715, atomGroup: 19, atomRank: 1)
!744 = !DILocation(line: 352, column: 5, scope: !699, atomGroup: 22, atomRank: 1)
!745 = !DISubprogram(name: "BtlFacade_PlayCharMotion", scope: !109, file: !109, line: 35, type: !746, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!746 = !DISubroutineType(types: !747)
!747 = !{null, !9, !9, !9, !22}
!748 = !DISubprogram(name: "BtlFacade_IsCharMotionPlaying", scope: !93, file: !93, line: 72, type: !749, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!749 = !DISubroutineType(types: !750)
!750 = !{!9, !9}
!751 = distinct !DISubprogram(name: "BtlScriptCmd_StopCharMoves", scope: !109, file: !109, line: 356, type: !110, scopeLine: 356, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !752, keyInstructions: true)
!752 = !{!753, !754}
!753 = !DILocalVariable(name: "phase", arg: 1, scope: !751, file: !109, line: 356, type: !52)
!754 = !DILocalVariable(name: "taskWork", arg: 2, scope: !751, file: !109, line: 356, type: !112)
!755 = !DILocation(line: 0, scope: !751)
!756 = !DILocation(line: 357, column: 20, scope: !757, atomGroup: 1, atomRank: 1)
!757 = distinct !DILexicalBlock(scope: !751, file: !109, line: 357, column: 9)
!758 = !DILocation(line: 358, column: 9, scope: !759)
!759 = distinct !DILexicalBlock(scope: !757, file: !109, line: 357, column: 35)
!760 = !DILocation(line: 359, column: 9, scope: !759)
!761 = !DILocation(line: 360, column: 5, scope: !759)
!762 = !DILocation(line: 361, column: 5, scope: !751, atomGroup: 3, atomRank: 1)
!763 = !DISubprogram(name: "BtlFacade_StopCharMotion", scope: !93, file: !93, line: 74, type: !606, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!764 = distinct !DISubprogram(name: "BtlScriptCmd_FadeIn", scope: !109, file: !109, line: 366, type: !110, scopeLine: 366, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !765, keyInstructions: true)
!765 = !{!766, !767, !768, !776, !777}
!766 = !DILocalVariable(name: "phase", arg: 1, scope: !764, file: !109, line: 366, type: !52)
!767 = !DILocalVariable(name: "taskWork", arg: 2, scope: !764, file: !109, line: 366, type: !112)
!768 = !DILocalVariable(name: "work", scope: !764, file: !109, line: 367, type: !769)
!769 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !770, size: 32)
!770 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlScriptCmdFade", file: !45, line: 146, baseType: !771)
!771 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlScriptCmdFade", file: !45, line: 142, size: 96, elements: !772)
!772 = !{!773, !774, !775}
!773 = !DIDerivedType(tag: DW_TAG_member, name: "slot", scope: !771, file: !45, line: 143, baseType: !9, size: 32)
!774 = !DIDerivedType(tag: DW_TAG_member, name: "frames", scope: !771, file: !45, line: 144, baseType: !9, size: 32, offset: 32)
!775 = !DIDerivedType(tag: DW_TAG_member, name: "wait", scope: !771, file: !45, line: 145, baseType: !9, size: 32, offset: 64)
!776 = !DILocalVariable(name: "ret", scope: !764, file: !109, line: 368, type: !9)
!777 = !DILocalVariable(name: "time", scope: !764, file: !109, line: 369, type: !22)
!778 = !DILocation(line: 0, scope: !764)
!779 = !DILocation(line: 367, column: 46, scope: !764, atomGroup: 1, atomRank: 2)
!780 = !DILocation(line: 371, column: 5, scope: !764, atomGroup: 3, atomRank: 1)
!781 = !DILocation(line: 374, column: 16, scope: !782, atomGroup: 4, atomRank: 2)
!782 = distinct !DILexicalBlock(scope: !764, file: !109, line: 371, column: 20)
!783 = !DILocation(line: 375, column: 13, scope: !784)
!784 = distinct !DILexicalBlock(scope: !782, file: !109, line: 375, column: 13)
!785 = !DILocation(line: 375, column: 33, scope: !784, atomGroup: 5, atomRank: 2)
!786 = !DILocation(line: 0, scope: !784)
!787 = !DILocation(line: 380, column: 9, scope: !782)
!788 = !DILocation(line: 381, column: 15, scope: !782)
!789 = !DILocation(line: 381, column: 22, scope: !782, atomGroup: 8, atomRank: 1)
!790 = !DILocation(line: 382, column: 22, scope: !782, atomGroup: 9, atomRank: 2)
!791 = !DILocation(line: 382, column: 15, scope: !782)
!792 = !DILocation(line: 382, column: 20, scope: !782, atomGroup: 9, atomRank: 1)
!793 = !DILocation(line: 383, column: 24, scope: !794, atomGroup: 10, atomRank: 2)
!794 = distinct !DILexicalBlock(scope: !782, file: !109, line: 383, column: 13)
!795 = !DILocation(line: 383, column: 24, scope: !794, atomGroup: 10, atomRank: 1)
!796 = !DILocation(line: 388, column: 31, scope: !797)
!797 = distinct !DILexicalBlock(scope: !782, file: !109, line: 388, column: 13)
!798 = !DILocation(line: 388, column: 13, scope: !797)
!799 = !DILocation(line: 388, column: 13, scope: !797, atomGroup: 13, atomRank: 2)
!800 = !DILocation(line: 388, column: 13, scope: !797, atomGroup: 13, atomRank: 1)
!801 = !DILocation(line: 389, column: 25, scope: !802)
!802 = distinct !DILexicalBlock(scope: !797, file: !109, line: 388, column: 38)
!803 = !DILocation(line: 389, column: 32, scope: !802, atomGroup: 14, atomRank: 3)
!804 = !DILocation(line: 390, column: 25, scope: !802, atomGroup: 15, atomRank: 2)
!805 = !DILocation(line: 390, column: 25, scope: !802, atomGroup: 15, atomRank: 1)
!806 = !DILocation(line: 391, column: 9, scope: !802)
!807 = !DILocation(line: 394, column: 19, scope: !808)
!808 = distinct !DILexicalBlock(scope: !782, file: !109, line: 394, column: 13)
!809 = !DILocation(line: 394, column: 24, scope: !808, atomGroup: 17, atomRank: 2)
!810 = !DILocation(line: 394, column: 24, scope: !808, atomGroup: 17, atomRank: 1)
!811 = !DILocation(line: 395, column: 30, scope: !812)
!812 = distinct !DILexicalBlock(scope: !808, file: !109, line: 394, column: 30)
!813 = !DILocation(line: 395, column: 13, scope: !812)
!814 = !DILocation(line: 396, column: 9, scope: !812)
!815 = !DILocation(line: 401, column: 5, scope: !764, atomGroup: 20, atomRank: 1)
!816 = !DISubprogram(name: "Fade_Start", scope: !817, file: !817, line: 87, type: !818, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!817 = !DIFile(filename: "include/sys/fade.h", directory: "/src")
!818 = !DISubroutineType(types: !819)
!819 = !{null, !9, !9, !22}
!820 = !DISubprogram(name: "Fade_IsDone", scope: !817, file: !817, line: 86, type: !749, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!821 = !DISubprogram(name: "Fade_Reset", scope: !817, file: !817, line: 81, type: !606, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!822 = distinct !DISubprogram(name: "BtlScriptCmd_FadeOut", scope: !109, file: !109, line: 405, type: !110, scopeLine: 405, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !823, keyInstructions: true)
!823 = !{!824, !825, !826, !827, !828}
!824 = !DILocalVariable(name: "phase", arg: 1, scope: !822, file: !109, line: 405, type: !52)
!825 = !DILocalVariable(name: "taskWork", arg: 2, scope: !822, file: !109, line: 405, type: !112)
!826 = !DILocalVariable(name: "work", scope: !822, file: !109, line: 406, type: !769)
!827 = !DILocalVariable(name: "ret", scope: !822, file: !109, line: 407, type: !9)
!828 = !DILocalVariable(name: "time", scope: !822, file: !109, line: 408, type: !22)
!829 = !DILocation(line: 0, scope: !822)
!830 = !DILocation(line: 406, column: 46, scope: !822, atomGroup: 1, atomRank: 2)
!831 = !DILocation(line: 410, column: 5, scope: !822, atomGroup: 3, atomRank: 1)
!832 = !DILocation(line: 413, column: 16, scope: !833, atomGroup: 4, atomRank: 2)
!833 = distinct !DILexicalBlock(scope: !822, file: !109, line: 410, column: 20)
!834 = !DILocation(line: 414, column: 13, scope: !835)
!835 = distinct !DILexicalBlock(scope: !833, file: !109, line: 414, column: 13)
!836 = !DILocation(line: 414, column: 33, scope: !835, atomGroup: 5, atomRank: 2)
!837 = !DILocation(line: 0, scope: !835)
!838 = !DILocation(line: 419, column: 9, scope: !833)
!839 = !DILocation(line: 420, column: 15, scope: !833)
!840 = !DILocation(line: 420, column: 22, scope: !833, atomGroup: 8, atomRank: 1)
!841 = !DILocation(line: 421, column: 22, scope: !833, atomGroup: 9, atomRank: 2)
!842 = !DILocation(line: 421, column: 15, scope: !833)
!843 = !DILocation(line: 421, column: 20, scope: !833, atomGroup: 9, atomRank: 1)
!844 = !DILocation(line: 422, column: 24, scope: !845, atomGroup: 10, atomRank: 2)
!845 = distinct !DILexicalBlock(scope: !833, file: !109, line: 422, column: 13)
!846 = !DILocation(line: 422, column: 24, scope: !845, atomGroup: 10, atomRank: 1)
!847 = !DILocation(line: 427, column: 31, scope: !848)
!848 = distinct !DILexicalBlock(scope: !833, file: !109, line: 427, column: 13)
!849 = !DILocation(line: 427, column: 13, scope: !848)
!850 = !DILocation(line: 427, column: 13, scope: !848, atomGroup: 13, atomRank: 2)
!851 = !DILocation(line: 427, column: 13, scope: !848, atomGroup: 13, atomRank: 1)
!852 = !DILocation(line: 428, column: 25, scope: !853)
!853 = distinct !DILexicalBlock(scope: !848, file: !109, line: 427, column: 38)
!854 = !DILocation(line: 428, column: 32, scope: !853, atomGroup: 14, atomRank: 3)
!855 = !DILocation(line: 429, column: 25, scope: !853, atomGroup: 15, atomRank: 2)
!856 = !DILocation(line: 429, column: 25, scope: !853, atomGroup: 15, atomRank: 1)
!857 = !DILocation(line: 430, column: 9, scope: !853)
!858 = !DILocation(line: 433, column: 19, scope: !859)
!859 = distinct !DILexicalBlock(scope: !833, file: !109, line: 433, column: 13)
!860 = !DILocation(line: 433, column: 24, scope: !859, atomGroup: 17, atomRank: 2)
!861 = !DILocation(line: 433, column: 24, scope: !859, atomGroup: 17, atomRank: 1)
!862 = !DILocation(line: 434, column: 30, scope: !863)
!863 = distinct !DILexicalBlock(scope: !859, file: !109, line: 433, column: 30)
!864 = !DILocation(line: 434, column: 13, scope: !863)
!865 = !DILocation(line: 435, column: 9, scope: !863)
!866 = !DILocation(line: 440, column: 5, scope: !822, atomGroup: 20, atomRank: 1)
!867 = distinct !DISubprogram(name: "BtlScriptCmd_ResetFades", scope: !109, file: !109, line: 444, type: !110, scopeLine: 444, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !868, keyInstructions: true)
!868 = !{!869, !870}
!869 = !DILocalVariable(name: "phase", arg: 1, scope: !867, file: !109, line: 444, type: !52)
!870 = !DILocalVariable(name: "taskWork", arg: 2, scope: !867, file: !109, line: 444, type: !112)
!871 = !DILocation(line: 0, scope: !867)
!872 = !DILocation(line: 445, column: 20, scope: !873, atomGroup: 1, atomRank: 1)
!873 = distinct !DILexicalBlock(scope: !867, file: !109, line: 445, column: 9)
!874 = !DILocation(line: 446, column: 9, scope: !875)
!875 = distinct !DILexicalBlock(scope: !873, file: !109, line: 445, column: 35)
!876 = !DILocation(line: 447, column: 9, scope: !875)
!877 = !DILocation(line: 448, column: 5, scope: !875)
!878 = !DILocation(line: 449, column: 5, scope: !867, atomGroup: 3, atomRank: 1)
!879 = distinct !DISubprogram(name: "BtlScriptCmd_Nop1301", scope: !109, file: !109, line: 453, type: !110, scopeLine: 453, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !880, keyInstructions: true)
!880 = !{!881, !882}
!881 = !DILocalVariable(name: "phase", arg: 1, scope: !879, file: !109, line: 453, type: !52)
!882 = !DILocalVariable(name: "taskWork", arg: 2, scope: !879, file: !109, line: 453, type: !112)
!883 = !DILocation(line: 0, scope: !879)
!884 = !DILocation(line: 454, column: 5, scope: !879, atomGroup: 1, atomRank: 1)
!885 = distinct !DISubprogram(name: "BtlScriptCmd_LoadText", scope: !109, file: !109, line: 458, type: !110, scopeLine: 458, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !886, keyInstructions: true)
!886 = !{!887, !888, !889}
!887 = !DILocalVariable(name: "phase", arg: 1, scope: !885, file: !109, line: 458, type: !52)
!888 = !DILocalVariable(name: "taskWork", arg: 2, scope: !885, file: !109, line: 458, type: !112)
!889 = !DILocalVariable(name: "base", scope: !890, file: !109, line: 460, type: !9)
!890 = distinct !DILexicalBlock(scope: !891, file: !109, line: 459, column: 35)
!891 = distinct !DILexicalBlock(scope: !885, file: !109, line: 459, column: 9)
!892 = !DILocation(line: 0, scope: !885)
!893 = !DILocation(line: 459, column: 20, scope: !891, atomGroup: 1, atomRank: 1)
!894 = !DILocation(line: 0, scope: !890)
!895 = !DILocation(line: 463, column: 17, scope: !890)
!896 = !DILocation(line: 463, column: 28, scope: !890, atomGroup: 4, atomRank: 2)
!897 = !DILocation(line: 463, column: 9, scope: !890, atomGroup: 4, atomRank: 1)
!898 = !DILocation(line: 471, column: 42, scope: !890)
!899 = !DILocation(line: 471, column: 40, scope: !890)
!900 = !DILocation(line: 471, column: 9, scope: !890)
!901 = !DILocation(line: 472, column: 5, scope: !890)
!902 = !DILocation(line: 473, column: 5, scope: !885, atomGroup: 9, atomRank: 1)
!903 = !DISubprogram(name: "BtlScript_RequestTextFile", scope: !5, file: !5, line: 125, type: !606, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!904 = !DISubprogram(name: "BtlScript_GetStory", scope: !5, file: !5, line: 124, type: !511, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!905 = distinct !DISubprogram(name: "BtlScriptCmd_LoadFile8", scope: !109, file: !109, line: 477, type: !110, scopeLine: 477, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !906, keyInstructions: true)
!906 = !{!907, !908, !909}
!907 = !DILocalVariable(name: "phase", arg: 1, scope: !905, file: !109, line: 477, type: !52)
!908 = !DILocalVariable(name: "taskWork", arg: 2, scope: !905, file: !109, line: 477, type: !112)
!909 = !DILocalVariable(name: "base", scope: !910, file: !109, line: 479, type: !9)
!910 = distinct !DILexicalBlock(scope: !911, file: !109, line: 478, column: 35)
!911 = distinct !DILexicalBlock(scope: !905, file: !109, line: 478, column: 9)
!912 = !DILocation(line: 0, scope: !905)
!913 = !DILocation(line: 478, column: 20, scope: !911, atomGroup: 1, atomRank: 1)
!914 = !DILocation(line: 481, column: 13, scope: !915)
!915 = distinct !DILexicalBlock(scope: !910, file: !109, line: 481, column: 13)
!916 = !DILocation(line: 481, column: 24, scope: !915)
!917 = !DILocation(line: 481, column: 30, scope: !915)
!918 = !DILocation(line: 481, column: 30, scope: !915, atomGroup: 3, atomRank: 2)
!919 = !DILocation(line: 0, scope: !910)
!920 = !DILocation(line: 486, column: 39, scope: !910)
!921 = !DILocation(line: 486, column: 37, scope: !910)
!922 = !DILocation(line: 486, column: 9, scope: !910)
!923 = !DILocation(line: 487, column: 5, scope: !910)
!924 = !DILocation(line: 488, column: 5, scope: !905, atomGroup: 6, atomRank: 1)
!925 = !DISubprogram(name: "BtlScript_RequestFile8", scope: !5, file: !5, line: 127, type: !606, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!926 = distinct !DISubprogram(name: "BtlScriptCmd_SetWindow", scope: !109, file: !109, line: 493, type: !110, scopeLine: 493, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !927, keyInstructions: true)
!927 = !{!928, !929, !930, !933, !934, !935, !936}
!928 = !DILocalVariable(name: "phase", arg: 1, scope: !926, file: !109, line: 493, type: !52)
!929 = !DILocalVariable(name: "taskWork", arg: 2, scope: !926, file: !109, line: 493, type: !112)
!930 = !DILocalVariable(name: "win", scope: !931, file: !109, line: 495, type: !43)
!931 = distinct !DILexicalBlock(scope: !932, file: !109, line: 494, column: 35)
!932 = distinct !DILexicalBlock(scope: !926, file: !109, line: 494, column: 9)
!933 = !DILocalVariable(name: "r", scope: !931, file: !109, line: 496, type: !41)
!934 = !DILocalVariable(name: "g", scope: !931, file: !109, line: 497, type: !41)
!935 = !DILocalVariable(name: "b", scope: !931, file: !109, line: 498, type: !41)
!936 = !DILocalVariable(name: "a", scope: !931, file: !109, line: 499, type: !9)
!937 = !DILocation(line: 0, scope: !926)
!938 = !DILocation(line: 494, column: 20, scope: !932, atomGroup: 1, atomRank: 1)
!939 = !DILocation(line: 501, column: 9, scope: !931)
!940 = !DILocation(line: 502, column: 13, scope: !941)
!941 = distinct !DILexicalBlock(scope: !931, file: !109, line: 502, column: 13)
!942 = !DILocation(line: 502, column: 26, scope: !941, atomGroup: 3, atomRank: 2)
!943 = !DILocation(line: 502, column: 26, scope: !941, atomGroup: 3, atomRank: 1)
!944 = !DILocation(line: 503, column: 13, scope: !945)
!945 = distinct !DILexicalBlock(scope: !941, file: !109, line: 502, column: 32)
!946 = !DILocation(line: 504, column: 77, scope: !945)
!947 = !DILocation(line: 504, column: 57, scope: !945, atomGroup: 4, atomRank: 3)
!948 = !DILocation(line: 504, column: 19, scope: !945, atomGroup: 4, atomRank: 2)
!949 = !DILocation(line: 0, scope: !931)
!950 = !DILocation(line: 505, column: 21, scope: !945)
!951 = !DILocation(line: 505, column: 20, scope: !945, atomGroup: 5, atomRank: 1)
!952 = !DILocation(line: 506, column: 13, scope: !945)
!953 = !DILocation(line: 507, column: 22, scope: !945, atomGroup: 6, atomRank: 2)
!954 = !DILocation(line: 507, column: 18, scope: !945)
!955 = !DILocation(line: 507, column: 20, scope: !945, atomGroup: 6, atomRank: 1)
!956 = !DILocation(line: 508, column: 22, scope: !945, atomGroup: 7, atomRank: 2)
!957 = !DILocation(line: 508, column: 18, scope: !945)
!958 = !DILocation(line: 508, column: 20, scope: !945, atomGroup: 7, atomRank: 1)
!959 = !DILocation(line: 509, column: 13, scope: !945)
!960 = !DILocation(line: 510, column: 27, scope: !945, atomGroup: 8, atomRank: 2)
!961 = !DILocation(line: 510, column: 25, scope: !945, atomGroup: 8, atomRank: 1)
!962 = !DILocation(line: 511, column: 27, scope: !945, atomGroup: 9, atomRank: 2)
!963 = !DILocation(line: 511, column: 18, scope: !945)
!964 = !DILocation(line: 511, column: 25, scope: !945, atomGroup: 9, atomRank: 1)
!965 = !DILocation(line: 512, column: 13, scope: !945)
!966 = !DILocation(line: 513, column: 25, scope: !945, atomGroup: 10, atomRank: 2)
!967 = !DILocation(line: 513, column: 18, scope: !945)
!968 = !DILocation(line: 513, column: 23, scope: !945, atomGroup: 10, atomRank: 1)
!969 = !DILocation(line: 514, column: 13, scope: !945)
!970 = !DILocation(line: 515, column: 17, scope: !945, atomGroup: 11, atomRank: 3)
!971 = !DILocation(line: 516, column: 17, scope: !945, atomGroup: 12, atomRank: 3)
!972 = !DILocation(line: 517, column: 17, scope: !945, atomGroup: 13, atomRank: 3)
!973 = !DILocation(line: 518, column: 17, scope: !945, atomGroup: 14, atomRank: 2)
!974 = !DILocation(line: 519, column: 26, scope: !945)
!975 = !DILocation(line: 519, column: 33, scope: !945)
!976 = !DILocation(line: 519, column: 28, scope: !945)
!977 = !DILocation(line: 519, column: 46, scope: !945)
!978 = !DILocation(line: 519, column: 58, scope: !945)
!979 = !DILocation(line: 519, column: 53, scope: !945)
!980 = !DILocation(line: 519, column: 40, scope: !945, atomGroup: 15, atomRank: 2)
!981 = !DILocation(line: 519, column: 18, scope: !945)
!982 = !DILocation(line: 519, column: 24, scope: !945, atomGroup: 15, atomRank: 1)
!983 = !DILocation(line: 520, column: 13, scope: !945)
!984 = !DILocation(line: 521, column: 26, scope: !945, atomGroup: 16, atomRank: 2)
!985 = !DILocation(line: 521, column: 18, scope: !945)
!986 = !DILocation(line: 521, column: 24, scope: !945, atomGroup: 16, atomRank: 1)
!987 = !DILocation(line: 522, column: 26, scope: !945, atomGroup: 17, atomRank: 2)
!988 = !DILocation(line: 522, column: 18, scope: !945)
!989 = !DILocation(line: 522, column: 24, scope: !945, atomGroup: 17, atomRank: 1)
!990 = !DILocation(line: 523, column: 13, scope: !945)
!991 = !DILocation(line: 524, column: 26, scope: !945, atomGroup: 18, atomRank: 2)
!992 = !DILocation(line: 524, column: 18, scope: !945)
!993 = !DILocation(line: 524, column: 24, scope: !945, atomGroup: 18, atomRank: 1)
!994 = !DILocation(line: 525, column: 13, scope: !945)
!995 = !DILocation(line: 526, column: 26, scope: !945, atomGroup: 19, atomRank: 2)
!996 = !DILocation(line: 526, column: 18, scope: !945)
!997 = !DILocation(line: 526, column: 24, scope: !945, atomGroup: 19, atomRank: 1)
!998 = !DILocation(line: 527, column: 13, scope: !945)
!999 = !DILocation(line: 528, column: 26, scope: !945, atomGroup: 20, atomRank: 3)
!1000 = !DILocation(line: 528, column: 26, scope: !945, atomGroup: 20, atomRank: 2)
!1001 = !DILocation(line: 528, column: 18, scope: !945)
!1002 = !DILocation(line: 528, column: 24, scope: !945, atomGroup: 20, atomRank: 1)
!1003 = !DILocation(line: 529, column: 26, scope: !945, atomGroup: 21, atomRank: 3)
!1004 = !DILocation(line: 529, column: 26, scope: !945, atomGroup: 21, atomRank: 2)
!1005 = !DILocation(line: 529, column: 18, scope: !945)
!1006 = !DILocation(line: 529, column: 24, scope: !945, atomGroup: 21, atomRank: 1)
!1007 = !DILocation(line: 530, column: 13, scope: !945)
!1008 = !DILocation(line: 531, column: 17, scope: !945, atomGroup: 22, atomRank: 3)
!1009 = !DILocation(line: 532, column: 17, scope: !945, atomGroup: 23, atomRank: 3)
!1010 = !DILocation(line: 533, column: 17, scope: !945, atomGroup: 24, atomRank: 3)
!1011 = !DILocation(line: 534, column: 17, scope: !945, atomGroup: 25, atomRank: 2)
!1012 = !DILocation(line: 535, column: 28, scope: !945)
!1013 = !DILocation(line: 535, column: 35, scope: !945)
!1014 = !DILocation(line: 535, column: 30, scope: !945)
!1015 = !DILocation(line: 535, column: 48, scope: !945)
!1016 = !DILocation(line: 535, column: 60, scope: !945)
!1017 = !DILocation(line: 535, column: 55, scope: !945)
!1018 = !DILocation(line: 535, column: 42, scope: !945, atomGroup: 26, atomRank: 2)
!1019 = !DILocation(line: 535, column: 18, scope: !945)
!1020 = !DILocation(line: 535, column: 26, scope: !945, atomGroup: 26, atomRank: 1)
!1021 = !DILocation(line: 536, column: 9, scope: !945)
!1022 = !DILocation(line: 538, column: 5, scope: !926, atomGroup: 27, atomRank: 1)
!1023 = !DISubprogram(name: "BtlScript_GetWindow", scope: !5, file: !5, line: 129, type: !1024, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1024 = !DISubroutineType(types: !1025)
!1025 = !{!1026, !9}
!1026 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !278, size: 64)
!1027 = !DISubprogram(name: "Gsc_GetIntOr", scope: !163, file: !163, line: 118, type: !749, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1028 = !DISubprogram(name: "Font_GetStyle", scope: !109, file: !109, line: 42, type: !1029, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1029 = !DISubroutineType(types: !1030)
!1030 = !{!1031}
!1031 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !44, size: 64)
!1032 = !DISubprogram(name: "Gsc_GetFloatOr", scope: !163, file: !163, line: 119, type: !1033, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1033 = !DISubroutineType(types: !1034)
!1034 = !{!22, !22}
!1035 = distinct !DISubprogram(name: "BtlScriptCmd_PlayBgm", scope: !109, file: !109, line: 542, type: !110, scopeLine: 542, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1036, keyInstructions: true)
!1036 = !{!1037, !1038}
!1037 = !DILocalVariable(name: "phase", arg: 1, scope: !1035, file: !109, line: 542, type: !52)
!1038 = !DILocalVariable(name: "taskWork", arg: 2, scope: !1035, file: !109, line: 542, type: !112)
!1039 = !DILocation(line: 0, scope: !1035)
!1040 = !DILocation(line: 543, column: 20, scope: !1041, atomGroup: 1, atomRank: 1)
!1041 = distinct !DILexicalBlock(scope: !1035, file: !109, line: 543, column: 9)
!1042 = !DILocation(line: 544, column: 18, scope: !1043)
!1043 = distinct !DILexicalBlock(scope: !1041, file: !109, line: 543, column: 35)
!1044 = !DILocation(line: 544, column: 31, scope: !1043)
!1045 = !DILocation(line: 544, column: 9, scope: !1043)
!1046 = !DILocation(line: 545, column: 5, scope: !1043)
!1047 = !DILocation(line: 546, column: 5, scope: !1035, atomGroup: 3, atomRank: 1)
!1048 = !DISubprogram(name: "Bgm_Play", scope: !1049, file: !1049, line: 66, type: !606, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1049 = !DIFile(filename: "include/sys/adx.h", directory: "/src")
!1050 = distinct !DISubprogram(name: "BtlScriptCmd_StopBgm", scope: !109, file: !109, line: 550, type: !110, scopeLine: 550, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1051, keyInstructions: true)
!1051 = !{!1052, !1053, !1054}
!1052 = !DILocalVariable(name: "phase", arg: 1, scope: !1050, file: !109, line: 550, type: !52)
!1053 = !DILocalVariable(name: "taskWork", arg: 2, scope: !1050, file: !109, line: 550, type: !112)
!1054 = !DILocalVariable(name: "ret", scope: !1050, file: !109, line: 551, type: !9)
!1055 = !DILocation(line: 0, scope: !1050)
!1056 = !DILocation(line: 553, column: 5, scope: !1050, atomGroup: 2, atomRank: 1)
!1057 = !DILocation(line: 556, column: 9, scope: !1058)
!1058 = distinct !DILexicalBlock(scope: !1050, file: !109, line: 553, column: 20)
!1059 = !DILocation(line: 557, column: 13, scope: !1060)
!1060 = distinct !DILexicalBlock(scope: !1058, file: !109, line: 557, column: 13)
!1061 = !DILocation(line: 557, column: 33, scope: !1060, atomGroup: 3, atomRank: 2)
!1062 = !DILocation(line: 557, column: 33, scope: !1060, atomGroup: 3, atomRank: 1)
!1063 = !DILocation(line: 562, column: 15, scope: !1058)
!1064 = !DILocation(line: 562, column: 31, scope: !1058, atomGroup: 6, atomRank: 3)
!1065 = !DILocation(line: 563, column: 9, scope: !1058, atomGroup: 7, atomRank: 1)
!1066 = !DILocation(line: 568, column: 5, scope: !1050, atomGroup: 10, atomRank: 1)
!1067 = !DISubprogram(name: "Bgm_FadeOutStep", scope: !1049, file: !1049, line: 71, type: !182, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1068 = !DISubprogram(name: "Bgm_IsStopped", scope: !1049, file: !1049, line: 70, type: !511, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1069 = distinct !DISubprogram(name: "BtlScriptCmd_PlaySe", scope: !109, file: !109, line: 572, type: !110, scopeLine: 572, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1070, keyInstructions: true)
!1070 = !{!1071, !1072, !1073}
!1071 = !DILocalVariable(name: "phase", arg: 1, scope: !1069, file: !109, line: 572, type: !52)
!1072 = !DILocalVariable(name: "taskWork", arg: 2, scope: !1069, file: !109, line: 572, type: !112)
!1073 = !DILocalVariable(name: "__r2l1", scope: !1074, file: !109, line: 574, type: !9)
!1074 = distinct !DILexicalBlock(scope: !1075, file: !109, line: 574, column: 10)
!1075 = distinct !DILexicalBlock(scope: !1076, file: !109, line: 573, column: 21)
!1076 = distinct !DILexicalBlock(scope: !1069, file: !109, line: 573, column: 9)
!1077 = !DILocation(line: 0, scope: !1069)
!1078 = !DILocation(line: 573, column: 15, scope: !1076, atomGroup: 1, atomRank: 2)
!1079 = !DILocation(line: 573, column: 15, scope: !1076, atomGroup: 1, atomRank: 1)
!1080 = !DILocation(line: 574, column: 34, scope: !1074, atomGroup: 2, atomRank: 2)
!1081 = !DILocation(line: 0, scope: !1074)
!1082 = !DILocation(line: 574, column: 49, scope: !1074)
!1083 = !DILocation(line: 575, column: 5, scope: !1075)
!1084 = !DILocation(line: 576, column: 5, scope: !1069, atomGroup: 3, atomRank: 1)
!1085 = !DISubprogram(name: "Snd_PlaySe", scope: !1086, file: !1086, line: 199, type: !1087, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1086 = !DIFile(filename: "include/sys/snd.h", directory: "/src")
!1087 = !DISubroutineType(types: !1088)
!1088 = !{!9, !52, !9}
!1089 = distinct !DISubprogram(name: "BtlScriptCmd_PlayVoice", scope: !109, file: !109, line: 581, type: !110, scopeLine: 581, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1090, keyInstructions: true)
!1090 = !{!1091, !1092, !1093, !1094, !1095, !1096}
!1091 = !DILocalVariable(name: "phase", arg: 1, scope: !1089, file: !109, line: 581, type: !52)
!1092 = !DILocalVariable(name: "taskWork", arg: 2, scope: !1089, file: !109, line: 581, type: !112)
!1093 = !DILocalVariable(name: "work", scope: !1089, file: !109, line: 582, type: !704)
!1094 = !DILocalVariable(name: "ret", scope: !1089, file: !109, line: 583, type: !9)
!1095 = !DILocalVariable(name: "line", scope: !1089, file: !109, line: 584, type: !9)
!1096 = !DILocalVariable(name: "__r2l2", scope: !1097, file: !109, line: 594, type: !9)
!1097 = distinct !DILexicalBlock(scope: !1098, file: !109, line: 594, column: 10)
!1098 = distinct !DILexicalBlock(scope: !1089, file: !109, line: 586, column: 20)
!1099 = !DILocation(line: 0, scope: !1089)
!1100 = !DILocation(line: 582, column: 33, scope: !1089, atomGroup: 1, atomRank: 2)
!1101 = !DILocation(line: 586, column: 5, scope: !1089, atomGroup: 3, atomRank: 1)
!1102 = !DILocation(line: 588, column: 16, scope: !1098, atomGroup: 4, atomRank: 2)
!1103 = !DILocation(line: 589, column: 13, scope: !1104)
!1104 = distinct !DILexicalBlock(scope: !1098, file: !109, line: 589, column: 13)
!1105 = !DILocation(line: 589, column: 13, scope: !1104, atomGroup: 5, atomRank: 2)
!1106 = !DILocation(line: 589, column: 13, scope: !1104, atomGroup: 5, atomRank: 1)
!1107 = !DILocation(line: 590, column: 23, scope: !1108, atomGroup: 6, atomRank: 2)
!1108 = distinct !DILexicalBlock(scope: !1104, file: !109, line: 589, column: 34)
!1109 = !DILocation(line: 590, column: 21, scope: !1108, atomGroup: 6, atomRank: 1)
!1110 = !DILocation(line: 591, column: 9, scope: !1108)
!1111 = !DILocation(line: 592, column: 15, scope: !1098)
!1112 = !DILocation(line: 592, column: 35, scope: !1098, atomGroup: 7, atomRank: 3)
!1113 = !DILocation(line: 593, column: 17, scope: !1098, atomGroup: 8, atomRank: 1)
!1114 = !DILocation(line: 594, column: 34, scope: !1097, atomGroup: 9, atomRank: 2)
!1115 = !DILocation(line: 0, scope: !1097)
!1116 = !DILocation(line: 594, column: 65, scope: !1097)
!1117 = !DILocation(line: 595, column: 9, scope: !1098, atomGroup: 10, atomRank: 1)
!1118 = !DILocation(line: 597, column: 29, scope: !1119)
!1119 = distinct !DILexicalBlock(scope: !1098, file: !109, line: 597, column: 13)
!1120 = !DILocation(line: 597, column: 13, scope: !1119)
!1121 = !DILocation(line: 597, column: 13, scope: !1119, atomGroup: 11, atomRank: 2)
!1122 = !DILocation(line: 597, column: 13, scope: !1119, atomGroup: 11, atomRank: 1)
!1123 = !DILocation(line: 602, column: 13, scope: !1124)
!1124 = distinct !DILexicalBlock(scope: !1098, file: !109, line: 602, column: 13)
!1125 = !DILocation(line: 602, column: 13, scope: !1124, atomGroup: 14, atomRank: 2)
!1126 = !DILocation(line: 602, column: 13, scope: !1124, atomGroup: 14, atomRank: 1)
!1127 = !DILocation(line: 603, column: 24, scope: !1128)
!1128 = distinct !DILexicalBlock(scope: !1124, file: !109, line: 602, column: 35)
!1129 = !DILocation(line: 603, column: 13, scope: !1128)
!1130 = !DILocation(line: 604, column: 9, scope: !1128)
!1131 = !DILocation(line: 611, column: 5, scope: !1089, atomGroup: 19, atomRank: 1)
!1132 = !DISubprogram(name: "BtlScript_GetVoiceFile", scope: !5, file: !5, line: 137, type: !749, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1133 = !DISubprogram(name: "Voice_PlayDefault", scope: !1049, file: !1049, line: 84, type: !1134, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1134 = !DISubroutineType(types: !1135)
!1135 = !{null, !9, !9}
!1136 = !DISubprogram(name: "Voice_IsStopped", scope: !1049, file: !1049, line: 90, type: !749, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1137 = !DISubprogram(name: "Gsc_IsCurrentBegun", scope: !163, file: !163, line: 109, type: !511, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1138 = !DISubprogram(name: "Voice_Stop", scope: !1049, file: !1049, line: 88, type: !606, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1139 = distinct !DISubprogram(name: "BtlScriptCmd_Talk", scope: !109, file: !109, line: 617, type: !110, scopeLine: 617, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1140, keyInstructions: true)
!1140 = !{!1141, !1142, !1143, !1154, !1155, !1156, !1157, !1158, !1159, !1160, !1163}
!1141 = !DILocalVariable(name: "phase", arg: 1, scope: !1139, file: !109, line: 617, type: !52)
!1142 = !DILocalVariable(name: "taskWork", arg: 2, scope: !1139, file: !109, line: 617, type: !112)
!1143 = !DILocalVariable(name: "work", scope: !1139, file: !109, line: 618, type: !1144)
!1144 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1145, size: 32)
!1145 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlScriptCmdTalk", file: !45, line: 156, baseType: !1146)
!1146 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlScriptCmdTalk", file: !45, line: 149, size: 192, elements: !1147)
!1147 = !{!1148, !1149, !1150, !1151, !1152, !1153}
!1148 = !DIDerivedType(tag: DW_TAG_member, name: "channel", scope: !1146, file: !45, line: 150, baseType: !9, size: 32)
!1149 = !DIDerivedType(tag: DW_TAG_member, name: "line", scope: !1146, file: !45, line: 151, baseType: !9, size: 32, offset: 32)
!1150 = !DIDerivedType(tag: DW_TAG_member, name: "timer", scope: !1146, file: !45, line: 152, baseType: !9, size: 32, offset: 64)
!1151 = !DIDerivedType(tag: DW_TAG_member, name: "side", scope: !1146, file: !45, line: 153, baseType: !9, size: 32, offset: 96)
!1152 = !DIDerivedType(tag: DW_TAG_member, name: "lip", scope: !1146, file: !45, line: 154, baseType: !77, size: 32, offset: 128)
!1153 = !DIDerivedType(tag: DW_TAG_member, name: "lipStarted", scope: !1146, file: !45, line: 155, baseType: !9, size: 32, offset: 160)
!1154 = !DILocalVariable(name: "who", scope: !1139, file: !109, line: 619, type: !9)
!1155 = !DILocalVariable(name: "side", scope: !1139, file: !109, line: 620, type: !9)
!1156 = !DILocalVariable(name: "member", scope: !1139, file: !109, line: 621, type: !9)
!1157 = !DILocalVariable(name: "line", scope: !1139, file: !109, line: 622, type: !9)
!1158 = !DILocalVariable(name: "channel", scope: !1139, file: !109, line: 623, type: !9)
!1159 = !DILocalVariable(name: "ret", scope: !1139, file: !109, line: 624, type: !9)
!1160 = !DILocalVariable(name: "__r2l3", scope: !1161, file: !109, line: 646, type: !9)
!1161 = distinct !DILexicalBlock(scope: !1162, file: !109, line: 646, column: 10)
!1162 = distinct !DILexicalBlock(scope: !1139, file: !109, line: 626, column: 20)
!1163 = !DILocalVariable(name: "__r2l4", scope: !1161, file: !109, line: 646, type: !9)
!1164 = !DILocation(line: 0, scope: !1139)
!1165 = !DILocation(line: 618, column: 46, scope: !1139, atomGroup: 1, atomRank: 2)
!1166 = !DILocation(line: 626, column: 5, scope: !1139, atomGroup: 3, atomRank: 1)
!1167 = !DILocation(line: 629, column: 15, scope: !1162, atomGroup: 5, atomRank: 2)
!1168 = !DILocation(line: 630, column: 22, scope: !1162, atomGroup: 6, atomRank: 2)
!1169 = !DILocation(line: 631, column: 24, scope: !1162)
!1170 = !DILocation(line: 631, column: 31, scope: !1162, atomGroup: 7, atomRank: 2)
!1171 = !DILocation(line: 632, column: 16, scope: !1162, atomGroup: 8, atomRank: 2)
!1172 = !DILocation(line: 633, column: 13, scope: !1173)
!1173 = distinct !DILexicalBlock(scope: !1162, file: !109, line: 633, column: 13)
!1174 = !DILocation(line: 633, column: 13, scope: !1173, atomGroup: 9, atomRank: 2)
!1175 = !DILocation(line: 633, column: 13, scope: !1173, atomGroup: 9, atomRank: 1)
!1176 = !DILocation(line: 634, column: 23, scope: !1177, atomGroup: 10, atomRank: 2)
!1177 = distinct !DILexicalBlock(scope: !1173, file: !109, line: 633, column: 34)
!1178 = !DILocation(line: 635, column: 9, scope: !1177)
!1179 = !DILocation(line: 0, scope: !1162)
!1180 = !DILocation(line: 636, column: 15, scope: !1162)
!1181 = !DILocation(line: 636, column: 35, scope: !1162, atomGroup: 11, atomRank: 3)
!1182 = !DILocation(line: 637, column: 13, scope: !1183)
!1183 = distinct !DILexicalBlock(scope: !1162, file: !109, line: 637, column: 13)
!1184 = !DILocation(line: 637, column: 45, scope: !1183, atomGroup: 12, atomRank: 2)
!1185 = !DILocation(line: 0, scope: !1183)
!1186 = !DILocation(line: 642, column: 23, scope: !1162, atomGroup: 13, atomRank: 1)
!1187 = !DILocation(line: 643, column: 15, scope: !1162)
!1188 = !DILocation(line: 643, column: 21, scope: !1162, atomGroup: 14, atomRank: 1)
!1189 = !DILocation(line: 644, column: 15, scope: !1162)
!1190 = !DILocation(line: 644, column: 20, scope: !1162, atomGroup: 15, atomRank: 1)
!1191 = !DILocation(line: 645, column: 15, scope: !1162)
!1192 = !DILocation(line: 645, column: 20, scope: !1162, atomGroup: 16, atomRank: 1)
!1193 = !DILocation(line: 646, column: 34, scope: !1161, atomGroup: 17, atomRank: 2)
!1194 = !DILocation(line: 0, scope: !1161)
!1195 = !DILocation(line: 646, column: 97, scope: !1161)
!1196 = !DILocation(line: 647, column: 15, scope: !1162)
!1197 = !DILocation(line: 647, column: 19, scope: !1162, atomGroup: 19, atomRank: 1)
!1198 = !DILocation(line: 648, column: 15, scope: !1162)
!1199 = !DILocation(line: 648, column: 26, scope: !1162, atomGroup: 20, atomRank: 1)
!1200 = !DILocation(line: 649, column: 13, scope: !1201)
!1201 = distinct !DILexicalBlock(scope: !1162, file: !109, line: 649, column: 13)
!1202 = !DILocation(line: 649, column: 45, scope: !1201, atomGroup: 21, atomRank: 2)
!1203 = !DILocation(line: 649, column: 45, scope: !1201, atomGroup: 21, atomRank: 1)
!1204 = !DILocation(line: 650, column: 25, scope: !1205, atomGroup: 22, atomRank: 3)
!1205 = distinct !DILexicalBlock(scope: !1201, file: !109, line: 649, column: 56)
!1206 = !DILocation(line: 650, column: 25, scope: !1205, atomGroup: 22, atomRank: 2)
!1207 = !DILocation(line: 650, column: 23, scope: !1205, atomGroup: 22, atomRank: 1)
!1208 = !DILocation(line: 651, column: 9, scope: !1205)
!1209 = !DILocation(line: 654, column: 19, scope: !1210)
!1210 = distinct !DILexicalBlock(scope: !1162, file: !109, line: 654, column: 13)
!1211 = !DILocation(line: 654, column: 23, scope: !1210, atomGroup: 24, atomRank: 2)
!1212 = !DILocation(line: 654, column: 28, scope: !1210, atomGroup: 24, atomRank: 1)
!1213 = !DILocation(line: 654, column: 37, scope: !1210)
!1214 = !DILocation(line: 654, column: 48, scope: !1210, atomGroup: 25, atomRank: 2)
!1215 = !DILocation(line: 654, column: 53, scope: !1210, atomGroup: 25, atomRank: 1)
!1216 = !DILocation(line: 654, column: 74, scope: !1210)
!1217 = !DILocation(line: 654, column: 82, scope: !1210)
!1218 = !DILocation(line: 654, column: 56, scope: !1210)
!1219 = !DILocation(line: 654, column: 87, scope: !1210, atomGroup: 26, atomRank: 2)
!1220 = !DILocation(line: 654, column: 53, scope: !1210, atomGroup: 26, atomRank: 1)
!1221 = !DILocation(line: 655, column: 46, scope: !1222)
!1222 = distinct !DILexicalBlock(scope: !1210, file: !109, line: 654, column: 93)
!1223 = !DILocation(line: 655, column: 63, scope: !1222)
!1224 = !DILocation(line: 655, column: 52, scope: !1222)
!1225 = !DILocation(line: 655, column: 13, scope: !1222)
!1226 = !DILocation(line: 656, column: 30, scope: !1222, atomGroup: 27, atomRank: 1)
!1227 = !DILocation(line: 657, column: 9, scope: !1222)
!1228 = !DILocation(line: 658, column: 35, scope: !1229)
!1229 = distinct !DILexicalBlock(scope: !1162, file: !109, line: 658, column: 13)
!1230 = !DILocation(line: 658, column: 13, scope: !1229)
!1231 = !DILocation(line: 658, column: 13, scope: !1229, atomGroup: 28, atomRank: 2)
!1232 = !DILocation(line: 658, column: 13, scope: !1229, atomGroup: 28, atomRank: 1)
!1233 = !DILocation(line: 659, column: 45, scope: !1234)
!1234 = distinct !DILexicalBlock(scope: !1229, file: !109, line: 658, column: 45)
!1235 = !DILocation(line: 659, column: 13, scope: !1234)
!1236 = !DILocation(line: 660, column: 19, scope: !1234)
!1237 = !DILocation(line: 660, column: 25, scope: !1234)
!1238 = !DILocation(line: 660, column: 25, scope: !1234, atomGroup: 29, atomRank: 2)
!1239 = !DILocation(line: 660, column: 25, scope: !1234, atomGroup: 29, atomRank: 1)
!1240 = !DILocation(line: 661, column: 29, scope: !1241, atomGroup: 30, atomRank: 2)
!1241 = distinct !DILexicalBlock(scope: !1234, file: !109, line: 661, column: 17)
!1242 = !DILocation(line: 661, column: 29, scope: !1241, atomGroup: 30, atomRank: 1)
!1243 = !DILocation(line: 667, column: 35, scope: !1162)
!1244 = !DILocation(line: 667, column: 9, scope: !1162)
!1245 = !DILocation(line: 668, column: 9, scope: !1162, atomGroup: 33, atomRank: 1)
!1246 = !DILocation(line: 670, column: 13, scope: !1247)
!1247 = distinct !DILexicalBlock(scope: !1162, file: !109, line: 670, column: 13)
!1248 = !DILocation(line: 670, column: 13, scope: !1247, atomGroup: 34, atomRank: 2)
!1249 = !DILocation(line: 670, column: 13, scope: !1247, atomGroup: 34, atomRank: 1)
!1250 = !DILocation(line: 671, column: 30, scope: !1251)
!1251 = distinct !DILexicalBlock(scope: !1247, file: !109, line: 670, column: 35)
!1252 = !DILocation(line: 671, column: 13, scope: !1251)
!1253 = !DILocation(line: 672, column: 45, scope: !1251)
!1254 = !DILocation(line: 672, column: 13, scope: !1251)
!1255 = !DILocation(line: 673, column: 9, scope: !1251)
!1256 = !DILocation(line: 679, column: 5, scope: !1139, atomGroup: 38, atomRank: 1)
!1257 = !DISubprogram(name: "BtlFacade_GetActiveMember", scope: !93, file: !93, line: 86, type: !749, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1258 = !DISubprogram(name: "BtlScript_SetText", scope: !5, file: !5, line: 130, type: !1134, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1259 = !DISubprogram(name: "BtlScript_GetFile8Entry", scope: !5, file: !5, line: 128, type: !1260, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1260 = !DISubroutineType(types: !1261)
!1261 = !{!112, !9}
!1262 = !DISubprogram(name: "Adx_GetStat", scope: !1049, file: !1049, line: 59, type: !749, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1263 = !DISubprogram(name: "BtlFacade_SetObjSubState14", scope: !93, file: !93, line: 63, type: !1134, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1264 = !DISubprogram(name: "BtlFacade_EndObjSubState3", scope: !93, file: !93, line: 64, type: !606, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1265 = !DISubprogram(name: "BtlScript_ClearText", scope: !5, file: !5, line: 131, type: !606, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1266 = distinct !DISubprogram(name: "BtlScriptCmd_Wait", scope: !109, file: !109, line: 683, type: !110, scopeLine: 683, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1267, keyInstructions: true)
!1267 = !{!1268, !1269, !1270}
!1268 = !DILocalVariable(name: "phase", arg: 1, scope: !1266, file: !109, line: 683, type: !52)
!1269 = !DILocalVariable(name: "taskWork", arg: 2, scope: !1266, file: !109, line: 683, type: !112)
!1270 = !DILocalVariable(name: "ret", scope: !1266, file: !109, line: 684, type: !9)
!1271 = !DILocation(line: 0, scope: !1266)
!1272 = !DILocation(line: 686, column: 5, scope: !1266, atomGroup: 2, atomRank: 1)
!1273 = !DILocation(line: 688, column: 13, scope: !1274)
!1274 = distinct !DILexicalBlock(scope: !1275, file: !109, line: 688, column: 13)
!1275 = distinct !DILexicalBlock(scope: !1266, file: !109, line: 686, column: 20)
!1276 = !DILocation(line: 688, column: 42, scope: !1274)
!1277 = !DILocation(line: 688, column: 57, scope: !1274)
!1278 = !DILocation(line: 688, column: 36, scope: !1274)
!1279 = !DILocation(line: 688, column: 34, scope: !1274, atomGroup: 3, atomRank: 2)
!1280 = !DILocation(line: 688, column: 34, scope: !1274, atomGroup: 3, atomRank: 1)
!1281 = !DILocation(line: 693, column: 9, scope: !1275, atomGroup: 6, atomRank: 1)
!1282 = !DILocation(line: 699, column: 5, scope: !1266, atomGroup: 9, atomRank: 1)
!1283 = !DISubprogram(name: "Gsc_GetCurrentTime", scope: !163, file: !163, line: 108, type: !511, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1284 = distinct !DISubprogram(name: "BtlScriptCmd_WaitButton", scope: !109, file: !109, line: 703, type: !110, scopeLine: 703, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1285, keyInstructions: true)
!1285 = !{!1286, !1287, !1288, !1295}
!1286 = !DILocalVariable(name: "phase", arg: 1, scope: !1284, file: !109, line: 703, type: !52)
!1287 = !DILocalVariable(name: "taskWork", arg: 2, scope: !1284, file: !109, line: 703, type: !112)
!1288 = !DILocalVariable(name: "work", scope: !1284, file: !109, line: 704, type: !1289)
!1289 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1290, size: 32)
!1290 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlScriptCmdButton", file: !45, line: 162, baseType: !1291)
!1291 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlScriptCmdButton", file: !45, line: 159, size: 64, elements: !1292)
!1292 = !{!1293, !1294}
!1293 = !DIDerivedType(tag: DW_TAG_member, name: "pressed", scope: !1291, file: !45, line: 160, baseType: !9, size: 32)
!1294 = !DIDerivedType(tag: DW_TAG_member, name: "button", scope: !1291, file: !45, line: 161, baseType: !9, size: 32, offset: 32)
!1295 = !DILocalVariable(name: "ret", scope: !1284, file: !109, line: 705, type: !9)
!1296 = !DILocation(line: 0, scope: !1284)
!1297 = !DILocation(line: 704, column: 48, scope: !1284, atomGroup: 1, atomRank: 2)
!1298 = !DILocation(line: 707, column: 5, scope: !1284, atomGroup: 3, atomRank: 1)
!1299 = !DILocation(line: 709, column: 24, scope: !1300, atomGroup: 4, atomRank: 2)
!1300 = distinct !DILexicalBlock(scope: !1284, file: !109, line: 707, column: 20)
!1301 = !DILocation(line: 709, column: 15, scope: !1300)
!1302 = !DILocation(line: 709, column: 22, scope: !1300, atomGroup: 4, atomRank: 1)
!1303 = !DILocation(line: 710, column: 23, scope: !1300, atomGroup: 5, atomRank: 1)
!1304 = !DILocation(line: 711, column: 9, scope: !1300, atomGroup: 6, atomRank: 1)
!1305 = !DILocation(line: 713, column: 19, scope: !1306)
!1306 = distinct !DILexicalBlock(scope: !1300, file: !109, line: 713, column: 13)
!1307 = !DILocation(line: 713, column: 27, scope: !1306, atomGroup: 7, atomRank: 2)
!1308 = !DILocation(line: 713, column: 27, scope: !1306, atomGroup: 7, atomRank: 1)
!1309 = !DILocation(line: 715, column: 28, scope: !1310)
!1310 = distinct !DILexicalBlock(scope: !1306, file: !109, line: 715, column: 20)
!1311 = !DILocation(line: 715, column: 54, scope: !1310)
!1312 = !DILocation(line: 715, column: 45, scope: !1310)
!1313 = !DILocation(line: 715, column: 40, scope: !1310)
!1314 = !DILocation(line: 715, column: 40, scope: !1310, atomGroup: 9, atomRank: 2)
!1315 = !DILocation(line: 715, column: 40, scope: !1310, atomGroup: 9, atomRank: 1)
!1316 = !DILocation(line: 716, column: 27, scope: !1317, atomGroup: 10, atomRank: 1)
!1317 = distinct !DILexicalBlock(scope: !1310, file: !109, line: 715, column: 63)
!1318 = !DILocation(line: 717, column: 9, scope: !1317)
!1319 = !DILocation(line: 721, column: 9, scope: !1300, atomGroup: 13, atomRank: 1)
!1320 = !DILocation(line: 726, column: 5, scope: !1284, atomGroup: 16, atomRank: 1)
!1321 = distinct !DISubprogram(name: "BtlScriptCmd_SetStory", scope: !109, file: !109, line: 730, type: !110, scopeLine: 730, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1322, keyInstructions: true)
!1322 = !{!1323, !1324}
!1323 = !DILocalVariable(name: "phase", arg: 1, scope: !1321, file: !109, line: 730, type: !52)
!1324 = !DILocalVariable(name: "taskWork", arg: 2, scope: !1321, file: !109, line: 730, type: !112)
!1325 = !DILocation(line: 0, scope: !1321)
!1326 = !DILocation(line: 731, column: 20, scope: !1327, atomGroup: 1, atomRank: 1)
!1327 = distinct !DILexicalBlock(scope: !1321, file: !109, line: 731, column: 9)
!1328 = !DILocation(line: 732, column: 28, scope: !1329)
!1329 = distinct !DILexicalBlock(scope: !1327, file: !109, line: 731, column: 35)
!1330 = !DILocation(line: 732, column: 9, scope: !1329)
!1331 = !DILocation(line: 733, column: 5, scope: !1329)
!1332 = !DILocation(line: 734, column: 5, scope: !1321, atomGroup: 3, atomRank: 1)
!1333 = !DISubprogram(name: "BtlScript_SetStory", scope: !5, file: !5, line: 123, type: !606, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1334 = distinct !DISubprogram(name: "BtlScriptCmd_Nop3", scope: !109, file: !109, line: 738, type: !110, scopeLine: 738, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1335, keyInstructions: true)
!1335 = !{!1336, !1337}
!1336 = !DILocalVariable(name: "phase", arg: 1, scope: !1334, file: !109, line: 738, type: !52)
!1337 = !DILocalVariable(name: "taskWork", arg: 2, scope: !1334, file: !109, line: 738, type: !112)
!1338 = !DILocation(line: 0, scope: !1334)
!1339 = !DILocation(line: 739, column: 5, scope: !1334, atomGroup: 1, atomRank: 1)
!1340 = distinct !DISubprogram(name: "BtlScriptCmd_EndEvent", scope: !109, file: !109, line: 744, type: !110, scopeLine: 744, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1341, keyInstructions: true)
!1341 = !{!1342, !1343, !1344}
!1342 = !DILocalVariable(name: "phase", arg: 1, scope: !1340, file: !109, line: 744, type: !52)
!1343 = !DILocalVariable(name: "taskWork", arg: 2, scope: !1340, file: !109, line: 744, type: !112)
!1344 = !DILocalVariable(name: "event", scope: !1340, file: !109, line: 745, type: !248)
!1345 = !DILocation(line: 0, scope: !1340)
!1346 = !DILocation(line: 745, column: 60, scope: !1340, atomGroup: 1, atomRank: 2)
!1347 = !DILocation(line: 747, column: 20, scope: !1348, atomGroup: 2, atomRank: 1)
!1348 = distinct !DILexicalBlock(scope: !1340, file: !109, line: 747, column: 9)
!1349 = !DILocation(line: 748, column: 19, scope: !1350, atomGroup: 4, atomRank: 2)
!1350 = distinct !DILexicalBlock(scope: !1351, file: !109, line: 748, column: 13)
!1351 = distinct !DILexicalBlock(scope: !1348, file: !109, line: 747, column: 35)
!1352 = !DILocation(line: 748, column: 24, scope: !1350, atomGroup: 4, atomRank: 1)
!1353 = !DILocation(line: 748, column: 34, scope: !1350)
!1354 = !DILocation(line: 748, column: 40, scope: !1350, atomGroup: 5, atomRank: 2)
!1355 = !DILocation(line: 748, column: 45, scope: !1350, atomGroup: 5, atomRank: 1)
!1356 = !DILocation(line: 749, column: 13, scope: !1357)
!1357 = distinct !DILexicalBlock(scope: !1350, file: !109, line: 748, column: 64)
!1358 = !DILocation(line: 750, column: 13, scope: !1357)
!1359 = !DILocation(line: 751, column: 13, scope: !1357)
!1360 = !DILocation(line: 752, column: 9, scope: !1357)
!1361 = !DILocation(line: 754, column: 5, scope: !1340, atomGroup: 8, atomRank: 1)
!1362 = distinct !DISubprogram(name: "BtlScriptCmd_BeginScene", scope: !109, file: !109, line: 760, type: !110, scopeLine: 760, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1363, keyInstructions: true)
!1363 = !{!1364, !1365, !1366, !1367, !1368, !1369, !1370}
!1364 = !DILocalVariable(name: "phase", arg: 1, scope: !1362, file: !109, line: 760, type: !52)
!1365 = !DILocalVariable(name: "taskWork", arg: 2, scope: !1362, file: !109, line: 760, type: !112)
!1366 = !DILocalVariable(name: "pos0", scope: !1362, file: !109, line: 761, type: !29)
!1367 = !DILocalVariable(name: "pos1", scope: !1362, file: !109, line: 762, type: !29)
!1368 = !DILocalVariable(name: "rot0", scope: !1362, file: !109, line: 763, type: !29)
!1369 = !DILocalVariable(name: "rot1", scope: !1362, file: !109, line: 764, type: !29)
!1370 = !DILocalVariable(name: "work", scope: !1362, file: !109, line: 765, type: !219)
!1371 = distinct !DIAssignID()
!1372 = !DILocation(line: 0, scope: !1362)
!1373 = distinct !DIAssignID()
!1374 = distinct !DIAssignID()
!1375 = distinct !DIAssignID()
!1376 = !DILocation(line: 761, column: 5, scope: !1362)
!1377 = !DILocation(line: 762, column: 5, scope: !1362)
!1378 = !DILocation(line: 763, column: 5, scope: !1362)
!1379 = !DILocation(line: 764, column: 5, scope: !1362)
!1380 = !DILocation(line: 767, column: 20, scope: !1381, atomGroup: 2, atomRank: 1)
!1381 = distinct !DILexicalBlock(scope: !1362, file: !109, line: 767, column: 9)
!1382 = !DILocation(line: 768, column: 23, scope: !1383)
!1383 = distinct !DILexicalBlock(scope: !1384, file: !109, line: 768, column: 13)
!1384 = distinct !DILexicalBlock(scope: !1381, file: !109, line: 767, column: 35)
!1385 = !DILocation(line: 768, column: 29, scope: !1383, atomGroup: 4, atomRank: 2)
!1386 = !DILocation(line: 768, column: 34, scope: !1383, atomGroup: 4, atomRank: 1)
!1387 = !DILocation(line: 768, column: 54, scope: !1383)
!1388 = !DILocation(line: 768, column: 37, scope: !1383, atomGroup: 5, atomRank: 2)
!1389 = !DILocation(line: 768, column: 34, scope: !1383, atomGroup: 5, atomRank: 1)
!1390 = !DILocation(line: 769, column: 13, scope: !1391)
!1391 = distinct !DILexicalBlock(scope: !1383, file: !109, line: 768, column: 62)
!1392 = !DILocation(line: 770, column: 13, scope: !1391)
!1393 = !DILocation(line: 771, column: 13, scope: !1391)
!1394 = !DILocation(line: 772, column: 13, scope: !1391)
!1395 = !DILocation(line: 773, column: 13, scope: !1391)
!1396 = !DILocation(line: 774, column: 13, scope: !1391)
!1397 = !DILocation(line: 775, column: 13, scope: !1391)
!1398 = !DILocation(line: 776, column: 13, scope: !1391)
!1399 = !DILocation(line: 777, column: 13, scope: !1391)
!1400 = !DILocation(line: 778, column: 13, scope: !1391)
!1401 = !DILocation(line: 779, column: 13, scope: !1391)
!1402 = !DILocation(line: 781, column: 23, scope: !1403)
!1403 = distinct !DILexicalBlock(scope: !1384, file: !109, line: 781, column: 13)
!1404 = !DILocation(line: 781, column: 29, scope: !1403, atomGroup: 6, atomRank: 2)
!1405 = !DILocation(line: 781, column: 29, scope: !1403, atomGroup: 6, atomRank: 1)
!1406 = !DILocation(line: 782, column: 13, scope: !1407)
!1407 = distinct !DILexicalBlock(scope: !1403, file: !109, line: 781, column: 35)
!1408 = !DILocation(line: 783, column: 13, scope: !1407)
!1409 = !DILocation(line: 784, column: 13, scope: !1407)
!1410 = !DILocation(line: 785, column: 13, scope: !1407)
!1411 = !DILocation(line: 786, column: 13, scope: !1407)
!1412 = !DILocation(line: 787, column: 13, scope: !1407)
!1413 = !DILocation(line: 788, column: 13, scope: !1407)
!1414 = !DILocation(line: 789, column: 13, scope: !1407)
!1415 = !DILocation(line: 790, column: 9, scope: !1407)
!1416 = !DILocation(line: 793, column: 1, scope: !1362)
!1417 = !DILocation(line: 792, column: 5, scope: !1362, atomGroup: 8, atomRank: 1)
!1418 = !DISubprogram(name: "BtlFacade_BeginInterrupt", scope: !93, file: !93, line: 126, type: !182, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1419 = !DISubprogram(name: "BtlScene_Reset", scope: !1420, file: !1420, line: 133, type: !606, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1420 = !DIFile(filename: "include/battle/btl_scene.h", directory: "/src")
!1421 = !DISubprogram(name: "BtlStage_GetStartPlace", scope: !109, file: !109, line: 44, type: !1422, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1422 = !DISubroutineType(types: !1423)
!1423 = !{null, !9, !448, !448, !9}
!1424 = distinct !DISubprogram(name: "BtlScriptCmd_EndScene", scope: !109, file: !109, line: 797, type: !110, scopeLine: 797, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1425, keyInstructions: true)
!1425 = !{!1426, !1427, !1428}
!1426 = !DILocalVariable(name: "phase", arg: 1, scope: !1424, file: !109, line: 797, type: !52)
!1427 = !DILocalVariable(name: "taskWork", arg: 2, scope: !1424, file: !109, line: 797, type: !112)
!1428 = !DILocalVariable(name: "work", scope: !1424, file: !109, line: 798, type: !219)
!1429 = !DILocation(line: 0, scope: !1424)
!1430 = !DILocation(line: 800, column: 20, scope: !1431, atomGroup: 2, atomRank: 1)
!1431 = distinct !DILexicalBlock(scope: !1424, file: !109, line: 800, column: 9)
!1432 = !DILocation(line: 801, column: 23, scope: !1433)
!1433 = distinct !DILexicalBlock(scope: !1434, file: !109, line: 801, column: 13)
!1434 = distinct !DILexicalBlock(scope: !1431, file: !109, line: 800, column: 35)
!1435 = !DILocation(line: 801, column: 29, scope: !1433, atomGroup: 4, atomRank: 2)
!1436 = !DILocation(line: 801, column: 34, scope: !1433, atomGroup: 4, atomRank: 1)
!1437 = !DILocation(line: 801, column: 54, scope: !1433)
!1438 = !DILocation(line: 801, column: 37, scope: !1433, atomGroup: 5, atomRank: 2)
!1439 = !DILocation(line: 801, column: 34, scope: !1433, atomGroup: 5, atomRank: 1)
!1440 = !DILocation(line: 802, column: 13, scope: !1441)
!1441 = distinct !DILexicalBlock(scope: !1433, file: !109, line: 801, column: 62)
!1442 = !DILocation(line: 803, column: 13, scope: !1441)
!1443 = !DILocation(line: 804, column: 13, scope: !1441)
!1444 = !DILocation(line: 805, column: 13, scope: !1441)
!1445 = !DILocation(line: 806, column: 13, scope: !1441)
!1446 = !DILocation(line: 807, column: 13, scope: !1441)
!1447 = !DILocation(line: 809, column: 23, scope: !1448)
!1448 = distinct !DILexicalBlock(scope: !1434, file: !109, line: 809, column: 13)
!1449 = !DILocation(line: 809, column: 29, scope: !1448, atomGroup: 6, atomRank: 2)
!1450 = !DILocation(line: 809, column: 29, scope: !1448, atomGroup: 6, atomRank: 1)
!1451 = !DILocation(line: 810, column: 13, scope: !1452)
!1452 = distinct !DILexicalBlock(scope: !1448, file: !109, line: 809, column: 35)
!1453 = !DILocation(line: 811, column: 13, scope: !1452)
!1454 = !DILocation(line: 812, column: 13, scope: !1452)
!1455 = !DILocation(line: 813, column: 13, scope: !1452)
!1456 = !DILocation(line: 814, column: 13, scope: !1452)
!1457 = !DILocation(line: 815, column: 9, scope: !1452)
!1458 = !DILocation(line: 817, column: 5, scope: !1424, atomGroup: 8, atomRank: 1)
!1459 = !DISubprogram(name: "BtlFacade_EndInterrupt", scope: !93, file: !93, line: 127, type: !182, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1460 = distinct !DISubprogram(name: "BtlScriptCmd_Battle", scope: !109, file: !109, line: 821, type: !110, scopeLine: 821, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1461, keyInstructions: true)
!1461 = !{!1462, !1463, !1464, !1467, !1468}
!1462 = !DILocalVariable(name: "phase", arg: 1, scope: !1460, file: !109, line: 821, type: !52)
!1463 = !DILocalVariable(name: "taskWork", arg: 2, scope: !1460, file: !109, line: 821, type: !112)
!1464 = !DILocalVariable(name: "what", scope: !1465, file: !109, line: 823, type: !9)
!1465 = distinct !DILexicalBlock(scope: !1466, file: !109, line: 822, column: 35)
!1466 = distinct !DILexicalBlock(scope: !1460, file: !109, line: 822, column: 9)
!1467 = !DILocalVariable(name: "arg", scope: !1465, file: !109, line: 824, type: !9)
!1468 = !DILocalVariable(name: "side", scope: !1465, file: !109, line: 825, type: !9)
!1469 = !DILocation(line: 0, scope: !1460)
!1470 = !DILocation(line: 822, column: 20, scope: !1466, atomGroup: 1, atomRank: 1)
!1471 = !DILocation(line: 827, column: 9, scope: !1465)
!1472 = !DILocation(line: 828, column: 16, scope: !1465, atomGroup: 3, atomRank: 2)
!1473 = !DILocation(line: 0, scope: !1465)
!1474 = !DILocation(line: 829, column: 15, scope: !1465, atomGroup: 4, atomRank: 2)
!1475 = !DILocation(line: 830, column: 25, scope: !1465)
!1476 = !DILocation(line: 830, column: 32, scope: !1465, atomGroup: 5, atomRank: 2)
!1477 = !DILocation(line: 831, column: 22, scope: !1465, atomGroup: 6, atomRank: 2)
!1478 = !DILocation(line: 831, column: 9, scope: !1465, atomGroup: 6, atomRank: 1)
!1479 = !DILocation(line: 835, column: 13, scope: !1480)
!1480 = distinct !DILexicalBlock(scope: !1465, file: !109, line: 831, column: 31)
!1481 = !DILocation(line: 836, column: 13, scope: !1480, atomGroup: 7, atomRank: 1)
!1482 = !DILocation(line: 838, column: 13, scope: !1480)
!1483 = !DILocation(line: 839, column: 13, scope: !1480, atomGroup: 8, atomRank: 1)
!1484 = !DILocation(line: 841, column: 13, scope: !1480)
!1485 = !DILocation(line: 842, column: 13, scope: !1480, atomGroup: 9, atomRank: 1)
!1486 = !DILocation(line: 844, column: 13, scope: !1480)
!1487 = !DILocation(line: 845, column: 13, scope: !1480, atomGroup: 10, atomRank: 1)
!1488 = !DILocation(line: 849, column: 13, scope: !1480)
!1489 = !DILocation(line: 850, column: 13, scope: !1480, atomGroup: 11, atomRank: 1)
!1490 = !DILocation(line: 852, column: 13, scope: !1480)
!1491 = !DILocation(line: 853, column: 13, scope: !1480, atomGroup: 12, atomRank: 1)
!1492 = !DILocation(line: 855, column: 13, scope: !1480)
!1493 = !DILocation(line: 856, column: 13, scope: !1480, atomGroup: 13, atomRank: 1)
!1494 = !DILocation(line: 858, column: 13, scope: !1480)
!1495 = !DILocation(line: 859, column: 13, scope: !1480, atomGroup: 14, atomRank: 1)
!1496 = !DILocation(line: 861, column: 13, scope: !1480)
!1497 = !DILocation(line: 862, column: 13, scope: !1480, atomGroup: 15, atomRank: 1)
!1498 = !DILocation(line: 864, column: 13, scope: !1480)
!1499 = !DILocation(line: 865, column: 13, scope: !1480, atomGroup: 16, atomRank: 1)
!1500 = !DILocation(line: 871, column: 13, scope: !1480)
!1501 = !DILocation(line: 872, column: 13, scope: !1480, atomGroup: 18, atomRank: 1)
!1502 = !DILocation(line: 874, column: 13, scope: !1480)
!1503 = !DILocation(line: 875, column: 13, scope: !1480, atomGroup: 19, atomRank: 1)
!1504 = !DILocation(line: 877, column: 13, scope: !1480)
!1505 = !DILocation(line: 878, column: 13, scope: !1480, atomGroup: 20, atomRank: 1)
!1506 = !DILocation(line: 880, column: 13, scope: !1480)
!1507 = !DILocation(line: 881, column: 13, scope: !1480, atomGroup: 21, atomRank: 1)
!1508 = !DILocation(line: 883, column: 13, scope: !1480)
!1509 = !DILocation(line: 884, column: 13, scope: !1480, atomGroup: 22, atomRank: 1)
!1510 = !DILocation(line: 887, column: 13, scope: !1480)
!1511 = !DILocation(line: 888, column: 13, scope: !1480, atomGroup: 23, atomRank: 1)
!1512 = !DILocation(line: 890, column: 13, scope: !1480)
!1513 = !DILocation(line: 891, column: 13, scope: !1480, atomGroup: 24, atomRank: 1)
!1514 = !DILocation(line: 893, column: 13, scope: !1480)
!1515 = !DILocation(line: 894, column: 13, scope: !1480, atomGroup: 25, atomRank: 1)
!1516 = !DILocation(line: 896, column: 13, scope: !1480)
!1517 = !DILocation(line: 897, column: 13, scope: !1480, atomGroup: 26, atomRank: 1)
!1518 = !DILocation(line: 899, column: 13, scope: !1480)
!1519 = !DILocation(line: 900, column: 13, scope: !1480, atomGroup: 27, atomRank: 1)
!1520 = !DILocation(line: 902, column: 13, scope: !1480)
!1521 = !DILocation(line: 903, column: 13, scope: !1480, atomGroup: 28, atomRank: 1)
!1522 = !DILocation(line: 905, column: 13, scope: !1480)
!1523 = !DILocation(line: 906, column: 13, scope: !1480, atomGroup: 29, atomRank: 1)
!1524 = !DILocation(line: 908, column: 13, scope: !1480)
!1525 = !DILocation(line: 909, column: 13, scope: !1480, atomGroup: 30, atomRank: 1)
!1526 = !DILocation(line: 911, column: 9, scope: !1465)
!1527 = !DILocation(line: 912, column: 5, scope: !1465)
!1528 = !DILocation(line: 913, column: 5, scope: !1460, atomGroup: 31, atomRank: 1)
!1529 = !DISubprogram(name: "BtlFacade_BeginWait", scope: !93, file: !93, line: 128, type: !182, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1530 = !DISubprogram(name: "BtlFacade_CallSeqExtra", scope: !93, file: !93, line: 116, type: !511, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1531 = !DISubprogram(name: "BtlFacade_CallSeqExtra2", scope: !93, file: !93, line: 117, type: !511, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1532 = !DISubprogram(name: "BtlFacade_RequestStageChange", scope: !93, file: !93, line: 121, type: !182, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1533 = !DISubprogram(name: "BtlFacade_ForceBoth110", scope: !93, file: !93, line: 112, type: !182, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1534 = !DISubprogram(name: "BtlFacade_ForceBoth111", scope: !93, file: !93, line: 111, type: !182, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1535 = !DISubprogram(name: "BtlFacade_ForceActions", scope: !93, file: !93, line: 113, type: !1134, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1536 = !DISubprogram(name: "BtlFacade_ChangeMember", scope: !93, file: !93, line: 103, type: !1134, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1537 = !DISubprogram(name: "BtlFacade_Transform", scope: !93, file: !93, line: 101, type: !1134, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1538 = !DISubprogram(name: "BtlFacade_Fuse", scope: !93, file: !93, line: 102, type: !1134, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1539 = !DISubprogram(name: "BtlFacade_SetMaxPower", scope: !93, file: !93, line: 98, type: !1134, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1540 = !DISubprogram(name: "BtlFacade_ForceAction01", scope: !93, file: !93, line: 107, type: !1134, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1541 = !DISubprogram(name: "BtlFacade_ForceAction23", scope: !93, file: !93, line: 108, type: !1134, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1542 = !DISubprogram(name: "BtlFacade_ForceAction4", scope: !93, file: !93, line: 109, type: !606, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1543 = !DISubprogram(name: "BtlFacade_ResetSubClock", scope: !93, file: !93, line: 118, type: !511, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1544 = distinct !DISubprogram(name: "BtlScriptCmd_SetResult", scope: !109, file: !109, line: 918, type: !110, scopeLine: 918, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1545, keyInstructions: true)
!1545 = !{!1546, !1547, !1548, !1549, !1550}
!1546 = !DILocalVariable(name: "phase", arg: 1, scope: !1544, file: !109, line: 918, type: !52)
!1547 = !DILocalVariable(name: "taskWork", arg: 2, scope: !1544, file: !109, line: 918, type: !112)
!1548 = !DILocalVariable(name: "work", scope: !1544, file: !109, line: 919, type: !704)
!1549 = !DILocalVariable(name: "ret", scope: !1544, file: !109, line: 920, type: !9)
!1550 = !DILocalVariable(name: "result", scope: !1544, file: !109, line: 921, type: !9)
!1551 = !DILocation(line: 0, scope: !1544)
!1552 = !DILocation(line: 919, column: 33, scope: !1544, atomGroup: 1, atomRank: 2)
!1553 = !DILocation(line: 923, column: 5, scope: !1544, atomGroup: 3, atomRank: 1)
!1554 = !DILocation(line: 926, column: 17, scope: !1555, atomGroup: 4, atomRank: 1)
!1555 = distinct !DILexicalBlock(scope: !1544, file: !109, line: 923, column: 20)
!1556 = !DILocation(line: 927, column: 18, scope: !1555, atomGroup: 5, atomRank: 2)
!1557 = !DILocation(line: 928, column: 20, scope: !1558, atomGroup: 6, atomRank: 2)
!1558 = distinct !DILexicalBlock(scope: !1555, file: !109, line: 928, column: 13)
!1559 = !DILocation(line: 928, column: 20, scope: !1558, atomGroup: 6, atomRank: 1)
!1560 = !DILocation(line: 929, column: 13, scope: !1561)
!1561 = distinct !DILexicalBlock(scope: !1558, file: !109, line: 928, column: 26)
!1562 = !DILocation(line: 930, column: 9, scope: !1561)
!1563 = !DILocation(line: 935, column: 13, scope: !1564)
!1564 = distinct !DILexicalBlock(scope: !1555, file: !109, line: 935, column: 13)
!1565 = !DILocation(line: 935, column: 13, scope: !1564, atomGroup: 9, atomRank: 2)
!1566 = !DILocation(line: 935, column: 13, scope: !1564, atomGroup: 9, atomRank: 1)
!1567 = !DILocation(line: 936, column: 19, scope: !1568)
!1568 = distinct !DILexicalBlock(scope: !1564, file: !109, line: 935, column: 40)
!1569 = !DILocation(line: 936, column: 27, scope: !1568, atomGroup: 10, atomRank: 3)
!1570 = !DILocation(line: 936, column: 27, scope: !1568, atomGroup: 10, atomRank: 2)
!1571 = !DILocation(line: 937, column: 20, scope: !1568, atomGroup: 11, atomRank: 2)
!1572 = !DILocation(line: 937, column: 20, scope: !1568, atomGroup: 11, atomRank: 1)
!1573 = !DILocation(line: 938, column: 9, scope: !1568)
!1574 = !DILocation(line: 944, column: 5, scope: !1544, atomGroup: 15, atomRank: 1)
!1575 = !DISubprogram(name: "BtlFacade_SetResult", scope: !93, file: !93, line: 124, type: !606, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1576 = !DISubprogram(name: "BtlFacade_IsNotFinished", scope: !93, file: !93, line: 125, type: !511, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1577 = distinct !DISubprogram(name: "BtlScriptCmd_SetTriggers", scope: !109, file: !109, line: 949, type: !110, scopeLine: 949, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1578, keyInstructions: true)
!1578 = !{!1579, !1580, !1581, !1584, !1585, !1587, !1588, !1591, !1592, !1594, !1595, !1598}
!1579 = !DILocalVariable(name: "phase", arg: 1, scope: !1577, file: !109, line: 949, type: !52)
!1580 = !DILocalVariable(name: "taskWork", arg: 2, scope: !1577, file: !109, line: 949, type: !112)
!1581 = !DILocalVariable(name: "i", scope: !1582, file: !109, line: 951, type: !9)
!1582 = distinct !DILexicalBlock(scope: !1583, file: !109, line: 950, column: 35)
!1583 = distinct !DILexicalBlock(scope: !1577, file: !109, line: 950, column: 9)
!1584 = !DILocalVariable(name: "trigger", scope: !1582, file: !109, line: 952, type: !9)
!1585 = !DILocalVariable(name: "__r2l5", scope: !1586, file: !109, line: 956, type: !9)
!1586 = distinct !DILexicalBlock(scope: !1582, file: !109, line: 956, column: 17)
!1587 = !DILocalVariable(name: "__r2l6", scope: !1586, file: !109, line: 956, type: !11)
!1588 = !DILocalVariable(name: "__r2l7", scope: !1589, file: !109, line: 958, type: !9)
!1589 = distinct !DILexicalBlock(scope: !1590, file: !109, line: 958, column: 14)
!1590 = distinct !DILexicalBlock(scope: !1582, file: !109, line: 956, column: 112)
!1591 = !DILocalVariable(name: "__r2l8", scope: !1589, file: !109, line: 958, type: !9)
!1592 = !DILocalVariable(name: "__r2l9", scope: !1593, file: !109, line: 961, type: !9)
!1593 = distinct !DILexicalBlock(scope: !1582, file: !109, line: 961, column: 17)
!1594 = !DILocalVariable(name: "__r2l10", scope: !1593, file: !109, line: 961, type: !11)
!1595 = !DILocalVariable(name: "__r2l11", scope: !1596, file: !109, line: 963, type: !9)
!1596 = distinct !DILexicalBlock(scope: !1597, file: !109, line: 963, column: 14)
!1597 = distinct !DILexicalBlock(scope: !1582, file: !109, line: 961, column: 114)
!1598 = !DILocalVariable(name: "__r2l12", scope: !1596, file: !109, line: 963, type: !9)
!1599 = !DILocation(line: 0, scope: !1577)
!1600 = !DILocation(line: 950, column: 20, scope: !1583, atomGroup: 1, atomRank: 1)
!1601 = !DILocation(line: 954, column: 9, scope: !1582)
!1602 = !DILocation(line: 0, scope: !1582)
!1603 = !DILocation(line: 0, scope: !1586)
!1604 = !DILocation(line: 956, column: 75, scope: !1586)
!1605 = !DILocation(line: 956, column: 9, scope: !1582, atomGroup: 93, atomRank: 1)
!1606 = !DILocation(line: 956, column: 9, scope: !1582, atomGroup: 94, atomRank: 1)
!1607 = !DILocation(line: 0, scope: !1593)
!1608 = !DILocation(line: 961, column: 76, scope: !1593)
!1609 = !DILocation(line: 961, column: 9, scope: !1582, atomGroup: 95, atomRank: 1)
!1610 = !DILocation(line: 961, column: 9, scope: !1582, atomGroup: 96, atomRank: 1)
!1611 = !DILocation(line: 956, column: 42, scope: !1586, atomGroup: 5, atomRank: 2)
!1612 = !DILocation(line: 957, column: 23, scope: !1590, atomGroup: 9, atomRank: 2)
!1613 = !DILocation(line: 958, column: 38, scope: !1589, atomGroup: 10, atomRank: 2)
!1614 = !DILocation(line: 0, scope: !1589)
!1615 = !DILocation(line: 958, column: 85, scope: !1589)
!1616 = !DILocation(line: 956, column: 9, scope: !1582, atomGroup: 7, atomRank: 1)
!1617 = !DILocation(line: 956, column: 9, scope: !1582, atomGroup: 8, atomRank: 1)
!1618 = distinct !{!1618, !1619, !1620}
!1619 = !DILocation(line: 956, column: 9, scope: !1582)
!1620 = !DILocation(line: 959, column: 9, scope: !1582)
!1621 = !DILocation(line: 961, column: 42, scope: !1593, atomGroup: 14, atomRank: 2)
!1622 = !DILocation(line: 962, column: 23, scope: !1597, atomGroup: 18, atomRank: 2)
!1623 = !DILocation(line: 963, column: 39, scope: !1596, atomGroup: 19, atomRank: 2)
!1624 = !DILocation(line: 0, scope: !1596)
!1625 = !DILocation(line: 963, column: 87, scope: !1596)
!1626 = !DILocation(line: 961, column: 9, scope: !1582, atomGroup: 16, atomRank: 1)
!1627 = !DILocation(line: 961, column: 9, scope: !1582, atomGroup: 17, atomRank: 1)
!1628 = distinct !{!1628, !1629, !1630}
!1629 = !DILocation(line: 961, column: 9, scope: !1582)
!1630 = !DILocation(line: 964, column: 9, scope: !1582)
!1631 = !DILocation(line: 966, column: 5, scope: !1577, atomGroup: 21, atomRank: 1)
!1632 = !DISubprogram(name: "BtlScript_ResetView", scope: !5, file: !5, line: 135, type: !182, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1633 = !DISubprogram(name: "BtlScript_AddEvent", scope: !5, file: !5, line: 139, type: !1134, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1634 = !DISubprogram(name: "BtlScript_AddLine", scope: !5, file: !5, line: 138, type: !1635, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1635 = !DISubroutineType(types: !1636)
!1636 = !{null, !9, !9, !9}
!1637 = distinct !DISubprogram(name: "BtlScriptCmd_SetRule", scope: !109, file: !109, line: 971, type: !110, scopeLine: 971, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1638, keyInstructions: true)
!1638 = !{!1639, !1640, !1641, !1644, !1645, !1646, !1647}
!1639 = !DILocalVariable(name: "phase", arg: 1, scope: !1637, file: !109, line: 971, type: !52)
!1640 = !DILocalVariable(name: "taskWork", arg: 2, scope: !1637, file: !109, line: 971, type: !112)
!1641 = !DILocalVariable(name: "stage", scope: !1642, file: !109, line: 973, type: !9)
!1642 = distinct !DILexicalBlock(scope: !1643, file: !109, line: 972, column: 35)
!1643 = distinct !DILexicalBlock(scope: !1637, file: !109, line: 972, column: 9)
!1644 = !DILocalVariable(name: "bgm", scope: !1642, file: !109, line: 974, type: !9)
!1645 = !DILocalVariable(name: "timeLimit", scope: !1642, file: !109, line: 975, type: !9)
!1646 = !DILocalVariable(name: "announcer", scope: !1642, file: !109, line: 976, type: !9)
!1647 = !DILocalVariable(name: "unk10", scope: !1642, file: !109, line: 977, type: !9)
!1648 = !DILocation(line: 0, scope: !1637)
!1649 = !DILocation(line: 972, column: 20, scope: !1643, atomGroup: 1, atomRank: 1)
!1650 = !DILocation(line: 973, column: 21, scope: !1642, atomGroup: 3, atomRank: 2)
!1651 = !DILocation(line: 0, scope: !1642)
!1652 = !DILocation(line: 974, column: 19, scope: !1642, atomGroup: 4, atomRank: 2)
!1653 = !DILocation(line: 975, column: 25, scope: !1642, atomGroup: 5, atomRank: 2)
!1654 = !DILocation(line: 976, column: 25, scope: !1642, atomGroup: 6, atomRank: 2)
!1655 = !DILocation(line: 977, column: 21, scope: !1642, atomGroup: 7, atomRank: 2)
!1656 = !DILocation(line: 979, column: 9, scope: !1642)
!1657 = !DILocation(line: 980, column: 9, scope: !1642)
!1658 = !DILocation(line: 981, column: 5, scope: !1642)
!1659 = !DILocation(line: 982, column: 5, scope: !1637, atomGroup: 8, atomRank: 1)
!1660 = !DISubprogram(name: "Battle_ClearWork", scope: !1661, file: !1661, line: 171, type: !182, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1661 = !DIFile(filename: "include/battle/battle_work.h", directory: "/src")
!1662 = !DISubprogram(name: "BattleSetup_SetRule", scope: !1663, file: !1663, line: 133, type: !1664, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1663 = !DIFile(filename: "include/battle/battle_setup.h", directory: "/src")
!1664 = !DISubroutineType(types: !1665)
!1665 = !{null, !9, !9, !9, !9, !9, !9, !9}
!1666 = distinct !DISubprogram(name: "BtlScriptCmd_SetSide", scope: !109, file: !109, line: 986, type: !110, scopeLine: 986, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1667, keyInstructions: true)
!1667 = !{!1668, !1669, !1670, !1673}
!1668 = !DILocalVariable(name: "phase", arg: 1, scope: !1666, file: !109, line: 986, type: !52)
!1669 = !DILocalVariable(name: "taskWork", arg: 2, scope: !1666, file: !109, line: 986, type: !112)
!1670 = !DILocalVariable(name: "side", scope: !1671, file: !109, line: 988, type: !9)
!1671 = distinct !DILexicalBlock(scope: !1672, file: !109, line: 987, column: 35)
!1672 = distinct !DILexicalBlock(scope: !1666, file: !109, line: 987, column: 9)
!1673 = !DILocalVariable(name: "count", scope: !1671, file: !109, line: 989, type: !9)
!1674 = !DILocation(line: 0, scope: !1666)
!1675 = !DILocation(line: 987, column: 20, scope: !1672, atomGroup: 1, atomRank: 1)
!1676 = !DILocation(line: 988, column: 20, scope: !1671, atomGroup: 3, atomRank: 2)
!1677 = !DILocation(line: 0, scope: !1671)
!1678 = !DILocation(line: 989, column: 21, scope: !1671, atomGroup: 4, atomRank: 2)
!1679 = !DILocation(line: 991, column: 40, scope: !1671)
!1680 = !DILocation(line: 991, column: 35, scope: !1671)
!1681 = !DILocation(line: 991, column: 9, scope: !1671)
!1682 = !DILocation(line: 992, column: 5, scope: !1671)
!1683 = !DILocation(line: 993, column: 5, scope: !1666, atomGroup: 5, atomRank: 1)
!1684 = !DISubprogram(name: "BattleSetup_SetSide", scope: !1663, file: !1663, line: 134, type: !1685, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1685 = !DISubroutineType(types: !1686)
!1686 = !{null, !9, !9, !9, !9, !9, !9, !9, !1687}
!1687 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1688, size: 64)
!1688 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleCharaBits", file: !1689, line: 159, baseType: !1690)
!1689 = !DIFile(filename: "include/battle/battle.h", directory: "/src")
!1690 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleCharaBits", file: !1689, line: 157, size: 512, elements: !1691)
!1691 = !{!1692}
!1692 = !DIDerivedType(tag: DW_TAG_member, name: "bits", scope: !1690, file: !1689, line: 158, baseType: !1693, size: 512)
!1693 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1694, size: 512, elements: !86)
!1694 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !10, line: 20, baseType: !1695)
!1695 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!1696 = distinct !DISubprogram(name: "BtlScriptCmd_SetMember", scope: !109, file: !109, line: 999, type: !110, scopeLine: 999, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1697, keyInstructions: true)
!1697 = !{!1698, !1699, !1700, !1701, !1702, !1705, !1706, !1707, !1708, !1709, !1710, !1711, !1712}
!1698 = !DILocalVariable(name: "phase", arg: 1, scope: !1696, file: !109, line: 999, type: !52)
!1699 = !DILocalVariable(name: "taskWork", arg: 2, scope: !1696, file: !109, line: 999, type: !112)
!1700 = !DILocalVariable(name: "items", scope: !1696, file: !109, line: 1000, type: !81)
!1701 = !DILocalVariable(name: "work", scope: !1696, file: !109, line: 1001, type: !71)
!1702 = !DILocalVariable(name: "who", scope: !1703, file: !109, line: 1004, type: !9)
!1703 = distinct !DILexicalBlock(scope: !1704, file: !109, line: 1003, column: 35)
!1704 = distinct !DILexicalBlock(scope: !1696, file: !109, line: 1003, column: 9)
!1705 = !DILocalVariable(name: "member", scope: !1703, file: !109, line: 1005, type: !9)
!1706 = !DILocalVariable(name: "side", scope: !1703, file: !109, line: 1006, type: !9)
!1707 = !DILocalVariable(name: "chara", scope: !1703, file: !109, line: 1007, type: !9)
!1708 = !DILocalVariable(name: "costume", scope: !1703, file: !109, line: 1008, type: !9)
!1709 = !DILocalVariable(name: "variant", scope: !1703, file: !109, line: 1009, type: !9)
!1710 = !DILocalVariable(name: "cpuLevel", scope: !1703, file: !109, line: 1010, type: !9)
!1711 = !DILocalVariable(name: "item7", scope: !1703, file: !109, line: 1011, type: !9)
!1712 = !DILocalVariable(name: "health", scope: !1703, file: !109, line: 1012, type: !9)
!1713 = distinct !DIAssignID()
!1714 = !DILocation(line: 0, scope: !1696)
!1715 = !DILocation(line: 1000, column: 5, scope: !1696)
!1716 = !DILocation(line: 1003, column: 20, scope: !1704, atomGroup: 2, atomRank: 1)
!1717 = !DILocation(line: 1004, column: 19, scope: !1703, atomGroup: 4, atomRank: 2)
!1718 = !DILocation(line: 0, scope: !1703)
!1719 = !DILocation(line: 1005, column: 26, scope: !1703, atomGroup: 5, atomRank: 2)
!1720 = !DILocation(line: 1006, column: 28, scope: !1703)
!1721 = !DILocation(line: 1006, column: 35, scope: !1703, atomGroup: 6, atomRank: 2)
!1722 = !DILocation(line: 1007, column: 21, scope: !1703, atomGroup: 7, atomRank: 2)
!1723 = !DILocation(line: 1008, column: 23, scope: !1703, atomGroup: 8, atomRank: 2)
!1724 = !DILocation(line: 1009, column: 23, scope: !1703, atomGroup: 9, atomRank: 2)
!1725 = !DILocation(line: 1010, column: 24, scope: !1703, atomGroup: 10, atomRank: 2)
!1726 = !DILocation(line: 1011, column: 21, scope: !1703, atomGroup: 11, atomRank: 2)
!1727 = !DILocation(line: 1012, column: 22, scope: !1703, atomGroup: 12, atomRank: 2)
!1728 = !DILocation(line: 1014, column: 23, scope: !1703, atomGroup: 13, atomRank: 2)
!1729 = !DILocation(line: 1014, column: 21, scope: !1703, atomGroup: 13, atomRank: 1)
!1730 = distinct !DIAssignID()
!1731 = !DILocation(line: 1015, column: 23, scope: !1703, atomGroup: 14, atomRank: 2)
!1732 = !DILocation(line: 1015, column: 9, scope: !1703)
!1733 = !DILocation(line: 1015, column: 21, scope: !1703, atomGroup: 14, atomRank: 1)
!1734 = distinct !DIAssignID()
!1735 = !DILocation(line: 1016, column: 23, scope: !1703, atomGroup: 15, atomRank: 2)
!1736 = !DILocation(line: 1016, column: 9, scope: !1703)
!1737 = !DILocation(line: 1016, column: 21, scope: !1703, atomGroup: 15, atomRank: 1)
!1738 = distinct !DIAssignID()
!1739 = !DILocation(line: 1017, column: 23, scope: !1703, atomGroup: 16, atomRank: 2)
!1740 = !DILocation(line: 1017, column: 9, scope: !1703)
!1741 = !DILocation(line: 1017, column: 21, scope: !1703, atomGroup: 16, atomRank: 1)
!1742 = distinct !DIAssignID()
!1743 = !DILocation(line: 1018, column: 23, scope: !1703, atomGroup: 17, atomRank: 2)
!1744 = !DILocation(line: 1018, column: 9, scope: !1703)
!1745 = !DILocation(line: 1018, column: 21, scope: !1703, atomGroup: 17, atomRank: 1)
!1746 = distinct !DIAssignID()
!1747 = !DILocation(line: 1019, column: 23, scope: !1703, atomGroup: 18, atomRank: 2)
!1748 = !DILocation(line: 1019, column: 9, scope: !1703)
!1749 = !DILocation(line: 1019, column: 21, scope: !1703, atomGroup: 18, atomRank: 1)
!1750 = distinct !DIAssignID()
!1751 = !DILocation(line: 1020, column: 23, scope: !1703, atomGroup: 19, atomRank: 2)
!1752 = !DILocation(line: 1020, column: 9, scope: !1703)
!1753 = !DILocation(line: 1020, column: 21, scope: !1703, atomGroup: 19, atomRank: 1)
!1754 = distinct !DIAssignID()
!1755 = !DILocation(line: 1021, column: 9, scope: !1703)
!1756 = !DILocation(line: 1021, column: 21, scope: !1703, atomGroup: 20, atomRank: 1)
!1757 = distinct !DIAssignID()
!1758 = !DILocation(line: 1022, column: 19, scope: !1759, atomGroup: 21, atomRank: 2)
!1759 = distinct !DILexicalBlock(scope: !1703, file: !109, line: 1022, column: 13)
!1760 = !DILocation(line: 1022, column: 19, scope: !1759, atomGroup: 21, atomRank: 1)
!1761 = !DILocation(line: 1023, column: 21, scope: !1762)
!1762 = distinct !DILexicalBlock(scope: !1759, file: !109, line: 1022, column: 25)
!1763 = !DILocation(line: 1023, column: 32, scope: !1762)
!1764 = !DILocation(line: 1023, column: 32, scope: !1762, atomGroup: 22, atomRank: 2)
!1765 = !DILocation(line: 1023, column: 13, scope: !1762, atomGroup: 22, atomRank: 1)
!1766 = !DILocation(line: 1025, column: 26, scope: !1767, atomGroup: 23, atomRank: 2)
!1767 = distinct !DILexicalBlock(scope: !1762, file: !109, line: 1023, column: 44)
!1768 = !DILocation(line: 1026, column: 17, scope: !1767, atomGroup: 24, atomRank: 1)
!1769 = !DILocation(line: 1028, column: 26, scope: !1767, atomGroup: 25, atomRank: 2)
!1770 = !DILocation(line: 1029, column: 17, scope: !1767, atomGroup: 26, atomRank: 1)
!1771 = !DILocation(line: 1031, column: 93, scope: !1762)
!1772 = !DILocation(line: 1031, column: 13, scope: !1762)
!1773 = !DILocation(line: 1032, column: 13, scope: !1762)
!1774 = !DILocation(line: 1032, column: 41, scope: !1762, atomGroup: 27, atomRank: 1)
!1775 = !DILocation(line: 1033, column: 9, scope: !1762)
!1776 = !DILocation(line: 1036, column: 1, scope: !1696)
!1777 = !DILocation(line: 1035, column: 5, scope: !1696, atomGroup: 29, atomRank: 1)
!1778 = !DISubprogram(name: "BattleSetup_SetMemberByItemIds", scope: !1663, file: !1663, line: 136, type: !1779, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1779 = !DISubroutineType(types: !1780)
!1780 = !{null, !9, !9, !9, !9, !9, !9, !22, !1781}
!1781 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !52, size: 64)
!1782 = distinct !DISubprogram(name: "BtlScriptCmd_SetStatus0", scope: !109, file: !109, line: 1040, type: !110, scopeLine: 1040, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1783, keyInstructions: true)
!1783 = !{!1784, !1785, !1786, !1787, !1790, !1791, !1793, !1797, !1798, !1802, !1803, !1807}
!1784 = !DILocalVariable(name: "phase", arg: 1, scope: !1782, file: !109, line: 1040, type: !52)
!1785 = !DILocalVariable(name: "taskWork", arg: 2, scope: !1782, file: !109, line: 1040, type: !112)
!1786 = !DILocalVariable(name: "work", scope: !1782, file: !109, line: 1041, type: !71)
!1787 = !DILocalVariable(name: "member", scope: !1788, file: !109, line: 1044, type: !9)
!1788 = distinct !DILexicalBlock(scope: !1789, file: !109, line: 1043, column: 35)
!1789 = distinct !DILexicalBlock(scope: !1782, file: !109, line: 1043, column: 9)
!1790 = !DILocalVariable(name: "value", scope: !1788, file: !109, line: 1045, type: !9)
!1791 = !DILocalVariable(name: "items", scope: !1788, file: !109, line: 1046, type: !1792)
!1792 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !81, size: 32)
!1793 = !DILocalVariable(name: "__r2l13", scope: !1794, file: !109, line: 1060, type: !9)
!1794 = distinct !DILexicalBlock(scope: !1795, file: !109, line: 1060, column: 14)
!1795 = distinct !DILexicalBlock(scope: !1796, file: !109, line: 1059, column: 34)
!1796 = distinct !DILexicalBlock(scope: !1788, file: !109, line: 1059, column: 13)
!1797 = !DILocalVariable(name: "__r2l14", scope: !1794, file: !109, line: 1060, type: !9)
!1798 = !DILocalVariable(name: "__r2l15", scope: !1799, file: !109, line: 1071, type: !9)
!1799 = distinct !DILexicalBlock(scope: !1800, file: !109, line: 1071, column: 14)
!1800 = distinct !DILexicalBlock(scope: !1801, file: !109, line: 1070, column: 34)
!1801 = distinct !DILexicalBlock(scope: !1788, file: !109, line: 1070, column: 13)
!1802 = !DILocalVariable(name: "__r2l16", scope: !1799, file: !109, line: 1071, type: !9)
!1803 = !DILocalVariable(name: "__r2l17", scope: !1804, file: !109, line: 1082, type: !9)
!1804 = distinct !DILexicalBlock(scope: !1805, file: !109, line: 1082, column: 14)
!1805 = distinct !DILexicalBlock(scope: !1806, file: !109, line: 1081, column: 34)
!1806 = distinct !DILexicalBlock(scope: !1788, file: !109, line: 1081, column: 13)
!1807 = !DILocalVariable(name: "__r2l18", scope: !1804, file: !109, line: 1082, type: !9)
!1808 = !DILocation(line: 0, scope: !1782)
!1809 = !DILocation(line: 1043, column: 20, scope: !1789, atomGroup: 2, atomRank: 1)
!1810 = !DILocation(line: 1044, column: 22, scope: !1788, atomGroup: 4, atomRank: 2)
!1811 = !DILocation(line: 0, scope: !1788)
!1812 = !DILocation(line: 1048, column: 13, scope: !1813)
!1813 = distinct !DILexicalBlock(scope: !1788, file: !109, line: 1048, column: 13)
!1814 = !DILocation(line: 1048, column: 13, scope: !1813, atomGroup: 5, atomRank: 2)
!1815 = !DILocation(line: 1048, column: 13, scope: !1813, atomGroup: 5, atomRank: 1)
!1816 = !DILocation(line: 1049, column: 22, scope: !1817, atomGroup: 6, atomRank: 2)
!1817 = distinct !DILexicalBlock(scope: !1813, file: !109, line: 1048, column: 34)
!1818 = !DILocation(line: 1050, column: 9, scope: !1817)
!1819 = !DILocation(line: 1051, column: 13, scope: !1820)
!1820 = distinct !DILexicalBlock(scope: !1788, file: !109, line: 1051, column: 13)
!1821 = !DILocation(line: 1051, column: 13, scope: !1820, atomGroup: 7, atomRank: 2)
!1822 = !DILocation(line: 1051, column: 13, scope: !1820, atomGroup: 7, atomRank: 1)
!1823 = !DILocation(line: 1052, column: 21, scope: !1824, atomGroup: 8, atomRank: 2)
!1824 = distinct !DILexicalBlock(scope: !1820, file: !109, line: 1051, column: 34)
!1825 = !DILocation(line: 1053, column: 23, scope: !1826, atomGroup: 9, atomRank: 2)
!1826 = distinct !DILexicalBlock(scope: !1824, file: !109, line: 1053, column: 17)
!1827 = !DILocation(line: 1053, column: 23, scope: !1826, atomGroup: 9, atomRank: 1)
!1828 = !DILocation(line: 1054, column: 46, scope: !1829)
!1829 = distinct !DILexicalBlock(scope: !1826, file: !109, line: 1053, column: 28)
!1830 = !DILocation(line: 1054, column: 17, scope: !1829)
!1831 = !DILocation(line: 1055, column: 13, scope: !1829)
!1832 = !DILocation(line: 1056, column: 46, scope: !1833)
!1833 = distinct !DILexicalBlock(scope: !1826, file: !109, line: 1055, column: 20)
!1834 = !DILocation(line: 1056, column: 17, scope: !1833)
!1835 = !DILocation(line: 1059, column: 13, scope: !1796)
!1836 = !DILocation(line: 1059, column: 13, scope: !1796, atomGroup: 10, atomRank: 2)
!1837 = !DILocation(line: 1059, column: 13, scope: !1796, atomGroup: 10, atomRank: 1)
!1838 = !DILocation(line: 1060, column: 39, scope: !1794, atomGroup: 11, atomRank: 2)
!1839 = !DILocation(line: 0, scope: !1794)
!1840 = !DILocation(line: 1060, column: 114, scope: !1794)
!1841 = !DILocation(line: 1060, column: 86, scope: !1794)
!1842 = !DILocation(line: 1061, column: 9, scope: !1795)
!1843 = !DILocation(line: 1062, column: 13, scope: !1844)
!1844 = distinct !DILexicalBlock(scope: !1788, file: !109, line: 1062, column: 13)
!1845 = !DILocation(line: 1062, column: 13, scope: !1844, atomGroup: 13, atomRank: 2)
!1846 = !DILocation(line: 1062, column: 13, scope: !1844, atomGroup: 13, atomRank: 1)
!1847 = !DILocation(line: 1063, column: 21, scope: !1848, atomGroup: 14, atomRank: 2)
!1848 = distinct !DILexicalBlock(scope: !1844, file: !109, line: 1062, column: 34)
!1849 = !DILocation(line: 1064, column: 23, scope: !1850, atomGroup: 15, atomRank: 2)
!1850 = distinct !DILexicalBlock(scope: !1848, file: !109, line: 1064, column: 17)
!1851 = !DILocation(line: 1064, column: 23, scope: !1850, atomGroup: 15, atomRank: 1)
!1852 = !DILocation(line: 1065, column: 17, scope: !1853)
!1853 = distinct !DILexicalBlock(scope: !1850, file: !109, line: 1064, column: 28)
!1854 = !DILocation(line: 1066, column: 13, scope: !1853)
!1855 = !DILocation(line: 1067, column: 50, scope: !1856)
!1856 = distinct !DILexicalBlock(scope: !1850, file: !109, line: 1066, column: 20)
!1857 = !DILocation(line: 1067, column: 17, scope: !1856)
!1858 = !DILocation(line: 1070, column: 13, scope: !1801)
!1859 = !DILocation(line: 1070, column: 13, scope: !1801, atomGroup: 16, atomRank: 2)
!1860 = !DILocation(line: 1070, column: 13, scope: !1801, atomGroup: 16, atomRank: 1)
!1861 = !DILocation(line: 1071, column: 39, scope: !1799, atomGroup: 17, atomRank: 2)
!1862 = !DILocation(line: 0, scope: !1799)
!1863 = !DILocation(line: 1071, column: 86, scope: !1799)
!1864 = !DILocation(line: 1072, column: 9, scope: !1800)
!1865 = !DILocation(line: 1073, column: 13, scope: !1866)
!1866 = distinct !DILexicalBlock(scope: !1788, file: !109, line: 1073, column: 13)
!1867 = !DILocation(line: 1073, column: 13, scope: !1866, atomGroup: 19, atomRank: 2)
!1868 = !DILocation(line: 1073, column: 13, scope: !1866, atomGroup: 19, atomRank: 1)
!1869 = !DILocation(line: 1074, column: 21, scope: !1870, atomGroup: 20, atomRank: 2)
!1870 = distinct !DILexicalBlock(scope: !1866, file: !109, line: 1073, column: 34)
!1871 = !DILocation(line: 1075, column: 23, scope: !1872, atomGroup: 21, atomRank: 2)
!1872 = distinct !DILexicalBlock(scope: !1870, file: !109, line: 1075, column: 17)
!1873 = !DILocation(line: 1075, column: 23, scope: !1872, atomGroup: 21, atomRank: 1)
!1874 = !DILocation(line: 1076, column: 17, scope: !1875)
!1875 = distinct !DILexicalBlock(scope: !1872, file: !109, line: 1075, column: 28)
!1876 = !DILocation(line: 1077, column: 13, scope: !1875)
!1877 = !DILocation(line: 1078, column: 51, scope: !1878)
!1878 = distinct !DILexicalBlock(scope: !1872, file: !109, line: 1077, column: 20)
!1879 = !DILocation(line: 1078, column: 17, scope: !1878)
!1880 = !DILocation(line: 1081, column: 13, scope: !1806)
!1881 = !DILocation(line: 1081, column: 13, scope: !1806, atomGroup: 22, atomRank: 2)
!1882 = !DILocation(line: 1081, column: 13, scope: !1806, atomGroup: 22, atomRank: 1)
!1883 = !DILocation(line: 1082, column: 39, scope: !1804, atomGroup: 23, atomRank: 2)
!1884 = !DILocation(line: 0, scope: !1804)
!1885 = !DILocation(line: 1082, column: 86, scope: !1804)
!1886 = !DILocation(line: 1083, column: 9, scope: !1805)
!1887 = !DILocation(line: 1084, column: 18, scope: !1788, atomGroup: 25, atomRank: 2)
!1888 = !DILocation(line: 1085, column: 13, scope: !1889)
!1889 = distinct !DILexicalBlock(scope: !1788, file: !109, line: 1085, column: 13)
!1890 = !DILocation(line: 1085, column: 13, scope: !1889, atomGroup: 26, atomRank: 2)
!1891 = !DILocation(line: 1085, column: 13, scope: !1889, atomGroup: 26, atomRank: 1)
!1892 = !DILocation(line: 1086, column: 28, scope: !1893, atomGroup: 27, atomRank: 2)
!1893 = distinct !DILexicalBlock(scope: !1889, file: !109, line: 1085, column: 34)
!1894 = !DILocation(line: 1086, column: 26, scope: !1893, atomGroup: 27, atomRank: 1)
!1895 = !DILocation(line: 1087, column: 9, scope: !1893)
!1896 = !DILocation(line: 1088, column: 13, scope: !1897)
!1897 = distinct !DILexicalBlock(scope: !1788, file: !109, line: 1088, column: 13)
!1898 = !DILocation(line: 1088, column: 13, scope: !1897, atomGroup: 28, atomRank: 2)
!1899 = !DILocation(line: 1088, column: 13, scope: !1897, atomGroup: 28, atomRank: 1)
!1900 = !DILocation(line: 1089, column: 28, scope: !1901, atomGroup: 29, atomRank: 2)
!1901 = distinct !DILexicalBlock(scope: !1897, file: !109, line: 1088, column: 34)
!1902 = !DILocation(line: 1089, column: 13, scope: !1901)
!1903 = !DILocation(line: 1089, column: 26, scope: !1901, atomGroup: 29, atomRank: 1)
!1904 = !DILocation(line: 1090, column: 9, scope: !1901)
!1905 = !DILocation(line: 1091, column: 13, scope: !1906)
!1906 = distinct !DILexicalBlock(scope: !1788, file: !109, line: 1091, column: 13)
!1907 = !DILocation(line: 1091, column: 13, scope: !1906, atomGroup: 30, atomRank: 2)
!1908 = !DILocation(line: 1091, column: 13, scope: !1906, atomGroup: 30, atomRank: 1)
!1909 = !DILocation(line: 1092, column: 28, scope: !1910, atomGroup: 31, atomRank: 2)
!1910 = distinct !DILexicalBlock(scope: !1906, file: !109, line: 1091, column: 34)
!1911 = !DILocation(line: 1092, column: 13, scope: !1910)
!1912 = !DILocation(line: 1092, column: 26, scope: !1910, atomGroup: 31, atomRank: 1)
!1913 = !DILocation(line: 1093, column: 9, scope: !1910)
!1914 = !DILocation(line: 1094, column: 13, scope: !1915)
!1915 = distinct !DILexicalBlock(scope: !1788, file: !109, line: 1094, column: 13)
!1916 = !DILocation(line: 1094, column: 13, scope: !1915, atomGroup: 32, atomRank: 2)
!1917 = !DILocation(line: 1094, column: 13, scope: !1915, atomGroup: 32, atomRank: 1)
!1918 = !DILocation(line: 1095, column: 28, scope: !1919, atomGroup: 33, atomRank: 2)
!1919 = distinct !DILexicalBlock(scope: !1915, file: !109, line: 1094, column: 34)
!1920 = !DILocation(line: 1095, column: 13, scope: !1919)
!1921 = !DILocation(line: 1095, column: 26, scope: !1919, atomGroup: 33, atomRank: 1)
!1922 = !DILocation(line: 1096, column: 9, scope: !1919)
!1923 = !DILocation(line: 1097, column: 13, scope: !1924)
!1924 = distinct !DILexicalBlock(scope: !1788, file: !109, line: 1097, column: 13)
!1925 = !DILocation(line: 1097, column: 13, scope: !1924, atomGroup: 34, atomRank: 2)
!1926 = !DILocation(line: 1097, column: 13, scope: !1924, atomGroup: 34, atomRank: 1)
!1927 = !DILocation(line: 1098, column: 28, scope: !1928, atomGroup: 35, atomRank: 2)
!1928 = distinct !DILexicalBlock(scope: !1924, file: !109, line: 1097, column: 34)
!1929 = !DILocation(line: 1098, column: 13, scope: !1928)
!1930 = !DILocation(line: 1098, column: 26, scope: !1928, atomGroup: 35, atomRank: 1)
!1931 = !DILocation(line: 1099, column: 9, scope: !1928)
!1932 = !DILocation(line: 1100, column: 13, scope: !1933)
!1933 = distinct !DILexicalBlock(scope: !1788, file: !109, line: 1100, column: 13)
!1934 = !DILocation(line: 1100, column: 13, scope: !1933, atomGroup: 36, atomRank: 2)
!1935 = !DILocation(line: 1100, column: 13, scope: !1933, atomGroup: 36, atomRank: 1)
!1936 = !DILocation(line: 1101, column: 28, scope: !1937, atomGroup: 37, atomRank: 2)
!1937 = distinct !DILexicalBlock(scope: !1933, file: !109, line: 1100, column: 34)
!1938 = !DILocation(line: 1101, column: 13, scope: !1937)
!1939 = !DILocation(line: 1101, column: 26, scope: !1937, atomGroup: 37, atomRank: 1)
!1940 = !DILocation(line: 1102, column: 9, scope: !1937)
!1941 = !DILocation(line: 1103, column: 13, scope: !1942)
!1942 = distinct !DILexicalBlock(scope: !1788, file: !109, line: 1103, column: 13)
!1943 = !DILocation(line: 1103, column: 13, scope: !1942, atomGroup: 38, atomRank: 2)
!1944 = !DILocation(line: 1103, column: 13, scope: !1942, atomGroup: 38, atomRank: 1)
!1945 = !DILocation(line: 1104, column: 28, scope: !1946, atomGroup: 39, atomRank: 2)
!1946 = distinct !DILexicalBlock(scope: !1942, file: !109, line: 1103, column: 34)
!1947 = !DILocation(line: 1104, column: 13, scope: !1946)
!1948 = !DILocation(line: 1104, column: 26, scope: !1946, atomGroup: 39, atomRank: 1)
!1949 = !DILocation(line: 1105, column: 9, scope: !1946)
!1950 = !DILocation(line: 1106, column: 45, scope: !1788)
!1951 = !DILocation(line: 1106, column: 9, scope: !1788)
!1952 = !DILocation(line: 1107, column: 5, scope: !1788)
!1953 = !DILocation(line: 1108, column: 5, scope: !1782, atomGroup: 41, atomRank: 1)
!1954 = !DISubprogram(name: "BtlFacade_RaiseHp", scope: !93, file: !93, line: 90, type: !818, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1955 = !DISubprogram(name: "BtlFacade_LowerHp", scope: !93, file: !93, line: 91, type: !818, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1956 = !DISubprogram(name: "BtlFacade_AddHp", scope: !93, file: !93, line: 89, type: !818, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1957 = !DISubprogram(name: "BtlFacade_RaiseGaugeC", scope: !93, file: !93, line: 93, type: !1635, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1958 = !DISubprogram(name: "BtlFacade_LowerGaugeC", scope: !93, file: !93, line: 94, type: !1635, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1959 = !DISubprogram(name: "BtlFacade_AddGaugeC", scope: !93, file: !93, line: 92, type: !1635, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1960 = !DISubprogram(name: "BtlFacade_RaiseGauge14", scope: !93, file: !93, line: 96, type: !1635, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1961 = !DISubprogram(name: "BtlFacade_LowerGauge14", scope: !93, file: !93, line: 97, type: !1635, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1962 = !DISubprogram(name: "BtlFacade_SetMemberItems", scope: !93, file: !93, line: 88, type: !1963, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1963 = !DISubroutineType(types: !1964)
!1964 = !{null, !9, !9, !1965}
!1965 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !92, size: 64)
!1966 = distinct !DISubprogram(name: "BtlScriptCmd_SetStatus1", scope: !109, file: !109, line: 1113, type: !110, scopeLine: 1113, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1967, keyInstructions: true)
!1967 = !{!1968, !1969, !1970, !1971, !1972, !1975, !1976, !1977, !1981, !1982, !1983, !1987, !1988, !1989, !1993, !1994}
!1968 = !DILocalVariable(name: "phase", arg: 1, scope: !1966, file: !109, line: 1113, type: !52)
!1969 = !DILocalVariable(name: "taskWork", arg: 2, scope: !1966, file: !109, line: 1113, type: !112)
!1970 = !DILocalVariable(name: "side", scope: !1966, file: !109, line: 1114, type: !9)
!1971 = !DILocalVariable(name: "work", scope: !1966, file: !109, line: 1115, type: !71)
!1972 = !DILocalVariable(name: "member", scope: !1973, file: !109, line: 1118, type: !9)
!1973 = distinct !DILexicalBlock(scope: !1974, file: !109, line: 1117, column: 35)
!1974 = distinct !DILexicalBlock(scope: !1966, file: !109, line: 1117, column: 9)
!1975 = !DILocalVariable(name: "value", scope: !1973, file: !109, line: 1119, type: !9)
!1976 = !DILocalVariable(name: "items", scope: !1973, file: !109, line: 1120, type: !1792)
!1977 = !DILocalVariable(name: "__r2l19", scope: !1978, file: !109, line: 1146, type: !9)
!1978 = distinct !DILexicalBlock(scope: !1979, file: !109, line: 1146, column: 14)
!1979 = distinct !DILexicalBlock(scope: !1980, file: !109, line: 1145, column: 34)
!1980 = distinct !DILexicalBlock(scope: !1973, file: !109, line: 1145, column: 13)
!1981 = !DILocalVariable(name: "__r2l20", scope: !1978, file: !109, line: 1146, type: !9)
!1982 = !DILocalVariable(name: "__r2l21", scope: !1978, file: !109, line: 1146, type: !9)
!1983 = !DILocalVariable(name: "__r2l22", scope: !1984, file: !109, line: 1157, type: !9)
!1984 = distinct !DILexicalBlock(scope: !1985, file: !109, line: 1157, column: 14)
!1985 = distinct !DILexicalBlock(scope: !1986, file: !109, line: 1156, column: 34)
!1986 = distinct !DILexicalBlock(scope: !1973, file: !109, line: 1156, column: 13)
!1987 = !DILocalVariable(name: "__r2l23", scope: !1984, file: !109, line: 1157, type: !9)
!1988 = !DILocalVariable(name: "__r2l24", scope: !1984, file: !109, line: 1157, type: !9)
!1989 = !DILocalVariable(name: "__r2l25", scope: !1990, file: !109, line: 1168, type: !9)
!1990 = distinct !DILexicalBlock(scope: !1991, file: !109, line: 1168, column: 14)
!1991 = distinct !DILexicalBlock(scope: !1992, file: !109, line: 1167, column: 34)
!1992 = distinct !DILexicalBlock(scope: !1973, file: !109, line: 1167, column: 13)
!1993 = !DILocalVariable(name: "__r2l26", scope: !1990, file: !109, line: 1168, type: !9)
!1994 = !DILocalVariable(name: "__r2l27", scope: !1990, file: !109, line: 1168, type: !9)
!1995 = !DILocation(line: 0, scope: !1966)
!1996 = !DILocation(line: 1117, column: 20, scope: !1974, atomGroup: 3, atomRank: 1)
!1997 = !DILocation(line: 1118, column: 22, scope: !1973, atomGroup: 5, atomRank: 2)
!1998 = !DILocation(line: 0, scope: !1973)
!1999 = !DILocation(line: 1122, column: 13, scope: !2000)
!2000 = distinct !DILexicalBlock(scope: !1973, file: !109, line: 1122, column: 13)
!2001 = !DILocation(line: 1122, column: 13, scope: !2000, atomGroup: 6, atomRank: 2)
!2002 = !DILocation(line: 1122, column: 13, scope: !2000, atomGroup: 6, atomRank: 1)
!2003 = !DILocation(line: 1123, column: 22, scope: !2004, atomGroup: 7, atomRank: 2)
!2004 = distinct !DILexicalBlock(scope: !2000, file: !109, line: 1122, column: 34)
!2005 = !DILocation(line: 1124, column: 9, scope: !2004)
!2006 = !DILocation(line: 1125, column: 13, scope: !2007)
!2007 = distinct !DILexicalBlock(scope: !1973, file: !109, line: 1125, column: 13)
!2008 = !DILocation(line: 1125, column: 13, scope: !2007, atomGroup: 8, atomRank: 2)
!2009 = !DILocation(line: 1125, column: 13, scope: !2007, atomGroup: 8, atomRank: 1)
!2010 = !DILocation(line: 1126, column: 21, scope: !2011, atomGroup: 9, atomRank: 2)
!2011 = distinct !DILexicalBlock(scope: !2007, file: !109, line: 1125, column: 34)
!2012 = !DILocation(line: 1127, column: 21, scope: !2011)
!2013 = !DILocation(line: 1127, column: 32, scope: !2011)
!2014 = !DILocation(line: 1127, column: 32, scope: !2011, atomGroup: 10, atomRank: 2)
!2015 = !DILocation(line: 1127, column: 13, scope: !2011, atomGroup: 10, atomRank: 1)
!2016 = !DILocation(line: 1129, column: 23, scope: !2017, atomGroup: 11, atomRank: 2)
!2017 = distinct !DILexicalBlock(scope: !2011, file: !109, line: 1127, column: 44)
!2018 = !DILocation(line: 1130, column: 17, scope: !2017, atomGroup: 12, atomRank: 1)
!2019 = !DILocation(line: 1132, column: 23, scope: !2017, atomGroup: 13, atomRank: 2)
!2020 = !DILocation(line: 1133, column: 17, scope: !2017, atomGroup: 14, atomRank: 1)
!2021 = !DILocation(line: 0, scope: !2011)
!2022 = !DILocation(line: 1135, column: 13, scope: !2011)
!2023 = !DILocation(line: 1136, column: 9, scope: !2011)
!2024 = !DILocation(line: 1137, column: 13, scope: !2025)
!2025 = distinct !DILexicalBlock(scope: !1973, file: !109, line: 1137, column: 13)
!2026 = !DILocation(line: 1137, column: 13, scope: !2025, atomGroup: 15, atomRank: 2)
!2027 = !DILocation(line: 1137, column: 13, scope: !2025, atomGroup: 15, atomRank: 1)
!2028 = !DILocation(line: 1138, column: 21, scope: !2029, atomGroup: 16, atomRank: 2)
!2029 = distinct !DILexicalBlock(scope: !2025, file: !109, line: 1137, column: 34)
!2030 = !DILocation(line: 1139, column: 23, scope: !2031, atomGroup: 17, atomRank: 2)
!2031 = distinct !DILexicalBlock(scope: !2029, file: !109, line: 1139, column: 17)
!2032 = !DILocation(line: 1139, column: 23, scope: !2031, atomGroup: 17, atomRank: 1)
!2033 = !DILocation(line: 1140, column: 49, scope: !2034)
!2034 = distinct !DILexicalBlock(scope: !2031, file: !109, line: 1139, column: 28)
!2035 = !DILocation(line: 1140, column: 17, scope: !2034)
!2036 = !DILocation(line: 1141, column: 13, scope: !2034)
!2037 = !DILocation(line: 1142, column: 49, scope: !2038)
!2038 = distinct !DILexicalBlock(scope: !2031, file: !109, line: 1141, column: 20)
!2039 = !DILocation(line: 1142, column: 17, scope: !2038)
!2040 = !DILocation(line: 1145, column: 13, scope: !1980)
!2041 = !DILocation(line: 1145, column: 13, scope: !1980, atomGroup: 18, atomRank: 2)
!2042 = !DILocation(line: 1145, column: 13, scope: !1980, atomGroup: 18, atomRank: 1)
!2043 = !DILocation(line: 1146, column: 39, scope: !1978, atomGroup: 19, atomRank: 2)
!2044 = !DILocation(line: 0, scope: !1978)
!2045 = !DILocation(line: 1146, column: 150, scope: !1978)
!2046 = !DILocation(line: 1146, column: 116, scope: !1978)
!2047 = !DILocation(line: 1147, column: 9, scope: !1979)
!2048 = !DILocation(line: 1148, column: 13, scope: !2049)
!2049 = distinct !DILexicalBlock(scope: !1973, file: !109, line: 1148, column: 13)
!2050 = !DILocation(line: 1148, column: 13, scope: !2049, atomGroup: 22, atomRank: 2)
!2051 = !DILocation(line: 1148, column: 13, scope: !2049, atomGroup: 22, atomRank: 1)
!2052 = !DILocation(line: 1149, column: 21, scope: !2053, atomGroup: 23, atomRank: 2)
!2053 = distinct !DILexicalBlock(scope: !2049, file: !109, line: 1148, column: 34)
!2054 = !DILocation(line: 1150, column: 23, scope: !2055, atomGroup: 24, atomRank: 2)
!2055 = distinct !DILexicalBlock(scope: !2053, file: !109, line: 1150, column: 17)
!2056 = !DILocation(line: 1150, column: 23, scope: !2055, atomGroup: 24, atomRank: 1)
!2057 = !DILocation(line: 1151, column: 17, scope: !2058)
!2058 = distinct !DILexicalBlock(scope: !2055, file: !109, line: 1150, column: 28)
!2059 = !DILocation(line: 1152, column: 13, scope: !2058)
!2060 = !DILocation(line: 1153, column: 53, scope: !2061)
!2061 = distinct !DILexicalBlock(scope: !2055, file: !109, line: 1152, column: 20)
!2062 = !DILocation(line: 1153, column: 17, scope: !2061)
!2063 = !DILocation(line: 1156, column: 13, scope: !1986)
!2064 = !DILocation(line: 1156, column: 13, scope: !1986, atomGroup: 25, atomRank: 2)
!2065 = !DILocation(line: 1156, column: 13, scope: !1986, atomGroup: 25, atomRank: 1)
!2066 = !DILocation(line: 1157, column: 39, scope: !1984, atomGroup: 26, atomRank: 2)
!2067 = !DILocation(line: 0, scope: !1984)
!2068 = !DILocation(line: 1157, column: 116, scope: !1984)
!2069 = !DILocation(line: 1158, column: 9, scope: !1985)
!2070 = !DILocation(line: 1159, column: 13, scope: !2071)
!2071 = distinct !DILexicalBlock(scope: !1973, file: !109, line: 1159, column: 13)
!2072 = !DILocation(line: 1159, column: 13, scope: !2071, atomGroup: 29, atomRank: 2)
!2073 = !DILocation(line: 1159, column: 13, scope: !2071, atomGroup: 29, atomRank: 1)
!2074 = !DILocation(line: 1160, column: 21, scope: !2075, atomGroup: 30, atomRank: 2)
!2075 = distinct !DILexicalBlock(scope: !2071, file: !109, line: 1159, column: 34)
!2076 = !DILocation(line: 1161, column: 23, scope: !2077, atomGroup: 31, atomRank: 2)
!2077 = distinct !DILexicalBlock(scope: !2075, file: !109, line: 1161, column: 17)
!2078 = !DILocation(line: 1161, column: 23, scope: !2077, atomGroup: 31, atomRank: 1)
!2079 = !DILocation(line: 1162, column: 17, scope: !2080)
!2080 = distinct !DILexicalBlock(scope: !2077, file: !109, line: 1161, column: 28)
!2081 = !DILocation(line: 1163, column: 13, scope: !2080)
!2082 = !DILocation(line: 1164, column: 54, scope: !2083)
!2083 = distinct !DILexicalBlock(scope: !2077, file: !109, line: 1163, column: 20)
!2084 = !DILocation(line: 1164, column: 17, scope: !2083)
!2085 = !DILocation(line: 1167, column: 13, scope: !1992)
!2086 = !DILocation(line: 1167, column: 13, scope: !1992, atomGroup: 32, atomRank: 2)
!2087 = !DILocation(line: 1167, column: 13, scope: !1992, atomGroup: 32, atomRank: 1)
!2088 = !DILocation(line: 1168, column: 39, scope: !1990, atomGroup: 33, atomRank: 2)
!2089 = !DILocation(line: 0, scope: !1990)
!2090 = !DILocation(line: 1168, column: 116, scope: !1990)
!2091 = !DILocation(line: 1169, column: 9, scope: !1991)
!2092 = !DILocation(line: 1170, column: 18, scope: !1973, atomGroup: 36, atomRank: 2)
!2093 = !DILocation(line: 1171, column: 13, scope: !2094)
!2094 = distinct !DILexicalBlock(scope: !1973, file: !109, line: 1171, column: 13)
!2095 = !DILocation(line: 1171, column: 13, scope: !2094, atomGroup: 37, atomRank: 2)
!2096 = !DILocation(line: 1171, column: 13, scope: !2094, atomGroup: 37, atomRank: 1)
!2097 = !DILocation(line: 1172, column: 28, scope: !2098, atomGroup: 38, atomRank: 2)
!2098 = distinct !DILexicalBlock(scope: !2094, file: !109, line: 1171, column: 34)
!2099 = !DILocation(line: 1172, column: 26, scope: !2098, atomGroup: 38, atomRank: 1)
!2100 = !DILocation(line: 1173, column: 9, scope: !2098)
!2101 = !DILocation(line: 1174, column: 13, scope: !2102)
!2102 = distinct !DILexicalBlock(scope: !1973, file: !109, line: 1174, column: 13)
!2103 = !DILocation(line: 1174, column: 13, scope: !2102, atomGroup: 39, atomRank: 2)
!2104 = !DILocation(line: 1174, column: 13, scope: !2102, atomGroup: 39, atomRank: 1)
!2105 = !DILocation(line: 1175, column: 28, scope: !2106, atomGroup: 40, atomRank: 2)
!2106 = distinct !DILexicalBlock(scope: !2102, file: !109, line: 1174, column: 34)
!2107 = !DILocation(line: 1175, column: 13, scope: !2106)
!2108 = !DILocation(line: 1175, column: 26, scope: !2106, atomGroup: 40, atomRank: 1)
!2109 = !DILocation(line: 1176, column: 9, scope: !2106)
!2110 = !DILocation(line: 1177, column: 13, scope: !2111)
!2111 = distinct !DILexicalBlock(scope: !1973, file: !109, line: 1177, column: 13)
!2112 = !DILocation(line: 1177, column: 13, scope: !2111, atomGroup: 41, atomRank: 2)
!2113 = !DILocation(line: 1177, column: 13, scope: !2111, atomGroup: 41, atomRank: 1)
!2114 = !DILocation(line: 1178, column: 28, scope: !2115, atomGroup: 42, atomRank: 2)
!2115 = distinct !DILexicalBlock(scope: !2111, file: !109, line: 1177, column: 34)
!2116 = !DILocation(line: 1178, column: 13, scope: !2115)
!2117 = !DILocation(line: 1178, column: 26, scope: !2115, atomGroup: 42, atomRank: 1)
!2118 = !DILocation(line: 1179, column: 9, scope: !2115)
!2119 = !DILocation(line: 1180, column: 13, scope: !2120)
!2120 = distinct !DILexicalBlock(scope: !1973, file: !109, line: 1180, column: 13)
!2121 = !DILocation(line: 1180, column: 13, scope: !2120, atomGroup: 43, atomRank: 2)
!2122 = !DILocation(line: 1180, column: 13, scope: !2120, atomGroup: 43, atomRank: 1)
!2123 = !DILocation(line: 1181, column: 28, scope: !2124, atomGroup: 44, atomRank: 2)
!2124 = distinct !DILexicalBlock(scope: !2120, file: !109, line: 1180, column: 34)
!2125 = !DILocation(line: 1181, column: 13, scope: !2124)
!2126 = !DILocation(line: 1181, column: 26, scope: !2124, atomGroup: 44, atomRank: 1)
!2127 = !DILocation(line: 1182, column: 9, scope: !2124)
!2128 = !DILocation(line: 1183, column: 13, scope: !2129)
!2129 = distinct !DILexicalBlock(scope: !1973, file: !109, line: 1183, column: 13)
!2130 = !DILocation(line: 1183, column: 13, scope: !2129, atomGroup: 45, atomRank: 2)
!2131 = !DILocation(line: 1183, column: 13, scope: !2129, atomGroup: 45, atomRank: 1)
!2132 = !DILocation(line: 1184, column: 28, scope: !2133, atomGroup: 46, atomRank: 2)
!2133 = distinct !DILexicalBlock(scope: !2129, file: !109, line: 1183, column: 34)
!2134 = !DILocation(line: 1184, column: 13, scope: !2133)
!2135 = !DILocation(line: 1184, column: 26, scope: !2133, atomGroup: 46, atomRank: 1)
!2136 = !DILocation(line: 1185, column: 9, scope: !2133)
!2137 = !DILocation(line: 1186, column: 13, scope: !2138)
!2138 = distinct !DILexicalBlock(scope: !1973, file: !109, line: 1186, column: 13)
!2139 = !DILocation(line: 1186, column: 13, scope: !2138, atomGroup: 47, atomRank: 2)
!2140 = !DILocation(line: 1186, column: 13, scope: !2138, atomGroup: 47, atomRank: 1)
!2141 = !DILocation(line: 1187, column: 28, scope: !2142, atomGroup: 48, atomRank: 2)
!2142 = distinct !DILexicalBlock(scope: !2138, file: !109, line: 1186, column: 34)
!2143 = !DILocation(line: 1187, column: 13, scope: !2142)
!2144 = !DILocation(line: 1187, column: 26, scope: !2142, atomGroup: 48, atomRank: 1)
!2145 = !DILocation(line: 1188, column: 9, scope: !2142)
!2146 = !DILocation(line: 1189, column: 13, scope: !2147)
!2147 = distinct !DILexicalBlock(scope: !1973, file: !109, line: 1189, column: 13)
!2148 = !DILocation(line: 1189, column: 13, scope: !2147, atomGroup: 49, atomRank: 2)
!2149 = !DILocation(line: 1189, column: 13, scope: !2147, atomGroup: 49, atomRank: 1)
!2150 = !DILocation(line: 1190, column: 28, scope: !2151, atomGroup: 50, atomRank: 2)
!2151 = distinct !DILexicalBlock(scope: !2147, file: !109, line: 1189, column: 34)
!2152 = !DILocation(line: 1190, column: 13, scope: !2151)
!2153 = !DILocation(line: 1190, column: 26, scope: !2151, atomGroup: 50, atomRank: 1)
!2154 = !DILocation(line: 1191, column: 9, scope: !2151)
!2155 = !DILocation(line: 1192, column: 13, scope: !2156)
!2156 = distinct !DILexicalBlock(scope: !1973, file: !109, line: 1192, column: 13)
!2157 = !DILocation(line: 1192, column: 13, scope: !2156, atomGroup: 51, atomRank: 2)
!2158 = !DILocation(line: 1192, column: 13, scope: !2156, atomGroup: 51, atomRank: 1)
!2159 = !DILocation(line: 1193, column: 28, scope: !2160, atomGroup: 52, atomRank: 2)
!2160 = distinct !DILexicalBlock(scope: !2156, file: !109, line: 1192, column: 34)
!2161 = !DILocation(line: 1193, column: 13, scope: !2160)
!2162 = !DILocation(line: 1193, column: 26, scope: !2160, atomGroup: 52, atomRank: 1)
!2163 = !DILocation(line: 1194, column: 9, scope: !2160)
!2164 = !DILocation(line: 1195, column: 48, scope: !1973)
!2165 = !DILocation(line: 1195, column: 9, scope: !1973)
!2166 = !DILocation(line: 1196, column: 5, scope: !1973)
!2167 = !DILocation(line: 1197, column: 5, scope: !1966, atomGroup: 54, atomRank: 1)
!2168 = !DISubprogram(name: "BtlFacade_SetCpuParam8Ex", linkageName: "BtlFacade_SetCpuParam8", scope: !109, file: !109, line: 46, type: !1134, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2169 = distinct !DISubprogram(name: "BtlScriptCmd_SetSpeakers", scope: !109, file: !109, line: 1201, type: !110, scopeLine: 1201, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2170, keyInstructions: true)
!2170 = !{!2171, !2172, !2173, !2176, !2177, !2179, !2180, !2183}
!2171 = !DILocalVariable(name: "phase", arg: 1, scope: !2169, file: !109, line: 1201, type: !52)
!2172 = !DILocalVariable(name: "taskWork", arg: 2, scope: !2169, file: !109, line: 1201, type: !112)
!2173 = !DILocalVariable(name: "i", scope: !2174, file: !109, line: 1203, type: !9)
!2174 = distinct !DILexicalBlock(scope: !2175, file: !109, line: 1202, column: 35)
!2175 = distinct !DILexicalBlock(scope: !2169, file: !109, line: 1202, column: 9)
!2176 = !DILocalVariable(name: "line", scope: !2174, file: !109, line: 1204, type: !9)
!2177 = !DILocalVariable(name: "__r2l28", scope: !2178, file: !109, line: 1207, type: !9)
!2178 = distinct !DILexicalBlock(scope: !2174, file: !109, line: 1207, column: 17)
!2179 = !DILocalVariable(name: "__r2l29", scope: !2178, file: !109, line: 1207, type: !11)
!2180 = !DILocalVariable(name: "__r2l30", scope: !2181, file: !109, line: 1209, type: !9)
!2181 = distinct !DILexicalBlock(scope: !2182, file: !109, line: 1209, column: 14)
!2182 = distinct !DILexicalBlock(scope: !2174, file: !109, line: 1207, column: 116)
!2183 = !DILocalVariable(name: "__r2l31", scope: !2181, file: !109, line: 1209, type: !9)
!2184 = !DILocation(line: 0, scope: !2169)
!2185 = !DILocation(line: 1202, column: 20, scope: !2175, atomGroup: 1, atomRank: 1)
!2186 = !DILocation(line: 0, scope: !2174)
!2187 = !DILocation(line: 0, scope: !2178)
!2188 = !DILocation(line: 1207, column: 77, scope: !2178)
!2189 = !DILocation(line: 1207, column: 9, scope: !2174, atomGroup: 97, atomRank: 1)
!2190 = !DILocation(line: 1207, column: 9, scope: !2174, atomGroup: 98, atomRank: 1)
!2191 = !DILocation(line: 1207, column: 43, scope: !2178, atomGroup: 5, atomRank: 2)
!2192 = !DILocation(line: 1208, column: 20, scope: !2182, atomGroup: 9, atomRank: 2)
!2193 = !DILocation(line: 1209, column: 39, scope: !2181, atomGroup: 10, atomRank: 2)
!2194 = !DILocation(line: 0, scope: !2181)
!2195 = !DILocation(line: 1209, column: 84, scope: !2181)
!2196 = !DILocation(line: 1207, column: 9, scope: !2174, atomGroup: 7, atomRank: 1)
!2197 = !DILocation(line: 1207, column: 9, scope: !2174, atomGroup: 8, atomRank: 1)
!2198 = distinct !{!2198, !2199, !2200}
!2199 = !DILocation(line: 1207, column: 9, scope: !2174)
!2200 = !DILocation(line: 1210, column: 9, scope: !2174)
!2201 = !DILocation(line: 1212, column: 5, scope: !2169, atomGroup: 12, atomRank: 1)
!2202 = !DISubprogram(name: "BtlScript_SetSpeaker", scope: !5, file: !5, line: 132, type: !1134, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2203 = distinct !DISubprogram(name: "BtlScriptCmd_SetRewards", scope: !109, file: !109, line: 1216, type: !110, scopeLine: 1216, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2204, keyInstructions: true)
!2204 = !{!2205, !2206, !2207}
!2205 = !DILocalVariable(name: "phase", arg: 1, scope: !2203, file: !109, line: 1216, type: !52)
!2206 = !DILocalVariable(name: "taskWork", arg: 2, scope: !2203, file: !109, line: 1216, type: !112)
!2207 = !DILocalVariable(name: "reward", scope: !2203, file: !109, line: 1217, type: !2208)
!2208 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2209, size: 32)
!2209 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlScriptCmdReward", file: !45, line: 171, baseType: !2210)
!2210 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlScriptCmdReward", file: !45, line: 165, size: 480, elements: !2211)
!2211 = !{!2212, !2216, !2217, !2218, !2219}
!2212 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !2210, file: !45, line: 166, baseType: !2213, size: 96)
!2213 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 96, elements: !2214)
!2214 = !{!2215}
!2215 = !DISubrange(count: 3)
!2216 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !2210, file: !45, line: 167, baseType: !2213, size: 96, offset: 96)
!2217 = !DIDerivedType(tag: DW_TAG_member, name: "unk18", scope: !2210, file: !45, line: 168, baseType: !2213, size: 96, offset: 192)
!2218 = !DIDerivedType(tag: DW_TAG_member, name: "unk24", scope: !2210, file: !45, line: 169, baseType: !2213, size: 96, offset: 288)
!2219 = !DIDerivedType(tag: DW_TAG_member, name: "unk30", scope: !2210, file: !45, line: 170, baseType: !2213, size: 96, offset: 384)
!2220 = !DILocation(line: 0, scope: !2203)
!2221 = !DILocation(line: 1219, column: 20, scope: !2222, atomGroup: 2, atomRank: 1)
!2222 = distinct !DILexicalBlock(scope: !2203, file: !109, line: 1219, column: 9)
!2223 = !DILocation(line: 1217, column: 51, scope: !2203)
!2224 = !DILocation(line: 1217, column: 62, scope: !2203, atomGroup: 1, atomRank: 2)
!2225 = !DILocation(line: 1220, column: 27, scope: !2226, atomGroup: 4, atomRank: 2)
!2226 = distinct !DILexicalBlock(scope: !2222, file: !109, line: 1219, column: 35)
!2227 = !DILocation(line: 1220, column: 25, scope: !2226, atomGroup: 4, atomRank: 1)
!2228 = !DILocation(line: 1221, column: 27, scope: !2226, atomGroup: 5, atomRank: 2)
!2229 = !DILocation(line: 1221, column: 9, scope: !2226)
!2230 = !DILocation(line: 1221, column: 25, scope: !2226, atomGroup: 5, atomRank: 1)
!2231 = !DILocation(line: 1222, column: 27, scope: !2226, atomGroup: 6, atomRank: 2)
!2232 = !DILocation(line: 1222, column: 9, scope: !2226)
!2233 = !DILocation(line: 1222, column: 25, scope: !2226, atomGroup: 6, atomRank: 1)
!2234 = !DILocation(line: 1223, column: 27, scope: !2226, atomGroup: 7, atomRank: 2)
!2235 = !DILocation(line: 1223, column: 17, scope: !2226)
!2236 = !DILocation(line: 1223, column: 25, scope: !2226, atomGroup: 7, atomRank: 1)
!2237 = !DILocation(line: 1224, column: 27, scope: !2226, atomGroup: 8, atomRank: 2)
!2238 = !DILocation(line: 1224, column: 9, scope: !2226)
!2239 = !DILocation(line: 1224, column: 25, scope: !2226, atomGroup: 8, atomRank: 1)
!2240 = !DILocation(line: 1225, column: 27, scope: !2226, atomGroup: 9, atomRank: 2)
!2241 = !DILocation(line: 1225, column: 9, scope: !2226)
!2242 = !DILocation(line: 1225, column: 25, scope: !2226, atomGroup: 9, atomRank: 1)
!2243 = !DILocation(line: 1226, column: 28, scope: !2226, atomGroup: 10, atomRank: 2)
!2244 = !DILocation(line: 1226, column: 17, scope: !2226)
!2245 = !DILocation(line: 1226, column: 26, scope: !2226, atomGroup: 10, atomRank: 1)
!2246 = !DILocation(line: 1227, column: 28, scope: !2226, atomGroup: 11, atomRank: 2)
!2247 = !DILocation(line: 1227, column: 9, scope: !2226)
!2248 = !DILocation(line: 1227, column: 26, scope: !2226, atomGroup: 11, atomRank: 1)
!2249 = !DILocation(line: 1228, column: 28, scope: !2226, atomGroup: 12, atomRank: 2)
!2250 = !DILocation(line: 1228, column: 9, scope: !2226)
!2251 = !DILocation(line: 1228, column: 26, scope: !2226, atomGroup: 12, atomRank: 1)
!2252 = !DILocation(line: 1229, column: 28, scope: !2226, atomGroup: 13, atomRank: 2)
!2253 = !DILocation(line: 1229, column: 17, scope: !2226)
!2254 = !DILocation(line: 1229, column: 26, scope: !2226, atomGroup: 13, atomRank: 1)
!2255 = !DILocation(line: 1230, column: 28, scope: !2226, atomGroup: 14, atomRank: 2)
!2256 = !DILocation(line: 1230, column: 9, scope: !2226)
!2257 = !DILocation(line: 1230, column: 26, scope: !2226, atomGroup: 14, atomRank: 1)
!2258 = !DILocation(line: 1231, column: 28, scope: !2226, atomGroup: 15, atomRank: 2)
!2259 = !DILocation(line: 1231, column: 9, scope: !2226)
!2260 = !DILocation(line: 1231, column: 26, scope: !2226, atomGroup: 15, atomRank: 1)
!2261 = !DILocation(line: 1232, column: 28, scope: !2226, atomGroup: 16, atomRank: 2)
!2262 = !DILocation(line: 1232, column: 17, scope: !2226)
!2263 = !DILocation(line: 1232, column: 26, scope: !2226, atomGroup: 16, atomRank: 1)
!2264 = !DILocation(line: 1233, column: 28, scope: !2226, atomGroup: 17, atomRank: 2)
!2265 = !DILocation(line: 1233, column: 9, scope: !2226)
!2266 = !DILocation(line: 1233, column: 26, scope: !2226, atomGroup: 17, atomRank: 1)
!2267 = !DILocation(line: 1234, column: 28, scope: !2226, atomGroup: 18, atomRank: 2)
!2268 = !DILocation(line: 1234, column: 9, scope: !2226)
!2269 = !DILocation(line: 1234, column: 26, scope: !2226, atomGroup: 18, atomRank: 1)
!2270 = !DILocation(line: 1235, column: 5, scope: !2226)
!2271 = !DILocation(line: 1236, column: 5, scope: !2203, atomGroup: 20, atomRank: 1)

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)
