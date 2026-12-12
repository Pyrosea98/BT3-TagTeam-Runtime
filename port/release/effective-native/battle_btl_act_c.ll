; ModuleID = '/src/src/battle/btl_act_c.c'
source_filename = "/src/src/battle/btl_act_c.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.Vec4 = type { float, float, float, float }

@.str = private unnamed_addr constant [46 x i8] c"big beam input queued actor/tier/frame/action\00", align 1, !dbg !0
@gGsFrame = external local_unnamed_addr global i32, align 4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_DownHandler(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !25 {
    #dbg_value(ptr %0, !107, !DIExpression(), !137)
    #dbg_value(i32 %1, !108, !DIExpression(), !137)
  switch i32 %1, label %93 [
    i32 0, label %3
    i32 1, label %38
    i32 2, label %72
  ], !dbg !138

3:                                                ; preds = %2
    #dbg_value(i32 -1, !111, !DIExpression(), !137)
  %4 = tail call i32 @BtlAct_IsAirMotion(ptr noundef %0, i32 noundef 0) #4, !dbg !140
    #dbg_value(i32 %4, !109, !DIExpression(), !137)
    #dbg_value(i32 0, !110, !DIExpression(), !137)
    #dbg_value(i32 -1, !112, !DIExpression(), !137)
    #dbg_value(i32 -1, !113, !DIExpression(), !137)
    #dbg_value(i32 -1, !114, !DIExpression(), !137)
    #dbg_value(i32 1, !115, !DIExpression(), !137)
  %5 = tail call i32 @BtlAct_GetCurrent(ptr noundef %0) #4, !dbg !142
  switch i32 %5, label %21 [
    i32 218, label %18
    i32 219, label %6
    i32 220, label %9
    i32 221, label %12
    i32 222, label %15
  ], !dbg !143

6:                                                ; preds = %3
  %7 = icmp eq i32 %4, 0, !dbg !144
  %8 = select i1 %7, i32 202, i32 203, !dbg !146
    #dbg_value(i32 %8, !110, !DIExpression(), !137)
    #dbg_value(i32 2, !112, !DIExpression(), !137)
    #dbg_value(i32 52, !114, !DIExpression(), !137)
  br label %21, !dbg !147

9:                                                ; preds = %3
  %10 = icmp eq i32 %4, 0, !dbg !148
  %11 = select i1 %10, i32 204, i32 205, !dbg !149
    #dbg_value(i32 %11, !110, !DIExpression(), !137)
    #dbg_value(i32 3, !112, !DIExpression(), !137)
    #dbg_value(i32 0, !113, !DIExpression(), !137)
    #dbg_value(i32 52, !114, !DIExpression(), !137)
  br label %21, !dbg !150

12:                                               ; preds = %3
  %13 = icmp eq i32 %4, 0, !dbg !151
  %14 = select i1 %13, i32 206, i32 207, !dbg !152
    #dbg_value(i32 %14, !110, !DIExpression(), !137)
    #dbg_value(i32 37, !111, !DIExpression(), !137)
    #dbg_value(i32 1, !113, !DIExpression(), !137)
    #dbg_value(i32 53, !114, !DIExpression(), !137)
  br label %21, !dbg !153

15:                                               ; preds = %3
  %16 = icmp eq i32 %4, 0, !dbg !154
  %17 = select i1 %16, i32 202, i32 203, !dbg !155
    #dbg_value(i32 %17, !110, !DIExpression(), !137)
    #dbg_value(i32 37, !111, !DIExpression(), !137)
    #dbg_value(i32 1, !113, !DIExpression(), !137)
    #dbg_value(i32 53, !114, !DIExpression(), !137)
  br label %21, !dbg !156

18:                                               ; preds = %3
  %19 = icmp eq i32 %4, 0, !dbg !157
  %20 = select i1 %19, i32 185, i32 186, !dbg !158
    #dbg_value(i32 %20, !110, !DIExpression(), !137)
    #dbg_value(i32 -1, !111, !DIExpression(), !137)
    #dbg_value(i32 -1, !112, !DIExpression(), !137)
    #dbg_value(i32 -1, !113, !DIExpression(), !137)
    #dbg_value(i32 poison, !115, !DIExpression(), !137)
    #dbg_value(i32 -1, !114, !DIExpression(), !137)
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef %20, float noundef 0.000000e+00) #4, !dbg !159
  br label %93, !dbg !160

21:                                               ; preds = %15, %12, %9, %6, %3
  %22 = phi i1 [ true, %15 ], [ true, %12 ], [ true, %9 ], [ true, %6 ], [ false, %3 ]
  %23 = phi i32 [ 53, %15 ], [ 53, %12 ], [ 52, %9 ], [ 52, %6 ], [ -1, %3 ]
  %24 = phi i1 [ true, %15 ], [ true, %12 ], [ true, %9 ], [ false, %6 ], [ false, %3 ]
  %25 = phi i32 [ 1, %15 ], [ 1, %12 ], [ 0, %9 ], [ -1, %6 ], [ -1, %3 ]
  %26 = phi i1 [ false, %15 ], [ false, %12 ], [ true, %9 ], [ true, %6 ], [ false, %3 ]
  %27 = phi i32 [ -1, %15 ], [ -1, %12 ], [ 3, %9 ], [ 2, %6 ], [ -1, %3 ]
  %28 = phi i1 [ true, %15 ], [ true, %12 ], [ false, %9 ], [ false, %6 ], [ false, %3 ]
  %29 = phi i32 [ 37, %15 ], [ 37, %12 ], [ -1, %9 ], [ -1, %6 ], [ -1, %3 ]
  %30 = phi i32 [ %17, %15 ], [ %14, %12 ], [ %11, %9 ], [ %8, %6 ], [ 0, %3 ]
    #dbg_value(i32 %30, !110, !DIExpression(), !137)
    #dbg_value(i32 %29, !111, !DIExpression(), !137)
    #dbg_value(i32 %27, !112, !DIExpression(), !137)
    #dbg_value(i32 %25, !113, !DIExpression(), !137)
    #dbg_value(i32 poison, !115, !DIExpression(), !137)
    #dbg_value(i32 %23, !114, !DIExpression(), !137)
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef %30, float noundef 0.000000e+00) #4, !dbg !159
  tail call void @BtlChar_ClearFlag(ptr noundef %0, i32 noundef 14) #4, !dbg !162
  br i1 %24, label %31, label %32, !dbg !165

31:                                               ; preds = %21
  tail call void @BtlChar_PlayVoice(ptr noundef %0, i32 noundef %25) #4, !dbg !167
  br i1 %28, label %33, label %34, !dbg !169

32:                                               ; preds = %21
  br i1 %28, label %33, label %34, !dbg !171

33:                                               ; preds = %31, %32
  tail call void @BtlCharSnd_PlayCommon(ptr noundef %0, i32 noundef %29) #4, !dbg !172
  br i1 %26, label %35, label %36, !dbg !174

34:                                               ; preds = %31, %32
  br i1 %26, label %35, label %36, !dbg !176

35:                                               ; preds = %33, %34
  tail call void @BtlCharSnd_PlayBank8(ptr noundef %0, i32 noundef %27) #4, !dbg !177
  br i1 %22, label %37, label %93, !dbg !179

36:                                               ; preds = %33, %34
  br i1 %22, label %37, label %93, !dbg !160

37:                                               ; preds = %35, %36
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef %23) #4, !dbg !180
  br label %93, !dbg !182

38:                                               ; preds = %2
  %39 = tail call i32 @BtlAnim_Advance(ptr noundef %0, i32 noundef 0) #4, !dbg !183
  %40 = icmp eq i32 %39, 0, !dbg !184
  br i1 %40, label %57, label %41, !dbg !185

41:                                               ; preds = %38
  %42 = tail call i32 @BtlAct_GetCurrent(ptr noundef %0) #4, !dbg !186
  switch i32 %42, label %47 [
    i32 218, label %43
    i32 219, label %43
    i32 222, label %43
    i32 220, label %45
    i32 221, label %45
  ], !dbg !187

43:                                               ; preds = %41, %41, %41
  %44 = tail call i32 @BtlAct_GetDownAction(ptr noundef %0) #4, !dbg !188
    #dbg_value(i32 %44, !116, !DIExpression(), !189)
    #dbg_value(ptr %0, !123, !DIExpression(), !189)
  br label %45, !dbg !190

45:                                               ; preds = %41, %41, %43
  %46 = phi i32 [ %44, %43 ], [ 219, %41 ], [ 219, %41 ]
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %46) #4, !dbg !191
  br label %47, !dbg !192

47:                                               ; preds = %45, %41
  %48 = tail call i32 @BtlChar_IsStage4Or27() #4, !dbg !192
  %49 = icmp eq i32 %48, 0, !dbg !194
  br i1 %49, label %57, label %50, !dbg !195

50:                                               ; preds = %47
  %51 = tail call i32 @BtlChar_IsFree(ptr noundef %0) #4, !dbg !196
  %52 = icmp eq i32 %51, 0, !dbg !197
  br i1 %52, label %57, label %53, !dbg !198

53:                                               ; preds = %50
  %54 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 23) #4, !dbg !199
  %55 = icmp eq i32 %54, 0, !dbg !200
  br i1 %55, label %57, label %56, !dbg !201

56:                                               ; preds = %53
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 230) #4, !dbg !202
  br label %57, !dbg !204

57:                                               ; preds = %47, %50, %53, %56, %38
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef 6, i32 noundef 5, i32 noundef 6, float noundef 0.000000e+00, float noundef 0x3FC3C0CA00000000) #4, !dbg !205
  tail call void @BtlMove_ApplyGravity(ptr noundef %0) #4, !dbg !206
  tail call void @BtlActB_SetReactionFlags(ptr noundef %0) #4, !dbg !207
  %58 = tail call ptr @BtlMember_GetActiveGauge(ptr noundef %0) #4, !dbg !208
  %59 = getelementptr inbounds nuw i8, ptr %58, i64 40, !dbg !210
  %60 = load i32, ptr %59, align 4, !dbg !210
  %61 = icmp eq i32 %60, 0, !dbg !211
  br i1 %61, label %93, label %62, !dbg !212

62:                                               ; preds = %57
  %63 = tail call i32 @BtlChar_IsFree(ptr noundef %0) #4, !dbg !213
  %64 = icmp eq i32 %63, 0, !dbg !214
  br i1 %64, label %93, label %65, !dbg !215

65:                                               ; preds = %62
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 231) #4, !dbg !216
  %66 = tail call i32 @BtlInput_IsPressed(ptr noundef %0, i32 noundef 1048576) #4, !dbg !218
  %67 = icmp eq i32 %66, 0, !dbg !220
  br i1 %67, label %93, label %68, !dbg !221

68:                                               ; preds = %65
  %69 = getelementptr inbounds nuw i8, ptr %0, i64 4096, !dbg !222
  %70 = load i32, ptr %69, align 4, !dbg !224
  %71 = add nsw i32 %70, -1, !dbg !225
  store i32 %71, ptr %69, align 4, !dbg !226
  br label %93, !dbg !227

72:                                               ; preds = %2
  %73 = tail call i32 @BtlChar_IsFree(ptr noundef %0) #4, !dbg !228
  %74 = icmp eq i32 %73, 0, !dbg !229
  br i1 %74, label %93, label %75, !dbg !230

75:                                               ; preds = %72
  %76 = tail call ptr @BtlMember_GetActiveGauge(ptr noundef %0) #4, !dbg !231
  %77 = getelementptr inbounds nuw i8, ptr %76, i64 40, !dbg !232
  %78 = load i32, ptr %77, align 4, !dbg !232
  %79 = icmp eq i32 %78, 0, !dbg !233
  br i1 %79, label %84, label %80, !dbg !234

80:                                               ; preds = %75
  %81 = getelementptr inbounds nuw i8, ptr %0, i64 4096, !dbg !235
  %82 = load i32, ptr %81, align 4, !dbg !235
  %83 = icmp slt i32 %82, 1, !dbg !236
  br i1 %83, label %84, label %93, !dbg !237

84:                                               ; preds = %80, %75
  %85 = getelementptr inbounds nuw i8, ptr %0, i64 3396, !dbg !238
  %86 = load i32, ptr %85, align 4, !dbg !238
  %87 = icmp sgt i32 %86, 9, !dbg !239
  br i1 %87, label %88, label %93, !dbg !240

88:                                               ; preds = %84
  %89 = tail call i32 @BtlAct_CheckRecoveryInput(ptr noundef nonnull %0, i32 noundef 0) #4, !dbg !241
  %90 = icmp eq i32 %89, 0, !dbg !242
  br i1 %90, label %93, label %91, !dbg !243

91:                                               ; preds = %88
  %92 = tail call i32 @BtlAct_GetQueued(ptr noundef nonnull %0) #4, !dbg !244
    #dbg_value(i32 %92, !124, !DIExpression(), !245)
    #dbg_value(ptr %0, !136, !DIExpression(), !245)
  tail call void @BtlAct_Request(ptr noundef nonnull %0, i32 noundef %92) #4, !dbg !246
  br label %93, !dbg !247

93:                                               ; preds = %65, %68, %62, %57, %37, %36, %18, %35, %2, %72, %84, %91, %88, %80
  ret i32 undef, !dbg !248
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !249 dso_local i32 @BtlAct_IsAirMotion(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !250 dso_local i32 @BtlAct_GetCurrent(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !253 dso_local void @BtlAnim_Play(ptr noundef, i32 noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !256 dso_local void @BtlChar_ClearFlag(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !259 dso_local void @BtlChar_PlayVoice(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !260 dso_local void @BtlCharSnd_PlayCommon(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !261 dso_local void @BtlCharSnd_PlayBank8(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !262 dso_local void @BtlChar_SetFxBit(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !263 dso_local i32 @BtlAnim_Advance(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !264 dso_local i32 @BtlAct_GetDownAction(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !265 dso_local void @BtlAct_Request(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !266 dso_local i32 @BtlChar_IsStage4Or27() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !269 dso_local i32 @BtlChar_IsFree(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !270 dso_local i32 @BtlChar_TestFlag(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !271 dso_local void @BtlMove_Step(ptr noundef, i32 noundef, i32 noundef, i32 noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !274 dso_local void @BtlMove_ApplyGravity(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !277 dso_local void @BtlActB_SetReactionFlags(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !278 dso_local ptr @BtlMember_GetActiveGauge(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !298 dso_local void @BtlChar_SetFlag(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !299 dso_local i32 @BtlInput_IsPressed(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !304 dso_local i32 @BtlAct_CheckRecoveryInput(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !305 dso_local i32 @BtlAct_GetQueued(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_GetUpHandler(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !306 {
    #dbg_value(ptr %0, !308, !DIExpression(), !353)
    #dbg_value(i32 %1, !309, !DIExpression(), !353)
  switch i32 %1, label %58 [
    i32 0, label %3
    i32 1, label %49
  ], !dbg !354

3:                                                ; preds = %2
    #dbg_value(i32 0, !310, !DIExpression(), !353)
  %4 = tail call i32 @BtlAct_IsAirMotion(ptr noundef %0, i32 noundef 1) #4, !dbg !355
    #dbg_value(i32 %4, !311, !DIExpression(), !353)
  %5 = tail call i32 @BtlAct_GetCurrent(ptr noundef %0) #4, !dbg !356
  switch i32 %5, label %25 [
    i32 225, label %6
    i32 226, label %9
    i32 227, label %12
    i32 228, label %15
    i32 229, label %16
  ], !dbg !357

6:                                                ; preds = %3
  %7 = icmp eq i32 %4, 0, !dbg !358
  %8 = select i1 %7, i32 226, i32 227, !dbg !360
    #dbg_value(i32 %8, !310, !DIExpression(), !353)
  br label %25, !dbg !361

9:                                                ; preds = %3
  %10 = icmp eq i32 %4, 0, !dbg !362
  %11 = select i1 %10, i32 228, i32 229, !dbg !363
    #dbg_value(i32 %11, !310, !DIExpression(), !353)
  br label %25, !dbg !364

12:                                               ; preds = %3
  %13 = icmp eq i32 %4, 0, !dbg !365
  %14 = select i1 %13, i32 230, i32 231, !dbg !366
    #dbg_value(i32 %14, !310, !DIExpression(), !353)
  br label %25, !dbg !367

15:                                               ; preds = %3
    #dbg_value(i32 254, !310, !DIExpression(), !353)
  br label %25, !dbg !368

16:                                               ; preds = %3
    #dbg_value(i32 254, !310, !DIExpression(), !353)
  %17 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #4, !dbg !369
  %18 = addrspacecast ptr %17 to ptr addrspace(271), !dbg !370
    #dbg_value(ptr addrspace(271) %18, !312, !DIExpression(), !353)
  %19 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #4, !dbg !371
  %20 = getelementptr inbounds nuw i8, ptr %19, i64 148, !dbg !372
  %21 = load float, ptr %20, align 4, !dbg !372
  %22 = fadd float %21, 0x400921FB40000000, !dbg !373
  %23 = tail call float @BtlUtil_WrapAngle(float noundef %22) #4, !dbg !374
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 148, !dbg !375
  store float %23, ptr addrspace(271) %24, align 4, !dbg !376
  br label %25, !dbg !377

25:                                               ; preds = %3, %16, %15, %12, %9, %6
  %26 = phi i32 [ 0, %3 ], [ %8, %6 ], [ %11, %9 ], [ %14, %12 ], [ 254, %15 ], [ 254, %16 ], !dbg !378
    #dbg_value(i32 %26, !310, !DIExpression(), !353)
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef %26, float noundef 0x3FC3333320000000) #4, !dbg !379
  %27 = tail call i32 @BtlAct_GetCurrent(ptr noundef %0) #4, !dbg !380
  %28 = icmp eq i32 %27, 225, !dbg !382
  br i1 %28, label %30, label %29, !dbg !383

29:                                               ; preds = %25
  tail call void @BtlCharSnd_PlayCommon(ptr noundef %0, i32 noundef 31) #4, !dbg !384
  br label %30, !dbg !386

30:                                               ; preds = %29, %25
  %31 = tail call i32 @BtlAct_GetCurrent(ptr noundef %0) #4, !dbg !387
  %32 = icmp eq i32 %31, 225, !dbg !388
  br i1 %32, label %33, label %58, !dbg !389

33:                                               ; preds = %30
  %34 = tail call ptr @BtlMember_GetActiveGauge(ptr noundef %0) #4, !dbg !390
  %35 = getelementptr inbounds nuw i8, ptr %34, i64 32, !dbg !391
  %36 = load i32, ptr %35, align 4, !dbg !391
  %37 = icmp eq i32 %36, 0, !dbg !392
  br i1 %37, label %58, label %38, !dbg !393

38:                                               ; preds = %33
  %39 = tail call ptr @BtlMember_GetActiveGauge(ptr noundef %0) #4, !dbg !394
  %40 = getelementptr inbounds nuw i8, ptr %39, i64 44, !dbg !395
  %41 = load i32, ptr %40, align 4, !dbg !395
  %42 = icmp eq i32 %41, 0, !dbg !396
  br i1 %42, label %43, label %58, !dbg !397

43:                                               ; preds = %38
  %44 = tail call i32 @BtlChar_FrameMod(i32 noundef 2) #4, !dbg !398
  %45 = icmp eq i32 %44, 0, !dbg !398
  %46 = select i1 %45, i32 33, i32 32, !dbg !399
    #dbg_value(i32 %46, !337, !DIExpression(), !400)
    #dbg_value(ptr %0, !345, !DIExpression(), !400)
  tail call void @BtlChar_PlayVoice(ptr noundef %0, i32 noundef %46) #4, !dbg !401
  %47 = tail call ptr @BtlMember_GetActiveGauge(ptr noundef %0) #4, !dbg !402
  %48 = getelementptr inbounds nuw i8, ptr %47, i64 44, !dbg !403
  store i32 1, ptr %48, align 4, !dbg !404
  br label %58, !dbg !405

49:                                               ; preds = %2
  %50 = tail call i32 @BtlAnim_Advance(ptr noundef %0, i32 noundef 0) #4, !dbg !406
  %51 = icmp eq i32 %50, 0, !dbg !407
  br i1 %51, label %54, label %52, !dbg !408

52:                                               ; preds = %49
  %53 = tail call i32 @BtlAct_GetIdleFollowUp(ptr noundef %0) #4, !dbg !409
    #dbg_value(i32 %53, !346, !DIExpression(), !410)
    #dbg_value(ptr %0, !352, !DIExpression(), !410)
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %53) #4, !dbg !411
  br label %54, !dbg !412

54:                                               ; preds = %52, %49
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef 6, i32 noundef 5, i32 noundef 6, float noundef 0.000000e+00, float noundef 0x3FDDA12F20000000) #4, !dbg !413
  tail call void @BtlMove_ApplyGravity(ptr noundef %0) #4, !dbg !414
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 65) #4, !dbg !415
  tail call void @BtlMove_RequestOrbit(ptr noundef %0, float noundef 2.000000e+01, float noundef 5.000000e+01) #4, !dbg !416
  %55 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 17) #4, !dbg !417
  %56 = icmp eq i32 %55, 0, !dbg !419
  br i1 %56, label %58, label %57, !dbg !420

57:                                               ; preds = %54
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 14) #4, !dbg !421
  br label %58, !dbg !423

58:                                               ; preds = %33, %38, %43, %30, %2, %54, %57
  ret i32 undef, !dbg !424
}

; Function Attrs: noimplicitfloat
declare !dbg !425 dso_local ptr @BtlChar_GetPos(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !429 dso_local float @BtlUtil_WrapAngle(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !432 dso_local i32 @BtlChar_FrameMod(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !435 dso_local i32 @BtlAct_GetIdleFollowUp(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !436 dso_local void @BtlMove_RequestOrbit(ptr noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !439 dso_local void @BtlChar_SetHeldFlag(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_ActionE6(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !440 {
    #dbg_value(ptr %0, !442, !DIExpression(), !461)
    #dbg_value(i32 %1, !443, !DIExpression(), !461)
  switch i32 %1, label %37 [
    i32 0, label %3
    i32 1, label %18
    i32 2, label %24
    i32 3, label %35
  ], !dbg !462

3:                                                ; preds = %2
    #dbg_value(float 0x3FC3333320000000, !444, !DIExpression(), !461)
  %4 = tail call i32 @BtlAct_IsAirMotion(ptr noundef %0, i32 noundef 1) #4, !dbg !464
    #dbg_value(i32 %4, !445, !DIExpression(), !461)
  %5 = tail call i32 @BtlAct_GetPrev(ptr noundef %0) #4, !dbg !466
  %6 = icmp eq i32 %5, 212, !dbg !468
  %7 = select i1 %6, float 0.000000e+00, float 0x3FC3333320000000, !dbg !469
    #dbg_value(float %7, !444, !DIExpression(), !461)
  %8 = icmp eq i32 %4, 0, !dbg !470
  %9 = select i1 %8, i32 234, i32 235, !dbg !471
    #dbg_value(i32 %9, !446, !DIExpression(), !461)
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef %9, float noundef %7) #4, !dbg !472
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 14) #4, !dbg !473
  tail call void @BtlCharSnd_PlayCommon(ptr noundef %0, i32 noundef 33) #4, !dbg !474
  %10 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 5) #4, !dbg !475
  %11 = icmp eq i32 %10, 0, !dbg !477
  br i1 %11, label %37, label %12, !dbg !478

12:                                               ; preds = %3
  %13 = tail call i32 @BtlAnim_GetFlags(i32 noundef %9) #4, !dbg !479
  %14 = and i32 %13, 32768, !dbg !482
  %15 = icmp eq i32 %14, 0, !dbg !483
  br i1 %15, label %17, label %16, !dbg !484

16:                                               ; preds = %12
  tail call void @BtlMove_TurnYaw(ptr noundef %0, i32 noundef 3, float noundef 0x401921FB40000000) #4, !dbg !485
  br label %37, !dbg !487

17:                                               ; preds = %12
  tail call void @BtlMove_TurnYaw(ptr noundef %0, i32 noundef 2, float noundef 0x401921FB40000000) #4, !dbg !488
  br label %37

18:                                               ; preds = %2
  %19 = tail call i32 @BtlAnim_Advance(ptr noundef %0, i32 noundef 0) #4, !dbg !490
  %20 = icmp eq i32 %19, 0, !dbg !491
  br i1 %20, label %23, label %21, !dbg !492

21:                                               ; preds = %18
  %22 = tail call i32 @BtlAct_GetIdleFollowUp(ptr noundef %0) #4, !dbg !493
    #dbg_value(i32 %22, !447, !DIExpression(), !494)
    #dbg_value(ptr %0, !453, !DIExpression(), !494)
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %22) #4, !dbg !495
  br label %23, !dbg !496

23:                                               ; preds = %21, %18
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef 6, i32 noundef 5, i32 noundef 7, float noundef 0.000000e+00, float noundef 0x3FDDA12F20000000) #4, !dbg !497
  tail call void @BtlMove_ApplyGravity(ptr noundef %0) #4, !dbg !498
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 65) #4, !dbg !499
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 149) #4, !dbg !500
  br label %37, !dbg !501

24:                                               ; preds = %2
  %25 = tail call float @BtlAnim_GetProgress(ptr noundef %0) #4, !dbg !502
  %26 = fcmp ogt float %25, 0x3FD9999980000000, !dbg !503
  br i1 %26, label %27, label %37, !dbg !504

27:                                               ; preds = %24
  %28 = tail call i32 @BtlAct_HasQueued(ptr noundef %0) #4, !dbg !505
  %29 = icmp eq i32 %28, 0, !dbg !507
  br i1 %29, label %30, label %33, !dbg !508

30:                                               ; preds = %27
  tail call void @BtlDecide_Main(ptr noundef %0, i32 noundef 531560) #4, !dbg !509
  %31 = tail call i32 @BtlDecide_Attack(ptr noundef %0, i32 noundef 15) #4, !dbg !511
  %32 = tail call i32 @BtlDecide_Common(ptr noundef %0, i32 noundef 6) #4, !dbg !512
  br label %33, !dbg !513

33:                                               ; preds = %30, %27
  %34 = tail call i32 @BtlAct_GetQueued(ptr noundef %0) #4, !dbg !514
    #dbg_value(i32 %34, !454, !DIExpression(), !515)
    #dbg_value(ptr %0, !460, !DIExpression(), !515)
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %34) #4, !dbg !516
  br label %37, !dbg !517

35:                                               ; preds = %2
  %36 = tail call i32 @BtlChar_SetFlag(ptr noundef %0, i32 noundef 51) #4, !dbg !518
  br label %37, !dbg !521

37:                                               ; preds = %33, %24, %23, %16, %17, %3, %2, %35
  %38 = phi i32 [ %36, %35 ], [ undef, %2 ], [ undef, %16 ], [ undef, %23 ], [ undef, %3 ], [ undef, %17 ], [ undef, %24 ], [ undef, %33 ]
  ret i32 %38, !dbg !522
}

; Function Attrs: noimplicitfloat
declare !dbg !523 dso_local i32 @BtlAct_GetPrev(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !524 dso_local i32 @BtlAnim_GetFlags(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !527 dso_local void @BtlMove_TurnYaw(ptr noundef, i32 noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !528 dso_local float @BtlAnim_GetProgress(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !531 dso_local i32 @BtlAct_HasQueued(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !532 dso_local void @BtlDecide_Main(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !533 dso_local i32 @BtlDecide_Attack(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !534 dso_local i32 @BtlDecide_Common(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_ActionE7(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !535 {
    #dbg_value(ptr %0, !537, !DIExpression(), !556)
    #dbg_value(i32 %1, !538, !DIExpression(), !556)
  switch i32 %1, label %23 [
    i32 0, label %3
    i32 1, label %9
  ], !dbg !557

3:                                                ; preds = %2
    #dbg_value(float 0.000000e+00, !539, !DIExpression(), !556)
    #dbg_value(float 0.000000e+00, !540, !DIExpression(), !558)
  %4 = tail call i32 @BtlAct_IsAirMotion(ptr noundef %0, i32 noundef 0) #4, !dbg !559
  %5 = icmp eq i32 %4, 0, !dbg !559
  %6 = select i1 %5, i32 200, i32 201, !dbg !560
    #dbg_value(i32 %6, !544, !DIExpression(), !558)
    #dbg_value(ptr %0, !545, !DIExpression(), !558)
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef %6, float noundef 0.000000e+00) #4, !dbg !561
  tail call void @BtlChar_ClearFlag(ptr noundef %0, i32 noundef 14) #4, !dbg !562
  %7 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #4, !dbg !563
  %8 = getelementptr inbounds nuw i8, ptr %7, i64 152, !dbg !564
  store float 0.000000e+00, ptr %8, align 4, !dbg !565
  tail call void @BtlChar_PlayVoice(ptr noundef %0, i32 noundef 0) #4, !dbg !566
  tail call void @BtlCharSnd_PlayCommon(ptr noundef %0, i32 noundef 50) #4, !dbg !567
  br label %23, !dbg !568

9:                                                ; preds = %2
  %10 = tail call i32 @BtlAnim_Advance(ptr noundef %0, i32 noundef 0) #4, !dbg !569
  %11 = icmp eq i32 %10, 0, !dbg !570
  br i1 %11, label %22, label %12, !dbg !571

12:                                               ; preds = %9
  %13 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 15) #4, !dbg !572
  %14 = icmp eq i32 %13, 0, !dbg !573
  br i1 %14, label %15, label %20, !dbg !574

15:                                               ; preds = %12
  %16 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 17) #4, !dbg !575
  %17 = icmp eq i32 %16, 0, !dbg !576
  br i1 %17, label %20, label %18, !dbg !577

18:                                               ; preds = %15
  %19 = tail call i32 @BtlAct_GetDownAction(ptr noundef %0) #4, !dbg !578
    #dbg_value(i32 %19, !546, !DIExpression(), !579)
    #dbg_value(ptr %0, !555, !DIExpression(), !579)
  br label %20, !dbg !580

20:                                               ; preds = %15, %12, %18
  %21 = phi i32 [ %19, %18 ], [ 219, %12 ], [ 217, %15 ]
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %21) #4, !dbg !581
  br label %22, !dbg !582

22:                                               ; preds = %20, %9
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef 6, i32 noundef 5, i32 noundef 6, float noundef 0.000000e+00, float noundef 0x3FEDA12F20000000) #4, !dbg !582
  tail call void @BtlMove_ApplyGravity(ptr noundef %0) #4, !dbg !583
  tail call void @BtlActB_SetReactionFlags(ptr noundef %0) #4, !dbg !584
  br label %23, !dbg !585

23:                                               ; preds = %3, %2, %22
  ret i32 undef, !dbg !586
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_ActionE8E9(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !587 {
    #dbg_value(ptr %0, !589, !DIExpression(), !593)
    #dbg_value(i32 %1, !590, !DIExpression(), !593)
  switch i32 %1, label %20 [
    i32 0, label %3
    i32 1, label %15
  ], !dbg !594

3:                                                ; preds = %2
  %4 = tail call i32 @BtlAct_IsAirMotion(ptr noundef %0, i32 noundef 0) #4, !dbg !596
    #dbg_value(i32 %4, !591, !DIExpression(), !593)
    #dbg_value(float 0.000000e+00, !592, !DIExpression(), !593)
  %5 = icmp eq i32 %4, 0, !dbg !598
  %6 = select i1 %5, i32 208, i32 209, !dbg !598
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef %6, float noundef 0.000000e+00) #4, !dbg !599
  %7 = tail call i32 @BtlAct_GetCurrent(ptr noundef %0) #4, !dbg !600
  switch i32 %7, label %14 [
    i32 232, label %8
    i32 233, label %10
  ], !dbg !601

8:                                                ; preds = %3
  %9 = select i1 %5, i32 7, i32 8, !dbg !602
  tail call void @BtlMove_TurnYaw(ptr noundef %0, i32 noundef %9, float noundef 0x400921FB40000000) #4, !dbg !604
  tail call void @BtlMove_SetDirection(ptr noundef %0, i32 noundef 2) #4, !dbg !605
  br label %10, !dbg !606

10:                                               ; preds = %3, %8
  %11 = phi float [ 0x4019ED0940000000, %8 ], [ 0.000000e+00, %3 ]
  %12 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #4, !dbg !607
  %13 = getelementptr inbounds nuw i8, ptr %12, i64 152, !dbg !607
  store float %11, ptr %13, align 4, !dbg !607
  br label %14, !dbg !608

14:                                               ; preds = %10, %3
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 14) #4, !dbg !608
  tail call void @BtlChar_PlayVoice(ptr noundef %0, i32 noundef 0) #4, !dbg !609
  tail call void @BtlCharSnd_PlayBank8(ptr noundef %0, i32 noundef 9) #4, !dbg !610
  br label %20, !dbg !611

15:                                               ; preds = %2
  %16 = tail call i32 @BtlAnim_Advance(ptr noundef %0, i32 noundef 0) #4, !dbg !613
  %17 = icmp eq i32 %16, 0, !dbg !616
  br i1 %17, label %19, label %18, !dbg !617

18:                                               ; preds = %15
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 11) #4, !dbg !618
  br label %19, !dbg !620

19:                                               ; preds = %18, %15
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef 6, i32 noundef 5, i32 noundef 2, float noundef 0.000000e+00, float noundef 0x3FEDA12F20000000) #4, !dbg !621
  tail call void @BtlMove_ApplyGravity(ptr noundef %0) #4, !dbg !622
  tail call void @BtlActB_SetReactionFlags(ptr noundef %0) #4, !dbg !623
  br label %20, !dbg !624

20:                                               ; preds = %14, %2, %19
  ret i32 undef, !dbg !625
}

; Function Attrs: noimplicitfloat
declare !dbg !626 dso_local void @BtlMove_SetDirection(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef i32 @BtlAct_ActionEA(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !627 {
  %3 = alloca i32, align 4, !DIAssignID !631
    #dbg_assign(i1 poison, !632, !DIExpression(), !631, ptr %3, !DIExpression(), !646)
  %4 = alloca i32, align 4, !DIAssignID !653
    #dbg_assign(i1 poison, !640, !DIExpression(), !653, ptr %4, !DIExpression(), !646)
  %5 = alloca i32, align 4, !DIAssignID !654
    #dbg_assign(i1 poison, !641, !DIExpression(), !654, ptr %5, !DIExpression(), !646)
  %6 = alloca i32, align 4, !DIAssignID !655
    #dbg_value(ptr %0, !629, !DIExpression(), !656)
    #dbg_value(i32 %1, !630, !DIExpression(), !656)
  switch i32 %1, label %42 [
    i32 0, label %7
    i32 1, label %8
    i32 2, label %9
  ], !dbg !657

7:                                                ; preds = %2
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef 212, float noundef 0x3FC3333320000000) #4, !dbg !659
  br label %42, !dbg !661

8:                                                ; preds = %2
  tail call void @BtlAnim_AdvanceLoop(ptr noundef %0, i32 noundef 0) #4, !dbg !663
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef 6, i32 noundef 6, i32 noundef 7, float noundef 0.000000e+00, float noundef 0x3FEDA12F20000000) #4, !dbg !665
  tail call void @BtlMove_ApplyGravity(ptr noundef %0) #4, !dbg !666
  tail call void @BtlActB_SetReactionFlags(ptr noundef %0) #4, !dbg !667
  br label %42, !dbg !668

9:                                                ; preds = %2
  %10 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 190) #4, !dbg !669
  %11 = icmp eq i32 %10, 0, !dbg !670
  br i1 %11, label %12, label %42, !dbg !671

12:                                               ; preds = %9
    #dbg_assign(i1 poison, !642, !DIExpression(), !655, ptr %6, !DIExpression(), !646)
    #dbg_value(ptr %0, !637, !DIExpression(), !646)
  %13 = tail call i32 @BtlParam_GetSlotId(ptr noundef %0, i32 noundef 3) #4, !dbg !672
    #dbg_value(i32 %13, !638, !DIExpression(), !646)
  %14 = tail call ptr @BtlMember_GetActive(ptr noundef %0) #4, !dbg !673
  %15 = addrspacecast ptr %14 to ptr addrspace(271), !dbg !674
  %16 = load i32, ptr addrspace(271) %15, align 4, !dbg !675
    #dbg_value(i32 %16, !639, !DIExpression(), !646)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #5, !dbg !676
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #5, !dbg !676
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #5, !dbg !676
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #5, !dbg !676
  %17 = icmp slt i32 %13, 0, !dbg !677
  %18 = icmp eq i32 %13, 255
  %19 = or i1 %17, %18, !dbg !679
  br i1 %19, label %41, label %20, !dbg !679

20:                                               ; preds = %12
  %21 = call i32 @Port_CpuFormTier(i32 noundef %16, ptr noundef nonnull %3, ptr noundef nonnull %4) #4, !dbg !680
  %22 = call i32 @Port_CpuFormTier(i32 noundef %13, ptr noundef nonnull %5, ptr noundef nonnull %6) #4, !dbg !681
  %23 = load i32, ptr %3, align 4, !dbg !682
  %24 = icmp eq i32 %23, 0, !dbg !684
  br i1 %24, label %41, label %25, !dbg !685

25:                                               ; preds = %20
  %26 = load i32, ptr %5, align 4, !dbg !686
  %27 = icmp eq i32 %26, %23, !dbg !687
  %28 = load i32, ptr %4, align 4
  %29 = icmp sgt i32 %28, -1
  %30 = select i1 %27, i1 %29, i1 false
  %31 = load i32, ptr %6, align 4
  %32 = icmp sgt i32 %31, -1
  %33 = select i1 %30, i1 %32, i1 false, !dbg !688
  %34 = icmp slt i32 %31, %28
  %35 = select i1 %33, i1 %34, i1 false, !dbg !688
  br i1 %35, label %36, label %41, !dbg !688

36:                                               ; preds = %25
  %37 = call i32 @BtlAct_QueueTransform(ptr noundef %0, i32 noundef 3) #4, !dbg !689
  %38 = icmp eq i32 %37, 0, !dbg !691
  br i1 %38, label %41, label %39, !dbg !692

39:                                               ; preds = %36
  %40 = call i32 @BtlAct_GetQueued(ptr noundef %0) #4, !dbg !693
    #dbg_value(i32 %40, !643, !DIExpression(), !694)
    #dbg_value(ptr %0, !645, !DIExpression(), !694)
  call void @BtlAct_Request(ptr noundef %0, i32 noundef %40) #4, !dbg !695
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #5, !dbg !696
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #5, !dbg !696
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #5, !dbg !696
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #5, !dbg !696
  br label %42, !dbg !697

41:                                               ; preds = %20, %12, %25, %36
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #5, !dbg !696
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #5, !dbg !696
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #5, !dbg !696
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #5, !dbg !696
  call void @BtlAct_Request(ptr noundef %0, i32 noundef 11) #4, !dbg !698
  br label %42, !dbg !699

42:                                               ; preds = %39, %8, %7, %2, %9, %41
  ret i32 0, !dbg !700
}

; Function Attrs: noimplicitfloat
declare !dbg !701 dso_local void @BtlAnim_AdvanceLoop(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_ActionEB(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !702 {
    #dbg_value(ptr %0, !704, !DIExpression(), !707)
    #dbg_value(i32 %1, !705, !DIExpression(), !707)
    #dbg_value(ptr addrspace(271) poison, !706, !DIExpression(), !707)
  switch i32 %1, label %9 [
    i32 0, label %3
    i32 1, label %4
  ], !dbg !708

3:                                                ; preds = %2
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef 0, float noundef 0.000000e+00) #4, !dbg !710
  br label %9, !dbg !712

4:                                                ; preds = %2
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 984, !dbg !714
  tail call void @BtlAnim_AdvanceLoop(ptr noundef %0, i32 noundef 0) #4, !dbg !715
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef 6, i32 noundef 6, i32 noundef 7, float noundef 0.000000e+00, float noundef 0x3FEDA12F20000000) #4, !dbg !717
  tail call void @BtlMove_BrakeVertical(ptr noundef %0) #4, !dbg !718
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 11) #4, !dbg !719
  %6 = tail call i32 @BtlActB_TickMemberChange(ptr noundef %0, ptr noundef nonnull %5) #4, !dbg !720
  %7 = icmp eq i32 %6, 0, !dbg !722
  br i1 %7, label %9, label %8, !dbg !723

8:                                                ; preds = %4
  tail call void @BtlAct_Request(ptr noundef nonnull %0, i32 noundef 246) #4, !dbg !724
  br label %9, !dbg !726

9:                                                ; preds = %3, %2, %4, %8
  ret i32 undef, !dbg !727
}

; Function Attrs: noimplicitfloat
declare !dbg !728 dso_local void @BtlMove_BrakeVertical(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !729 dso_local i32 @BtlActB_TickMemberChange(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_StunHandler(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !733 {
    #dbg_value(ptr %0, !735, !DIExpression(), !744)
    #dbg_value(i32 %1, !736, !DIExpression(), !744)
  switch i32 %1, label %11 [
    i32 0, label %3
    i32 1, label %4
    i32 2, label %5
  ], !dbg !745

3:                                                ; preds = %2
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef 183, float noundef 0.000000e+00) #4, !dbg !747
  br label %11, !dbg !749

4:                                                ; preds = %2
  tail call void @BtlAnim_AdvanceLoop(ptr noundef %0, i32 noundef 0) #4, !dbg !751
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef 6, i32 noundef 6, i32 noundef 7, float noundef 0.000000e+00, float noundef 0x3FEDA12F20000000) #4, !dbg !753
  tail call void @BtlMove_ApplyGravity(ptr noundef %0) #4, !dbg !754
  tail call void @BtlActB_SetReactionFlags(ptr noundef %0) #4, !dbg !755
  br label %11, !dbg !756

5:                                                ; preds = %2
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 4064, !dbg !757
  %7 = load i32, ptr %6, align 4, !dbg !757
  %8 = icmp slt i32 %7, 1, !dbg !758
  br i1 %8, label %9, label %11, !dbg !759

9:                                                ; preds = %5
  %10 = tail call i32 @BtlAct_GetIdleFollowUp(ptr noundef nonnull %0) #4, !dbg !760
    #dbg_value(i32 %10, !737, !DIExpression(), !761)
    #dbg_value(ptr %0, !743, !DIExpression(), !761)
  tail call void @BtlAct_Request(ptr noundef nonnull %0, i32 noundef %10) #4, !dbg !762
  br label %11, !dbg !763

11:                                               ; preds = %4, %3, %2, %5, %9
  ret i32 undef, !dbg !764
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_AirStunHandler(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !765 {
    #dbg_value(ptr %0, !767, !DIExpression(), !785)
    #dbg_value(i32 %1, !768, !DIExpression(), !785)
  switch i32 %1, label %19 [
    i32 0, label %3
    i32 1, label %7
    i32 2, label %13
  ], !dbg !786

3:                                                ; preds = %2
    #dbg_value(float 0.000000e+00, !769, !DIExpression(), !787)
  %4 = tail call i32 @BtlAct_IsAirMotion(ptr noundef %0, i32 noundef 0) #4, !dbg !788
  %5 = icmp eq i32 %4, 0, !dbg !788
  %6 = select i1 %5, i32 210, i32 211, !dbg !789
    #dbg_value(i32 %6, !773, !DIExpression(), !787)
    #dbg_value(ptr %0, !774, !DIExpression(), !787)
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef %6, float noundef 0.000000e+00) #4, !dbg !790
  br label %19, !dbg !791

7:                                                ; preds = %2
  tail call void @BtlAnim_AdvanceLoop(ptr noundef %0, i32 noundef 0) #4, !dbg !792
    #dbg_value(float 0x3FEDA12F20000000, !775, !DIExpression(), !793)
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef 6, i32 noundef 6, i32 noundef 7, float noundef 0.000000e+00, float noundef 0x3FEDA12F20000000) #4, !dbg !794
  %8 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 17) #4, !dbg !795
  %9 = icmp eq i32 %8, 0, !dbg !797
  br i1 %9, label %11, label %10, !dbg !798

10:                                               ; preds = %7
  tail call void @BtlMove_MoveVertical(ptr noundef %0, float noundef 0x3FD1C71C40000000, float noundef 0x3FEDA12F20000000) #4, !dbg !799
  br label %12, !dbg !801

11:                                               ; preds = %7
  tail call void @BtlMove_Fall(ptr noundef %0) #4, !dbg !802
  br label %12

12:                                               ; preds = %11, %10
  tail call void @BtlActB_SetReactionFlags(ptr noundef %0) #4, !dbg !804
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 42) #4, !dbg !805
  br label %19, !dbg !806

13:                                               ; preds = %2
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 4064, !dbg !807
  %15 = load i32, ptr %14, align 4, !dbg !807
  %16 = icmp slt i32 %15, 1, !dbg !808
  br i1 %16, label %17, label %19, !dbg !809

17:                                               ; preds = %13
  %18 = tail call i32 @BtlAct_GetDownAction(ptr noundef nonnull %0) #4, !dbg !810
    #dbg_value(i32 %18, !778, !DIExpression(), !811)
    #dbg_value(ptr %0, !784, !DIExpression(), !811)
  tail call void @BtlAct_Request(ptr noundef nonnull %0, i32 noundef %18) #4, !dbg !812
  br label %19, !dbg !813

19:                                               ; preds = %12, %3, %2, %13, %17
  ret i32 undef, !dbg !814
}

; Function Attrs: noimplicitfloat
declare !dbg !815 dso_local void @BtlMove_MoveVertical(ptr noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !816 dso_local void @BtlMove_Fall(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlAct_GrowSearchWindow(ptr noundef %0, float noundef %1) local_unnamed_addr #0 !dbg !817 {
    #dbg_value(ptr %0, !821, !DIExpression(), !827)
    #dbg_value(float %1, !822, !DIExpression(), !827)
  %3 = tail call i32 @BtlOpp_GetParamWord0(ptr noundef %0) #4, !dbg !828
    #dbg_value(i32 %3, !823, !DIExpression(DW_OP_constu, 7, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !827)
  %4 = tail call float @BtlParam_GetTypeValueA(ptr noundef %0) #4, !dbg !829
    #dbg_value(float %4, !824, !DIExpression(), !827)
  %5 = tail call float @BtlParam_GetTypeValueB(ptr noundef %0) #4, !dbg !830
    #dbg_value(float %5, !825, !DIExpression(), !827)
  %6 = and i32 %3, 128, !dbg !831
  %7 = icmp eq i32 %6, 0, !dbg !831
  %8 = fmul float %4, 0x3FE3333320000000, !dbg !833
  %9 = fmul float %5, 0x3FE3333320000000, !dbg !833
  %10 = select i1 %7, float %4, float %8, !dbg !833
  %11 = select i1 %7, float %5, float %9, !dbg !833
    #dbg_value(float %11, !825, !DIExpression(), !827)
    #dbg_value(float %10, !824, !DIExpression(), !827)
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 3416, !dbg !834
  %13 = load float, ptr %12, align 4, !dbg !835
    #dbg_value(float %13, !826, !DIExpression(), !827)
  %14 = fadd float %13, %10, !dbg !836
  %15 = fcmp ogt float %14, 0x400921FB40000000, !dbg !837
  %16 = select i1 %15, float 0x400921FB40000000, float %14, !dbg !839
  store float %16, ptr %12, align 4, !dbg !827
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 3420, !dbg !840
  %18 = load float, ptr %17, align 4, !dbg !841
  %19 = fadd float %11, %18, !dbg !842
  %20 = fcmp ogt float %19, 1.000000e+06, !dbg !843
  %21 = select i1 %20, float 1.000000e+06, float %19, !dbg !845
  store float %21, ptr %17, align 4, !dbg !827
  %22 = fcmp olt float %13, %1, !dbg !846
  %23 = fcmp ole float %1, %16
  %24 = select i1 %22, i1 %23, i1 false, !dbg !848
  %25 = zext i1 %24 to i32, !dbg !848
  ret i32 %25, !dbg !849
}

; Function Attrs: noimplicitfloat
declare !dbg !850 dso_local i32 @BtlOpp_GetParamWord0(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !851 dso_local float @BtlParam_GetTypeValueA(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !852 dso_local float @BtlParam_GetTypeValueB(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlAct_IsOppInSearchWindow(ptr noundef %0) local_unnamed_addr #0 !dbg !853 {
    #dbg_value(ptr %0, !855, !DIExpression(), !860)
    #dbg_value(i32 0, !856, !DIExpression(), !860)
  %2 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 178) #4, !dbg !861
  %3 = icmp eq i32 %2, 0, !dbg !863
  br i1 %3, label %4, label %33, !dbg !864

4:                                                ; preds = %1
  %5 = tail call i32 @BtlOpp_GetParamWord0(ptr noundef %0) #4, !dbg !865
  %6 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 186) #4, !dbg !866
    #dbg_value(i32 %6, !857, !DIExpression(), !860)
  %7 = tail call float @BtlOpp_GetDistanceXZ(ptr noundef %0) #4, !dbg !867
    #dbg_value(float %7, !858, !DIExpression(), !860)
  %8 = tail call float @BtlOpp_GetYawFromFacing(ptr noundef %0) #4, !dbg !868
  %9 = tail call float @llvm.fabs.f32(float %8), !dbg !869
    #dbg_value(float %9, !859, !DIExpression(), !860)
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 3416, !dbg !870
  %11 = load float, ptr %10, align 4, !dbg !870
  %12 = fcmp ugt float %9, %11, !dbg !872
  br i1 %12, label %30, label %13, !dbg !873

13:                                               ; preds = %4
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 3420, !dbg !874
  %15 = load float, ptr %14, align 4, !dbg !874
  %16 = fdiv float %9, 0x400921FB40000000, !dbg !877
  %17 = fsub float 1.000000e+00, %16, !dbg !878
  %18 = fmul float %17, 0x3FEB333320000000, !dbg !879
  %19 = fadd float %18, 0x3FC3333320000000, !dbg !880
  %20 = fmul float %19, %15, !dbg !881
  %21 = fcmp olt float %7, %20, !dbg !882
  br i1 %21, label %22, label %30, !dbg !883

22:                                               ; preds = %13
  %23 = icmp eq i32 %6, 0, !dbg !884
    #dbg_value(i1 %23, !856, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !860)
  %24 = tail call i32 @BtlMember_HasAbility(ptr noundef nonnull %0, i32 noundef 108) #4, !dbg !886
  %25 = icmp eq i32 %24, 0, !dbg !888
  br i1 %25, label %30, label %26, !dbg !889

26:                                               ; preds = %22
  %27 = tail call i32 @BtlAnim_GetId(ptr noundef nonnull %0) #4, !dbg !890
  %28 = icmp eq i32 %27, 382, !dbg !893
  %29 = select i1 %28, i1 true, i1 %23, !dbg !894
  br label %30, !dbg !894

30:                                               ; preds = %26, %13, %22, %4
  %31 = phi i1 [ false, %4 ], [ %29, %26 ], [ %23, %22 ], [ false, %13 ]
  %32 = zext i1 %31 to i32, !dbg !860
    #dbg_value(i32 %32, !856, !DIExpression(), !860)
  br label %33, !dbg !895

33:                                               ; preds = %1, %30
  %34 = phi i32 [ %32, %30 ], [ 0, %1 ], !dbg !860
  ret i32 %34, !dbg !896
}

; Function Attrs: noimplicitfloat
declare !dbg !897 dso_local float @BtlOpp_GetDistanceXZ(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !898 dso_local float @BtlOpp_GetYawFromFacing(ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.fabs.f32(float) #3

; Function Attrs: noimplicitfloat
declare !dbg !899 dso_local i32 @BtlMember_HasAbility(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !900 dso_local i32 @BtlAnim_GetId(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_SearchHandler(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !901 {
    #dbg_value(ptr %0, !903, !DIExpression(), !911)
    #dbg_value(i32 %1, !904, !DIExpression(), !911)
  switch i32 %1, label %65 [
    i32 0, label %3
    i32 1, label %8
    i32 2, label %58
    i32 3, label %62
  ], !dbg !912

3:                                                ; preds = %2
  %4 = tail call i32 @BtlParam_IsType2to4(ptr noundef %0) #4, !dbg !914
  %5 = icmp eq i32 %4, 0, !dbg !917
  br i1 %5, label %7, label %6, !dbg !918

6:                                                ; preds = %3
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef 383, float noundef 0x3FC3333320000000) #4, !dbg !919
  br label %65, !dbg !921

7:                                                ; preds = %3
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef 382, float noundef 0x3FC3333320000000) #4, !dbg !922
  br label %65

8:                                                ; preds = %2
    #dbg_value(i32 0, !905, !DIExpression(), !911)
  %9 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #4, !dbg !924
  switch i32 %9, label %39 [
    i32 383, label %10
    i32 382, label %14
  ], !dbg !927

10:                                               ; preds = %8
  %11 = tail call i32 @BtlAnim_AdvanceThen(ptr noundef %0, i32 noundef 382, float noundef 0x3FC3333320000000, i32 noundef 0) #4, !dbg !928
  %12 = tail call float @BtlAnim_GetProgress(ptr noundef %0) #4, !dbg !930
  %13 = fcmp ogt float %12, 5.000000e-01, !dbg !932
  br i1 %13, label %15, label %39, !dbg !933

14:                                               ; preds = %8
  tail call void @BtlAnim_AdvanceLoop(ptr noundef %0, i32 noundef 0) #4, !dbg !934
    #dbg_value(i32 1, !905, !DIExpression(), !911)
  br label %15, !dbg !935

15:                                               ; preds = %10, %14
    #dbg_value(i32 poison, !905, !DIExpression(), !911)
    #dbg_value(ptr %0, !821, !DIExpression(), !936)
    #dbg_value(float 0x3FF921FB40000000, !822, !DIExpression(), !936)
  %16 = tail call i32 @BtlOpp_GetParamWord0(ptr noundef %0) #4, !dbg !941
    #dbg_value(i32 %16, !823, !DIExpression(DW_OP_constu, 7, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !936)
  %17 = tail call float @BtlParam_GetTypeValueA(ptr noundef %0) #4, !dbg !942
    #dbg_value(float %17, !824, !DIExpression(), !936)
  %18 = tail call float @BtlParam_GetTypeValueB(ptr noundef %0) #4, !dbg !943
    #dbg_value(float %18, !825, !DIExpression(), !936)
  %19 = and i32 %16, 128, !dbg !944
  %20 = icmp eq i32 %19, 0, !dbg !944
  %21 = fmul float %17, 0x3FE3333320000000, !dbg !945
  %22 = fmul float %18, 0x3FE3333320000000, !dbg !945
  %23 = select i1 %20, float %17, float %21, !dbg !945
  %24 = select i1 %20, float %18, float %22, !dbg !945
    #dbg_value(float %24, !825, !DIExpression(), !936)
    #dbg_value(float %23, !824, !DIExpression(), !936)
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 3416, !dbg !946
  %26 = load float, ptr %25, align 4, !dbg !947
    #dbg_value(float %26, !826, !DIExpression(), !936)
  %27 = fadd float %26, %23, !dbg !948
  %28 = fcmp ogt float %27, 0x400921FB40000000, !dbg !949
  %29 = select i1 %28, float 0x400921FB40000000, float %27, !dbg !950
  store float %29, ptr %25, align 4, !dbg !936
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 3420, !dbg !951
  %31 = load float, ptr %30, align 4, !dbg !952
  %32 = fadd float %24, %31, !dbg !953
  %33 = fcmp ogt float %32, 1.000000e+06, !dbg !954
  %34 = select i1 %33, float 1.000000e+06, float %32, !dbg !955
  store float %34, ptr %30, align 4, !dbg !936
  %35 = fcmp uge float %26, 0x3FF921FB40000000, !dbg !956
  %36 = fcmp ult float %29, 0x3FF921FB40000000
  %37 = select i1 %35, i1 true, i1 %36, !dbg !957
  br i1 %37, label %39, label %38, !dbg !958

38:                                               ; preds = %15
  tail call void @BtlChar_PlayVoice(ptr noundef nonnull %0, i32 noundef 38) #4, !dbg !959
  br label %39, !dbg !961

39:                                               ; preds = %8, %10, %15, %38
  %40 = tail call i32 @BtlAct_IsOppInSearchWindow(ptr noundef %0) #6, !dbg !962
  %41 = icmp eq i32 %40, 0, !dbg !964
  br i1 %41, label %46, label %42, !dbg !965

42:                                               ; preds = %39
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 5) #4, !dbg !966
  tail call void @BtlMove_TurnYaw(ptr noundef %0, i32 noundef 2, float noundef 0x400921FB40000000) #4, !dbg !968
  tail call void @BtlChar_PlayVoice(ptr noundef %0, i32 noundef 39) #4, !dbg !969
  tail call void @BtlCharSnd_PlayCommon(ptr noundef %0, i32 noundef 44) #4, !dbg !970
  %43 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 186) #4, !dbg !971
  %44 = icmp eq i32 %43, 0, !dbg !973
  br i1 %44, label %45, label %46, !dbg !974

45:                                               ; preds = %42
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 21) #4, !dbg !975
  br label %46, !dbg !977

46:                                               ; preds = %42, %45, %39
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef 6, i32 noundef 6, i32 noundef 7, float noundef 0.000000e+00, float noundef 0x3FEDA12F20000000) #4, !dbg !978
  tail call void @BtlMove_ApplyGravity(ptr noundef %0) #4, !dbg !979
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 201) #4, !dbg !980
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 27) #4, !dbg !981
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 28) #4, !dbg !982
  %47 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 17) #4, !dbg !983
  %48 = icmp eq i32 %47, 0, !dbg !985
  br i1 %48, label %50, label %49, !dbg !986

49:                                               ; preds = %46
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 14) #4, !dbg !987
  br label %50, !dbg !989

50:                                               ; preds = %49, %46
  %51 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 15) #4, !dbg !990
  %52 = icmp eq i32 %51, 0, !dbg !992
  br i1 %52, label %54, label %53, !dbg !993

53:                                               ; preds = %50
  tail call void @BtlChar_ClearFlag(ptr noundef %0, i32 noundef 14) #4, !dbg !994
  br label %54, !dbg !996

54:                                               ; preds = %53, %50
  %55 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 5) #4, !dbg !997
  %56 = icmp eq i32 %55, 0, !dbg !999
  br i1 %56, label %65, label %57, !dbg !1000

57:                                               ; preds = %54
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 11) #4, !dbg !1001
  br label %65, !dbg !1003

58:                                               ; preds = %2
  tail call void @BtlDecide_Main(ptr noundef %0, i32 noundef 4726763) #4, !dbg !1004
  %59 = tail call i32 @BtlDecide_Attack(ptr noundef %0, i32 noundef 3) #4, !dbg !1005
  %60 = tail call i32 @BtlDecide_Common(ptr noundef %0, i32 noundef 6) #4, !dbg !1006
  %61 = tail call i32 @BtlAct_GetQueued(ptr noundef %0) #4, !dbg !1007
    #dbg_value(i32 %61, !906, !DIExpression(), !1008)
    #dbg_value(ptr %0, !910, !DIExpression(), !1008)
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %61) #4, !dbg !1009
  br label %65, !dbg !1010

62:                                               ; preds = %2
  %63 = getelementptr inbounds nuw i8, ptr %0, i64 3416, !dbg !1012
  store float 5.000000e-01, ptr %63, align 4, !dbg !1014
  %64 = getelementptr inbounds nuw i8, ptr %0, i64 3420, !dbg !1015
  store float 5.000000e+02, ptr %64, align 4, !dbg !1016
  br label %65, !dbg !1017

65:                                               ; preds = %58, %57, %54, %7, %6, %2, %62
  ret i32 undef, !dbg !1018
}

; Function Attrs: noimplicitfloat
declare !dbg !1019 dso_local i32 @BtlParam_IsType2to4(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1020 dso_local i32 @BtlAnim_AdvanceThen(ptr noundef, i32 noundef, float noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_ChargeHandler(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !1023 {
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !1066
    #dbg_assign(i1 poison, !1027, !DIExpression(), !1066, ptr %3, !DIExpression(), !1067)
    #dbg_value(ptr %0, !1025, !DIExpression(), !1067)
    #dbg_value(i32 %1, !1026, !DIExpression(), !1067)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #5, !dbg !1068
  switch i32 %1, label %100 [
    i32 0, label %4
    i32 1, label %5
    i32 2, label %86
    i32 3, label %99
  ], !dbg !1069

4:                                                ; preds = %2
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef 52, float noundef 0x3FC3333320000000) #4, !dbg !1071
  br label %100, !dbg !1073

5:                                                ; preds = %2
  %6 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #4, !dbg !1074
  switch i32 %6, label %67 [
    i32 52, label %7
    i32 53, label %12
    i32 54, label %53
  ], !dbg !1075

7:                                                ; preds = %5
  %8 = tail call i32 @BtlAnim_AdvanceThen(ptr noundef %0, i32 noundef 53, float noundef 0x3FC3333320000000, i32 noundef 1) #4, !dbg !1076
  %9 = icmp eq i32 %8, 0, !dbg !1077
  br i1 %9, label %67, label %10, !dbg !1078

10:                                               ; preds = %7
  %11 = tail call i32 @BtlParam_GetChargeStartSound(ptr noundef %0) #4, !dbg !1079
    #dbg_value(i32 %11, !1031, !DIExpression(), !1080)
    #dbg_value(ptr %0, !1038, !DIExpression(), !1080)
  tail call void @BtlCharSnd_PlayCommon(ptr noundef %0, i32 noundef %11) #4, !dbg !1081
  tail call void @BtlChar_PlayVoice(ptr noundef %0, i32 noundef 13) #4, !dbg !1082
  br label %67, !dbg !1083

12:                                               ; preds = %5
  tail call void @BtlAnim_AdvanceLoop(ptr noundef %0, i32 noundef 0) #4, !dbg !1084
  %13 = tail call i32 @BtlParam_GetChargeLoopSound(ptr noundef %0) #4, !dbg !1085
    #dbg_value(i32 %13, !1039, !DIExpression(), !1086)
    #dbg_value(ptr %0, !1041, !DIExpression(), !1086)
  tail call void @BtlCharSnd_PlayCommon(ptr noundef %0, i32 noundef %13) #4, !dbg !1087
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 7) #4, !dbg !1088
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 12) #4, !dbg !1089
  %14 = tail call i32 @BtlParam_GetUnk0(ptr noundef %0) #4, !dbg !1090
  %15 = icmp eq i32 %14, 128, !dbg !1092
  br i1 %15, label %26, label %16, !dbg !1093

16:                                               ; preds = %12
  %17 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #4, !dbg !1094
  %18 = getelementptr inbounds nuw i8, ptr %17, i64 20, !dbg !1096
  %19 = load float, ptr %18, align 4, !dbg !1097
    #dbg_value(float %19, !1028, !DIExpression(), !1067)
  %20 = tail call float @Mathf_Sin(float noundef %19) #4, !dbg !1098
  %21 = fneg float %20, !dbg !1099
  store float %21, ptr %3, align 4, !dbg !1100, !DIAssignID !1101
    #dbg_assign(float %21, !1027, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1101, ptr %3, !DIExpression(), !1067)
  %22 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !1102
  store float -1.000000e+00, ptr %22, align 4, !dbg !1103, !DIAssignID !1104
    #dbg_assign(float -1.000000e+00, !1027, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1104, ptr %22, !DIExpression(), !1067)
  %23 = tail call float @Mathf_Cos(float noundef %19) #4, !dbg !1105
  %24 = fneg float %23, !dbg !1106
  %25 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !1107
  store float %24, ptr %25, align 4, !dbg !1108, !DIAssignID !1109
    #dbg_assign(float %24, !1027, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1109, ptr %25, !DIExpression(), !1067)
  call void @BtlAct_PushDir(ptr noundef %0, ptr noundef nonnull %3, float noundef 0x3FD3333320000000, float noundef 3.000000e+00) #4, !dbg !1110
  br label %26, !dbg !1111

26:                                               ; preds = %16, %12
  call void @BtlChar_SetVibration(ptr noundef %0, float noundef 0x3FE9999980000000, float noundef 0x3FB9999980000000) #4, !dbg !1112
  %27 = call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 15) #4, !dbg !1113
  %28 = icmp eq i32 %27, 0, !dbg !1115
  br i1 %28, label %30, label %29, !dbg !1116

29:                                               ; preds = %26
  call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 54) #4, !dbg !1117
  br label %30, !dbg !1119

30:                                               ; preds = %29, %26
  %31 = call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 17) #4, !dbg !1120
  %32 = icmp eq i32 %31, 0, !dbg !1122
  br i1 %32, label %35, label %33, !dbg !1123

33:                                               ; preds = %30
  %34 = call i32 @BtlParam_GetRateB(ptr noundef %0) #4, !dbg !1124
    #dbg_value(i32 %34, !1030, !DIExpression(), !1067)
  br label %37, !dbg !1126

35:                                               ; preds = %30
  %36 = call i32 @BtlParam_GetRateA(ptr noundef %0) #4, !dbg !1127
    #dbg_value(i32 %36, !1030, !DIExpression(), !1067)
  br label %37

37:                                               ; preds = %35, %33
  %38 = phi i32 [ %34, %33 ], [ %36, %35 ], !dbg !1129
    #dbg_value(i32 %38, !1030, !DIExpression(), !1067)
  %39 = call i32 @BtlMember_AddKi(ptr noundef %0, i32 noundef %38) #4, !dbg !1130
  %40 = call i32 @BtlMember_IsKiFull(ptr noundef %0) #4, !dbg !1131
  %41 = icmp eq i32 %40, 0, !dbg !1132
  br i1 %41, label %48, label %42, !dbg !1133

42:                                               ; preds = %37
  %43 = call i32 @BtlMember_HasBlast(ptr noundef %0, i32 noundef 100000) #4, !dbg !1134
  %44 = icmp eq i32 %43, 0, !dbg !1135
  br i1 %44, label %47, label %45, !dbg !1136

45:                                               ; preds = %42
  %46 = call i32 @BtlParam_GetStepA(ptr noundef %0) #4, !dbg !1137
    #dbg_value(i32 %46, !1042, !DIExpression(), !1138)
    #dbg_value(ptr %0, !1048, !DIExpression(), !1138)
  call void @BtlMember_AddMaxPower(ptr noundef %0, i32 noundef %46) #4, !dbg !1139
  call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 187) #4, !dbg !1140
  br label %47, !dbg !1141

47:                                               ; preds = %45, %42
  call void @BtlStat_ClearPenalty(ptr noundef %0) #4, !dbg !1142
  br label %48, !dbg !1143

48:                                               ; preds = %47, %37
  %49 = call i32 @BtlMember_IsMaxPowerFull(ptr noundef %0) #4, !dbg !1144
  %50 = icmp eq i32 %49, 0, !dbg !1145
  br i1 %50, label %67, label %51, !dbg !1146

51:                                               ; preds = %48
  call void @BtlAnim_Request(ptr noundef %0, i32 noundef 54, float noundef 0x3FC3333320000000) #4, !dbg !1147
  call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 8) #4, !dbg !1148
  call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 13) #4, !dbg !1149
  call void @BtlMember_SubBlast(ptr noundef %0, i32 noundef 100000) #4, !dbg !1150
  %52 = call i32 @BtlParam_GetMaxPowerSound(ptr noundef %0) #4, !dbg !1151
    #dbg_value(i32 %52, !1049, !DIExpression(), !1152)
    #dbg_value(ptr %0, !1053, !DIExpression(), !1152)
  call void @BtlCharSnd_PlayCommon(ptr noundef %0, i32 noundef %52) #4, !dbg !1153
  call void @BtlChar_PlayVoice(ptr noundef %0, i32 noundef 19) #4, !dbg !1154
  call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 6) #4, !dbg !1155
  call void @ChrCam_AddShake(ptr noundef %0, float noundef 4.000000e+00, float noundef 0x3FD3333320000000) #4, !dbg !1156
  call void @BtlChar_Vibrate(ptr noundef %0, float noundef 0x3FE9999980000000, float noundef 0x3FD9999980000000) #4, !dbg !1157
  br label %67, !dbg !1158

53:                                               ; preds = %5
  %54 = tail call i32 @BtlAnim_Advance(ptr noundef %0, i32 noundef 0) #4, !dbg !1159
  %55 = icmp eq i32 %54, 0, !dbg !1160
  br i1 %55, label %58, label %56, !dbg !1161

56:                                               ; preds = %53
  %57 = tail call i32 @BtlAct_GetIdleFollowUp(ptr noundef %0) #4, !dbg !1162
    #dbg_value(i32 %57, !1054, !DIExpression(), !1163)
    #dbg_value(ptr %0, !1058, !DIExpression(), !1163)
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %57) #4, !dbg !1164
  br label %58, !dbg !1165

58:                                               ; preds = %56, %53
  %59 = tail call i32 @BtlParam_GetFlags(ptr noundef %0) #4, !dbg !1166
  %60 = and i32 %59, 16, !dbg !1168
  %61 = icmp eq i32 %60, 0, !dbg !1169
  br i1 %61, label %62, label %66, !dbg !1170

62:                                               ; preds = %58
  %63 = tail call i32 @BtlAnim_PassedRatio(ptr noundef %0, float noundef 2.500000e-01) #4, !dbg !1171
  %64 = icmp eq i32 %63, 0, !dbg !1174
  br i1 %64, label %66, label %65, !dbg !1175

65:                                               ; preds = %62
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 74) #4, !dbg !1176
  br label %66, !dbg !1178

66:                                               ; preds = %62, %65, %58
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 187) #4, !dbg !1179
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 89) #4, !dbg !1180
  br label %67, !dbg !1181

67:                                               ; preds = %48, %51, %7, %10, %5, %66
    #dbg_value(float 0x3FEDA12F20000000, !1029, !DIExpression(), !1067)
  call void @BtlMove_Step(ptr noundef %0, i32 noundef 6, i32 noundef 6, i32 noundef 7, float noundef 0.000000e+00, float noundef 0x3FEDA12F20000000) #4, !dbg !1182
  %68 = call i32 @BtlParam_CanFly(ptr noundef %0) #4, !dbg !1183
  %69 = icmp eq i32 %68, 0, !dbg !1185
  br i1 %69, label %70, label %77, !dbg !1186

70:                                               ; preds = %67
  %71 = call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 14) #4, !dbg !1187
  %72 = icmp eq i32 %71, 0, !dbg !1188
  br i1 %72, label %77, label %73, !dbg !1189

73:                                               ; preds = %70
  %74 = call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 17) #4, !dbg !1190
  %75 = icmp eq i32 %74, 0, !dbg !1191
  br i1 %75, label %76, label %77, !dbg !1192

76:                                               ; preds = %73
  call void @BtlMove_MoveVertical(ptr noundef %0, float noundef 0x3FEDA12F20000000, float noundef 0x3FEDA12F20000000) #4, !dbg !1193
  br label %78, !dbg !1195

77:                                               ; preds = %73, %70, %67
  call void @BtlMove_ApplyGravity(ptr noundef %0) #4, !dbg !1196
  br label %78

78:                                               ; preds = %77, %76
  call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 201) #4, !dbg !1198
  call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 28) #4, !dbg !1199
  %79 = call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 17) #4, !dbg !1200
  %80 = icmp eq i32 %79, 0, !dbg !1202
  br i1 %80, label %82, label %81, !dbg !1203

81:                                               ; preds = %78
  call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 14) #4, !dbg !1204
  br label %82, !dbg !1206

82:                                               ; preds = %81, %78
  %83 = call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 15) #4, !dbg !1207
  %84 = icmp eq i32 %83, 0, !dbg !1209
  br i1 %84, label %100, label %85, !dbg !1210

85:                                               ; preds = %82
  call void @BtlChar_ClearFlag(ptr noundef %0, i32 noundef 14) #4, !dbg !1211
  br label %100, !dbg !1213

86:                                               ; preds = %2
  %87 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #4, !dbg !1214
  %88 = icmp eq i32 %87, 54, !dbg !1215
  br i1 %88, label %100, label %89, !dbg !1216

89:                                               ; preds = %86
  %90 = tail call i32 @BtlAnim_GetNextId(ptr noundef %0) #4, !dbg !1217
  %91 = icmp eq i32 %90, 54, !dbg !1218
  br i1 %91, label %100, label %92, !dbg !1219

92:                                               ; preds = %89
  %93 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 19, i32 noundef 0) #4, !dbg !1220
  %94 = icmp eq i32 %93, 0, !dbg !1222
  br i1 %94, label %96, label %95, !dbg !1223

95:                                               ; preds = %92
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 11) #4, !dbg !1224
  br label %96, !dbg !1226

96:                                               ; preds = %95, %92
  tail call void @BtlDecide_Main(ptr noundef %0, i32 noundef 13638656) #4, !dbg !1227
  %97 = tail call i32 @BtlDecide_Common(ptr noundef %0, i32 noundef 6) #4, !dbg !1228
  %98 = tail call i32 @BtlAct_GetQueued(ptr noundef %0) #4, !dbg !1229
    #dbg_value(i32 %98, !1059, !DIExpression(), !1230)
    #dbg_value(ptr %0, !1065, !DIExpression(), !1230)
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %98) #4, !dbg !1231
  br label %100, !dbg !1232

99:                                               ; preds = %2
  tail call void @BtlChar_PlayVoiceSingle(ptr noundef %0, i32 noundef 13) #4, !dbg !1233
  br label %100, !dbg !1236

100:                                              ; preds = %96, %89, %86, %85, %82, %4, %2, %99
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #5, !dbg !1237
  ret i32 undef, !dbg !1238
}

; Function Attrs: noimplicitfloat
declare !dbg !1239 dso_local i32 @BtlParam_GetChargeStartSound(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1240 dso_local i32 @BtlParam_GetChargeLoopSound(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1241 dso_local i32 @BtlParam_GetUnk0(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1242 dso_local float @Mathf_Sin(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1243 dso_local float @Mathf_Cos(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1244 dso_local void @BtlAct_PushDir(ptr noundef, ptr noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1248 dso_local void @BtlChar_SetVibration(ptr noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1249 dso_local i32 @BtlParam_GetRateB(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1250 dso_local i32 @BtlParam_GetRateA(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1251 dso_local i32 @BtlMember_AddKi(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1252 dso_local i32 @BtlMember_IsKiFull(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1253 dso_local i32 @BtlMember_HasBlast(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1254 dso_local i32 @BtlParam_GetStepA(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1255 dso_local void @BtlMember_AddMaxPower(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1256 dso_local void @BtlStat_ClearPenalty(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1257 dso_local i32 @BtlMember_IsMaxPowerFull(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1258 dso_local void @BtlAnim_Request(ptr noundef, i32 noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1259 dso_local void @BtlMember_SubBlast(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1260 dso_local i32 @BtlParam_GetMaxPowerSound(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1261 dso_local void @ChrCam_AddShake(ptr noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1262 dso_local void @BtlChar_Vibrate(ptr noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1263 dso_local i32 @BtlParam_GetFlags(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1266 dso_local i32 @BtlAnim_PassedRatio(ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1267 dso_local i32 @BtlParam_CanFly(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1268 dso_local i32 @BtlAnim_GetNextId(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1269 dso_local i32 @BtlInput_TestAction(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1272 dso_local void @BtlChar_PlayVoiceSingle(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef i32 @BtlAct_GuardHandler(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !1273 {
    #dbg_value(ptr %0, !1275, !DIExpression(), !1311)
    #dbg_value(i32 %1, !1276, !DIExpression(), !1311)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 984, !dbg !1312
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !1313
    #dbg_value(ptr addrspace(271) %4, !1277, !DIExpression(), !1311)
  switch i32 %1, label %118 [
    i32 0, label %5
    i32 1, label %24
    i32 2, label %67
  ], !dbg !1314

5:                                                ; preds = %2
    #dbg_value(float 0.000000e+00, !1278, !DIExpression(), !1311)
  %6 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 104) #4, !dbg !1316
  %7 = icmp eq i32 %6, 0, !dbg !1319
  br i1 %7, label %8, label %21, !dbg !1320

8:                                                ; preds = %5
  %9 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 105) #4, !dbg !1321
  %10 = icmp eq i32 %9, 0, !dbg !1323
  br i1 %10, label %11, label %21, !dbg !1324

11:                                               ; preds = %8
  %12 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 106) #4, !dbg !1325
  %13 = icmp eq i32 %12, 0, !dbg !1327
  br i1 %13, label %14, label %21, !dbg !1328

14:                                               ; preds = %11
    #dbg_value(float 0x3FC3333320000000, !1278, !DIExpression(), !1311)
  %15 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 36, i32 noundef 1) #4, !dbg !1329
  %16 = icmp eq i32 %15, 0, !dbg !1332
  br i1 %16, label %17, label %21, !dbg !1333

17:                                               ; preds = %14
  %18 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 37, i32 noundef 1) #4, !dbg !1334
  %19 = icmp eq i32 %18, 0, !dbg !1334
  %20 = select i1 %19, i32 239, i32 243, !dbg !1336
    #dbg_value(i32 %20, !1280, !DIExpression(), !1311)
  br label %21

21:                                               ; preds = %14, %11, %8, %5, %17
  %22 = phi i32 [ %20, %17 ], [ 242, %5 ], [ 244, %8 ], [ 240, %11 ], [ 241, %14 ], !dbg !1337
  %23 = phi float [ 0x3FC3333320000000, %17 ], [ 0.000000e+00, %5 ], [ 0.000000e+00, %8 ], [ 0.000000e+00, %11 ], [ 0x3FC3333320000000, %14 ], !dbg !1338
    #dbg_value(float %23, !1278, !DIExpression(), !1311)
    #dbg_value(i32 %22, !1280, !DIExpression(), !1311)
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef %22, float noundef %23) #4, !dbg !1339
  tail call void @BtlMove_TurnYaw(ptr noundef %0, i32 noundef 2, float noundef 0x400921FB40000000) #4, !dbg !1340
  br label %118, !dbg !1341

24:                                               ; preds = %2
  %25 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #4, !dbg !1342
  switch i32 %25, label %36 [
    i32 239, label %26
    i32 241, label %26
    i32 243, label %26
    i32 240, label %27
    i32 242, label %27
    i32 244, label %27
    i32 245, label %31
  ], !dbg !1343

26:                                               ; preds = %24, %24, %24
  tail call void @BtlAnim_AdvanceLoop(ptr noundef %0, i32 noundef 0) #4, !dbg !1344
  br label %36, !dbg !1345

27:                                               ; preds = %24, %24, %24
    #dbg_value(float 0.000000e+00, !1282, !DIExpression(), !1346)
  %28 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #4, !dbg !1347
  %29 = add nsw i32 %28, -1, !dbg !1348
    #dbg_value(i32 %29, !1287, !DIExpression(), !1346)
    #dbg_value(ptr %0, !1288, !DIExpression(), !1346)
  %30 = tail call i32 @BtlAnim_AdvanceThen(ptr noundef %0, i32 noundef %29, float noundef 0.000000e+00, i32 noundef 0) #4, !dbg !1349
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 149) #4, !dbg !1350
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 65) #4, !dbg !1351
  br label %36, !dbg !1354

31:                                               ; preds = %24
  %32 = tail call i32 @BtlAnim_AdvanceThen(ptr noundef %0, i32 noundef 239, float noundef 0.000000e+00, i32 noundef 0) #4, !dbg !1355
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 149) #4, !dbg !1356
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 65) #4, !dbg !1357
  %33 = tail call i32 @BtlAnim_IsNew(ptr noundef %0) #4, !dbg !1358
  %34 = icmp eq i32 %33, 0, !dbg !1360
  br i1 %34, label %36, label %35, !dbg !1361

35:                                               ; preds = %31
  tail call void @BtlChar_PlayVoice(ptr noundef %0, i32 noundef 27) #4, !dbg !1362
  br label %36, !dbg !1364

36:                                               ; preds = %31, %35, %27, %24, %26
    #dbg_value(float 0x3FEDA12F20000000, !1279, !DIExpression(), !1311)
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef 6, i32 noundef 5, i32 noundef 2, float noundef 0.000000e+00, float noundef 0x3FEDA12F20000000) #4, !dbg !1365
  %37 = tail call i32 @BtlParam_CanFly(ptr noundef %0) #4, !dbg !1366
  %38 = icmp eq i32 %37, 0, !dbg !1368
  br i1 %38, label %39, label %46, !dbg !1369

39:                                               ; preds = %36
  %40 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 14) #4, !dbg !1370
  %41 = icmp eq i32 %40, 0, !dbg !1371
  br i1 %41, label %46, label %42, !dbg !1372

42:                                               ; preds = %39
  %43 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 17) #4, !dbg !1373
  %44 = icmp eq i32 %43, 0, !dbg !1374
  br i1 %44, label %45, label %46, !dbg !1375

45:                                               ; preds = %42
  tail call void @BtlMove_MoveVertical(ptr noundef %0, float noundef 0x3FEDA12F20000000, float noundef 0x3FEDA12F20000000) #4, !dbg !1376
  br label %47, !dbg !1378

46:                                               ; preds = %42, %39, %36
  tail call void @BtlMove_ApplyGravity(ptr noundef %0) #4, !dbg !1379
  br label %47

47:                                               ; preds = %46, %45
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 201) #4, !dbg !1381
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 213) #4, !dbg !1382
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 28) #4, !dbg !1383
  tail call void @BtlChar_SetLookEnabled(ptr noundef %0, i32 noundef 1) #4, !dbg !1384
  %48 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 15) #4, !dbg !1385
  %49 = icmp eq i32 %48, 0, !dbg !1387
  br i1 %49, label %56, label %50, !dbg !1388

50:                                               ; preds = %47
  %51 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #4, !dbg !1389
  %52 = getelementptr inbounds nuw i8, ptr %51, i64 64, !dbg !1392
  %53 = tail call float @Vec3_Length(ptr noundef nonnull %52) #4, !dbg !1393
  %54 = fcmp ogt float %53, 0x3FFDA12F20000000, !dbg !1394
  br i1 %54, label %55, label %56, !dbg !1395

55:                                               ; preds = %50
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 50) #4, !dbg !1396
  br label %56, !dbg !1398

56:                                               ; preds = %50, %55, %47
  %57 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 17) #4, !dbg !1399
  %58 = icmp eq i32 %57, 0, !dbg !1401
  br i1 %58, label %63, label %59, !dbg !1402

59:                                               ; preds = %56
  %60 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 15) #4, !dbg !1403
  %61 = icmp eq i32 %60, 0, !dbg !1404
  br i1 %61, label %62, label %63, !dbg !1405

62:                                               ; preds = %59
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 14) #4, !dbg !1406
  br label %63, !dbg !1408

63:                                               ; preds = %62, %59, %56
  %64 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 15) #4, !dbg !1409
  %65 = icmp eq i32 %64, 0, !dbg !1411
  br i1 %65, label %118, label %66, !dbg !1412

66:                                               ; preds = %63
  tail call void @BtlChar_ClearFlag(ptr noundef %0, i32 noundef 14) #4, !dbg !1413
  br label %118, !dbg !1415

67:                                               ; preds = %2
  %68 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 102) #4, !dbg !1416
  %69 = icmp eq i32 %68, 0, !dbg !1417
  br i1 %69, label %78, label %70, !dbg !1418

70:                                               ; preds = %67
  %71 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #4, !dbg !1419
  switch i32 %71, label %118 [
    i32 239, label %72
    i32 241, label %72
    i32 243, label %72
    i32 240, label %75
    i32 242, label %75
    i32 244, label %75
    i32 245, label %77
  ], !dbg !1420

72:                                               ; preds = %70, %70, %70
    #dbg_value(float 0.000000e+00, !1289, !DIExpression(), !1421)
  %73 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #4, !dbg !1422
  %74 = add nsw i32 %73, 1, !dbg !1423
    #dbg_value(i32 %74, !1296, !DIExpression(), !1421)
    #dbg_value(ptr %0, !1297, !DIExpression(), !1421)
  tail call void @BtlAnim_Request(ptr noundef %0, i32 noundef %74, float noundef 0.000000e+00) #4, !dbg !1424
  br label %118, !dbg !1425

75:                                               ; preds = %70, %70, %70
    #dbg_value(float 0.000000e+00, !1298, !DIExpression(), !1426)
  %76 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #4, !dbg !1427
    #dbg_value(i32 %76, !1300, !DIExpression(), !1426)
    #dbg_value(ptr %0, !1301, !DIExpression(), !1426)
  tail call void @BtlAnim_Request(ptr noundef %0, i32 noundef %76, float noundef 0.000000e+00) #4, !dbg !1428
  br label %118, !dbg !1429

77:                                               ; preds = %70
  tail call void @BtlAnim_Request(ptr noundef %0, i32 noundef 240, float noundef 0.000000e+00) #4, !dbg !1430
  br label %118, !dbg !1431

78:                                               ; preds = %67
  %79 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 103) #4, !dbg !1432
  %80 = icmp eq i32 %79, 0, !dbg !1433
  br i1 %80, label %82, label %81, !dbg !1434

81:                                               ; preds = %78
  tail call void @BtlAnim_Request(ptr noundef %0, i32 noundef 245, float noundef 0.000000e+00) #4, !dbg !1435
  br label %118, !dbg !1437

82:                                               ; preds = %78
  %83 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #4, !dbg !1438
  switch i32 %83, label %103 [
    i32 239, label %84
    i32 241, label %84
    i32 243, label %84
  ], !dbg !1439

84:                                               ; preds = %82, %82, %82
  %85 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 34, i32 noundef 0) #4, !dbg !1440
  %86 = icmp eq i32 %85, 0, !dbg !1443
  br i1 %86, label %88, label %87, !dbg !1444

87:                                               ; preds = %84
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 11) #4, !dbg !1445
  br label %88, !dbg !1447

88:                                               ; preds = %87, %84
    #dbg_value(i32 239, !1281, !DIExpression(), !1311)
  %89 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 36, i32 noundef 1) #4, !dbg !1448
  %90 = icmp eq i32 %89, 0, !dbg !1450
  %91 = select i1 %90, i32 239, i32 241, !dbg !1451
    #dbg_value(i32 %91, !1281, !DIExpression(), !1311)
  %92 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 37, i32 noundef 1) #4, !dbg !1452
  %93 = icmp eq i32 %92, 0, !dbg !1454
  %94 = select i1 %93, i32 %91, i32 243, !dbg !1455
    #dbg_value(i32 %94, !1281, !DIExpression(), !1311)
  %95 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #4, !dbg !1456
  %96 = icmp eq i32 %95, %94, !dbg !1458
  br i1 %96, label %102, label %97, !dbg !1459

97:                                               ; preds = %88
  %98 = load i32, ptr addrspace(271) %4, align 4, !dbg !1460
  %99 = add nsw i32 %98, 1, !dbg !1462
  store i32 %99, ptr addrspace(271) %4, align 4, !dbg !1463
  %100 = icmp sgt i32 %98, 1, !dbg !1464
  br i1 %100, label %101, label %103, !dbg !1466

101:                                              ; preds = %97
  tail call void @BtlAnim_Request(ptr noundef %0, i32 noundef %94, float noundef 0x3FC3333320000000) #4, !dbg !1467
  br label %102, !dbg !1469

102:                                              ; preds = %88, %101
  store i32 0, ptr addrspace(271) %4, align 4, !dbg !1470
  br label %103, !dbg !1471

103:                                              ; preds = %102, %97, %82
  %104 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 95, i32 noundef 1) #4, !dbg !1471
  %105 = icmp eq i32 %104, 0, !dbg !1472
  br i1 %105, label %114, label %106, !dbg !1473

106:                                              ; preds = %103
  %107 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !1474
  %108 = load i32, ptr %107, align 4, !dbg !1474
  %109 = tail call i32 @Port_BigDeflectScan(i32 noundef %108) #4, !dbg !1475
    #dbg_value(i32 %109, !1302, !DIExpression(), !1476)
  %110 = icmp eq i32 %109, 0, !dbg !1477
  br i1 %110, label %114, label %111, !dbg !1479

111:                                              ; preds = %106
  %112 = load i32, ptr %107, align 4, !dbg !1480
  %113 = load i32, ptr @gGsFrame, align 4, !dbg !1482
  tail call void @Port_Dbg3(ptr noundef nonnull @.str, i32 noundef %112, i32 noundef %109, i32 noundef %113, i32 noundef 60) #4, !dbg !1483
  tail call void @BtlAct_Request(ptr noundef nonnull %0, i32 noundef 60) #4, !dbg !1484
  br label %118

114:                                              ; preds = %106, %103
  tail call void @BtlDecide_Main(ptr noundef %0, i32 noundef 16777216) #4, !dbg !1485
  %115 = tail call i32 @BtlDecide_Attack(ptr noundef %0, i32 noundef 1024) #4, !dbg !1486
  %116 = tail call i32 @BtlDecide_Common(ptr noundef %0, i32 noundef 6) #4, !dbg !1487
  %117 = tail call i32 @BtlAct_GetQueued(ptr noundef %0) #4, !dbg !1488
    #dbg_value(i32 %117, !1308, !DIExpression(), !1489)
    #dbg_value(ptr %0, !1310, !DIExpression(), !1489)
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %117) #4, !dbg !1490
  br label %118

118:                                              ; preds = %66, %63, %21, %111, %81, %114, %72, %75, %77, %70, %2
  ret i32 0, !dbg !1491
}

; Function Attrs: noimplicitfloat
declare !dbg !1492 dso_local i32 @BtlAnim_IsNew(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1493 dso_local void @BtlChar_SetLookEnabled(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1494 dso_local float @Vec3_Length(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1497 dso_local i32 @Port_BigDeflectScan(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1500 dso_local void @Port_Dbg3(ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_Action39(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !1505 {
    #dbg_value(ptr %0, !1507, !DIExpression(), !1519)
    #dbg_value(i32 %1, !1508, !DIExpression(), !1519)
  switch i32 %1, label %23 [
    i32 0, label %3
    i32 1, label %4
  ], !dbg !1520

3:                                                ; preds = %2
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef 236, float noundef 0.000000e+00) #4, !dbg !1522
  br label %23, !dbg !1524

4:                                                ; preds = %2
  %5 = tail call i32 @BtlAnim_Advance(ptr noundef %0, i32 noundef 0) #4, !dbg !1525
  %6 = icmp eq i32 %5, 0, !dbg !1526
  br i1 %6, label %10, label %7, !dbg !1527

7:                                                ; preds = %4
  %8 = tail call i32 @BtlAct_GetEvasionAttack(ptr noundef %0) #4, !dbg !1528
    #dbg_value(i32 %8, !1509, !DIExpression(), !1529)
    #dbg_value(ptr %0, !1515, !DIExpression(), !1529)
  tail call void @BtlDecide_QueueAttack(ptr noundef %0, i32 noundef %8) #4, !dbg !1530
  %9 = tail call i32 @BtlAct_GetQueued(ptr noundef %0) #4, !dbg !1531
    #dbg_value(i32 %9, !1516, !DIExpression(), !1532)
    #dbg_value(ptr %0, !1518, !DIExpression(), !1532)
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %9) #4, !dbg !1533
  br label %10, !dbg !1534

10:                                               ; preds = %7, %4
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef 6, i32 noundef 5, i32 noundef 2, float noundef 0.000000e+00, float noundef 0x3FEDA12F20000000) #4, !dbg !1535
  tail call void @BtlMove_ApplyGravity(ptr noundef %0) #4, !dbg !1536
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 201) #4, !dbg !1537
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 213) #4, !dbg !1538
  %11 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 15) #4, !dbg !1539
  %12 = icmp eq i32 %11, 0, !dbg !1541
  br i1 %12, label %19, label %13, !dbg !1542

13:                                               ; preds = %10
  %14 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #4, !dbg !1543
  %15 = getelementptr inbounds nuw i8, ptr %14, i64 64, !dbg !1546
  %16 = tail call float @Vec3_Length(ptr noundef nonnull %15) #4, !dbg !1547
  %17 = fcmp ogt float %16, 0x3FFDA12F20000000, !dbg !1548
  br i1 %17, label %18, label %19, !dbg !1549

18:                                               ; preds = %13
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 50) #4, !dbg !1550
  br label %19, !dbg !1552

19:                                               ; preds = %13, %18, %10
  %20 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 17) #4, !dbg !1553
  %21 = icmp eq i32 %20, 0, !dbg !1555
  br i1 %21, label %23, label %22, !dbg !1556

22:                                               ; preds = %19
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 14) #4, !dbg !1557
  br label %23, !dbg !1559

23:                                               ; preds = %3, %2, %19, %22
  ret i32 undef, !dbg !1560
}

; Function Attrs: noimplicitfloat
declare !dbg !1561 dso_local i32 @BtlAct_GetEvasionAttack(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1562 dso_local void @BtlDecide_QueueAttack(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_Action3A(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !1563 {
    #dbg_value(ptr %0, !1565, !DIExpression(), !1574)
    #dbg_value(i32 %1, !1566, !DIExpression(), !1574)
  switch i32 %1, label %21 [
    i32 0, label %3
    i32 1, label %10
    i32 3, label %19
  ], !dbg !1575

3:                                                ; preds = %2
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef 238, float noundef 0x3FC3333320000000) #4, !dbg !1577
  %4 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 5) #4, !dbg !1579
  %5 = icmp eq i32 %4, 0, !dbg !1581
  br i1 %5, label %21, label %6, !dbg !1582

6:                                                ; preds = %3
  %7 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 19) #4, !dbg !1583
  %8 = icmp eq i32 %7, 0, !dbg !1584
  br i1 %8, label %21, label %9, !dbg !1585

9:                                                ; preds = %6
  tail call void @BtlChar_PlayVoice(ptr noundef %0, i32 noundef 30) #4, !dbg !1586
  br label %21, !dbg !1588

10:                                               ; preds = %2
  %11 = tail call i32 @BtlAnim_Advance(ptr noundef %0, i32 noundef 0) #4, !dbg !1589
  %12 = icmp eq i32 %11, 0, !dbg !1590
  br i1 %12, label %15, label %13, !dbg !1591

13:                                               ; preds = %10
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 11) #4, !dbg !1592
  %14 = tail call i32 @BtlAct_GetQueued(ptr noundef %0) #4, !dbg !1593
    #dbg_value(i32 %14, !1567, !DIExpression(), !1594)
    #dbg_value(ptr %0, !1573, !DIExpression(), !1594)
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %14) #4, !dbg !1595
  br label %15, !dbg !1596

15:                                               ; preds = %13, %10
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef 3, i32 noundef 5, i32 noundef 2, float noundef 0.000000e+00, float noundef 0x3FEDA12F20000000) #4, !dbg !1597
  tail call void @BtlMove_ApplyGravity(ptr noundef %0) #4, !dbg !1598
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 213) #4, !dbg !1599
  %16 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 17) #4, !dbg !1600
  %17 = icmp eq i32 %16, 0, !dbg !1602
  br i1 %17, label %21, label %18, !dbg !1603

18:                                               ; preds = %15
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 14) #4, !dbg !1604
  br label %21, !dbg !1606

19:                                               ; preds = %2
  %20 = tail call i32 @BtlChar_SetFlag(ptr noundef %0, i32 noundef 51) #4, !dbg !1607
  br label %21, !dbg !1610

21:                                               ; preds = %18, %15, %9, %6, %3, %2, %19
  %22 = phi i32 [ %20, %19 ], [ undef, %9 ], [ undef, %2 ], [ undef, %3 ], [ undef, %6 ], [ undef, %15 ], [ undef, %18 ]
  ret i32 %22, !dbg !1611
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_Action3B(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !1612 {
    #dbg_value(ptr %0, !1614, !DIExpression(), !1630)
    #dbg_value(i32 %1, !1615, !DIExpression(), !1630)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 984, !dbg !1631
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !1632
    #dbg_value(ptr addrspace(271) %4, !1616, !DIExpression(), !1630)
  switch i32 %1, label %38 [
    i32 0, label %5
    i32 1, label %6
    i32 2, label %15
  ], !dbg !1633

5:                                                ; preds = %2
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef 249, float noundef 0x3FC3333320000000) #4, !dbg !1635
  store i32 4, ptr addrspace(271) %4, align 4, !dbg !1637
  br label %38, !dbg !1638

6:                                                ; preds = %2
  %7 = tail call i32 @BtlAnim_Advance(ptr noundef %0, i32 noundef 0) #4, !dbg !1640
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef 6, i32 noundef 6, i32 noundef 7, float noundef 0.000000e+00, float noundef 0x3FEDA12F20000000) #4, !dbg !1642
  tail call void @BtlMove_ApplyGravity(ptr noundef %0) #4, !dbg !1643
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 28) #4, !dbg !1644
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 80) #4, !dbg !1645
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 81) #4, !dbg !1646
  %8 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 17) #4, !dbg !1647
  %9 = icmp eq i32 %8, 0, !dbg !1649
  br i1 %9, label %11, label %10, !dbg !1650

10:                                               ; preds = %6
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 14) #4, !dbg !1651
  br label %11, !dbg !1653

11:                                               ; preds = %10, %6
  %12 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 15) #4, !dbg !1654
  %13 = icmp eq i32 %12, 0, !dbg !1656
  br i1 %13, label %38, label %14, !dbg !1657

14:                                               ; preds = %11
  tail call void @BtlChar_ClearFlag(ptr noundef %0, i32 noundef 14) #4, !dbg !1658
  br label %38, !dbg !1660

15:                                               ; preds = %2
  %16 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 43, i32 noundef 1) #4, !dbg !1661
  %17 = icmp eq i32 %16, 0, !dbg !1663
  br i1 %17, label %19, label %18, !dbg !1664

18:                                               ; preds = %15
  store i32 4, ptr addrspace(271) %4, align 4, !dbg !1665
  br label %19, !dbg !1667

19:                                               ; preds = %18, %15
  %20 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 34, i32 noundef 0) #4, !dbg !1668
  %21 = icmp eq i32 %20, 0, !dbg !1670
  br i1 %21, label %23, label %22, !dbg !1671

22:                                               ; preds = %19
  store i32 0, ptr addrspace(271) %4, align 4, !dbg !1672
  br label %23, !dbg !1674

23:                                               ; preds = %22, %19
  %24 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 49) #4, !dbg !1675
  %25 = icmp eq i32 %24, 0, !dbg !1676
  br i1 %25, label %35, label %26, !dbg !1677

26:                                               ; preds = %23
  %27 = load i32, ptr addrspace(271) %4, align 4, !dbg !1678
  %28 = add nsw i32 %27, -1, !dbg !1679
  store i32 %28, ptr addrspace(271) %4, align 4, !dbg !1680
  %29 = icmp slt i32 %27, 2, !dbg !1681
  br i1 %29, label %30, label %31, !dbg !1682

30:                                               ; preds = %26
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 11) #4, !dbg !1683
  br label %35, !dbg !1685

31:                                               ; preds = %26
    #dbg_value(float 0.000000e+00, !1617, !DIExpression(), !1686)
  %32 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #4, !dbg !1687
  %33 = icmp eq i32 %32, 249, !dbg !1688
  %34 = select i1 %33, i32 250, i32 249, !dbg !1689
    #dbg_value(i32 %34, !1625, !DIExpression(), !1686)
    #dbg_value(ptr %0, !1626, !DIExpression(), !1686)
  tail call void @BtlAnim_Request(ptr noundef %0, i32 noundef %34, float noundef 0.000000e+00) #4, !dbg !1690
  br label %35

35:                                               ; preds = %30, %31, %23
  %36 = tail call i32 @BtlDecide_Common(ptr noundef %0, i32 noundef 6) #4, !dbg !1691
  %37 = tail call i32 @BtlAct_GetQueued(ptr noundef %0) #4, !dbg !1692
    #dbg_value(i32 %37, !1627, !DIExpression(), !1693)
    #dbg_value(ptr %0, !1629, !DIExpression(), !1693)
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %37) #4, !dbg !1694
  br label %38, !dbg !1695

38:                                               ; preds = %14, %11, %5, %2, %35
  ret i32 undef, !dbg !1696
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_Action3C(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !1697 {
    #dbg_value(ptr %0, !1699, !DIExpression(), !1706)
    #dbg_value(i32 %1, !1700, !DIExpression(), !1706)
  switch i32 %1, label %21 [
    i32 3, label %3
    i32 0, label %6
    i32 1, label %7
    i32 2, label %19
  ], !dbg !1707

3:                                                ; preds = %2
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !1709
  %5 = load i32, ptr %4, align 4, !dbg !1709
  tail call void @Port_BigDeflectClear(i32 noundef %5) #4, !dbg !1711
  br label %21, !dbg !1712

6:                                                ; preds = %2
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef 253, float noundef 0x3FC3333320000000) #4, !dbg !1714
  tail call void @BtlChar_PlayVoice(ptr noundef %0, i32 noundef 5) #4, !dbg !1716
  br label %21, !dbg !1717

7:                                                ; preds = %2
  %8 = tail call i32 @BtlAnim_Advance(ptr noundef %0, i32 noundef 0) #4, !dbg !1719
  %9 = icmp eq i32 %8, 0, !dbg !1722
  br i1 %9, label %11, label %10, !dbg !1723

10:                                               ; preds = %7
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 11) #4, !dbg !1724
  br label %11, !dbg !1726

11:                                               ; preds = %10, %7
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef 6, i32 noundef 6, i32 noundef 7, float noundef 0.000000e+00, float noundef 0x3FEDA12F20000000) #4, !dbg !1727
  tail call void @BtlMove_ApplyGravity(ptr noundef %0) #4, !dbg !1728
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 28) #4, !dbg !1729
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 82) #4, !dbg !1730
  %12 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 17) #4, !dbg !1731
  %13 = icmp eq i32 %12, 0, !dbg !1733
  br i1 %13, label %15, label %14, !dbg !1734

14:                                               ; preds = %11
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 14) #4, !dbg !1735
  br label %15, !dbg !1737

15:                                               ; preds = %14, %11
  %16 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 15) #4, !dbg !1738
  %17 = icmp eq i32 %16, 0, !dbg !1740
  br i1 %17, label %21, label %18, !dbg !1741

18:                                               ; preds = %15
  tail call void @BtlChar_ClearFlag(ptr noundef %0, i32 noundef 14) #4, !dbg !1742
  br label %21, !dbg !1744

19:                                               ; preds = %2
  tail call void @BtlDecide_Main(ptr noundef %0, i32 noundef 7274) #4, !dbg !1745
  %20 = tail call i32 @BtlAct_GetQueued(ptr noundef %0) #4, !dbg !1746
    #dbg_value(i32 %20, !1701, !DIExpression(), !1747)
    #dbg_value(ptr %0, !1705, !DIExpression(), !1747)
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %20) #4, !dbg !1748
  br label %21, !dbg !1749

21:                                               ; preds = %18, %15, %6, %3, %2, %19
  ret i32 undef, !dbg !1750
}

; Function Attrs: noimplicitfloat
declare !dbg !1751 dso_local void @Port_BigDeflectClear(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_Action3D(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !1754 {
    #dbg_value(ptr %0, !1756, !DIExpression(), !1763)
    #dbg_value(i32 %1, !1757, !DIExpression(), !1763)
  switch i32 %1, label %24 [
    i32 0, label %3
    i32 1, label %4
    i32 2, label %17
  ], !dbg !1764

3:                                                ; preds = %2
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef 249, float noundef 0x3FC3333320000000) #4, !dbg !1766
  tail call void @BtlCharSnd_PlayCommon(ptr noundef %0, i32 noundef 31) #4, !dbg !1768
  br label %24, !dbg !1769

4:                                                ; preds = %2
  %5 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #4, !dbg !1771
  switch i32 %5, label %9 [
    i32 249, label %6
    i32 250, label %8
  ], !dbg !1773

6:                                                ; preds = %4
  %7 = tail call i32 @BtlAnim_AdvanceThen(ptr noundef %0, i32 noundef 250, float noundef 0.000000e+00, i32 noundef 0) #4, !dbg !1774
  br label %9, !dbg !1776

8:                                                ; preds = %4
  tail call void @BtlAnim_AdvanceLoop(ptr noundef %0, i32 noundef 0) #4, !dbg !1777
  br label %9, !dbg !1778

9:                                                ; preds = %4, %8, %6
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef 6, i32 noundef 6, i32 noundef 7, float noundef 0.000000e+00, float noundef 0x3FEDA12F20000000) #4, !dbg !1779
  tail call void @BtlMove_ApplyGravity(ptr noundef %0) #4, !dbg !1780
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 28) #4, !dbg !1781
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 84) #4, !dbg !1782
  %10 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 17) #4, !dbg !1783
  %11 = icmp eq i32 %10, 0, !dbg !1785
  br i1 %11, label %13, label %12, !dbg !1786

12:                                               ; preds = %9
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 14) #4, !dbg !1787
  br label %13, !dbg !1789

13:                                               ; preds = %12, %9
  %14 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 15) #4, !dbg !1790
  %15 = icmp eq i32 %14, 0, !dbg !1792
  br i1 %15, label %24, label %16, !dbg !1793

16:                                               ; preds = %13
  tail call void @BtlChar_ClearFlag(ptr noundef %0, i32 noundef 14) #4, !dbg !1794
  br label %24, !dbg !1796

17:                                               ; preds = %2
  %18 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 34, i32 noundef 0) #4, !dbg !1797
  %19 = icmp eq i32 %18, 0, !dbg !1799
  br i1 %19, label %21, label %20, !dbg !1800

20:                                               ; preds = %17
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 11) #4, !dbg !1801
  br label %21, !dbg !1803

21:                                               ; preds = %20, %17
  %22 = tail call i32 @BtlDecide_Common(ptr noundef %0, i32 noundef 6) #4, !dbg !1804
  %23 = tail call i32 @BtlAct_GetQueued(ptr noundef %0) #4, !dbg !1805
    #dbg_value(i32 %23, !1758, !DIExpression(), !1806)
    #dbg_value(ptr %0, !1762, !DIExpression(), !1806)
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %23) #4, !dbg !1807
  br label %24, !dbg !1808

24:                                               ; preds = %16, %13, %3, %2, %21
  ret i32 undef, !dbg !1809
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_Action3E(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !1810 {
    #dbg_value(ptr %0, !1812, !DIExpression(), !1846)
    #dbg_value(i32 %1, !1813, !DIExpression(), !1846)
  switch i32 %1, label %58 [
    i32 0, label %3
    i32 1, label %4
    i32 2, label %32
  ], !dbg !1847

3:                                                ; preds = %2
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef 251, float noundef 0x3FC3333320000000) #4, !dbg !1849
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 14) #4, !dbg !1851
  tail call void @BtlChar_PlayVoice(ptr noundef %0, i32 noundef 5) #4, !dbg !1852
  br label %58, !dbg !1853

4:                                                ; preds = %2
  %5 = tail call i32 @BtlAnim_Advance(ptr noundef %0, i32 noundef 0) #4, !dbg !1854
  %6 = icmp eq i32 %5, 0, !dbg !1856
  br i1 %6, label %8, label %7, !dbg !1857

7:                                                ; preds = %4
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 15) #4, !dbg !1858
  br label %8, !dbg !1860

8:                                                ; preds = %7, %4
  %9 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 17) #4, !dbg !1861
  %10 = add nsw i32 %9, 4, !dbg !1862
    #dbg_value(i32 %10, !1816, !DIExpression(), !1863)
    #dbg_value(ptr %0, !1820, !DIExpression(), !1863)
  %11 = tail call float @BtlMoveParam_GetSpeed(ptr noundef %0, i32 noundef %10) #4, !dbg !1864
    #dbg_value(float %11, !1814, !DIExpression(), !1846)
  %12 = tail call float @BtlMoveParam_GetTurnRate(ptr noundef %0, i32 noundef 0) #4, !dbg !1865
    #dbg_value(float %12, !1821, !DIExpression(), !1866)
    #dbg_value(ptr %0, !1823, !DIExpression(), !1866)
  tail call void @BtlMove_TurnYaw(ptr noundef %0, i32 noundef 0, float noundef %12) #4, !dbg !1867
  tail call void @BtlMove_TurnPitch(ptr noundef %0, i32 noundef 2, float noundef 0x3FC41B2F40000000) #4, !dbg !1868
  tail call void @BtlMove_TurnModelYaw(ptr noundef %0, float noundef 0x3FE41B2F40000000, float noundef 0x3FD3333320000000) #4, !dbg !1869
  tail call void @BtlMove_SetDirection(ptr noundef %0, i32 noundef 3) #4, !dbg !1870
  tail call void @BtlMove_Advance(ptr noundef %0, float noundef %11, float noundef 1.000000e+04) #4, !dbg !1871
  tail call void @BtlMove_ApplyGravity(ptr noundef %0) #4, !dbg !1872
  %13 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 5) #4, !dbg !1873
  %14 = icmp eq i32 %13, 0, !dbg !1875
  br i1 %14, label %19, label %15, !dbg !1876

15:                                               ; preds = %8
  %16 = tail call i32 @BtlInput_IsHeld(ptr noundef %0, i32 noundef 240) #4, !dbg !1877
  %17 = icmp eq i32 %16, 0, !dbg !1878
  br i1 %17, label %18, label %19, !dbg !1879

18:                                               ; preds = %15
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 26) #4, !dbg !1880
  br label %19, !dbg !1882

19:                                               ; preds = %18, %15, %8
  %20 = tail call float @BtlOpp_GetYawFromFacing(ptr noundef %0) #4, !dbg !1883
  %21 = tail call float @Mathf_Cos(float noundef %20) #4, !dbg !1884
    #dbg_value(float %21, !1815, !DIExpression(), !1846)
  %22 = fcmp ogt float %21, 0.000000e+00, !dbg !1885
  br i1 %22, label %23, label %28, !dbg !1886

23:                                               ; preds = %19
  %24 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #4, !dbg !1887
  %25 = getelementptr inbounds nuw i8, ptr %24, i64 144, !dbg !1888
  %26 = load float, ptr %25, align 4, !dbg !1888
  %27 = fmul float %21, %26, !dbg !1889
    #dbg_value(float %27, !1824, !DIExpression(), !1890)
    #dbg_value(ptr %0, !1828, !DIExpression(), !1890)
  tail call void @BtlMove_SetLeanX(ptr noundef %0, float noundef %27) #4, !dbg !1891
  br label %28, !dbg !1892

28:                                               ; preds = %23, %19
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 202) #4, !dbg !1893
  tail call void @BtlMove_RequestOrbit(ptr noundef %0, float noundef 5.000000e+01, float noundef 1.000000e+02) #4, !dbg !1894
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 80) #4, !dbg !1895
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 81) #4, !dbg !1896
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 11) #4, !dbg !1897
  %29 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 17) #4, !dbg !1898
  %30 = icmp eq i32 %29, 0, !dbg !1900
  br i1 %30, label %58, label %31, !dbg !1901

31:                                               ; preds = %28
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 14) #4, !dbg !1902
  br label %58, !dbg !1904

32:                                               ; preds = %2
  %33 = tail call float @BtlAnim_GetProgress(ptr noundef %0) #4, !dbg !1905
  %34 = fcmp ogt float %33, 0x3FD9999980000000, !dbg !1907
  br i1 %34, label %35, label %39, !dbg !1908

35:                                               ; preds = %32
  %36 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 44, i32 noundef 1) #4, !dbg !1909
  %37 = icmp eq i32 %36, 0, !dbg !1910
  br i1 %37, label %39, label %38, !dbg !1911

38:                                               ; preds = %35
  tail call void @BtlAct_SetQueue(ptr noundef %0, i32 noundef 0, i32 noundef 62) #4, !dbg !1912
  br label %39, !dbg !1914

39:                                               ; preds = %38, %35, %32
  %40 = tail call i32 @BtlAnim_PassedRatio(ptr noundef %0, float noundef 0x3FE6666660000000) #4, !dbg !1915
  %41 = icmp eq i32 %40, 0, !dbg !1916
  br i1 %41, label %44, label %42, !dbg !1917

42:                                               ; preds = %39
  %43 = tail call i32 @BtlAct_GetQueued(ptr noundef %0) #4, !dbg !1918
    #dbg_value(i32 %43, !1829, !DIExpression(), !1919)
    #dbg_value(ptr %0, !1835, !DIExpression(), !1919)
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %43) #4, !dbg !1920
  br label %44, !dbg !1921

44:                                               ; preds = %42, %39
  %45 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 64, i32 noundef 1) #4, !dbg !1922
  %46 = icmp eq i32 %45, 0, !dbg !1924
  br i1 %46, label %48, label %47, !dbg !1925

47:                                               ; preds = %44
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 88) #4, !dbg !1926
  br label %48, !dbg !1928

48:                                               ; preds = %47, %44
  %49 = tail call i32 @BtlDecide_Attack(ptr noundef %0, i32 noundef 49152) #4, !dbg !1929
  %50 = icmp eq i32 %49, 0, !dbg !1930
  br i1 %50, label %53, label %51, !dbg !1931

51:                                               ; preds = %48
  %52 = tail call i32 @BtlAct_GetQueued(ptr noundef %0) #4, !dbg !1932
    #dbg_value(i32 %52, !1836, !DIExpression(), !1933)
    #dbg_value(ptr %0, !1840, !DIExpression(), !1933)
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %52) #4, !dbg !1934
  br label %53, !dbg !1935

53:                                               ; preds = %51, %48
  %54 = tail call i32 @BtlDecide_Common(ptr noundef %0, i32 noundef 6) #4, !dbg !1936
  %55 = icmp eq i32 %54, 0, !dbg !1937
  br i1 %55, label %58, label %56, !dbg !1938

56:                                               ; preds = %53
  %57 = tail call i32 @BtlAct_GetQueued(ptr noundef %0) #4, !dbg !1939
    #dbg_value(i32 %57, !1841, !DIExpression(), !1940)
    #dbg_value(ptr %0, !1845, !DIExpression(), !1940)
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %57) #4, !dbg !1941
  br label %58, !dbg !1942

58:                                               ; preds = %31, %28, %3, %2, %53, %56
  ret i32 undef, !dbg !1943
}

; Function Attrs: noimplicitfloat
declare !dbg !1944 dso_local float @BtlMoveParam_GetSpeed(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1947 dso_local float @BtlMoveParam_GetTurnRate(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1948 dso_local void @BtlMove_TurnPitch(ptr noundef, i32 noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1949 dso_local void @BtlMove_TurnModelYaw(ptr noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1950 dso_local void @BtlMove_Advance(ptr noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1951 dso_local i32 @BtlInput_IsHeld(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1952 dso_local void @BtlMove_SetLeanX(ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1955 dso_local void @BtlAct_SetQueue(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_Action3F(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !1958 {
    #dbg_value(ptr %0, !1960, !DIExpression(), !1974)
    #dbg_value(i32 %1, !1961, !DIExpression(), !1974)
  switch i32 %1, label %37 [
    i32 0, label %3
    i32 1, label %4
    i32 2, label %12
  ], !dbg !1975

3:                                                ; preds = %2
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef 252, float noundef 0x3FC3333320000000) #4, !dbg !1977
  tail call void @BtlChar_ClearFlag(ptr noundef %0, i32 noundef 14) #4, !dbg !1979
  tail call void @BtlChar_PlayVoice(ptr noundef %0, i32 noundef 5) #4, !dbg !1980
  br label %37, !dbg !1981

4:                                                ; preds = %2
  %5 = tail call i32 @BtlAnim_Advance(ptr noundef %0, i32 noundef 0) #4, !dbg !1983
  %6 = icmp eq i32 %5, 0, !dbg !1986
  br i1 %6, label %8, label %7, !dbg !1987

7:                                                ; preds = %4
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 17) #4, !dbg !1988
  br label %8, !dbg !1990

8:                                                ; preds = %7, %4
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef 2, i32 noundef 5, i32 noundef 7, float noundef 0.000000e+00, float noundef 0x3FEDA12F20000000) #4, !dbg !1991
  tail call void @BtlMove_ApplyGravity(ptr noundef %0) #4, !dbg !1992
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 213) #4, !dbg !1993
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 80) #4, !dbg !1994
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 81) #4, !dbg !1995
  %9 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 17) #4, !dbg !1996
  %10 = icmp eq i32 %9, 0, !dbg !1998
  br i1 %10, label %37, label %11, !dbg !1999

11:                                               ; preds = %8
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 14) #4, !dbg !2000
  br label %37, !dbg !2002

12:                                               ; preds = %2
  %13 = tail call float @BtlAnim_GetProgress(ptr noundef %0) #4, !dbg !2003
  %14 = fcmp ogt float %13, 0x3FD9999980000000, !dbg !2005
  br i1 %14, label %15, label %19, !dbg !2006

15:                                               ; preds = %12
  %16 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 44, i32 noundef 1) #4, !dbg !2007
  %17 = icmp eq i32 %16, 0, !dbg !2008
  br i1 %17, label %19, label %18, !dbg !2009

18:                                               ; preds = %15
  tail call void @BtlAct_SetQueue(ptr noundef %0, i32 noundef 0, i32 noundef 63) #4, !dbg !2010
  br label %19, !dbg !2012

19:                                               ; preds = %18, %15, %12
  %20 = tail call i32 @BtlAnim_PassedRatio(ptr noundef %0, float noundef 0x3FE6666660000000) #4, !dbg !2013
  %21 = icmp eq i32 %20, 0, !dbg !2014
  br i1 %21, label %24, label %22, !dbg !2015

22:                                               ; preds = %19
  %23 = tail call i32 @BtlAct_GetQueued(ptr noundef %0) #4, !dbg !2016
    #dbg_value(i32 %23, !1962, !DIExpression(), !2017)
    #dbg_value(ptr %0, !1968, !DIExpression(), !2017)
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %23) #4, !dbg !2018
  br label %24, !dbg !2019

24:                                               ; preds = %22, %19
  %25 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 64, i32 noundef 1) #4, !dbg !2020
  %26 = icmp eq i32 %25, 0, !dbg !2022
  br i1 %26, label %28, label %27, !dbg !2023

27:                                               ; preds = %24
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 89) #4, !dbg !2024
  br label %28, !dbg !2026

28:                                               ; preds = %27, %24
  %29 = tail call i32 @BtlDecide_Attack(ptr noundef %0, i32 noundef 393216) #4, !dbg !2027
  %30 = icmp eq i32 %29, 0, !dbg !2028
  br i1 %30, label %33, label %31, !dbg !2029

31:                                               ; preds = %28
  %32 = tail call i32 @BtlAct_GetQueued(ptr noundef %0) #4, !dbg !2030
    #dbg_value(i32 %32, !1969, !DIExpression(), !2031)
    #dbg_value(ptr %0, !1973, !DIExpression(), !2031)
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %32) #4, !dbg !2032
  br label %33, !dbg !2033

33:                                               ; preds = %31, %28
  %34 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 15) #4, !dbg !2034
  %35 = icmp eq i32 %34, 0, !dbg !2036
  br i1 %35, label %37, label %36, !dbg !2037

36:                                               ; preds = %33
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 11) #4, !dbg !2038
  br label %37, !dbg !2040

37:                                               ; preds = %11, %8, %3, %2, %33, %36
  ret i32 undef, !dbg !2041
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_Action40(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !2042 {
    #dbg_value(ptr %0, !2044, !DIExpression(), !2053)
    #dbg_value(i32 %1, !2045, !DIExpression(), !2053)
  switch i32 %1, label %20 [
    i32 0, label %3
    i32 1, label %4
    i32 2, label %12
  ], !dbg !2054

3:                                                ; preds = %2
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef 222, float noundef 0x3FC3333320000000) #4, !dbg !2056
  tail call void @BtlCharSnd_PlayCommon(ptr noundef %0, i32 noundef 31) #4, !dbg !2058
  br label %20, !dbg !2059

4:                                                ; preds = %2
  %5 = tail call i32 @BtlAnim_Advance(ptr noundef %0, i32 noundef 0) #4, !dbg !2061
  %6 = icmp eq i32 %5, 0, !dbg !2064
  br i1 %6, label %8, label %7, !dbg !2065

7:                                                ; preds = %4
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 11) #4, !dbg !2066
  br label %8, !dbg !2068

8:                                                ; preds = %7, %4
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef 6, i32 noundef 5, i32 noundef 3, float noundef 0.000000e+00, float noundef 0x3FEDA12F20000000) #4, !dbg !2069
  tail call void @BtlMove_ApplyGravity(ptr noundef %0) #4, !dbg !2070
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 213) #4, !dbg !2071
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 66) #4, !dbg !2072
  %9 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 17) #4, !dbg !2073
  %10 = icmp eq i32 %9, 0, !dbg !2075
  br i1 %10, label %20, label %11, !dbg !2076

11:                                               ; preds = %8
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 14) #4, !dbg !2077
  br label %20, !dbg !2079

12:                                               ; preds = %2
  %13 = tail call float @BtlAnim_GetProgress(ptr noundef %0) #4, !dbg !2080
  %14 = fcmp ogt float %13, 0x3FE3333320000000, !dbg !2081
  br i1 %14, label %15, label %20, !dbg !2082

15:                                               ; preds = %12
  %16 = tail call i32 @BtlAct_HasQueued(ptr noundef %0) #4, !dbg !2083
  %17 = icmp eq i32 %16, 0, !dbg !2084
  br i1 %17, label %20, label %18, !dbg !2085

18:                                               ; preds = %15
  %19 = tail call i32 @BtlAct_GetQueued(ptr noundef %0) #4, !dbg !2086
    #dbg_value(i32 %19, !2046, !DIExpression(), !2087)
    #dbg_value(ptr %0, !2052, !DIExpression(), !2087)
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %19) #4, !dbg !2088
  br label %20, !dbg !2089

20:                                               ; preds = %11, %8, %3, %2, %12, %15, %18
  ret i32 undef, !dbg !2090
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_Action41(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !2091 {
    #dbg_value(ptr %0, !2093, !DIExpression(), !2096)
    #dbg_value(i32 %1, !2094, !DIExpression(), !2096)
  switch i32 %1, label %42 [
    i32 0, label %3
    i32 1, label %21
    i32 2, label %33
  ], !dbg !2097

3:                                                ; preds = %2
  %4 = tail call i32 @BtlAct_GetPrev(ptr noundef %0) #4, !dbg !2099
  %5 = icmp eq i32 %4, 65, !dbg !2102
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 3468
  br i1 %5, label %7, label %10, !dbg !2103

7:                                                ; preds = %3
  %8 = load i32, ptr %6, align 4, !dbg !2104
  %9 = add nsw i32 %8, 403, !dbg !2105
  br label %11, !dbg !2103

10:                                               ; preds = %3
  store i32 0, ptr %6, align 4, !dbg !2106
  br label %11, !dbg !2108

11:                                               ; preds = %7, %10
  %12 = phi i32 [ %9, %7 ], [ 403, %10 ], !dbg !2104
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 3468, !dbg !2104
  tail call void @BtlAnim_Play(ptr noundef nonnull %0, i32 noundef %12, float noundef 0x3FC3333320000000) #4, !dbg !2109
  %14 = load i32, ptr %13, align 4, !dbg !2110
  %15 = add nsw i32 %14, 1, !dbg !2111
  %16 = srem i32 %15, 3, !dbg !2112
  store i32 %16, ptr %13, align 4, !dbg !2113
  tail call void @BtlCharSnd_PlayCommon(ptr noundef nonnull %0, i32 noundef 31) #4, !dbg !2114
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 1192, !dbg !2115
  %18 = load float, ptr %17, align 4, !dbg !2115
  %19 = fcmp olt float %18, 0.000000e+00, !dbg !2116
  %20 = select i1 %19, i32 17, i32 18, !dbg !2117
  tail call void @ChrCam_RequestCut(ptr noundef nonnull %0, i32 noundef 1, i32 noundef %20) #4, !dbg !2118
  br label %42, !dbg !2119

21:                                               ; preds = %2
  %22 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 14) #4, !dbg !2121
    #dbg_value(i32 poison, !2095, !DIExpression(), !2096)
  %23 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #4, !dbg !2123
  switch i32 %23, label %29 [
    i32 403, label %24
    i32 404, label %24
    i32 405, label %24
    i32 0, label %28
    i32 38, label %28
  ], !dbg !2124

24:                                               ; preds = %21, %21, %21
  %25 = icmp eq i32 %22, 0, !dbg !2121
  %26 = select i1 %25, i32 0, i32 38, !dbg !2125
    #dbg_value(i32 %26, !2095, !DIExpression(), !2096)
  %27 = tail call i32 @BtlAnim_AdvanceThen(ptr noundef %0, i32 noundef %26, float noundef 0x3FC3333320000000, i32 noundef 0) #4, !dbg !2126
  br label %29, !dbg !2128

28:                                               ; preds = %21, %21
  tail call void @BtlAnim_AdvanceLoop(ptr noundef %0, i32 noundef 0) #4, !dbg !2129
  br label %29, !dbg !2130

29:                                               ; preds = %21, %28, %24
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef 2, i32 noundef 5, i32 noundef 3, float noundef 0.000000e+00, float noundef 0x3FEDA12F20000000) #4, !dbg !2131
  tail call void @BtlMove_ApplyGravity(ptr noundef %0) #4, !dbg !2132
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 213) #4, !dbg !2133
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 78) #4, !dbg !2134
  %30 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 17) #4, !dbg !2135
  %31 = icmp eq i32 %30, 0, !dbg !2137
  br i1 %31, label %42, label %32, !dbg !2138

32:                                               ; preds = %29
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 14) #4, !dbg !2139
  br label %42, !dbg !2141

33:                                               ; preds = %2
  %34 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #4, !dbg !2142
  switch i32 %34, label %42 [
    i32 0, label %35
    i32 38, label %35
  ], !dbg !2145

35:                                               ; preds = %33, %33
  %36 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 181) #4, !dbg !2146
  %37 = icmp eq i32 %36, 0, !dbg !2149
  br i1 %37, label %38, label %41, !dbg !2150

38:                                               ; preds = %35
  %39 = tail call i32 @BtlOpp_GetSeenAction(ptr noundef %0) #4, !dbg !2151
  %40 = icmp eq i32 %39, 69, !dbg !2152
  br i1 %40, label %42, label %41, !dbg !2153

41:                                               ; preds = %38, %35
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 106) #4, !dbg !2154
  br label %42, !dbg !2156

42:                                               ; preds = %32, %29, %11, %2, %33, %41, %38
  ret i32 undef, !dbg !2157
}

; Function Attrs: noimplicitfloat
declare !dbg !2158 dso_local void @ChrCam_RequestCut(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2161 dso_local i32 @BtlOpp_GetSeenAction(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_Action42(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !2162 {
    #dbg_value(ptr %0, !2164, !DIExpression(), !2166)
    #dbg_value(i32 %1, !2165, !DIExpression(), !2166)
  switch i32 %1, label %23 [
    i32 0, label %3
    i32 1, label %9
    i32 3, label %21
  ], !dbg !2167

3:                                                ; preds = %2
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef 402, float noundef 0x3FC3333320000000) #4, !dbg !2169
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 14) #4, !dbg !2171
  %4 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #4, !dbg !2172
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 152, !dbg !2173
  store float 0.000000e+00, ptr %5, align 4, !dbg !2174
  %6 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #4, !dbg !2175
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 156, !dbg !2176
  store float 0.000000e+00, ptr %7, align 4, !dbg !2177
  %8 = tail call i32 @BtlMember_Damage(ptr noundef %0, i32 noundef 5000, i32 noundef 1067) #4, !dbg !2178
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 75) #4, !dbg !2179
  tail call void @BtlCharSnd_PlayCommon(ptr noundef %0, i32 noundef 36) #4, !dbg !2180
  tail call void @BtlChar_PlayVoice(ptr noundef %0, i32 noundef 6) #4, !dbg !2181
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 43) #4, !dbg !2182
  tail call void @BtlChar_Vibrate(ptr noundef %0, float noundef 0x3FE9999980000000, float noundef 0x3FD9999980000000) #4, !dbg !2183
  br label %23, !dbg !2184

9:                                                ; preds = %2
  tail call void @BtlAnim_SetDuration(ptr noundef %0, float noundef 0x3FEAAAAAA0000000) #4, !dbg !2186
  %10 = tail call i32 @BtlAnim_Advance(ptr noundef %0, i32 noundef 0) #4, !dbg !2188
  %11 = icmp eq i32 %10, 0, !dbg !2190
  br i1 %11, label %13, label %12, !dbg !2191

12:                                               ; preds = %9
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 11) #4, !dbg !2192
  br label %13, !dbg !2194

13:                                               ; preds = %12, %9
  %14 = tail call i32 @BtlAnim_PassedRatio(ptr noundef %0, float noundef 5.000000e-01) #4, !dbg !2195
  %15 = icmp eq i32 %14, 0, !dbg !2197
  br i1 %15, label %17, label %16, !dbg !2198

16:                                               ; preds = %13
  tail call void @BtlChar_ClearFlag(ptr noundef %0, i32 noundef 75) #4, !dbg !2199
  br label %17, !dbg !2201

17:                                               ; preds = %16, %13
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef 6, i32 noundef 6, i32 noundef 7, float noundef 0.000000e+00, float noundef 0x3FEDA12F20000000) #4, !dbg !2202
  tail call void @BtlMove_ApplyGravity(ptr noundef %0) #4, !dbg !2203
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 201) #4, !dbg !2204
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 213) #4, !dbg !2205
  %18 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 17) #4, !dbg !2206
  %19 = icmp eq i32 %18, 0, !dbg !2208
  br i1 %19, label %23, label %20, !dbg !2209

20:                                               ; preds = %17
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 14) #4, !dbg !2210
  br label %23, !dbg !2212

21:                                               ; preds = %2
  %22 = tail call i32 @BtlChar_ClearFlag(ptr noundef %0, i32 noundef 75) #4, !dbg !2213
  br label %23, !dbg !2216

23:                                               ; preds = %20, %17, %3, %2, %21
  %24 = phi i32 [ %22, %21 ], [ undef, %2 ], [ undef, %3 ], [ undef, %17 ], [ undef, %20 ]
  ret i32 %24, !dbg !2217
}

; Function Attrs: noimplicitfloat
declare !dbg !2218 dso_local i32 @BtlMember_Damage(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2219 dso_local void @BtlAnim_SetDuration(ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_Action43(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !2220 {
    #dbg_value(ptr %0, !2222, !DIExpression(), !2224)
    #dbg_value(i32 %1, !2223, !DIExpression(), !2224)
  switch i32 %1, label %16 [
    i32 0, label %3
    i32 1, label %8
  ], !dbg !2225

3:                                                ; preds = %2
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef 389, float noundef 0x3FC3333320000000) #4, !dbg !2227
  tail call void @BtlChar_PlayVoice(ptr noundef %0, i32 noundef 35) #4, !dbg !2229
  %4 = tail call ptr @BtlMember_GetActive(ptr noundef %0) #4, !dbg !2230
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 160, !dbg !2231
  %6 = load i32, ptr %5, align 4, !dbg !2232
  %7 = add nsw i32 %6, 1, !dbg !2233
  store i32 %7, ptr %5, align 4, !dbg !2234
  br label %16, !dbg !2235

8:                                                ; preds = %2
  %9 = tail call i32 @BtlAnim_Advance(ptr noundef %0, i32 noundef 0) #4, !dbg !2237
  %10 = icmp eq i32 %9, 0, !dbg !2240
  br i1 %10, label %12, label %11, !dbg !2241

11:                                               ; preds = %8
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 11) #4, !dbg !2242
  br label %12, !dbg !2244

12:                                               ; preds = %11, %8
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef 6, i32 noundef 5, i32 noundef 2, float noundef 0.000000e+00, float noundef 0x3FEDA12F20000000) #4, !dbg !2245
  tail call void @BtlMove_ApplyGravity(ptr noundef %0) #4, !dbg !2246
  %13 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 17) #4, !dbg !2247
  %14 = icmp eq i32 %13, 0, !dbg !2249
  br i1 %14, label %16, label %15, !dbg !2250

15:                                               ; preds = %12
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 14) #4, !dbg !2251
  br label %16, !dbg !2253

16:                                               ; preds = %3, %2, %12, %15
  ret i32 undef, !dbg !2254
}

; Function Attrs: noimplicitfloat
declare !dbg !2255 dso_local ptr @BtlMember_GetActive(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_PlaySubAnim(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !2267 {
    #dbg_value(ptr %0, !2269, !DIExpression(), !2273)
    #dbg_value(i32 %1, !2270, !DIExpression(), !2273)
  %3 = tail call ptr @BtlChar_GetObj(ptr noundef %0) #4, !dbg !2274
    #dbg_value(ptr addrspace(271) poison, !2271, !DIExpression(), !2273)
  tail call void @BtlAnim_PlaySub(ptr noundef %0, i32 noundef %1) #4, !dbg !2275
  %4 = tail call i32 @BtlObjAnim_QueryEvent(ptr noundef %3, i64 noundef 4, i32 noundef 1, i32 noundef 6) #4, !dbg !2276
  %5 = tail call i32 @BtlObjAnim_MaskToNode(i32 noundef %4) #4, !dbg !2277
  ret i32 %5, !dbg !2278
}

; Function Attrs: noimplicitfloat
declare !dbg !2279 dso_local ptr @BtlChar_GetObj(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2283 dso_local void @BtlAnim_PlaySub(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2284 dso_local i32 @BtlObjAnim_MaskToNode(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2285 dso_local i32 @BtlObjAnim_QueryEvent(ptr noundef, i64 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_KiBlastHandler(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !2290 {
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !2320
    #dbg_assign(i1 poison, !2294, !DIExpression(), !2320, ptr %3, !DIExpression(), !2321)
    #dbg_value(ptr %0, !2292, !DIExpression(), !2321)
    #dbg_value(i32 %1, !2293, !DIExpression(), !2321)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #5, !dbg !2322
  switch i32 %1, label %83 [
    i32 0, label %4
    i32 1, label %32
    i32 2, label %73
  ], !dbg !2323

4:                                                ; preds = %2
  %5 = tail call i32 @BtlAct_GetPrev(ptr noundef %0) #4, !dbg !2324
  %6 = icmp eq i32 %5, 174, !dbg !2326
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 3560
  br i1 %6, label %10, label %8, !dbg !2327

8:                                                ; preds = %4
  store i32 0, ptr %7, align 4, !dbg !2328
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 3560, !dbg !2330
  br label %14, !dbg !2332

10:                                               ; preds = %4
  %11 = load i32, ptr %7, align 4, !dbg !2330
  %12 = icmp eq i32 %11, 0, !dbg !2333
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 3560, !dbg !2330
  br i1 %12, label %14, label %16, !dbg !2332

14:                                               ; preds = %8, %10
  %15 = phi ptr [ %9, %8 ], [ %13, %10 ]
  tail call void @BtlAnim_Play(ptr noundef nonnull %0, i32 noundef 113, float noundef 0x3FB9999980000000) #4, !dbg !2334
  store i32 1, ptr %15, align 4, !dbg !2336
  br label %24, !dbg !2337

16:                                               ; preds = %10
  tail call void @BtlAnim_Play(ptr noundef nonnull %0, i32 noundef 114, float noundef 0x3FB9999980000000) #4, !dbg !2338
  %17 = tail call i32 @BtlChar_TestMemberUnk70(ptr noundef nonnull %0) #4, !dbg !2340
  %18 = icmp eq i32 %17, 0, !dbg !2342
  br i1 %18, label %19, label %24, !dbg !2343

19:                                               ; preds = %16
  %20 = tail call i32 @BtlParam_GetFlags(ptr noundef nonnull %0) #4, !dbg !2344
  %21 = and i32 %20, 256, !dbg !2345
  %22 = icmp eq i32 %21, 0, !dbg !2346
  br i1 %22, label %23, label %24, !dbg !2347

23:                                               ; preds = %19
  store i32 0, ptr %13, align 4, !dbg !2348
  br label %24, !dbg !2350

24:                                               ; preds = %16, %19, %23, %14
  %25 = tail call i32 @BtlKiBlast_GetKiCost(ptr noundef nonnull %0) #4, !dbg !2351
    #dbg_value(i32 %25, !2297, !DIExpression(), !2352)
    #dbg_value(ptr %0, !2301, !DIExpression(), !2352)
  %26 = tail call i32 @BtlMember_SpendKi(ptr noundef nonnull %0, i32 noundef %25, i32 noundef 0) #4, !dbg !2353
  tail call void @BtlChar_PlayVoice(ptr noundef nonnull %0, i32 noundef 12) #4, !dbg !2354
  %27 = tail call i32 @BtlKiBlast_GetHitsOf(ptr noundef nonnull %0, i32 noundef 0) #4, !dbg !2355
  %28 = getelementptr inbounds nuw i8, ptr %0, i64 3552, !dbg !2356
  %29 = load i32, ptr %28, align 4, !dbg !2357
  %30 = add nsw i32 %29, %27, !dbg !2358
  store i32 %30, ptr %28, align 4, !dbg !2359
  %31 = getelementptr inbounds nuw i8, ptr %0, i64 3556, !dbg !2360
  store i32 30, ptr %31, align 4, !dbg !2361
  br label %83, !dbg !2362

32:                                               ; preds = %2
  %33 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 14) #4, !dbg !2363
    #dbg_value(i32 poison, !2295, !DIExpression(), !2321)
  %34 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #4, !dbg !2364
  switch i32 %34, label %49 [
    i32 113, label %35
    i32 114, label %35
    i32 0, label %43
    i32 38, label %43
  ], !dbg !2365

35:                                               ; preds = %32, %32
  %36 = icmp eq i32 %33, 0, !dbg !2363
  %37 = select i1 %36, i32 0, i32 38, !dbg !2366
    #dbg_value(i32 %37, !2295, !DIExpression(), !2321)
  %38 = tail call i32 @BtlAnim_AdvanceThen(ptr noundef %0, i32 noundef %37, float noundef 0x3FC9999980000000, i32 noundef 0) #4, !dbg !2367
  %39 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #4, !dbg !2368
  %40 = add nsw i32 %39, 4, !dbg !2369
    #dbg_value(i32 %40, !2302, !DIExpression(), !2370)
  %41 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #4, !dbg !2371
  %42 = add nsw i32 %41, 2, !dbg !2372
    #dbg_value(i32 %42, !2307, !DIExpression(), !2370)
    #dbg_value(ptr %0, !2308, !DIExpression(), !2370)
  tail call void @BtlAct_SetPitchMotion(ptr noundef %0, i32 noundef %42, i32 noundef %40, i32 noundef 1) #4, !dbg !2373
  br label %49, !dbg !2374

43:                                               ; preds = %32, %32
  %44 = tail call i32 @BtlAnim_Advance(ptr noundef %0, i32 noundef 1) #4, !dbg !2375
  %45 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 52) #4, !dbg !2376
  %46 = icmp eq i32 %45, 0, !dbg !2378
  br i1 %46, label %47, label %48, !dbg !2379

47:                                               ; preds = %43
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 11) #4, !dbg !2380
  br label %48, !dbg !2382

48:                                               ; preds = %47, %43
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 135) #4, !dbg !2383
  br label %49, !dbg !2384

49:                                               ; preds = %32, %48, %35
    #dbg_value(float 0.000000e+00, !2296, !DIExpression(), !2321)
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef 2, i32 noundef 5, i32 noundef 7, float noundef 0.000000e+00, float noundef 0x3FEDA12F20000000) #4, !dbg !2385
  tail call void @BtlMove_ApplyGravity(ptr noundef %0) #4, !dbg !2386
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 213) #4, !dbg !2387
  %50 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 17) #4, !dbg !2388
  %51 = icmp eq i32 %50, 0, !dbg !2390
  br i1 %51, label %53, label %52, !dbg !2391

52:                                               ; preds = %49
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 14) #4, !dbg !2392
  br label %53, !dbg !2394

53:                                               ; preds = %52, %49
  %54 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 5) #4, !dbg !2395
  %55 = icmp eq i32 %54, 0, !dbg !2397
  %56 = getelementptr inbounds nuw i8, ptr %0, i64 3536, !dbg !2398
  br i1 %55, label %61, label %57, !dbg !2399

57:                                               ; preds = %53
  %58 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !2400
  %59 = load i32, ptr %58, align 4, !dbg !2400
  call void @BtlCharApi_GetNodePos(i32 noundef %59, i32 noundef 17, ptr noundef nonnull %3) #4, !dbg !2402
  %60 = load i32, ptr %58, align 4, !dbg !2403
  call void @BtlCharApi_CalcAimDir(i32 noundef %60, i32 noundef 17, ptr noundef nonnull %3, ptr noundef nonnull %56, float noundef 0xBFE41B2F40000000, float noundef 0x3FE41B2F40000000) #4, !dbg !2404
  br label %83, !dbg !2405

61:                                               ; preds = %53
  %62 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #4, !dbg !2406
  %63 = getelementptr inbounds nuw i8, ptr %62, i64 148, !dbg !2408
  %64 = load float, ptr %63, align 4, !dbg !2408
  %65 = tail call float @Mathf_Sin(float noundef %64) #4, !dbg !2409
  store float %65, ptr %56, align 4, !dbg !2410
  %66 = getelementptr inbounds nuw i8, ptr %0, i64 3540, !dbg !2411
  store float 0.000000e+00, ptr %66, align 4, !dbg !2412
  %67 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #4, !dbg !2413
  %68 = getelementptr inbounds nuw i8, ptr %67, i64 148, !dbg !2414
  %69 = load float, ptr %68, align 4, !dbg !2414
  %70 = tail call float @Mathf_Cos(float noundef %69) #4, !dbg !2415
  %71 = getelementptr inbounds nuw i8, ptr %0, i64 3544, !dbg !2416
  store float %70, ptr %71, align 4, !dbg !2417
  %72 = getelementptr inbounds nuw i8, ptr %0, i64 3548, !dbg !2418
  store float 0.000000e+00, ptr %72, align 4, !dbg !2419
  br label %83

73:                                               ; preds = %2
  %74 = tail call i32 @BtlDecide_Attack(ptr noundef %0, i32 noundef 12) #4, !dbg !2420
  %75 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #4, !dbg !2421
  switch i32 %75, label %83 [
    i32 113, label %76
    i32 114, label %76
    i32 0, label %81
    i32 38, label %81
  ], !dbg !2422

76:                                               ; preds = %73, %73
  %77 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 49) #4, !dbg !2423
  %78 = icmp eq i32 %77, 0, !dbg !2424
  br i1 %78, label %83, label %79, !dbg !2425

79:                                               ; preds = %76
  %80 = tail call i32 @BtlAct_GetQueued(ptr noundef %0) #4, !dbg !2426
    #dbg_value(i32 %80, !2309, !DIExpression(), !2427)
    #dbg_value(ptr %0, !2316, !DIExpression(), !2427)
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %80) #4, !dbg !2428
  br label %83, !dbg !2429

81:                                               ; preds = %73, %73
  tail call void @BtlDecide_Main(ptr noundef %0, i32 noundef 531690) #4, !dbg !2430
  %82 = tail call i32 @BtlAct_GetQueued(ptr noundef %0) #4, !dbg !2431
    #dbg_value(i32 %82, !2317, !DIExpression(), !2432)
    #dbg_value(ptr %0, !2319, !DIExpression(), !2432)
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %82) #4, !dbg !2433
  br label %83, !dbg !2434

83:                                               ; preds = %61, %57, %24, %2, %81, %73, %79, %76
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #5, !dbg !2435
  ret i32 undef, !dbg !2436
}

; Function Attrs: noimplicitfloat
declare !dbg !2437 dso_local i32 @BtlChar_TestMemberUnk70(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2438 dso_local i32 @BtlKiBlast_GetKiCost(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2439 dso_local i32 @BtlMember_SpendKi(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2440 dso_local i32 @BtlKiBlast_GetHitsOf(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2441 dso_local void @BtlAct_SetPitchMotion(ptr noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2444 dso_local void @BtlCharApi_GetNodePos(i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2447 dso_local void @BtlCharApi_CalcAimDir(i32 noundef, i32 noundef, ptr noundef, ptr noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_ChargedKiBlastHandler(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !2450 {
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !2472
    #dbg_assign(i1 poison, !2454, !DIExpression(), !2472, ptr %3, !DIExpression(), !2473)
    #dbg_value(ptr %0, !2452, !DIExpression(), !2473)
    #dbg_value(i32 %1, !2453, !DIExpression(), !2473)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #5, !dbg !2474
  switch i32 %1, label %76 [
    i32 0, label %4
    i32 1, label %13
    i32 2, label %69
  ], !dbg !2475

4:                                                ; preds = %2
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef 123, float noundef 0x3FC3333320000000) #4, !dbg !2477
    #dbg_value(ptr %0, !2269, !DIExpression(), !2479)
    #dbg_value(i32 125, !2270, !DIExpression(), !2479)
  %5 = tail call ptr @BtlChar_GetObj(ptr noundef %0) #4, !dbg !2481
    #dbg_value(ptr addrspace(271) poison, !2271, !DIExpression(), !2479)
  tail call void @BtlAnim_PlaySub(ptr noundef %0, i32 noundef 125) #4, !dbg !2482
  %6 = tail call i32 @BtlObjAnim_QueryEvent(ptr noundef %5, i64 noundef 4, i32 noundef 1, i32 noundef 6) #4, !dbg !2483
  %7 = tail call i32 @BtlObjAnim_MaskToNode(i32 noundef %6) #4, !dbg !2484
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 3568, !dbg !2485
  store i32 %7, ptr %8, align 4, !dbg !2486
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 23) #4, !dbg !2487
  tail call void @BtlCharSnd_PlayCommon(ptr noundef %0, i32 noundef 46) #4, !dbg !2488
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 3552, !dbg !2489
  %10 = load i32, ptr %9, align 4, !dbg !2490
  %11 = add nsw i32 %10, 1, !dbg !2491
  store i32 %11, ptr %9, align 4, !dbg !2492
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 3556, !dbg !2493
  store i32 30, ptr %12, align 4, !dbg !2494
  br label %76, !dbg !2495

13:                                               ; preds = %2
  %14 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #4, !dbg !2496
  switch i32 %14, label %38 [
    i32 123, label %15
    i32 124, label %17
    i32 125, label %21
  ], !dbg !2497

15:                                               ; preds = %13
  %16 = tail call i32 @BtlAnim_AdvanceThen(ptr noundef %0, i32 noundef 124, float noundef 0.000000e+00, i32 noundef 0) #4, !dbg !2498
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 142) #4, !dbg !2499
  br label %38, !dbg !2500

17:                                               ; preds = %13
  %18 = tail call i32 @BtlAnim_AdvanceThen(ptr noundef %0, i32 noundef 125, float noundef 0.000000e+00, i32 noundef 0) #4, !dbg !2501
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 142) #4, !dbg !2502
  %19 = tail call float @BtlAnim_GetProgress(ptr noundef %0) #4, !dbg !2503
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 3564, !dbg !2504
  store float %19, ptr %20, align 4, !dbg !2505
  br label %38, !dbg !2506

21:                                               ; preds = %13
  %22 = tail call i32 @BtlAnim_Advance(ptr noundef %0, i32 noundef 0) #4, !dbg !2507
  %23 = icmp eq i32 %22, 0, !dbg !2509
  br i1 %23, label %25, label %24, !dbg !2510

24:                                               ; preds = %21
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 11) #4, !dbg !2511
  br label %25, !dbg !2513

25:                                               ; preds = %24, %21
  %26 = tail call float @BtlAnim_GetFrame(ptr noundef %0) #4, !dbg !2514
    #dbg_value(float %26, !2455, !DIExpression(), !2473)
  %27 = tail call ptr @BtlChar_GetObj(ptr noundef %0) #4, !dbg !2515
    #dbg_value(ptr %27, !2457, !DIExpression(), !2516)
  %28 = tail call i32 @BtlObjAnim_QueryEvent(ptr noundef %27, i64 noundef 4, i32 noundef 0, i32 noundef 0) #4, !dbg !2517
  %29 = sitofp i32 %28 to float, !dbg !2518
  %30 = fcmp olt float %26, %29, !dbg !2519
  br i1 %30, label %31, label %32, !dbg !2520

31:                                               ; preds = %25
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 142) #4, !dbg !2521
  br label %32, !dbg !2523

32:                                               ; preds = %31, %25
  %33 = tail call i32 @BtlAnim_IsNew(ptr noundef %0) #4, !dbg !2524
  %34 = icmp eq i32 %33, 0, !dbg !2525
  br i1 %34, label %38, label %35, !dbg !2526

35:                                               ; preds = %32
  %36 = tail call i32 @BtlKiBlast_GetKiCost(ptr noundef %0) #4, !dbg !2527
    #dbg_value(i32 %36, !2463, !DIExpression(), !2528)
    #dbg_value(ptr %0, !2467, !DIExpression(), !2528)
  %37 = tail call i32 @BtlMember_SpendKi(ptr noundef %0, i32 noundef %36, i32 noundef 0) #4, !dbg !2529
  tail call void @BtlChar_PlayVoice(ptr noundef %0, i32 noundef 37) #4, !dbg !2530
  br label %38, !dbg !2531

38:                                               ; preds = %32, %35, %13, %17, %15
    #dbg_value(float 0.000000e+00, !2456, !DIExpression(), !2473)
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef 2, i32 noundef 5, i32 noundef 7, float noundef 0.000000e+00, float noundef 0x3FEDA12F20000000) #4, !dbg !2532
  tail call void @BtlMove_ApplyGravity(ptr noundef %0) #4, !dbg !2533
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 213) #4, !dbg !2534
  %39 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 17) #4, !dbg !2535
  %40 = icmp eq i32 %39, 0, !dbg !2537
  br i1 %40, label %42, label %41, !dbg !2538

41:                                               ; preds = %38
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 14) #4, !dbg !2539
  br label %42, !dbg !2541

42:                                               ; preds = %41, %38
  %43 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #4, !dbg !2542
  %44 = add nsw i32 %43, 6, !dbg !2543
    #dbg_value(i32 %44, !2468, !DIExpression(), !2544)
  %45 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #4, !dbg !2545
  %46 = add nsw i32 %45, 3, !dbg !2546
    #dbg_value(i32 %46, !2470, !DIExpression(), !2544)
    #dbg_value(ptr %0, !2471, !DIExpression(), !2544)
  tail call void @BtlAct_SetPitchMotion(ptr noundef %0, i32 noundef %46, i32 noundef %44, i32 noundef 1) #4, !dbg !2547
  %47 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 5) #4, !dbg !2548
  %48 = icmp eq i32 %47, 0, !dbg !2550
  br i1 %48, label %56, label %49, !dbg !2551

49:                                               ; preds = %42
  %50 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !2552
  %51 = load i32, ptr %50, align 4, !dbg !2552
  call void @BtlCharApi_GetNodePos(i32 noundef %51, i32 noundef 17, ptr noundef nonnull %3) #4, !dbg !2554
  %52 = load i32, ptr %50, align 4, !dbg !2555
  %53 = getelementptr inbounds nuw i8, ptr %0, i64 3568, !dbg !2556
  %54 = load i32, ptr %53, align 4, !dbg !2556
  %55 = getelementptr inbounds nuw i8, ptr %0, i64 3536, !dbg !2557
  call void @BtlCharApi_CalcAimDir(i32 noundef %52, i32 noundef %54, ptr noundef nonnull %3, ptr noundef nonnull %55, float noundef 0xBFE41B2F40000000, float noundef 0x3FE41B2F40000000) #4, !dbg !2558
  br label %76, !dbg !2559

56:                                               ; preds = %42
  %57 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #4, !dbg !2560
  %58 = getelementptr inbounds nuw i8, ptr %57, i64 148, !dbg !2562
  %59 = load float, ptr %58, align 4, !dbg !2562
  %60 = tail call float @Mathf_Sin(float noundef %59) #4, !dbg !2563
  %61 = getelementptr inbounds nuw i8, ptr %0, i64 3536, !dbg !2564
  store float %60, ptr %61, align 4, !dbg !2565
  %62 = getelementptr inbounds nuw i8, ptr %0, i64 3540, !dbg !2566
  store float 0.000000e+00, ptr %62, align 4, !dbg !2567
  %63 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #4, !dbg !2568
  %64 = getelementptr inbounds nuw i8, ptr %63, i64 148, !dbg !2569
  %65 = load float, ptr %64, align 4, !dbg !2569
  %66 = tail call float @Mathf_Cos(float noundef %65) #4, !dbg !2570
  %67 = getelementptr inbounds nuw i8, ptr %0, i64 3544, !dbg !2571
  store float %66, ptr %67, align 4, !dbg !2572
  %68 = getelementptr inbounds nuw i8, ptr %0, i64 3548, !dbg !2573
  store float 0.000000e+00, ptr %68, align 4, !dbg !2574
  br label %76

69:                                               ; preds = %2
  %70 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #4, !dbg !2575
  %71 = icmp eq i32 %70, 124, !dbg !2579
  br i1 %71, label %72, label %76, !dbg !2580

72:                                               ; preds = %69
  %73 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 91, i32 noundef 1) #4, !dbg !2581
  %74 = icmp eq i32 %73, 0, !dbg !2584
  br i1 %74, label %76, label %75, !dbg !2585

75:                                               ; preds = %72
  tail call void @BtlAnim_Request(ptr noundef %0, i32 noundef 125, float noundef 0.000000e+00) #4, !dbg !2586
  br label %76, !dbg !2588

76:                                               ; preds = %56, %49, %4, %2, %69, %75, %72
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #5, !dbg !2589
  ret i32 undef, !dbg !2590
}

; Function Attrs: noimplicitfloat
declare !dbg !2591 dso_local float @BtlAnim_GetFrame(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_DashKiBlastHandler(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !2592 {
    #dbg_value(ptr %0, !2594, !DIExpression(), !2653)
    #dbg_value(i32 %1, !2595, !DIExpression(), !2653)
  switch i32 %1, label %99 [
    i32 0, label %3
    i32 1, label %26
    i32 2, label %86
  ], !dbg !2654

3:                                                ; preds = %2
    #dbg_value(i32 0, !2596, !DIExpression(), !2653)
  %4 = tail call float @BtlAct_GetFacingRelCam(ptr noundef %0) #4, !dbg !2655
  %5 = tail call i32 @BtlUtil_AngleToSector(float noundef %4) #4, !dbg !2656
  switch i32 %5, label %16 [
    i32 0, label %6
    i32 2, label %13
    i32 1, label %14
    i32 3, label %15
  ], !dbg !2657

6:                                                ; preds = %3
    #dbg_value(i32 119, !2596, !DIExpression(), !2653)
  %7 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 5) #4, !dbg !2658
  %8 = icmp eq i32 %7, 0, !dbg !2661
  br i1 %8, label %16, label %9, !dbg !2662

9:                                                ; preds = %6
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 976, !dbg !2663
  %11 = load i32, ptr %10, align 4, !dbg !2665
  %12 = or i32 %11, 1, !dbg !2666
  store i32 %12, ptr %10, align 4, !dbg !2667
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 14) #4, !dbg !2668
  br label %16, !dbg !2669

13:                                               ; preds = %3
    #dbg_value(i32 120, !2596, !DIExpression(), !2653)
  br label %16, !dbg !2670

14:                                               ; preds = %3
    #dbg_value(i32 119, !2596, !DIExpression(), !2653)
  br label %16, !dbg !2671

15:                                               ; preds = %3
    #dbg_value(i32 121, !2596, !DIExpression(), !2653)
  br label %16, !dbg !2672

16:                                               ; preds = %6, %9, %3, %15, %14, %13
  %17 = phi i32 [ 0, %3 ], [ 119, %9 ], [ 119, %6 ], [ 120, %13 ], [ 119, %14 ], [ 121, %15 ], !dbg !2673
    #dbg_value(i32 %17, !2596, !DIExpression(), !2653)
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef %17, float noundef 0x3FC3333320000000) #4, !dbg !2674
  %18 = tail call i32 @BtlKiBlast_GetKiCost(ptr noundef %0) #4, !dbg !2675
    #dbg_value(i32 %18, !2604, !DIExpression(), !2676)
    #dbg_value(ptr %0, !2608, !DIExpression(), !2676)
  %19 = tail call i32 @BtlMember_SpendKi(ptr noundef %0, i32 noundef %18, i32 noundef 0) #4, !dbg !2677
  tail call void @BtlChar_PlayVoice(ptr noundef %0, i32 noundef 12) #4, !dbg !2678
  %20 = tail call ptr @BtlChar_GetObj(ptr noundef %0) #4, !dbg !2679
    #dbg_value(ptr %20, !2609, !DIExpression(), !2680)
  %21 = tail call i32 @BtlObjAnim_QueryEvent(ptr noundef %20, i64 noundef 4, i32 noundef 0, i32 noundef 3) #4, !dbg !2681
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 3552, !dbg !2682
  %23 = load i32, ptr %22, align 4, !dbg !2683
  %24 = add nsw i32 %23, %21, !dbg !2684
  store i32 %24, ptr %22, align 4, !dbg !2685
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 3556, !dbg !2686
  store i32 30, ptr %25, align 4, !dbg !2687
  br label %99, !dbg !2688

26:                                               ; preds = %2
  %27 = tail call i32 @BtlAnim_Advance(ptr noundef %0, i32 noundef 0) #4, !dbg !2689
  %28 = icmp eq i32 %27, 0, !dbg !2691
  br i1 %28, label %30, label %29, !dbg !2692

29:                                               ; preds = %26
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 15) #4, !dbg !2693
  br label %30, !dbg !2695

30:                                               ; preds = %29, %26
  %31 = getelementptr inbounds nuw i8, ptr %0, i64 3536, !dbg !2696
  %32 = addrspacecast ptr %31 to ptr addrspace(271), !dbg !2697
    #dbg_value(ptr addrspace(271) %32, !2597, !DIExpression(), !2653)
  %33 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #4, !dbg !2698
  %34 = getelementptr inbounds nuw i8, ptr %33, i64 128, !dbg !2699
    #dbg_value(ptr %34, !2611, !DIExpression(), !2700)
    #dbg_value(ptr addrspace(271) %32, !2615, !DIExpression(), !2700)
  tail call void @Vec4_Copy(ptr noundef nonnull %31, ptr noundef nonnull %34) #4, !dbg !2701
  %35 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #4, !dbg !2702
  switch i32 %35, label %46 [
    i32 121, label %41
    i32 120, label %36
  ], !dbg !2703

36:                                               ; preds = %30
  %37 = load float, ptr addrspace(271) %32, align 4, !dbg !2704
  %38 = fneg float %37, !dbg !2706
    #dbg_value(float %38, !2602, !DIExpression(), !2653)
  %39 = getelementptr inbounds nuw i8, ptr %0, i64 3544, !dbg !2707
  %40 = load float, ptr %39, align 4, !dbg !2708
    #dbg_value(float %40, !2603, !DIExpression(), !2653)
  store float %38, ptr %39, align 4, !dbg !2709
  store float %40, ptr addrspace(271) %32, align 4, !dbg !2710
  br label %46, !dbg !2711

41:                                               ; preds = %30
  %42 = getelementptr inbounds nuw i8, ptr %0, i64 3544, !dbg !2712
  %43 = load float, ptr %42, align 4, !dbg !2712
  %44 = fneg float %43, !dbg !2713
    #dbg_value(float %44, !2602, !DIExpression(), !2653)
  %45 = load float, ptr addrspace(271) %32, align 4, !dbg !2714
    #dbg_value(float %45, !2603, !DIExpression(), !2653)
  store float %44, ptr addrspace(271) %32, align 4, !dbg !2715
  store float %45, ptr %42, align 4, !dbg !2716
  br label %46, !dbg !2717

46:                                               ; preds = %30, %41, %36
  %47 = getelementptr inbounds nuw i8, ptr %0, i64 976, !dbg !2718
  %48 = load i32, ptr %47, align 4, !dbg !2719
  %49 = and i32 %48, 1, !dbg !2720
  %50 = icmp eq i32 %49, 0, !dbg !2721
  br i1 %50, label %66, label %51, !dbg !2722

51:                                               ; preds = %46
  %52 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 5) #4, !dbg !2723
  %53 = icmp eq i32 %52, 0, !dbg !2724
  br i1 %53, label %66, label %54, !dbg !2725

54:                                               ; preds = %51
    #dbg_value(float 0x3FC41B2F40000000, !2600, !DIExpression(), !2653)
  %55 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 17) #4, !dbg !2726
  %56 = add nsw i32 %55, 4, !dbg !2727
    #dbg_value(i32 %56, !2616, !DIExpression(), !2728)
    #dbg_value(ptr %0, !2620, !DIExpression(), !2728)
  %57 = tail call float @BtlMoveParam_GetSpeed(ptr noundef nonnull %0, i32 noundef %56) #4, !dbg !2729
    #dbg_value(float %57, !2599, !DIExpression(), !2653)
    #dbg_value(float 0x3FEE28C6E0000000, !2601, !DIExpression(), !2653)
  %58 = getelementptr inbounds nuw i8, ptr %0, i64 2404, !dbg !2730
  %59 = load i32, ptr %58, align 4, !dbg !2730
  %60 = icmp eq i32 %59, 0, !dbg !2732
  %61 = select i1 %60, float 0x400921FB40000000, float 0x3FC41B2F40000000, !dbg !2733
    #dbg_value(float %61, !2600, !DIExpression(), !2653)
    #dbg_value(float 0x3FEE28C6E0000000, !2621, !DIExpression(), !2734)
    #dbg_value(float 0.000000e+00, !2623, !DIExpression(), !2734)
    #dbg_value(float 1.000000e+00, !2625, !DIExpression(), !2735)
  %62 = tail call float @BtlOpp_GetGapXZ(ptr noundef nonnull %0) #4, !dbg !2736
  %63 = fmul float %62, 0x3F847AE140000000, !dbg !2737
    #dbg_value(float %63, !2627, !DIExpression(), !2735)
  %64 = tail call float @BtlUtil_MinF(float noundef %63, float noundef 1.000000e+00) #4, !dbg !2738
  %65 = fmul float %64, 0x3FEE28C6E0000000, !dbg !2739
    #dbg_value(float %65, !2624, !DIExpression(), !2734)
    #dbg_value(float 0.000000e+00, !2628, !DIExpression(), !2734)
    #dbg_value(float %61, !2629, !DIExpression(), !2734)
    #dbg_value(float %57, !2630, !DIExpression(), !2734)
    #dbg_value(ptr %0, !2631, !DIExpression(), !2734)
  tail call void @BtlMove_SteerAtOpponent(ptr noundef nonnull %0, float noundef %57, float noundef %61, float noundef 0.000000e+00, float noundef %65, float noundef 0.000000e+00, float noundef 0x3FEE28C6E0000000) #4, !dbg !2740
  tail call void @BtlMove_TurnModelYaw(ptr noundef nonnull %0, float noundef 0x3FE41B2F40000000, float noundef 5.000000e-01) #4, !dbg !2741
  tail call void @BtlMove_SetDirection(ptr noundef nonnull %0, i32 noundef 3) #4, !dbg !2742
  tail call void @BtlMove_Advance(ptr noundef nonnull %0, float noundef %57, float noundef 0x3FFDA12F20000000) #4, !dbg !2743
  br label %71, !dbg !2744

66:                                               ; preds = %51, %46
  %67 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 17) #4, !dbg !2745
  %68 = add nsw i32 %67, 4, !dbg !2746
    #dbg_value(i32 %68, !2632, !DIExpression(), !2747)
    #dbg_value(ptr %0, !2635, !DIExpression(), !2747)
  %69 = tail call float @BtlMoveParam_GetSpeed(ptr noundef nonnull %0, i32 noundef %68) #4, !dbg !2748
    #dbg_value(float %69, !2599, !DIExpression(), !2653)
  %70 = tail call float @BtlMoveParam_GetTurnRate(ptr noundef nonnull %0, i32 noundef 0) #4, !dbg !2749
    #dbg_value(float %70, !2636, !DIExpression(), !2750)
    #dbg_value(ptr %0, !2638, !DIExpression(), !2750)
  tail call void @BtlMove_TurnYaw(ptr noundef nonnull %0, i32 noundef 0, float noundef %70) #4, !dbg !2751
  tail call void @BtlMove_TurnPitch(ptr noundef nonnull %0, i32 noundef 5, float noundef 0x3FC41B2F40000000) #4, !dbg !2752
  tail call void @BtlMove_TurnModelYaw(ptr noundef nonnull %0, float noundef 0x3FE41B2F40000000, float noundef 0x3FD3333320000000) #4, !dbg !2753
  tail call void @BtlMove_SetDirection(ptr noundef nonnull %0, i32 noundef 3) #4, !dbg !2754
  tail call void @BtlMove_Advance(ptr noundef nonnull %0, float noundef %69, float noundef 1.000000e+04) #4, !dbg !2755
  br label %71

71:                                               ; preds = %66, %54
  tail call void @BtlMove_ApplyGravity(ptr noundef nonnull %0) #4, !dbg !2756
  tail call void @BtlMove_RequestOrbit(ptr noundef nonnull %0, float noundef 2.000000e+01, float noundef 5.000000e+01) #4, !dbg !2757
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 202) #4, !dbg !2758
  tail call void @BtlChar_SetFxBit(ptr noundef nonnull %0, i32 noundef 11) #4, !dbg !2759
  %72 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 17) #4, !dbg !2760
  %73 = icmp eq i32 %72, 0, !dbg !2762
  br i1 %73, label %75, label %74, !dbg !2763

74:                                               ; preds = %71
  tail call void @BtlChar_SetHeldFlag(ptr noundef nonnull %0, i32 noundef 14) #4, !dbg !2764
  br label %75, !dbg !2766

75:                                               ; preds = %74, %71
  %76 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 5) #4, !dbg !2767
  %77 = icmp eq i32 %76, 0, !dbg !2768
  br i1 %77, label %99, label %78, !dbg !2769

78:                                               ; preds = %75
  %79 = load i32, ptr %47, align 4, !dbg !2770
  %80 = and i32 %79, 1, !dbg !2771
  %81 = icmp eq i32 %80, 0, !dbg !2772
  br i1 %81, label %99, label %82, !dbg !2773

82:                                               ; preds = %78
  %83 = tail call ptr @BtlChar_GetPos(ptr noundef nonnull %0) #4, !dbg !2774
  %84 = getelementptr inbounds nuw i8, ptr %83, i64 144, !dbg !2775
  %85 = load float, ptr %84, align 4, !dbg !2776
    #dbg_value(float %85, !2639, !DIExpression(), !2777)
    #dbg_value(ptr %0, !2643, !DIExpression(), !2777)
  tail call void @BtlMove_SetLeanX(ptr noundef nonnull %0, float noundef %85) #4, !dbg !2778
  br label %99, !dbg !2779

86:                                               ; preds = %2
  %87 = tail call float @BtlAnim_GetProgress(ptr noundef %0) #4, !dbg !2780
  %88 = fcmp ogt float %87, 5.000000e-01, !dbg !2781
  br i1 %88, label %89, label %99, !dbg !2782

89:                                               ; preds = %86
  %90 = tail call i32 @BtlDecide_Attack(ptr noundef %0, i32 noundef 49152) #4, !dbg !2783
  %91 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 44, i32 noundef 1) #4, !dbg !2784
  %92 = icmp eq i32 %91, 0, !dbg !2786
  br i1 %92, label %94, label %93, !dbg !2787

93:                                               ; preds = %89
  tail call void @BtlAct_SetQueue(ptr noundef %0, i32 noundef 0, i32 noundef 62) #4, !dbg !2788
  br label %94, !dbg !2790

94:                                               ; preds = %93, %89
  %95 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 49) #4, !dbg !2791
  %96 = icmp eq i32 %95, 0, !dbg !2792
  br i1 %96, label %99, label %97, !dbg !2793

97:                                               ; preds = %94
  %98 = tail call i32 @BtlAct_GetQueued(ptr noundef %0) #4, !dbg !2794
    #dbg_value(i32 %98, !2644, !DIExpression(), !2795)
    #dbg_value(ptr %0, !2652, !DIExpression(), !2795)
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %98) #4, !dbg !2796
  br label %99, !dbg !2797

99:                                               ; preds = %82, %78, %75, %16, %2, %86, %97, %94
  ret i32 undef, !dbg !2798
}

; Function Attrs: noimplicitfloat
declare !dbg !2799 dso_local i32 @BtlUtil_AngleToSector(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2802 dso_local float @BtlAct_GetFacingRelCam(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2803 dso_local void @Vec4_Copy(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2806 dso_local float @BtlOpp_GetGapXZ(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2807 dso_local float @BtlUtil_MinF(float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2810 dso_local void @BtlMove_SteerAtOpponent(ptr noundef, float noundef, float noundef, float noundef, float noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_DashChargedKiBlastHandler(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !2813 {
    #dbg_value(ptr %0, !2815, !DIExpression(), !2884)
    #dbg_value(i32 %1, !2816, !DIExpression(), !2884)
  switch i32 %1, label %120 [
    i32 0, label %3
    i32 1, label %27
    i32 2, label %112
  ], !dbg !2885

3:                                                ; preds = %2
    #dbg_value(i32 0, !2817, !DIExpression(), !2884)
  %4 = tail call float @BtlAct_GetFacingRelCam(ptr noundef %0) #4, !dbg !2887
  %5 = tail call i32 @BtlUtil_AngleToSector(float noundef %4) #4, !dbg !2889
  switch i32 %5, label %16 [
    i32 0, label %6
    i32 2, label %13
    i32 1, label %14
    i32 3, label %15
  ], !dbg !2890

6:                                                ; preds = %3
    #dbg_value(i32 132, !2817, !DIExpression(), !2884)
  %7 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 5) #4, !dbg !2891
  %8 = icmp eq i32 %7, 0, !dbg !2894
  br i1 %8, label %16, label %9, !dbg !2895

9:                                                ; preds = %6
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 976, !dbg !2896
  %11 = load i32, ptr %10, align 4, !dbg !2898
  %12 = or i32 %11, 1, !dbg !2899
  store i32 %12, ptr %10, align 4, !dbg !2900
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 14) #4, !dbg !2901
  br label %16, !dbg !2902

13:                                               ; preds = %3
    #dbg_value(i32 135, !2817, !DIExpression(), !2884)
  br label %16, !dbg !2903

14:                                               ; preds = %3
    #dbg_value(i32 132, !2817, !DIExpression(), !2884)
  br label %16, !dbg !2904

15:                                               ; preds = %3
    #dbg_value(i32 138, !2817, !DIExpression(), !2884)
  br label %16, !dbg !2905

16:                                               ; preds = %6, %9, %3, %15, %14, %13
  %17 = phi i32 [ 0, %3 ], [ 132, %9 ], [ 132, %6 ], [ 135, %13 ], [ 132, %14 ], [ 138, %15 ], !dbg !2906
    #dbg_value(i32 %17, !2817, !DIExpression(), !2884)
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef %17, float noundef 0x3FC3333320000000) #4, !dbg !2907
  %18 = add nuw nsw i32 %17, 2, !dbg !2908
    #dbg_value(ptr %0, !2269, !DIExpression(), !2909)
    #dbg_value(i32 %18, !2270, !DIExpression(), !2909)
  %19 = tail call ptr @BtlChar_GetObj(ptr noundef %0) #4, !dbg !2911
    #dbg_value(ptr addrspace(271) poison, !2271, !DIExpression(), !2909)
  tail call void @BtlAnim_PlaySub(ptr noundef %0, i32 noundef %18) #4, !dbg !2912
  %20 = tail call i32 @BtlObjAnim_QueryEvent(ptr noundef %19, i64 noundef 4, i32 noundef 1, i32 noundef 6) #4, !dbg !2913
  %21 = tail call i32 @BtlObjAnim_MaskToNode(i32 noundef %20) #4, !dbg !2914
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 3568, !dbg !2915
  store i32 %21, ptr %22, align 4, !dbg !2916
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 23) #4, !dbg !2917
  tail call void @BtlCharSnd_PlayCommon(ptr noundef %0, i32 noundef 46) #4, !dbg !2918
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 3552, !dbg !2919
  %24 = load i32, ptr %23, align 4, !dbg !2920
  %25 = add nsw i32 %24, 1, !dbg !2921
  store i32 %25, ptr %23, align 4, !dbg !2922
  %26 = getelementptr inbounds nuw i8, ptr %0, i64 3556, !dbg !2923
  store i32 30, ptr %26, align 4, !dbg !2924
  br label %120, !dbg !2925

27:                                               ; preds = %2
  %28 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #4, !dbg !2926
  switch i32 %28, label %56 [
    i32 132, label %29
    i32 135, label %29
    i32 138, label %29
    i32 133, label %33
    i32 136, label %33
    i32 139, label %33
    i32 134, label %39
    i32 137, label %39
    i32 140, label %39
  ], !dbg !2927

29:                                               ; preds = %27, %27, %27
    #dbg_value(float 0.000000e+00, !2825, !DIExpression(), !2928)
  %30 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #4, !dbg !2929
  %31 = add nsw i32 %30, 1, !dbg !2930
    #dbg_value(i32 %31, !2830, !DIExpression(), !2928)
    #dbg_value(ptr %0, !2831, !DIExpression(), !2928)
  %32 = tail call i32 @BtlAnim_AdvanceThen(ptr noundef %0, i32 noundef %31, float noundef 0.000000e+00, i32 noundef 0) #4, !dbg !2931
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 142) #4, !dbg !2932
  br label %56, !dbg !2933

33:                                               ; preds = %27, %27, %27
    #dbg_value(float 0.000000e+00, !2832, !DIExpression(), !2934)
  %34 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #4, !dbg !2935
  %35 = add nsw i32 %34, 1, !dbg !2936
    #dbg_value(i32 %35, !2834, !DIExpression(), !2934)
    #dbg_value(ptr %0, !2835, !DIExpression(), !2934)
  %36 = tail call i32 @BtlAnim_AdvanceThen(ptr noundef %0, i32 noundef %35, float noundef 0.000000e+00, i32 noundef 0) #4, !dbg !2937
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 142) #4, !dbg !2938
  %37 = tail call float @BtlAnim_GetProgress(ptr noundef %0) #4, !dbg !2939
  %38 = getelementptr inbounds nuw i8, ptr %0, i64 3564, !dbg !2940
  store float %37, ptr %38, align 4, !dbg !2941
  br label %56, !dbg !2942

39:                                               ; preds = %27, %27, %27
  %40 = tail call i32 @BtlAnim_Advance(ptr noundef %0, i32 noundef 0) #4, !dbg !2943
  %41 = icmp eq i32 %40, 0, !dbg !2945
  br i1 %41, label %43, label %42, !dbg !2946

42:                                               ; preds = %39
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 15) #4, !dbg !2947
  br label %43, !dbg !2949

43:                                               ; preds = %42, %39
  %44 = tail call i32 @BtlAnim_IsNew(ptr noundef %0) #4, !dbg !2950
  %45 = icmp eq i32 %44, 0, !dbg !2951
  br i1 %45, label %49, label %46, !dbg !2952

46:                                               ; preds = %43
  tail call void @BtlChar_PlayVoice(ptr noundef %0, i32 noundef 37) #4, !dbg !2953
  %47 = tail call i32 @BtlKiBlast_GetKiCost(ptr noundef %0) #4, !dbg !2954
    #dbg_value(i32 %47, !2836, !DIExpression(), !2955)
    #dbg_value(ptr %0, !2840, !DIExpression(), !2955)
  %48 = tail call i32 @BtlMember_SpendKi(ptr noundef %0, i32 noundef %47, i32 noundef 0) #4, !dbg !2956
  br label %49, !dbg !2957

49:                                               ; preds = %46, %43
  %50 = tail call float @BtlAnim_GetFrame(ptr noundef %0) #4, !dbg !2958
    #dbg_value(float %50, !2824, !DIExpression(), !2884)
  %51 = tail call ptr @BtlChar_GetObj(ptr noundef %0) #4, !dbg !2959
    #dbg_value(ptr %51, !2841, !DIExpression(), !2960)
  %52 = tail call i32 @BtlObjAnim_QueryEvent(ptr noundef %51, i64 noundef 4, i32 noundef 0, i32 noundef 0) #4, !dbg !2961
  %53 = sitofp i32 %52 to float, !dbg !2962
  %54 = fcmp olt float %50, %53, !dbg !2963
  br i1 %54, label %55, label %56, !dbg !2964

55:                                               ; preds = %49
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 142) #4, !dbg !2965
  br label %56, !dbg !2967

56:                                               ; preds = %49, %55, %27, %33, %29
  %57 = getelementptr inbounds nuw i8, ptr %0, i64 3536, !dbg !2968
  %58 = addrspacecast ptr %57 to ptr addrspace(271), !dbg !2969
    #dbg_value(ptr addrspace(271) %58, !2818, !DIExpression(), !2884)
  %59 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #4, !dbg !2970
  %60 = getelementptr inbounds nuw i8, ptr %59, i64 128, !dbg !2971
    #dbg_value(ptr %60, !2844, !DIExpression(), !2972)
    #dbg_value(ptr addrspace(271) %58, !2846, !DIExpression(), !2972)
  tail call void @Vec4_Copy(ptr noundef nonnull %57, ptr noundef nonnull %60) #4, !dbg !2973
  %61 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #4, !dbg !2974
  switch i32 %61, label %72 [
    i32 137, label %62
    i32 140, label %67
  ], !dbg !2975

62:                                               ; preds = %56
  %63 = load float, ptr addrspace(271) %58, align 4, !dbg !2976
  %64 = fneg float %63, !dbg !2978
    #dbg_value(float %64, !2822, !DIExpression(), !2884)
  %65 = getelementptr inbounds nuw i8, ptr %0, i64 3544, !dbg !2979
  %66 = load float, ptr %65, align 4, !dbg !2980
    #dbg_value(float %66, !2823, !DIExpression(), !2884)
  store float %64, ptr %65, align 4, !dbg !2981
  store float %66, ptr addrspace(271) %58, align 4, !dbg !2982
  br label %72, !dbg !2983

67:                                               ; preds = %56
  %68 = getelementptr inbounds nuw i8, ptr %0, i64 3544, !dbg !2984
  %69 = load float, ptr %68, align 4, !dbg !2984
  %70 = fneg float %69, !dbg !2985
    #dbg_value(float %70, !2822, !DIExpression(), !2884)
  %71 = load float, ptr addrspace(271) %58, align 4, !dbg !2986
    #dbg_value(float %71, !2823, !DIExpression(), !2884)
  store float %70, ptr addrspace(271) %58, align 4, !dbg !2987
  store float %71, ptr %68, align 4, !dbg !2988
  br label %72, !dbg !2989

72:                                               ; preds = %56, %67, %62
  %73 = getelementptr inbounds nuw i8, ptr %0, i64 976, !dbg !2990
  %74 = load i32, ptr %73, align 4, !dbg !2991
  %75 = and i32 %74, 1, !dbg !2992
  %76 = icmp eq i32 %75, 0, !dbg !2993
  br i1 %76, label %92, label %77, !dbg !2994

77:                                               ; preds = %72
  %78 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 5) #4, !dbg !2995
  %79 = icmp eq i32 %78, 0, !dbg !2996
  br i1 %79, label %92, label %80, !dbg !2997

80:                                               ; preds = %77
    #dbg_value(float 0x3FC41B2F40000000, !2820, !DIExpression(), !2884)
  %81 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 17) #4, !dbg !2998
  %82 = add nsw i32 %81, 4, !dbg !2999
    #dbg_value(i32 %82, !2847, !DIExpression(), !3000)
    #dbg_value(ptr %0, !2851, !DIExpression(), !3000)
  %83 = tail call float @BtlMoveParam_GetSpeed(ptr noundef nonnull %0, i32 noundef %82) #4, !dbg !3001
    #dbg_value(float %83, !2819, !DIExpression(), !2884)
    #dbg_value(float 0x3FEE28C6E0000000, !2821, !DIExpression(), !2884)
  %84 = getelementptr inbounds nuw i8, ptr %0, i64 2404, !dbg !3002
  %85 = load i32, ptr %84, align 4, !dbg !3002
  %86 = icmp eq i32 %85, 0, !dbg !3004
  %87 = select i1 %86, float 0x400921FB40000000, float 0x3FC41B2F40000000, !dbg !3005
    #dbg_value(float %87, !2820, !DIExpression(), !2884)
    #dbg_value(float 0x3FEE28C6E0000000, !2852, !DIExpression(), !3006)
    #dbg_value(float 0.000000e+00, !2854, !DIExpression(), !3006)
    #dbg_value(float 1.000000e+00, !2856, !DIExpression(), !3007)
  %88 = tail call float @BtlOpp_GetGapXZ(ptr noundef nonnull %0) #4, !dbg !3008
  %89 = fmul float %88, 0x3F847AE140000000, !dbg !3009
    #dbg_value(float %89, !2858, !DIExpression(), !3007)
  %90 = tail call float @BtlUtil_MinF(float noundef %89, float noundef 1.000000e+00) #4, !dbg !3010
  %91 = fmul float %90, 0x3FEE28C6E0000000, !dbg !3011
    #dbg_value(float %91, !2855, !DIExpression(), !3006)
    #dbg_value(float 0.000000e+00, !2859, !DIExpression(), !3006)
    #dbg_value(float %87, !2860, !DIExpression(), !3006)
    #dbg_value(float %83, !2861, !DIExpression(), !3006)
    #dbg_value(ptr %0, !2862, !DIExpression(), !3006)
  tail call void @BtlMove_SteerAtOpponent(ptr noundef nonnull %0, float noundef %83, float noundef %87, float noundef 0.000000e+00, float noundef %91, float noundef 0.000000e+00, float noundef 0x3FEE28C6E0000000) #4, !dbg !3012
  tail call void @BtlMove_TurnModelYaw(ptr noundef nonnull %0, float noundef 0x3FE41B2F40000000, float noundef 5.000000e-01) #4, !dbg !3013
  tail call void @BtlMove_SetDirection(ptr noundef nonnull %0, i32 noundef 3) #4, !dbg !3014
  tail call void @BtlMove_Advance(ptr noundef nonnull %0, float noundef %83, float noundef 0x3FFDA12F20000000) #4, !dbg !3015
  br label %97, !dbg !3016

92:                                               ; preds = %77, %72
  %93 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 17) #4, !dbg !3017
  %94 = add nsw i32 %93, 4, !dbg !3018
    #dbg_value(i32 %94, !2863, !DIExpression(), !3019)
    #dbg_value(ptr %0, !2866, !DIExpression(), !3019)
  %95 = tail call float @BtlMoveParam_GetSpeed(ptr noundef nonnull %0, i32 noundef %94) #4, !dbg !3020
    #dbg_value(float %95, !2819, !DIExpression(), !2884)
  %96 = tail call float @BtlMoveParam_GetTurnRate(ptr noundef nonnull %0, i32 noundef 0) #4, !dbg !3021
    #dbg_value(float %96, !2867, !DIExpression(), !3022)
    #dbg_value(ptr %0, !2869, !DIExpression(), !3022)
  tail call void @BtlMove_TurnYaw(ptr noundef nonnull %0, i32 noundef 0, float noundef %96) #4, !dbg !3023
  tail call void @BtlMove_TurnPitch(ptr noundef nonnull %0, i32 noundef 5, float noundef 0x3FC41B2F40000000) #4, !dbg !3024
  tail call void @BtlMove_TurnModelYaw(ptr noundef nonnull %0, float noundef 0x3FE41B2F40000000, float noundef 0x3FD3333320000000) #4, !dbg !3025
  tail call void @BtlMove_SetDirection(ptr noundef nonnull %0, i32 noundef 3) #4, !dbg !3026
  tail call void @BtlMove_Advance(ptr noundef nonnull %0, float noundef %95, float noundef 1.000000e+04) #4, !dbg !3027
  br label %97

97:                                               ; preds = %92, %80
  tail call void @BtlMove_ApplyGravity(ptr noundef nonnull %0) #4, !dbg !3028
  tail call void @BtlMove_RequestOrbit(ptr noundef nonnull %0, float noundef 2.000000e+01, float noundef 5.000000e+01) #4, !dbg !3029
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 202) #4, !dbg !3030
  tail call void @BtlChar_SetFxBit(ptr noundef nonnull %0, i32 noundef 11) #4, !dbg !3031
  %98 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 17) #4, !dbg !3032
  %99 = icmp eq i32 %98, 0, !dbg !3034
  br i1 %99, label %101, label %100, !dbg !3035

100:                                              ; preds = %97
  tail call void @BtlChar_SetHeldFlag(ptr noundef nonnull %0, i32 noundef 14) #4, !dbg !3036
  br label %101, !dbg !3038

101:                                              ; preds = %100, %97
  %102 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 5) #4, !dbg !3039
  %103 = icmp eq i32 %102, 0, !dbg !3040
  br i1 %103, label %120, label %104, !dbg !3041

104:                                              ; preds = %101
  %105 = load i32, ptr %73, align 4, !dbg !3042
  %106 = and i32 %105, 1, !dbg !3043
  %107 = icmp eq i32 %106, 0, !dbg !3044
  br i1 %107, label %120, label %108, !dbg !3045

108:                                              ; preds = %104
  %109 = tail call ptr @BtlChar_GetPos(ptr noundef nonnull %0) #4, !dbg !3046
  %110 = getelementptr inbounds nuw i8, ptr %109, i64 144, !dbg !3047
  %111 = load float, ptr %110, align 4, !dbg !3048
    #dbg_value(float %111, !2870, !DIExpression(), !3049)
    #dbg_value(ptr %0, !2874, !DIExpression(), !3049)
  tail call void @BtlMove_SetLeanX(ptr noundef nonnull %0, float noundef %111) #4, !dbg !3050
  br label %120, !dbg !3051

112:                                              ; preds = %2
  %113 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #4, !dbg !3052
  switch i32 %113, label %120 [
    i32 139, label %114
    i32 136, label %114
    i32 133, label %114
  ], !dbg !3053

114:                                              ; preds = %112, %112, %112
  %115 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 91, i32 noundef 1) #4, !dbg !3054
  %116 = icmp eq i32 %115, 0, !dbg !3055
  br i1 %116, label %120, label %117, !dbg !3056

117:                                              ; preds = %114
    #dbg_value(float 0.000000e+00, !2875, !DIExpression(), !3057)
  %118 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #4, !dbg !3058
  %119 = add nsw i32 %118, 1, !dbg !3059
    #dbg_value(i32 %119, !2882, !DIExpression(), !3057)
    #dbg_value(ptr %0, !2883, !DIExpression(), !3057)
  tail call void @BtlAnim_Request(ptr noundef %0, i32 noundef %119, float noundef 0.000000e+00) #4, !dbg !3060
  br label %120, !dbg !3061

120:                                              ; preds = %108, %104, %101, %16, %2, %112, %117, %114
  ret i32 undef, !dbg !3062
}

; Function Attrs: noimplicitfloat
declare !dbg !3063 dso_local i32 @BtlParam_GetSlotId(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3064 dso_local i32 @Port_CpuFormTier(i32 noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3068 dso_local i32 @BtlAct_QueueTransform(ptr noundef, i32 noundef) local_unnamed_addr #2

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #4 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #5 = { nounwind }
attributes #6 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!7}
!llvm.module.flags = !{!17, !18, !19, !20, !21, !22, !23}
!llvm.ident = !{!24}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(scope: null, file: !2, line: 937, type: !3, isLocal: true, isDefinition: true)
!2 = !DIFile(filename: "src/battle/btl_act_c.c", directory: "/src")
!3 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 368, elements: !5)
!4 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!5 = !{!6}
!6 = !DISubrange(count: 46)
!7 = distinct !DICompileUnit(language: DW_LANG_C89, file: !8, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !9, globals: !16, splitDebugInlining: false, nameTableKind: None)
!8 = !DIFile(filename: "/src/src/battle/btl_act_c.c", directory: "/src")
!9 = !{!10, !13}
!10 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !11, line: 21, baseType: !12)
!11 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!12 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!13 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !14, size: 32)
!14 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !11, line: 17, baseType: !15)
!15 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!16 = !{!0}
!17 = !{i32 7, !"Dwarf Version", i32 4}
!18 = !{i32 2, !"Debug Info Version", i32 3}
!19 = !{i32 1, !"wchar_size", i32 2}
!20 = !{i32 8, !"PIC Level", i32 2}
!21 = !{i32 7, !"uwtable", i32 2}
!22 = !{i32 1, !"MaxTLSAlign", i32 65536}
!23 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!24 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!25 = distinct !DISubprogram(name: "BtlAct_DownHandler", scope: !2, file: !2, line: 165, type: !26, scopeLine: 165, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !106, keyInstructions: true)
!26 = !DISubroutineType(types: !27)
!27 = !{!14, !28, !14}
!28 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !29, size: 64)
!29 = !DIDerivedType(tag: DW_TAG_typedef, name: "Chr", file: !2, line: 29, baseType: !30)
!30 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlActCChr", file: !31, line: 88, baseType: !32)
!31 = !DIFile(filename: "include/battle/btl_act_c.h", directory: "/src")
!32 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlActCChr", file: !31, line: 58, size: 45056, elements: !33)
!33 = !{!34, !35, !36, !37, !38, !44, !48, !52, !53, !57, !58, !62, !63, !67, !68, !69, !73, !74, !78, !87, !88, !89, !90, !91, !92, !96, !97, !101, !102}
!34 = !DIDerivedType(tag: DW_TAG_member, name: "player", scope: !32, file: !31, line: 59, baseType: !14, size: 32)
!35 = !DIDerivedType(tag: DW_TAG_member, name: "pad", scope: !32, file: !31, line: 60, baseType: !14, size: 32, offset: 32)
!36 = !DIDerivedType(tag: DW_TAG_member, name: "side", scope: !32, file: !31, line: 61, baseType: !14, size: 32, offset: 64)
!37 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !32, file: !31, line: 62, baseType: !14, size: 32, offset: 96)
!38 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !32, file: !31, line: 63, baseType: !39, size: 7680, offset: 128)
!39 = !DICompositeType(tag: DW_TAG_array_type, baseType: !40, size: 7680, elements: !42)
!40 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !11, line: 14, baseType: !41)
!41 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!42 = !{!43}
!43 = !DISubrange(count: 960)
!44 = !DIDerivedType(tag: DW_TAG_member, name: "work", scope: !32, file: !31, line: 64, baseType: !45, size: 640, offset: 7808)
!45 = !DICompositeType(tag: DW_TAG_array_type, baseType: !14, size: 640, elements: !46)
!46 = !{!47}
!47 = !DISubrange(count: 20)
!48 = !DIDerivedType(tag: DW_TAG_member, name: "unk420", scope: !32, file: !31, line: 65, baseType: !49, size: 1088, offset: 8448)
!49 = !DICompositeType(tag: DW_TAG_array_type, baseType: !40, size: 1088, elements: !50)
!50 = !{!51}
!51 = !DISubrange(count: 136)
!52 = !DIDerivedType(tag: DW_TAG_member, name: "camSide", scope: !32, file: !31, line: 66, baseType: !10, size: 32, offset: 9536)
!53 = !DIDerivedType(tag: DW_TAG_member, name: "unk4AC", scope: !32, file: !31, line: 67, baseType: !54, size: 9664, offset: 9568)
!54 = !DICompositeType(tag: DW_TAG_array_type, baseType: !40, size: 9664, elements: !55)
!55 = !{!56}
!56 = !DISubrange(count: 1208)
!57 = !DIDerivedType(tag: DW_TAG_member, name: "actionFrame", scope: !32, file: !31, line: 68, baseType: !14, size: 32, offset: 19232)
!58 = !DIDerivedType(tag: DW_TAG_member, name: "unk968", scope: !32, file: !31, line: 69, baseType: !59, size: 7904, offset: 19264)
!59 = !DICompositeType(tag: DW_TAG_array_type, baseType: !40, size: 7904, elements: !60)
!60 = !{!61}
!61 = !DISubrange(count: 988)
!62 = !DIDerivedType(tag: DW_TAG_member, name: "unkD44", scope: !32, file: !31, line: 70, baseType: !14, size: 32, offset: 27168)
!63 = !DIDerivedType(tag: DW_TAG_member, name: "unkD48", scope: !32, file: !31, line: 71, baseType: !64, size: 128, offset: 27200)
!64 = !DICompositeType(tag: DW_TAG_array_type, baseType: !40, size: 128, elements: !65)
!65 = !{!66}
!66 = !DISubrange(count: 16)
!67 = !DIDerivedType(tag: DW_TAG_member, name: "unkD58", scope: !32, file: !31, line: 72, baseType: !10, size: 32, offset: 27328)
!68 = !DIDerivedType(tag: DW_TAG_member, name: "unkD5C", scope: !32, file: !31, line: 73, baseType: !10, size: 32, offset: 27360)
!69 = !DIDerivedType(tag: DW_TAG_member, name: "unkD60", scope: !32, file: !31, line: 74, baseType: !70, size: 352, offset: 27392)
!70 = !DICompositeType(tag: DW_TAG_array_type, baseType: !40, size: 352, elements: !71)
!71 = !{!72}
!72 = !DISubrange(count: 44)
!73 = !DIDerivedType(tag: DW_TAG_member, name: "unkD8C", scope: !32, file: !31, line: 75, baseType: !14, size: 32, offset: 27744)
!74 = !DIDerivedType(tag: DW_TAG_member, name: "unkD90", scope: !32, file: !31, line: 76, baseType: !75, size: 512, offset: 27776)
!75 = !DICompositeType(tag: DW_TAG_array_type, baseType: !40, size: 512, elements: !76)
!76 = !{!77}
!77 = !DISubrange(count: 64)
!78 = !DIDerivedType(tag: DW_TAG_member, name: "unkDD0", scope: !32, file: !31, line: 77, baseType: !79, size: 128, offset: 28288)
!79 = !DIDerivedType(tag: DW_TAG_typedef, name: "Vec4", file: !80, line: 13, baseType: !81)
!80 = !DIFile(filename: "include/sys/math3d.h", directory: "/src")
!81 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Vec4", file: !80, line: 8, size: 128, elements: !82)
!82 = !{!83, !84, !85, !86}
!83 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !81, file: !80, line: 9, baseType: !12, size: 32)
!84 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !81, file: !80, line: 10, baseType: !12, size: 32, offset: 32)
!85 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !81, file: !80, line: 11, baseType: !12, size: 32, offset: 64)
!86 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !81, file: !80, line: 12, baseType: !12, size: 32, offset: 96)
!87 = !DIDerivedType(tag: DW_TAG_member, name: "unkDE0", scope: !32, file: !31, line: 78, baseType: !14, size: 32, offset: 28416)
!88 = !DIDerivedType(tag: DW_TAG_member, name: "unkDE4", scope: !32, file: !31, line: 79, baseType: !14, size: 32, offset: 28448)
!89 = !DIDerivedType(tag: DW_TAG_member, name: "unkDE8", scope: !32, file: !31, line: 80, baseType: !14, size: 32, offset: 28480)
!90 = !DIDerivedType(tag: DW_TAG_member, name: "unkDEC", scope: !32, file: !31, line: 81, baseType: !10, size: 32, offset: 28512)
!91 = !DIDerivedType(tag: DW_TAG_member, name: "unkDF0", scope: !32, file: !31, line: 82, baseType: !14, size: 32, offset: 28544)
!92 = !DIDerivedType(tag: DW_TAG_member, name: "unkDF4", scope: !32, file: !31, line: 83, baseType: !93, size: 3936, offset: 28576)
!93 = !DICompositeType(tag: DW_TAG_array_type, baseType: !40, size: 3936, elements: !94)
!94 = !{!95}
!95 = !DISubrange(count: 492)
!96 = !DIDerivedType(tag: DW_TAG_member, name: "unkFE0", scope: !32, file: !31, line: 84, baseType: !14, size: 32, offset: 32512)
!97 = !DIDerivedType(tag: DW_TAG_member, name: "unkFE4", scope: !32, file: !31, line: 85, baseType: !98, size: 224, offset: 32544)
!98 = !DICompositeType(tag: DW_TAG_array_type, baseType: !40, size: 224, elements: !99)
!99 = !{!100}
!100 = !DISubrange(count: 28)
!101 = !DIDerivedType(tag: DW_TAG_member, name: "unk1000", scope: !32, file: !31, line: 86, baseType: !14, size: 32, offset: 32768)
!102 = !DIDerivedType(tag: DW_TAG_member, name: "unk1004", scope: !32, file: !31, line: 87, baseType: !103, size: 12256, offset: 32800)
!103 = !DICompositeType(tag: DW_TAG_array_type, baseType: !40, size: 12256, elements: !104)
!104 = !{!105}
!105 = !DISubrange(count: 1532)
!106 = !{!107, !108, !109, !110, !111, !112, !113, !114, !115, !116, !123, !124, !136}
!107 = !DILocalVariable(name: "chr", arg: 1, scope: !25, file: !2, line: 165, type: !28)
!108 = !DILocalVariable(name: "phase", arg: 2, scope: !25, file: !2, line: 165, type: !14)
!109 = !DILocalVariable(name: "air", scope: !25, file: !2, line: 166, type: !14)
!110 = !DILocalVariable(name: "anim", scope: !25, file: !2, line: 167, type: !14)
!111 = !DILocalVariable(name: "common", scope: !25, file: !2, line: 168, type: !14)
!112 = !DILocalVariable(name: "bank8", scope: !25, file: !2, line: 169, type: !14)
!113 = !DILocalVariable(name: "voice", scope: !25, file: !2, line: 170, type: !14)
!114 = !DILocalVariable(name: "fx", scope: !25, file: !2, line: 171, type: !14)
!115 = !DILocalVariable(name: "clear", scope: !25, file: !2, line: 172, type: !14)
!116 = !DILocalVariable(name: "__r2l1", scope: !117, file: !2, line: 234, type: !14)
!117 = distinct !DILexicalBlock(scope: !118, file: !2, line: 234, column: 22)
!118 = distinct !DILexicalBlock(scope: !119, file: !2, line: 230, column: 45)
!119 = distinct !DILexicalBlock(scope: !120, file: !2, line: 229, column: 38)
!120 = distinct !DILexicalBlock(scope: !121, file: !2, line: 229, column: 13)
!121 = distinct !DILexicalBlock(scope: !122, file: !2, line: 228, column: 21)
!122 = distinct !DILexicalBlock(scope: !25, file: !2, line: 228, column: 9)
!123 = !DILocalVariable(name: "__r2l2", scope: !117, file: !2, line: 234, type: !28)
!124 = !DILocalVariable(name: "__r2l3", scope: !125, file: !2, line: 260, type: !14)
!125 = distinct !DILexicalBlock(scope: !126, file: !2, line: 260, column: 26)
!126 = distinct !DILexicalBlock(scope: !127, file: !2, line: 259, column: 60)
!127 = distinct !DILexicalBlock(scope: !128, file: !2, line: 259, column: 25)
!128 = distinct !DILexicalBlock(scope: !129, file: !2, line: 258, column: 40)
!129 = distinct !DILexicalBlock(scope: !130, file: !2, line: 258, column: 21)
!130 = distinct !DILexicalBlock(scope: !131, file: !2, line: 257, column: 81)
!131 = distinct !DILexicalBlock(scope: !132, file: !2, line: 257, column: 17)
!132 = distinct !DILexicalBlock(scope: !133, file: !2, line: 256, column: 34)
!133 = distinct !DILexicalBlock(scope: !134, file: !2, line: 256, column: 13)
!134 = distinct !DILexicalBlock(scope: !135, file: !2, line: 255, column: 21)
!135 = distinct !DILexicalBlock(scope: !25, file: !2, line: 255, column: 9)
!136 = !DILocalVariable(name: "__r2l4", scope: !125, file: !2, line: 260, type: !28)
!137 = !DILocation(line: 0, scope: !25)
!138 = !DILocation(line: 174, column: 15, scope: !139, atomGroup: 1, atomRank: 1)
!139 = distinct !DILexicalBlock(scope: !25, file: !2, line: 174, column: 9)
!140 = !DILocation(line: 176, column: 15, scope: !141, atomGroup: 3, atomRank: 2)
!141 = distinct !DILexicalBlock(scope: !139, file: !2, line: 174, column: 21)
!142 = !DILocation(line: 182, column: 17, scope: !141, atomGroup: 9, atomRank: 2)
!143 = !DILocation(line: 182, column: 9, scope: !141, atomGroup: 9, atomRank: 1)
!144 = !DILocation(line: 188, column: 24, scope: !145)
!145 = distinct !DILexicalBlock(scope: !141, file: !2, line: 182, column: 41)
!146 = !DILocation(line: 188, column: 24, scope: !145, atomGroup: 13, atomRank: 2)
!147 = !DILocation(line: 191, column: 17, scope: !145, atomGroup: 16, atomRank: 1)
!148 = !DILocation(line: 193, column: 24, scope: !145)
!149 = !DILocation(line: 193, column: 24, scope: !145, atomGroup: 17, atomRank: 2)
!150 = !DILocation(line: 197, column: 17, scope: !145, atomGroup: 21, atomRank: 1)
!151 = !DILocation(line: 199, column: 24, scope: !145)
!152 = !DILocation(line: 199, column: 24, scope: !145, atomGroup: 22, atomRank: 2)
!153 = !DILocation(line: 203, column: 17, scope: !145, atomGroup: 26, atomRank: 1)
!154 = !DILocation(line: 205, column: 24, scope: !145)
!155 = !DILocation(line: 205, column: 24, scope: !145, atomGroup: 27, atomRank: 2)
!156 = !DILocation(line: 209, column: 17, scope: !145, atomGroup: 31, atomRank: 1)
!157 = !DILocation(line: 184, column: 24, scope: !145)
!158 = !DILocation(line: 184, column: 24, scope: !145, atomGroup: 10, atomRank: 2)
!159 = !DILocation(line: 211, column: 9, scope: !141)
!160 = !DILocation(line: 224, column: 16, scope: !161, atomGroup: 36, atomRank: 1)
!161 = distinct !DILexicalBlock(scope: !141, file: !2, line: 224, column: 13)
!162 = !DILocation(line: 213, column: 13, scope: !163)
!163 = distinct !DILexicalBlock(scope: !164, file: !2, line: 212, column: 20)
!164 = distinct !DILexicalBlock(scope: !141, file: !2, line: 212, column: 13)
!165 = !DILocation(line: 215, column: 19, scope: !166, atomGroup: 33, atomRank: 1)
!166 = distinct !DILexicalBlock(scope: !141, file: !2, line: 215, column: 13)
!167 = !DILocation(line: 216, column: 13, scope: !168)
!168 = distinct !DILexicalBlock(scope: !166, file: !2, line: 215, column: 25)
!169 = !DILocation(line: 218, column: 20, scope: !170, atomGroup: 88, atomRank: 1)
!170 = distinct !DILexicalBlock(scope: !141, file: !2, line: 218, column: 13)
!171 = !DILocation(line: 218, column: 20, scope: !170, atomGroup: 34, atomRank: 1)
!172 = !DILocation(line: 219, column: 13, scope: !173)
!173 = distinct !DILexicalBlock(scope: !170, file: !2, line: 218, column: 26)
!174 = !DILocation(line: 221, column: 19, scope: !175, atomGroup: 89, atomRank: 1)
!175 = distinct !DILexicalBlock(scope: !141, file: !2, line: 221, column: 13)
!176 = !DILocation(line: 221, column: 19, scope: !175, atomGroup: 35, atomRank: 1)
!177 = !DILocation(line: 222, column: 13, scope: !178)
!178 = distinct !DILexicalBlock(scope: !175, file: !2, line: 221, column: 25)
!179 = !DILocation(line: 224, column: 16, scope: !161, atomGroup: 90, atomRank: 1)
!180 = !DILocation(line: 225, column: 13, scope: !181)
!181 = distinct !DILexicalBlock(scope: !161, file: !2, line: 224, column: 22)
!182 = !DILocation(line: 226, column: 9, scope: !181)
!183 = !DILocation(line: 229, column: 13, scope: !120)
!184 = !DILocation(line: 229, column: 13, scope: !120, atomGroup: 38, atomRank: 2)
!185 = !DILocation(line: 229, column: 13, scope: !120, atomGroup: 38, atomRank: 1)
!186 = !DILocation(line: 230, column: 21, scope: !119, atomGroup: 39, atomRank: 2)
!187 = !DILocation(line: 230, column: 13, scope: !119, atomGroup: 39, atomRank: 1)
!188 = !DILocation(line: 234, column: 46, scope: !117, atomGroup: 40, atomRank: 2)
!189 = !DILocation(line: 0, scope: !117)
!190 = !DILocation(line: 235, column: 21, scope: !118, atomGroup: 42, atomRank: 1)
!191 = !DILocation(line: 0, scope: !118)
!192 = !DILocation(line: 241, column: 17, scope: !193)
!193 = distinct !DILexicalBlock(scope: !119, file: !2, line: 241, column: 17)
!194 = !DILocation(line: 241, column: 17, scope: !193, atomGroup: 44, atomRank: 2)
!195 = !DILocation(line: 241, column: 40, scope: !193, atomGroup: 44, atomRank: 1)
!196 = !DILocation(line: 241, column: 43, scope: !193)
!197 = !DILocation(line: 241, column: 43, scope: !193, atomGroup: 45, atomRank: 2)
!198 = !DILocation(line: 241, column: 63, scope: !193, atomGroup: 45, atomRank: 1)
!199 = !DILocation(line: 241, column: 66, scope: !193)
!200 = !DILocation(line: 241, column: 66, scope: !193, atomGroup: 46, atomRank: 2)
!201 = !DILocation(line: 241, column: 63, scope: !193, atomGroup: 46, atomRank: 1)
!202 = !DILocation(line: 242, column: 17, scope: !203)
!203 = distinct !DILexicalBlock(scope: !193, file: !2, line: 241, column: 95)
!204 = !DILocation(line: 243, column: 13, scope: !203)
!205 = !DILocation(line: 245, column: 9, scope: !121)
!206 = !DILocation(line: 246, column: 9, scope: !121)
!207 = !DILocation(line: 247, column: 9, scope: !121)
!208 = !DILocation(line: 248, column: 13, scope: !209)
!209 = distinct !DILexicalBlock(scope: !121, file: !2, line: 248, column: 13)
!210 = !DILocation(line: 248, column: 44, scope: !209)
!211 = !DILocation(line: 248, column: 50, scope: !209, atomGroup: 47, atomRank: 2)
!212 = !DILocation(line: 248, column: 55, scope: !209, atomGroup: 47, atomRank: 1)
!213 = !DILocation(line: 248, column: 58, scope: !209)
!214 = !DILocation(line: 248, column: 58, scope: !209, atomGroup: 48, atomRank: 2)
!215 = !DILocation(line: 248, column: 55, scope: !209, atomGroup: 48, atomRank: 1)
!216 = !DILocation(line: 249, column: 13, scope: !217)
!217 = distinct !DILexicalBlock(scope: !209, file: !2, line: 248, column: 79)
!218 = !DILocation(line: 250, column: 17, scope: !219)
!219 = distinct !DILexicalBlock(scope: !217, file: !2, line: 250, column: 17)
!220 = !DILocation(line: 250, column: 17, scope: !219, atomGroup: 49, atomRank: 2)
!221 = !DILocation(line: 250, column: 17, scope: !219, atomGroup: 49, atomRank: 1)
!222 = !DILocation(line: 251, column: 22, scope: !223)
!223 = distinct !DILexicalBlock(scope: !219, file: !2, line: 250, column: 52)
!224 = !DILocation(line: 251, column: 29, scope: !223)
!225 = !DILocation(line: 251, column: 29, scope: !223, atomGroup: 50, atomRank: 2)
!226 = !DILocation(line: 251, column: 29, scope: !223, atomGroup: 50, atomRank: 1)
!227 = !DILocation(line: 252, column: 13, scope: !223)
!228 = !DILocation(line: 256, column: 13, scope: !133)
!229 = !DILocation(line: 256, column: 13, scope: !133, atomGroup: 52, atomRank: 2)
!230 = !DILocation(line: 256, column: 13, scope: !133, atomGroup: 52, atomRank: 1)
!231 = !DILocation(line: 257, column: 17, scope: !131)
!232 = !DILocation(line: 257, column: 48, scope: !131)
!233 = !DILocation(line: 257, column: 54, scope: !131, atomGroup: 53, atomRank: 2)
!234 = !DILocation(line: 257, column: 59, scope: !131, atomGroup: 53, atomRank: 1)
!235 = !DILocation(line: 257, column: 67, scope: !131)
!236 = !DILocation(line: 257, column: 75, scope: !131, atomGroup: 54, atomRank: 2)
!237 = !DILocation(line: 257, column: 59, scope: !131, atomGroup: 54, atomRank: 1)
!238 = !DILocation(line: 258, column: 26, scope: !129)
!239 = !DILocation(line: 258, column: 33, scope: !129, atomGroup: 55, atomRank: 2)
!240 = !DILocation(line: 258, column: 33, scope: !129, atomGroup: 55, atomRank: 1)
!241 = !DILocation(line: 259, column: 25, scope: !127)
!242 = !DILocation(line: 259, column: 25, scope: !127, atomGroup: 56, atomRank: 2)
!243 = !DILocation(line: 259, column: 25, scope: !127, atomGroup: 56, atomRank: 1)
!244 = !DILocation(line: 260, column: 50, scope: !125, atomGroup: 57, atomRank: 2)
!245 = !DILocation(line: 0, scope: !125)
!246 = !DILocation(line: 260, column: 102, scope: !125)
!247 = !DILocation(line: 261, column: 21, scope: !126)
!248 = !DILocation(line: 266, column: 1, scope: !25, atomGroup: 59, atomRank: 1)
!249 = !DISubprogram(name: "BtlAct_IsAirMotion", scope: !2, file: !2, line: 39, type: !26, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!250 = !DISubprogram(name: "BtlAct_GetCurrent", scope: !2, file: !2, line: 34, type: !251, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!251 = !DISubroutineType(types: !252)
!252 = !{!14, !28}
!253 = !DISubprogram(name: "BtlAnim_Play", scope: !2, file: !2, line: 52, type: !254, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!254 = !DISubroutineType(types: !255)
!255 = !{null, !28, !14, !10}
!256 = !DISubprogram(name: "BtlChar_ClearFlag", scope: !2, file: !2, line: 59, type: !257, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!257 = !DISubroutineType(types: !258)
!258 = !{null, !28, !14}
!259 = !DISubprogram(name: "BtlChar_PlayVoice", scope: !2, file: !2, line: 65, type: !257, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!260 = !DISubprogram(name: "BtlCharSnd_PlayCommon", scope: !2, file: !2, line: 58, type: !257, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!261 = !DISubprogram(name: "BtlCharSnd_PlayBank8", scope: !2, file: !2, line: 57, type: !257, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!262 = !DISubprogram(name: "BtlChar_SetFxBit", scope: !2, file: !2, line: 68, type: !257, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!263 = !DISubprogram(name: "BtlAnim_Advance", scope: !2, file: !2, line: 42, type: !26, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!264 = !DISubprogram(name: "BtlAct_GetDownAction", scope: !2, file: !2, line: 149, type: !251, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!265 = !DISubprogram(name: "BtlAct_Request", scope: !2, file: !2, line: 31, type: !257, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!266 = !DISubprogram(name: "BtlChar_IsStage4Or27", scope: !2, file: !2, line: 64, type: !267, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!267 = !DISubroutineType(types: !268)
!268 = !{!14}
!269 = !DISubprogram(name: "BtlChar_IsFree", scope: !2, file: !2, line: 63, type: !251, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!270 = !DISubprogram(name: "BtlChar_TestFlag", scope: !2, file: !2, line: 72, type: !26, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!271 = !DISubprogram(name: "BtlMove_Step", scope: !2, file: !2, line: 100, type: !272, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!272 = !DISubroutineType(types: !273)
!273 = !{null, !28, !14, !14, !14, !10, !10}
!274 = !DISubprogram(name: "BtlMove_ApplyGravity", scope: !2, file: !2, line: 92, type: !275, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!275 = !DISubroutineType(types: !276)
!276 = !{null, !28}
!277 = !DISubprogram(name: "BtlActB_SetReactionFlags", scope: !2, file: !2, line: 121, type: !275, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!278 = !DISubprogram(name: "BtlMember_GetActiveGauge", scope: !2, file: !2, line: 83, type: !279, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!279 = !DISubroutineType(types: !280)
!280 = !{!281, !28}
!281 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !282, size: 64)
!282 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlActCGauge", file: !31, line: 49, baseType: !283)
!283 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlActCGauge", file: !31, line: 35, size: 416, elements: !284)
!284 = !{!285, !286, !287, !288, !289, !290, !291, !292, !293, !294, !295, !296, !297}
!285 = !DIDerivedType(tag: DW_TAG_member, name: "hp", scope: !283, file: !31, line: 36, baseType: !14, size: 32)
!286 = !DIDerivedType(tag: DW_TAG_member, name: "hpMax", scope: !283, file: !31, line: 37, baseType: !14, size: 32, offset: 32)
!287 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !283, file: !31, line: 38, baseType: !14, size: 32, offset: 64)
!288 = !DIDerivedType(tag: DW_TAG_member, name: "ki", scope: !283, file: !31, line: 39, baseType: !14, size: 32, offset: 96)
!289 = !DIDerivedType(tag: DW_TAG_member, name: "kiMax", scope: !283, file: !31, line: 40, baseType: !14, size: 32, offset: 128)
!290 = !DIDerivedType(tag: DW_TAG_member, name: "blast", scope: !283, file: !31, line: 41, baseType: !14, size: 32, offset: 160)
!291 = !DIDerivedType(tag: DW_TAG_member, name: "blastMax", scope: !283, file: !31, line: 42, baseType: !14, size: 32, offset: 192)
!292 = !DIDerivedType(tag: DW_TAG_member, name: "maxPower", scope: !283, file: !31, line: 43, baseType: !14, size: 32, offset: 224)
!293 = !DIDerivedType(tag: DW_TAG_member, name: "unk20", scope: !283, file: !31, line: 44, baseType: !14, size: 32, offset: 256)
!294 = !DIDerivedType(tag: DW_TAG_member, name: "unk24", scope: !283, file: !31, line: 45, baseType: !14, size: 32, offset: 288)
!295 = !DIDerivedType(tag: DW_TAG_member, name: "unk28", scope: !283, file: !31, line: 46, baseType: !14, size: 32, offset: 320)
!296 = !DIDerivedType(tag: DW_TAG_member, name: "unk2C", scope: !283, file: !31, line: 47, baseType: !14, size: 32, offset: 352)
!297 = !DIDerivedType(tag: DW_TAG_member, name: "unk30", scope: !283, file: !31, line: 48, baseType: !14, size: 32, offset: 384)
!298 = !DISubprogram(name: "BtlChar_SetFlag", scope: !2, file: !2, line: 67, type: !257, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!299 = !DISubprogram(name: "BtlInput_IsPressed", scope: !2, file: !2, line: 76, type: !300, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!300 = !DISubroutineType(types: !301)
!301 = !{!14, !28, !302}
!302 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !11, line: 18, baseType: !303)
!303 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!304 = !DISubprogram(name: "BtlAct_CheckRecoveryInput", scope: !2, file: !2, line: 148, type: !26, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!305 = !DISubprogram(name: "BtlAct_GetQueued", scope: !2, file: !2, line: 36, type: !251, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!306 = distinct !DISubprogram(name: "BtlAct_GetUpHandler", scope: !2, file: !2, line: 274, type: !26, scopeLine: 274, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !307, keyInstructions: true)
!307 = !{!308, !309, !310, !311, !312, !337, !345, !346, !352}
!308 = !DILocalVariable(name: "chr", arg: 1, scope: !306, file: !2, line: 274, type: !28)
!309 = !DILocalVariable(name: "phase", arg: 2, scope: !306, file: !2, line: 274, type: !14)
!310 = !DILocalVariable(name: "anim", scope: !306, file: !2, line: 275, type: !14)
!311 = !DILocalVariable(name: "air", scope: !306, file: !2, line: 276, type: !14)
!312 = !DILocalVariable(name: "pose", scope: !306, file: !2, line: 277, type: !313)
!313 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !314, size: 32)
!314 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlActCPose", file: !31, line: 32, baseType: !315)
!315 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlActCPose", file: !31, line: 14, size: 1472, elements: !316)
!316 = !{!317, !318, !319, !323, !324, !325, !326, !327, !328, !329, !330, !331, !332, !333, !334, !335, !336}
!317 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !315, file: !31, line: 15, baseType: !79, size: 128)
!318 = !DIDerivedType(tag: DW_TAG_member, name: "rot", scope: !315, file: !31, line: 16, baseType: !79, size: 128, offset: 128)
!319 = !DIDerivedType(tag: DW_TAG_member, name: "unk20", scope: !315, file: !31, line: 17, baseType: !320, size: 256, offset: 256)
!320 = !DICompositeType(tag: DW_TAG_array_type, baseType: !40, size: 256, elements: !321)
!321 = !{!322}
!322 = !DISubrange(count: 32)
!323 = !DIDerivedType(tag: DW_TAG_member, name: "move", scope: !315, file: !31, line: 18, baseType: !79, size: 128, offset: 512)
!324 = !DIDerivedType(tag: DW_TAG_member, name: "unk50", scope: !315, file: !31, line: 19, baseType: !320, size: 256, offset: 640)
!325 = !DIDerivedType(tag: DW_TAG_member, name: "unk70", scope: !315, file: !31, line: 20, baseType: !79, size: 128, offset: 896)
!326 = !DIDerivedType(tag: DW_TAG_member, name: "vel", scope: !315, file: !31, line: 21, baseType: !79, size: 128, offset: 1024)
!327 = !DIDerivedType(tag: DW_TAG_member, name: "speed", scope: !315, file: !31, line: 22, baseType: !10, size: 32, offset: 1152)
!328 = !DIDerivedType(tag: DW_TAG_member, name: "facing", scope: !315, file: !31, line: 23, baseType: !10, size: 32, offset: 1184)
!329 = !DIDerivedType(tag: DW_TAG_member, name: "unk98", scope: !315, file: !31, line: 24, baseType: !10, size: 32, offset: 1216)
!330 = !DIDerivedType(tag: DW_TAG_member, name: "unk9C", scope: !315, file: !31, line: 25, baseType: !10, size: 32, offset: 1248)
!331 = !DIDerivedType(tag: DW_TAG_member, name: "unkA0", scope: !315, file: !31, line: 26, baseType: !10, size: 32, offset: 1280)
!332 = !DIDerivedType(tag: DW_TAG_member, name: "unkA4", scope: !315, file: !31, line: 27, baseType: !10, size: 32, offset: 1312)
!333 = !DIDerivedType(tag: DW_TAG_member, name: "unkA8", scope: !315, file: !31, line: 28, baseType: !10, size: 32, offset: 1344)
!334 = !DIDerivedType(tag: DW_TAG_member, name: "unkAC", scope: !315, file: !31, line: 29, baseType: !10, size: 32, offset: 1376)
!335 = !DIDerivedType(tag: DW_TAG_member, name: "unkB0", scope: !315, file: !31, line: 30, baseType: !10, size: 32, offset: 1408)
!336 = !DIDerivedType(tag: DW_TAG_member, name: "groundY", scope: !315, file: !31, line: 31, baseType: !10, size: 32, offset: 1440)
!337 = !DILocalVariable(name: "__r2l5", scope: !338, file: !2, line: 307, type: !15)
!338 = distinct !DILexicalBlock(scope: !339, file: !2, line: 307, column: 18)
!339 = distinct !DILexicalBlock(scope: !340, file: !2, line: 306, column: 105)
!340 = distinct !DILexicalBlock(scope: !341, file: !2, line: 306, column: 17)
!341 = distinct !DILexicalBlock(scope: !342, file: !2, line: 305, column: 45)
!342 = distinct !DILexicalBlock(scope: !343, file: !2, line: 305, column: 13)
!343 = distinct !DILexicalBlock(scope: !344, file: !2, line: 279, column: 21)
!344 = distinct !DILexicalBlock(scope: !306, file: !2, line: 279, column: 9)
!345 = !DILocalVariable(name: "__r2l6", scope: !338, file: !2, line: 307, type: !28)
!346 = !DILocalVariable(name: "__r2l7", scope: !347, file: !2, line: 314, type: !14)
!347 = distinct !DILexicalBlock(scope: !348, file: !2, line: 314, column: 14)
!348 = distinct !DILexicalBlock(scope: !349, file: !2, line: 313, column: 38)
!349 = distinct !DILexicalBlock(scope: !350, file: !2, line: 313, column: 13)
!350 = distinct !DILexicalBlock(scope: !351, file: !2, line: 312, column: 21)
!351 = distinct !DILexicalBlock(scope: !306, file: !2, line: 312, column: 9)
!352 = !DILocalVariable(name: "__r2l8", scope: !347, file: !2, line: 314, type: !28)
!353 = !DILocation(line: 0, scope: !306)
!354 = !DILocation(line: 279, column: 15, scope: !344, atomGroup: 1, atomRank: 1)
!355 = !DILocation(line: 281, column: 15, scope: !343, atomGroup: 3, atomRank: 2)
!356 = !DILocation(line: 282, column: 17, scope: !343, atomGroup: 4, atomRank: 2)
!357 = !DILocation(line: 282, column: 9, scope: !343, atomGroup: 4, atomRank: 1)
!358 = !DILocation(line: 284, column: 24, scope: !359)
!359 = distinct !DILexicalBlock(scope: !343, file: !2, line: 282, column: 41)
!360 = !DILocation(line: 284, column: 24, scope: !359, atomGroup: 5, atomRank: 2)
!361 = !DILocation(line: 285, column: 17, scope: !359, atomGroup: 6, atomRank: 1)
!362 = !DILocation(line: 287, column: 24, scope: !359)
!363 = !DILocation(line: 287, column: 24, scope: !359, atomGroup: 7, atomRank: 2)
!364 = !DILocation(line: 288, column: 17, scope: !359, atomGroup: 8, atomRank: 1)
!365 = !DILocation(line: 290, column: 24, scope: !359)
!366 = !DILocation(line: 290, column: 24, scope: !359, atomGroup: 9, atomRank: 2)
!367 = !DILocation(line: 291, column: 17, scope: !359, atomGroup: 10, atomRank: 1)
!368 = !DILocation(line: 294, column: 17, scope: !359, atomGroup: 12, atomRank: 1)
!369 = !DILocation(line: 297, column: 24, scope: !359, atomGroup: 14, atomRank: 3)
!370 = !DILocation(line: 297, column: 24, scope: !359, atomGroup: 14, atomRank: 2)
!371 = !DILocation(line: 298, column: 50, scope: !359)
!372 = !DILocation(line: 298, column: 71, scope: !359)
!373 = !DILocation(line: 298, column: 78, scope: !359)
!374 = !DILocation(line: 298, column: 32, scope: !359, atomGroup: 15, atomRank: 2)
!375 = !DILocation(line: 298, column: 23, scope: !359)
!376 = !DILocation(line: 298, column: 30, scope: !359, atomGroup: 15, atomRank: 1)
!377 = !DILocation(line: 299, column: 17, scope: !359, atomGroup: 16, atomRank: 1)
!378 = !DILocation(line: 0, scope: !343)
!379 = !DILocation(line: 301, column: 9, scope: !343)
!380 = !DILocation(line: 302, column: 13, scope: !381)
!381 = distinct !DILexicalBlock(scope: !343, file: !2, line: 302, column: 13)
!382 = !DILocation(line: 302, column: 36, scope: !381, atomGroup: 17, atomRank: 2)
!383 = !DILocation(line: 302, column: 36, scope: !381, atomGroup: 17, atomRank: 1)
!384 = !DILocation(line: 303, column: 13, scope: !385)
!385 = distinct !DILexicalBlock(scope: !381, file: !2, line: 302, column: 45)
!386 = !DILocation(line: 304, column: 9, scope: !385)
!387 = !DILocation(line: 305, column: 13, scope: !342)
!388 = !DILocation(line: 305, column: 36, scope: !342, atomGroup: 18, atomRank: 2)
!389 = !DILocation(line: 305, column: 36, scope: !342, atomGroup: 18, atomRank: 1)
!390 = !DILocation(line: 306, column: 17, scope: !340)
!391 = !DILocation(line: 306, column: 48, scope: !340)
!392 = !DILocation(line: 306, column: 54, scope: !340, atomGroup: 19, atomRank: 2)
!393 = !DILocation(line: 306, column: 59, scope: !340, atomGroup: 19, atomRank: 1)
!394 = !DILocation(line: 306, column: 62, scope: !340)
!395 = !DILocation(line: 306, column: 93, scope: !340)
!396 = !DILocation(line: 306, column: 99, scope: !340, atomGroup: 20, atomRank: 2)
!397 = !DILocation(line: 306, column: 59, scope: !340, atomGroup: 20, atomRank: 1)
!398 = !DILocation(line: 307, column: 42, scope: !338)
!399 = !DILocation(line: 307, column: 42, scope: !338, atomGroup: 21, atomRank: 2)
!400 = !DILocation(line: 0, scope: !338)
!401 = !DILocation(line: 307, column: 106, scope: !338)
!402 = !DILocation(line: 308, column: 17, scope: !339)
!403 = !DILocation(line: 308, column: 48, scope: !339)
!404 = !DILocation(line: 308, column: 54, scope: !339, atomGroup: 23, atomRank: 1)
!405 = !DILocation(line: 309, column: 13, scope: !339)
!406 = !DILocation(line: 313, column: 13, scope: !349)
!407 = !DILocation(line: 313, column: 13, scope: !349, atomGroup: 25, atomRank: 2)
!408 = !DILocation(line: 313, column: 13, scope: !349, atomGroup: 25, atomRank: 1)
!409 = !DILocation(line: 314, column: 38, scope: !347, atomGroup: 26, atomRank: 2)
!410 = !DILocation(line: 0, scope: !347)
!411 = !DILocation(line: 314, column: 96, scope: !347)
!412 = !DILocation(line: 315, column: 9, scope: !348)
!413 = !DILocation(line: 316, column: 9, scope: !350)
!414 = !DILocation(line: 317, column: 9, scope: !350)
!415 = !DILocation(line: 318, column: 9, scope: !350)
!416 = !DILocation(line: 319, column: 9, scope: !350)
!417 = !DILocation(line: 320, column: 13, scope: !418)
!418 = distinct !DILexicalBlock(scope: !350, file: !2, line: 320, column: 13)
!419 = !DILocation(line: 320, column: 13, scope: !418, atomGroup: 28, atomRank: 2)
!420 = !DILocation(line: 320, column: 13, scope: !418, atomGroup: 28, atomRank: 1)
!421 = !DILocation(line: 321, column: 13, scope: !422)
!422 = distinct !DILexicalBlock(scope: !418, file: !2, line: 320, column: 42)
!423 = !DILocation(line: 322, column: 9, scope: !422)
!424 = !DILocation(line: 324, column: 1, scope: !306, atomGroup: 29, atomRank: 1)
!425 = !DISubprogram(name: "BtlChar_GetPos", scope: !2, file: !2, line: 62, type: !426, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!426 = !DISubroutineType(types: !427)
!427 = !{!428, !28}
!428 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !314, size: 64)
!429 = !DISubprogram(name: "BtlUtil_WrapAngle", scope: !2, file: !2, line: 113, type: !430, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!430 = !DISubroutineType(types: !431)
!431 = !{!10, !10}
!432 = !DISubprogram(name: "BtlChar_FrameMod", scope: !2, file: !2, line: 60, type: !433, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!433 = !DISubroutineType(types: !434)
!434 = !{!14, !14}
!435 = !DISubprogram(name: "BtlAct_GetIdleFollowUp", scope: !2, file: !2, line: 151, type: !251, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!436 = !DISubprogram(name: "BtlMove_RequestOrbit", scope: !2, file: !2, line: 96, type: !437, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!437 = !DISubroutineType(types: !438)
!438 = !{null, !28, !10, !10}
!439 = !DISubprogram(name: "BtlChar_SetHeldFlag", scope: !2, file: !2, line: 69, type: !257, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!440 = distinct !DISubprogram(name: "BtlAct_ActionE6", scope: !2, file: !2, line: 330, type: !26, scopeLine: 330, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !441, keyInstructions: true)
!441 = !{!442, !443, !444, !445, !446, !447, !453, !454, !460}
!442 = !DILocalVariable(name: "chr", arg: 1, scope: !440, file: !2, line: 330, type: !28)
!443 = !DILocalVariable(name: "phase", arg: 2, scope: !440, file: !2, line: 330, type: !14)
!444 = !DILocalVariable(name: "blend", scope: !440, file: !2, line: 331, type: !10)
!445 = !DILocalVariable(name: "air", scope: !440, file: !2, line: 332, type: !14)
!446 = !DILocalVariable(name: "anim", scope: !440, file: !2, line: 333, type: !14)
!447 = !DILocalVariable(name: "__r2l9", scope: !448, file: !2, line: 355, type: !14)
!448 = distinct !DILexicalBlock(scope: !449, file: !2, line: 355, column: 14)
!449 = distinct !DILexicalBlock(scope: !450, file: !2, line: 354, column: 38)
!450 = distinct !DILexicalBlock(scope: !451, file: !2, line: 354, column: 13)
!451 = distinct !DILexicalBlock(scope: !452, file: !2, line: 353, column: 21)
!452 = distinct !DILexicalBlock(scope: !440, file: !2, line: 353, column: 9)
!453 = !DILocalVariable(name: "__r2l10", scope: !448, file: !2, line: 355, type: !28)
!454 = !DILocalVariable(name: "__r2l11", scope: !455, file: !2, line: 369, type: !14)
!455 = distinct !DILexicalBlock(scope: !456, file: !2, line: 369, column: 14)
!456 = distinct !DILexicalBlock(scope: !457, file: !2, line: 363, column: 55)
!457 = distinct !DILexicalBlock(scope: !458, file: !2, line: 363, column: 13)
!458 = distinct !DILexicalBlock(scope: !459, file: !2, line: 362, column: 21)
!459 = distinct !DILexicalBlock(scope: !440, file: !2, line: 362, column: 9)
!460 = !DILocalVariable(name: "__r2l12", scope: !455, file: !2, line: 369, type: !28)
!461 = !DILocation(line: 0, scope: !440)
!462 = !DILocation(line: 335, column: 15, scope: !463, atomGroup: 1, atomRank: 1)
!463 = distinct !DILexicalBlock(scope: !440, file: !2, line: 335, column: 9)
!464 = !DILocation(line: 337, column: 15, scope: !465, atomGroup: 3, atomRank: 2)
!465 = distinct !DILexicalBlock(scope: !463, file: !2, line: 335, column: 21)
!466 = !DILocation(line: 338, column: 13, scope: !467)
!467 = distinct !DILexicalBlock(scope: !465, file: !2, line: 338, column: 13)
!468 = !DILocation(line: 338, column: 33, scope: !467, atomGroup: 4, atomRank: 2)
!469 = !DILocation(line: 338, column: 33, scope: !467, atomGroup: 4, atomRank: 1)
!470 = !DILocation(line: 341, column: 16, scope: !465)
!471 = !DILocation(line: 341, column: 16, scope: !465, atomGroup: 6, atomRank: 2)
!472 = !DILocation(line: 342, column: 9, scope: !465)
!473 = !DILocation(line: 343, column: 9, scope: !465)
!474 = !DILocation(line: 344, column: 9, scope: !465)
!475 = !DILocation(line: 345, column: 13, scope: !476)
!476 = distinct !DILexicalBlock(scope: !465, file: !2, line: 345, column: 13)
!477 = !DILocation(line: 345, column: 13, scope: !476, atomGroup: 7, atomRank: 2)
!478 = !DILocation(line: 345, column: 13, scope: !476, atomGroup: 7, atomRank: 1)
!479 = !DILocation(line: 346, column: 17, scope: !480)
!480 = distinct !DILexicalBlock(scope: !481, file: !2, line: 346, column: 17)
!481 = distinct !DILexicalBlock(scope: !476, file: !2, line: 345, column: 39)
!482 = !DILocation(line: 346, column: 40, scope: !480)
!483 = !DILocation(line: 346, column: 40, scope: !480, atomGroup: 8, atomRank: 2)
!484 = !DILocation(line: 346, column: 40, scope: !480, atomGroup: 8, atomRank: 1)
!485 = !DILocation(line: 347, column: 17, scope: !486)
!486 = distinct !DILexicalBlock(scope: !480, file: !2, line: 346, column: 50)
!487 = !DILocation(line: 348, column: 13, scope: !486)
!488 = !DILocation(line: 349, column: 17, scope: !489)
!489 = distinct !DILexicalBlock(scope: !480, file: !2, line: 348, column: 20)
!490 = !DILocation(line: 354, column: 13, scope: !450)
!491 = !DILocation(line: 354, column: 13, scope: !450, atomGroup: 10, atomRank: 2)
!492 = !DILocation(line: 354, column: 13, scope: !450, atomGroup: 10, atomRank: 1)
!493 = !DILocation(line: 355, column: 38, scope: !448, atomGroup: 11, atomRank: 2)
!494 = !DILocation(line: 0, scope: !448)
!495 = !DILocation(line: 355, column: 97, scope: !448)
!496 = !DILocation(line: 356, column: 9, scope: !449)
!497 = !DILocation(line: 357, column: 9, scope: !451)
!498 = !DILocation(line: 358, column: 9, scope: !451)
!499 = !DILocation(line: 359, column: 9, scope: !451)
!500 = !DILocation(line: 360, column: 9, scope: !451)
!501 = !DILocation(line: 362, column: 15, scope: !459, atomGroup: 13, atomRank: 1)
!502 = !DILocation(line: 363, column: 29, scope: !457)
!503 = !DILocation(line: 363, column: 27, scope: !457, atomGroup: 14, atomRank: 2)
!504 = !DILocation(line: 363, column: 27, scope: !457, atomGroup: 14, atomRank: 1)
!505 = !DILocation(line: 364, column: 18, scope: !506)
!506 = distinct !DILexicalBlock(scope: !456, file: !2, line: 364, column: 17)
!507 = !DILocation(line: 364, column: 18, scope: !506, atomGroup: 15, atomRank: 2)
!508 = !DILocation(line: 364, column: 17, scope: !506, atomGroup: 15, atomRank: 1)
!509 = !DILocation(line: 365, column: 17, scope: !510)
!510 = distinct !DILexicalBlock(scope: !506, file: !2, line: 364, column: 41)
!511 = !DILocation(line: 366, column: 17, scope: !510)
!512 = !DILocation(line: 367, column: 17, scope: !510)
!513 = !DILocation(line: 368, column: 13, scope: !510)
!514 = !DILocation(line: 369, column: 39, scope: !455, atomGroup: 16, atomRank: 2)
!515 = !DILocation(line: 0, scope: !455)
!516 = !DILocation(line: 369, column: 92, scope: !455)
!517 = !DILocation(line: 370, column: 9, scope: !456)
!518 = !DILocation(line: 373, column: 16, scope: !519, atomGroup: 19, atomRank: 2)
!519 = distinct !DILexicalBlock(scope: !520, file: !2, line: 372, column: 21)
!520 = distinct !DILexicalBlock(scope: !440, file: !2, line: 372, column: 9)
!521 = !DILocation(line: 373, column: 9, scope: !519, atomGroup: 19, atomRank: 1)
!522 = !DILocation(line: 375, column: 1, scope: !440, atomGroup: 20, atomRank: 1)
!523 = !DISubprogram(name: "BtlAct_GetPrev", scope: !2, file: !2, line: 35, type: !251, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!524 = !DISubprogram(name: "BtlAnim_GetFlags", scope: !2, file: !2, line: 45, type: !525, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!525 = !DISubroutineType(types: !526)
!526 = !{!302, !302}
!527 = !DISubprogram(name: "BtlMove_TurnYaw", scope: !2, file: !2, line: 103, type: !254, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!528 = !DISubprogram(name: "BtlAnim_GetProgress", scope: !2, file: !2, line: 49, type: !529, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!529 = !DISubroutineType(types: !530)
!530 = !{!10, !28}
!531 = !DISubprogram(name: "BtlAct_HasQueued", scope: !2, file: !2, line: 33, type: !251, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!532 = !DISubprogram(name: "BtlDecide_Main", scope: !2, file: !2, line: 145, type: !257, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!533 = !DISubprogram(name: "BtlDecide_Attack", scope: !2, file: !2, line: 146, type: !26, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!534 = !DISubprogram(name: "BtlDecide_Common", scope: !2, file: !2, line: 144, type: !26, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!535 = distinct !DISubprogram(name: "BtlAct_ActionE7", scope: !2, file: !2, line: 378, type: !26, scopeLine: 378, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !536, keyInstructions: true)
!536 = !{!537, !538, !539, !540, !544, !545, !546, !555}
!537 = !DILocalVariable(name: "chr", arg: 1, scope: !535, file: !2, line: 378, type: !28)
!538 = !DILocalVariable(name: "phase", arg: 2, scope: !535, file: !2, line: 378, type: !14)
!539 = !DILocalVariable(name: "zero", scope: !535, file: !2, line: 379, type: !10)
!540 = !DILocalVariable(name: "__r2l13", scope: !541, file: !2, line: 383, type: !10)
!541 = distinct !DILexicalBlock(scope: !542, file: !2, line: 383, column: 10)
!542 = distinct !DILexicalBlock(scope: !543, file: !2, line: 381, column: 21)
!543 = distinct !DILexicalBlock(scope: !535, file: !2, line: 381, column: 9)
!544 = !DILocalVariable(name: "__r2l14", scope: !541, file: !2, line: 383, type: !15)
!545 = !DILocalVariable(name: "__r2l15", scope: !541, file: !2, line: 383, type: !28)
!546 = !DILocalVariable(name: "__r2l16", scope: !547, file: !2, line: 394, type: !14)
!547 = distinct !DILexicalBlock(scope: !548, file: !2, line: 394, column: 18)
!548 = distinct !DILexicalBlock(scope: !549, file: !2, line: 393, column: 53)
!549 = distinct !DILexicalBlock(scope: !550, file: !2, line: 393, column: 24)
!550 = distinct !DILexicalBlock(scope: !551, file: !2, line: 391, column: 17)
!551 = distinct !DILexicalBlock(scope: !552, file: !2, line: 390, column: 38)
!552 = distinct !DILexicalBlock(scope: !553, file: !2, line: 390, column: 13)
!553 = distinct !DILexicalBlock(scope: !554, file: !2, line: 389, column: 21)
!554 = distinct !DILexicalBlock(scope: !535, file: !2, line: 389, column: 9)
!555 = !DILocalVariable(name: "__r2l17", scope: !547, file: !2, line: 394, type: !28)
!556 = !DILocation(line: 0, scope: !535)
!557 = !DILocation(line: 381, column: 15, scope: !543, atomGroup: 1, atomRank: 1)
!558 = !DILocation(line: 0, scope: !541)
!559 = !DILocation(line: 383, column: 65, scope: !541)
!560 = !DILocation(line: 383, column: 65, scope: !541, atomGroup: 4, atomRank: 2)
!561 = !DILocation(line: 383, column: 137, scope: !541)
!562 = !DILocation(line: 384, column: 9, scope: !542)
!563 = !DILocation(line: 385, column: 9, scope: !542)
!564 = !DILocation(line: 385, column: 30, scope: !542)
!565 = !DILocation(line: 385, column: 36, scope: !542, atomGroup: 6, atomRank: 1)
!566 = !DILocation(line: 386, column: 9, scope: !542)
!567 = !DILocation(line: 387, column: 9, scope: !542)
!568 = !DILocation(line: 389, column: 15, scope: !554, atomGroup: 7, atomRank: 1)
!569 = !DILocation(line: 390, column: 13, scope: !552)
!570 = !DILocation(line: 390, column: 13, scope: !552, atomGroup: 8, atomRank: 2)
!571 = !DILocation(line: 390, column: 13, scope: !552, atomGroup: 8, atomRank: 1)
!572 = !DILocation(line: 391, column: 17, scope: !550)
!573 = !DILocation(line: 391, column: 17, scope: !550, atomGroup: 9, atomRank: 2)
!574 = !DILocation(line: 391, column: 17, scope: !550, atomGroup: 9, atomRank: 1)
!575 = !DILocation(line: 393, column: 24, scope: !549)
!576 = !DILocation(line: 393, column: 24, scope: !549, atomGroup: 10, atomRank: 2)
!577 = !DILocation(line: 393, column: 24, scope: !549, atomGroup: 10, atomRank: 1)
!578 = !DILocation(line: 394, column: 43, scope: !547, atomGroup: 11, atomRank: 2)
!579 = !DILocation(line: 0, scope: !547)
!580 = !DILocation(line: 395, column: 13, scope: !548)
!581 = !DILocation(line: 0, scope: !550)
!582 = !DILocation(line: 399, column: 9, scope: !553)
!583 = !DILocation(line: 400, column: 9, scope: !553)
!584 = !DILocation(line: 401, column: 9, scope: !553)
!585 = !DILocation(line: 402, column: 5, scope: !553)
!586 = !DILocation(line: 403, column: 1, scope: !535, atomGroup: 13, atomRank: 1)
!587 = distinct !DISubprogram(name: "BtlAct_ActionE8E9", scope: !2, file: !2, line: 406, type: !26, scopeLine: 406, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !588, keyInstructions: true)
!588 = !{!589, !590, !591, !592}
!589 = !DILocalVariable(name: "chr", arg: 1, scope: !587, file: !2, line: 406, type: !28)
!590 = !DILocalVariable(name: "phase", arg: 2, scope: !587, file: !2, line: 406, type: !14)
!591 = !DILocalVariable(name: "air", scope: !587, file: !2, line: 407, type: !14)
!592 = !DILocalVariable(name: "zero", scope: !587, file: !2, line: 408, type: !10)
!593 = !DILocation(line: 0, scope: !587)
!594 = !DILocation(line: 410, column: 15, scope: !595, atomGroup: 1, atomRank: 1)
!595 = distinct !DILexicalBlock(scope: !587, file: !2, line: 410, column: 9)
!596 = !DILocation(line: 411, column: 15, scope: !597, atomGroup: 2, atomRank: 2)
!597 = distinct !DILexicalBlock(scope: !595, file: !2, line: 410, column: 21)
!598 = !DILocation(line: 413, column: 27, scope: !597)
!599 = !DILocation(line: 413, column: 9, scope: !597)
!600 = !DILocation(line: 414, column: 17, scope: !597, atomGroup: 4, atomRank: 2)
!601 = !DILocation(line: 414, column: 9, scope: !597, atomGroup: 4, atomRank: 1)
!602 = !DILocation(line: 416, column: 38, scope: !603)
!603 = distinct !DILexicalBlock(scope: !597, file: !2, line: 414, column: 41)
!604 = !DILocation(line: 416, column: 17, scope: !603)
!605 = !DILocation(line: 417, column: 17, scope: !603)
!606 = !DILocation(line: 419, column: 17, scope: !603, atomGroup: 6, atomRank: 1)
!607 = !DILocation(line: 0, scope: !603)
!608 = !DILocation(line: 424, column: 9, scope: !597)
!609 = !DILocation(line: 425, column: 9, scope: !597)
!610 = !DILocation(line: 426, column: 9, scope: !597)
!611 = !DILocation(line: 428, column: 15, scope: !612, atomGroup: 9, atomRank: 1)
!612 = distinct !DILexicalBlock(scope: !587, file: !2, line: 428, column: 9)
!613 = !DILocation(line: 429, column: 13, scope: !614)
!614 = distinct !DILexicalBlock(scope: !615, file: !2, line: 429, column: 13)
!615 = distinct !DILexicalBlock(scope: !612, file: !2, line: 428, column: 21)
!616 = !DILocation(line: 429, column: 13, scope: !614, atomGroup: 10, atomRank: 2)
!617 = !DILocation(line: 429, column: 13, scope: !614, atomGroup: 10, atomRank: 1)
!618 = !DILocation(line: 430, column: 13, scope: !619)
!619 = distinct !DILexicalBlock(scope: !614, file: !2, line: 429, column: 38)
!620 = !DILocation(line: 431, column: 9, scope: !619)
!621 = !DILocation(line: 432, column: 9, scope: !615)
!622 = !DILocation(line: 433, column: 9, scope: !615)
!623 = !DILocation(line: 434, column: 9, scope: !615)
!624 = !DILocation(line: 435, column: 5, scope: !615)
!625 = !DILocation(line: 436, column: 1, scope: !587, atomGroup: 11, atomRank: 1)
!626 = !DISubprogram(name: "BtlMove_SetDirection", scope: !2, file: !2, line: 97, type: !257, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!627 = distinct !DISubprogram(name: "BtlAct_ActionEA", scope: !2, file: !2, line: 466, type: !26, scopeLine: 466, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !628, keyInstructions: true)
!628 = !{!629, !630}
!629 = !DILocalVariable(name: "chr", arg: 1, scope: !627, file: !2, line: 466, type: !28)
!630 = !DILocalVariable(name: "phase", arg: 2, scope: !627, file: !2, line: 466, type: !14)
!631 = distinct !DIAssignID()
!632 = !DILocalVariable(name: "family", scope: !633, file: !2, line: 449, type: !14)
!633 = distinct !DISubprogram(name: "Port_GuardBreakRevert", scope: !2, file: !2, line: 443, type: !634, scopeLine: 443, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !636, keyInstructions: true)
!634 = !DISubroutineType(types: !635)
!635 = !{!15, !28}
!636 = !{!637, !638, !639, !632, !640, !641, !642, !643, !645}
!637 = !DILocalVariable(name: "chr", arg: 1, scope: !633, file: !2, line: 443, type: !28)
!638 = !DILocalVariable(name: "target", scope: !633, file: !2, line: 447, type: !14)
!639 = !DILocalVariable(name: "current", scope: !633, file: !2, line: 448, type: !14)
!640 = !DILocalVariable(name: "tier", scope: !633, file: !2, line: 449, type: !14)
!641 = !DILocalVariable(name: "df", scope: !633, file: !2, line: 449, type: !14)
!642 = !DILocalVariable(name: "dt", scope: !633, file: !2, line: 449, type: !14)
!643 = !DILocalVariable(name: "__r2l18", scope: !644, file: !2, line: 462, type: !14)
!644 = distinct !DILexicalBlock(scope: !633, file: !2, line: 462, column: 6)
!645 = !DILocalVariable(name: "__r2l19", scope: !644, file: !2, line: 462, type: !28)
!646 = !DILocation(line: 0, scope: !633, inlinedAt: !647)
!647 = distinct !DILocation(line: 479, column: 17, scope: !648)
!648 = distinct !DILexicalBlock(scope: !649, file: !2, line: 479, column: 17)
!649 = distinct !DILexicalBlock(scope: !650, file: !2, line: 477, column: 43)
!650 = distinct !DILexicalBlock(scope: !651, file: !2, line: 477, column: 13)
!651 = distinct !DILexicalBlock(scope: !652, file: !2, line: 476, column: 21)
!652 = distinct !DILexicalBlock(scope: !627, file: !2, line: 476, column: 9)
!653 = distinct !DIAssignID()
!654 = distinct !DIAssignID()
!655 = distinct !DIAssignID()
!656 = !DILocation(line: 0, scope: !627)
!657 = !DILocation(line: 467, column: 15, scope: !658, atomGroup: 1, atomRank: 1)
!658 = distinct !DILexicalBlock(scope: !627, file: !2, line: 467, column: 9)
!659 = !DILocation(line: 468, column: 9, scope: !660)
!660 = distinct !DILexicalBlock(scope: !658, file: !2, line: 467, column: 21)
!661 = !DILocation(line: 470, column: 15, scope: !662, atomGroup: 2, atomRank: 1)
!662 = distinct !DILexicalBlock(scope: !627, file: !2, line: 470, column: 9)
!663 = !DILocation(line: 471, column: 9, scope: !664)
!664 = distinct !DILexicalBlock(scope: !662, file: !2, line: 470, column: 21)
!665 = !DILocation(line: 472, column: 9, scope: !664)
!666 = !DILocation(line: 473, column: 9, scope: !664)
!667 = !DILocation(line: 474, column: 9, scope: !664)
!668 = !DILocation(line: 476, column: 15, scope: !652, atomGroup: 3, atomRank: 1)
!669 = !DILocation(line: 477, column: 14, scope: !650)
!670 = !DILocation(line: 477, column: 14, scope: !650, atomGroup: 4, atomRank: 2)
!671 = !DILocation(line: 477, column: 13, scope: !650, atomGroup: 4, atomRank: 1)
!672 = !DILocation(line: 447, column: 18, scope: !633, inlinedAt: !647, atomGroup: 1, atomRank: 2)
!673 = !DILocation(line: 448, column: 43, scope: !633, inlinedAt: !647)
!674 = !DILocation(line: 448, column: 19, scope: !633, inlinedAt: !647)
!675 = !DILocation(line: 448, column: 19, scope: !633, inlinedAt: !647, atomGroup: 2, atomRank: 2)
!676 = !DILocation(line: 449, column: 5, scope: !633, inlinedAt: !647)
!677 = !DILocation(line: 451, column: 16, scope: !678, inlinedAt: !647, atomGroup: 3, atomRank: 2)
!678 = distinct !DILexicalBlock(scope: !633, file: !2, line: 451, column: 9)
!679 = !DILocation(line: 451, column: 20, scope: !678, inlinedAt: !647, atomGroup: 3, atomRank: 1)
!680 = !DILocation(line: 454, column: 5, scope: !633, inlinedAt: !647)
!681 = !DILocation(line: 455, column: 5, scope: !633, inlinedAt: !647)
!682 = !DILocation(line: 456, column: 9, scope: !683, inlinedAt: !647)
!683 = distinct !DILexicalBlock(scope: !633, file: !2, line: 456, column: 9)
!684 = !DILocation(line: 456, column: 16, scope: !683, inlinedAt: !647, atomGroup: 6, atomRank: 2)
!685 = !DILocation(line: 456, column: 21, scope: !683, inlinedAt: !647, atomGroup: 6, atomRank: 1)
!686 = !DILocation(line: 456, column: 24, scope: !683, inlinedAt: !647)
!687 = !DILocation(line: 456, column: 27, scope: !683, inlinedAt: !647, atomGroup: 7, atomRank: 2)
!688 = !DILocation(line: 456, column: 37, scope: !683, inlinedAt: !647, atomGroup: 7, atomRank: 1)
!689 = !DILocation(line: 459, column: 10, scope: !690, inlinedAt: !647)
!690 = distinct !DILexicalBlock(scope: !633, file: !2, line: 459, column: 9)
!691 = !DILocation(line: 459, column: 10, scope: !690, inlinedAt: !647, atomGroup: 12, atomRank: 2)
!692 = !DILocation(line: 459, column: 9, scope: !690, inlinedAt: !647, atomGroup: 12, atomRank: 1)
!693 = !DILocation(line: 462, column: 31, scope: !644, inlinedAt: !647, atomGroup: 14, atomRank: 2)
!694 = !DILocation(line: 0, scope: !644, inlinedAt: !647)
!695 = !DILocation(line: 462, column: 84, scope: !644, inlinedAt: !647)
!696 = !DILocation(line: 464, column: 1, scope: !633, inlinedAt: !647)
!697 = !DILocation(line: 479, column: 17, scope: !648, atomGroup: 5, atomRank: 1)
!698 = !DILocation(line: 483, column: 13, scope: !649)
!699 = !DILocation(line: 484, column: 9, scope: !649)
!700 = !DILocation(line: 486, column: 1, scope: !627, atomGroup: 7, atomRank: 1)
!701 = !DISubprogram(name: "BtlAnim_AdvanceLoop", scope: !2, file: !2, line: 43, type: !257, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!702 = distinct !DISubprogram(name: "BtlAct_ActionEB", scope: !2, file: !2, line: 489, type: !26, scopeLine: 489, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !703, keyInstructions: true)
!703 = !{!704, !705, !706}
!704 = !DILocalVariable(name: "chr", arg: 1, scope: !702, file: !2, line: 489, type: !28)
!705 = !DILocalVariable(name: "phase", arg: 2, scope: !702, file: !2, line: 489, type: !14)
!706 = !DILocalVariable(name: "work", scope: !702, file: !2, line: 490, type: !13)
!707 = !DILocation(line: 0, scope: !702)
!708 = !DILocation(line: 492, column: 15, scope: !709, atomGroup: 2, atomRank: 1)
!709 = distinct !DILexicalBlock(scope: !702, file: !2, line: 492, column: 9)
!710 = !DILocation(line: 493, column: 9, scope: !711)
!711 = distinct !DILexicalBlock(scope: !709, file: !2, line: 492, column: 21)
!712 = !DILocation(line: 495, column: 15, scope: !713, atomGroup: 3, atomRank: 1)
!713 = distinct !DILexicalBlock(scope: !702, file: !2, line: 495, column: 9)
!714 = !DILocation(line: 490, column: 34, scope: !702, atomGroup: 1, atomRank: 3)
!715 = !DILocation(line: 496, column: 9, scope: !716)
!716 = distinct !DILexicalBlock(scope: !713, file: !2, line: 495, column: 21)
!717 = !DILocation(line: 497, column: 9, scope: !716)
!718 = !DILocation(line: 498, column: 9, scope: !716)
!719 = !DILocation(line: 499, column: 9, scope: !716)
!720 = !DILocation(line: 500, column: 13, scope: !721)
!721 = distinct !DILexicalBlock(scope: !716, file: !2, line: 500, column: 13)
!722 = !DILocation(line: 500, column: 13, scope: !721, atomGroup: 4, atomRank: 2)
!723 = !DILocation(line: 500, column: 13, scope: !721, atomGroup: 4, atomRank: 1)
!724 = !DILocation(line: 501, column: 13, scope: !725)
!725 = distinct !DILexicalBlock(scope: !721, file: !2, line: 500, column: 50)
!726 = !DILocation(line: 502, column: 9, scope: !725)
!727 = !DILocation(line: 504, column: 1, scope: !702, atomGroup: 5, atomRank: 1)
!728 = !DISubprogram(name: "BtlMove_BrakeVertical", scope: !2, file: !2, line: 93, type: !275, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!729 = !DISubprogram(name: "BtlActB_TickMemberChange", scope: !2, file: !2, line: 122, type: !730, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!730 = !DISubroutineType(types: !731)
!731 = !{!14, !28, !732}
!732 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !14, size: 64)
!733 = distinct !DISubprogram(name: "BtlAct_StunHandler", scope: !2, file: !2, line: 507, type: !26, scopeLine: 507, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !734, keyInstructions: true)
!734 = !{!735, !736, !737, !743}
!735 = !DILocalVariable(name: "chr", arg: 1, scope: !733, file: !2, line: 507, type: !28)
!736 = !DILocalVariable(name: "phase", arg: 2, scope: !733, file: !2, line: 507, type: !14)
!737 = !DILocalVariable(name: "__r2l20", scope: !738, file: !2, line: 519, type: !14)
!738 = distinct !DILexicalBlock(scope: !739, file: !2, line: 519, column: 14)
!739 = distinct !DILexicalBlock(scope: !740, file: !2, line: 518, column: 31)
!740 = distinct !DILexicalBlock(scope: !741, file: !2, line: 518, column: 13)
!741 = distinct !DILexicalBlock(scope: !742, file: !2, line: 517, column: 21)
!742 = distinct !DILexicalBlock(scope: !733, file: !2, line: 517, column: 9)
!743 = !DILocalVariable(name: "__r2l21", scope: !738, file: !2, line: 519, type: !28)
!744 = !DILocation(line: 0, scope: !733)
!745 = !DILocation(line: 508, column: 15, scope: !746, atomGroup: 1, atomRank: 1)
!746 = distinct !DILexicalBlock(scope: !733, file: !2, line: 508, column: 9)
!747 = !DILocation(line: 509, column: 9, scope: !748)
!748 = distinct !DILexicalBlock(scope: !746, file: !2, line: 508, column: 21)
!749 = !DILocation(line: 511, column: 15, scope: !750, atomGroup: 2, atomRank: 1)
!750 = distinct !DILexicalBlock(scope: !733, file: !2, line: 511, column: 9)
!751 = !DILocation(line: 512, column: 9, scope: !752)
!752 = distinct !DILexicalBlock(scope: !750, file: !2, line: 511, column: 21)
!753 = !DILocation(line: 513, column: 9, scope: !752)
!754 = !DILocation(line: 514, column: 9, scope: !752)
!755 = !DILocation(line: 515, column: 9, scope: !752)
!756 = !DILocation(line: 517, column: 15, scope: !742, atomGroup: 3, atomRank: 1)
!757 = !DILocation(line: 518, column: 18, scope: !740)
!758 = !DILocation(line: 518, column: 25, scope: !740, atomGroup: 4, atomRank: 2)
!759 = !DILocation(line: 518, column: 25, scope: !740, atomGroup: 4, atomRank: 1)
!760 = !DILocation(line: 519, column: 39, scope: !738, atomGroup: 5, atomRank: 2)
!761 = !DILocation(line: 0, scope: !738)
!762 = !DILocation(line: 519, column: 98, scope: !738)
!763 = !DILocation(line: 520, column: 9, scope: !739)
!764 = !DILocation(line: 522, column: 1, scope: !733, atomGroup: 7, atomRank: 1)
!765 = distinct !DISubprogram(name: "BtlAct_AirStunHandler", scope: !2, file: !2, line: 525, type: !26, scopeLine: 525, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !766, keyInstructions: true)
!766 = !{!767, !768, !769, !773, !774, !775, !778, !784}
!767 = !DILocalVariable(name: "chr", arg: 1, scope: !765, file: !2, line: 525, type: !28)
!768 = !DILocalVariable(name: "phase", arg: 2, scope: !765, file: !2, line: 525, type: !14)
!769 = !DILocalVariable(name: "__r2l22", scope: !770, file: !2, line: 527, type: !12)
!770 = distinct !DILexicalBlock(scope: !771, file: !2, line: 527, column: 10)
!771 = distinct !DILexicalBlock(scope: !772, file: !2, line: 526, column: 21)
!772 = distinct !DILexicalBlock(scope: !765, file: !2, line: 526, column: 9)
!773 = !DILocalVariable(name: "__r2l23", scope: !770, file: !2, line: 527, type: !15)
!774 = !DILocalVariable(name: "__r2l24", scope: !770, file: !2, line: 527, type: !28)
!775 = !DILocalVariable(name: "accel", scope: !776, file: !2, line: 530, type: !10)
!776 = distinct !DILexicalBlock(scope: !777, file: !2, line: 529, column: 21)
!777 = distinct !DILexicalBlock(scope: !765, file: !2, line: 529, column: 9)
!778 = !DILocalVariable(name: "__r2l25", scope: !779, file: !2, line: 545, type: !14)
!779 = distinct !DILexicalBlock(scope: !780, file: !2, line: 545, column: 14)
!780 = distinct !DILexicalBlock(scope: !781, file: !2, line: 544, column: 31)
!781 = distinct !DILexicalBlock(scope: !782, file: !2, line: 544, column: 13)
!782 = distinct !DILexicalBlock(scope: !783, file: !2, line: 543, column: 21)
!783 = distinct !DILexicalBlock(scope: !765, file: !2, line: 543, column: 9)
!784 = !DILocalVariable(name: "__r2l26", scope: !779, file: !2, line: 545, type: !28)
!785 = !DILocation(line: 0, scope: !765)
!786 = !DILocation(line: 526, column: 15, scope: !772, atomGroup: 1, atomRank: 1)
!787 = !DILocation(line: 0, scope: !770)
!788 = !DILocation(line: 527, column: 67, scope: !770)
!789 = !DILocation(line: 527, column: 67, scope: !770, atomGroup: 3, atomRank: 2)
!790 = !DILocation(line: 527, column: 139, scope: !770)
!791 = !DILocation(line: 529, column: 15, scope: !777, atomGroup: 5, atomRank: 1)
!792 = !DILocation(line: 532, column: 9, scope: !776)
!793 = !DILocation(line: 0, scope: !776)
!794 = !DILocation(line: 534, column: 9, scope: !776)
!795 = !DILocation(line: 535, column: 13, scope: !796)
!796 = distinct !DILexicalBlock(scope: !776, file: !2, line: 535, column: 13)
!797 = !DILocation(line: 535, column: 13, scope: !796, atomGroup: 7, atomRank: 2)
!798 = !DILocation(line: 535, column: 13, scope: !796, atomGroup: 7, atomRank: 1)
!799 = !DILocation(line: 536, column: 13, scope: !800)
!800 = distinct !DILexicalBlock(scope: !796, file: !2, line: 535, column: 42)
!801 = !DILocation(line: 537, column: 9, scope: !800)
!802 = !DILocation(line: 538, column: 13, scope: !803)
!803 = distinct !DILexicalBlock(scope: !796, file: !2, line: 537, column: 16)
!804 = !DILocation(line: 540, column: 9, scope: !776)
!805 = !DILocation(line: 541, column: 9, scope: !776)
!806 = !DILocation(line: 543, column: 15, scope: !783, atomGroup: 8, atomRank: 1)
!807 = !DILocation(line: 544, column: 18, scope: !781)
!808 = !DILocation(line: 544, column: 25, scope: !781, atomGroup: 9, atomRank: 2)
!809 = !DILocation(line: 544, column: 25, scope: !781, atomGroup: 9, atomRank: 1)
!810 = !DILocation(line: 545, column: 39, scope: !779, atomGroup: 10, atomRank: 2)
!811 = !DILocation(line: 0, scope: !779)
!812 = !DILocation(line: 545, column: 96, scope: !779)
!813 = !DILocation(line: 546, column: 9, scope: !780)
!814 = !DILocation(line: 548, column: 1, scope: !765, atomGroup: 12, atomRank: 1)
!815 = !DISubprogram(name: "BtlMove_MoveVertical", scope: !2, file: !2, line: 95, type: !437, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!816 = !DISubprogram(name: "BtlMove_Fall", scope: !2, file: !2, line: 94, type: !275, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!817 = distinct !DISubprogram(name: "BtlAct_GrowSearchWindow", scope: !2, file: !2, line: 555, type: !818, scopeLine: 555, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !820, keyInstructions: true)
!818 = !DISubroutineType(types: !819)
!819 = !{!14, !28, !10}
!820 = !{!821, !822, !823, !824, !825, !826}
!821 = !DILocalVariable(name: "chr", arg: 1, scope: !817, file: !2, line: 555, type: !28)
!822 = !DILocalVariable(name: "limit", arg: 2, scope: !817, file: !2, line: 555, type: !10)
!823 = !DILocalVariable(name: "slow", scope: !817, file: !2, line: 556, type: !14)
!824 = !DILocalVariable(name: "dAngle", scope: !817, file: !2, line: 557, type: !10)
!825 = !DILocalVariable(name: "dRange", scope: !817, file: !2, line: 558, type: !10)
!826 = !DILocalVariable(name: "old", scope: !817, file: !2, line: 559, type: !10)
!827 = !DILocation(line: 0, scope: !817)
!828 = !DILocation(line: 561, column: 13, scope: !817)
!829 = !DILocation(line: 562, column: 14, scope: !817, atomGroup: 2, atomRank: 2)
!830 = !DILocation(line: 563, column: 14, scope: !817, atomGroup: 3, atomRank: 2)
!831 = !DILocation(line: 564, column: 9, scope: !832, atomGroup: 4, atomRank: 2)
!832 = distinct !DILexicalBlock(scope: !817, file: !2, line: 564, column: 9)
!833 = !DILocation(line: 564, column: 9, scope: !832, atomGroup: 4, atomRank: 1)
!834 = !DILocation(line: 568, column: 16, scope: !817)
!835 = !DILocation(line: 568, column: 16, scope: !817, atomGroup: 7, atomRank: 2)
!836 = !DILocation(line: 569, column: 23, scope: !817, atomGroup: 8, atomRank: 2)
!837 = !DILocation(line: 570, column: 23, scope: !838, atomGroup: 9, atomRank: 2)
!838 = distinct !DILexicalBlock(scope: !817, file: !2, line: 570, column: 9)
!839 = !DILocation(line: 570, column: 23, scope: !838, atomGroup: 9, atomRank: 1)
!840 = !DILocation(line: 573, column: 10, scope: !817)
!841 = !DILocation(line: 573, column: 17, scope: !817)
!842 = !DILocation(line: 573, column: 17, scope: !817, atomGroup: 11, atomRank: 2)
!843 = !DILocation(line: 574, column: 22, scope: !844, atomGroup: 12, atomRank: 2)
!844 = distinct !DILexicalBlock(scope: !817, file: !2, line: 574, column: 9)
!845 = !DILocation(line: 574, column: 22, scope: !844, atomGroup: 12, atomRank: 1)
!846 = !DILocation(line: 577, column: 13, scope: !847, atomGroup: 14, atomRank: 2)
!847 = distinct !DILexicalBlock(scope: !817, file: !2, line: 577, column: 9)
!848 = !DILocation(line: 577, column: 21, scope: !847, atomGroup: 14, atomRank: 1)
!849 = !DILocation(line: 581, column: 1, scope: !817, atomGroup: 18, atomRank: 1)
!850 = !DISubprogram(name: "BtlOpp_GetParamWord0", scope: !2, file: !2, line: 107, type: !251, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!851 = !DISubprogram(name: "BtlParam_GetTypeValueA", scope: !2, file: !2, line: 134, type: !529, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!852 = !DISubprogram(name: "BtlParam_GetTypeValueB", scope: !2, file: !2, line: 143, type: !529, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!853 = distinct !DISubprogram(name: "BtlAct_IsOppInSearchWindow", scope: !2, file: !2, line: 588, type: !251, scopeLine: 588, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !854, keyInstructions: true)
!854 = !{!855, !856, !857, !858, !859}
!855 = !DILocalVariable(name: "chr", arg: 1, scope: !853, file: !2, line: 588, type: !28)
!856 = !DILocalVariable(name: "ret", scope: !853, file: !2, line: 589, type: !14)
!857 = !DILocalVariable(name: "flag", scope: !853, file: !2, line: 590, type: !14)
!858 = !DILocalVariable(name: "dist", scope: !853, file: !2, line: 591, type: !10)
!859 = !DILocalVariable(name: "yaw", scope: !853, file: !2, line: 592, type: !10)
!860 = !DILocation(line: 0, scope: !853)
!861 = !DILocation(line: 594, column: 9, scope: !862)
!862 = distinct !DILexicalBlock(scope: !853, file: !2, line: 594, column: 9)
!863 = !DILocation(line: 594, column: 9, scope: !862, atomGroup: 2, atomRank: 2)
!864 = !DILocation(line: 594, column: 9, scope: !862, atomGroup: 2, atomRank: 1)
!865 = !DILocation(line: 597, column: 5, scope: !853)
!866 = !DILocation(line: 598, column: 12, scope: !853, atomGroup: 4, atomRank: 2)
!867 = !DILocation(line: 599, column: 12, scope: !853, atomGroup: 5, atomRank: 2)
!868 = !DILocation(line: 600, column: 27, scope: !853)
!869 = !DILocation(line: 600, column: 11, scope: !853, atomGroup: 6, atomRank: 2)
!870 = !DILocation(line: 601, column: 21, scope: !871)
!871 = distinct !DILexicalBlock(scope: !853, file: !2, line: 601, column: 9)
!872 = !DILocation(line: 601, column: 13, scope: !871, atomGroup: 7, atomRank: 2)
!873 = !DILocation(line: 601, column: 13, scope: !871, atomGroup: 7, atomRank: 1)
!874 = !DILocation(line: 602, column: 25, scope: !875)
!875 = distinct !DILexicalBlock(scope: !876, file: !2, line: 602, column: 13)
!876 = distinct !DILexicalBlock(scope: !871, file: !2, line: 601, column: 29)
!877 = !DILocation(line: 602, column: 56, scope: !875)
!878 = !DILocation(line: 602, column: 50, scope: !875)
!879 = !DILocation(line: 602, column: 73, scope: !875)
!880 = !DILocation(line: 602, column: 89, scope: !875)
!881 = !DILocation(line: 602, column: 32, scope: !875)
!882 = !DILocation(line: 602, column: 18, scope: !875, atomGroup: 8, atomRank: 2)
!883 = !DILocation(line: 602, column: 18, scope: !875, atomGroup: 8, atomRank: 1)
!884 = !DILocation(line: 603, column: 24, scope: !885, atomGroup: 9, atomRank: 3)
!885 = distinct !DILexicalBlock(scope: !875, file: !2, line: 602, column: 107)
!886 = !DILocation(line: 604, column: 17, scope: !887)
!887 = distinct !DILexicalBlock(scope: !885, file: !2, line: 604, column: 17)
!888 = !DILocation(line: 604, column: 17, scope: !887, atomGroup: 10, atomRank: 2)
!889 = !DILocation(line: 604, column: 17, scope: !887, atomGroup: 10, atomRank: 1)
!890 = !DILocation(line: 605, column: 21, scope: !891)
!891 = distinct !DILexicalBlock(scope: !892, file: !2, line: 605, column: 21)
!892 = distinct !DILexicalBlock(scope: !887, file: !2, line: 604, column: 50)
!893 = !DILocation(line: 605, column: 40, scope: !891, atomGroup: 11, atomRank: 2)
!894 = !DILocation(line: 605, column: 40, scope: !891, atomGroup: 11, atomRank: 1)
!895 = !DILocation(line: 611, column: 5, scope: !853, atomGroup: 13, atomRank: 1)
!896 = !DILocation(line: 612, column: 1, scope: !853, atomGroup: 14, atomRank: 1)
!897 = !DISubprogram(name: "BtlOpp_GetDistanceXZ", scope: !2, file: !2, line: 105, type: !529, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!898 = !DISubprogram(name: "BtlOpp_GetYawFromFacing", scope: !2, file: !2, line: 109, type: !529, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!899 = !DISubprogram(name: "BtlMember_HasAbility", scope: !2, file: !2, line: 84, type: !26, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!900 = !DISubprogram(name: "BtlAnim_GetId", scope: !2, file: !2, line: 47, type: !251, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!901 = distinct !DISubprogram(name: "BtlAct_SearchHandler", scope: !2, file: !2, line: 620, type: !26, scopeLine: 620, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !902, keyInstructions: true)
!902 = !{!903, !904, !905, !906, !910}
!903 = !DILocalVariable(name: "chr", arg: 1, scope: !901, file: !2, line: 620, type: !28)
!904 = !DILocalVariable(name: "phase", arg: 2, scope: !901, file: !2, line: 620, type: !14)
!905 = !DILocalVariable(name: "grow", scope: !901, file: !2, line: 621, type: !14)
!906 = !DILocalVariable(name: "__r2l27", scope: !907, file: !2, line: 677, type: !14)
!907 = distinct !DILexicalBlock(scope: !908, file: !2, line: 677, column: 10)
!908 = distinct !DILexicalBlock(scope: !909, file: !2, line: 673, column: 21)
!909 = distinct !DILexicalBlock(scope: !901, file: !2, line: 673, column: 9)
!910 = !DILocalVariable(name: "__r2l28", scope: !907, file: !2, line: 677, type: !28)
!911 = !DILocation(line: 0, scope: !901)
!912 = !DILocation(line: 623, column: 15, scope: !913, atomGroup: 1, atomRank: 1)
!913 = distinct !DILexicalBlock(scope: !901, file: !2, line: 623, column: 9)
!914 = !DILocation(line: 624, column: 13, scope: !915)
!915 = distinct !DILexicalBlock(scope: !916, file: !2, line: 624, column: 13)
!916 = distinct !DILexicalBlock(scope: !913, file: !2, line: 623, column: 21)
!917 = !DILocation(line: 624, column: 13, scope: !915, atomGroup: 2, atomRank: 2)
!918 = !DILocation(line: 624, column: 13, scope: !915, atomGroup: 2, atomRank: 1)
!919 = !DILocation(line: 625, column: 13, scope: !920)
!920 = distinct !DILexicalBlock(scope: !915, file: !2, line: 624, column: 39)
!921 = !DILocation(line: 626, column: 9, scope: !920)
!922 = !DILocation(line: 627, column: 13, scope: !923)
!923 = distinct !DILexicalBlock(scope: !915, file: !2, line: 626, column: 16)
!924 = !DILocation(line: 632, column: 17, scope: !925, atomGroup: 5, atomRank: 2)
!925 = distinct !DILexicalBlock(scope: !926, file: !2, line: 630, column: 21)
!926 = distinct !DILexicalBlock(scope: !901, file: !2, line: 630, column: 9)
!927 = !DILocation(line: 632, column: 9, scope: !925, atomGroup: 5, atomRank: 1)
!928 = !DILocation(line: 634, column: 17, scope: !929)
!929 = distinct !DILexicalBlock(scope: !925, file: !2, line: 632, column: 37)
!930 = !DILocation(line: 635, column: 37, scope: !931)
!931 = distinct !DILexicalBlock(scope: !929, file: !2, line: 635, column: 21)
!932 = !DILocation(line: 635, column: 35, scope: !931, atomGroup: 6, atomRank: 2)
!933 = !DILocation(line: 635, column: 35, scope: !931, atomGroup: 6, atomRank: 1)
!934 = !DILocation(line: 640, column: 17, scope: !929)
!935 = !DILocation(line: 642, column: 17, scope: !929, atomGroup: 10, atomRank: 1)
!936 = !DILocation(line: 0, scope: !817, inlinedAt: !937)
!937 = distinct !DILocation(line: 645, column: 17, scope: !938)
!938 = distinct !DILexicalBlock(scope: !939, file: !2, line: 645, column: 17)
!939 = distinct !DILexicalBlock(scope: !940, file: !2, line: 644, column: 19)
!940 = distinct !DILexicalBlock(scope: !925, file: !2, line: 644, column: 13)
!941 = !DILocation(line: 561, column: 13, scope: !817, inlinedAt: !937)
!942 = !DILocation(line: 562, column: 14, scope: !817, inlinedAt: !937, atomGroup: 2, atomRank: 2)
!943 = !DILocation(line: 563, column: 14, scope: !817, inlinedAt: !937, atomGroup: 3, atomRank: 2)
!944 = !DILocation(line: 564, column: 9, scope: !832, inlinedAt: !937, atomGroup: 4, atomRank: 2)
!945 = !DILocation(line: 564, column: 9, scope: !832, inlinedAt: !937, atomGroup: 4, atomRank: 1)
!946 = !DILocation(line: 568, column: 16, scope: !817, inlinedAt: !937)
!947 = !DILocation(line: 568, column: 16, scope: !817, inlinedAt: !937, atomGroup: 7, atomRank: 2)
!948 = !DILocation(line: 569, column: 23, scope: !817, inlinedAt: !937, atomGroup: 8, atomRank: 2)
!949 = !DILocation(line: 570, column: 23, scope: !838, inlinedAt: !937, atomGroup: 9, atomRank: 2)
!950 = !DILocation(line: 570, column: 23, scope: !838, inlinedAt: !937, atomGroup: 9, atomRank: 1)
!951 = !DILocation(line: 573, column: 10, scope: !817, inlinedAt: !937)
!952 = !DILocation(line: 573, column: 17, scope: !817, inlinedAt: !937)
!953 = !DILocation(line: 573, column: 17, scope: !817, inlinedAt: !937, atomGroup: 11, atomRank: 2)
!954 = !DILocation(line: 574, column: 22, scope: !844, inlinedAt: !937, atomGroup: 12, atomRank: 2)
!955 = !DILocation(line: 574, column: 22, scope: !844, inlinedAt: !937, atomGroup: 12, atomRank: 1)
!956 = !DILocation(line: 577, column: 13, scope: !847, inlinedAt: !937, atomGroup: 14, atomRank: 2)
!957 = !DILocation(line: 645, column: 17, scope: !938, atomGroup: 12, atomRank: 2)
!958 = !DILocation(line: 645, column: 17, scope: !938, atomGroup: 12, atomRank: 1)
!959 = !DILocation(line: 646, column: 17, scope: !960)
!960 = distinct !DILexicalBlock(scope: !938, file: !2, line: 645, column: 62)
!961 = !DILocation(line: 647, column: 13, scope: !960)
!962 = !DILocation(line: 649, column: 13, scope: !963)
!963 = distinct !DILexicalBlock(scope: !925, file: !2, line: 649, column: 13)
!964 = !DILocation(line: 649, column: 13, scope: !963, atomGroup: 13, atomRank: 2)
!965 = !DILocation(line: 649, column: 13, scope: !963, atomGroup: 13, atomRank: 1)
!966 = !DILocation(line: 650, column: 13, scope: !967)
!967 = distinct !DILexicalBlock(scope: !963, file: !2, line: 649, column: 46)
!968 = !DILocation(line: 651, column: 13, scope: !967)
!969 = !DILocation(line: 652, column: 13, scope: !967)
!970 = !DILocation(line: 653, column: 13, scope: !967)
!971 = !DILocation(line: 654, column: 18, scope: !972)
!972 = distinct !DILexicalBlock(scope: !967, file: !2, line: 654, column: 17)
!973 = !DILocation(line: 654, column: 18, scope: !972, atomGroup: 14, atomRank: 2)
!974 = !DILocation(line: 654, column: 17, scope: !972, atomGroup: 14, atomRank: 1)
!975 = !DILocation(line: 655, column: 17, scope: !976)
!976 = distinct !DILexicalBlock(scope: !972, file: !2, line: 654, column: 47)
!977 = !DILocation(line: 656, column: 13, scope: !976)
!978 = !DILocation(line: 658, column: 9, scope: !925)
!979 = !DILocation(line: 659, column: 9, scope: !925)
!980 = !DILocation(line: 660, column: 9, scope: !925)
!981 = !DILocation(line: 661, column: 9, scope: !925)
!982 = !DILocation(line: 662, column: 9, scope: !925)
!983 = !DILocation(line: 663, column: 13, scope: !984)
!984 = distinct !DILexicalBlock(scope: !925, file: !2, line: 663, column: 13)
!985 = !DILocation(line: 663, column: 13, scope: !984, atomGroup: 15, atomRank: 2)
!986 = !DILocation(line: 663, column: 13, scope: !984, atomGroup: 15, atomRank: 1)
!987 = !DILocation(line: 664, column: 13, scope: !988)
!988 = distinct !DILexicalBlock(scope: !984, file: !2, line: 663, column: 42)
!989 = !DILocation(line: 665, column: 9, scope: !988)
!990 = !DILocation(line: 666, column: 13, scope: !991)
!991 = distinct !DILexicalBlock(scope: !925, file: !2, line: 666, column: 13)
!992 = !DILocation(line: 666, column: 13, scope: !991, atomGroup: 16, atomRank: 2)
!993 = !DILocation(line: 666, column: 13, scope: !991, atomGroup: 16, atomRank: 1)
!994 = !DILocation(line: 667, column: 13, scope: !995)
!995 = distinct !DILexicalBlock(scope: !991, file: !2, line: 666, column: 41)
!996 = !DILocation(line: 668, column: 9, scope: !995)
!997 = !DILocation(line: 669, column: 13, scope: !998)
!998 = distinct !DILexicalBlock(scope: !925, file: !2, line: 669, column: 13)
!999 = !DILocation(line: 669, column: 13, scope: !998, atomGroup: 17, atomRank: 2)
!1000 = !DILocation(line: 669, column: 13, scope: !998, atomGroup: 17, atomRank: 1)
!1001 = !DILocation(line: 670, column: 13, scope: !1002)
!1002 = distinct !DILexicalBlock(scope: !998, file: !2, line: 669, column: 39)
!1003 = !DILocation(line: 671, column: 9, scope: !1002)
!1004 = !DILocation(line: 674, column: 9, scope: !908)
!1005 = !DILocation(line: 675, column: 9, scope: !908)
!1006 = !DILocation(line: 676, column: 9, scope: !908)
!1007 = !DILocation(line: 677, column: 35, scope: !907, atomGroup: 19, atomRank: 2)
!1008 = !DILocation(line: 0, scope: !907)
!1009 = !DILocation(line: 677, column: 88, scope: !907)
!1010 = !DILocation(line: 679, column: 15, scope: !1011, atomGroup: 21, atomRank: 1)
!1011 = distinct !DILexicalBlock(scope: !901, file: !2, line: 679, column: 9)
!1012 = !DILocation(line: 680, column: 14, scope: !1013)
!1013 = distinct !DILexicalBlock(scope: !1011, file: !2, line: 679, column: 21)
!1014 = !DILocation(line: 680, column: 21, scope: !1013, atomGroup: 22, atomRank: 1)
!1015 = !DILocation(line: 681, column: 14, scope: !1013)
!1016 = !DILocation(line: 681, column: 21, scope: !1013, atomGroup: 23, atomRank: 1)
!1017 = !DILocation(line: 682, column: 5, scope: !1013)
!1018 = !DILocation(line: 683, column: 1, scope: !901, atomGroup: 24, atomRank: 1)
!1019 = !DISubprogram(name: "BtlParam_IsType2to4", scope: !2, file: !2, line: 135, type: !251, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1020 = !DISubprogram(name: "BtlAnim_AdvanceThen", scope: !2, file: !2, line: 44, type: !1021, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1021 = !DISubroutineType(types: !1022)
!1022 = !{!14, !28, !14, !10, !14}
!1023 = distinct !DISubprogram(name: "BtlAct_ChargeHandler", scope: !2, file: !2, line: 692, type: !26, scopeLine: 692, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !1024, keyInstructions: true)
!1024 = !{!1025, !1026, !1027, !1028, !1029, !1030, !1031, !1038, !1039, !1041, !1042, !1048, !1049, !1053, !1054, !1058, !1059, !1065}
!1025 = !DILocalVariable(name: "chr", arg: 1, scope: !1023, file: !2, line: 692, type: !28)
!1026 = !DILocalVariable(name: "phase", arg: 2, scope: !1023, file: !2, line: 692, type: !14)
!1027 = !DILocalVariable(name: "dir", scope: !1023, file: !2, line: 693, type: !79)
!1028 = !DILocalVariable(name: "yaw", scope: !1023, file: !2, line: 694, type: !10)
!1029 = !DILocalVariable(name: "accel", scope: !1023, file: !2, line: 695, type: !10)
!1030 = !DILocalVariable(name: "amount", scope: !1023, file: !2, line: 696, type: !14)
!1031 = !DILocalVariable(name: "__r2l29", scope: !1032, file: !2, line: 705, type: !14)
!1032 = distinct !DILexicalBlock(scope: !1033, file: !2, line: 705, column: 22)
!1033 = distinct !DILexicalBlock(scope: !1034, file: !2, line: 704, column: 71)
!1034 = distinct !DILexicalBlock(scope: !1035, file: !2, line: 704, column: 21)
!1035 = distinct !DILexicalBlock(scope: !1036, file: !2, line: 702, column: 37)
!1036 = distinct !DILexicalBlock(scope: !1037, file: !2, line: 701, column: 21)
!1037 = distinct !DILexicalBlock(scope: !1023, file: !2, line: 701, column: 9)
!1038 = !DILocalVariable(name: "__r2l30", scope: !1032, file: !2, line: 705, type: !28)
!1039 = !DILocalVariable(name: "__r2l31", scope: !1040, file: !2, line: 711, type: !14)
!1040 = distinct !DILexicalBlock(scope: !1035, file: !2, line: 711, column: 18)
!1041 = !DILocalVariable(name: "__r2l32", scope: !1040, file: !2, line: 711, type: !28)
!1042 = !DILocalVariable(name: "__r2l33", scope: !1043, file: !2, line: 733, type: !14)
!1043 = distinct !DILexicalBlock(scope: !1044, file: !2, line: 733, column: 26)
!1044 = distinct !DILexicalBlock(scope: !1045, file: !2, line: 732, column: 58)
!1045 = distinct !DILexicalBlock(scope: !1046, file: !2, line: 732, column: 25)
!1046 = distinct !DILexicalBlock(scope: !1047, file: !2, line: 731, column: 46)
!1047 = distinct !DILexicalBlock(scope: !1035, file: !2, line: 731, column: 21)
!1048 = !DILocalVariable(name: "__r2l34", scope: !1043, file: !2, line: 733, type: !28)
!1049 = !DILocalVariable(name: "__r2l35", scope: !1050, file: !2, line: 743, type: !14)
!1050 = distinct !DILexicalBlock(scope: !1051, file: !2, line: 743, column: 22)
!1051 = distinct !DILexicalBlock(scope: !1052, file: !2, line: 738, column: 52)
!1052 = distinct !DILexicalBlock(scope: !1035, file: !2, line: 738, column: 21)
!1053 = !DILocalVariable(name: "__r2l36", scope: !1050, file: !2, line: 743, type: !28)
!1054 = !DILocalVariable(name: "__r2l37", scope: !1055, file: !2, line: 752, type: !14)
!1055 = distinct !DILexicalBlock(scope: !1056, file: !2, line: 752, column: 22)
!1056 = distinct !DILexicalBlock(scope: !1057, file: !2, line: 751, column: 46)
!1057 = distinct !DILexicalBlock(scope: !1035, file: !2, line: 751, column: 21)
!1058 = !DILocalVariable(name: "__r2l38", scope: !1055, file: !2, line: 752, type: !28)
!1059 = !DILocalVariable(name: "__r2l39", scope: !1060, file: !2, line: 786, type: !14)
!1060 = distinct !DILexicalBlock(scope: !1061, file: !2, line: 786, column: 14)
!1061 = distinct !DILexicalBlock(scope: !1062, file: !2, line: 780, column: 75)
!1062 = distinct !DILexicalBlock(scope: !1063, file: !2, line: 780, column: 13)
!1063 = distinct !DILexicalBlock(scope: !1064, file: !2, line: 779, column: 21)
!1064 = distinct !DILexicalBlock(scope: !1023, file: !2, line: 779, column: 9)
!1065 = !DILocalVariable(name: "__r2l40", scope: !1060, file: !2, line: 786, type: !28)
!1066 = distinct !DIAssignID()
!1067 = !DILocation(line: 0, scope: !1023)
!1068 = !DILocation(line: 693, column: 5, scope: !1023)
!1069 = !DILocation(line: 698, column: 15, scope: !1070, atomGroup: 1, atomRank: 1)
!1070 = distinct !DILexicalBlock(scope: !1023, file: !2, line: 698, column: 9)
!1071 = !DILocation(line: 699, column: 9, scope: !1072)
!1072 = distinct !DILexicalBlock(scope: !1070, file: !2, line: 698, column: 21)
!1073 = !DILocation(line: 701, column: 15, scope: !1037, atomGroup: 2, atomRank: 1)
!1074 = !DILocation(line: 702, column: 17, scope: !1036, atomGroup: 3, atomRank: 2)
!1075 = !DILocation(line: 702, column: 9, scope: !1036, atomGroup: 3, atomRank: 1)
!1076 = !DILocation(line: 704, column: 21, scope: !1034)
!1077 = !DILocation(line: 704, column: 21, scope: !1034, atomGroup: 4, atomRank: 2)
!1078 = !DILocation(line: 704, column: 21, scope: !1034, atomGroup: 4, atomRank: 1)
!1079 = !DILocation(line: 705, column: 47, scope: !1032, atomGroup: 5, atomRank: 2)
!1080 = !DILocation(line: 0, scope: !1032)
!1081 = !DILocation(line: 705, column: 112, scope: !1032)
!1082 = !DILocation(line: 706, column: 21, scope: !1033)
!1083 = !DILocation(line: 707, column: 17, scope: !1033)
!1084 = !DILocation(line: 710, column: 17, scope: !1035)
!1085 = !DILocation(line: 711, column: 43, scope: !1040, atomGroup: 8, atomRank: 2)
!1086 = !DILocation(line: 0, scope: !1040)
!1087 = !DILocation(line: 711, column: 107, scope: !1040)
!1088 = !DILocation(line: 712, column: 17, scope: !1035)
!1089 = !DILocation(line: 713, column: 17, scope: !1035)
!1090 = !DILocation(line: 714, column: 21, scope: !1091)
!1091 = distinct !DILexicalBlock(scope: !1035, file: !2, line: 714, column: 21)
!1092 = !DILocation(line: 714, column: 43, scope: !1091, atomGroup: 10, atomRank: 2)
!1093 = !DILocation(line: 714, column: 43, scope: !1091, atomGroup: 10, atomRank: 1)
!1094 = !DILocation(line: 715, column: 27, scope: !1095)
!1095 = distinct !DILexicalBlock(scope: !1091, file: !2, line: 714, column: 52)
!1096 = !DILocation(line: 715, column: 52, scope: !1095)
!1097 = !DILocation(line: 715, column: 52, scope: !1095, atomGroup: 11, atomRank: 2)
!1098 = !DILocation(line: 716, column: 30, scope: !1095)
!1099 = !DILocation(line: 716, column: 29, scope: !1095, atomGroup: 12, atomRank: 2)
!1100 = !DILocation(line: 716, column: 27, scope: !1095, atomGroup: 12, atomRank: 1)
!1101 = distinct !DIAssignID()
!1102 = !DILocation(line: 717, column: 25, scope: !1095)
!1103 = !DILocation(line: 717, column: 27, scope: !1095, atomGroup: 13, atomRank: 1)
!1104 = distinct !DIAssignID()
!1105 = !DILocation(line: 718, column: 30, scope: !1095)
!1106 = !DILocation(line: 718, column: 29, scope: !1095, atomGroup: 14, atomRank: 2)
!1107 = !DILocation(line: 718, column: 25, scope: !1095)
!1108 = !DILocation(line: 718, column: 27, scope: !1095, atomGroup: 14, atomRank: 1)
!1109 = distinct !DIAssignID()
!1110 = !DILocation(line: 719, column: 21, scope: !1095)
!1111 = !DILocation(line: 720, column: 17, scope: !1095)
!1112 = !DILocation(line: 721, column: 17, scope: !1035)
!1113 = !DILocation(line: 722, column: 21, scope: !1114)
!1114 = distinct !DILexicalBlock(scope: !1035, file: !2, line: 722, column: 21)
!1115 = !DILocation(line: 722, column: 21, scope: !1114, atomGroup: 15, atomRank: 2)
!1116 = !DILocation(line: 722, column: 21, scope: !1114, atomGroup: 15, atomRank: 1)
!1117 = !DILocation(line: 723, column: 21, scope: !1118)
!1118 = distinct !DILexicalBlock(scope: !1114, file: !2, line: 722, column: 49)
!1119 = !DILocation(line: 724, column: 17, scope: !1118)
!1120 = !DILocation(line: 725, column: 21, scope: !1121)
!1121 = distinct !DILexicalBlock(scope: !1035, file: !2, line: 725, column: 21)
!1122 = !DILocation(line: 725, column: 21, scope: !1121, atomGroup: 16, atomRank: 2)
!1123 = !DILocation(line: 725, column: 21, scope: !1121, atomGroup: 16, atomRank: 1)
!1124 = !DILocation(line: 726, column: 30, scope: !1125, atomGroup: 17, atomRank: 2)
!1125 = distinct !DILexicalBlock(scope: !1121, file: !2, line: 725, column: 50)
!1126 = !DILocation(line: 727, column: 17, scope: !1125)
!1127 = !DILocation(line: 728, column: 30, scope: !1128, atomGroup: 18, atomRank: 2)
!1128 = distinct !DILexicalBlock(scope: !1121, file: !2, line: 727, column: 24)
!1129 = !DILocation(line: 0, scope: !1121)
!1130 = !DILocation(line: 730, column: 17, scope: !1035)
!1131 = !DILocation(line: 731, column: 21, scope: !1047)
!1132 = !DILocation(line: 731, column: 21, scope: !1047, atomGroup: 19, atomRank: 2)
!1133 = !DILocation(line: 731, column: 21, scope: !1047, atomGroup: 19, atomRank: 1)
!1134 = !DILocation(line: 732, column: 25, scope: !1045)
!1135 = !DILocation(line: 732, column: 25, scope: !1045, atomGroup: 20, atomRank: 2)
!1136 = !DILocation(line: 732, column: 25, scope: !1045, atomGroup: 20, atomRank: 1)
!1137 = !DILocation(line: 733, column: 51, scope: !1043, atomGroup: 21, atomRank: 2)
!1138 = !DILocation(line: 0, scope: !1043)
!1139 = !DILocation(line: 733, column: 105, scope: !1043)
!1140 = !DILocation(line: 734, column: 25, scope: !1044)
!1141 = !DILocation(line: 735, column: 21, scope: !1044)
!1142 = !DILocation(line: 736, column: 21, scope: !1046)
!1143 = !DILocation(line: 737, column: 17, scope: !1046)
!1144 = !DILocation(line: 738, column: 21, scope: !1052)
!1145 = !DILocation(line: 738, column: 21, scope: !1052, atomGroup: 23, atomRank: 2)
!1146 = !DILocation(line: 738, column: 21, scope: !1052, atomGroup: 23, atomRank: 1)
!1147 = !DILocation(line: 739, column: 21, scope: !1051)
!1148 = !DILocation(line: 740, column: 21, scope: !1051)
!1149 = !DILocation(line: 741, column: 21, scope: !1051)
!1150 = !DILocation(line: 742, column: 21, scope: !1051)
!1151 = !DILocation(line: 743, column: 47, scope: !1050, atomGroup: 24, atomRank: 2)
!1152 = !DILocation(line: 0, scope: !1050)
!1153 = !DILocation(line: 743, column: 109, scope: !1050)
!1154 = !DILocation(line: 744, column: 21, scope: !1051)
!1155 = !DILocation(line: 745, column: 21, scope: !1051)
!1156 = !DILocation(line: 746, column: 21, scope: !1051)
!1157 = !DILocation(line: 747, column: 21, scope: !1051)
!1158 = !DILocation(line: 748, column: 17, scope: !1051)
!1159 = !DILocation(line: 751, column: 21, scope: !1057)
!1160 = !DILocation(line: 751, column: 21, scope: !1057, atomGroup: 27, atomRank: 2)
!1161 = !DILocation(line: 751, column: 21, scope: !1057, atomGroup: 27, atomRank: 1)
!1162 = !DILocation(line: 752, column: 47, scope: !1055, atomGroup: 28, atomRank: 2)
!1163 = !DILocation(line: 0, scope: !1055)
!1164 = !DILocation(line: 752, column: 106, scope: !1055)
!1165 = !DILocation(line: 753, column: 17, scope: !1056)
!1166 = !DILocation(line: 754, column: 23, scope: !1167)
!1167 = distinct !DILexicalBlock(scope: !1035, file: !2, line: 754, column: 21)
!1168 = !DILocation(line: 754, column: 46, scope: !1167)
!1169 = !DILocation(line: 754, column: 46, scope: !1167, atomGroup: 30, atomRank: 2)
!1170 = !DILocation(line: 754, column: 21, scope: !1167, atomGroup: 30, atomRank: 1)
!1171 = !DILocation(line: 755, column: 25, scope: !1172)
!1172 = distinct !DILexicalBlock(scope: !1173, file: !2, line: 755, column: 25)
!1173 = distinct !DILexicalBlock(scope: !1167, file: !2, line: 754, column: 55)
!1174 = !DILocation(line: 755, column: 25, scope: !1172, atomGroup: 31, atomRank: 2)
!1175 = !DILocation(line: 755, column: 25, scope: !1172, atomGroup: 31, atomRank: 1)
!1176 = !DILocation(line: 756, column: 25, scope: !1177)
!1177 = distinct !DILexicalBlock(scope: !1172, file: !2, line: 755, column: 66)
!1178 = !DILocation(line: 757, column: 21, scope: !1177)
!1179 = !DILocation(line: 759, column: 17, scope: !1035)
!1180 = !DILocation(line: 760, column: 17, scope: !1035)
!1181 = !DILocation(line: 761, column: 17, scope: !1035, atomGroup: 32, atomRank: 1)
!1182 = !DILocation(line: 764, column: 9, scope: !1036)
!1183 = !DILocation(line: 765, column: 14, scope: !1184)
!1184 = distinct !DILexicalBlock(scope: !1036, file: !2, line: 765, column: 13)
!1185 = !DILocation(line: 765, column: 14, scope: !1184, atomGroup: 34, atomRank: 2)
!1186 = !DILocation(line: 765, column: 35, scope: !1184, atomGroup: 34, atomRank: 1)
!1187 = !DILocation(line: 765, column: 38, scope: !1184)
!1188 = !DILocation(line: 765, column: 38, scope: !1184, atomGroup: 35, atomRank: 2)
!1189 = !DILocation(line: 765, column: 65, scope: !1184, atomGroup: 35, atomRank: 1)
!1190 = !DILocation(line: 765, column: 69, scope: !1184)
!1191 = !DILocation(line: 765, column: 69, scope: !1184, atomGroup: 36, atomRank: 2)
!1192 = !DILocation(line: 765, column: 65, scope: !1184, atomGroup: 36, atomRank: 1)
!1193 = !DILocation(line: 766, column: 13, scope: !1194)
!1194 = distinct !DILexicalBlock(scope: !1184, file: !2, line: 765, column: 98)
!1195 = !DILocation(line: 767, column: 9, scope: !1194)
!1196 = !DILocation(line: 768, column: 13, scope: !1197)
!1197 = distinct !DILexicalBlock(scope: !1184, file: !2, line: 767, column: 16)
!1198 = !DILocation(line: 770, column: 9, scope: !1036)
!1199 = !DILocation(line: 771, column: 9, scope: !1036)
!1200 = !DILocation(line: 772, column: 13, scope: !1201)
!1201 = distinct !DILexicalBlock(scope: !1036, file: !2, line: 772, column: 13)
!1202 = !DILocation(line: 772, column: 13, scope: !1201, atomGroup: 37, atomRank: 2)
!1203 = !DILocation(line: 772, column: 13, scope: !1201, atomGroup: 37, atomRank: 1)
!1204 = !DILocation(line: 773, column: 13, scope: !1205)
!1205 = distinct !DILexicalBlock(scope: !1201, file: !2, line: 772, column: 42)
!1206 = !DILocation(line: 774, column: 9, scope: !1205)
!1207 = !DILocation(line: 775, column: 13, scope: !1208)
!1208 = distinct !DILexicalBlock(scope: !1036, file: !2, line: 775, column: 13)
!1209 = !DILocation(line: 775, column: 13, scope: !1208, atomGroup: 38, atomRank: 2)
!1210 = !DILocation(line: 775, column: 13, scope: !1208, atomGroup: 38, atomRank: 1)
!1211 = !DILocation(line: 776, column: 13, scope: !1212)
!1212 = distinct !DILexicalBlock(scope: !1208, file: !2, line: 775, column: 41)
!1213 = !DILocation(line: 777, column: 9, scope: !1212)
!1214 = !DILocation(line: 780, column: 13, scope: !1062)
!1215 = !DILocation(line: 780, column: 32, scope: !1062, atomGroup: 40, atomRank: 2)
!1216 = !DILocation(line: 780, column: 40, scope: !1062, atomGroup: 40, atomRank: 1)
!1217 = !DILocation(line: 780, column: 43, scope: !1062)
!1218 = !DILocation(line: 780, column: 66, scope: !1062, atomGroup: 41, atomRank: 2)
!1219 = !DILocation(line: 780, column: 40, scope: !1062, atomGroup: 41, atomRank: 1)
!1220 = !DILocation(line: 781, column: 17, scope: !1221)
!1221 = distinct !DILexicalBlock(scope: !1061, file: !2, line: 781, column: 17)
!1222 = !DILocation(line: 781, column: 17, scope: !1221, atomGroup: 42, atomRank: 2)
!1223 = !DILocation(line: 781, column: 17, scope: !1221, atomGroup: 42, atomRank: 1)
!1224 = !DILocation(line: 782, column: 17, scope: !1225)
!1225 = distinct !DILexicalBlock(scope: !1221, file: !2, line: 781, column: 52)
!1226 = !DILocation(line: 783, column: 13, scope: !1225)
!1227 = !DILocation(line: 784, column: 13, scope: !1061)
!1228 = !DILocation(line: 785, column: 13, scope: !1061)
!1229 = !DILocation(line: 786, column: 39, scope: !1060, atomGroup: 43, atomRank: 2)
!1230 = !DILocation(line: 0, scope: !1060)
!1231 = !DILocation(line: 786, column: 92, scope: !1060)
!1232 = !DILocation(line: 787, column: 9, scope: !1061)
!1233 = !DILocation(line: 790, column: 9, scope: !1234)
!1234 = distinct !DILexicalBlock(scope: !1235, file: !2, line: 789, column: 21)
!1235 = distinct !DILexicalBlock(scope: !1023, file: !2, line: 789, column: 9)
!1236 = !DILocation(line: 791, column: 5, scope: !1234)
!1237 = !DILocation(line: 792, column: 1, scope: !1023)
!1238 = !DILocation(line: 792, column: 1, scope: !1023, atomGroup: 46, atomRank: 1)
!1239 = !DISubprogram(name: "BtlParam_GetChargeStartSound", scope: !2, file: !2, line: 139, type: !251, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1240 = !DISubprogram(name: "BtlParam_GetChargeLoopSound", scope: !2, file: !2, line: 140, type: !251, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1241 = !DISubprogram(name: "BtlParam_GetUnk0", scope: !2, file: !2, line: 133, type: !251, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1242 = !DISubprogram(name: "Mathf_Sin", scope: !2, file: !2, line: 117, type: !430, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1243 = !DISubprogram(name: "Mathf_Cos", scope: !2, file: !2, line: 116, type: !430, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1244 = !DISubprogram(name: "BtlAct_PushDir", scope: !2, file: !2, line: 40, type: !1245, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1245 = !DISubroutineType(types: !1246)
!1246 = !{null, !28, !1247, !10, !10}
!1247 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !79, size: 64)
!1248 = !DISubprogram(name: "BtlChar_SetVibration", scope: !2, file: !2, line: 71, type: !437, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1249 = !DISubprogram(name: "BtlParam_GetRateB", scope: !2, file: !2, line: 137, type: !251, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1250 = !DISubprogram(name: "BtlParam_GetRateA", scope: !2, file: !2, line: 136, type: !251, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1251 = !DISubprogram(name: "BtlMember_AddKi", scope: !2, file: !2, line: 79, type: !26, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1252 = !DISubprogram(name: "BtlMember_IsKiFull", scope: !2, file: !2, line: 86, type: !251, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1253 = !DISubprogram(name: "BtlMember_HasBlast", scope: !2, file: !2, line: 85, type: !26, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1254 = !DISubprogram(name: "BtlParam_GetStepA", scope: !2, file: !2, line: 138, type: !251, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1255 = !DISubprogram(name: "BtlMember_AddMaxPower", scope: !2, file: !2, line: 80, type: !257, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1256 = !DISubprogram(name: "BtlStat_ClearPenalty", scope: !2, file: !2, line: 110, type: !275, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1257 = !DISubprogram(name: "BtlMember_IsMaxPowerFull", scope: !2, file: !2, line: 87, type: !251, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1258 = !DISubprogram(name: "BtlAnim_Request", scope: !2, file: !2, line: 54, type: !254, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1259 = !DISubprogram(name: "BtlMember_SubBlast", scope: !2, file: !2, line: 89, type: !257, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1260 = !DISubprogram(name: "BtlParam_GetMaxPowerSound", scope: !2, file: !2, line: 141, type: !251, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1261 = !DISubprogram(name: "ChrCam_AddShake", scope: !2, file: !2, line: 114, type: !437, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1262 = !DISubprogram(name: "BtlChar_Vibrate", scope: !2, file: !2, line: 74, type: !437, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1263 = !DISubprogram(name: "BtlParam_GetFlags", scope: !2, file: !2, line: 132, type: !1264, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1264 = !DISubroutineType(types: !1265)
!1265 = !{!302, !28}
!1266 = !DISubprogram(name: "BtlAnim_PassedRatio", scope: !2, file: !2, line: 51, type: !818, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1267 = !DISubprogram(name: "BtlParam_CanFly", scope: !2, file: !2, line: 142, type: !251, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1268 = !DISubprogram(name: "BtlAnim_GetNextId", scope: !2, file: !2, line: 48, type: !251, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1269 = !DISubprogram(name: "BtlInput_TestAction", scope: !2, file: !2, line: 77, type: !1270, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1270 = !DISubroutineType(types: !1271)
!1271 = !{!14, !28, !14, !14}
!1272 = !DISubprogram(name: "BtlChar_PlayVoiceSingle", scope: !2, file: !2, line: 66, type: !257, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1273 = distinct !DISubprogram(name: "BtlAct_GuardHandler", scope: !2, file: !2, line: 806, type: !26, scopeLine: 806, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !1274, keyInstructions: true)
!1274 = !{!1275, !1276, !1277, !1278, !1279, !1280, !1281, !1282, !1287, !1288, !1289, !1296, !1297, !1298, !1300, !1301, !1302, !1308, !1310}
!1275 = !DILocalVariable(name: "chr", arg: 1, scope: !1273, file: !2, line: 806, type: !28)
!1276 = !DILocalVariable(name: "phase", arg: 2, scope: !1273, file: !2, line: 806, type: !14)
!1277 = !DILocalVariable(name: "work", scope: !1273, file: !2, line: 807, type: !13)
!1278 = !DILocalVariable(name: "blend", scope: !1273, file: !2, line: 808, type: !10)
!1279 = !DILocalVariable(name: "accel", scope: !1273, file: !2, line: 809, type: !10)
!1280 = !DILocalVariable(name: "anim", scope: !1273, file: !2, line: 810, type: !14)
!1281 = !DILocalVariable(name: "want", scope: !1273, file: !2, line: 811, type: !14)
!1282 = !DILocalVariable(name: "__r2l41", scope: !1283, file: !2, line: 842, type: !12)
!1283 = distinct !DILexicalBlock(scope: !1284, file: !2, line: 842, column: 18)
!1284 = distinct !DILexicalBlock(scope: !1285, file: !2, line: 833, column: 37)
!1285 = distinct !DILexicalBlock(scope: !1286, file: !2, line: 832, column: 21)
!1286 = distinct !DILexicalBlock(scope: !1273, file: !2, line: 832, column: 9)
!1287 = !DILocalVariable(name: "__r2l42", scope: !1283, file: !2, line: 842, type: !15)
!1288 = !DILocalVariable(name: "__r2l43", scope: !1283, file: !2, line: 842, type: !28)
!1289 = !DILocalVariable(name: "__r2l44", scope: !1290, file: !2, line: 888, type: !12)
!1290 = distinct !DILexicalBlock(scope: !1291, file: !2, line: 888, column: 22)
!1291 = distinct !DILexicalBlock(scope: !1292, file: !2, line: 884, column: 41)
!1292 = distinct !DILexicalBlock(scope: !1293, file: !2, line: 883, column: 42)
!1293 = distinct !DILexicalBlock(scope: !1294, file: !2, line: 883, column: 13)
!1294 = distinct !DILexicalBlock(scope: !1295, file: !2, line: 882, column: 21)
!1295 = distinct !DILexicalBlock(scope: !1273, file: !2, line: 882, column: 9)
!1296 = !DILocalVariable(name: "__r2l45", scope: !1290, file: !2, line: 888, type: !15)
!1297 = !DILocalVariable(name: "__r2l46", scope: !1290, file: !2, line: 888, type: !28)
!1298 = !DILocalVariable(name: "__r2l47", scope: !1299, file: !2, line: 893, type: !12)
!1299 = distinct !DILexicalBlock(scope: !1291, file: !2, line: 893, column: 22)
!1300 = !DILocalVariable(name: "__r2l48", scope: !1299, file: !2, line: 893, type: !14)
!1301 = !DILocalVariable(name: "__r2l49", scope: !1299, file: !2, line: 893, type: !28)
!1302 = !DILocalVariable(name: "tier", scope: !1303, file: !2, line: 935, type: !15)
!1303 = distinct !DILexicalBlock(scope: !1304, file: !2, line: 934, column: 47)
!1304 = distinct !DILexicalBlock(scope: !1305, file: !2, line: 934, column: 17)
!1305 = distinct !DILexicalBlock(scope: !1306, file: !2, line: 933, column: 13)
!1306 = distinct !DILexicalBlock(scope: !1307, file: !2, line: 901, column: 16)
!1307 = distinct !DILexicalBlock(scope: !1293, file: !2, line: 899, column: 20)
!1308 = !DILocalVariable(name: "__r2l50", scope: !1309, file: !2, line: 945, type: !14)
!1309 = distinct !DILexicalBlock(scope: !1306, file: !2, line: 945, column: 14)
!1310 = !DILocalVariable(name: "__r2l51", scope: !1309, file: !2, line: 945, type: !28)
!1311 = !DILocation(line: 0, scope: !1273)
!1312 = !DILocation(line: 807, column: 34, scope: !1273, atomGroup: 1, atomRank: 3)
!1313 = !DILocation(line: 807, column: 33, scope: !1273, atomGroup: 1, atomRank: 2)
!1314 = !DILocation(line: 813, column: 15, scope: !1315, atomGroup: 2, atomRank: 1)
!1315 = distinct !DILexicalBlock(scope: !1273, file: !2, line: 813, column: 9)
!1316 = !DILocation(line: 815, column: 13, scope: !1317)
!1317 = distinct !DILexicalBlock(scope: !1318, file: !2, line: 815, column: 13)
!1318 = distinct !DILexicalBlock(scope: !1315, file: !2, line: 813, column: 21)
!1319 = !DILocation(line: 815, column: 13, scope: !1317, atomGroup: 4, atomRank: 2)
!1320 = !DILocation(line: 815, column: 13, scope: !1317, atomGroup: 4, atomRank: 1)
!1321 = !DILocation(line: 817, column: 20, scope: !1322)
!1322 = distinct !DILexicalBlock(scope: !1317, file: !2, line: 817, column: 20)
!1323 = !DILocation(line: 817, column: 20, scope: !1322, atomGroup: 6, atomRank: 2)
!1324 = !DILocation(line: 817, column: 20, scope: !1322, atomGroup: 6, atomRank: 1)
!1325 = !DILocation(line: 819, column: 20, scope: !1326)
!1326 = distinct !DILexicalBlock(scope: !1322, file: !2, line: 819, column: 20)
!1327 = !DILocation(line: 819, column: 20, scope: !1326, atomGroup: 8, atomRank: 2)
!1328 = !DILocation(line: 819, column: 20, scope: !1326, atomGroup: 8, atomRank: 1)
!1329 = !DILocation(line: 823, column: 17, scope: !1330)
!1330 = distinct !DILexicalBlock(scope: !1331, file: !2, line: 823, column: 17)
!1331 = distinct !DILexicalBlock(scope: !1326, file: !2, line: 821, column: 16)
!1332 = !DILocation(line: 823, column: 17, scope: !1330, atomGroup: 11, atomRank: 2)
!1333 = !DILocation(line: 823, column: 17, scope: !1330, atomGroup: 11, atomRank: 1)
!1334 = !DILocation(line: 826, column: 24, scope: !1335)
!1335 = distinct !DILexicalBlock(scope: !1330, file: !2, line: 825, column: 20)
!1336 = !DILocation(line: 826, column: 24, scope: !1335, atomGroup: 13, atomRank: 2)
!1337 = !DILocation(line: 0, scope: !1317)
!1338 = !DILocation(line: 0, scope: !1318)
!1339 = !DILocation(line: 829, column: 9, scope: !1318)
!1340 = !DILocation(line: 830, column: 9, scope: !1318)
!1341 = !DILocation(line: 832, column: 15, scope: !1286, atomGroup: 14, atomRank: 1)
!1342 = !DILocation(line: 833, column: 17, scope: !1285, atomGroup: 15, atomRank: 2)
!1343 = !DILocation(line: 833, column: 9, scope: !1285, atomGroup: 15, atomRank: 1)
!1344 = !DILocation(line: 837, column: 17, scope: !1284)
!1345 = !DILocation(line: 838, column: 17, scope: !1284, atomGroup: 16, atomRank: 1)
!1346 = !DILocation(line: 0, scope: !1283)
!1347 = !DILocation(line: 842, column: 75, scope: !1283)
!1348 = !DILocation(line: 842, column: 94, scope: !1283, atomGroup: 18, atomRank: 2)
!1349 = !DILocation(line: 842, column: 129, scope: !1283)
!1350 = !DILocation(line: 843, column: 17, scope: !1284)
!1351 = !DILocation(line: 845, column: 21, scope: !1352)
!1352 = distinct !DILexicalBlock(scope: !1353, file: !2, line: 844, column: 28)
!1353 = distinct !DILexicalBlock(scope: !1284, file: !2, line: 844, column: 21)
!1354 = !DILocation(line: 846, column: 17, scope: !1352)
!1355 = !DILocation(line: 851, column: 17, scope: !1284)
!1356 = !DILocation(line: 852, column: 17, scope: !1284)
!1357 = !DILocation(line: 853, column: 17, scope: !1284)
!1358 = !DILocation(line: 854, column: 21, scope: !1359)
!1359 = distinct !DILexicalBlock(scope: !1284, file: !2, line: 854, column: 21)
!1360 = !DILocation(line: 854, column: 21, scope: !1359, atomGroup: 22, atomRank: 2)
!1361 = !DILocation(line: 854, column: 21, scope: !1359, atomGroup: 22, atomRank: 1)
!1362 = !DILocation(line: 855, column: 21, scope: !1363)
!1363 = distinct !DILexicalBlock(scope: !1359, file: !2, line: 854, column: 41)
!1364 = !DILocation(line: 856, column: 17, scope: !1363)
!1365 = !DILocation(line: 860, column: 9, scope: !1285)
!1366 = !DILocation(line: 861, column: 14, scope: !1367)
!1367 = distinct !DILexicalBlock(scope: !1285, file: !2, line: 861, column: 13)
!1368 = !DILocation(line: 861, column: 14, scope: !1367, atomGroup: 25, atomRank: 2)
!1369 = !DILocation(line: 861, column: 35, scope: !1367, atomGroup: 25, atomRank: 1)
!1370 = !DILocation(line: 861, column: 38, scope: !1367)
!1371 = !DILocation(line: 861, column: 38, scope: !1367, atomGroup: 26, atomRank: 2)
!1372 = !DILocation(line: 861, column: 65, scope: !1367, atomGroup: 26, atomRank: 1)
!1373 = !DILocation(line: 861, column: 69, scope: !1367)
!1374 = !DILocation(line: 861, column: 69, scope: !1367, atomGroup: 27, atomRank: 2)
!1375 = !DILocation(line: 861, column: 65, scope: !1367, atomGroup: 27, atomRank: 1)
!1376 = !DILocation(line: 862, column: 13, scope: !1377)
!1377 = distinct !DILexicalBlock(scope: !1367, file: !2, line: 861, column: 98)
!1378 = !DILocation(line: 863, column: 9, scope: !1377)
!1379 = !DILocation(line: 864, column: 13, scope: !1380)
!1380 = distinct !DILexicalBlock(scope: !1367, file: !2, line: 863, column: 16)
!1381 = !DILocation(line: 866, column: 9, scope: !1285)
!1382 = !DILocation(line: 867, column: 9, scope: !1285)
!1383 = !DILocation(line: 868, column: 9, scope: !1285)
!1384 = !DILocation(line: 869, column: 9, scope: !1285)
!1385 = !DILocation(line: 870, column: 13, scope: !1386)
!1386 = distinct !DILexicalBlock(scope: !1285, file: !2, line: 870, column: 13)
!1387 = !DILocation(line: 870, column: 13, scope: !1386, atomGroup: 28, atomRank: 2)
!1388 = !DILocation(line: 870, column: 13, scope: !1386, atomGroup: 28, atomRank: 1)
!1389 = !DILocation(line: 871, column: 46, scope: !1390)
!1390 = distinct !DILexicalBlock(scope: !1391, file: !2, line: 871, column: 17)
!1391 = distinct !DILexicalBlock(scope: !1386, file: !2, line: 870, column: 41)
!1392 = !DILocation(line: 871, column: 67, scope: !1390)
!1393 = !DILocation(line: 871, column: 33, scope: !1390)
!1394 = !DILocation(line: 871, column: 31, scope: !1390, atomGroup: 29, atomRank: 2)
!1395 = !DILocation(line: 871, column: 31, scope: !1390, atomGroup: 29, atomRank: 1)
!1396 = !DILocation(line: 872, column: 17, scope: !1397)
!1397 = distinct !DILexicalBlock(scope: !1390, file: !2, line: 871, column: 74)
!1398 = !DILocation(line: 873, column: 13, scope: !1397)
!1399 = !DILocation(line: 875, column: 13, scope: !1400)
!1400 = distinct !DILexicalBlock(scope: !1285, file: !2, line: 875, column: 13)
!1401 = !DILocation(line: 875, column: 13, scope: !1400, atomGroup: 30, atomRank: 2)
!1402 = !DILocation(line: 875, column: 41, scope: !1400, atomGroup: 30, atomRank: 1)
!1403 = !DILocation(line: 875, column: 45, scope: !1400)
!1404 = !DILocation(line: 875, column: 45, scope: !1400, atomGroup: 31, atomRank: 2)
!1405 = !DILocation(line: 875, column: 41, scope: !1400, atomGroup: 31, atomRank: 1)
!1406 = !DILocation(line: 876, column: 13, scope: !1407)
!1407 = distinct !DILexicalBlock(scope: !1400, file: !2, line: 875, column: 73)
!1408 = !DILocation(line: 877, column: 9, scope: !1407)
!1409 = !DILocation(line: 878, column: 13, scope: !1410)
!1410 = distinct !DILexicalBlock(scope: !1285, file: !2, line: 878, column: 13)
!1411 = !DILocation(line: 878, column: 13, scope: !1410, atomGroup: 32, atomRank: 2)
!1412 = !DILocation(line: 878, column: 13, scope: !1410, atomGroup: 32, atomRank: 1)
!1413 = !DILocation(line: 879, column: 13, scope: !1414)
!1414 = distinct !DILexicalBlock(scope: !1410, file: !2, line: 878, column: 41)
!1415 = !DILocation(line: 880, column: 9, scope: !1414)
!1416 = !DILocation(line: 883, column: 13, scope: !1293)
!1417 = !DILocation(line: 883, column: 13, scope: !1293, atomGroup: 34, atomRank: 2)
!1418 = !DILocation(line: 883, column: 13, scope: !1293, atomGroup: 34, atomRank: 1)
!1419 = !DILocation(line: 884, column: 21, scope: !1292, atomGroup: 35, atomRank: 2)
!1420 = !DILocation(line: 884, column: 13, scope: !1292, atomGroup: 35, atomRank: 1)
!1421 = !DILocation(line: 0, scope: !1290)
!1422 = !DILocation(line: 888, column: 79, scope: !1290)
!1423 = !DILocation(line: 888, column: 98, scope: !1290, atomGroup: 37, atomRank: 2)
!1424 = !DILocation(line: 888, column: 133, scope: !1290)
!1425 = !DILocation(line: 889, column: 21, scope: !1291, atomGroup: 39, atomRank: 1)
!1426 = !DILocation(line: 0, scope: !1299)
!1427 = !DILocation(line: 893, column: 79, scope: !1299, atomGroup: 41, atomRank: 2)
!1428 = !DILocation(line: 893, column: 129, scope: !1299)
!1429 = !DILocation(line: 894, column: 21, scope: !1291, atomGroup: 43, atomRank: 1)
!1430 = !DILocation(line: 896, column: 21, scope: !1291)
!1431 = !DILocation(line: 897, column: 21, scope: !1291, atomGroup: 44, atomRank: 1)
!1432 = !DILocation(line: 899, column: 20, scope: !1307)
!1433 = !DILocation(line: 899, column: 20, scope: !1307, atomGroup: 45, atomRank: 2)
!1434 = !DILocation(line: 899, column: 20, scope: !1307, atomGroup: 45, atomRank: 1)
!1435 = !DILocation(line: 900, column: 13, scope: !1436)
!1436 = distinct !DILexicalBlock(scope: !1307, file: !2, line: 899, column: 49)
!1437 = !DILocation(line: 901, column: 9, scope: !1436)
!1438 = !DILocation(line: 902, column: 21, scope: !1306, atomGroup: 46, atomRank: 2)
!1439 = !DILocation(line: 902, column: 13, scope: !1306, atomGroup: 46, atomRank: 1)
!1440 = !DILocation(line: 906, column: 25, scope: !1441)
!1441 = distinct !DILexicalBlock(scope: !1442, file: !2, line: 906, column: 25)
!1442 = distinct !DILexicalBlock(scope: !1306, file: !2, line: 902, column: 41)
!1443 = !DILocation(line: 906, column: 25, scope: !1441, atomGroup: 47, atomRank: 2)
!1444 = !DILocation(line: 906, column: 25, scope: !1441, atomGroup: 47, atomRank: 1)
!1445 = !DILocation(line: 907, column: 25, scope: !1446)
!1446 = distinct !DILexicalBlock(scope: !1441, file: !2, line: 906, column: 60)
!1447 = !DILocation(line: 908, column: 21, scope: !1446)
!1448 = !DILocation(line: 910, column: 25, scope: !1449)
!1449 = distinct !DILexicalBlock(scope: !1442, file: !2, line: 910, column: 25)
!1450 = !DILocation(line: 910, column: 25, scope: !1449, atomGroup: 49, atomRank: 2)
!1451 = !DILocation(line: 910, column: 25, scope: !1449, atomGroup: 49, atomRank: 1)
!1452 = !DILocation(line: 913, column: 25, scope: !1453)
!1453 = distinct !DILexicalBlock(scope: !1442, file: !2, line: 913, column: 25)
!1454 = !DILocation(line: 913, column: 25, scope: !1453, atomGroup: 51, atomRank: 2)
!1455 = !DILocation(line: 913, column: 25, scope: !1453, atomGroup: 51, atomRank: 1)
!1456 = !DILocation(line: 916, column: 25, scope: !1457)
!1457 = distinct !DILexicalBlock(scope: !1442, file: !2, line: 916, column: 25)
!1458 = !DILocation(line: 916, column: 44, scope: !1457, atomGroup: 53, atomRank: 2)
!1459 = !DILocation(line: 916, column: 44, scope: !1457, atomGroup: 53, atomRank: 1)
!1460 = !DILocation(line: 919, column: 32, scope: !1461)
!1461 = distinct !DILexicalBlock(scope: !1457, file: !2, line: 918, column: 28)
!1462 = !DILocation(line: 919, column: 32, scope: !1461, atomGroup: 55, atomRank: 2)
!1463 = !DILocation(line: 0, scope: !1457)
!1464 = !DILocation(line: 921, column: 31, scope: !1465, atomGroup: 56, atomRank: 2)
!1465 = distinct !DILexicalBlock(scope: !1442, file: !2, line: 921, column: 25)
!1466 = !DILocation(line: 921, column: 31, scope: !1465, atomGroup: 56, atomRank: 1)
!1467 = !DILocation(line: 922, column: 25, scope: !1468)
!1468 = distinct !DILexicalBlock(scope: !1465, file: !2, line: 921, column: 37)
!1469 = !DILocation(line: 924, column: 21, scope: !1468)
!1470 = !DILocation(line: 0, scope: !1442)
!1471 = !DILocation(line: 934, column: 17, scope: !1304)
!1472 = !DILocation(line: 934, column: 17, scope: !1304, atomGroup: 60, atomRank: 2)
!1473 = !DILocation(line: 934, column: 17, scope: !1304, atomGroup: 60, atomRank: 1)
!1474 = !DILocation(line: 935, column: 52, scope: !1303)
!1475 = !DILocation(line: 935, column: 27, scope: !1303, atomGroup: 61, atomRank: 2)
!1476 = !DILocation(line: 0, scope: !1303)
!1477 = !DILocation(line: 936, column: 21, scope: !1478, atomGroup: 62, atomRank: 2)
!1478 = distinct !DILexicalBlock(scope: !1303, file: !2, line: 936, column: 21)
!1479 = !DILocation(line: 936, column: 21, scope: !1478, atomGroup: 62, atomRank: 1)
!1480 = !DILocation(line: 937, column: 85, scope: !1481)
!1481 = distinct !DILexicalBlock(scope: !1478, file: !2, line: 936, column: 26)
!1482 = !DILocation(line: 937, column: 95, scope: !1481)
!1483 = !DILocation(line: 937, column: 22, scope: !1481)
!1484 = !DILocation(line: 938, column: 22, scope: !1481)
!1485 = !DILocation(line: 942, column: 13, scope: !1306)
!1486 = !DILocation(line: 943, column: 13, scope: !1306)
!1487 = !DILocation(line: 944, column: 13, scope: !1306)
!1488 = !DILocation(line: 945, column: 39, scope: !1309, atomGroup: 64, atomRank: 2)
!1489 = !DILocation(line: 0, scope: !1309)
!1490 = !DILocation(line: 945, column: 92, scope: !1309)
!1491 = !DILocation(line: 948, column: 1, scope: !1273, atomGroup: 66, atomRank: 1)
!1492 = !DISubprogram(name: "BtlAnim_IsNew", scope: !2, file: !2, line: 50, type: !251, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1493 = !DISubprogram(name: "BtlChar_SetLookEnabled", scope: !2, file: !2, line: 70, type: !257, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1494 = !DISubprogram(name: "Vec3_Length", scope: !2, file: !2, line: 118, type: !1495, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1495 = !DISubroutineType(types: !1496)
!1496 = !{!10, !1247}
!1497 = !DISubprogram(name: "Port_BigDeflectScan", scope: !2, file: !2, line: 933, type: !1498, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1498 = !DISubroutineType(types: !1499)
!1499 = !{!15, !15}
!1500 = !DISubprogram(name: "Port_Dbg3", scope: !2, file: !2, line: 936, type: !1501, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1501 = !DISubroutineType(types: !1502)
!1502 = !{null, !1503, !15, !15, !15, !15}
!1503 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1504, size: 64)
!1504 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !4)
!1505 = distinct !DISubprogram(name: "BtlAct_Action39", scope: !2, file: !2, line: 951, type: !26, scopeLine: 951, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !1506, keyInstructions: true)
!1506 = !{!1507, !1508, !1509, !1515, !1516, !1518}
!1507 = !DILocalVariable(name: "chr", arg: 1, scope: !1505, file: !2, line: 951, type: !28)
!1508 = !DILocalVariable(name: "phase", arg: 2, scope: !1505, file: !2, line: 951, type: !14)
!1509 = !DILocalVariable(name: "__r2l52", scope: !1510, file: !2, line: 957, type: !14)
!1510 = distinct !DILexicalBlock(scope: !1511, file: !2, line: 957, column: 14)
!1511 = distinct !DILexicalBlock(scope: !1512, file: !2, line: 956, column: 38)
!1512 = distinct !DILexicalBlock(scope: !1513, file: !2, line: 956, column: 13)
!1513 = distinct !DILexicalBlock(scope: !1514, file: !2, line: 955, column: 21)
!1514 = distinct !DILexicalBlock(scope: !1505, file: !2, line: 955, column: 9)
!1515 = !DILocalVariable(name: "__r2l53", scope: !1510, file: !2, line: 957, type: !28)
!1516 = !DILocalVariable(name: "__r2l54", scope: !1517, file: !2, line: 958, type: !14)
!1517 = distinct !DILexicalBlock(scope: !1511, file: !2, line: 958, column: 14)
!1518 = !DILocalVariable(name: "__r2l55", scope: !1517, file: !2, line: 958, type: !28)
!1519 = !DILocation(line: 0, scope: !1505)
!1520 = !DILocation(line: 952, column: 15, scope: !1521, atomGroup: 1, atomRank: 1)
!1521 = distinct !DILexicalBlock(scope: !1505, file: !2, line: 952, column: 9)
!1522 = !DILocation(line: 953, column: 9, scope: !1523)
!1523 = distinct !DILexicalBlock(scope: !1521, file: !2, line: 952, column: 21)
!1524 = !DILocation(line: 955, column: 15, scope: !1514, atomGroup: 2, atomRank: 1)
!1525 = !DILocation(line: 956, column: 13, scope: !1512)
!1526 = !DILocation(line: 956, column: 13, scope: !1512, atomGroup: 3, atomRank: 2)
!1527 = !DILocation(line: 956, column: 13, scope: !1512, atomGroup: 3, atomRank: 1)
!1528 = !DILocation(line: 957, column: 39, scope: !1510, atomGroup: 4, atomRank: 2)
!1529 = !DILocation(line: 0, scope: !1510)
!1530 = !DILocation(line: 957, column: 99, scope: !1510)
!1531 = !DILocation(line: 958, column: 39, scope: !1517, atomGroup: 6, atomRank: 2)
!1532 = !DILocation(line: 0, scope: !1517)
!1533 = !DILocation(line: 958, column: 92, scope: !1517)
!1534 = !DILocation(line: 959, column: 9, scope: !1511)
!1535 = !DILocation(line: 960, column: 9, scope: !1513)
!1536 = !DILocation(line: 961, column: 9, scope: !1513)
!1537 = !DILocation(line: 962, column: 9, scope: !1513)
!1538 = !DILocation(line: 963, column: 9, scope: !1513)
!1539 = !DILocation(line: 964, column: 13, scope: !1540)
!1540 = distinct !DILexicalBlock(scope: !1513, file: !2, line: 964, column: 13)
!1541 = !DILocation(line: 964, column: 13, scope: !1540, atomGroup: 8, atomRank: 2)
!1542 = !DILocation(line: 964, column: 13, scope: !1540, atomGroup: 8, atomRank: 1)
!1543 = !DILocation(line: 965, column: 46, scope: !1544)
!1544 = distinct !DILexicalBlock(scope: !1545, file: !2, line: 965, column: 17)
!1545 = distinct !DILexicalBlock(scope: !1540, file: !2, line: 964, column: 41)
!1546 = !DILocation(line: 965, column: 67, scope: !1544)
!1547 = !DILocation(line: 965, column: 33, scope: !1544)
!1548 = !DILocation(line: 965, column: 31, scope: !1544, atomGroup: 9, atomRank: 2)
!1549 = !DILocation(line: 965, column: 31, scope: !1544, atomGroup: 9, atomRank: 1)
!1550 = !DILocation(line: 966, column: 17, scope: !1551)
!1551 = distinct !DILexicalBlock(scope: !1544, file: !2, line: 965, column: 74)
!1552 = !DILocation(line: 967, column: 13, scope: !1551)
!1553 = !DILocation(line: 969, column: 13, scope: !1554)
!1554 = distinct !DILexicalBlock(scope: !1513, file: !2, line: 969, column: 13)
!1555 = !DILocation(line: 969, column: 13, scope: !1554, atomGroup: 10, atomRank: 2)
!1556 = !DILocation(line: 969, column: 13, scope: !1554, atomGroup: 10, atomRank: 1)
!1557 = !DILocation(line: 970, column: 13, scope: !1558)
!1558 = distinct !DILexicalBlock(scope: !1554, file: !2, line: 969, column: 42)
!1559 = !DILocation(line: 971, column: 9, scope: !1558)
!1560 = !DILocation(line: 973, column: 1, scope: !1505, atomGroup: 11, atomRank: 1)
!1561 = !DISubprogram(name: "BtlAct_GetEvasionAttack", scope: !2, file: !2, line: 150, type: !251, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1562 = !DISubprogram(name: "BtlDecide_QueueAttack", scope: !2, file: !2, line: 147, type: !257, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1563 = distinct !DISubprogram(name: "BtlAct_Action3A", scope: !2, file: !2, line: 976, type: !26, scopeLine: 976, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !1564, keyInstructions: true)
!1564 = !{!1565, !1566, !1567, !1573}
!1565 = !DILocalVariable(name: "chr", arg: 1, scope: !1563, file: !2, line: 976, type: !28)
!1566 = !DILocalVariable(name: "phase", arg: 2, scope: !1563, file: !2, line: 976, type: !14)
!1567 = !DILocalVariable(name: "__r2l56", scope: !1568, file: !2, line: 986, type: !14)
!1568 = distinct !DILexicalBlock(scope: !1569, file: !2, line: 986, column: 14)
!1569 = distinct !DILexicalBlock(scope: !1570, file: !2, line: 984, column: 38)
!1570 = distinct !DILexicalBlock(scope: !1571, file: !2, line: 984, column: 13)
!1571 = distinct !DILexicalBlock(scope: !1572, file: !2, line: 983, column: 21)
!1572 = distinct !DILexicalBlock(scope: !1563, file: !2, line: 983, column: 9)
!1573 = !DILocalVariable(name: "__r2l57", scope: !1568, file: !2, line: 986, type: !28)
!1574 = !DILocation(line: 0, scope: !1563)
!1575 = !DILocation(line: 977, column: 15, scope: !1576, atomGroup: 1, atomRank: 1)
!1576 = distinct !DILexicalBlock(scope: !1563, file: !2, line: 977, column: 9)
!1577 = !DILocation(line: 978, column: 9, scope: !1578)
!1578 = distinct !DILexicalBlock(scope: !1576, file: !2, line: 977, column: 21)
!1579 = !DILocation(line: 979, column: 13, scope: !1580)
!1580 = distinct !DILexicalBlock(scope: !1578, file: !2, line: 979, column: 13)
!1581 = !DILocation(line: 979, column: 13, scope: !1580, atomGroup: 2, atomRank: 2)
!1582 = !DILocation(line: 979, column: 38, scope: !1580, atomGroup: 2, atomRank: 1)
!1583 = !DILocation(line: 979, column: 41, scope: !1580)
!1584 = !DILocation(line: 979, column: 41, scope: !1580, atomGroup: 3, atomRank: 2)
!1585 = !DILocation(line: 979, column: 38, scope: !1580, atomGroup: 3, atomRank: 1)
!1586 = !DILocation(line: 980, column: 13, scope: !1587)
!1587 = distinct !DILexicalBlock(scope: !1580, file: !2, line: 979, column: 70)
!1588 = !DILocation(line: 981, column: 9, scope: !1587)
!1589 = !DILocation(line: 984, column: 13, scope: !1570)
!1590 = !DILocation(line: 984, column: 13, scope: !1570, atomGroup: 5, atomRank: 2)
!1591 = !DILocation(line: 984, column: 13, scope: !1570, atomGroup: 5, atomRank: 1)
!1592 = !DILocation(line: 985, column: 13, scope: !1569)
!1593 = !DILocation(line: 986, column: 39, scope: !1568, atomGroup: 6, atomRank: 2)
!1594 = !DILocation(line: 0, scope: !1568)
!1595 = !DILocation(line: 986, column: 92, scope: !1568)
!1596 = !DILocation(line: 987, column: 9, scope: !1569)
!1597 = !DILocation(line: 988, column: 9, scope: !1571)
!1598 = !DILocation(line: 989, column: 9, scope: !1571)
!1599 = !DILocation(line: 990, column: 9, scope: !1571)
!1600 = !DILocation(line: 991, column: 13, scope: !1601)
!1601 = distinct !DILexicalBlock(scope: !1571, file: !2, line: 991, column: 13)
!1602 = !DILocation(line: 991, column: 13, scope: !1601, atomGroup: 8, atomRank: 2)
!1603 = !DILocation(line: 991, column: 13, scope: !1601, atomGroup: 8, atomRank: 1)
!1604 = !DILocation(line: 992, column: 13, scope: !1605)
!1605 = distinct !DILexicalBlock(scope: !1601, file: !2, line: 991, column: 42)
!1606 = !DILocation(line: 993, column: 9, scope: !1605)
!1607 = !DILocation(line: 996, column: 16, scope: !1608, atomGroup: 10, atomRank: 2)
!1608 = distinct !DILexicalBlock(scope: !1609, file: !2, line: 995, column: 21)
!1609 = distinct !DILexicalBlock(scope: !1563, file: !2, line: 995, column: 9)
!1610 = !DILocation(line: 996, column: 9, scope: !1608, atomGroup: 10, atomRank: 1)
!1611 = !DILocation(line: 998, column: 1, scope: !1563, atomGroup: 11, atomRank: 1)
!1612 = distinct !DISubprogram(name: "BtlAct_Action3B", scope: !2, file: !2, line: 1005, type: !26, scopeLine: 1005, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !1613, keyInstructions: true)
!1613 = !{!1614, !1615, !1616, !1617, !1625, !1626, !1627, !1629}
!1614 = !DILocalVariable(name: "chr", arg: 1, scope: !1612, file: !2, line: 1005, type: !28)
!1615 = !DILocalVariable(name: "phase", arg: 2, scope: !1612, file: !2, line: 1005, type: !14)
!1616 = !DILocalVariable(name: "work", scope: !1612, file: !2, line: 1006, type: !13)
!1617 = !DILocalVariable(name: "__r2l58", scope: !1618, file: !2, line: 1037, type: !12)
!1618 = distinct !DILexicalBlock(scope: !1619, file: !2, line: 1037, column: 18)
!1619 = distinct !DILexicalBlock(scope: !1620, file: !2, line: 1036, column: 20)
!1620 = distinct !DILexicalBlock(scope: !1621, file: !2, line: 1034, column: 17)
!1621 = distinct !DILexicalBlock(scope: !1622, file: !2, line: 1033, column: 42)
!1622 = distinct !DILexicalBlock(scope: !1623, file: !2, line: 1033, column: 13)
!1623 = distinct !DILexicalBlock(scope: !1624, file: !2, line: 1026, column: 21)
!1624 = distinct !DILexicalBlock(scope: !1612, file: !2, line: 1026, column: 9)
!1625 = !DILocalVariable(name: "__r2l59", scope: !1618, file: !2, line: 1037, type: !15)
!1626 = !DILocalVariable(name: "__r2l60", scope: !1618, file: !2, line: 1037, type: !28)
!1627 = !DILocalVariable(name: "__r2l61", scope: !1628, file: !2, line: 1041, type: !14)
!1628 = distinct !DILexicalBlock(scope: !1623, file: !2, line: 1041, column: 10)
!1629 = !DILocalVariable(name: "__r2l62", scope: !1628, file: !2, line: 1041, type: !28)
!1630 = !DILocation(line: 0, scope: !1612)
!1631 = !DILocation(line: 1006, column: 34, scope: !1612, atomGroup: 1, atomRank: 3)
!1632 = !DILocation(line: 1006, column: 33, scope: !1612, atomGroup: 1, atomRank: 2)
!1633 = !DILocation(line: 1008, column: 15, scope: !1634, atomGroup: 2, atomRank: 1)
!1634 = distinct !DILexicalBlock(scope: !1612, file: !2, line: 1008, column: 9)
!1635 = !DILocation(line: 1009, column: 9, scope: !1636)
!1636 = distinct !DILexicalBlock(scope: !1634, file: !2, line: 1008, column: 21)
!1637 = !DILocation(line: 1010, column: 15, scope: !1636, atomGroup: 3, atomRank: 1)
!1638 = !DILocation(line: 1012, column: 15, scope: !1639, atomGroup: 4, atomRank: 1)
!1639 = distinct !DILexicalBlock(scope: !1612, file: !2, line: 1012, column: 9)
!1640 = !DILocation(line: 1013, column: 9, scope: !1641)
!1641 = distinct !DILexicalBlock(scope: !1639, file: !2, line: 1012, column: 21)
!1642 = !DILocation(line: 1014, column: 9, scope: !1641)
!1643 = !DILocation(line: 1015, column: 9, scope: !1641)
!1644 = !DILocation(line: 1016, column: 9, scope: !1641)
!1645 = !DILocation(line: 1017, column: 9, scope: !1641)
!1646 = !DILocation(line: 1018, column: 9, scope: !1641)
!1647 = !DILocation(line: 1019, column: 13, scope: !1648)
!1648 = distinct !DILexicalBlock(scope: !1641, file: !2, line: 1019, column: 13)
!1649 = !DILocation(line: 1019, column: 13, scope: !1648, atomGroup: 5, atomRank: 2)
!1650 = !DILocation(line: 1019, column: 13, scope: !1648, atomGroup: 5, atomRank: 1)
!1651 = !DILocation(line: 1020, column: 13, scope: !1652)
!1652 = distinct !DILexicalBlock(scope: !1648, file: !2, line: 1019, column: 42)
!1653 = !DILocation(line: 1021, column: 9, scope: !1652)
!1654 = !DILocation(line: 1022, column: 13, scope: !1655)
!1655 = distinct !DILexicalBlock(scope: !1641, file: !2, line: 1022, column: 13)
!1656 = !DILocation(line: 1022, column: 13, scope: !1655, atomGroup: 6, atomRank: 2)
!1657 = !DILocation(line: 1022, column: 13, scope: !1655, atomGroup: 6, atomRank: 1)
!1658 = !DILocation(line: 1023, column: 13, scope: !1659)
!1659 = distinct !DILexicalBlock(scope: !1655, file: !2, line: 1022, column: 41)
!1660 = !DILocation(line: 1024, column: 9, scope: !1659)
!1661 = !DILocation(line: 1027, column: 13, scope: !1662)
!1662 = distinct !DILexicalBlock(scope: !1623, file: !2, line: 1027, column: 13)
!1663 = !DILocation(line: 1027, column: 13, scope: !1662, atomGroup: 8, atomRank: 2)
!1664 = !DILocation(line: 1027, column: 13, scope: !1662, atomGroup: 8, atomRank: 1)
!1665 = !DILocation(line: 1028, column: 19, scope: !1666, atomGroup: 9, atomRank: 1)
!1666 = distinct !DILexicalBlock(scope: !1662, file: !2, line: 1027, column: 48)
!1667 = !DILocation(line: 1029, column: 9, scope: !1666)
!1668 = !DILocation(line: 1030, column: 13, scope: !1669)
!1669 = distinct !DILexicalBlock(scope: !1623, file: !2, line: 1030, column: 13)
!1670 = !DILocation(line: 1030, column: 13, scope: !1669, atomGroup: 10, atomRank: 2)
!1671 = !DILocation(line: 1030, column: 13, scope: !1669, atomGroup: 10, atomRank: 1)
!1672 = !DILocation(line: 1031, column: 19, scope: !1673, atomGroup: 11, atomRank: 1)
!1673 = distinct !DILexicalBlock(scope: !1669, file: !2, line: 1030, column: 48)
!1674 = !DILocation(line: 1032, column: 9, scope: !1673)
!1675 = !DILocation(line: 1033, column: 13, scope: !1622)
!1676 = !DILocation(line: 1033, column: 13, scope: !1622, atomGroup: 12, atomRank: 2)
!1677 = !DILocation(line: 1033, column: 13, scope: !1622, atomGroup: 12, atomRank: 1)
!1678 = !DILocation(line: 1034, column: 17, scope: !1620)
!1679 = !DILocation(line: 1034, column: 17, scope: !1620, atomGroup: 13, atomRank: 2)
!1680 = !DILocation(line: 1034, column: 17, scope: !1620, atomGroup: 13, atomRank: 1)
!1681 = !DILocation(line: 1034, column: 25, scope: !1620, atomGroup: 14, atomRank: 2)
!1682 = !DILocation(line: 1034, column: 25, scope: !1620, atomGroup: 14, atomRank: 1)
!1683 = !DILocation(line: 1035, column: 17, scope: !1684)
!1684 = distinct !DILexicalBlock(scope: !1620, file: !2, line: 1034, column: 31)
!1685 = !DILocation(line: 1036, column: 13, scope: !1684)
!1686 = !DILocation(line: 0, scope: !1618)
!1687 = !DILocation(line: 1037, column: 75, scope: !1618)
!1688 = !DILocation(line: 1037, column: 94, scope: !1618)
!1689 = !DILocation(line: 1037, column: 75, scope: !1618, atomGroup: 16, atomRank: 2)
!1690 = !DILocation(line: 1037, column: 147, scope: !1618)
!1691 = !DILocation(line: 1040, column: 9, scope: !1623)
!1692 = !DILocation(line: 1041, column: 35, scope: !1628, atomGroup: 18, atomRank: 2)
!1693 = !DILocation(line: 0, scope: !1628)
!1694 = !DILocation(line: 1041, column: 88, scope: !1628)
!1695 = !DILocation(line: 1042, column: 5, scope: !1623)
!1696 = !DILocation(line: 1043, column: 1, scope: !1612, atomGroup: 20, atomRank: 1)
!1697 = distinct !DISubprogram(name: "BtlAct_Action3C", scope: !2, file: !2, line: 1046, type: !26, scopeLine: 1046, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !1698, keyInstructions: true)
!1698 = !{!1699, !1700, !1701, !1705}
!1699 = !DILocalVariable(name: "chr", arg: 1, scope: !1697, file: !2, line: 1046, type: !28)
!1700 = !DILocalVariable(name: "phase", arg: 2, scope: !1697, file: !2, line: 1046, type: !14)
!1701 = !DILocalVariable(name: "__r2l63", scope: !1702, file: !2, line: 1071, type: !14)
!1702 = distinct !DILexicalBlock(scope: !1703, file: !2, line: 1071, column: 10)
!1703 = distinct !DILexicalBlock(scope: !1704, file: !2, line: 1069, column: 21)
!1704 = distinct !DILexicalBlock(scope: !1697, file: !2, line: 1069, column: 9)
!1705 = !DILocalVariable(name: "__r2l64", scope: !1702, file: !2, line: 1071, type: !28)
!1706 = !DILocation(line: 0, scope: !1697)
!1707 = !DILocation(line: 1048, column: 13, scope: !1708, atomGroup: 1, atomRank: 1)
!1708 = distinct !DILexicalBlock(scope: !1697, file: !2, line: 1048, column: 8)
!1709 = !DILocation(line: 1048, column: 82, scope: !1710)
!1710 = distinct !DILexicalBlock(scope: !1708, file: !2, line: 1048, column: 17)
!1711 = !DILocation(line: 1048, column: 56, scope: !1710)
!1712 = !DILocation(line: 1050, column: 15, scope: !1713, atomGroup: 2, atomRank: 1)
!1713 = distinct !DILexicalBlock(scope: !1697, file: !2, line: 1050, column: 9)
!1714 = !DILocation(line: 1051, column: 9, scope: !1715)
!1715 = distinct !DILexicalBlock(scope: !1713, file: !2, line: 1050, column: 21)
!1716 = !DILocation(line: 1052, column: 9, scope: !1715)
!1717 = !DILocation(line: 1054, column: 15, scope: !1718, atomGroup: 3, atomRank: 1)
!1718 = distinct !DILexicalBlock(scope: !1697, file: !2, line: 1054, column: 9)
!1719 = !DILocation(line: 1055, column: 13, scope: !1720)
!1720 = distinct !DILexicalBlock(scope: !1721, file: !2, line: 1055, column: 13)
!1721 = distinct !DILexicalBlock(scope: !1718, file: !2, line: 1054, column: 21)
!1722 = !DILocation(line: 1055, column: 13, scope: !1720, atomGroup: 4, atomRank: 2)
!1723 = !DILocation(line: 1055, column: 13, scope: !1720, atomGroup: 4, atomRank: 1)
!1724 = !DILocation(line: 1056, column: 13, scope: !1725)
!1725 = distinct !DILexicalBlock(scope: !1720, file: !2, line: 1055, column: 38)
!1726 = !DILocation(line: 1057, column: 9, scope: !1725)
!1727 = !DILocation(line: 1058, column: 9, scope: !1721)
!1728 = !DILocation(line: 1059, column: 9, scope: !1721)
!1729 = !DILocation(line: 1060, column: 9, scope: !1721)
!1730 = !DILocation(line: 1061, column: 9, scope: !1721)
!1731 = !DILocation(line: 1062, column: 13, scope: !1732)
!1732 = distinct !DILexicalBlock(scope: !1721, file: !2, line: 1062, column: 13)
!1733 = !DILocation(line: 1062, column: 13, scope: !1732, atomGroup: 5, atomRank: 2)
!1734 = !DILocation(line: 1062, column: 13, scope: !1732, atomGroup: 5, atomRank: 1)
!1735 = !DILocation(line: 1063, column: 13, scope: !1736)
!1736 = distinct !DILexicalBlock(scope: !1732, file: !2, line: 1062, column: 42)
!1737 = !DILocation(line: 1064, column: 9, scope: !1736)
!1738 = !DILocation(line: 1065, column: 13, scope: !1739)
!1739 = distinct !DILexicalBlock(scope: !1721, file: !2, line: 1065, column: 13)
!1740 = !DILocation(line: 1065, column: 13, scope: !1739, atomGroup: 6, atomRank: 2)
!1741 = !DILocation(line: 1065, column: 13, scope: !1739, atomGroup: 6, atomRank: 1)
!1742 = !DILocation(line: 1066, column: 13, scope: !1743)
!1743 = distinct !DILexicalBlock(scope: !1739, file: !2, line: 1065, column: 41)
!1744 = !DILocation(line: 1067, column: 9, scope: !1743)
!1745 = !DILocation(line: 1070, column: 9, scope: !1703)
!1746 = !DILocation(line: 1071, column: 35, scope: !1702, atomGroup: 8, atomRank: 2)
!1747 = !DILocation(line: 0, scope: !1702)
!1748 = !DILocation(line: 1071, column: 88, scope: !1702)
!1749 = !DILocation(line: 1072, column: 5, scope: !1703)
!1750 = !DILocation(line: 1073, column: 1, scope: !1697, atomGroup: 10, atomRank: 1)
!1751 = !DISubprogram(name: "Port_BigDeflectClear", scope: !2, file: !2, line: 1048, type: !1752, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1752 = !DISubroutineType(types: !1753)
!1753 = !{null, !15}
!1754 = distinct !DISubprogram(name: "BtlAct_Action3D", scope: !2, file: !2, line: 1076, type: !26, scopeLine: 1076, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !1755, keyInstructions: true)
!1755 = !{!1756, !1757, !1758, !1762}
!1756 = !DILocalVariable(name: "chr", arg: 1, scope: !1754, file: !2, line: 1076, type: !28)
!1757 = !DILocalVariable(name: "phase", arg: 2, scope: !1754, file: !2, line: 1076, type: !14)
!1758 = !DILocalVariable(name: "__r2l65", scope: !1759, file: !2, line: 1106, type: !14)
!1759 = distinct !DILexicalBlock(scope: !1760, file: !2, line: 1106, column: 10)
!1760 = distinct !DILexicalBlock(scope: !1761, file: !2, line: 1101, column: 21)
!1761 = distinct !DILexicalBlock(scope: !1754, file: !2, line: 1101, column: 9)
!1762 = !DILocalVariable(name: "__r2l66", scope: !1759, file: !2, line: 1106, type: !28)
!1763 = !DILocation(line: 0, scope: !1754)
!1764 = !DILocation(line: 1077, column: 15, scope: !1765, atomGroup: 1, atomRank: 1)
!1765 = distinct !DILexicalBlock(scope: !1754, file: !2, line: 1077, column: 9)
!1766 = !DILocation(line: 1078, column: 9, scope: !1767)
!1767 = distinct !DILexicalBlock(scope: !1765, file: !2, line: 1077, column: 21)
!1768 = !DILocation(line: 1079, column: 9, scope: !1767)
!1769 = !DILocation(line: 1081, column: 15, scope: !1770, atomGroup: 2, atomRank: 1)
!1770 = distinct !DILexicalBlock(scope: !1754, file: !2, line: 1081, column: 9)
!1771 = !DILocation(line: 1082, column: 17, scope: !1772, atomGroup: 3, atomRank: 2)
!1772 = distinct !DILexicalBlock(scope: !1770, file: !2, line: 1081, column: 21)
!1773 = !DILocation(line: 1082, column: 9, scope: !1772, atomGroup: 3, atomRank: 1)
!1774 = !DILocation(line: 1084, column: 17, scope: !1775)
!1775 = distinct !DILexicalBlock(scope: !1772, file: !2, line: 1082, column: 37)
!1776 = !DILocation(line: 1085, column: 17, scope: !1775, atomGroup: 4, atomRank: 1)
!1777 = !DILocation(line: 1087, column: 17, scope: !1775)
!1778 = !DILocation(line: 1088, column: 17, scope: !1775, atomGroup: 5, atomRank: 1)
!1779 = !DILocation(line: 1090, column: 9, scope: !1772)
!1780 = !DILocation(line: 1091, column: 9, scope: !1772)
!1781 = !DILocation(line: 1092, column: 9, scope: !1772)
!1782 = !DILocation(line: 1093, column: 9, scope: !1772)
!1783 = !DILocation(line: 1094, column: 13, scope: !1784)
!1784 = distinct !DILexicalBlock(scope: !1772, file: !2, line: 1094, column: 13)
!1785 = !DILocation(line: 1094, column: 13, scope: !1784, atomGroup: 6, atomRank: 2)
!1786 = !DILocation(line: 1094, column: 13, scope: !1784, atomGroup: 6, atomRank: 1)
!1787 = !DILocation(line: 1095, column: 13, scope: !1788)
!1788 = distinct !DILexicalBlock(scope: !1784, file: !2, line: 1094, column: 42)
!1789 = !DILocation(line: 1096, column: 9, scope: !1788)
!1790 = !DILocation(line: 1097, column: 13, scope: !1791)
!1791 = distinct !DILexicalBlock(scope: !1772, file: !2, line: 1097, column: 13)
!1792 = !DILocation(line: 1097, column: 13, scope: !1791, atomGroup: 7, atomRank: 2)
!1793 = !DILocation(line: 1097, column: 13, scope: !1791, atomGroup: 7, atomRank: 1)
!1794 = !DILocation(line: 1098, column: 13, scope: !1795)
!1795 = distinct !DILexicalBlock(scope: !1791, file: !2, line: 1097, column: 41)
!1796 = !DILocation(line: 1099, column: 9, scope: !1795)
!1797 = !DILocation(line: 1102, column: 13, scope: !1798)
!1798 = distinct !DILexicalBlock(scope: !1760, file: !2, line: 1102, column: 13)
!1799 = !DILocation(line: 1102, column: 13, scope: !1798, atomGroup: 9, atomRank: 2)
!1800 = !DILocation(line: 1102, column: 13, scope: !1798, atomGroup: 9, atomRank: 1)
!1801 = !DILocation(line: 1103, column: 13, scope: !1802)
!1802 = distinct !DILexicalBlock(scope: !1798, file: !2, line: 1102, column: 48)
!1803 = !DILocation(line: 1104, column: 9, scope: !1802)
!1804 = !DILocation(line: 1105, column: 9, scope: !1760)
!1805 = !DILocation(line: 1106, column: 35, scope: !1759, atomGroup: 10, atomRank: 2)
!1806 = !DILocation(line: 0, scope: !1759)
!1807 = !DILocation(line: 1106, column: 88, scope: !1759)
!1808 = !DILocation(line: 1107, column: 5, scope: !1760)
!1809 = !DILocation(line: 1108, column: 1, scope: !1754, atomGroup: 12, atomRank: 1)
!1810 = distinct !DISubprogram(name: "BtlAct_Action3E", scope: !2, file: !2, line: 1115, type: !26, scopeLine: 1115, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !1811, keyInstructions: true)
!1811 = !{!1812, !1813, !1814, !1815, !1816, !1820, !1821, !1823, !1824, !1828, !1829, !1835, !1836, !1840, !1841, !1845}
!1812 = !DILocalVariable(name: "chr", arg: 1, scope: !1810, file: !2, line: 1115, type: !28)
!1813 = !DILocalVariable(name: "phase", arg: 2, scope: !1810, file: !2, line: 1115, type: !14)
!1814 = !DILocalVariable(name: "speed", scope: !1810, file: !2, line: 1116, type: !10)
!1815 = !DILocalVariable(name: "c", scope: !1810, file: !2, line: 1117, type: !10)
!1816 = !DILocalVariable(name: "__r2l67", scope: !1817, file: !2, line: 1128, type: !15)
!1817 = distinct !DILexicalBlock(scope: !1818, file: !2, line: 1128, column: 18)
!1818 = distinct !DILexicalBlock(scope: !1819, file: !2, line: 1124, column: 21)
!1819 = distinct !DILexicalBlock(scope: !1810, file: !2, line: 1124, column: 9)
!1820 = !DILocalVariable(name: "__r2l68", scope: !1817, file: !2, line: 1128, type: !28)
!1821 = !DILocalVariable(name: "__r2l69", scope: !1822, file: !2, line: 1129, type: !10)
!1822 = distinct !DILexicalBlock(scope: !1818, file: !2, line: 1129, column: 10)
!1823 = !DILocalVariable(name: "__r2l70", scope: !1822, file: !2, line: 1129, type: !28)
!1824 = !DILocalVariable(name: "__r2l71", scope: !1825, file: !2, line: 1140, type: !10)
!1825 = distinct !DILexicalBlock(scope: !1826, file: !2, line: 1140, column: 14)
!1826 = distinct !DILexicalBlock(scope: !1827, file: !2, line: 1139, column: 25)
!1827 = distinct !DILexicalBlock(scope: !1818, file: !2, line: 1139, column: 13)
!1828 = !DILocalVariable(name: "__r2l72", scope: !1825, file: !2, line: 1140, type: !28)
!1829 = !DILocalVariable(name: "__r2l73", scope: !1830, file: !2, line: 1156, type: !14)
!1830 = distinct !DILexicalBlock(scope: !1831, file: !2, line: 1156, column: 14)
!1831 = distinct !DILexicalBlock(scope: !1832, file: !2, line: 1155, column: 54)
!1832 = distinct !DILexicalBlock(scope: !1833, file: !2, line: 1155, column: 13)
!1833 = distinct !DILexicalBlock(scope: !1834, file: !2, line: 1151, column: 21)
!1834 = distinct !DILexicalBlock(scope: !1810, file: !2, line: 1151, column: 9)
!1835 = !DILocalVariable(name: "__r2l74", scope: !1830, file: !2, line: 1156, type: !28)
!1836 = !DILocalVariable(name: "__r2l75", scope: !1837, file: !2, line: 1162, type: !14)
!1837 = distinct !DILexicalBlock(scope: !1838, file: !2, line: 1162, column: 14)
!1838 = distinct !DILexicalBlock(scope: !1839, file: !2, line: 1161, column: 44)
!1839 = distinct !DILexicalBlock(scope: !1833, file: !2, line: 1161, column: 13)
!1840 = !DILocalVariable(name: "__r2l76", scope: !1837, file: !2, line: 1162, type: !28)
!1841 = !DILocalVariable(name: "__r2l77", scope: !1842, file: !2, line: 1165, type: !14)
!1842 = distinct !DILexicalBlock(scope: !1843, file: !2, line: 1165, column: 14)
!1843 = distinct !DILexicalBlock(scope: !1844, file: !2, line: 1164, column: 39)
!1844 = distinct !DILexicalBlock(scope: !1833, file: !2, line: 1164, column: 13)
!1845 = !DILocalVariable(name: "__r2l78", scope: !1842, file: !2, line: 1165, type: !28)
!1846 = !DILocation(line: 0, scope: !1810)
!1847 = !DILocation(line: 1119, column: 15, scope: !1848, atomGroup: 1, atomRank: 1)
!1848 = distinct !DILexicalBlock(scope: !1810, file: !2, line: 1119, column: 9)
!1849 = !DILocation(line: 1120, column: 9, scope: !1850)
!1850 = distinct !DILexicalBlock(scope: !1848, file: !2, line: 1119, column: 21)
!1851 = !DILocation(line: 1121, column: 9, scope: !1850)
!1852 = !DILocation(line: 1122, column: 9, scope: !1850)
!1853 = !DILocation(line: 1124, column: 15, scope: !1819, atomGroup: 2, atomRank: 1)
!1854 = !DILocation(line: 1125, column: 13, scope: !1855)
!1855 = distinct !DILexicalBlock(scope: !1818, file: !2, line: 1125, column: 13)
!1856 = !DILocation(line: 1125, column: 13, scope: !1855, atomGroup: 3, atomRank: 2)
!1857 = !DILocation(line: 1125, column: 13, scope: !1855, atomGroup: 3, atomRank: 1)
!1858 = !DILocation(line: 1126, column: 13, scope: !1859)
!1859 = distinct !DILexicalBlock(scope: !1855, file: !2, line: 1125, column: 38)
!1860 = !DILocation(line: 1127, column: 9, scope: !1859)
!1861 = !DILocation(line: 1128, column: 43, scope: !1817)
!1862 = !DILocation(line: 1128, column: 71, scope: !1817, atomGroup: 5, atomRank: 2)
!1863 = !DILocation(line: 0, scope: !1817)
!1864 = !DILocation(line: 1128, column: 106, scope: !1817, atomGroup: 4, atomRank: 2)
!1865 = !DILocation(line: 1129, column: 35, scope: !1822, atomGroup: 7, atomRank: 2)
!1866 = !DILocation(line: 0, scope: !1822)
!1867 = !DILocation(line: 1129, column: 99, scope: !1822)
!1868 = !DILocation(line: 1130, column: 9, scope: !1818)
!1869 = !DILocation(line: 1131, column: 9, scope: !1818)
!1870 = !DILocation(line: 1132, column: 9, scope: !1818)
!1871 = !DILocation(line: 1133, column: 9, scope: !1818)
!1872 = !DILocation(line: 1134, column: 9, scope: !1818)
!1873 = !DILocation(line: 1135, column: 13, scope: !1874)
!1874 = distinct !DILexicalBlock(scope: !1818, file: !2, line: 1135, column: 13)
!1875 = !DILocation(line: 1135, column: 13, scope: !1874, atomGroup: 9, atomRank: 2)
!1876 = !DILocation(line: 1135, column: 38, scope: !1874, atomGroup: 9, atomRank: 1)
!1877 = !DILocation(line: 1135, column: 42, scope: !1874)
!1878 = !DILocation(line: 1135, column: 42, scope: !1874, atomGroup: 10, atomRank: 2)
!1879 = !DILocation(line: 1135, column: 38, scope: !1874, atomGroup: 10, atomRank: 1)
!1880 = !DILocation(line: 1136, column: 13, scope: !1881)
!1881 = distinct !DILexicalBlock(scope: !1874, file: !2, line: 1135, column: 70)
!1882 = !DILocation(line: 1137, column: 9, scope: !1881)
!1883 = !DILocation(line: 1138, column: 23, scope: !1818)
!1884 = !DILocation(line: 1138, column: 13, scope: !1818, atomGroup: 11, atomRank: 2)
!1885 = !DILocation(line: 1139, column: 20, scope: !1827, atomGroup: 12, atomRank: 2)
!1886 = !DILocation(line: 1139, column: 20, scope: !1827, atomGroup: 12, atomRank: 1)
!1887 = !DILocation(line: 1140, column: 39, scope: !1825)
!1888 = !DILocation(line: 1140, column: 60, scope: !1825)
!1889 = !DILocation(line: 1140, column: 66, scope: !1825, atomGroup: 13, atomRank: 2)
!1890 = !DILocation(line: 0, scope: !1825)
!1891 = !DILocation(line: 1140, column: 101, scope: !1825)
!1892 = !DILocation(line: 1141, column: 9, scope: !1826)
!1893 = !DILocation(line: 1142, column: 9, scope: !1818)
!1894 = !DILocation(line: 1143, column: 9, scope: !1818)
!1895 = !DILocation(line: 1144, column: 9, scope: !1818)
!1896 = !DILocation(line: 1145, column: 9, scope: !1818)
!1897 = !DILocation(line: 1146, column: 9, scope: !1818)
!1898 = !DILocation(line: 1147, column: 13, scope: !1899)
!1899 = distinct !DILexicalBlock(scope: !1818, file: !2, line: 1147, column: 13)
!1900 = !DILocation(line: 1147, column: 13, scope: !1899, atomGroup: 15, atomRank: 2)
!1901 = !DILocation(line: 1147, column: 13, scope: !1899, atomGroup: 15, atomRank: 1)
!1902 = !DILocation(line: 1148, column: 13, scope: !1903)
!1903 = distinct !DILexicalBlock(scope: !1899, file: !2, line: 1147, column: 42)
!1904 = !DILocation(line: 1149, column: 9, scope: !1903)
!1905 = !DILocation(line: 1152, column: 29, scope: !1906)
!1906 = distinct !DILexicalBlock(scope: !1833, file: !2, line: 1152, column: 13)
!1907 = !DILocation(line: 1152, column: 27, scope: !1906, atomGroup: 17, atomRank: 2)
!1908 = !DILocation(line: 1152, column: 54, scope: !1906, atomGroup: 17, atomRank: 1)
!1909 = !DILocation(line: 1152, column: 57, scope: !1906)
!1910 = !DILocation(line: 1152, column: 57, scope: !1906, atomGroup: 18, atomRank: 2)
!1911 = !DILocation(line: 1152, column: 54, scope: !1906, atomGroup: 18, atomRank: 1)
!1912 = !DILocation(line: 1153, column: 13, scope: !1913)
!1913 = distinct !DILexicalBlock(scope: !1906, file: !2, line: 1152, column: 92)
!1914 = !DILocation(line: 1154, column: 9, scope: !1913)
!1915 = !DILocation(line: 1155, column: 13, scope: !1832)
!1916 = !DILocation(line: 1155, column: 13, scope: !1832, atomGroup: 19, atomRank: 2)
!1917 = !DILocation(line: 1155, column: 13, scope: !1832, atomGroup: 19, atomRank: 1)
!1918 = !DILocation(line: 1156, column: 39, scope: !1830, atomGroup: 20, atomRank: 2)
!1919 = !DILocation(line: 0, scope: !1830)
!1920 = !DILocation(line: 1156, column: 92, scope: !1830)
!1921 = !DILocation(line: 1157, column: 9, scope: !1831)
!1922 = !DILocation(line: 1158, column: 13, scope: !1923)
!1923 = distinct !DILexicalBlock(scope: !1833, file: !2, line: 1158, column: 13)
!1924 = !DILocation(line: 1158, column: 13, scope: !1923, atomGroup: 22, atomRank: 2)
!1925 = !DILocation(line: 1158, column: 13, scope: !1923, atomGroup: 22, atomRank: 1)
!1926 = !DILocation(line: 1159, column: 13, scope: !1927)
!1927 = distinct !DILexicalBlock(scope: !1923, file: !2, line: 1158, column: 48)
!1928 = !DILocation(line: 1160, column: 9, scope: !1927)
!1929 = !DILocation(line: 1161, column: 13, scope: !1839)
!1930 = !DILocation(line: 1161, column: 13, scope: !1839, atomGroup: 23, atomRank: 2)
!1931 = !DILocation(line: 1161, column: 13, scope: !1839, atomGroup: 23, atomRank: 1)
!1932 = !DILocation(line: 1162, column: 39, scope: !1837, atomGroup: 24, atomRank: 2)
!1933 = !DILocation(line: 0, scope: !1837)
!1934 = !DILocation(line: 1162, column: 92, scope: !1837)
!1935 = !DILocation(line: 1163, column: 9, scope: !1838)
!1936 = !DILocation(line: 1164, column: 13, scope: !1844)
!1937 = !DILocation(line: 1164, column: 13, scope: !1844, atomGroup: 26, atomRank: 2)
!1938 = !DILocation(line: 1164, column: 13, scope: !1844, atomGroup: 26, atomRank: 1)
!1939 = !DILocation(line: 1165, column: 39, scope: !1842, atomGroup: 27, atomRank: 2)
!1940 = !DILocation(line: 0, scope: !1842)
!1941 = !DILocation(line: 1165, column: 92, scope: !1842)
!1942 = !DILocation(line: 1166, column: 9, scope: !1843)
!1943 = !DILocation(line: 1168, column: 1, scope: !1810, atomGroup: 29, atomRank: 1)
!1944 = !DISubprogram(name: "BtlMoveParam_GetSpeed", scope: !2, file: !2, line: 125, type: !1945, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1945 = !DISubroutineType(types: !1946)
!1946 = !{!10, !28, !14}
!1947 = !DISubprogram(name: "BtlMoveParam_GetTurnRate", scope: !2, file: !2, line: 126, type: !1945, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1948 = !DISubprogram(name: "BtlMove_TurnPitch", scope: !2, file: !2, line: 102, type: !254, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1949 = !DISubprogram(name: "BtlMove_TurnModelYaw", scope: !2, file: !2, line: 101, type: !437, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1950 = !DISubprogram(name: "BtlMove_Advance", scope: !2, file: !2, line: 91, type: !437, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1951 = !DISubprogram(name: "BtlInput_IsHeld", scope: !2, file: !2, line: 75, type: !300, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1952 = !DISubprogram(name: "BtlMove_SetLeanX", scope: !2, file: !2, line: 98, type: !1953, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1953 = !DISubroutineType(types: !1954)
!1954 = !{null, !28, !10}
!1955 = !DISubprogram(name: "BtlAct_SetQueue", scope: !2, file: !2, line: 32, type: !1956, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1956 = !DISubroutineType(types: !1957)
!1957 = !{null, !28, !302, !14}
!1958 = distinct !DISubprogram(name: "BtlAct_Action3F", scope: !2, file: !2, line: 1171, type: !26, scopeLine: 1171, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !1959, keyInstructions: true)
!1959 = !{!1960, !1961, !1962, !1968, !1969, !1973}
!1960 = !DILocalVariable(name: "chr", arg: 1, scope: !1958, file: !2, line: 1171, type: !28)
!1961 = !DILocalVariable(name: "phase", arg: 2, scope: !1958, file: !2, line: 1171, type: !14)
!1962 = !DILocalVariable(name: "__r2l79", scope: !1963, file: !2, line: 1195, type: !14)
!1963 = distinct !DILexicalBlock(scope: !1964, file: !2, line: 1195, column: 14)
!1964 = distinct !DILexicalBlock(scope: !1965, file: !2, line: 1194, column: 54)
!1965 = distinct !DILexicalBlock(scope: !1966, file: !2, line: 1194, column: 13)
!1966 = distinct !DILexicalBlock(scope: !1967, file: !2, line: 1190, column: 21)
!1967 = distinct !DILexicalBlock(scope: !1958, file: !2, line: 1190, column: 9)
!1968 = !DILocalVariable(name: "__r2l80", scope: !1963, file: !2, line: 1195, type: !28)
!1969 = !DILocalVariable(name: "__r2l81", scope: !1970, file: !2, line: 1201, type: !14)
!1970 = distinct !DILexicalBlock(scope: !1971, file: !2, line: 1201, column: 14)
!1971 = distinct !DILexicalBlock(scope: !1972, file: !2, line: 1200, column: 45)
!1972 = distinct !DILexicalBlock(scope: !1966, file: !2, line: 1200, column: 13)
!1973 = !DILocalVariable(name: "__r2l82", scope: !1970, file: !2, line: 1201, type: !28)
!1974 = !DILocation(line: 0, scope: !1958)
!1975 = !DILocation(line: 1172, column: 15, scope: !1976, atomGroup: 1, atomRank: 1)
!1976 = distinct !DILexicalBlock(scope: !1958, file: !2, line: 1172, column: 9)
!1977 = !DILocation(line: 1173, column: 9, scope: !1978)
!1978 = distinct !DILexicalBlock(scope: !1976, file: !2, line: 1172, column: 21)
!1979 = !DILocation(line: 1174, column: 9, scope: !1978)
!1980 = !DILocation(line: 1175, column: 9, scope: !1978)
!1981 = !DILocation(line: 1177, column: 15, scope: !1982, atomGroup: 2, atomRank: 1)
!1982 = distinct !DILexicalBlock(scope: !1958, file: !2, line: 1177, column: 9)
!1983 = !DILocation(line: 1178, column: 13, scope: !1984)
!1984 = distinct !DILexicalBlock(scope: !1985, file: !2, line: 1178, column: 13)
!1985 = distinct !DILexicalBlock(scope: !1982, file: !2, line: 1177, column: 21)
!1986 = !DILocation(line: 1178, column: 13, scope: !1984, atomGroup: 3, atomRank: 2)
!1987 = !DILocation(line: 1178, column: 13, scope: !1984, atomGroup: 3, atomRank: 1)
!1988 = !DILocation(line: 1179, column: 13, scope: !1989)
!1989 = distinct !DILexicalBlock(scope: !1984, file: !2, line: 1178, column: 38)
!1990 = !DILocation(line: 1180, column: 9, scope: !1989)
!1991 = !DILocation(line: 1181, column: 9, scope: !1985)
!1992 = !DILocation(line: 1182, column: 9, scope: !1985)
!1993 = !DILocation(line: 1183, column: 9, scope: !1985)
!1994 = !DILocation(line: 1184, column: 9, scope: !1985)
!1995 = !DILocation(line: 1185, column: 9, scope: !1985)
!1996 = !DILocation(line: 1186, column: 13, scope: !1997)
!1997 = distinct !DILexicalBlock(scope: !1985, file: !2, line: 1186, column: 13)
!1998 = !DILocation(line: 1186, column: 13, scope: !1997, atomGroup: 4, atomRank: 2)
!1999 = !DILocation(line: 1186, column: 13, scope: !1997, atomGroup: 4, atomRank: 1)
!2000 = !DILocation(line: 1187, column: 13, scope: !2001)
!2001 = distinct !DILexicalBlock(scope: !1997, file: !2, line: 1186, column: 42)
!2002 = !DILocation(line: 1188, column: 9, scope: !2001)
!2003 = !DILocation(line: 1191, column: 29, scope: !2004)
!2004 = distinct !DILexicalBlock(scope: !1966, file: !2, line: 1191, column: 13)
!2005 = !DILocation(line: 1191, column: 27, scope: !2004, atomGroup: 6, atomRank: 2)
!2006 = !DILocation(line: 1191, column: 54, scope: !2004, atomGroup: 6, atomRank: 1)
!2007 = !DILocation(line: 1191, column: 57, scope: !2004)
!2008 = !DILocation(line: 1191, column: 57, scope: !2004, atomGroup: 7, atomRank: 2)
!2009 = !DILocation(line: 1191, column: 54, scope: !2004, atomGroup: 7, atomRank: 1)
!2010 = !DILocation(line: 1192, column: 13, scope: !2011)
!2011 = distinct !DILexicalBlock(scope: !2004, file: !2, line: 1191, column: 92)
!2012 = !DILocation(line: 1193, column: 9, scope: !2011)
!2013 = !DILocation(line: 1194, column: 13, scope: !1965)
!2014 = !DILocation(line: 1194, column: 13, scope: !1965, atomGroup: 8, atomRank: 2)
!2015 = !DILocation(line: 1194, column: 13, scope: !1965, atomGroup: 8, atomRank: 1)
!2016 = !DILocation(line: 1195, column: 39, scope: !1963, atomGroup: 9, atomRank: 2)
!2017 = !DILocation(line: 0, scope: !1963)
!2018 = !DILocation(line: 1195, column: 92, scope: !1963)
!2019 = !DILocation(line: 1196, column: 9, scope: !1964)
!2020 = !DILocation(line: 1197, column: 13, scope: !2021)
!2021 = distinct !DILexicalBlock(scope: !1966, file: !2, line: 1197, column: 13)
!2022 = !DILocation(line: 1197, column: 13, scope: !2021, atomGroup: 11, atomRank: 2)
!2023 = !DILocation(line: 1197, column: 13, scope: !2021, atomGroup: 11, atomRank: 1)
!2024 = !DILocation(line: 1198, column: 13, scope: !2025)
!2025 = distinct !DILexicalBlock(scope: !2021, file: !2, line: 1197, column: 48)
!2026 = !DILocation(line: 1199, column: 9, scope: !2025)
!2027 = !DILocation(line: 1200, column: 13, scope: !1972)
!2028 = !DILocation(line: 1200, column: 13, scope: !1972, atomGroup: 12, atomRank: 2)
!2029 = !DILocation(line: 1200, column: 13, scope: !1972, atomGroup: 12, atomRank: 1)
!2030 = !DILocation(line: 1201, column: 39, scope: !1970, atomGroup: 13, atomRank: 2)
!2031 = !DILocation(line: 0, scope: !1970)
!2032 = !DILocation(line: 1201, column: 92, scope: !1970)
!2033 = !DILocation(line: 1202, column: 9, scope: !1971)
!2034 = !DILocation(line: 1203, column: 13, scope: !2035)
!2035 = distinct !DILexicalBlock(scope: !1966, file: !2, line: 1203, column: 13)
!2036 = !DILocation(line: 1203, column: 13, scope: !2035, atomGroup: 15, atomRank: 2)
!2037 = !DILocation(line: 1203, column: 13, scope: !2035, atomGroup: 15, atomRank: 1)
!2038 = !DILocation(line: 1204, column: 13, scope: !2039)
!2039 = distinct !DILexicalBlock(scope: !2035, file: !2, line: 1203, column: 41)
!2040 = !DILocation(line: 1205, column: 9, scope: !2039)
!2041 = !DILocation(line: 1207, column: 1, scope: !1958, atomGroup: 16, atomRank: 1)
!2042 = distinct !DISubprogram(name: "BtlAct_Action40", scope: !2, file: !2, line: 1210, type: !26, scopeLine: 1210, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !2043, keyInstructions: true)
!2043 = !{!2044, !2045, !2046, !2052}
!2044 = !DILocalVariable(name: "chr", arg: 1, scope: !2042, file: !2, line: 1210, type: !28)
!2045 = !DILocalVariable(name: "phase", arg: 2, scope: !2042, file: !2, line: 1210, type: !14)
!2046 = !DILocalVariable(name: "__r2l83", scope: !2047, file: !2, line: 1229, type: !14)
!2047 = distinct !DILexicalBlock(scope: !2048, file: !2, line: 1229, column: 14)
!2048 = distinct !DILexicalBlock(scope: !2049, file: !2, line: 1228, column: 80)
!2049 = distinct !DILexicalBlock(scope: !2050, file: !2, line: 1228, column: 13)
!2050 = distinct !DILexicalBlock(scope: !2051, file: !2, line: 1227, column: 21)
!2051 = distinct !DILexicalBlock(scope: !2042, file: !2, line: 1227, column: 9)
!2052 = !DILocalVariable(name: "__r2l84", scope: !2047, file: !2, line: 1229, type: !28)
!2053 = !DILocation(line: 0, scope: !2042)
!2054 = !DILocation(line: 1211, column: 15, scope: !2055, atomGroup: 1, atomRank: 1)
!2055 = distinct !DILexicalBlock(scope: !2042, file: !2, line: 1211, column: 9)
!2056 = !DILocation(line: 1212, column: 9, scope: !2057)
!2057 = distinct !DILexicalBlock(scope: !2055, file: !2, line: 1211, column: 21)
!2058 = !DILocation(line: 1213, column: 9, scope: !2057)
!2059 = !DILocation(line: 1215, column: 15, scope: !2060, atomGroup: 2, atomRank: 1)
!2060 = distinct !DILexicalBlock(scope: !2042, file: !2, line: 1215, column: 9)
!2061 = !DILocation(line: 1216, column: 13, scope: !2062)
!2062 = distinct !DILexicalBlock(scope: !2063, file: !2, line: 1216, column: 13)
!2063 = distinct !DILexicalBlock(scope: !2060, file: !2, line: 1215, column: 21)
!2064 = !DILocation(line: 1216, column: 13, scope: !2062, atomGroup: 3, atomRank: 2)
!2065 = !DILocation(line: 1216, column: 13, scope: !2062, atomGroup: 3, atomRank: 1)
!2066 = !DILocation(line: 1217, column: 13, scope: !2067)
!2067 = distinct !DILexicalBlock(scope: !2062, file: !2, line: 1216, column: 38)
!2068 = !DILocation(line: 1218, column: 9, scope: !2067)
!2069 = !DILocation(line: 1219, column: 9, scope: !2063)
!2070 = !DILocation(line: 1220, column: 9, scope: !2063)
!2071 = !DILocation(line: 1221, column: 9, scope: !2063)
!2072 = !DILocation(line: 1222, column: 9, scope: !2063)
!2073 = !DILocation(line: 1223, column: 13, scope: !2074)
!2074 = distinct !DILexicalBlock(scope: !2063, file: !2, line: 1223, column: 13)
!2075 = !DILocation(line: 1223, column: 13, scope: !2074, atomGroup: 4, atomRank: 2)
!2076 = !DILocation(line: 1223, column: 13, scope: !2074, atomGroup: 4, atomRank: 1)
!2077 = !DILocation(line: 1224, column: 13, scope: !2078)
!2078 = distinct !DILexicalBlock(scope: !2074, file: !2, line: 1223, column: 42)
!2079 = !DILocation(line: 1225, column: 9, scope: !2078)
!2080 = !DILocation(line: 1228, column: 29, scope: !2049)
!2081 = !DILocation(line: 1228, column: 27, scope: !2049, atomGroup: 6, atomRank: 2)
!2082 = !DILocation(line: 1228, column: 54, scope: !2049, atomGroup: 6, atomRank: 1)
!2083 = !DILocation(line: 1228, column: 57, scope: !2049)
!2084 = !DILocation(line: 1228, column: 57, scope: !2049, atomGroup: 7, atomRank: 2)
!2085 = !DILocation(line: 1228, column: 54, scope: !2049, atomGroup: 7, atomRank: 1)
!2086 = !DILocation(line: 1229, column: 39, scope: !2047, atomGroup: 8, atomRank: 2)
!2087 = !DILocation(line: 0, scope: !2047)
!2088 = !DILocation(line: 1229, column: 92, scope: !2047)
!2089 = !DILocation(line: 1230, column: 9, scope: !2048)
!2090 = !DILocation(line: 1232, column: 1, scope: !2042, atomGroup: 10, atomRank: 1)
!2091 = distinct !DISubprogram(name: "BtlAct_Action41", scope: !2, file: !2, line: 1239, type: !26, scopeLine: 1239, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !2092, keyInstructions: true)
!2092 = !{!2093, !2094, !2095}
!2093 = !DILocalVariable(name: "chr", arg: 1, scope: !2091, file: !2, line: 1239, type: !28)
!2094 = !DILocalVariable(name: "phase", arg: 2, scope: !2091, file: !2, line: 1239, type: !14)
!2095 = !DILocalVariable(name: "idle", scope: !2091, file: !2, line: 1240, type: !14)
!2096 = !DILocation(line: 0, scope: !2091)
!2097 = !DILocation(line: 1242, column: 15, scope: !2098, atomGroup: 1, atomRank: 1)
!2098 = distinct !DILexicalBlock(scope: !2091, file: !2, line: 1242, column: 9)
!2099 = !DILocation(line: 1243, column: 13, scope: !2100)
!2100 = distinct !DILexicalBlock(scope: !2101, file: !2, line: 1243, column: 13)
!2101 = distinct !DILexicalBlock(scope: !2098, file: !2, line: 1242, column: 21)
!2102 = !DILocation(line: 1243, column: 33, scope: !2100, atomGroup: 2, atomRank: 2)
!2103 = !DILocation(line: 1243, column: 33, scope: !2100, atomGroup: 2, atomRank: 1)
!2104 = !DILocation(line: 1246, column: 32, scope: !2101)
!2105 = !DILocation(line: 1246, column: 39, scope: !2101)
!2106 = !DILocation(line: 1244, column: 25, scope: !2107, atomGroup: 3, atomRank: 1)
!2107 = distinct !DILexicalBlock(scope: !2100, file: !2, line: 1243, column: 42)
!2108 = !DILocation(line: 1245, column: 9, scope: !2107)
!2109 = !DILocation(line: 1246, column: 9, scope: !2101)
!2110 = !DILocation(line: 1247, column: 20, scope: !2101)
!2111 = !DILocation(line: 1247, column: 20, scope: !2101, atomGroup: 4, atomRank: 2)
!2112 = !DILocation(line: 1248, column: 21, scope: !2101, atomGroup: 5, atomRank: 2)
!2113 = !DILocation(line: 1248, column: 21, scope: !2101, atomGroup: 5, atomRank: 1)
!2114 = !DILocation(line: 1249, column: 9, scope: !2101)
!2115 = !DILocation(line: 1250, column: 40, scope: !2101)
!2116 = !DILocation(line: 1250, column: 48, scope: !2101)
!2117 = !DILocation(line: 1250, column: 35, scope: !2101)
!2118 = !DILocation(line: 1250, column: 9, scope: !2101)
!2119 = !DILocation(line: 1252, column: 15, scope: !2120, atomGroup: 6, atomRank: 1)
!2120 = distinct !DILexicalBlock(scope: !2091, file: !2, line: 1252, column: 9)
!2121 = !DILocation(line: 1253, column: 16, scope: !2122)
!2122 = distinct !DILexicalBlock(scope: !2120, file: !2, line: 1252, column: 21)
!2123 = !DILocation(line: 1254, column: 17, scope: !2122, atomGroup: 8, atomRank: 2)
!2124 = !DILocation(line: 1254, column: 9, scope: !2122, atomGroup: 8, atomRank: 1)
!2125 = !DILocation(line: 1253, column: 16, scope: !2122, atomGroup: 7, atomRank: 2)
!2126 = !DILocation(line: 1258, column: 17, scope: !2127)
!2127 = distinct !DILexicalBlock(scope: !2122, file: !2, line: 1254, column: 37)
!2128 = !DILocation(line: 1259, column: 17, scope: !2127, atomGroup: 9, atomRank: 1)
!2129 = !DILocation(line: 1262, column: 17, scope: !2127)
!2130 = !DILocation(line: 1263, column: 17, scope: !2127, atomGroup: 10, atomRank: 1)
!2131 = !DILocation(line: 1265, column: 9, scope: !2122)
!2132 = !DILocation(line: 1266, column: 9, scope: !2122)
!2133 = !DILocation(line: 1267, column: 9, scope: !2122)
!2134 = !DILocation(line: 1268, column: 9, scope: !2122)
!2135 = !DILocation(line: 1269, column: 13, scope: !2136)
!2136 = distinct !DILexicalBlock(scope: !2122, file: !2, line: 1269, column: 13)
!2137 = !DILocation(line: 1269, column: 13, scope: !2136, atomGroup: 11, atomRank: 2)
!2138 = !DILocation(line: 1269, column: 13, scope: !2136, atomGroup: 11, atomRank: 1)
!2139 = !DILocation(line: 1270, column: 13, scope: !2140)
!2140 = distinct !DILexicalBlock(scope: !2136, file: !2, line: 1269, column: 42)
!2141 = !DILocation(line: 1271, column: 9, scope: !2140)
!2142 = !DILocation(line: 1274, column: 17, scope: !2143, atomGroup: 13, atomRank: 2)
!2143 = distinct !DILexicalBlock(scope: !2144, file: !2, line: 1273, column: 21)
!2144 = distinct !DILexicalBlock(scope: !2091, file: !2, line: 1273, column: 9)
!2145 = !DILocation(line: 1274, column: 9, scope: !2143, atomGroup: 13, atomRank: 1)
!2146 = !DILocation(line: 1277, column: 21, scope: !2147)
!2147 = distinct !DILexicalBlock(scope: !2148, file: !2, line: 1277, column: 21)
!2148 = distinct !DILexicalBlock(scope: !2143, file: !2, line: 1274, column: 37)
!2149 = !DILocation(line: 1277, column: 21, scope: !2147, atomGroup: 14, atomRank: 2)
!2150 = !DILocation(line: 1277, column: 49, scope: !2147, atomGroup: 14, atomRank: 1)
!2151 = !DILocation(line: 1277, column: 52, scope: !2147)
!2152 = !DILocation(line: 1277, column: 78, scope: !2147, atomGroup: 15, atomRank: 2)
!2153 = !DILocation(line: 1277, column: 49, scope: !2147, atomGroup: 15, atomRank: 1)
!2154 = !DILocation(line: 1278, column: 21, scope: !2155)
!2155 = distinct !DILexicalBlock(scope: !2147, file: !2, line: 1277, column: 87)
!2156 = !DILocation(line: 1279, column: 17, scope: !2155)
!2157 = !DILocation(line: 1287, column: 1, scope: !2091, atomGroup: 18, atomRank: 1)
!2158 = !DISubprogram(name: "ChrCam_RequestCut", scope: !2, file: !2, line: 115, type: !2159, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2159 = !DISubroutineType(types: !2160)
!2160 = !{null, !28, !14, !14}
!2161 = !DISubprogram(name: "BtlOpp_GetSeenAction", scope: !2, file: !2, line: 108, type: !251, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2162 = distinct !DISubprogram(name: "BtlAct_Action42", scope: !2, file: !2, line: 1290, type: !26, scopeLine: 1290, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !2163, keyInstructions: true)
!2163 = !{!2164, !2165}
!2164 = !DILocalVariable(name: "chr", arg: 1, scope: !2162, file: !2, line: 1290, type: !28)
!2165 = !DILocalVariable(name: "phase", arg: 2, scope: !2162, file: !2, line: 1290, type: !14)
!2166 = !DILocation(line: 0, scope: !2162)
!2167 = !DILocation(line: 1291, column: 15, scope: !2168, atomGroup: 1, atomRank: 1)
!2168 = distinct !DILexicalBlock(scope: !2162, file: !2, line: 1291, column: 9)
!2169 = !DILocation(line: 1292, column: 9, scope: !2170)
!2170 = distinct !DILexicalBlock(scope: !2168, file: !2, line: 1291, column: 21)
!2171 = !DILocation(line: 1293, column: 9, scope: !2170)
!2172 = !DILocation(line: 1294, column: 9, scope: !2170)
!2173 = !DILocation(line: 1294, column: 30, scope: !2170)
!2174 = !DILocation(line: 1294, column: 36, scope: !2170, atomGroup: 2, atomRank: 1)
!2175 = !DILocation(line: 1295, column: 9, scope: !2170)
!2176 = !DILocation(line: 1295, column: 30, scope: !2170)
!2177 = !DILocation(line: 1295, column: 36, scope: !2170, atomGroup: 3, atomRank: 1)
!2178 = !DILocation(line: 1296, column: 9, scope: !2170)
!2179 = !DILocation(line: 1297, column: 9, scope: !2170)
!2180 = !DILocation(line: 1298, column: 9, scope: !2170)
!2181 = !DILocation(line: 1299, column: 9, scope: !2170)
!2182 = !DILocation(line: 1300, column: 9, scope: !2170)
!2183 = !DILocation(line: 1301, column: 9, scope: !2170)
!2184 = !DILocation(line: 1303, column: 15, scope: !2185, atomGroup: 4, atomRank: 1)
!2185 = distinct !DILexicalBlock(scope: !2162, file: !2, line: 1303, column: 9)
!2186 = !DILocation(line: 1304, column: 9, scope: !2187)
!2187 = distinct !DILexicalBlock(scope: !2185, file: !2, line: 1303, column: 21)
!2188 = !DILocation(line: 1305, column: 13, scope: !2189)
!2189 = distinct !DILexicalBlock(scope: !2187, file: !2, line: 1305, column: 13)
!2190 = !DILocation(line: 1305, column: 13, scope: !2189, atomGroup: 5, atomRank: 2)
!2191 = !DILocation(line: 1305, column: 13, scope: !2189, atomGroup: 5, atomRank: 1)
!2192 = !DILocation(line: 1306, column: 13, scope: !2193)
!2193 = distinct !DILexicalBlock(scope: !2189, file: !2, line: 1305, column: 38)
!2194 = !DILocation(line: 1307, column: 9, scope: !2193)
!2195 = !DILocation(line: 1308, column: 13, scope: !2196)
!2196 = distinct !DILexicalBlock(scope: !2187, file: !2, line: 1308, column: 13)
!2197 = !DILocation(line: 1308, column: 13, scope: !2196, atomGroup: 6, atomRank: 2)
!2198 = !DILocation(line: 1308, column: 13, scope: !2196, atomGroup: 6, atomRank: 1)
!2199 = !DILocation(line: 1309, column: 13, scope: !2200)
!2200 = distinct !DILexicalBlock(scope: !2196, file: !2, line: 1308, column: 54)
!2201 = !DILocation(line: 1310, column: 9, scope: !2200)
!2202 = !DILocation(line: 1311, column: 9, scope: !2187)
!2203 = !DILocation(line: 1312, column: 9, scope: !2187)
!2204 = !DILocation(line: 1313, column: 9, scope: !2187)
!2205 = !DILocation(line: 1314, column: 9, scope: !2187)
!2206 = !DILocation(line: 1315, column: 13, scope: !2207)
!2207 = distinct !DILexicalBlock(scope: !2187, file: !2, line: 1315, column: 13)
!2208 = !DILocation(line: 1315, column: 13, scope: !2207, atomGroup: 7, atomRank: 2)
!2209 = !DILocation(line: 1315, column: 13, scope: !2207, atomGroup: 7, atomRank: 1)
!2210 = !DILocation(line: 1316, column: 13, scope: !2211)
!2211 = distinct !DILexicalBlock(scope: !2207, file: !2, line: 1315, column: 42)
!2212 = !DILocation(line: 1317, column: 9, scope: !2211)
!2213 = !DILocation(line: 1320, column: 16, scope: !2214, atomGroup: 9, atomRank: 2)
!2214 = distinct !DILexicalBlock(scope: !2215, file: !2, line: 1319, column: 21)
!2215 = distinct !DILexicalBlock(scope: !2162, file: !2, line: 1319, column: 9)
!2216 = !DILocation(line: 1320, column: 9, scope: !2214, atomGroup: 9, atomRank: 1)
!2217 = !DILocation(line: 1322, column: 1, scope: !2162, atomGroup: 10, atomRank: 1)
!2218 = !DISubprogram(name: "BtlMember_Damage", scope: !2, file: !2, line: 81, type: !1270, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2219 = !DISubprogram(name: "BtlAnim_SetDuration", scope: !2, file: !2, line: 55, type: !1953, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2220 = distinct !DISubprogram(name: "BtlAct_Action43", scope: !2, file: !2, line: 1325, type: !26, scopeLine: 1325, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !2221, keyInstructions: true)
!2221 = !{!2222, !2223}
!2222 = !DILocalVariable(name: "chr", arg: 1, scope: !2220, file: !2, line: 1325, type: !28)
!2223 = !DILocalVariable(name: "phase", arg: 2, scope: !2220, file: !2, line: 1325, type: !14)
!2224 = !DILocation(line: 0, scope: !2220)
!2225 = !DILocation(line: 1326, column: 15, scope: !2226, atomGroup: 1, atomRank: 1)
!2226 = distinct !DILexicalBlock(scope: !2220, file: !2, line: 1326, column: 9)
!2227 = !DILocation(line: 1327, column: 9, scope: !2228)
!2228 = distinct !DILexicalBlock(scope: !2226, file: !2, line: 1326, column: 21)
!2229 = !DILocation(line: 1328, column: 9, scope: !2228)
!2230 = !DILocation(line: 1329, column: 9, scope: !2228)
!2231 = !DILocation(line: 1329, column: 35, scope: !2228)
!2232 = !DILocation(line: 1329, column: 40, scope: !2228)
!2233 = !DILocation(line: 1329, column: 40, scope: !2228, atomGroup: 2, atomRank: 2)
!2234 = !DILocation(line: 1329, column: 40, scope: !2228, atomGroup: 2, atomRank: 1)
!2235 = !DILocation(line: 1331, column: 15, scope: !2236, atomGroup: 3, atomRank: 1)
!2236 = distinct !DILexicalBlock(scope: !2220, file: !2, line: 1331, column: 9)
!2237 = !DILocation(line: 1332, column: 13, scope: !2238)
!2238 = distinct !DILexicalBlock(scope: !2239, file: !2, line: 1332, column: 13)
!2239 = distinct !DILexicalBlock(scope: !2236, file: !2, line: 1331, column: 21)
!2240 = !DILocation(line: 1332, column: 13, scope: !2238, atomGroup: 4, atomRank: 2)
!2241 = !DILocation(line: 1332, column: 13, scope: !2238, atomGroup: 4, atomRank: 1)
!2242 = !DILocation(line: 1333, column: 13, scope: !2243)
!2243 = distinct !DILexicalBlock(scope: !2238, file: !2, line: 1332, column: 38)
!2244 = !DILocation(line: 1334, column: 9, scope: !2243)
!2245 = !DILocation(line: 1335, column: 9, scope: !2239)
!2246 = !DILocation(line: 1336, column: 9, scope: !2239)
!2247 = !DILocation(line: 1337, column: 13, scope: !2248)
!2248 = distinct !DILexicalBlock(scope: !2239, file: !2, line: 1337, column: 13)
!2249 = !DILocation(line: 1337, column: 13, scope: !2248, atomGroup: 5, atomRank: 2)
!2250 = !DILocation(line: 1337, column: 13, scope: !2248, atomGroup: 5, atomRank: 1)
!2251 = !DILocation(line: 1338, column: 13, scope: !2252)
!2252 = distinct !DILexicalBlock(scope: !2248, file: !2, line: 1337, column: 42)
!2253 = !DILocation(line: 1339, column: 9, scope: !2252)
!2254 = !DILocation(line: 1341, column: 1, scope: !2220, atomGroup: 6, atomRank: 1)
!2255 = !DISubprogram(name: "BtlMember_GetActive", scope: !2, file: !2, line: 82, type: !2256, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2256 = !DISubroutineType(types: !2257)
!2257 = !{!2258, !28}
!2258 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2259, size: 64)
!2259 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlActCMember", file: !31, line: 55, baseType: !2260)
!2260 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlActCMember", file: !31, line: 52, size: 1312, elements: !2261)
!2261 = !{!2262, !2266}
!2262 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !2260, file: !31, line: 53, baseType: !2263, size: 1280)
!2263 = !DICompositeType(tag: DW_TAG_array_type, baseType: !40, size: 1280, elements: !2264)
!2264 = !{!2265}
!2265 = !DISubrange(count: 160)
!2266 = !DIDerivedType(tag: DW_TAG_member, name: "unkA0", scope: !2260, file: !31, line: 54, baseType: !14, size: 32, offset: 1280)
!2267 = distinct !DISubprogram(name: "BtlAct_PlaySubAnim", scope: !2, file: !2, line: 1344, type: !26, scopeLine: 1344, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !2268, keyInstructions: true)
!2268 = !{!2269, !2270, !2271}
!2269 = !DILocalVariable(name: "chr", arg: 1, scope: !2267, file: !2, line: 1344, type: !28)
!2270 = !DILocalVariable(name: "anim", arg: 2, scope: !2267, file: !2, line: 1344, type: !14)
!2271 = !DILocalVariable(name: "obj", scope: !2267, file: !2, line: 1345, type: !2272)
!2272 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!2273 = !DILocation(line: 0, scope: !2267)
!2274 = !DILocation(line: 1345, column: 33, scope: !2267, atomGroup: 1, atomRank: 3)
!2275 = !DILocation(line: 1347, column: 5, scope: !2267)
!2276 = !DILocation(line: 1348, column: 34, scope: !2267)
!2277 = !DILocation(line: 1348, column: 12, scope: !2267, atomGroup: 3, atomRank: 2)
!2278 = !DILocation(line: 1348, column: 5, scope: !2267, atomGroup: 3, atomRank: 1)
!2279 = !DISubprogram(name: "BtlChar_GetObj", scope: !2, file: !2, line: 61, type: !2280, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2280 = !DISubroutineType(types: !2281)
!2281 = !{!2282, !28}
!2282 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!2283 = !DISubprogram(name: "BtlAnim_PlaySub", scope: !2, file: !2, line: 53, type: !257, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2284 = !DISubprogram(name: "BtlObjAnim_MaskToNode", scope: !2, file: !2, line: 123, type: !433, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2285 = !DISubprogram(name: "BtlObjAnim_QueryEvent", scope: !2, file: !2, line: 124, type: !2286, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2286 = !DISubroutineType(types: !2287)
!2287 = !{!14, !2282, !2288, !14, !14}
!2288 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !11, line: 20, baseType: !2289)
!2289 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!2290 = distinct !DISubprogram(name: "BtlAct_KiBlastHandler", scope: !2, file: !2, line: 1357, type: !26, scopeLine: 1357, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !2291, keyInstructions: true)
!2291 = !{!2292, !2293, !2294, !2295, !2296, !2297, !2301, !2302, !2307, !2308, !2309, !2316, !2317, !2319}
!2292 = !DILocalVariable(name: "chr", arg: 1, scope: !2290, file: !2, line: 1357, type: !28)
!2293 = !DILocalVariable(name: "phase", arg: 2, scope: !2290, file: !2, line: 1357, type: !14)
!2294 = !DILocalVariable(name: "pos", scope: !2290, file: !2, line: 1358, type: !79)
!2295 = !DILocalVariable(name: "idle", scope: !2290, file: !2, line: 1359, type: !14)
!2296 = !DILocalVariable(name: "zero", scope: !2290, file: !2, line: 1360, type: !10)
!2297 = !DILocalVariable(name: "__r2l85", scope: !2298, file: !2, line: 1375, type: !14)
!2298 = distinct !DILexicalBlock(scope: !2299, file: !2, line: 1375, column: 10)
!2299 = distinct !DILexicalBlock(scope: !2300, file: !2, line: 1362, column: 21)
!2300 = distinct !DILexicalBlock(scope: !2290, file: !2, line: 1362, column: 9)
!2301 = !DILocalVariable(name: "__r2l86", scope: !2298, file: !2, line: 1375, type: !28)
!2302 = !DILocalVariable(name: "__r2l87", scope: !2303, file: !2, line: 1386, type: !15)
!2303 = distinct !DILexicalBlock(scope: !2304, file: !2, line: 1386, column: 18)
!2304 = distinct !DILexicalBlock(scope: !2305, file: !2, line: 1382, column: 37)
!2305 = distinct !DILexicalBlock(scope: !2306, file: !2, line: 1380, column: 21)
!2306 = distinct !DILexicalBlock(scope: !2290, file: !2, line: 1380, column: 9)
!2307 = !DILocalVariable(name: "__r2l88", scope: !2303, file: !2, line: 1386, type: !15)
!2308 = !DILocalVariable(name: "__r2l89", scope: !2303, file: !2, line: 1386, type: !28)
!2309 = !DILocalVariable(name: "__r2l90", scope: !2310, file: !2, line: 1420, type: !14)
!2310 = distinct !DILexicalBlock(scope: !2311, file: !2, line: 1420, column: 22)
!2311 = distinct !DILexicalBlock(scope: !2312, file: !2, line: 1419, column: 50)
!2312 = distinct !DILexicalBlock(scope: !2313, file: !2, line: 1419, column: 21)
!2313 = distinct !DILexicalBlock(scope: !2314, file: !2, line: 1416, column: 37)
!2314 = distinct !DILexicalBlock(scope: !2315, file: !2, line: 1414, column: 21)
!2315 = distinct !DILexicalBlock(scope: !2290, file: !2, line: 1414, column: 9)
!2316 = !DILocalVariable(name: "__r2l91", scope: !2310, file: !2, line: 1420, type: !28)
!2317 = !DILocalVariable(name: "__r2l92", scope: !2318, file: !2, line: 1426, type: !14)
!2318 = distinct !DILexicalBlock(scope: !2313, file: !2, line: 1426, column: 18)
!2319 = !DILocalVariable(name: "__r2l93", scope: !2318, file: !2, line: 1426, type: !28)
!2320 = distinct !DIAssignID()
!2321 = !DILocation(line: 0, scope: !2290)
!2322 = !DILocation(line: 1358, column: 5, scope: !2290)
!2323 = !DILocation(line: 1362, column: 15, scope: !2300, atomGroup: 1, atomRank: 1)
!2324 = !DILocation(line: 1363, column: 13, scope: !2325)
!2325 = distinct !DILexicalBlock(scope: !2299, file: !2, line: 1363, column: 13)
!2326 = !DILocation(line: 1363, column: 33, scope: !2325, atomGroup: 2, atomRank: 2)
!2327 = !DILocation(line: 1363, column: 33, scope: !2325, atomGroup: 2, atomRank: 1)
!2328 = !DILocation(line: 1364, column: 25, scope: !2329, atomGroup: 3, atomRank: 1)
!2329 = distinct !DILexicalBlock(scope: !2325, file: !2, line: 1363, column: 42)
!2330 = !DILocation(line: 1366, column: 18, scope: !2331)
!2331 = distinct !DILexicalBlock(scope: !2299, file: !2, line: 1366, column: 13)
!2332 = !DILocation(line: 1366, column: 25, scope: !2331, atomGroup: 4, atomRank: 1)
!2333 = !DILocation(line: 1366, column: 25, scope: !2331, atomGroup: 4, atomRank: 2)
!2334 = !DILocation(line: 1367, column: 13, scope: !2335)
!2335 = distinct !DILexicalBlock(scope: !2331, file: !2, line: 1366, column: 31)
!2336 = !DILocation(line: 1368, column: 25, scope: !2335, atomGroup: 5, atomRank: 1)
!2337 = !DILocation(line: 1369, column: 9, scope: !2335)
!2338 = !DILocation(line: 1370, column: 13, scope: !2339)
!2339 = distinct !DILexicalBlock(scope: !2331, file: !2, line: 1369, column: 16)
!2340 = !DILocation(line: 1371, column: 18, scope: !2341)
!2341 = distinct !DILexicalBlock(scope: !2339, file: !2, line: 1371, column: 17)
!2342 = !DILocation(line: 1371, column: 18, scope: !2341, atomGroup: 6, atomRank: 2)
!2343 = !DILocation(line: 1371, column: 47, scope: !2341, atomGroup: 6, atomRank: 1)
!2344 = !DILocation(line: 1371, column: 52, scope: !2341)
!2345 = !DILocation(line: 1371, column: 75, scope: !2341)
!2346 = !DILocation(line: 1371, column: 75, scope: !2341, atomGroup: 7, atomRank: 2)
!2347 = !DILocation(line: 1371, column: 47, scope: !2341, atomGroup: 7, atomRank: 1)
!2348 = !DILocation(line: 1372, column: 29, scope: !2349, atomGroup: 8, atomRank: 1)
!2349 = distinct !DILexicalBlock(scope: !2341, file: !2, line: 1371, column: 85)
!2350 = !DILocation(line: 1373, column: 13, scope: !2349)
!2351 = !DILocation(line: 1375, column: 35, scope: !2298, atomGroup: 9, atomRank: 2)
!2352 = !DILocation(line: 0, scope: !2298)
!2353 = !DILocation(line: 1375, column: 92, scope: !2298)
!2354 = !DILocation(line: 1376, column: 9, scope: !2299)
!2355 = !DILocation(line: 1377, column: 24, scope: !2299)
!2356 = !DILocation(line: 1377, column: 14, scope: !2299)
!2357 = !DILocation(line: 1377, column: 21, scope: !2299)
!2358 = !DILocation(line: 1377, column: 21, scope: !2299, atomGroup: 11, atomRank: 2)
!2359 = !DILocation(line: 1377, column: 21, scope: !2299, atomGroup: 11, atomRank: 1)
!2360 = !DILocation(line: 1378, column: 14, scope: !2299)
!2361 = !DILocation(line: 1378, column: 21, scope: !2299, atomGroup: 12, atomRank: 1)
!2362 = !DILocation(line: 1380, column: 15, scope: !2306, atomGroup: 13, atomRank: 1)
!2363 = !DILocation(line: 1381, column: 16, scope: !2305)
!2364 = !DILocation(line: 1382, column: 17, scope: !2305, atomGroup: 15, atomRank: 2)
!2365 = !DILocation(line: 1382, column: 9, scope: !2305, atomGroup: 15, atomRank: 1)
!2366 = !DILocation(line: 1381, column: 16, scope: !2305, atomGroup: 14, atomRank: 2)
!2367 = !DILocation(line: 1385, column: 17, scope: !2304)
!2368 = !DILocation(line: 1386, column: 43, scope: !2303)
!2369 = !DILocation(line: 1386, column: 62, scope: !2303, atomGroup: 16, atomRank: 2)
!2370 = !DILocation(line: 0, scope: !2303)
!2371 = !DILocation(line: 1386, column: 91, scope: !2303)
!2372 = !DILocation(line: 1386, column: 110, scope: !2303, atomGroup: 17, atomRank: 2)
!2373 = !DILocation(line: 1386, column: 145, scope: !2303)
!2374 = !DILocation(line: 1387, column: 17, scope: !2304, atomGroup: 19, atomRank: 1)
!2375 = !DILocation(line: 1390, column: 17, scope: !2304)
!2376 = !DILocation(line: 1391, column: 22, scope: !2377)
!2377 = distinct !DILexicalBlock(scope: !2304, file: !2, line: 1391, column: 21)
!2378 = !DILocation(line: 1391, column: 22, scope: !2377, atomGroup: 20, atomRank: 2)
!2379 = !DILocation(line: 1391, column: 21, scope: !2377, atomGroup: 20, atomRank: 1)
!2380 = !DILocation(line: 1392, column: 21, scope: !2381)
!2381 = distinct !DILexicalBlock(scope: !2377, file: !2, line: 1391, column: 51)
!2382 = !DILocation(line: 1393, column: 17, scope: !2381)
!2383 = !DILocation(line: 1394, column: 17, scope: !2304)
!2384 = !DILocation(line: 1395, column: 17, scope: !2304, atomGroup: 21, atomRank: 1)
!2385 = !DILocation(line: 1398, column: 9, scope: !2305)
!2386 = !DILocation(line: 1399, column: 9, scope: !2305)
!2387 = !DILocation(line: 1400, column: 9, scope: !2305)
!2388 = !DILocation(line: 1401, column: 13, scope: !2389)
!2389 = distinct !DILexicalBlock(scope: !2305, file: !2, line: 1401, column: 13)
!2390 = !DILocation(line: 1401, column: 13, scope: !2389, atomGroup: 23, atomRank: 2)
!2391 = !DILocation(line: 1401, column: 13, scope: !2389, atomGroup: 23, atomRank: 1)
!2392 = !DILocation(line: 1402, column: 13, scope: !2393)
!2393 = distinct !DILexicalBlock(scope: !2389, file: !2, line: 1401, column: 42)
!2394 = !DILocation(line: 1403, column: 9, scope: !2393)
!2395 = !DILocation(line: 1404, column: 13, scope: !2396)
!2396 = distinct !DILexicalBlock(scope: !2305, file: !2, line: 1404, column: 13)
!2397 = !DILocation(line: 1404, column: 13, scope: !2396, atomGroup: 24, atomRank: 2)
!2398 = !DILocation(line: 0, scope: !2396)
!2399 = !DILocation(line: 1404, column: 13, scope: !2396, atomGroup: 24, atomRank: 1)
!2400 = !DILocation(line: 1405, column: 40, scope: !2401)
!2401 = distinct !DILexicalBlock(scope: !2396, file: !2, line: 1404, column: 39)
!2402 = !DILocation(line: 1405, column: 13, scope: !2401)
!2403 = !DILocation(line: 1406, column: 40, scope: !2401)
!2404 = !DILocation(line: 1406, column: 13, scope: !2401)
!2405 = !DILocation(line: 1407, column: 9, scope: !2401)
!2406 = !DILocation(line: 1408, column: 39, scope: !2407)
!2407 = distinct !DILexicalBlock(scope: !2396, file: !2, line: 1407, column: 16)
!2408 = !DILocation(line: 1408, column: 60, scope: !2407)
!2409 = !DILocation(line: 1408, column: 29, scope: !2407, atomGroup: 25, atomRank: 2)
!2410 = !DILocation(line: 1408, column: 27, scope: !2407, atomGroup: 25, atomRank: 1)
!2411 = !DILocation(line: 1409, column: 25, scope: !2407)
!2412 = !DILocation(line: 1409, column: 27, scope: !2407, atomGroup: 26, atomRank: 1)
!2413 = !DILocation(line: 1410, column: 39, scope: !2407)
!2414 = !DILocation(line: 1410, column: 60, scope: !2407)
!2415 = !DILocation(line: 1410, column: 29, scope: !2407, atomGroup: 27, atomRank: 2)
!2416 = !DILocation(line: 1410, column: 25, scope: !2407)
!2417 = !DILocation(line: 1410, column: 27, scope: !2407, atomGroup: 27, atomRank: 1)
!2418 = !DILocation(line: 1411, column: 25, scope: !2407)
!2419 = !DILocation(line: 1411, column: 27, scope: !2407, atomGroup: 28, atomRank: 1)
!2420 = !DILocation(line: 1415, column: 9, scope: !2314)
!2421 = !DILocation(line: 1416, column: 17, scope: !2314, atomGroup: 30, atomRank: 2)
!2422 = !DILocation(line: 1416, column: 9, scope: !2314, atomGroup: 30, atomRank: 1)
!2423 = !DILocation(line: 1419, column: 21, scope: !2312)
!2424 = !DILocation(line: 1419, column: 21, scope: !2312, atomGroup: 31, atomRank: 2)
!2425 = !DILocation(line: 1419, column: 21, scope: !2312, atomGroup: 31, atomRank: 1)
!2426 = !DILocation(line: 1420, column: 47, scope: !2310, atomGroup: 32, atomRank: 2)
!2427 = !DILocation(line: 0, scope: !2310)
!2428 = !DILocation(line: 1420, column: 100, scope: !2310)
!2429 = !DILocation(line: 1421, column: 17, scope: !2311)
!2430 = !DILocation(line: 1425, column: 17, scope: !2313)
!2431 = !DILocation(line: 1426, column: 43, scope: !2318, atomGroup: 35, atomRank: 2)
!2432 = !DILocation(line: 0, scope: !2318)
!2433 = !DILocation(line: 1426, column: 96, scope: !2318)
!2434 = !DILocation(line: 1427, column: 17, scope: !2313, atomGroup: 37, atomRank: 1)
!2435 = !DILocation(line: 1430, column: 1, scope: !2290)
!2436 = !DILocation(line: 1430, column: 1, scope: !2290, atomGroup: 38, atomRank: 1)
!2437 = !DISubprogram(name: "BtlChar_TestMemberUnk70", scope: !2, file: !2, line: 73, type: !251, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2438 = !DISubprogram(name: "BtlKiBlast_GetKiCost", scope: !2, file: !2, line: 130, type: !251, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2439 = !DISubprogram(name: "BtlMember_SpendKi", scope: !2, file: !2, line: 88, type: !1270, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2440 = !DISubprogram(name: "BtlKiBlast_GetHitsOf", scope: !2, file: !2, line: 131, type: !26, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2441 = !DISubprogram(name: "BtlAct_SetPitchMotion", scope: !2, file: !2, line: 38, type: !2442, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2442 = !DISubroutineType(types: !2443)
!2443 = !{null, !28, !14, !14, !14}
!2444 = !DISubprogram(name: "BtlCharApi_GetNodePos", scope: !2, file: !2, line: 128, type: !2445, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2445 = !DISubroutineType(types: !2446)
!2446 = !{null, !14, !14, !1247}
!2447 = !DISubprogram(name: "BtlCharApi_CalcAimDir", scope: !2, file: !2, line: 129, type: !2448, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2448 = !DISubroutineType(types: !2449)
!2449 = !{null, !14, !14, !1247, !1247, !10, !10}
!2450 = distinct !DISubprogram(name: "BtlAct_ChargedKiBlastHandler", scope: !2, file: !2, line: 1433, type: !26, scopeLine: 1433, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !2451, keyInstructions: true)
!2451 = !{!2452, !2453, !2454, !2455, !2456, !2457, !2463, !2467, !2468, !2470, !2471}
!2452 = !DILocalVariable(name: "chr", arg: 1, scope: !2450, file: !2, line: 1433, type: !28)
!2453 = !DILocalVariable(name: "phase", arg: 2, scope: !2450, file: !2, line: 1433, type: !14)
!2454 = !DILocalVariable(name: "pos", scope: !2450, file: !2, line: 1434, type: !79)
!2455 = !DILocalVariable(name: "frame", scope: !2450, file: !2, line: 1435, type: !10)
!2456 = !DILocalVariable(name: "zero", scope: !2450, file: !2, line: 1436, type: !10)
!2457 = !DILocalVariable(name: "__r2l94", scope: !2458, file: !2, line: 1462, type: !2282)
!2458 = distinct !DILexicalBlock(scope: !2459, file: !2, line: 1462, column: 35)
!2459 = distinct !DILexicalBlock(scope: !2460, file: !2, line: 1462, column: 21)
!2460 = distinct !DILexicalBlock(scope: !2461, file: !2, line: 1447, column: 37)
!2461 = distinct !DILexicalBlock(scope: !2462, file: !2, line: 1446, column: 21)
!2462 = distinct !DILexicalBlock(scope: !2450, file: !2, line: 1446, column: 9)
!2463 = !DILocalVariable(name: "__r2l95", scope: !2464, file: !2, line: 1466, type: !14)
!2464 = distinct !DILexicalBlock(scope: !2465, file: !2, line: 1466, column: 22)
!2465 = distinct !DILexicalBlock(scope: !2466, file: !2, line: 1465, column: 41)
!2466 = distinct !DILexicalBlock(scope: !2460, file: !2, line: 1465, column: 21)
!2467 = !DILocalVariable(name: "__r2l96", scope: !2464, file: !2, line: 1466, type: !28)
!2468 = !DILocalVariable(name: "__r2l97", scope: !2469, file: !2, line: 1478, type: !15)
!2469 = distinct !DILexicalBlock(scope: !2461, file: !2, line: 1478, column: 10)
!2470 = !DILocalVariable(name: "__r2l98", scope: !2469, file: !2, line: 1478, type: !15)
!2471 = !DILocalVariable(name: "__r2l99", scope: !2469, file: !2, line: 1478, type: !28)
!2472 = distinct !DIAssignID()
!2473 = !DILocation(line: 0, scope: !2450)
!2474 = !DILocation(line: 1434, column: 5, scope: !2450)
!2475 = !DILocation(line: 1438, column: 15, scope: !2476, atomGroup: 1, atomRank: 1)
!2476 = distinct !DILexicalBlock(scope: !2450, file: !2, line: 1438, column: 9)
!2477 = !DILocation(line: 1439, column: 9, scope: !2478)
!2478 = distinct !DILexicalBlock(scope: !2476, file: !2, line: 1438, column: 21)
!2479 = !DILocation(line: 0, scope: !2267, inlinedAt: !2480)
!2480 = distinct !DILocation(line: 1440, column: 23, scope: !2478)
!2481 = !DILocation(line: 1345, column: 33, scope: !2267, inlinedAt: !2480, atomGroup: 1, atomRank: 3)
!2482 = !DILocation(line: 1347, column: 5, scope: !2267, inlinedAt: !2480)
!2483 = !DILocation(line: 1348, column: 34, scope: !2267, inlinedAt: !2480)
!2484 = !DILocation(line: 1348, column: 12, scope: !2267, inlinedAt: !2480, atomGroup: 3, atomRank: 2)
!2485 = !DILocation(line: 1440, column: 14, scope: !2478)
!2486 = !DILocation(line: 1440, column: 21, scope: !2478, atomGroup: 2, atomRank: 1)
!2487 = !DILocation(line: 1441, column: 9, scope: !2478)
!2488 = !DILocation(line: 1442, column: 9, scope: !2478)
!2489 = !DILocation(line: 1443, column: 14, scope: !2478)
!2490 = !DILocation(line: 1443, column: 20, scope: !2478)
!2491 = !DILocation(line: 1443, column: 20, scope: !2478, atomGroup: 3, atomRank: 2)
!2492 = !DILocation(line: 1443, column: 20, scope: !2478, atomGroup: 3, atomRank: 1)
!2493 = !DILocation(line: 1444, column: 14, scope: !2478)
!2494 = !DILocation(line: 1444, column: 21, scope: !2478, atomGroup: 4, atomRank: 1)
!2495 = !DILocation(line: 1446, column: 15, scope: !2462, atomGroup: 5, atomRank: 1)
!2496 = !DILocation(line: 1447, column: 17, scope: !2461, atomGroup: 6, atomRank: 2)
!2497 = !DILocation(line: 1447, column: 9, scope: !2461, atomGroup: 6, atomRank: 1)
!2498 = !DILocation(line: 1449, column: 17, scope: !2460)
!2499 = !DILocation(line: 1450, column: 17, scope: !2460)
!2500 = !DILocation(line: 1451, column: 17, scope: !2460, atomGroup: 7, atomRank: 1)
!2501 = !DILocation(line: 1453, column: 17, scope: !2460)
!2502 = !DILocation(line: 1454, column: 17, scope: !2460)
!2503 = !DILocation(line: 1455, column: 31, scope: !2460, atomGroup: 8, atomRank: 2)
!2504 = !DILocation(line: 1455, column: 22, scope: !2460)
!2505 = !DILocation(line: 1455, column: 29, scope: !2460, atomGroup: 8, atomRank: 1)
!2506 = !DILocation(line: 1456, column: 17, scope: !2460, atomGroup: 9, atomRank: 1)
!2507 = !DILocation(line: 1458, column: 21, scope: !2508)
!2508 = distinct !DILexicalBlock(scope: !2460, file: !2, line: 1458, column: 21)
!2509 = !DILocation(line: 1458, column: 21, scope: !2508, atomGroup: 10, atomRank: 2)
!2510 = !DILocation(line: 1458, column: 21, scope: !2508, atomGroup: 10, atomRank: 1)
!2511 = !DILocation(line: 1459, column: 21, scope: !2512)
!2512 = distinct !DILexicalBlock(scope: !2508, file: !2, line: 1458, column: 46)
!2513 = !DILocation(line: 1460, column: 17, scope: !2512)
!2514 = !DILocation(line: 1461, column: 25, scope: !2460, atomGroup: 11, atomRank: 2)
!2515 = !DILocation(line: 1462, column: 60, scope: !2458, atomGroup: 12, atomRank: 2)
!2516 = !DILocation(line: 0, scope: !2458)
!2517 = !DILocation(line: 1462, column: 82, scope: !2458)
!2518 = !DILocation(line: 1462, column: 29, scope: !2459)
!2519 = !DILocation(line: 1462, column: 27, scope: !2459, atomGroup: 13, atomRank: 2)
!2520 = !DILocation(line: 1462, column: 27, scope: !2459, atomGroup: 13, atomRank: 1)
!2521 = !DILocation(line: 1463, column: 21, scope: !2522)
!2522 = distinct !DILexicalBlock(scope: !2459, file: !2, line: 1462, column: 127)
!2523 = !DILocation(line: 1464, column: 17, scope: !2522)
!2524 = !DILocation(line: 1465, column: 21, scope: !2466)
!2525 = !DILocation(line: 1465, column: 21, scope: !2466, atomGroup: 14, atomRank: 2)
!2526 = !DILocation(line: 1465, column: 21, scope: !2466, atomGroup: 14, atomRank: 1)
!2527 = !DILocation(line: 1466, column: 47, scope: !2464, atomGroup: 15, atomRank: 2)
!2528 = !DILocation(line: 0, scope: !2464)
!2529 = !DILocation(line: 1466, column: 104, scope: !2464)
!2530 = !DILocation(line: 1467, column: 21, scope: !2465)
!2531 = !DILocation(line: 1468, column: 17, scope: !2465)
!2532 = !DILocation(line: 1472, column: 9, scope: !2461)
!2533 = !DILocation(line: 1473, column: 9, scope: !2461)
!2534 = !DILocation(line: 1474, column: 9, scope: !2461)
!2535 = !DILocation(line: 1475, column: 13, scope: !2536)
!2536 = distinct !DILexicalBlock(scope: !2461, file: !2, line: 1475, column: 13)
!2537 = !DILocation(line: 1475, column: 13, scope: !2536, atomGroup: 19, atomRank: 2)
!2538 = !DILocation(line: 1475, column: 13, scope: !2536, atomGroup: 19, atomRank: 1)
!2539 = !DILocation(line: 1476, column: 13, scope: !2540)
!2540 = distinct !DILexicalBlock(scope: !2536, file: !2, line: 1475, column: 42)
!2541 = !DILocation(line: 1477, column: 9, scope: !2540)
!2542 = !DILocation(line: 1478, column: 35, scope: !2469)
!2543 = !DILocation(line: 1478, column: 54, scope: !2469, atomGroup: 20, atomRank: 2)
!2544 = !DILocation(line: 0, scope: !2469)
!2545 = !DILocation(line: 1478, column: 83, scope: !2469)
!2546 = !DILocation(line: 1478, column: 102, scope: !2469, atomGroup: 21, atomRank: 2)
!2547 = !DILocation(line: 1478, column: 137, scope: !2469)
!2548 = !DILocation(line: 1479, column: 13, scope: !2549)
!2549 = distinct !DILexicalBlock(scope: !2461, file: !2, line: 1479, column: 13)
!2550 = !DILocation(line: 1479, column: 13, scope: !2549, atomGroup: 23, atomRank: 2)
!2551 = !DILocation(line: 1479, column: 13, scope: !2549, atomGroup: 23, atomRank: 1)
!2552 = !DILocation(line: 1480, column: 40, scope: !2553)
!2553 = distinct !DILexicalBlock(scope: !2549, file: !2, line: 1479, column: 39)
!2554 = !DILocation(line: 1480, column: 13, scope: !2553)
!2555 = !DILocation(line: 1481, column: 40, scope: !2553)
!2556 = !DILocation(line: 1481, column: 52, scope: !2553)
!2557 = !DILocation(line: 1481, column: 72, scope: !2553)
!2558 = !DILocation(line: 1481, column: 13, scope: !2553)
!2559 = !DILocation(line: 1482, column: 9, scope: !2553)
!2560 = !DILocation(line: 1483, column: 39, scope: !2561)
!2561 = distinct !DILexicalBlock(scope: !2549, file: !2, line: 1482, column: 16)
!2562 = !DILocation(line: 1483, column: 60, scope: !2561)
!2563 = !DILocation(line: 1483, column: 29, scope: !2561, atomGroup: 24, atomRank: 2)
!2564 = !DILocation(line: 1483, column: 18, scope: !2561)
!2565 = !DILocation(line: 1483, column: 27, scope: !2561, atomGroup: 24, atomRank: 1)
!2566 = !DILocation(line: 1484, column: 25, scope: !2561)
!2567 = !DILocation(line: 1484, column: 27, scope: !2561, atomGroup: 25, atomRank: 1)
!2568 = !DILocation(line: 1485, column: 39, scope: !2561)
!2569 = !DILocation(line: 1485, column: 60, scope: !2561)
!2570 = !DILocation(line: 1485, column: 29, scope: !2561, atomGroup: 26, atomRank: 2)
!2571 = !DILocation(line: 1485, column: 25, scope: !2561)
!2572 = !DILocation(line: 1485, column: 27, scope: !2561, atomGroup: 26, atomRank: 1)
!2573 = !DILocation(line: 1486, column: 25, scope: !2561)
!2574 = !DILocation(line: 1486, column: 27, scope: !2561, atomGroup: 27, atomRank: 1)
!2575 = !DILocation(line: 1490, column: 13, scope: !2576)
!2576 = distinct !DILexicalBlock(scope: !2577, file: !2, line: 1490, column: 13)
!2577 = distinct !DILexicalBlock(scope: !2578, file: !2, line: 1489, column: 21)
!2578 = distinct !DILexicalBlock(scope: !2450, file: !2, line: 1489, column: 9)
!2579 = !DILocation(line: 1490, column: 32, scope: !2576, atomGroup: 29, atomRank: 2)
!2580 = !DILocation(line: 1490, column: 32, scope: !2576, atomGroup: 29, atomRank: 1)
!2581 = !DILocation(line: 1491, column: 17, scope: !2582)
!2582 = distinct !DILexicalBlock(scope: !2583, file: !2, line: 1491, column: 17)
!2583 = distinct !DILexicalBlock(scope: !2576, file: !2, line: 1490, column: 41)
!2584 = !DILocation(line: 1491, column: 17, scope: !2582, atomGroup: 30, atomRank: 2)
!2585 = !DILocation(line: 1491, column: 17, scope: !2582, atomGroup: 30, atomRank: 1)
!2586 = !DILocation(line: 1492, column: 17, scope: !2587)
!2587 = distinct !DILexicalBlock(scope: !2582, file: !2, line: 1491, column: 52)
!2588 = !DILocation(line: 1493, column: 13, scope: !2587)
!2589 = !DILocation(line: 1496, column: 1, scope: !2450)
!2590 = !DILocation(line: 1496, column: 1, scope: !2450, atomGroup: 31, atomRank: 1)
!2591 = !DISubprogram(name: "BtlAnim_GetFrame", scope: !2, file: !2, line: 46, type: !529, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2592 = distinct !DISubprogram(name: "BtlAct_DashKiBlastHandler", scope: !2, file: !2, line: 1503, type: !26, scopeLine: 1503, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !2593, keyInstructions: true)
!2593 = !{!2594, !2595, !2596, !2597, !2599, !2600, !2601, !2602, !2603, !2604, !2608, !2609, !2611, !2615, !2616, !2620, !2621, !2623, !2624, !2625, !2627, !2628, !2629, !2630, !2631, !2632, !2635, !2636, !2638, !2639, !2643, !2644, !2652}
!2594 = !DILocalVariable(name: "chr", arg: 1, scope: !2592, file: !2, line: 1503, type: !28)
!2595 = !DILocalVariable(name: "phase", arg: 2, scope: !2592, file: !2, line: 1503, type: !14)
!2596 = !DILocalVariable(name: "anim", scope: !2592, file: !2, line: 1504, type: !14)
!2597 = !DILocalVariable(name: "dir", scope: !2592, file: !2, line: 1505, type: !2598)
!2598 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !79, size: 32)
!2599 = !DILocalVariable(name: "speed", scope: !2592, file: !2, line: 1506, type: !10)
!2600 = !DILocalVariable(name: "yawAccel", scope: !2592, file: !2, line: 1507, type: !10)
!2601 = !DILocalVariable(name: "max", scope: !2592, file: !2, line: 1508, type: !10)
!2602 = !DILocalVariable(name: "tmp", scope: !2592, file: !2, line: 1509, type: !10)
!2603 = !DILocalVariable(name: "tmp2", scope: !2592, file: !2, line: 1510, type: !10)
!2604 = !DILocalVariable(name: "__r2l100", scope: !2605, file: !2, line: 1533, type: !14)
!2605 = distinct !DILexicalBlock(scope: !2606, file: !2, line: 1533, column: 10)
!2606 = distinct !DILexicalBlock(scope: !2607, file: !2, line: 1512, column: 21)
!2607 = distinct !DILexicalBlock(scope: !2592, file: !2, line: 1512, column: 9)
!2608 = !DILocalVariable(name: "__r2l101", scope: !2605, file: !2, line: 1533, type: !28)
!2609 = !DILocalVariable(name: "__r2l102", scope: !2610, file: !2, line: 1535, type: !2282)
!2610 = distinct !DILexicalBlock(scope: !2606, file: !2, line: 1535, column: 25)
!2611 = !DILocalVariable(name: "__r2l103", scope: !2612, file: !2, line: 1543, type: !1247)
!2612 = distinct !DILexicalBlock(scope: !2613, file: !2, line: 1543, column: 10)
!2613 = distinct !DILexicalBlock(scope: !2614, file: !2, line: 1538, column: 21)
!2614 = distinct !DILexicalBlock(scope: !2592, file: !2, line: 1538, column: 9)
!2615 = !DILocalVariable(name: "__r2l104", scope: !2612, file: !2, line: 1543, type: !2598)
!2616 = !DILocalVariable(name: "__r2l105", scope: !2617, file: !2, line: 1562, type: !15)
!2617 = distinct !DILexicalBlock(scope: !2618, file: !2, line: 1562, column: 22)
!2618 = distinct !DILexicalBlock(scope: !2619, file: !2, line: 1560, column: 61)
!2619 = distinct !DILexicalBlock(scope: !2613, file: !2, line: 1560, column: 13)
!2620 = !DILocalVariable(name: "__r2l106", scope: !2617, file: !2, line: 1562, type: !28)
!2621 = !DILocalVariable(name: "__r2l141", scope: !2622, file: !2, line: 1567, type: !10)
!2622 = distinct !DILexicalBlock(scope: !2618, file: !2, line: 1567, column: 14)
!2623 = !DILocalVariable(name: "__r2l142", scope: !2622, file: !2, line: 1567, type: !12)
!2624 = !DILocalVariable(name: "__r2l143", scope: !2622, file: !2, line: 1567, type: !10)
!2625 = !DILocalVariable(name: "__r2l107", scope: !2626, file: !2, line: 1567, type: !12)
!2626 = distinct !DILexicalBlock(scope: !2622, file: !2, line: 1567, column: 104)
!2627 = !DILocalVariable(name: "__r2l108", scope: !2626, file: !2, line: 1567, type: !12)
!2628 = !DILocalVariable(name: "__r2l144", scope: !2622, file: !2, line: 1567, type: !12)
!2629 = !DILocalVariable(name: "__r2l145", scope: !2622, file: !2, line: 1567, type: !10)
!2630 = !DILocalVariable(name: "__r2l146", scope: !2622, file: !2, line: 1567, type: !10)
!2631 = !DILocalVariable(name: "__r2l147", scope: !2622, file: !2, line: 1567, type: !28)
!2632 = !DILocalVariable(name: "__r2l109", scope: !2633, file: !2, line: 1572, type: !15)
!2633 = distinct !DILexicalBlock(scope: !2634, file: !2, line: 1572, column: 22)
!2634 = distinct !DILexicalBlock(scope: !2619, file: !2, line: 1571, column: 16)
!2635 = !DILocalVariable(name: "__r2l110", scope: !2633, file: !2, line: 1572, type: !28)
!2636 = !DILocalVariable(name: "__r2l111", scope: !2637, file: !2, line: 1573, type: !10)
!2637 = distinct !DILexicalBlock(scope: !2634, file: !2, line: 1573, column: 14)
!2638 = !DILocalVariable(name: "__r2l112", scope: !2637, file: !2, line: 1573, type: !28)
!2639 = !DILocalVariable(name: "__r2l113", scope: !2640, file: !2, line: 1587, type: !10)
!2640 = distinct !DILexicalBlock(scope: !2641, file: !2, line: 1587, column: 14)
!2641 = distinct !DILexicalBlock(scope: !2642, file: !2, line: 1586, column: 61)
!2642 = distinct !DILexicalBlock(scope: !2613, file: !2, line: 1586, column: 13)
!2643 = !DILocalVariable(name: "__r2l114", scope: !2640, file: !2, line: 1587, type: !28)
!2644 = !DILocalVariable(name: "__r2l115", scope: !2645, file: !2, line: 1597, type: !14)
!2645 = distinct !DILexicalBlock(scope: !2646, file: !2, line: 1597, column: 18)
!2646 = distinct !DILexicalBlock(scope: !2647, file: !2, line: 1596, column: 46)
!2647 = distinct !DILexicalBlock(scope: !2648, file: !2, line: 1596, column: 17)
!2648 = distinct !DILexicalBlock(scope: !2649, file: !2, line: 1591, column: 55)
!2649 = distinct !DILexicalBlock(scope: !2650, file: !2, line: 1591, column: 13)
!2650 = distinct !DILexicalBlock(scope: !2651, file: !2, line: 1590, column: 21)
!2651 = distinct !DILexicalBlock(scope: !2592, file: !2, line: 1590, column: 9)
!2652 = !DILocalVariable(name: "__r2l116", scope: !2645, file: !2, line: 1597, type: !28)
!2653 = !DILocation(line: 0, scope: !2592)
!2654 = !DILocation(line: 1512, column: 15, scope: !2607, atomGroup: 1, atomRank: 1)
!2655 = !DILocation(line: 1514, column: 39, scope: !2606)
!2656 = !DILocation(line: 1514, column: 17, scope: !2606, atomGroup: 3, atomRank: 2)
!2657 = !DILocation(line: 1514, column: 9, scope: !2606, atomGroup: 3, atomRank: 1)
!2658 = !DILocation(line: 1517, column: 21, scope: !2659)
!2659 = distinct !DILexicalBlock(scope: !2660, file: !2, line: 1517, column: 21)
!2660 = distinct !DILexicalBlock(scope: !2606, file: !2, line: 1514, column: 69)
!2661 = !DILocation(line: 1517, column: 21, scope: !2659, atomGroup: 5, atomRank: 2)
!2662 = !DILocation(line: 1517, column: 21, scope: !2659, atomGroup: 5, atomRank: 1)
!2663 = !DILocation(line: 1518, column: 26, scope: !2664)
!2664 = distinct !DILexicalBlock(scope: !2659, file: !2, line: 1517, column: 47)
!2665 = !DILocation(line: 1518, column: 34, scope: !2664)
!2666 = !DILocation(line: 1518, column: 34, scope: !2664, atomGroup: 6, atomRank: 2)
!2667 = !DILocation(line: 1518, column: 34, scope: !2664, atomGroup: 6, atomRank: 1)
!2668 = !DILocation(line: 1519, column: 21, scope: !2664)
!2669 = !DILocation(line: 1520, column: 17, scope: !2664)
!2670 = !DILocation(line: 1524, column: 17, scope: !2660, atomGroup: 9, atomRank: 1)
!2671 = !DILocation(line: 1527, column: 17, scope: !2660, atomGroup: 11, atomRank: 1)
!2672 = !DILocation(line: 1530, column: 17, scope: !2660, atomGroup: 13, atomRank: 1)
!2673 = !DILocation(line: 0, scope: !2606)
!2674 = !DILocation(line: 1532, column: 9, scope: !2606)
!2675 = !DILocation(line: 1533, column: 36, scope: !2605, atomGroup: 14, atomRank: 2)
!2676 = !DILocation(line: 0, scope: !2605)
!2677 = !DILocation(line: 1533, column: 94, scope: !2605)
!2678 = !DILocation(line: 1534, column: 9, scope: !2606)
!2679 = !DILocation(line: 1535, column: 51, scope: !2610, atomGroup: 17, atomRank: 2)
!2680 = !DILocation(line: 0, scope: !2610)
!2681 = !DILocation(line: 1535, column: 73, scope: !2610, atomGroup: 16, atomRank: 2)
!2682 = !DILocation(line: 1535, column: 14, scope: !2606)
!2683 = !DILocation(line: 1535, column: 21, scope: !2606)
!2684 = !DILocation(line: 1535, column: 21, scope: !2606, atomGroup: 16, atomRank: 2)
!2685 = !DILocation(line: 1535, column: 21, scope: !2606, atomGroup: 16, atomRank: 1)
!2686 = !DILocation(line: 1536, column: 14, scope: !2606)
!2687 = !DILocation(line: 1536, column: 21, scope: !2606, atomGroup: 18, atomRank: 1)
!2688 = !DILocation(line: 1538, column: 15, scope: !2614, atomGroup: 19, atomRank: 1)
!2689 = !DILocation(line: 1539, column: 13, scope: !2690)
!2690 = distinct !DILexicalBlock(scope: !2613, file: !2, line: 1539, column: 13)
!2691 = !DILocation(line: 1539, column: 13, scope: !2690, atomGroup: 20, atomRank: 2)
!2692 = !DILocation(line: 1539, column: 13, scope: !2690, atomGroup: 20, atomRank: 1)
!2693 = !DILocation(line: 1540, column: 13, scope: !2694)
!2694 = distinct !DILexicalBlock(scope: !2690, file: !2, line: 1539, column: 38)
!2695 = !DILocation(line: 1541, column: 9, scope: !2694)
!2696 = !DILocation(line: 1542, column: 21, scope: !2613, atomGroup: 21, atomRank: 3)
!2697 = !DILocation(line: 1542, column: 15, scope: !2613, atomGroup: 21, atomRank: 2)
!2698 = !DILocation(line: 1543, column: 37, scope: !2612)
!2699 = !DILocation(line: 1543, column: 58, scope: !2612, atomGroup: 22, atomRank: 2)
!2700 = !DILocation(line: 0, scope: !2612)
!2701 = !DILocation(line: 1543, column: 94, scope: !2612)
!2702 = !DILocation(line: 1544, column: 17, scope: !2613, atomGroup: 24, atomRank: 2)
!2703 = !DILocation(line: 1544, column: 9, scope: !2613, atomGroup: 24, atomRank: 1)
!2704 = !DILocation(line: 1548, column: 29, scope: !2705)
!2705 = distinct !DILexicalBlock(scope: !2613, file: !2, line: 1544, column: 37)
!2706 = !DILocation(line: 1548, column: 23, scope: !2705, atomGroup: 25, atomRank: 2)
!2707 = !DILocation(line: 1549, column: 36, scope: !2705)
!2708 = !DILocation(line: 1549, column: 36, scope: !2705, atomGroup: 26, atomRank: 2)
!2709 = !DILocation(line: 1550, column: 31, scope: !2705, atomGroup: 27, atomRank: 1)
!2710 = !DILocation(line: 1551, column: 24, scope: !2705, atomGroup: 28, atomRank: 1)
!2711 = !DILocation(line: 1552, column: 17, scope: !2705, atomGroup: 29, atomRank: 1)
!2712 = !DILocation(line: 1554, column: 36, scope: !2705)
!2713 = !DILocation(line: 1554, column: 23, scope: !2705, atomGroup: 30, atomRank: 2)
!2714 = !DILocation(line: 1555, column: 29, scope: !2705, atomGroup: 31, atomRank: 2)
!2715 = !DILocation(line: 1556, column: 24, scope: !2705, atomGroup: 32, atomRank: 1)
!2716 = !DILocation(line: 1557, column: 31, scope: !2705, atomGroup: 33, atomRank: 1)
!2717 = !DILocation(line: 1558, column: 17, scope: !2705, atomGroup: 34, atomRank: 1)
!2718 = !DILocation(line: 1560, column: 19, scope: !2619)
!2719 = !DILocation(line: 1560, column: 14, scope: !2619)
!2720 = !DILocation(line: 1560, column: 27, scope: !2619)
!2721 = !DILocation(line: 1560, column: 27, scope: !2619, atomGroup: 35, atomRank: 2)
!2722 = !DILocation(line: 1560, column: 32, scope: !2619, atomGroup: 35, atomRank: 1)
!2723 = !DILocation(line: 1560, column: 35, scope: !2619)
!2724 = !DILocation(line: 1560, column: 35, scope: !2619, atomGroup: 36, atomRank: 2)
!2725 = !DILocation(line: 1560, column: 32, scope: !2619, atomGroup: 36, atomRank: 1)
!2726 = !DILocation(line: 1562, column: 48, scope: !2617)
!2727 = !DILocation(line: 1562, column: 76, scope: !2617, atomGroup: 39, atomRank: 2)
!2728 = !DILocation(line: 0, scope: !2617)
!2729 = !DILocation(line: 1562, column: 112, scope: !2617, atomGroup: 38, atomRank: 2)
!2730 = !DILocation(line: 1564, column: 22, scope: !2731)
!2731 = distinct !DILexicalBlock(scope: !2618, file: !2, line: 1564, column: 17)
!2732 = !DILocation(line: 1564, column: 34, scope: !2731, atomGroup: 42, atomRank: 2)
!2733 = !DILocation(line: 1564, column: 34, scope: !2731, atomGroup: 42, atomRank: 1)
!2734 = !DILocation(line: 0, scope: !2622)
!2735 = !DILocation(line: 0, scope: !2626)
!2736 = !DILocation(line: 1567, column: 170, scope: !2626)
!2737 = !DILocation(line: 1567, column: 191, scope: !2626, atomGroup: 48, atomRank: 2)
!2738 = !DILocation(line: 1567, column: 209, scope: !2626, atomGroup: 46, atomRank: 2)
!2739 = !DILocation(line: 1567, column: 246, scope: !2622, atomGroup: 46, atomRank: 2)
!2740 = !DILocation(line: 1567, column: 384, scope: !2622)
!2741 = !DILocation(line: 1568, column: 13, scope: !2618)
!2742 = !DILocation(line: 1569, column: 13, scope: !2618)
!2743 = !DILocation(line: 1570, column: 13, scope: !2618)
!2744 = !DILocation(line: 1571, column: 9, scope: !2618)
!2745 = !DILocation(line: 1572, column: 48, scope: !2633)
!2746 = !DILocation(line: 1572, column: 76, scope: !2633, atomGroup: 54, atomRank: 2)
!2747 = !DILocation(line: 0, scope: !2633)
!2748 = !DILocation(line: 1572, column: 112, scope: !2633, atomGroup: 53, atomRank: 2)
!2749 = !DILocation(line: 1573, column: 40, scope: !2637, atomGroup: 56, atomRank: 2)
!2750 = !DILocation(line: 0, scope: !2637)
!2751 = !DILocation(line: 1573, column: 105, scope: !2637)
!2752 = !DILocation(line: 1574, column: 13, scope: !2634)
!2753 = !DILocation(line: 1575, column: 13, scope: !2634)
!2754 = !DILocation(line: 1576, column: 13, scope: !2634)
!2755 = !DILocation(line: 1577, column: 13, scope: !2634)
!2756 = !DILocation(line: 1579, column: 9, scope: !2613)
!2757 = !DILocation(line: 1580, column: 9, scope: !2613)
!2758 = !DILocation(line: 1581, column: 9, scope: !2613)
!2759 = !DILocation(line: 1582, column: 9, scope: !2613)
!2760 = !DILocation(line: 1583, column: 13, scope: !2761)
!2761 = distinct !DILexicalBlock(scope: !2613, file: !2, line: 1583, column: 13)
!2762 = !DILocation(line: 1583, column: 13, scope: !2761, atomGroup: 58, atomRank: 2)
!2763 = !DILocation(line: 1583, column: 13, scope: !2761, atomGroup: 58, atomRank: 1)
!2764 = !DILocation(line: 1584, column: 13, scope: !2765)
!2765 = distinct !DILexicalBlock(scope: !2761, file: !2, line: 1583, column: 42)
!2766 = !DILocation(line: 1585, column: 9, scope: !2765)
!2767 = !DILocation(line: 1586, column: 13, scope: !2642)
!2768 = !DILocation(line: 1586, column: 13, scope: !2642, atomGroup: 59, atomRank: 2)
!2769 = !DILocation(line: 1586, column: 38, scope: !2642, atomGroup: 59, atomRank: 1)
!2770 = !DILocation(line: 1586, column: 42, scope: !2642)
!2771 = !DILocation(line: 1586, column: 55, scope: !2642)
!2772 = !DILocation(line: 1586, column: 55, scope: !2642, atomGroup: 60, atomRank: 2)
!2773 = !DILocation(line: 1586, column: 38, scope: !2642, atomGroup: 60, atomRank: 1)
!2774 = !DILocation(line: 1587, column: 40, scope: !2640)
!2775 = !DILocation(line: 1587, column: 61, scope: !2640)
!2776 = !DILocation(line: 1587, column: 61, scope: !2640, atomGroup: 61, atomRank: 2)
!2777 = !DILocation(line: 0, scope: !2640)
!2778 = !DILocation(line: 1587, column: 99, scope: !2640)
!2779 = !DILocation(line: 1588, column: 9, scope: !2641)
!2780 = !DILocation(line: 1591, column: 29, scope: !2649)
!2781 = !DILocation(line: 1591, column: 27, scope: !2649, atomGroup: 64, atomRank: 2)
!2782 = !DILocation(line: 1591, column: 27, scope: !2649, atomGroup: 64, atomRank: 1)
!2783 = !DILocation(line: 1592, column: 13, scope: !2648)
!2784 = !DILocation(line: 1593, column: 17, scope: !2785)
!2785 = distinct !DILexicalBlock(scope: !2648, file: !2, line: 1593, column: 17)
!2786 = !DILocation(line: 1593, column: 17, scope: !2785, atomGroup: 65, atomRank: 2)
!2787 = !DILocation(line: 1593, column: 17, scope: !2785, atomGroup: 65, atomRank: 1)
!2788 = !DILocation(line: 1594, column: 17, scope: !2789)
!2789 = distinct !DILexicalBlock(scope: !2785, file: !2, line: 1593, column: 52)
!2790 = !DILocation(line: 1595, column: 13, scope: !2789)
!2791 = !DILocation(line: 1596, column: 17, scope: !2647)
!2792 = !DILocation(line: 1596, column: 17, scope: !2647, atomGroup: 66, atomRank: 2)
!2793 = !DILocation(line: 1596, column: 17, scope: !2647, atomGroup: 66, atomRank: 1)
!2794 = !DILocation(line: 1597, column: 44, scope: !2645, atomGroup: 67, atomRank: 2)
!2795 = !DILocation(line: 0, scope: !2645)
!2796 = !DILocation(line: 1597, column: 98, scope: !2645)
!2797 = !DILocation(line: 1598, column: 13, scope: !2646)
!2798 = !DILocation(line: 1601, column: 1, scope: !2592, atomGroup: 69, atomRank: 1)
!2799 = !DISubprogram(name: "BtlUtil_AngleToSector", scope: !2, file: !2, line: 111, type: !2800, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2800 = !DISubroutineType(types: !2801)
!2801 = !{!14, !10}
!2802 = !DISubprogram(name: "BtlAct_GetFacingRelCam", scope: !2, file: !2, line: 37, type: !529, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2803 = !DISubprogram(name: "Vec4_Copy", scope: !2, file: !2, line: 119, type: !2804, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2804 = !DISubroutineType(types: !2805)
!2805 = !{null, !1247, !1247}
!2806 = !DISubprogram(name: "BtlOpp_GetGapXZ", scope: !2, file: !2, line: 106, type: !529, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2807 = !DISubprogram(name: "BtlUtil_MinF", scope: !2, file: !2, line: 112, type: !2808, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2808 = !DISubroutineType(types: !2809)
!2809 = !{!10, !10, !10}
!2810 = !DISubprogram(name: "BtlMove_SteerAtOpponent", scope: !2, file: !2, line: 99, type: !2811, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2811 = !DISubroutineType(types: !2812)
!2812 = !{null, !28, !10, !10, !10, !10, !10, !10}
!2813 = distinct !DISubprogram(name: "BtlAct_DashChargedKiBlastHandler", scope: !2, file: !2, line: 1604, type: !26, scopeLine: 1604, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !2814, keyInstructions: true)
!2814 = !{!2815, !2816, !2817, !2818, !2819, !2820, !2821, !2822, !2823, !2824, !2825, !2830, !2831, !2832, !2834, !2835, !2836, !2840, !2841, !2844, !2846, !2847, !2851, !2852, !2854, !2855, !2856, !2858, !2859, !2860, !2861, !2862, !2863, !2866, !2867, !2869, !2870, !2874, !2875, !2882, !2883}
!2815 = !DILocalVariable(name: "chr", arg: 1, scope: !2813, file: !2, line: 1604, type: !28)
!2816 = !DILocalVariable(name: "phase", arg: 2, scope: !2813, file: !2, line: 1604, type: !14)
!2817 = !DILocalVariable(name: "anim", scope: !2813, file: !2, line: 1605, type: !14)
!2818 = !DILocalVariable(name: "dir", scope: !2813, file: !2, line: 1606, type: !2598)
!2819 = !DILocalVariable(name: "speed", scope: !2813, file: !2, line: 1607, type: !10)
!2820 = !DILocalVariable(name: "yawAccel", scope: !2813, file: !2, line: 1608, type: !10)
!2821 = !DILocalVariable(name: "max", scope: !2813, file: !2, line: 1609, type: !10)
!2822 = !DILocalVariable(name: "tmp", scope: !2813, file: !2, line: 1610, type: !10)
!2823 = !DILocalVariable(name: "tmp2", scope: !2813, file: !2, line: 1611, type: !10)
!2824 = !DILocalVariable(name: "frame", scope: !2813, file: !2, line: 1612, type: !10)
!2825 = !DILocalVariable(name: "__r2l117", scope: !2826, file: !2, line: 1646, type: !12)
!2826 = distinct !DILexicalBlock(scope: !2827, file: !2, line: 1646, column: 18)
!2827 = distinct !DILexicalBlock(scope: !2828, file: !2, line: 1642, column: 37)
!2828 = distinct !DILexicalBlock(scope: !2829, file: !2, line: 1641, column: 21)
!2829 = distinct !DILexicalBlock(scope: !2813, file: !2, line: 1641, column: 9)
!2830 = !DILocalVariable(name: "__r2l118", scope: !2826, file: !2, line: 1646, type: !15)
!2831 = !DILocalVariable(name: "__r2l119", scope: !2826, file: !2, line: 1646, type: !28)
!2832 = !DILocalVariable(name: "__r2l120", scope: !2833, file: !2, line: 1652, type: !12)
!2833 = distinct !DILexicalBlock(scope: !2827, file: !2, line: 1652, column: 18)
!2834 = !DILocalVariable(name: "__r2l121", scope: !2833, file: !2, line: 1652, type: !15)
!2835 = !DILocalVariable(name: "__r2l122", scope: !2833, file: !2, line: 1652, type: !28)
!2836 = !DILocalVariable(name: "__r2l123", scope: !2837, file: !2, line: 1664, type: !14)
!2837 = distinct !DILexicalBlock(scope: !2838, file: !2, line: 1664, column: 22)
!2838 = distinct !DILexicalBlock(scope: !2839, file: !2, line: 1662, column: 41)
!2839 = distinct !DILexicalBlock(scope: !2827, file: !2, line: 1662, column: 21)
!2840 = !DILocalVariable(name: "__r2l124", scope: !2837, file: !2, line: 1664, type: !28)
!2841 = !DILocalVariable(name: "__r2l125", scope: !2842, file: !2, line: 1667, type: !2282)
!2842 = distinct !DILexicalBlock(scope: !2843, file: !2, line: 1667, column: 35)
!2843 = distinct !DILexicalBlock(scope: !2827, file: !2, line: 1667, column: 21)
!2844 = !DILocalVariable(name: "__r2l126", scope: !2845, file: !2, line: 1673, type: !1247)
!2845 = distinct !DILexicalBlock(scope: !2828, file: !2, line: 1673, column: 10)
!2846 = !DILocalVariable(name: "__r2l127", scope: !2845, file: !2, line: 1673, type: !2598)
!2847 = !DILocalVariable(name: "__r2l128", scope: !2848, file: !2, line: 1690, type: !15)
!2848 = distinct !DILexicalBlock(scope: !2849, file: !2, line: 1690, column: 22)
!2849 = distinct !DILexicalBlock(scope: !2850, file: !2, line: 1688, column: 61)
!2850 = distinct !DILexicalBlock(scope: !2828, file: !2, line: 1688, column: 13)
!2851 = !DILocalVariable(name: "__r2l129", scope: !2848, file: !2, line: 1690, type: !28)
!2852 = !DILocalVariable(name: "__r2l148", scope: !2853, file: !2, line: 1695, type: !10)
!2853 = distinct !DILexicalBlock(scope: !2849, file: !2, line: 1695, column: 14)
!2854 = !DILocalVariable(name: "__r2l149", scope: !2853, file: !2, line: 1695, type: !12)
!2855 = !DILocalVariable(name: "__r2l150", scope: !2853, file: !2, line: 1695, type: !10)
!2856 = !DILocalVariable(name: "__r2l130", scope: !2857, file: !2, line: 1695, type: !12)
!2857 = distinct !DILexicalBlock(scope: !2853, file: !2, line: 1695, column: 104)
!2858 = !DILocalVariable(name: "__r2l131", scope: !2857, file: !2, line: 1695, type: !12)
!2859 = !DILocalVariable(name: "__r2l151", scope: !2853, file: !2, line: 1695, type: !12)
!2860 = !DILocalVariable(name: "__r2l152", scope: !2853, file: !2, line: 1695, type: !10)
!2861 = !DILocalVariable(name: "__r2l153", scope: !2853, file: !2, line: 1695, type: !10)
!2862 = !DILocalVariable(name: "__r2l154", scope: !2853, file: !2, line: 1695, type: !28)
!2863 = !DILocalVariable(name: "__r2l132", scope: !2864, file: !2, line: 1700, type: !15)
!2864 = distinct !DILexicalBlock(scope: !2865, file: !2, line: 1700, column: 22)
!2865 = distinct !DILexicalBlock(scope: !2850, file: !2, line: 1699, column: 16)
!2866 = !DILocalVariable(name: "__r2l133", scope: !2864, file: !2, line: 1700, type: !28)
!2867 = !DILocalVariable(name: "__r2l134", scope: !2868, file: !2, line: 1701, type: !10)
!2868 = distinct !DILexicalBlock(scope: !2865, file: !2, line: 1701, column: 14)
!2869 = !DILocalVariable(name: "__r2l135", scope: !2868, file: !2, line: 1701, type: !28)
!2870 = !DILocalVariable(name: "__r2l136", scope: !2871, file: !2, line: 1715, type: !10)
!2871 = distinct !DILexicalBlock(scope: !2872, file: !2, line: 1715, column: 14)
!2872 = distinct !DILexicalBlock(scope: !2873, file: !2, line: 1714, column: 61)
!2873 = distinct !DILexicalBlock(scope: !2828, file: !2, line: 1714, column: 13)
!2874 = !DILocalVariable(name: "__r2l137", scope: !2871, file: !2, line: 1715, type: !28)
!2875 = !DILocalVariable(name: "__r2l138", scope: !2876, file: !2, line: 1728, type: !12)
!2876 = distinct !DILexicalBlock(scope: !2877, file: !2, line: 1728, column: 22)
!2877 = distinct !DILexicalBlock(scope: !2878, file: !2, line: 1727, column: 56)
!2878 = distinct !DILexicalBlock(scope: !2879, file: !2, line: 1727, column: 21)
!2879 = distinct !DILexicalBlock(scope: !2880, file: !2, line: 1719, column: 37)
!2880 = distinct !DILexicalBlock(scope: !2881, file: !2, line: 1718, column: 21)
!2881 = distinct !DILexicalBlock(scope: !2813, file: !2, line: 1718, column: 9)
!2882 = !DILocalVariable(name: "__r2l139", scope: !2876, file: !2, line: 1728, type: !15)
!2883 = !DILocalVariable(name: "__r2l140", scope: !2876, file: !2, line: 1728, type: !28)
!2884 = !DILocation(line: 0, scope: !2813)
!2885 = !DILocation(line: 1614, column: 15, scope: !2886, atomGroup: 1, atomRank: 1)
!2886 = distinct !DILexicalBlock(scope: !2813, file: !2, line: 1614, column: 9)
!2887 = !DILocation(line: 1616, column: 39, scope: !2888)
!2888 = distinct !DILexicalBlock(scope: !2886, file: !2, line: 1614, column: 21)
!2889 = !DILocation(line: 1616, column: 17, scope: !2888, atomGroup: 3, atomRank: 2)
!2890 = !DILocation(line: 1616, column: 9, scope: !2888, atomGroup: 3, atomRank: 1)
!2891 = !DILocation(line: 1619, column: 21, scope: !2892)
!2892 = distinct !DILexicalBlock(scope: !2893, file: !2, line: 1619, column: 21)
!2893 = distinct !DILexicalBlock(scope: !2888, file: !2, line: 1616, column: 69)
!2894 = !DILocation(line: 1619, column: 21, scope: !2892, atomGroup: 5, atomRank: 2)
!2895 = !DILocation(line: 1619, column: 21, scope: !2892, atomGroup: 5, atomRank: 1)
!2896 = !DILocation(line: 1620, column: 26, scope: !2897)
!2897 = distinct !DILexicalBlock(scope: !2892, file: !2, line: 1619, column: 47)
!2898 = !DILocation(line: 1620, column: 34, scope: !2897)
!2899 = !DILocation(line: 1620, column: 34, scope: !2897, atomGroup: 6, atomRank: 2)
!2900 = !DILocation(line: 1620, column: 34, scope: !2897, atomGroup: 6, atomRank: 1)
!2901 = !DILocation(line: 1621, column: 21, scope: !2897)
!2902 = !DILocation(line: 1622, column: 17, scope: !2897)
!2903 = !DILocation(line: 1626, column: 17, scope: !2893, atomGroup: 9, atomRank: 1)
!2904 = !DILocation(line: 1629, column: 17, scope: !2893, atomGroup: 11, atomRank: 1)
!2905 = !DILocation(line: 1632, column: 17, scope: !2893, atomGroup: 13, atomRank: 1)
!2906 = !DILocation(line: 0, scope: !2888)
!2907 = !DILocation(line: 1634, column: 9, scope: !2888)
!2908 = !DILocation(line: 1635, column: 52, scope: !2888)
!2909 = !DILocation(line: 0, scope: !2267, inlinedAt: !2910)
!2910 = distinct !DILocation(line: 1635, column: 23, scope: !2888)
!2911 = !DILocation(line: 1345, column: 33, scope: !2267, inlinedAt: !2910, atomGroup: 1, atomRank: 3)
!2912 = !DILocation(line: 1347, column: 5, scope: !2267, inlinedAt: !2910)
!2913 = !DILocation(line: 1348, column: 34, scope: !2267, inlinedAt: !2910)
!2914 = !DILocation(line: 1348, column: 12, scope: !2267, inlinedAt: !2910, atomGroup: 3, atomRank: 2)
!2915 = !DILocation(line: 1635, column: 14, scope: !2888)
!2916 = !DILocation(line: 1635, column: 21, scope: !2888, atomGroup: 14, atomRank: 1)
!2917 = !DILocation(line: 1636, column: 9, scope: !2888)
!2918 = !DILocation(line: 1637, column: 9, scope: !2888)
!2919 = !DILocation(line: 1638, column: 14, scope: !2888)
!2920 = !DILocation(line: 1638, column: 20, scope: !2888)
!2921 = !DILocation(line: 1638, column: 20, scope: !2888, atomGroup: 15, atomRank: 2)
!2922 = !DILocation(line: 1638, column: 20, scope: !2888, atomGroup: 15, atomRank: 1)
!2923 = !DILocation(line: 1639, column: 14, scope: !2888)
!2924 = !DILocation(line: 1639, column: 21, scope: !2888, atomGroup: 16, atomRank: 1)
!2925 = !DILocation(line: 1641, column: 15, scope: !2829, atomGroup: 17, atomRank: 1)
!2926 = !DILocation(line: 1642, column: 17, scope: !2828, atomGroup: 18, atomRank: 2)
!2927 = !DILocation(line: 1642, column: 9, scope: !2828, atomGroup: 18, atomRank: 1)
!2928 = !DILocation(line: 0, scope: !2826)
!2929 = !DILocation(line: 1646, column: 77, scope: !2826)
!2930 = !DILocation(line: 1646, column: 96, scope: !2826, atomGroup: 20, atomRank: 2)
!2931 = !DILocation(line: 1646, column: 132, scope: !2826)
!2932 = !DILocation(line: 1647, column: 17, scope: !2827)
!2933 = !DILocation(line: 1648, column: 17, scope: !2827, atomGroup: 22, atomRank: 1)
!2934 = !DILocation(line: 0, scope: !2833)
!2935 = !DILocation(line: 1652, column: 77, scope: !2833)
!2936 = !DILocation(line: 1652, column: 96, scope: !2833, atomGroup: 24, atomRank: 2)
!2937 = !DILocation(line: 1652, column: 132, scope: !2833)
!2938 = !DILocation(line: 1653, column: 17, scope: !2827)
!2939 = !DILocation(line: 1654, column: 31, scope: !2827, atomGroup: 26, atomRank: 2)
!2940 = !DILocation(line: 1654, column: 22, scope: !2827)
!2941 = !DILocation(line: 1654, column: 29, scope: !2827, atomGroup: 26, atomRank: 1)
!2942 = !DILocation(line: 1655, column: 17, scope: !2827, atomGroup: 27, atomRank: 1)
!2943 = !DILocation(line: 1659, column: 21, scope: !2944)
!2944 = distinct !DILexicalBlock(scope: !2827, file: !2, line: 1659, column: 21)
!2945 = !DILocation(line: 1659, column: 21, scope: !2944, atomGroup: 28, atomRank: 2)
!2946 = !DILocation(line: 1659, column: 21, scope: !2944, atomGroup: 28, atomRank: 1)
!2947 = !DILocation(line: 1660, column: 21, scope: !2948)
!2948 = distinct !DILexicalBlock(scope: !2944, file: !2, line: 1659, column: 46)
!2949 = !DILocation(line: 1661, column: 17, scope: !2948)
!2950 = !DILocation(line: 1662, column: 21, scope: !2839)
!2951 = !DILocation(line: 1662, column: 21, scope: !2839, atomGroup: 29, atomRank: 2)
!2952 = !DILocation(line: 1662, column: 21, scope: !2839, atomGroup: 29, atomRank: 1)
!2953 = !DILocation(line: 1663, column: 21, scope: !2838)
!2954 = !DILocation(line: 1664, column: 48, scope: !2837, atomGroup: 30, atomRank: 2)
!2955 = !DILocation(line: 0, scope: !2837)
!2956 = !DILocation(line: 1664, column: 106, scope: !2837)
!2957 = !DILocation(line: 1665, column: 17, scope: !2838)
!2958 = !DILocation(line: 1666, column: 25, scope: !2827, atomGroup: 32, atomRank: 2)
!2959 = !DILocation(line: 1667, column: 61, scope: !2842, atomGroup: 33, atomRank: 2)
!2960 = !DILocation(line: 0, scope: !2842)
!2961 = !DILocation(line: 1667, column: 83, scope: !2842)
!2962 = !DILocation(line: 1667, column: 29, scope: !2843)
!2963 = !DILocation(line: 1667, column: 27, scope: !2843, atomGroup: 34, atomRank: 2)
!2964 = !DILocation(line: 1667, column: 27, scope: !2843, atomGroup: 34, atomRank: 1)
!2965 = !DILocation(line: 1668, column: 21, scope: !2966)
!2966 = distinct !DILexicalBlock(scope: !2843, file: !2, line: 1667, column: 129)
!2967 = !DILocation(line: 1669, column: 17, scope: !2966)
!2968 = !DILocation(line: 1672, column: 21, scope: !2828, atomGroup: 36, atomRank: 3)
!2969 = !DILocation(line: 1672, column: 15, scope: !2828, atomGroup: 36, atomRank: 2)
!2970 = !DILocation(line: 1673, column: 37, scope: !2845)
!2971 = !DILocation(line: 1673, column: 58, scope: !2845, atomGroup: 37, atomRank: 2)
!2972 = !DILocation(line: 0, scope: !2845)
!2973 = !DILocation(line: 1673, column: 94, scope: !2845)
!2974 = !DILocation(line: 1674, column: 17, scope: !2828, atomGroup: 39, atomRank: 2)
!2975 = !DILocation(line: 1674, column: 9, scope: !2828, atomGroup: 39, atomRank: 1)
!2976 = !DILocation(line: 1676, column: 29, scope: !2977)
!2977 = distinct !DILexicalBlock(scope: !2828, file: !2, line: 1674, column: 37)
!2978 = !DILocation(line: 1676, column: 23, scope: !2977, atomGroup: 40, atomRank: 2)
!2979 = !DILocation(line: 1677, column: 36, scope: !2977)
!2980 = !DILocation(line: 1677, column: 36, scope: !2977, atomGroup: 41, atomRank: 2)
!2981 = !DILocation(line: 1678, column: 31, scope: !2977, atomGroup: 42, atomRank: 1)
!2982 = !DILocation(line: 1679, column: 24, scope: !2977, atomGroup: 43, atomRank: 1)
!2983 = !DILocation(line: 1680, column: 17, scope: !2977, atomGroup: 44, atomRank: 1)
!2984 = !DILocation(line: 1682, column: 36, scope: !2977)
!2985 = !DILocation(line: 1682, column: 23, scope: !2977, atomGroup: 45, atomRank: 2)
!2986 = !DILocation(line: 1683, column: 29, scope: !2977, atomGroup: 46, atomRank: 2)
!2987 = !DILocation(line: 1684, column: 24, scope: !2977, atomGroup: 47, atomRank: 1)
!2988 = !DILocation(line: 1685, column: 31, scope: !2977, atomGroup: 48, atomRank: 1)
!2989 = !DILocation(line: 1686, column: 17, scope: !2977, atomGroup: 49, atomRank: 1)
!2990 = !DILocation(line: 1688, column: 19, scope: !2850)
!2991 = !DILocation(line: 1688, column: 14, scope: !2850)
!2992 = !DILocation(line: 1688, column: 27, scope: !2850)
!2993 = !DILocation(line: 1688, column: 27, scope: !2850, atomGroup: 50, atomRank: 2)
!2994 = !DILocation(line: 1688, column: 32, scope: !2850, atomGroup: 50, atomRank: 1)
!2995 = !DILocation(line: 1688, column: 35, scope: !2850)
!2996 = !DILocation(line: 1688, column: 35, scope: !2850, atomGroup: 51, atomRank: 2)
!2997 = !DILocation(line: 1688, column: 32, scope: !2850, atomGroup: 51, atomRank: 1)
!2998 = !DILocation(line: 1690, column: 48, scope: !2848)
!2999 = !DILocation(line: 1690, column: 76, scope: !2848, atomGroup: 54, atomRank: 2)
!3000 = !DILocation(line: 0, scope: !2848)
!3001 = !DILocation(line: 1690, column: 112, scope: !2848, atomGroup: 53, atomRank: 2)
!3002 = !DILocation(line: 1692, column: 22, scope: !3003)
!3003 = distinct !DILexicalBlock(scope: !2849, file: !2, line: 1692, column: 17)
!3004 = !DILocation(line: 1692, column: 34, scope: !3003, atomGroup: 57, atomRank: 2)
!3005 = !DILocation(line: 1692, column: 34, scope: !3003, atomGroup: 57, atomRank: 1)
!3006 = !DILocation(line: 0, scope: !2853)
!3007 = !DILocation(line: 0, scope: !2857)
!3008 = !DILocation(line: 1695, column: 170, scope: !2857)
!3009 = !DILocation(line: 1695, column: 191, scope: !2857, atomGroup: 63, atomRank: 2)
!3010 = !DILocation(line: 1695, column: 209, scope: !2857, atomGroup: 61, atomRank: 2)
!3011 = !DILocation(line: 1695, column: 246, scope: !2853, atomGroup: 61, atomRank: 2)
!3012 = !DILocation(line: 1695, column: 384, scope: !2853)
!3013 = !DILocation(line: 1696, column: 13, scope: !2849)
!3014 = !DILocation(line: 1697, column: 13, scope: !2849)
!3015 = !DILocation(line: 1698, column: 13, scope: !2849)
!3016 = !DILocation(line: 1699, column: 9, scope: !2849)
!3017 = !DILocation(line: 1700, column: 48, scope: !2864)
!3018 = !DILocation(line: 1700, column: 76, scope: !2864, atomGroup: 69, atomRank: 2)
!3019 = !DILocation(line: 0, scope: !2864)
!3020 = !DILocation(line: 1700, column: 112, scope: !2864, atomGroup: 68, atomRank: 2)
!3021 = !DILocation(line: 1701, column: 40, scope: !2868, atomGroup: 71, atomRank: 2)
!3022 = !DILocation(line: 0, scope: !2868)
!3023 = !DILocation(line: 1701, column: 105, scope: !2868)
!3024 = !DILocation(line: 1702, column: 13, scope: !2865)
!3025 = !DILocation(line: 1703, column: 13, scope: !2865)
!3026 = !DILocation(line: 1704, column: 13, scope: !2865)
!3027 = !DILocation(line: 1705, column: 13, scope: !2865)
!3028 = !DILocation(line: 1707, column: 9, scope: !2828)
!3029 = !DILocation(line: 1708, column: 9, scope: !2828)
!3030 = !DILocation(line: 1709, column: 9, scope: !2828)
!3031 = !DILocation(line: 1710, column: 9, scope: !2828)
!3032 = !DILocation(line: 1711, column: 13, scope: !3033)
!3033 = distinct !DILexicalBlock(scope: !2828, file: !2, line: 1711, column: 13)
!3034 = !DILocation(line: 1711, column: 13, scope: !3033, atomGroup: 73, atomRank: 2)
!3035 = !DILocation(line: 1711, column: 13, scope: !3033, atomGroup: 73, atomRank: 1)
!3036 = !DILocation(line: 1712, column: 13, scope: !3037)
!3037 = distinct !DILexicalBlock(scope: !3033, file: !2, line: 1711, column: 42)
!3038 = !DILocation(line: 1713, column: 9, scope: !3037)
!3039 = !DILocation(line: 1714, column: 13, scope: !2873)
!3040 = !DILocation(line: 1714, column: 13, scope: !2873, atomGroup: 74, atomRank: 2)
!3041 = !DILocation(line: 1714, column: 38, scope: !2873, atomGroup: 74, atomRank: 1)
!3042 = !DILocation(line: 1714, column: 42, scope: !2873)
!3043 = !DILocation(line: 1714, column: 55, scope: !2873)
!3044 = !DILocation(line: 1714, column: 55, scope: !2873, atomGroup: 75, atomRank: 2)
!3045 = !DILocation(line: 1714, column: 38, scope: !2873, atomGroup: 75, atomRank: 1)
!3046 = !DILocation(line: 1715, column: 40, scope: !2871)
!3047 = !DILocation(line: 1715, column: 61, scope: !2871)
!3048 = !DILocation(line: 1715, column: 61, scope: !2871, atomGroup: 76, atomRank: 2)
!3049 = !DILocation(line: 0, scope: !2871)
!3050 = !DILocation(line: 1715, column: 99, scope: !2871)
!3051 = !DILocation(line: 1716, column: 9, scope: !2872)
!3052 = !DILocation(line: 1719, column: 17, scope: !2880, atomGroup: 79, atomRank: 2)
!3053 = !DILocation(line: 1719, column: 9, scope: !2880, atomGroup: 79, atomRank: 1)
!3054 = !DILocation(line: 1727, column: 21, scope: !2878)
!3055 = !DILocation(line: 1727, column: 21, scope: !2878, atomGroup: 81, atomRank: 2)
!3056 = !DILocation(line: 1727, column: 21, scope: !2878, atomGroup: 81, atomRank: 1)
!3057 = !DILocation(line: 0, scope: !2876)
!3058 = !DILocation(line: 1728, column: 81, scope: !2876)
!3059 = !DILocation(line: 1728, column: 100, scope: !2876, atomGroup: 83, atomRank: 2)
!3060 = !DILocation(line: 1728, column: 136, scope: !2876)
!3061 = !DILocation(line: 1729, column: 17, scope: !2877)
!3062 = !DILocation(line: 1737, column: 1, scope: !2813, atomGroup: 87, atomRank: 1)
!3063 = !DISubprogram(name: "BtlParam_GetSlotId", scope: !2, file: !2, line: 446, type: !26, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3064 = !DISubprogram(name: "Port_CpuFormTier", scope: !2, file: !2, line: 444, type: !3065, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3065 = !DISubroutineType(types: !3066)
!3066 = !{!15, !15, !3067, !3067}
!3067 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !15, size: 64)
!3068 = !DISubprogram(name: "BtlAct_QueueTransform", scope: !2, file: !2, line: 445, type: !26, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
