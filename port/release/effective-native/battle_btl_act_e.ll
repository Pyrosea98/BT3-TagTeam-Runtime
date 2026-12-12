; ModuleID = '/src/src/battle/btl_act_e.c'
source_filename = "/src/src/battle/btl_act_e.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.Vec4 = type { float, float, float, float }

@gPortTarget = external local_unnamed_addr global [0 x i32], align 4
@gPortClash = external local_unnamed_addr global [2 x i32], align 4
@.str = private unnamed_addr constant [11 x i8] c"blow clash\00", align 1, !dbg !0
@gBtlChars = external local_unnamed_addr global i32, align 4
@switch.table.BtlAct_ClashExchangeHandler = private unnamed_addr constant [4 x i32] [i32 76, i32 59, i32 79, i32 64], align 4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_DragonDashHandler(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !32 {
    #dbg_value(ptr %0, !116, !DIExpression(), !145)
    #dbg_value(i32 %1, !117, !DIExpression(), !145)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 976, !dbg !146
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 984, !dbg !147
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !148
    #dbg_value(ptr addrspace(271) %5, !118, !DIExpression(), !145)
  switch i32 %1, label %125 [
    i32 0, label %6
    i32 1, label %15
    i32 2, label %47
  ], !dbg !149

6:                                                ; preds = %2
  %7 = tail call i32 @BtlAct_GetPrev(ptr noundef %0) #4, !dbg !150
  %8 = add i32 %7, -25, !dbg !151
  %9 = icmp ult i32 %8, 2, !dbg !151
  %10 = select i1 %9, i32 25, i32 45, !dbg !152
    #dbg_value(i32 %10, !124, !DIExpression(), !154)
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 4080, !dbg !155
  %12 = load i32, ptr %11, align 4, !dbg !155
  %13 = icmp sgt i32 %12, 0, !dbg !157
  %14 = select i1 %13, i32 24, i32 %10, !dbg !158
    #dbg_value(i32 %14, !124, !DIExpression(), !154)
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef %14, float noundef 0x3FC3333320000000) #4, !dbg !159
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 14) #4, !dbg !160
  tail call void @BtlMove_TurnYaw(ptr noundef %0, i32 noundef 0, float noundef 0x400921FB40000000) #4, !dbg !161
  br label %125, !dbg !162

15:                                               ; preds = %2
    #dbg_value(i32 1, !120, !DIExpression(), !145)
  %16 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #4, !dbg !163
  switch i32 %16, label %31 [
    i32 24, label %17
    i32 45, label %17
    i32 25, label %19
    i32 21, label %25
    i32 26, label %25
  ], !dbg !164

17:                                               ; preds = %15, %15
  %18 = tail call i32 @BtlAnim_AdvanceThen(ptr noundef %0, i32 noundef 25, float noundef 0x3FC9999980000000, i32 noundef 0) #4, !dbg !165
    #dbg_value(i32 0, !120, !DIExpression(), !145)
  br label %45, !dbg !166

19:                                               ; preds = %15
  tail call void @BtlAnim_AdvanceLoop(ptr noundef %0, i32 noundef 0) #4, !dbg !167
  %20 = tail call i32 @BtlAnim_IsNew(ptr noundef %0) #4, !dbg !168
  %21 = icmp eq i32 %20, 0, !dbg !169
  br i1 %21, label %24, label %22, !dbg !170

22:                                               ; preds = %19
  %23 = tail call i32 @BtlParam_GetDashSound(ptr noundef %0) #4, !dbg !171
    #dbg_value(i32 %23, !127, !DIExpression(), !172)
    #dbg_value(ptr %0, !134, !DIExpression(), !172)
  tail call void @BtlCharSnd_PlayCommon(ptr noundef %0, i32 noundef %23) #4, !dbg !173
  tail call void @BtlChar_Vibrate(ptr noundef %0, float noundef 0x3FE9999980000000, float noundef 0x3FD3333320000000) #4, !dbg !174
  br label %31, !dbg !175

24:                                               ; preds = %19
  tail call void @BtlChar_SetVibration(ptr noundef %0, float noundef 0x3FE6666660000000, float noundef 0x3FB9999980000000) #4, !dbg !176
  br label %31

25:                                               ; preds = %15, %15
  %26 = tail call i32 @BtlAnim_Advance(ptr noundef %0, i32 noundef 0) #4, !dbg !178
  %27 = icmp eq i32 %26, 0, !dbg !180
  br i1 %27, label %45, label %28, !dbg !181

28:                                               ; preds = %25
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 11) #4, !dbg !182
  %29 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #4, !dbg !184
  %30 = getelementptr inbounds nuw i8, ptr %29, i64 152, !dbg !185
  store float 0.000000e+00, ptr %30, align 4, !dbg !186
  br label %45, !dbg !187

31:                                               ; preds = %24, %22, %15
    #dbg_value(i32 poison, !120, !DIExpression(), !145)
  %32 = tail call float @BtlMoveParam_GetSpeed(ptr noundef %0, i32 noundef 7) #4, !dbg !188
    #dbg_value(float %32, !121, !DIExpression(), !145)
  %33 = tail call float @BtlMoveParam_GetTurnRate(ptr noundef %0, i32 noundef 2) #4, !dbg !191
    #dbg_value(float %33, !122, !DIExpression(), !145)
  %34 = tail call float @BtlMoveParam_GetSpeed(ptr noundef %0, i32 noundef 8) #4, !dbg !192
    #dbg_value(float %34, !123, !DIExpression(), !145)
  tail call void @BtlMove_TurnYaw(ptr noundef %0, i32 noundef 0, float noundef %33) #4, !dbg !193
  tail call void @BtlMove_TurnPitch(ptr noundef %0, i32 noundef 5, float noundef 0x400921FB40000000) #4, !dbg !194
  tail call void @BtlMove_TurnModelYaw(ptr noundef %0, float noundef 0x3FE41B2F40000000, float noundef 0x3FD3333320000000) #4, !dbg !195
  tail call void @BtlMove_SetDirection(ptr noundef %0, i32 noundef 3) #4, !dbg !196
  tail call void @BtlMove_Advance(ptr noundef %0, float noundef %32, float noundef 1.000000e+04) #4, !dbg !197
  %35 = tail call i32 @BtlInput_IsHeld(ptr noundef %0, i32 noundef 2048) #4, !dbg !198
  %36 = icmp eq i32 %35, 0, !dbg !200
  br i1 %36, label %39, label %37, !dbg !201

37:                                               ; preds = %31
  %38 = fneg float %34, !dbg !202
  tail call void @BtlMove_MoveVertical(ptr noundef %0, float noundef %38, float noundef 0x3FEDA12F20000000) #4, !dbg !204
  br label %44, !dbg !205

39:                                               ; preds = %31
  %40 = tail call i32 @BtlInput_IsHeld(ptr noundef %0, i32 noundef 4096) #4, !dbg !206
  %41 = icmp eq i32 %40, 0, !dbg !208
  br i1 %41, label %43, label %42, !dbg !209

42:                                               ; preds = %39
  tail call void @BtlMove_MoveVertical(ptr noundef %0, float noundef %34, float noundef 0x3FEDA12F20000000) #4, !dbg !210
  br label %44, !dbg !212

43:                                               ; preds = %39
  tail call void @BtlMove_ApplyGravity(ptr noundef %0) #4, !dbg !213
  br label %44

44:                                               ; preds = %42, %43, %37
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 9) #4, !dbg !215
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 80) #4, !dbg !216
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 81) #4, !dbg !217
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 4) #4, !dbg !218
  br label %46, !dbg !219

45:                                               ; preds = %17, %28, %25
    #dbg_value(i32 poison, !120, !DIExpression(), !145)
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef 6, i32 noundef 5, i32 noundef 3, float noundef 0.000000e+00, float noundef 0x3FEDA12F20000000) #4, !dbg !220
  tail call void @BtlMove_ApplyGravity(ptr noundef %0) #4, !dbg !222
  br label %46

46:                                               ; preds = %45, %44
  tail call void @BtlMove_RequestOrbit(ptr noundef %0, float noundef 5.000000e+01, float noundef 1.000000e+02) #4, !dbg !223
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 26) #4, !dbg !224
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 58) #4, !dbg !225
  br label %125, !dbg !226

47:                                               ; preds = %2
  %48 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #4, !dbg !227
  switch i32 %48, label %123 [
    i32 21, label %95
    i32 26, label %89
    i32 25, label %49
  ], !dbg !228

49:                                               ; preds = %47
  %50 = tail call i32 @BtlMove_IsBlockedByOpponent(ptr noundef %0) #4, !dbg !229
  %51 = icmp ne i32 %50, 0, !dbg !230
    #dbg_value(i1 %51, !120, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !145)
  %52 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #4, !dbg !231
  %53 = getelementptr inbounds nuw i8, ptr %52, i64 64, !dbg !233
  %54 = tail call float @Vec3_Length(ptr noundef nonnull %53) #4, !dbg !234
  %55 = fcmp olt float %54, 0x3FEDA12F20000000, !dbg !235
  br i1 %55, label %56, label %61, !dbg !236

56:                                               ; preds = %49
  %57 = load i32, ptr addrspace(271) %5, align 4, !dbg !237
  %58 = add nsw i32 %57, 1, !dbg !240
  %59 = icmp sgt i32 %57, 14, !dbg !241
  %60 = select i1 %59, i1 true, i1 %51, !dbg !242
  br label %61, !dbg !242

61:                                               ; preds = %49, %56
  %62 = phi i32 [ %58, %56 ], [ 0, %49 ], !dbg !243
  %63 = phi i1 [ %60, %56 ], [ %51, %49 ]
  store i32 %62, ptr addrspace(271) %5, align 4, !dbg !243
    #dbg_value(i1 %63, !120, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !145)
  %64 = tail call i32 @BtlMoveParam_GetKiCost(ptr noundef %0, i32 noundef 1) #4, !dbg !244
    #dbg_value(i32 %64, !135, !DIExpression(), !245)
    #dbg_value(ptr %0, !141, !DIExpression(), !245)
  %65 = tail call i32 @BtlMember_SpendKi(ptr noundef %0, i32 noundef %64, i32 noundef 0) #4, !dbg !246
  %66 = icmp ne i32 %65, 0, !dbg !247
  %67 = select i1 %66, i1 true, i1 %63, !dbg !248
    #dbg_value(i32 poison, !120, !DIExpression(), !145)
  %68 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 22, i32 noundef 1) #4, !dbg !248
  %69 = icmp eq i32 %68, 0, !dbg !250
  br i1 %69, label %71, label %70, !dbg !251

70:                                               ; preds = %61
  tail call void @BtlAnim_Request(ptr noundef %0, i32 noundef 21, float noundef 0.000000e+00) #4, !dbg !252
  br label %71, !dbg !254

71:                                               ; preds = %70, %61
  %72 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 20, i32 noundef 1) #4, !dbg !255
  %73 = icmp eq i32 %72, 0, !dbg !257
  br i1 %73, label %77, label %74, !dbg !258

74:                                               ; preds = %71
  tail call void @BtlAnim_Request(ptr noundef %0, i32 noundef 21, float noundef 0.000000e+00) #4, !dbg !259
  %75 = load i32, ptr %3, align 4, !dbg !261
  %76 = or i32 %75, 1, !dbg !262
  store i32 %76, ptr %3, align 4, !dbg !263
  br label %77, !dbg !264

77:                                               ; preds = %74, %71
  %78 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 21, i32 noundef 1) #4, !dbg !265
  %79 = icmp eq i32 %78, 0, !dbg !267
  br i1 %79, label %83, label %80, !dbg !268

80:                                               ; preds = %77
  tail call void @BtlAnim_Request(ptr noundef %0, i32 noundef 21, float noundef 0.000000e+00) #4, !dbg !269
  %81 = load i32, ptr %3, align 4, !dbg !271
  %82 = or i32 %81, 2, !dbg !272
  store i32 %82, ptr %3, align 4, !dbg !273
  br label %83, !dbg !274

83:                                               ; preds = %80, %77
  br i1 %67, label %84, label %123, !dbg !275

84:                                               ; preds = %83
  tail call void @BtlAnim_Request(ptr noundef %0, i32 noundef 26, float noundef 0.000000e+00) #4, !dbg !277
  %85 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #4, !dbg !279
  %86 = getelementptr inbounds nuw i8, ptr %85, i64 152, !dbg !280
  %87 = load float, ptr %86, align 4, !dbg !281
  %88 = fmul float %87, 5.000000e-01, !dbg !282
  store float %88, ptr %86, align 4, !dbg !283
  br label %123, !dbg !284

89:                                               ; preds = %47
  %90 = tail call i32 @BtlMove_IsBlockedByOpponent(ptr noundef %0) #4, !dbg !285
  %91 = icmp eq i32 %90, 0, !dbg !287
  br i1 %91, label %123, label %92, !dbg !288

92:                                               ; preds = %89
  %93 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #4, !dbg !289
  %94 = getelementptr inbounds nuw i8, ptr %93, i64 152, !dbg !291
  store float 0.000000e+00, ptr %94, align 4, !dbg !292
  br label %123, !dbg !293

95:                                               ; preds = %47
  %96 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 23, i32 noundef 1) #4, !dbg !294
  %97 = icmp eq i32 %96, 0, !dbg !296
  br i1 %97, label %101, label %98, !dbg !297

98:                                               ; preds = %95
  %99 = load i32, ptr %3, align 4, !dbg !298
  %100 = or i32 %99, 1, !dbg !300
  store i32 %100, ptr %3, align 4, !dbg !301
  br label %101, !dbg !302

101:                                              ; preds = %98, %95
  %102 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 24, i32 noundef 1) #4, !dbg !303
  %103 = icmp eq i32 %102, 0, !dbg !305
  br i1 %103, label %107, label %104, !dbg !306

104:                                              ; preds = %101
  %105 = load i32, ptr %3, align 4, !dbg !307
  %106 = or i32 %105, 2, !dbg !309
  store i32 %106, ptr %3, align 4, !dbg !310
  br label %107, !dbg !311

107:                                              ; preds = %104, %101
  %108 = tail call float @BtlAnim_GetProgress(ptr noundef %0) #4, !dbg !312
  %109 = fcmp ogt float %108, 5.000000e-01, !dbg !314
  br i1 %109, label %110, label %123, !dbg !315

110:                                              ; preds = %107
  %111 = load i32, ptr %3, align 4, !dbg !316
  %112 = and i32 %111, 1, !dbg !319
  %113 = icmp eq i32 %112, 0, !dbg !320
  br i1 %113, label %118, label %114, !dbg !321

114:                                              ; preds = %110
  %115 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 5) #4, !dbg !322
  %116 = icmp eq i32 %115, 0, !dbg !325
  br i1 %116, label %118, label %117, !dbg !326

117:                                              ; preds = %114
  tail call void @BtlAct_Request(ptr noundef nonnull %0, i32 noundef 25) #4, !dbg !327
  br label %118, !dbg !329

118:                                              ; preds = %114, %117, %110
  %119 = load i32, ptr %3, align 4, !dbg !330
  %120 = and i32 %119, 2, !dbg !332
  %121 = icmp eq i32 %120, 0, !dbg !333
  br i1 %121, label %123, label %122, !dbg !334

122:                                              ; preds = %118
  tail call void @BtlAct_Request(ptr noundef nonnull %0, i32 noundef 26) #4, !dbg !335
  br label %123, !dbg !337

123:                                              ; preds = %107, %122, %118, %89, %92, %83, %84, %47
  tail call void @BtlDecide_Main(ptr noundef %0, i32 noundef 6144) #4, !dbg !338
  %124 = tail call i32 @BtlAct_GetQueued(ptr noundef %0) #4, !dbg !339
    #dbg_value(i32 %124, !142, !DIExpression(), !340)
    #dbg_value(ptr %0, !144, !DIExpression(), !340)
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %124) #4, !dbg !341
  br label %125, !dbg !342

125:                                              ; preds = %46, %6, %2, %123
  ret i32 undef, !dbg !343
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !344 dso_local i32 @BtlAct_GetPrev(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !347 dso_local void @BtlAnim_Play(ptr noundef, i32 noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !350 dso_local void @BtlChar_SetHeldFlag(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !353 dso_local void @BtlMove_TurnYaw(ptr noundef, i32 noundef, float noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !354 dso_local i32 @BtlAnim_GetId(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !355 dso_local i32 @BtlAnim_AdvanceThen(ptr noundef, i32 noundef, float noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !358 dso_local void @BtlAnim_AdvanceLoop(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !359 dso_local i32 @BtlAnim_IsNew(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !360 dso_local i32 @BtlParam_GetDashSound(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !361 dso_local void @BtlCharSnd_PlayCommon(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !362 dso_local void @BtlChar_Vibrate(ptr noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !365 dso_local void @BtlChar_SetVibration(ptr noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !366 dso_local i32 @BtlAnim_Advance(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !367 dso_local void @BtlAct_Request(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !368 dso_local ptr @BtlChar_GetPos(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !391 dso_local float @BtlMoveParam_GetSpeed(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !394 dso_local float @BtlMoveParam_GetTurnRate(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !395 dso_local void @BtlMove_TurnPitch(ptr noundef, i32 noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !396 dso_local void @BtlMove_TurnModelYaw(ptr noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !397 dso_local void @BtlMove_SetDirection(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !398 dso_local void @BtlMove_Advance(ptr noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !399 dso_local i32 @BtlInput_IsHeld(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !404 dso_local void @BtlMove_MoveVertical(ptr noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !405 dso_local void @BtlMove_ApplyGravity(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !408 dso_local void @BtlChar_SetFlag(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !409 dso_local void @BtlChar_SetFxBit(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !410 dso_local void @BtlMove_Step(ptr noundef, i32 noundef, i32 noundef, i32 noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !413 dso_local void @BtlMove_RequestOrbit(ptr noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !414 dso_local i32 @BtlMove_IsBlockedByOpponent(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !415 dso_local float @Vec3_Length(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !419 dso_local i32 @BtlMoveParam_GetKiCost(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !420 dso_local i32 @BtlMember_SpendKi(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !423 dso_local i32 @BtlInput_TestAction(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !424 dso_local void @BtlAnim_Request(ptr noundef, i32 noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !425 dso_local float @BtlAnim_GetProgress(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !428 dso_local i32 @BtlChar_TestFlag(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !429 dso_local void @BtlDecide_Main(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !430 dso_local i32 @BtlAct_GetQueued(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_StepHandler(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !431 {
    #dbg_value(ptr %0, !433, !DIExpression(), !451)
    #dbg_value(i32 %1, !434, !DIExpression(), !451)
  switch i32 %1, label %122 [
    i32 0, label %3
    i32 1, label %51
    i32 2, label %92
  ], !dbg !452

3:                                                ; preds = %2
    #dbg_value(i32 0, !436, !DIExpression(), !451)
    #dbg_value(i32 -1, !435, !DIExpression(), !451)
  %4 = tail call float @BtlAct_GetHeight(ptr noundef %0) #4, !dbg !454
  %5 = fcmp olt float %4, 5.000000e+00, !dbg !457
  br i1 %5, label %6, label %7, !dbg !458

6:                                                ; preds = %3
  tail call void @BtlChar_ClearFlag(ptr noundef %0, i32 noundef 14) #4, !dbg !459
  br label %7, !dbg !461

7:                                                ; preds = %6, %3
  %8 = tail call float @BtlOpp_GetYaw(ptr noundef %0) #4, !dbg !462
    #dbg_value(float %8, !437, !DIExpression(), !451)
  %9 = tail call i32 @BtlAct_GetCurrent(ptr noundef %0) #4, !dbg !463
  switch i32 %9, label %28 [
    i32 27, label %10
    i32 28, label %14
    i32 29, label %18
  ], !dbg !464

10:                                               ; preds = %7
  %11 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 14) #4, !dbg !465
  %12 = icmp eq i32 %11, 0, !dbg !465
  %13 = select i1 %12, i32 28, i32 40, !dbg !467
    #dbg_value(i32 %13, !436, !DIExpression(), !451)
    #dbg_value(i32 9, !435, !DIExpression(), !451)
    #dbg_value(float %27, !437, !DIExpression(), !451)
  br label %22, !dbg !468

14:                                               ; preds = %7
  %15 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 14) #4, !dbg !469
  %16 = icmp eq i32 %15, 0, !dbg !469
  %17 = select i1 %16, i32 29, i32 41, !dbg !470
    #dbg_value(i32 %17, !436, !DIExpression(), !451)
    #dbg_value(i32 8, !435, !DIExpression(), !451)
    #dbg_value(float %27, !437, !DIExpression(), !451)
  br label %22, !dbg !471

18:                                               ; preds = %7
  %19 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 14) #4, !dbg !472
  %20 = icmp eq i32 %19, 0, !dbg !472
  %21 = select i1 %20, i32 30, i32 42, !dbg !473
    #dbg_value(i32 %21, !436, !DIExpression(), !451)
    #dbg_value(i32 8, !435, !DIExpression(), !451)
    #dbg_value(float %27, !437, !DIExpression(), !451)
  br label %22, !dbg !474

22:                                               ; preds = %10, %14, %18
  %23 = phi float [ 0x3FF921FB40000000, %18 ], [ 0xBFF921FB40000000, %14 ], [ 0x400921FB40000000, %10 ]
  %24 = phi i32 [ %21, %18 ], [ %17, %14 ], [ %13, %10 ]
  %25 = phi i32 [ 8, %18 ], [ 8, %14 ], [ 9, %10 ]
  %26 = fadd float %8, %23, !dbg !475
  %27 = tail call float @BtlUtil_WrapAngle(float noundef %26) #4, !dbg !475
  br label %28, !dbg !476

28:                                               ; preds = %22, %7
  %29 = phi float [ %8, %7 ], [ %27, %22 ], !dbg !477
  %30 = phi i32 [ 0, %7 ], [ %24, %22 ], !dbg !477
  %31 = phi i1 [ false, %7 ], [ true, %22 ], !dbg !477
  %32 = phi i32 [ -1, %7 ], [ %25, %22 ], !dbg !477
    #dbg_value(i32 %32, !435, !DIExpression(), !451)
    #dbg_value(i32 %30, !436, !DIExpression(), !451)
    #dbg_value(float %29, !437, !DIExpression(), !451)
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef %30, float noundef 0x3FC3333320000000) #4, !dbg !476
  %33 = tail call float @Mathf_Sin(float noundef %29) #4, !dbg !478
  %34 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #4, !dbg !479
  %35 = getelementptr inbounds nuw i8, ptr %34, i64 128, !dbg !480
  store float %33, ptr %35, align 4, !dbg !481
  %36 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #4, !dbg !482
  %37 = getelementptr inbounds nuw i8, ptr %36, i64 132, !dbg !483
  store float 0.000000e+00, ptr %37, align 4, !dbg !484
  %38 = tail call float @Mathf_Cos(float noundef %29) #4, !dbg !485
  %39 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #4, !dbg !486
  %40 = getelementptr inbounds nuw i8, ptr %39, i64 136, !dbg !487
  store float %38, ptr %40, align 4, !dbg !488
  %41 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 14) #4, !dbg !489
  %42 = icmp eq i32 %41, 0, !dbg !491
  br i1 %42, label %44, label %43, !dbg !492

43:                                               ; preds = %28
  tail call void @BtlCharSnd_PlayCommon(ptr noundef %0, i32 noundef 31) #4, !dbg !493
  br label %49, !dbg !495

44:                                               ; preds = %28
  %45 = tail call i32 @BtlAct_GetCurrent(ptr noundef %0) #4, !dbg !496
  %46 = icmp eq i32 %45, 27, !dbg !498
  br i1 %46, label %47, label %48, !dbg !499

47:                                               ; preds = %44
  tail call void @BtlCharSnd_PlayCommon(ptr noundef %0, i32 noundef 31) #4, !dbg !500
  br label %49, !dbg !502

48:                                               ; preds = %44
  tail call void @BtlCharSnd_PlayBank8(ptr noundef %0, i32 noundef 1) #4, !dbg !503
  br label %49

49:                                               ; preds = %47, %48, %43
  br i1 %31, label %50, label %122, !dbg !505

50:                                               ; preds = %49
  tail call void @BtlChar_PlayVoice(ptr noundef %0, i32 noundef %32) #4, !dbg !507
  br label %122, !dbg !509

51:                                               ; preds = %2
    #dbg_value(float 0.000000e+00, !438, !DIExpression(), !451)
  %52 = tail call float @BtlAnim_GetProgress(ptr noundef %0) #4, !dbg !510
    #dbg_value(float %52, !437, !DIExpression(), !451)
  %53 = tail call i32 @BtlAnim_Advance(ptr noundef %0, i32 noundef 0) #4, !dbg !513
  %54 = icmp eq i32 %53, 0, !dbg !515
  br i1 %54, label %57, label %55, !dbg !516

55:                                               ; preds = %51
  %56 = getelementptr inbounds nuw i8, ptr %0, i64 980, !dbg !517
  store i32 1, ptr %56, align 4, !dbg !519
  br label %57, !dbg !520

57:                                               ; preds = %55, %51
  %58 = tail call float @BtlAnim_GetProgress(ptr noundef %0) #4, !dbg !521
  %59 = fcmp olt float %58, 0x3FC9999980000000, !dbg !523
  br i1 %59, label %60, label %61, !dbg !524

60:                                               ; preds = %57
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 66) #4, !dbg !525
  br label %61, !dbg !527

61:                                               ; preds = %60, %57
  %62 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #4, !dbg !528
  switch i32 %62, label %80 [
    i32 28, label %63
    i32 40, label %63
    i32 29, label %69
    i32 30, label %69
    i32 41, label %69
    i32 42, label %69
  ], !dbg !529

63:                                               ; preds = %61, %61
  %64 = fcmp ogt float %52, 0x3FB9999980000000, !dbg !530
  %65 = fcmp olt float %52, 0x3FE3333320000000
  %66 = and i1 %64, %65, !dbg !533
  br i1 %66, label %67, label %80, !dbg !533

67:                                               ; preds = %63
  %68 = tail call float @BtlMoveParam_GetSpeed(ptr noundef %0, i32 noundef 11) #4, !dbg !534
    #dbg_value(float %68, !438, !DIExpression(), !451)
  br label %80, !dbg !536

69:                                               ; preds = %61, %61, %61, %61
  %70 = fcmp ogt float %52, 0x3FB9999980000000, !dbg !537
  %71 = fcmp olt float %52, 0x3FE3333320000000
  %72 = and i1 %70, %71, !dbg !539
  br i1 %72, label %73, label %80, !dbg !539

73:                                               ; preds = %69
  %74 = tail call float @BtlMoveParam_GetSpeed(ptr noundef %0, i32 noundef 12) #4, !dbg !540
    #dbg_value(float %74, !437, !DIExpression(), !451)
  %75 = tail call float @BtlAnim_GetLength(ptr noundef %0) #4, !dbg !542
    #dbg_value(float %75, !438, !DIExpression(), !451)
  %76 = tail call float @BtlAnim_GetStep(ptr noundef %0) #4, !dbg !543
  %77 = fdiv float %75, %76, !dbg !544
    #dbg_value(float %77, !438, !DIExpression(), !451)
  %78 = fmul float %77, 0x3FDFFFFFE0000000, !dbg !545
  %79 = tail call float @BtlAct_ScaleSpeedByDist(ptr noundef %0, float noundef %74, float noundef 0x3FF921FB40000000, float noundef %78) #4, !dbg !546
    #dbg_value(float %79, !438, !DIExpression(), !451)
  br label %80, !dbg !547

80:                                               ; preds = %69, %63, %73, %67, %61
  %81 = phi float [ 0.000000e+00, %61 ], [ %68, %67 ], [ 0.000000e+00, %63 ], [ %79, %73 ], [ 0.000000e+00, %69 ], !dbg !548
    #dbg_value(float %81, !438, !DIExpression(), !451)
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef 2, i32 noundef 5, i32 noundef 6, float noundef %81, float noundef 0x3FEDA12F20000000) #4, !dbg !549
  tail call void @BtlMove_ApplyGravity(ptr noundef %0) #4, !dbg !550
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 136) #4, !dbg !551
  %82 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 17) #4, !dbg !552
  %83 = icmp eq i32 %82, 0, !dbg !554
  br i1 %83, label %85, label %84, !dbg !555

84:                                               ; preds = %80
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 14) #4, !dbg !556
  br label %85, !dbg !558

85:                                               ; preds = %84, %80
  %86 = tail call ptr @BtlMember_GetActiveGauge(ptr noundef %0) #4, !dbg !559
  %87 = getelementptr inbounds nuw i8, ptr %86, i64 40, !dbg !561
  %88 = load i32, ptr %87, align 4, !dbg !561
  %89 = icmp eq i32 %88, 0, !dbg !562
  br i1 %89, label %91, label %90, !dbg !563

90:                                               ; preds = %85
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 150) #4, !dbg !564
  br label %91, !dbg !566

91:                                               ; preds = %90, %85
  tail call void @BtlMove_RequestOrbit(ptr noundef %0, float noundef 5.000000e+00, float noundef 1.000000e+01) #4, !dbg !567
  br label %122, !dbg !568

92:                                               ; preds = %2
  %93 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #4, !dbg !569
  %94 = icmp eq i32 %93, 28, !dbg !571
  br i1 %94, label %95, label %97, !dbg !572

95:                                               ; preds = %92
  %96 = tail call float @BtlParam_GetUnk6C(ptr noundef %0) #4, !dbg !573
    #dbg_value(float %96, !437, !DIExpression(), !451)
  br label %99, !dbg !575

97:                                               ; preds = %92
  %98 = tail call float @BtlParam_GetUnk68(ptr noundef %0) #4, !dbg !576
    #dbg_value(float %98, !437, !DIExpression(), !451)
  br label %99

99:                                               ; preds = %97, %95
  %100 = phi float [ %96, %95 ], [ %98, %97 ], !dbg !578
    #dbg_value(float %100, !437, !DIExpression(), !451)
  %101 = getelementptr inbounds nuw i8, ptr %0, i64 980, !dbg !579
  %102 = load i32, ptr %101, align 4, !dbg !579
  %103 = icmp eq i32 %102, 0, !dbg !580
  br i1 %103, label %109, label %104, !dbg !581

104:                                              ; preds = %99
  tail call void @BtlAct_Request(ptr noundef nonnull %0, i32 noundef 11) #4, !dbg !582
    #dbg_value(i32 1, !436, !DIExpression(), !451)
  %105 = tail call i32 @BtlInput_IsHeld(ptr noundef nonnull %0, i32 noundef 32) #4, !dbg !583
  %106 = icmp eq i32 %105, 0, !dbg !585
  %107 = select i1 %106, i32 1, i32 17, !dbg !586
    #dbg_value(i32 %107, !436, !DIExpression(), !451)
  tail call void @BtlDecide_Main(ptr noundef nonnull %0, i32 noundef %107) #4, !dbg !587
  %108 = tail call i32 @BtlAct_GetQueued(ptr noundef nonnull %0) #4, !dbg !588
    #dbg_value(i32 %108, !439, !DIExpression(), !589)
    #dbg_value(ptr %0, !445, !DIExpression(), !589)
  tail call void @BtlAct_Request(ptr noundef nonnull %0, i32 noundef %108) #4, !dbg !590
  br label %109, !dbg !591

109:                                              ; preds = %104, %99
  %110 = tail call i32 @BtlAct_HasQueued(ptr noundef nonnull %0) #4, !dbg !592
  %111 = icmp eq i32 %110, 0, !dbg !594
  br i1 %111, label %112, label %117, !dbg !595

112:                                              ; preds = %109
  %113 = tail call float @BtlAnim_GetProgress(ptr noundef nonnull %0) #4, !dbg !596
  %114 = fcmp ogt float %113, 0x3FD9999980000000, !dbg !597
  br i1 %114, label %115, label %117, !dbg !598

115:                                              ; preds = %112
  tail call void @BtlDecide_Main(ptr noundef nonnull %0, i32 noundef 81920) #4, !dbg !599
  %116 = tail call i32 @BtlDecide_Attack(ptr noundef nonnull %0, i32 noundef 131) #4, !dbg !601
  br label %117, !dbg !602

117:                                              ; preds = %115, %112, %109
  %118 = tail call float @BtlAnim_GetProgress(ptr noundef nonnull %0) #4, !dbg !603
  %119 = fcmp olt float %100, %118, !dbg !604
  br i1 %119, label %120, label %122, !dbg !605

120:                                              ; preds = %117
  %121 = tail call i32 @BtlAct_GetQueued(ptr noundef nonnull %0) #4, !dbg !606
    #dbg_value(i32 %121, !446, !DIExpression(), !607)
    #dbg_value(ptr %0, !450, !DIExpression(), !607)
  tail call void @BtlAct_Request(ptr noundef nonnull %0, i32 noundef %121) #4, !dbg !608
  br label %122, !dbg !609

122:                                              ; preds = %91, %50, %49, %2, %117, %120
  ret i32 undef, !dbg !610
}

; Function Attrs: noimplicitfloat
declare !dbg !611 dso_local float @BtlAct_GetHeight(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !612 dso_local void @BtlChar_ClearFlag(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !613 dso_local float @BtlOpp_GetYaw(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !614 dso_local i32 @BtlAct_GetCurrent(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !615 dso_local float @BtlUtil_WrapAngle(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !618 dso_local float @Mathf_Sin(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !619 dso_local float @Mathf_Cos(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !620 dso_local void @BtlCharSnd_PlayBank8(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !621 dso_local void @BtlChar_PlayVoice(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !622 dso_local float @BtlAnim_GetLength(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !623 dso_local float @BtlAnim_GetStep(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !624 dso_local float @BtlAct_ScaleSpeedByDist(ptr noundef, float noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !627 dso_local ptr @BtlMember_GetActiveGauge(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !642 dso_local float @BtlParam_GetUnk6C(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !643 dso_local float @BtlParam_GetUnk68(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !644 dso_local i32 @BtlAct_HasQueued(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !645 dso_local i32 @BtlDecide_Attack(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_StepInHandler(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !646 {
    #dbg_value(ptr %0, !648, !DIExpression(), !670)
    #dbg_value(i32 %1, !649, !DIExpression(), !670)
  switch i32 %1, label %51 [
    i32 0, label %3
    i32 1, label %4
    i32 2, label %29
  ], !dbg !671

3:                                                ; preds = %2
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef 27, float noundef 0x3FC3333320000000) #4, !dbg !673
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 14) #4, !dbg !675
  tail call void @BtlCharSnd_PlayCommon(ptr noundef %0, i32 noundef 31) #4, !dbg !676
  br label %51, !dbg !677

4:                                                ; preds = %2
  %5 = tail call i32 @BtlAnim_Advance(ptr noundef %0, i32 noundef 0) #4, !dbg !679
  %6 = icmp eq i32 %5, 0, !dbg !682
  br i1 %6, label %8, label %7, !dbg !683

7:                                                ; preds = %4
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 11) #4, !dbg !684
  br label %8, !dbg !686

8:                                                ; preds = %7, %4
  %9 = tail call float @BtlAnim_GetProgress(ptr noundef %0) #4, !dbg !687
  %10 = fcmp olt float %9, 0x3FD3333320000000, !dbg !689
  br i1 %10, label %11, label %12, !dbg !690

11:                                               ; preds = %8
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 66) #4, !dbg !691
  br label %12, !dbg !693

12:                                               ; preds = %11, %8
  %13 = tail call float @BtlAnim_GetProgress(ptr noundef %0) #4, !dbg !694
  %14 = fcmp olt float %13, 0x3FE6666660000000, !dbg !696
  br i1 %14, label %15, label %17, !dbg !697

15:                                               ; preds = %12
  %16 = tail call float @BtlMoveParam_GetSpeed(ptr noundef %0, i32 noundef 10) #4, !dbg !698
    #dbg_value(float %16, !650, !DIExpression(), !670)
    #dbg_value(float 1.000000e+04, !651, !DIExpression(), !670)
  br label %17, !dbg !700

17:                                               ; preds = %12, %15
  %18 = phi float [ 1.000000e+04, %15 ], [ 0x3FEDA12F20000000, %12 ], !dbg !701
  %19 = phi float [ %16, %15 ], [ 0.000000e+00, %12 ], !dbg !701
    #dbg_value(float %19, !650, !DIExpression(), !670)
    #dbg_value(float %18, !651, !DIExpression(), !670)
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef 2, i32 noundef 1, i32 noundef 3, float noundef %19, float noundef %18) #4, !dbg !702
  tail call void @BtlMove_ApplyGravity(ptr noundef %0) #4, !dbg !703
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 136) #4, !dbg !704
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 213) #4, !dbg !705
  %20 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 17) #4, !dbg !706
  %21 = icmp eq i32 %20, 0, !dbg !708
  br i1 %21, label %23, label %22, !dbg !709

22:                                               ; preds = %17
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 14) #4, !dbg !710
  br label %23, !dbg !712

23:                                               ; preds = %22, %17
  %24 = tail call ptr @BtlMember_GetActiveGauge(ptr noundef %0) #4, !dbg !713
  %25 = getelementptr inbounds nuw i8, ptr %24, i64 40, !dbg !715
  %26 = load i32, ptr %25, align 4, !dbg !715
  %27 = icmp eq i32 %26, 0, !dbg !716
  br i1 %27, label %51, label %28, !dbg !717

28:                                               ; preds = %23
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 150) #4, !dbg !718
  br label %51, !dbg !720

29:                                               ; preds = %2
  %30 = tail call i32 @BtlAct_GetCurrent(ptr noundef %0) #4, !dbg !721
  switch i32 %30, label %51 [
    i32 30, label %31
    i32 31, label %42
  ], !dbg !722

31:                                               ; preds = %29
  %32 = tail call i32 @BtlDecide_Attack(ptr noundef %0, i32 noundef 29362179) #4, !dbg !723
  %33 = tail call float @BtlAnim_GetProgress(ptr noundef %0) #4, !dbg !724
  %34 = fcmp ogt float %33, 5.000000e-01, !dbg !725
  br i1 %34, label %35, label %37, !dbg !726

35:                                               ; preds = %31
  %36 = tail call i32 @BtlAct_GetQueued(ptr noundef %0) #4, !dbg !727
    #dbg_value(i32 %36, !652, !DIExpression(), !728)
    #dbg_value(ptr %0, !659, !DIExpression(), !728)
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %36) #4, !dbg !729
  br label %37, !dbg !730

37:                                               ; preds = %35, %31
  %38 = tail call i32 @BtlDecide_Attack(ptr noundef %0, i32 noundef 64) #4, !dbg !731
  %39 = icmp eq i32 %38, 0, !dbg !732
  br i1 %39, label %51, label %40, !dbg !733

40:                                               ; preds = %37
  %41 = tail call i32 @BtlAct_GetQueued(ptr noundef %0) #4, !dbg !734
    #dbg_value(i32 %41, !660, !DIExpression(), !735)
    #dbg_value(ptr %0, !664, !DIExpression(), !735)
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %41) #4, !dbg !736
  br label %51, !dbg !737

42:                                               ; preds = %29
  %43 = tail call i32 @BtlDecide_Attack(ptr noundef %0, i32 noundef 33554480) #4, !dbg !738
  %44 = tail call i32 @BtlDecide_QueueAttack(ptr noundef %0, i32 noundef 143) #4, !dbg !739
  %45 = tail call i32 @BtlDecide_QueueAttack(ptr noundef %0, i32 noundef 141) #4, !dbg !740
  %46 = tail call i32 @BtlDecide_QueueAttack(ptr noundef %0, i32 noundef 142) #4, !dbg !741
  %47 = tail call float @BtlAnim_GetProgress(ptr noundef %0) #4, !dbg !742
  %48 = fcmp ogt float %47, 0x3FD3333320000000, !dbg !743
  br i1 %48, label %49, label %51, !dbg !744

49:                                               ; preds = %42
  %50 = tail call i32 @BtlAct_GetQueued(ptr noundef %0) #4, !dbg !745
    #dbg_value(i32 %50, !665, !DIExpression(), !746)
    #dbg_value(ptr %0, !669, !DIExpression(), !746)
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %50) #4, !dbg !747
  br label %51, !dbg !748

51:                                               ; preds = %28, %23, %3, %2, %29, %40, %37, %49, %42
  ret i32 undef, !dbg !749
}

; Function Attrs: noimplicitfloat
declare !dbg !750 dso_local i32 @BtlDecide_QueueAttack(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_VanishStepHandler(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !751 {
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !789
    #dbg_assign(i1 poison, !755, !DIExpression(), !789, ptr %3, !DIExpression(), !790)
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !791
    #dbg_assign(i1 poison, !756, !DIExpression(), !791, ptr %4, !DIExpression(), !790)
  %5 = alloca %struct.Vec4, align 4, !DIAssignID !792
    #dbg_assign(i1 poison, !757, !DIExpression(), !792, ptr %5, !DIExpression(), !790)
    #dbg_value(ptr %0, !753, !DIExpression(), !790)
    #dbg_value(i32 %1, !754, !DIExpression(), !790)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #5, !dbg !793
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #5, !dbg !794
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #5, !dbg !795
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 976, !dbg !796
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 984, !dbg !797
  %8 = addrspacecast ptr %7 to ptr addrspace(271), !dbg !798
    #dbg_value(ptr addrspace(271) %8, !758, !DIExpression(), !790)
  %9 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #4, !dbg !799
  %10 = addrspacecast ptr %9 to ptr addrspace(271), !dbg !800
    #dbg_value(ptr addrspace(271) %10, !759, !DIExpression(), !790)
  switch i32 %1, label %139 [
    i32 0, label %11
    i32 1, label %57
    i32 2, label %129
  ], !dbg !801

11:                                               ; preds = %2
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef 246, float noundef 0x3FC3333320000000) #4, !dbg !802
  %12 = tail call i32 @BtlAct_GetPrev(ptr noundef %0) #4, !dbg !803
  %13 = icmp eq i32 %12, 68, !dbg !804
  br i1 %13, label %14, label %17, !dbg !805

14:                                               ; preds = %11
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 131) #4, !dbg !806
  %15 = tail call i32 @BtlParam_GetAmountA(ptr noundef %0) #4, !dbg !807
    #dbg_value(i32 %15, !764, !DIExpression(), !808)
    #dbg_value(ptr %0, !770, !DIExpression(), !808)
  %16 = tail call i32 @BtlMember_SpendKi(ptr noundef %0, i32 noundef %15, i32 noundef 0) #4, !dbg !809
  br label %17, !dbg !810

17:                                               ; preds = %14, %11
  %18 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 116) #4, !dbg !811
  %19 = icmp eq i32 %18, 0, !dbg !813
  br i1 %19, label %20, label %26, !dbg !814

20:                                               ; preds = %17
  %21 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 117) #4, !dbg !815
  %22 = icmp eq i32 %21, 0, !dbg !816
  br i1 %22, label %23, label %26, !dbg !817

23:                                               ; preds = %20
  %24 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 118) #4, !dbg !818
  %25 = icmp eq i32 %24, 0, !dbg !819
  br i1 %25, label %30, label %26, !dbg !820

26:                                               ; preds = %23, %20, %17
  %27 = load i32, ptr %6, align 4, !dbg !821
  %28 = or i32 %27, 1, !dbg !823
  store i32 %28, ptr %6, align 4, !dbg !824
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 300) #4, !dbg !825
  %29 = load i32, ptr %0, align 4, !dbg !826
  tail call void @BtlEvent_Raise(i32 noundef %29, i32 noundef 65) #4, !dbg !827
  tail call void @BtlChar_SetFrameBits(ptr noundef nonnull %0, i64 noundef 32768) #4, !dbg !828
  tail call void @BtlChar_AddStageTimer(float noundef 2.000000e+00) #4, !dbg !829
  br label %30, !dbg !830

30:                                               ; preds = %26, %23
  store i32 7, ptr addrspace(271) %8, align 4, !dbg !831
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 12) #4, !dbg !832
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 14) #4, !dbg !833
  tail call void @BtlCharSnd_PlayCommon(ptr noundef %0, i32 noundef 32) #4, !dbg !834
  %31 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #4, !dbg !835
  %32 = getelementptr inbounds nuw i8, ptr %31, i64 152, !dbg !836
  store float 0.000000e+00, ptr %32, align 4, !dbg !837
  %33 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #4, !dbg !838
  %34 = getelementptr inbounds nuw i8, ptr %33, i64 156, !dbg !839
  store float 0.000000e+00, ptr %34, align 4, !dbg !840
  %35 = tail call i32 @BtlAct_GetCurrent(ptr noundef %0) #4, !dbg !841
  %36 = add i32 %35, -33, !dbg !842
  %37 = icmp ult i32 %36, 2, !dbg !842
  br i1 %37, label %38, label %51, !dbg !842

38:                                               ; preds = %30
  %39 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 19) #4, !dbg !843
  %40 = icmp eq i32 %39, 0, !dbg !846
  br i1 %40, label %51, label %41, !dbg !847

41:                                               ; preds = %38
  call void @BtlOpp_GetTargetRot(ptr noundef %0, ptr noundef nonnull %3) #4, !dbg !848
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 148, !dbg !850
  %43 = load float, ptr addrspace(271) %42, align 4, !dbg !850
  %44 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !852
  %45 = load float, ptr %44, align 4, !dbg !852
  %46 = fsub float %43, %45, !dbg !853
  %47 = call float @BtlUtil_WrapAngle(float noundef %46) #4, !dbg !854
  %48 = call float @llvm.fabs.f32(float %47), !dbg !855
  %49 = fcmp ogt float %48, 0x3FF921FB40000000, !dbg !856
  br i1 %49, label %50, label %51, !dbg !857

50:                                               ; preds = %41
  call void @BtlChar_PlayVoice(ptr noundef %0, i32 noundef 29) #4, !dbg !858
  br label %51, !dbg !860

51:                                               ; preds = %30, %38, %50, %41
  %52 = call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 120) #4, !dbg !861
  %53 = icmp eq i32 %52, 0, !dbg !863
  br i1 %53, label %139, label %54, !dbg !864

54:                                               ; preds = %51
  %55 = load i32, ptr %6, align 4, !dbg !865
  %56 = or i32 %55, 2, !dbg !867
  store i32 %56, ptr %6, align 4, !dbg !868
  br label %139, !dbg !869

57:                                               ; preds = %2
  %58 = tail call i32 @BtlAnim_Advance(ptr noundef %0, i32 noundef 0) #4, !dbg !870
  %59 = icmp eq i32 %58, 0, !dbg !872
  %60 = load i32, ptr %6, align 4, !dbg !873
  br i1 %59, label %63, label %61, !dbg !874

61:                                               ; preds = %57
  %62 = or i32 %60, 1, !dbg !875
  store i32 %62, ptr %6, align 4, !dbg !877
  br label %63, !dbg !878

63:                                               ; preds = %61, %57
  %64 = phi i32 [ %62, %61 ], [ %60, %57 ], !dbg !873
  %65 = and i32 %64, 1, !dbg !879
  %66 = icmp eq i32 %65, 0, !dbg !880
  br i1 %66, label %67, label %68, !dbg !881

67:                                               ; preds = %63
  tail call void @BtlMove_Step(ptr noundef nonnull %0, i32 noundef 2, i32 noundef 5, i32 noundef 7, float noundef 0.000000e+00, float noundef 0x3FEDA12F20000000) #4, !dbg !882
  tail call void @BtlMove_ApplyGravity(ptr noundef nonnull %0) #4, !dbg !884
  br label %125, !dbg !885

68:                                               ; preds = %63
  %69 = load i32, ptr addrspace(271) %8, align 4, !dbg !886
  %70 = icmp eq i32 %69, 7, !dbg !888
  br i1 %70, label %71, label %105, !dbg !889

71:                                               ; preds = %68
  call void @Vec4_SetZero(ptr noundef nonnull %3) #4, !dbg !890
  call void @BtlOpp_GetDelta(ptr noundef nonnull %0, ptr noundef nonnull %4) #4, !dbg !892
  call void @Vec3_Normalize(ptr noundef nonnull %4, ptr noundef nonnull %4) #4, !dbg !893
  %72 = call float @BtlOpp_GetYaw(ptr noundef nonnull %0) #4, !dbg !894
  %73 = fneg float %72, !dbg !895
    #dbg_value(float %73, !761, !DIExpression(), !790)
  %74 = call i32 @BtlAct_GetCurrent(ptr noundef nonnull %0) #4, !dbg !896
  switch i32 %74, label %87 [
    i32 33, label %75
    i32 34, label %76
    i32 35, label %77
    i32 32, label %85
  ], !dbg !897

75:                                               ; preds = %71
  store float -1.000000e+00, ptr %3, align 4, !dbg !898, !DIAssignID !900
    #dbg_assign(float -1.000000e+00, !755, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !900, ptr %3, !DIExpression(), !790)
  br label %87, !dbg !901

76:                                               ; preds = %71
  store float 1.000000e+00, ptr %3, align 4, !dbg !902, !DIAssignID !903
    #dbg_assign(float 1.000000e+00, !755, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !903, ptr %3, !DIExpression(), !790)
  br label %87, !dbg !904

77:                                               ; preds = %71
  %78 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !905
  %79 = load float, ptr %78, align 4, !dbg !906
  %80 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !907
  store float %79, ptr %80, align 4, !dbg !908, !DIAssignID !909
    #dbg_assign(float %79, !755, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !909, ptr %80, !DIExpression(), !790)
  %81 = fmul float %79, %79, !dbg !910
  %82 = fsub float 1.000000e+00, %81, !dbg !911
  %83 = call float @Port_sqrtf(float noundef %82) #4, !dbg !912
  %84 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !913
  store float %83, ptr %84, align 4, !dbg !914, !DIAssignID !915
    #dbg_assign(float %83, !755, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !915, ptr %84, !DIExpression(), !790)
  br label %87, !dbg !916

85:                                               ; preds = %71
  %86 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !917
  store float -1.000000e+00, ptr %86, align 4, !dbg !918, !DIAssignID !919
    #dbg_assign(float -1.000000e+00, !755, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !919, ptr %86, !DIExpression(), !790)
  br label %87, !dbg !920

87:                                               ; preds = %71, %85, %77, %76, %75
  call void @Vec3_Normalize(ptr noundef nonnull %3, ptr noundef nonnull %3) #4, !dbg !921
  %88 = call float @Mathf_Cos(float noundef %73) #4, !dbg !922
    #dbg_value(float %88, !762, !DIExpression(), !790)
  %89 = call float @Mathf_Sin(float noundef %73) #4, !dbg !923
    #dbg_value(float %89, !763, !DIExpression(), !790)
  %90 = load float, ptr %3, align 4, !dbg !924
  %91 = fmul float %88, %90, !dbg !925
  %92 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !926
  %93 = load float, ptr %92, align 4, !dbg !926
  %94 = fmul float %89, %93, !dbg !927
  %95 = fsub float %91, %94, !dbg !928
  %96 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 128, !dbg !929
  store float %95, ptr addrspace(271) %96, align 4, !dbg !930
  %97 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !931
  %98 = load float, ptr %97, align 4, !dbg !932
  %99 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 132, !dbg !933
  store float %98, ptr addrspace(271) %99, align 4, !dbg !934
  %100 = fmul float %89, %90, !dbg !935
  %101 = fmul float %88, %93, !dbg !936
  %102 = fadd float %100, %101, !dbg !937
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 136, !dbg !938
  store float %102, ptr addrspace(271) %103, align 4, !dbg !939
  %104 = load i32, ptr addrspace(271) %8, align 4, !dbg !940
  br label %105, !dbg !941

105:                                              ; preds = %87, %68
  %106 = phi i32 [ %104, %87 ], [ %69, %68 ], !dbg !940
  %107 = add nsw i32 %106, -1, !dbg !942
  store i32 %107, ptr addrspace(271) %8, align 4, !dbg !943
  %108 = icmp sgt i32 %106, 2, !dbg !944
  br i1 %108, label %109, label %112, !dbg !945

109:                                              ; preds = %105
    #dbg_value(float 6.000000e+00, !771, !DIExpression(), !946)
    #dbg_value(float 0x400921FB40000000, !779, !DIExpression(), !946)
  %110 = call float @BtlMoveParam_GetSpeed(ptr noundef nonnull %0, i32 noundef 18) #4, !dbg !947
    #dbg_value(float %110, !780, !DIExpression(), !946)
    #dbg_value(ptr %0, !781, !DIExpression(), !946)
  %111 = call float @BtlAct_ScaleSpeedByDist(ptr noundef nonnull %0, float noundef %110, float noundef 0x400921FB40000000, float noundef 6.000000e+00) #4, !dbg !948
    #dbg_value(float %111, !762, !DIExpression(), !790)
  br label %115, !dbg !949

112:                                              ; preds = %105
  %113 = icmp eq i32 %107, 1, !dbg !950
  br i1 %113, label %114, label %115, !dbg !952

114:                                              ; preds = %112
    #dbg_value(float 0.000000e+00, !762, !DIExpression(), !790)
  call void @BtlChar_SetFxBit(ptr noundef nonnull %0, i32 noundef 13) #4, !dbg !953
  br label %115, !dbg !955

115:                                              ; preds = %112, %114, %109
  %116 = phi float [ %111, %109 ], [ 0.000000e+00, %114 ], [ 0.000000e+00, %112 ], !dbg !956
    #dbg_value(float %116, !762, !DIExpression(), !790)
  call void @BtlMove_Step(ptr noundef nonnull %0, i32 noundef 2, i32 noundef 5, i32 noundef 7, float noundef %116, float noundef 1.000000e+04) #4, !dbg !957
  call void @BtlMove_ApplyGravity(ptr noundef nonnull %0) #4, !dbg !958
  %117 = load i32, ptr %6, align 4, !dbg !959
  %118 = and i32 %117, 2, !dbg !961
  %119 = icmp eq i32 %118, 0, !dbg !962
  br i1 %119, label %120, label %124, !dbg !963

120:                                              ; preds = %115
  %121 = call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 5) #4, !dbg !964
  %122 = icmp eq i32 %121, 0, !dbg !967
  br i1 %122, label %124, label %123, !dbg !968

123:                                              ; preds = %120
  call void @BtlOpp_GetVelocity(ptr noundef nonnull %0, ptr noundef nonnull %5) #4, !dbg !969
  call void @Vec4_Add(ptr noundef %9, ptr noundef %9, ptr noundef nonnull %5) #4, !dbg !971
  br label %124, !dbg !972

124:                                              ; preds = %120, %123, %115
  call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 11) #4, !dbg !973
  br label %125

125:                                              ; preds = %124, %67
  call void @BtlMove_RequestOrbit(ptr noundef nonnull %0, float noundef 5.000000e+00, float noundef 1.000000e+01) #4, !dbg !974
  call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 136) #4, !dbg !975
  call void @BtlChar_SetFxBit(ptr noundef nonnull %0, i32 noundef 58) #4, !dbg !976
  call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 66) #4, !dbg !977
  call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 67) #4, !dbg !978
  call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 68) #4, !dbg !979
  call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 69) #4, !dbg !980
  call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 70) #4, !dbg !981
  %126 = call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 131) #4, !dbg !982
  %127 = icmp eq i32 %126, 0, !dbg !984
  br i1 %127, label %139, label %128, !dbg !985

128:                                              ; preds = %125
  call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 133) #4, !dbg !986
  br label %139, !dbg !988

129:                                              ; preds = %2
  %130 = tail call i32 @BtlAct_HasQueued(ptr noundef %0) #4, !dbg !989
  %131 = icmp eq i32 %130, 0, !dbg !991
  br i1 %131, label %132, label %134, !dbg !992

132:                                              ; preds = %129
  %133 = tail call i32 @BtlDecide_Attack(ptr noundef %0, i32 noundef 3) #4, !dbg !993
  br label %134, !dbg !995

134:                                              ; preds = %132, %129
  %135 = load i32, ptr addrspace(271) %8, align 4, !dbg !996
  %136 = icmp slt i32 %135, 1, !dbg !997
  br i1 %136, label %137, label %139, !dbg !998

137:                                              ; preds = %134
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 11) #4, !dbg !999
  %138 = tail call i32 @BtlAct_GetQueued(ptr noundef %0) #4, !dbg !1000
    #dbg_value(i32 %138, !782, !DIExpression(), !1001)
    #dbg_value(ptr %0, !788, !DIExpression(), !1001)
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %138) #4, !dbg !1002
  br label %139, !dbg !1003

139:                                              ; preds = %128, %125, %54, %51, %2, %134, %137
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #5, !dbg !1004
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #5, !dbg !1004
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #5, !dbg !1004
  ret i32 undef, !dbg !1005
}

; Function Attrs: noimplicitfloat
declare !dbg !1006 dso_local i32 @BtlParam_GetAmountA(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1007 dso_local void @BtlEvent_Raise(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1010 dso_local void @BtlChar_SetFrameBits(ptr noundef, i64 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1015 dso_local void @BtlChar_AddStageTimer(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1018 dso_local void @BtlOpp_GetTargetRot(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.fabs.f32(float) #3

; Function Attrs: noimplicitfloat
declare !dbg !1021 dso_local void @Vec4_SetZero(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1024 dso_local void @BtlOpp_GetDelta(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1025 dso_local void @Vec3_Normalize(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1028 dso_local float @Port_sqrtf(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1031 dso_local void @BtlOpp_GetVelocity(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1032 dso_local void @Vec4_Add(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_VanishBehindHandler(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !1035 {
    #dbg_value(ptr %0, !1037, !DIExpression(), !1052)
    #dbg_value(i32 %1, !1038, !DIExpression(), !1052)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 984, !dbg !1053
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !1054
    #dbg_value(ptr addrspace(271) %4, !1039, !DIExpression(), !1052)
  switch i32 %1, label %43 [
    i32 0, label %5
    i32 1, label %12
    i32 2, label %33
  ], !dbg !1055

5:                                                ; preds = %2
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef 246, float noundef 0x3FC3333320000000) #4, !dbg !1056
  %6 = tail call i32 @BtlParam_GetAmountB(ptr noundef %0) #4, !dbg !1057
    #dbg_value(i32 %6, !1040, !DIExpression(), !1058)
    #dbg_value(ptr %0, !1044, !DIExpression(), !1058)
  %7 = tail call i32 @BtlMember_SpendKi(ptr noundef %0, i32 noundef %6, i32 noundef 0) #4, !dbg !1059
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 12) #4, !dbg !1060
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 14) #4, !dbg !1061
  tail call void @BtlCharSnd_PlayCommon(ptr noundef %0, i32 noundef 32) #4, !dbg !1062
  tail call void @BtlChar_PlayVoice(ptr noundef %0, i32 noundef 29) #4, !dbg !1063
  %8 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #4, !dbg !1064
  %9 = getelementptr inbounds nuw i8, ptr %8, i64 152, !dbg !1065
  store float 0.000000e+00, ptr %9, align 4, !dbg !1066
  %10 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #4, !dbg !1067
  %11 = getelementptr inbounds nuw i8, ptr %10, i64 156, !dbg !1068
  store float 0.000000e+00, ptr %11, align 4, !dbg !1069
  store i32 7, ptr addrspace(271) %4, align 4, !dbg !1070
  tail call void @BtlChar_SetSmallVibration(ptr noundef %0, float noundef 0x3FC9999980000000) #4, !dbg !1071
  br label %43, !dbg !1072

12:                                               ; preds = %2
  %13 = tail call i32 @BtlAnim_Advance(ptr noundef %0, i32 noundef 0) #4, !dbg !1074
  %14 = icmp eq i32 %13, 0, !dbg !1077
  br i1 %14, label %15, label %16, !dbg !1078

15:                                               ; preds = %12
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef 2, i32 noundef 5, i32 noundef 7, float noundef 0.000000e+00, float noundef 0x3FEDA12F20000000) #4, !dbg !1079
  tail call void @BtlMove_ApplyGravity(ptr noundef %0) #4, !dbg !1081
  br label %32, !dbg !1082

16:                                               ; preds = %12
  %17 = load i32, ptr addrspace(271) %4, align 4, !dbg !1083
  %18 = add nsw i32 %17, -1, !dbg !1085
  store i32 %18, ptr addrspace(271) %4, align 4, !dbg !1086
  %19 = icmp sgt i32 %17, 2, !dbg !1087
  br i1 %19, label %20, label %25, !dbg !1089

20:                                               ; preds = %16
  %21 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #4, !dbg !1090
  %22 = getelementptr inbounds nuw i8, ptr %21, i64 152, !dbg !1092
  store float 0.000000e+00, ptr %22, align 4, !dbg !1093
  %23 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #4, !dbg !1094
  %24 = getelementptr inbounds nuw i8, ptr %23, i64 156, !dbg !1095
  store float 0.000000e+00, ptr %24, align 4, !dbg !1096
  br label %31, !dbg !1097

25:                                               ; preds = %16
  %26 = icmp eq i32 %18, 1, !dbg !1098
  br i1 %26, label %27, label %31, !dbg !1100

27:                                               ; preds = %25
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 13) #4, !dbg !1101
  %28 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 186) #4, !dbg !1103
  %29 = icmp eq i32 %28, 0, !dbg !1105
  br i1 %29, label %30, label %31, !dbg !1106

30:                                               ; preds = %27
  tail call void @BtlMove_WarpBehindOpponent(ptr noundef %0, float noundef 0.000000e+00) #4, !dbg !1107
  tail call void @BtlMove_TurnYaw(ptr noundef %0, i32 noundef 2, float noundef 0x400921FB40000000) #4, !dbg !1109
  tail call void @BtlMove_TurnPitch(ptr noundef %0, i32 noundef 1, float noundef 0x400921FB40000000) #4, !dbg !1110
  tail call void @BtlMove_TurnModelYaw(ptr noundef %0, float noundef 0x400921FB40000000, float noundef 1.000000e+00) #4, !dbg !1111
  tail call void @BtlMove_SetDirection(ptr noundef %0, i32 noundef 3) #4, !dbg !1112
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 63) #4, !dbg !1113
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 11) #4, !dbg !1114
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 204) #4, !dbg !1115
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 36) #4, !dbg !1116
  br label %31, !dbg !1117

31:                                               ; preds = %25, %30, %27, %20
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 11) #4, !dbg !1118
  br label %32

32:                                               ; preds = %31, %15
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 66) #4, !dbg !1119
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 67) #4, !dbg !1120
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 68) #4, !dbg !1121
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 69) #4, !dbg !1122
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 70) #4, !dbg !1123
  br label %43, !dbg !1124

33:                                               ; preds = %2
  %34 = tail call i32 @BtlAct_HasQueued(ptr noundef %0) #4, !dbg !1125
  %35 = icmp eq i32 %34, 0, !dbg !1127
  br i1 %35, label %36, label %38, !dbg !1128

36:                                               ; preds = %33
  %37 = tail call i32 @BtlDecide_Attack(ptr noundef %0, i32 noundef 3) #4, !dbg !1129
  br label %38, !dbg !1131

38:                                               ; preds = %36, %33
  %39 = load i32, ptr addrspace(271) %4, align 4, !dbg !1132
  %40 = icmp slt i32 %39, 1, !dbg !1133
  br i1 %40, label %41, label %43, !dbg !1134

41:                                               ; preds = %38
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 11) #4, !dbg !1135
  %42 = tail call i32 @BtlAct_GetQueued(ptr noundef %0) #4, !dbg !1136
    #dbg_value(i32 %42, !1045, !DIExpression(), !1137)
    #dbg_value(ptr %0, !1051, !DIExpression(), !1137)
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %42) #4, !dbg !1138
  br label %43, !dbg !1139

43:                                               ; preds = %32, %5, %2, %38, %41
  ret i32 undef, !dbg !1140
}

; Function Attrs: noimplicitfloat
declare !dbg !1141 dso_local i32 @BtlParam_GetAmountB(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1142 dso_local void @BtlChar_SetSmallVibration(ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1145 dso_local void @BtlMove_WarpBehindOpponent(ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAct_RecoverHandler(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !1146 {
    #dbg_value(ptr %0, !1148, !DIExpression(), !1157)
    #dbg_value(i32 %1, !1149, !DIExpression(), !1157)
  switch i32 %1, label %54 [
    i32 0, label %3
    i32 1, label %35
    i32 3, label %53
  ], !dbg !1158

3:                                                ; preds = %2
  %4 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #4, !dbg !1159
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !1160
    #dbg_value(ptr addrspace(271) %5, !1150, !DIExpression(), !1161)
    #dbg_value(i32 254, !1153, !DIExpression(), !1161)
  %6 = tail call i32 @BtlAct_IsAirMotion(ptr noundef %0, i32 noundef 0) #4, !dbg !1162
  %7 = icmp eq i32 %6, 0, !dbg !1164
  br i1 %7, label %13, label %8, !dbg !1165

8:                                                ; preds = %3
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 148, !dbg !1166
  %10 = load float, ptr addrspace(271) %9, align 4, !dbg !1166
  %11 = fadd float %10, 0x400921FB40000000, !dbg !1168
  %12 = tail call float @BtlUtil_WrapAngle(float noundef %11) #4, !dbg !1169
  store float %12, ptr addrspace(271) %9, align 4, !dbg !1170
  br label %13, !dbg !1171

13:                                               ; preds = %8, %3
  %14 = tail call i32 @BtlAct_GetCurrent(ptr noundef %0) #4, !dbg !1172
  switch i32 %14, label %31 [
    i32 42, label %24
    i32 40, label %23
    i32 39, label %15
    i32 41, label %16
  ], !dbg !1173

15:                                               ; preds = %13
    #dbg_value(i32 255, !1153, !DIExpression(), !1161)
  br label %31, !dbg !1174

16:                                               ; preds = %13
    #dbg_value(i32 256, !1153, !DIExpression(), !1161)
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 152, !dbg !1176
  store float 0.000000e+00, ptr addrspace(271) %17, align 4, !dbg !1177
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 148, !dbg !1178
  %19 = load float, ptr addrspace(271) %18, align 4, !dbg !1178
  %20 = fadd float %19, 0x400921FB40000000, !dbg !1179
  %21 = tail call float @BtlUtil_WrapAngle(float noundef %20) #4, !dbg !1180
  store float %21, ptr addrspace(271) %18, align 4, !dbg !1181
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 20, !dbg !1182
  store float %21, ptr addrspace(271) %22, align 4, !dbg !1183
  br label %31, !dbg !1184

23:                                               ; preds = %13
    #dbg_value(i32 257, !1153, !DIExpression(), !1161)
  br label %31, !dbg !1185

24:                                               ; preds = %13
    #dbg_value(i32 258, !1153, !DIExpression(), !1161)
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 152, !dbg !1186
  store float 0.000000e+00, ptr addrspace(271) %25, align 4, !dbg !1187
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 148, !dbg !1188
  %27 = load float, ptr addrspace(271) %26, align 4, !dbg !1188
  %28 = fadd float %27, 0x400921FB40000000, !dbg !1189
  %29 = tail call float @BtlUtil_WrapAngle(float noundef %28) #4, !dbg !1190
  store float %29, ptr addrspace(271) %26, align 4, !dbg !1191
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 20, !dbg !1192
  store float %29, ptr addrspace(271) %30, align 4, !dbg !1193
  br label %31, !dbg !1194

31:                                               ; preds = %13, %24, %23, %16, %15
  %32 = phi i32 [ 254, %13 ], [ 258, %24 ], [ 255, %15 ], [ 256, %16 ], [ 257, %23 ], !dbg !1161
    #dbg_value(i32 %32, !1153, !DIExpression(), !1161)
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef %32, float noundef 0.000000e+00) #4, !dbg !1195
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 14) #4, !dbg !1196
  %33 = tail call i32 @BtlParam_GetRecoverKiCost(ptr noundef %0) #4, !dbg !1197
    #dbg_value(i32 %33, !1154, !DIExpression(), !1198)
    #dbg_value(ptr %0, !1156, !DIExpression(), !1198)
  %34 = tail call i32 @BtlMember_SpendKi(ptr noundef %0, i32 noundef %33, i32 noundef 0) #4, !dbg !1199
  tail call void @BtlCharSnd_PlayCommon(ptr noundef %0, i32 noundef 33) #4, !dbg !1200
  br label %54, !dbg !1201

35:                                               ; preds = %2
  %36 = tail call i32 @BtlAct_GetCurrent(ptr noundef %0) #4, !dbg !1203
  switch i32 %36, label %49 [
    i32 38, label %37
    i32 37, label %41
    i32 39, label %41
    i32 41, label %41
    i32 40, label %44
    i32 42, label %44
  ], !dbg !1205

37:                                               ; preds = %35
  %38 = tail call i32 @BtlAnim_Advance(ptr noundef %0, i32 noundef 0) #4, !dbg !1206
  %39 = tail call float @BtlAnim_GetProgress(ptr noundef %0) #4, !dbg !1208
  %40 = fcmp ogt float %39, 0x3FD9999980000000, !dbg !1210
  br i1 %40, label %47, label %49, !dbg !1211

41:                                               ; preds = %35, %35, %35
  %42 = tail call i32 @BtlAnim_Advance(ptr noundef %0, i32 noundef 0) #4, !dbg !1212
  %43 = icmp eq i32 %42, 0, !dbg !1214
  br i1 %43, label %49, label %47, !dbg !1215

44:                                               ; preds = %35, %35
  %45 = tail call i32 @BtlAnim_Advance(ptr noundef %0, i32 noundef 0) #4, !dbg !1216
  %46 = icmp eq i32 %45, 0, !dbg !1218
  br i1 %46, label %49, label %47, !dbg !1219

47:                                               ; preds = %44, %41, %37
  %48 = phi i32 [ 11, %41 ], [ 15, %37 ], [ 25, %44 ]
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %48) #4, !dbg !1220
  br label %49, !dbg !1221

49:                                               ; preds = %47, %44, %41, %37, %35
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef 6, i32 noundef 6, i32 noundef 7, float noundef 0.000000e+00, float noundef 0x3FEDA12F20000000) #4, !dbg !1221
  tail call void @BtlMove_ApplyGravity(ptr noundef %0) #4, !dbg !1222
  %50 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 17) #4, !dbg !1223
  %51 = icmp eq i32 %50, 0, !dbg !1225
  br i1 %51, label %54, label %52, !dbg !1226

52:                                               ; preds = %49
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 14) #4, !dbg !1227
  br label %54, !dbg !1229

53:                                               ; preds = %2
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 51) #4, !dbg !1230
  br label %54, !dbg !1233

54:                                               ; preds = %52, %49, %31, %2, %53
  ret void, !dbg !1234
}

; Function Attrs: noimplicitfloat
declare !dbg !1235 dso_local i32 @BtlAct_IsAirMotion(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1236 dso_local i32 @BtlParam_GetRecoverKiCost(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @BtlAct_PlayAttackPart(ptr noundef %0, ptr noundef readonly captures(none) %1, i32 noundef %2, float noundef %3) local_unnamed_addr #0 !dbg !1237 {
    #dbg_value(ptr %0, !1242, !DIExpression(), !1260)
    #dbg_value(ptr %1, !1243, !DIExpression(), !1260)
    #dbg_value(i32 %2, !1244, !DIExpression(), !1260)
    #dbg_value(float %3, !1245, !DIExpression(), !1260)
  %5 = tail call ptr @BtlChar_GetObj(ptr noundef %0) #4, !dbg !1261
    #dbg_value(ptr addrspace(271) poison, !1246, !DIExpression(), !1260)
  %6 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !1262
  %7 = load i8, ptr %6, align 4, !dbg !1262
  %8 = sext i8 %7 to i32, !dbg !1263
  %9 = add nsw i32 %8, -1, !dbg !1264
  %10 = icmp slt i32 %2, %9, !dbg !1265
  br i1 %10, label %11, label %26, !dbg !1266

11:                                               ; preds = %4
  %12 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !1267
    #dbg_value(ptr addrspace(271) %12, !1246, !DIExpression(), !1260)
  %13 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !1268
  %14 = sext i32 %2 to i64, !dbg !1270
  %15 = getelementptr inbounds i16, ptr %13, i64 %14, !dbg !1270
  %16 = load i16, ptr %15, align 2, !dbg !1270
  %17 = sext i16 %16 to i32, !dbg !1270
  tail call void @BtlAnim_PlaySub(ptr noundef %0, i32 noundef %17) #4, !dbg !1271
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 3036, !dbg !1272
  %19 = load float, ptr addrspace(271) %18, align 4, !dbg !1272
  %20 = fmul float %19, 3.000000e+01, !dbg !1273
  %21 = fdiv float %20, 6.000000e+01, !dbg !1274
  %22 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !1275
  %23 = load float, ptr %22, align 4, !dbg !1275
  %24 = fdiv float %21, %23, !dbg !1276
  %25 = fadd float %3, %24, !dbg !1277
    #dbg_value(float %25, !1245, !DIExpression(), !1260)
  br label %44, !dbg !1278

26:                                               ; preds = %4
  %27 = icmp eq i32 %2, %9, !dbg !1279
  br i1 %27, label %28, label %44, !dbg !1280

28:                                               ; preds = %26
  %29 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !1281
  %30 = sext i32 %2 to i64, !dbg !1282
  %31 = getelementptr inbounds i16, ptr %29, i64 %30, !dbg !1282
  %32 = load i16, ptr %31, align 2, !dbg !1282
  %33 = sext i16 %32 to i32, !dbg !1282
  tail call void @BtlAnim_PlaySub(ptr noundef %0, i32 noundef %33) #4, !dbg !1283
  %34 = tail call i32 @BtlObjAnim_QueryEvent(ptr noundef %5, i64 noundef 1, i32 noundef 1, i32 noundef 0) #4, !dbg !1284
    #dbg_value(i32 %34, !1256, !DIExpression(), !1285)
  %35 = tail call i32 @BtlObjAnim_QueryEvent(ptr noundef %5, i64 noundef 2, i32 noundef 1, i32 noundef 0) #4, !dbg !1286
  %36 = add nsw i32 %35, %34, !dbg !1287
    #dbg_value(i32 %36, !1256, !DIExpression(), !1285)
  %37 = sitofp i32 %36 to float, !dbg !1288
  %38 = fmul float %37, 5.000000e-01, !dbg !1289
  %39 = fmul float %38, 3.000000e+01, !dbg !1290
  %40 = fdiv float %39, 6.000000e+01, !dbg !1291
  %41 = fadd float %3, %40, !dbg !1292
    #dbg_value(float %41, !1245, !DIExpression(), !1260)
  %42 = fadd float %41, 5.000000e-01, !dbg !1293
  %43 = tail call float @Port_floorf(float noundef %42) #4, !dbg !1294
    #dbg_value(float %43, !1245, !DIExpression(), !1260)
  br label %44, !dbg !1295

44:                                               ; preds = %26, %28, %11
  %45 = phi float [ %25, %11 ], [ %43, %28 ], [ %3, %26 ]
    #dbg_value(float %45, !1245, !DIExpression(), !1260)
  ret float %45, !dbg !1296
}

; Function Attrs: noimplicitfloat
declare !dbg !1297 dso_local ptr @BtlChar_GetObj(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1301 dso_local void @BtlAnim_PlaySub(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1302 dso_local i32 @BtlObjAnim_QueryEvent(ptr noundef, i64 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1305 dso_local float @Port_floorf(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAct_VanishAttackHandler(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !1306 {
    #dbg_value(ptr %0, !1308, !DIExpression(), !1320)
    #dbg_value(i32 %1, !1309, !DIExpression(), !1320)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 988, !dbg !1321
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !1322
    #dbg_value(ptr addrspace(271) %4, !1310, !DIExpression(), !1320)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 984, !dbg !1323
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !1324
    #dbg_value(ptr addrspace(271) %6, !1311, !DIExpression(), !1320)
  switch i32 %1, label %34 [
    i32 0, label %7
    i32 1, label %8
    i32 3, label %33
  ], !dbg !1325

7:                                                ; preds = %2
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 12) #4, !dbg !1327
  tail call void @BtlCharSnd_PlayCommon(ptr noundef %0, i32 noundef 32) #4, !dbg !1329
  tail call void @BtlChar_SetSmallVibration(ptr noundef %0, float noundef 0x3FC9999980000000) #4, !dbg !1330
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 14) #4, !dbg !1331
  br label %34, !dbg !1332

8:                                                ; preds = %2
  %9 = tail call i32 @BtlAnim_AdvanceThen(ptr noundef %0, i32 noundef 38, float noundef 0x3FC3333320000000, i32 noundef 0) #4, !dbg !1333
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 3356, !dbg !1334
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 2404, !dbg !1335
  %12 = load i32, ptr %11, align 4, !dbg !1335
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 3380, !dbg !1336
  %14 = load float, ptr %13, align 4, !dbg !1336
  %15 = tail call float @BtlAct_PlayAttackPart(ptr noundef %0, ptr noundef nonnull %10, i32 noundef %12, float noundef %14) #6, !dbg !1337
  store float %15, ptr %13, align 4, !dbg !1338
  %16 = load i32, ptr addrspace(271) %6, align 4, !dbg !1339
  switch i32 %16, label %34 [
    i32 0, label %17
    i32 1, label %27
  ], !dbg !1340

17:                                               ; preds = %8
  %18 = load i32, ptr addrspace(271) %4, align 4, !dbg !1341
  %19 = add nsw i32 %18, 1, !dbg !1343
  store i32 %19, ptr addrspace(271) %4, align 4, !dbg !1344
  %20 = icmp sgt i32 %18, 2, !dbg !1345
  br i1 %20, label %21, label %34, !dbg !1346

21:                                               ; preds = %17
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 11) #4, !dbg !1347
  %22 = load i32, ptr addrspace(271) %4, align 4, !dbg !1349
  %23 = icmp sgt i32 %22, 5, !dbg !1351
  br i1 %23, label %24, label %34, !dbg !1352

24:                                               ; preds = %21
  store i32 0, ptr addrspace(271) %4, align 4, !dbg !1353
  %25 = load i32, ptr addrspace(271) %6, align 4, !dbg !1355
  %26 = add nsw i32 %25, 1, !dbg !1356
  store i32 %26, ptr addrspace(271) %6, align 4, !dbg !1357
  br label %34, !dbg !1358

27:                                               ; preds = %8
  tail call void @BtlMove_SnapToOpponent(ptr noundef nonnull %0) #4, !dbg !1359
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 11) #4, !dbg !1360
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 204) #4, !dbg !1361
  %28 = tail call i32 @BtlAct_HasQueued(ptr noundef nonnull %0) #4, !dbg !1362
  %29 = icmp eq i32 %28, 0, !dbg !1363
  br i1 %29, label %32, label %30, !dbg !1364

30:                                               ; preds = %27
  %31 = tail call i32 @BtlAct_GetQueued(ptr noundef nonnull %0) #4, !dbg !1365
    #dbg_value(i32 %31, !1312, !DIExpression(), !1366)
    #dbg_value(ptr %0, !1319, !DIExpression(), !1366)
  tail call void @BtlAct_Request(ptr noundef nonnull %0, i32 noundef %31) #4, !dbg !1367
  br label %34, !dbg !1368

32:                                               ; preds = %27
  tail call void @BtlAct_Request(ptr noundef nonnull %0, i32 noundef 11) #4, !dbg !1369
  br label %34

33:                                               ; preds = %2
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 221) #4, !dbg !1371
  br label %34, !dbg !1374

34:                                               ; preds = %17, %30, %32, %21, %24, %8, %7, %2, %33
  ret void, !dbg !1375
}

; Function Attrs: noimplicitfloat
declare !dbg !1376 dso_local void @BtlMove_SnapToOpponent(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAct_VanishAttackQuickHandler(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !1377 {
    #dbg_value(ptr %0, !1379, !DIExpression(), !1390)
    #dbg_value(i32 %1, !1380, !DIExpression(), !1390)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 984, !dbg !1391
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !1392
    #dbg_value(ptr addrspace(271) %4, !1381, !DIExpression(), !1390)
  switch i32 %1, label %25 [
    i32 0, label %5
    i32 1, label %6
    i32 3, label %24
  ], !dbg !1393

5:                                                ; preds = %2
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 12) #4, !dbg !1395
  tail call void @BtlCharSnd_PlayCommon(ptr noundef %0, i32 noundef 32) #4, !dbg !1397
  tail call void @BtlChar_SetSmallVibration(ptr noundef %0, float noundef 0x3FC9999980000000) #4, !dbg !1398
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 14) #4, !dbg !1399
  br label %25, !dbg !1400

6:                                                ; preds = %2
  %7 = tail call i32 @BtlAnim_AdvanceThen(ptr noundef %0, i32 noundef 38, float noundef 0x3FC3333320000000, i32 noundef 0) #4, !dbg !1401
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 3356, !dbg !1402
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 2404, !dbg !1403
  %10 = load i32, ptr %9, align 4, !dbg !1403
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 3380, !dbg !1404
  %12 = load float, ptr %11, align 4, !dbg !1404
  %13 = tail call float @BtlAct_PlayAttackPart(ptr noundef %0, ptr noundef nonnull %8, i32 noundef %10, float noundef %12) #6, !dbg !1405
  store float %13, ptr %11, align 4, !dbg !1406
  %14 = load i32, ptr addrspace(271) %4, align 4, !dbg !1407
  switch i32 %14, label %25 [
    i32 0, label %15
    i32 1, label %18
  ], !dbg !1408

15:                                               ; preds = %6
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 11) #4, !dbg !1409
  %16 = load i32, ptr addrspace(271) %4, align 4, !dbg !1410
  %17 = add nsw i32 %16, 1, !dbg !1411
  store i32 %17, ptr addrspace(271) %4, align 4, !dbg !1412
  br label %25, !dbg !1413

18:                                               ; preds = %6
  tail call void @BtlMove_SnapToOpponent(ptr noundef nonnull %0) #4, !dbg !1414
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 11) #4, !dbg !1415
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 204) #4, !dbg !1416
  %19 = tail call i32 @BtlAct_HasQueued(ptr noundef nonnull %0) #4, !dbg !1417
  %20 = icmp eq i32 %19, 0, !dbg !1418
  br i1 %20, label %23, label %21, !dbg !1419

21:                                               ; preds = %18
  %22 = tail call i32 @BtlAct_GetQueued(ptr noundef nonnull %0) #4, !dbg !1420
    #dbg_value(i32 %22, !1382, !DIExpression(), !1421)
    #dbg_value(ptr %0, !1389, !DIExpression(), !1421)
  tail call void @BtlAct_Request(ptr noundef nonnull %0, i32 noundef %22) #4, !dbg !1422
  br label %25, !dbg !1423

23:                                               ; preds = %18
  tail call void @BtlAct_Request(ptr noundef nonnull %0, i32 noundef 11) #4, !dbg !1424
  br label %25

24:                                               ; preds = %2
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 221) #4, !dbg !1426
  br label %25, !dbg !1429

25:                                               ; preds = %21, %23, %6, %15, %5, %2, %24
  ret void, !dbg !1430
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAct_WarpBehindAttackHandler(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !1431 {
    #dbg_value(ptr %0, !1433, !DIExpression(), !1442)
    #dbg_value(i32 %1, !1434, !DIExpression(), !1442)
  switch i32 %1, label %18 [
    i32 1, label %3
    i32 3, label %17
  ], !dbg !1443

3:                                                ; preds = %2
  %4 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #4, !dbg !1444
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 152, !dbg !1445
  store float 0.000000e+00, ptr %5, align 4, !dbg !1446
  %6 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #4, !dbg !1447
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 156, !dbg !1448
  store float 0.000000e+00, ptr %7, align 4, !dbg !1449
  %8 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 186) #4, !dbg !1450
  %9 = icmp eq i32 %8, 0, !dbg !1452
  br i1 %9, label %10, label %11, !dbg !1453

10:                                               ; preds = %3
  tail call void @BtlMove_WarpBehindOpponent(ptr noundef %0, float noundef 0.000000e+00) #4, !dbg !1454
  tail call void @BtlMove_TurnYaw(ptr noundef %0, i32 noundef 2, float noundef 0x400921FB40000000) #4, !dbg !1456
  tail call void @BtlMove_TurnPitch(ptr noundef %0, i32 noundef 1, float noundef 0x400921FB40000000) #4, !dbg !1457
  tail call void @BtlMove_TurnModelYaw(ptr noundef %0, float noundef 0x400921FB40000000, float noundef 1.000000e+00) #4, !dbg !1458
  tail call void @BtlMove_SetDirection(ptr noundef %0, i32 noundef 3) #4, !dbg !1459
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 63) #4, !dbg !1460
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 11) #4, !dbg !1461
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 204) #4, !dbg !1462
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 36) #4, !dbg !1463
  br label %11, !dbg !1464

11:                                               ; preds = %10, %3
  %12 = tail call i32 @BtlAct_HasQueued(ptr noundef %0) #4, !dbg !1465
  %13 = icmp eq i32 %12, 0, !dbg !1466
  br i1 %13, label %16, label %14, !dbg !1467

14:                                               ; preds = %11
  %15 = tail call i32 @BtlAct_GetQueued(ptr noundef %0) #4, !dbg !1468
    #dbg_value(i32 %15, !1435, !DIExpression(), !1469)
    #dbg_value(ptr %0, !1441, !DIExpression(), !1469)
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %15) #4, !dbg !1470
  br label %18, !dbg !1471

16:                                               ; preds = %11
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 11) #4, !dbg !1472
  br label %18

17:                                               ; preds = %2
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 221) #4, !dbg !1474
  br label %18, !dbg !1477

18:                                               ; preds = %16, %14, %2, %17
  ret void, !dbg !1478
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAct_WarpAheadAttackHandler(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !1479 {
    #dbg_value(ptr %0, !1481, !DIExpression(), !1490)
    #dbg_value(i32 %1, !1482, !DIExpression(), !1490)
  switch i32 %1, label %20 [
    i32 1, label %3
    i32 3, label %19
  ], !dbg !1491

3:                                                ; preds = %2
  %4 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #4, !dbg !1492
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 152, !dbg !1493
  store float 0.000000e+00, ptr %5, align 4, !dbg !1494
  %6 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #4, !dbg !1495
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 156, !dbg !1496
  store float 0.000000e+00, ptr %7, align 4, !dbg !1497
  %8 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 186) #4, !dbg !1498
  %9 = icmp eq i32 %8, 0, !dbg !1500
  br i1 %9, label %10, label %13, !dbg !1501

10:                                               ; preds = %3
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 3380, !dbg !1502
  %12 = load float, ptr %11, align 4, !dbg !1502
  tail call void @BtlMove_WarpAheadOfOpponent(ptr noundef %0, float noundef %12) #4, !dbg !1504
  tail call void @BtlMove_TurnYaw(ptr noundef %0, i32 noundef 2, float noundef 0x400921FB40000000) #4, !dbg !1505
  tail call void @BtlMove_TurnPitch(ptr noundef %0, i32 noundef 1, float noundef 0x400921FB40000000) #4, !dbg !1506
  tail call void @BtlMove_TurnModelYaw(ptr noundef %0, float noundef 0x400921FB40000000, float noundef 1.000000e+00) #4, !dbg !1507
  tail call void @BtlMove_SetDirection(ptr noundef %0, i32 noundef 3) #4, !dbg !1508
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 63) #4, !dbg !1509
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 11) #4, !dbg !1510
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 204) #4, !dbg !1511
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 36) #4, !dbg !1512
  br label %13, !dbg !1513

13:                                               ; preds = %10, %3
  %14 = tail call i32 @BtlAct_HasQueued(ptr noundef %0) #4, !dbg !1514
  %15 = icmp eq i32 %14, 0, !dbg !1515
  br i1 %15, label %18, label %16, !dbg !1516

16:                                               ; preds = %13
  %17 = tail call i32 @BtlAct_GetQueued(ptr noundef %0) #4, !dbg !1517
    #dbg_value(i32 %17, !1483, !DIExpression(), !1518)
    #dbg_value(ptr %0, !1489, !DIExpression(), !1518)
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %17) #4, !dbg !1519
  br label %20, !dbg !1520

18:                                               ; preds = %13
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 11) #4, !dbg !1521
  br label %20

19:                                               ; preds = %2
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 221) #4, !dbg !1523
  br label %20, !dbg !1526

20:                                               ; preds = %18, %16, %2, %19
  ret void, !dbg !1527
}

; Function Attrs: noimplicitfloat
declare !dbg !1528 dso_local void @BtlMove_WarpAheadOfOpponent(ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_SlideToAttackHandler(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !1529 {
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !1554
    #dbg_assign(i1 poison, !1533, !DIExpression(), !1554, ptr %3, !DIExpression(), !1555)
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !1556
    #dbg_assign(i1 poison, !1534, !DIExpression(), !1556, ptr %4, !DIExpression(), !1555)
    #dbg_value(ptr %0, !1531, !DIExpression(), !1555)
    #dbg_value(i32 %1, !1532, !DIExpression(), !1555)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #5, !dbg !1557
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #5, !dbg !1558
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 1024, !dbg !1559
    #dbg_value(ptr addrspace(271) poison, !1535, !DIExpression(), !1555)
    #dbg_value(ptr addrspace(271) poison, !1536, !DIExpression(), !1555)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 1040, !dbg !1560
    #dbg_value(ptr addrspace(271) poison, !1537, !DIExpression(), !1555)
  %7 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #4, !dbg !1561
    #dbg_value(ptr addrspace(271) poison, !1538, !DIExpression(), !1555)
  switch i32 %1, label %38 [
    i32 0, label %8
    i32 1, label %20
    i32 3, label %37
  ], !dbg !1562

8:                                                ; preds = %2
    #dbg_value(float 0.000000e+00, !1539, !DIExpression(), !1563)
    #dbg_value(float 0.000000e+00, !1542, !DIExpression(), !1563)
    #dbg_value(float 0.000000e+00, !1543, !DIExpression(), !1563)
    #dbg_value(i32 4, !1544, !DIExpression(), !1563)
  %9 = tail call i32 @BtlAct_GetCurrent(ptr noundef %0) #4, !dbg !1564
  switch i32 %9, label %12 [
    i32 47, label %10
    i32 48, label %11
  ], !dbg !1565

10:                                               ; preds = %8
    #dbg_value(float 0xBFE38C3520000000, !1542, !DIExpression(), !1563)
    #dbg_value(float 1.100000e+01, !1539, !DIExpression(), !1563)
    #dbg_value(float 1.000000e+00, !1543, !DIExpression(), !1563)
    #dbg_value(i32 4, !1544, !DIExpression(), !1563)
  br label %12, !dbg !1566

11:                                               ; preds = %8
    #dbg_value(float 0xBFF38C3520000000, !1542, !DIExpression(), !1563)
    #dbg_value(float 8.000000e+00, !1539, !DIExpression(), !1563)
  br label %12, !dbg !1568

12:                                               ; preds = %8, %11, %10
  %13 = phi float [ 0.000000e+00, %8 ], [ 1.000000e+00, %10 ], [ 0.000000e+00, %11 ], !dbg !1563
  %14 = phi float [ 0.000000e+00, %8 ], [ 0xBFE38C3520000000, %10 ], [ 0xBFF38C3520000000, %11 ], !dbg !1563
  %15 = phi float [ 0.000000e+00, %8 ], [ 1.100000e+01, %10 ], [ 8.000000e+00, %11 ], !dbg !1563
    #dbg_value(float %15, !1539, !DIExpression(), !1563)
    #dbg_value(float %14, !1542, !DIExpression(), !1563)
    #dbg_value(i32 4, !1544, !DIExpression(), !1563)
    #dbg_value(float %13, !1543, !DIExpression(), !1563)
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 3384, !dbg !1569
  %17 = load float, ptr %16, align 4, !dbg !1569
  %18 = fadd float %15, 4.000000e+00, !dbg !1570
  %19 = fadd float %13, %18, !dbg !1571
  call void @BtlMove_CalcApproachPoint(ptr noundef %0, ptr noundef nonnull %3, ptr noundef nonnull %4, float noundef %17, float noundef %14, float noundef %15, float noundef %19) #4, !dbg !1572
  call void @Vec4_Sub(ptr noundef nonnull %5, ptr noundef nonnull %3, ptr noundef %7) #4, !dbg !1573
  call void @Vec4_Scale(ptr noundef nonnull %5, ptr noundef nonnull %5, float noundef 2.500000e-01) #4, !dbg !1574
  call void @Vec4_Copy(ptr noundef nonnull %6, ptr noundef nonnull %4) #4, !dbg !1575
  br label %38, !dbg !1576

20:                                               ; preds = %2
  %21 = addrspacecast ptr %7 to ptr addrspace(271), !dbg !1577
    #dbg_value(ptr addrspace(271) %21, !1538, !DIExpression(), !1555)
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 984, !dbg !1578
  %23 = addrspacecast ptr %22 to ptr addrspace(271), !dbg !1579
    #dbg_value(ptr addrspace(271) %23, !1536, !DIExpression(), !1555)
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 152, !dbg !1580
  store float 0.000000e+00, ptr addrspace(271) %24, align 4, !dbg !1581
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 156, !dbg !1582
  store float 0.000000e+00, ptr addrspace(271) %25, align 4, !dbg !1583
  tail call void @Vec4_Add(ptr noundef %7, ptr noundef %7, ptr noundef nonnull %5) #4, !dbg !1584
  %26 = load i32, ptr addrspace(271) %23, align 4, !dbg !1585
  %27 = add nsw i32 %26, 1, !dbg !1586
  store i32 %27, ptr addrspace(271) %23, align 4, !dbg !1587
  %28 = icmp eq i32 %27, 4, !dbg !1588
  br i1 %28, label %29, label %36, !dbg !1589

29:                                               ; preds = %20
  %30 = tail call i32 @BtlAct_HasQueued(ptr noundef nonnull %0) #4, !dbg !1590
  %31 = icmp eq i32 %30, 0, !dbg !1591
  br i1 %31, label %34, label %32, !dbg !1592

32:                                               ; preds = %29
  %33 = tail call i32 @BtlAct_GetQueued(ptr noundef nonnull %0) #4, !dbg !1593
    #dbg_value(i32 %33, !1545, !DIExpression(), !1594)
    #dbg_value(ptr %0, !1553, !DIExpression(), !1594)
  br label %34, !dbg !1595

34:                                               ; preds = %29, %32
  %35 = phi i32 [ %33, %32 ], [ 11, %29 ]
  tail call void @BtlAct_Request(ptr noundef nonnull %0, i32 noundef %35) #4, !dbg !1596
  br label %36, !dbg !1597

36:                                               ; preds = %34, %20
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 63) #4, !dbg !1597
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 11) #4, !dbg !1598
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 204) #4, !dbg !1599
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 36) #4, !dbg !1600
  br label %38, !dbg !1601

37:                                               ; preds = %2
  tail call void @BtlMove_TurnToPoint(ptr noundef %0, ptr noundef nonnull %6, float noundef 0x400921FB40000000, float noundef 0x400921FB40000000) #4, !dbg !1603
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 221) #4, !dbg !1605
  br label %38, !dbg !1606

38:                                               ; preds = %36, %12, %2, %37
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #5, !dbg !1607
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #5, !dbg !1607
  ret i32 undef, !dbg !1608
}

; Function Attrs: noimplicitfloat
declare !dbg !1609 dso_local void @BtlMove_CalcApproachPoint(ptr noundef, ptr noundef, ptr noundef, float noundef, float noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1612 dso_local void @Vec4_Sub(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1613 dso_local void @Vec4_Scale(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1616 dso_local void @Vec4_Copy(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1617 dso_local void @BtlMove_TurnToPoint(ptr noundef, ptr noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAct_RushToAttackHandler(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !1620 {
    #dbg_value(ptr %0, !1622, !DIExpression(), !1646)
    #dbg_value(i32 %1, !1623, !DIExpression(), !1646)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 1000, !dbg !1647
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !1648
    #dbg_value(ptr addrspace(271) %4, !1624, !DIExpression(), !1646)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 984, !dbg !1649
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !1650
    #dbg_value(ptr addrspace(271) %6, !1625, !DIExpression(), !1646)
  switch i32 %1, label %65 [
    i32 0, label %7
    i32 1, label %9
    i32 2, label %30
    i32 3, label %64
  ], !dbg !1651

7:                                                ; preds = %2
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef 13, float noundef 0x3FC3333320000000) #4, !dbg !1652
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 14) #4, !dbg !1653
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 209) #4, !dbg !1654
  %8 = tail call i32 @BtlParam_GetDashSound(ptr noundef %0) #4, !dbg !1655
    #dbg_value(i32 %8, !1630, !DIExpression(), !1656)
    #dbg_value(ptr %0, !1634, !DIExpression(), !1656)
  tail call void @BtlCharSnd_PlayCommon(ptr noundef %0, i32 noundef %8) #4, !dbg !1657
  tail call void @BtlChar_SetVibration(ptr noundef %0, float noundef 0x3FE9999980000000, float noundef 0x3FC9999980000000) #4, !dbg !1658
  br label %65, !dbg !1659

9:                                                ; preds = %2
    #dbg_value(float 0.000000e+00, !1628, !DIExpression(), !1646)
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 3356, !dbg !1661
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 2404, !dbg !1663
  %12 = load i32, ptr %11, align 4, !dbg !1663
  %13 = load float, ptr addrspace(271) %4, align 4, !dbg !1664
  %14 = tail call float @BtlAct_PlayAttackPart(ptr noundef %0, ptr noundef nonnull %10, i32 noundef %12, float noundef %13) #6, !dbg !1665
  store float %14, ptr addrspace(271) %4, align 4, !dbg !1666
    #dbg_value(float 0x3FEDA12F20000000, !1629, !DIExpression(), !1646)
  %15 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #4, !dbg !1667
  switch i32 %15, label %27 [
    i32 13, label %16
    i32 14, label %23
  ], !dbg !1668

16:                                               ; preds = %9
  tail call void @BtlAnim_AdvanceLoop(ptr noundef nonnull %0, i32 noundef 0) #4, !dbg !1669
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 3384, !dbg !1671
  %18 = load float, ptr %17, align 4, !dbg !1672
    #dbg_value(float %18, !1628, !DIExpression(), !1646)
    #dbg_value(float 1.000000e+04, !1629, !DIExpression(), !1646)
  tail call void @BtlChar_SetFxBit(ptr noundef nonnull %0, i32 noundef 4) #4, !dbg !1673
  %19 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 15) #4, !dbg !1674
  %20 = icmp eq i32 %19, 0, !dbg !1676
  br i1 %20, label %22, label %21, !dbg !1677

21:                                               ; preds = %16
  tail call void @BtlChar_SetFxBit(ptr noundef nonnull %0, i32 noundef 48) #4, !dbg !1678
  br label %22, !dbg !1680

22:                                               ; preds = %21, %16
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 9) #4, !dbg !1681
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 80) #4, !dbg !1682
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 81) #4, !dbg !1683
  tail call void @BtlChar_SetFxBit(ptr noundef nonnull %0, i32 noundef 9) #4, !dbg !1684
  br label %27, !dbg !1685

23:                                               ; preds = %9
  %24 = tail call i32 @BtlAnim_Advance(ptr noundef nonnull %0, i32 noundef 0) #4, !dbg !1686
  %25 = icmp eq i32 %24, 0, !dbg !1688
  br i1 %25, label %27, label %26, !dbg !1689

26:                                               ; preds = %23
  tail call void @BtlAct_Request(ptr noundef nonnull %0, i32 noundef 11) #4, !dbg !1690
  br label %27, !dbg !1692

27:                                               ; preds = %23, %26, %9, %22
  %28 = phi float [ 0x3FEDA12F20000000, %9 ], [ 1.000000e+04, %22 ], [ 0x3FEDA12F20000000, %26 ], [ 0x3FEDA12F20000000, %23 ], !dbg !1693
  %29 = phi float [ 0.000000e+00, %9 ], [ %18, %22 ], [ 0.000000e+00, %26 ], [ 0.000000e+00, %23 ], !dbg !1693
    #dbg_value(float %29, !1628, !DIExpression(), !1646)
    #dbg_value(float %28, !1629, !DIExpression(), !1646)
  tail call void @BtlMove_Step(ptr noundef nonnull %0, i32 noundef 2, i32 noundef 1, i32 noundef 3, float noundef %29, float noundef %28) #4, !dbg !1694
  tail call void @BtlMove_ApplyGravity(ptr noundef nonnull %0) #4, !dbg !1695
  br label %65, !dbg !1696

30:                                               ; preds = %2
  %31 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #4, !dbg !1697
  %32 = icmp eq i32 %31, 13, !dbg !1698
  br i1 %32, label %33, label %65, !dbg !1699

33:                                               ; preds = %30
    #dbg_value(i32 0, !1626, !DIExpression(), !1646)
    #dbg_value(i32 0, !1627, !DIExpression(), !1646)
  %34 = tail call float @BtlOpp_GetClosingTime(ptr noundef %0) #4, !dbg !1700
  %35 = load float, ptr addrspace(271) %4, align 4, !dbg !1702
  %36 = fcmp olt float %34, %35, !dbg !1703
    #dbg_value(i1 %36, !1626, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1646)
  %37 = tail call i32 @BtlMove_IsBlockedByOpponent(ptr noundef %0) #4, !dbg !1704
  %38 = icmp ne i32 %37, 0, !dbg !1706
    #dbg_value(i1 poison, !1626, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1646)
  %39 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #4, !dbg !1707
  %40 = getelementptr inbounds nuw i8, ptr %39, i64 64, !dbg !1709
  %41 = tail call float @Vec3_Length(ptr noundef nonnull %40) #4, !dbg !1710
  %42 = fcmp olt float %41, 0x3FEDA12F20000000, !dbg !1711
  br i1 %42, label %43, label %47, !dbg !1712

43:                                               ; preds = %33
  %44 = load i32, ptr addrspace(271) %6, align 4, !dbg !1713
  %45 = add nsw i32 %44, 1, !dbg !1716
  %46 = icmp sgt i32 %44, 6, !dbg !1717
  br label %47, !dbg !1718

47:                                               ; preds = %33, %43
  %48 = phi i32 [ %45, %43 ], [ 0, %33 ], !dbg !1719
  %49 = phi i1 [ %46, %43 ], [ false, %33 ], !dbg !1720
  store i32 %48, ptr addrspace(271) %6, align 4, !dbg !1719
    #dbg_value(i32 poison, !1627, !DIExpression(), !1646)
  %50 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 5) #4, !dbg !1721
  %51 = icmp eq i32 %50, 0, !dbg !1723
  %52 = select i1 %51, i1 true, i1 %38, !dbg !1724
  %53 = select i1 %52, i1 true, i1 %36, !dbg !1724
    #dbg_value(i1 %53, !1626, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1646)
  %54 = or i1 %49, %53, !dbg !1725
  br i1 %54, label %55, label %65, !dbg !1725

55:                                               ; preds = %47
  %56 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #4, !dbg !1726
  %57 = getelementptr inbounds nuw i8, ptr %56, i64 152, !dbg !1727
  store float 0.000000e+00, ptr %57, align 4, !dbg !1728
  %58 = tail call i32 @BtlAct_HasQueued(ptr noundef %0) #4, !dbg !1729
  %59 = icmp eq i32 %58, 0, !dbg !1730
  %60 = or i1 %49, %59, !dbg !1731
  br i1 %60, label %63, label %61, !dbg !1731

61:                                               ; preds = %55
  %62 = tail call i32 @BtlAct_GetQueued(ptr noundef %0) #4, !dbg !1732
    #dbg_value(i32 %62, !1635, !DIExpression(), !1733)
    #dbg_value(ptr %0, !1645, !DIExpression(), !1733)
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %62) #4, !dbg !1734
  br label %65, !dbg !1735

63:                                               ; preds = %55
  tail call void @BtlAnim_Request(ptr noundef %0, i32 noundef 14, float noundef 0.000000e+00) #4, !dbg !1736
  br label %65

64:                                               ; preds = %2
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 221) #4, !dbg !1738
  br label %65, !dbg !1741

65:                                               ; preds = %47, %63, %61, %30, %27, %7, %2, %64
  ret void, !dbg !1742
}

; Function Attrs: noimplicitfloat
declare !dbg !1743 dso_local float @BtlOpp_GetClosingTime(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAct_HopBackAttackHandler(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !1744 {
    #dbg_value(ptr %0, !1746, !DIExpression(), !1758)
    #dbg_value(i32 %1, !1747, !DIExpression(), !1758)
  switch i32 %1, label %18 [
    i32 0, label %3
    i32 1, label %4
    i32 3, label %17
  ], !dbg !1759

3:                                                ; preds = %2
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef 40, float noundef 0x3FC3333320000000) #4, !dbg !1761
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 14) #4, !dbg !1763
  tail call void @BtlCharSnd_PlayCommon(ptr noundef %0, i32 noundef 31) #4, !dbg !1764
  br label %18, !dbg !1765

4:                                                ; preds = %2
  %5 = tail call float @BtlMoveParam_GetSpeed(ptr noundef %0, i32 noundef 11) #4, !dbg !1766
    #dbg_value(float %5, !1748, !DIExpression(), !1767)
  %6 = tail call i32 @BtlAnim_Advance(ptr noundef %0, i32 noundef 0) #4, !dbg !1768
  %7 = tail call float @BtlAnim_GetProgress(ptr noundef %0) #4, !dbg !1769
  %8 = fcmp ogt float %7, 5.000000e-01, !dbg !1770
  br i1 %8, label %9, label %16, !dbg !1771

9:                                                ; preds = %4
  %10 = tail call i32 @BtlAct_HasQueued(ptr noundef %0) #4, !dbg !1772
  %11 = icmp eq i32 %10, 0, !dbg !1773
  br i1 %11, label %14, label %12, !dbg !1774

12:                                               ; preds = %9
  %13 = tail call i32 @BtlAct_GetQueued(ptr noundef %0) #4, !dbg !1775
    #dbg_value(i32 %13, !1751, !DIExpression(), !1776)
    #dbg_value(ptr %0, !1757, !DIExpression(), !1776)
  br label %14, !dbg !1777

14:                                               ; preds = %9, %12
  %15 = phi i32 [ %13, %12 ], [ 11, %9 ]
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %15) #4, !dbg !1778
  br label %16, !dbg !1779

16:                                               ; preds = %14, %4
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef 2, i32 noundef 5, i32 noundef 4, float noundef %5, float noundef 0x3FEDA12F20000000) #4, !dbg !1779
  tail call void @BtlMove_ApplyGravity(ptr noundef %0) #4, !dbg !1780
  br label %18, !dbg !1781

17:                                               ; preds = %2
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 221) #4, !dbg !1783
  br label %18, !dbg !1785

18:                                               ; preds = %16, %3, %2, %17
  ret void, !dbg !1786
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_CircleDashHandler(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !1787 {
    #dbg_value(ptr %0, !1789, !DIExpression(), !1840)
    #dbg_value(i32 %1, !1790, !DIExpression(), !1840)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 976, !dbg !1841
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 984, !dbg !1842
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !1843
    #dbg_value(ptr addrspace(271) %5, !1791, !DIExpression(), !1840)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 1000, !dbg !1844
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !1845
    #dbg_value(ptr addrspace(271) %7, !1792, !DIExpression(), !1840)
  switch i32 %1, label %137 [
    i32 0, label %8
    i32 1, label %23
    i32 2, label %65
  ], !dbg !1846

8:                                                ; preds = %2
  %9 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #4, !dbg !1847
  %10 = addrspacecast ptr %9 to ptr addrspace(271), !dbg !1848
    #dbg_value(ptr addrspace(271) %10, !1796, !DIExpression(), !1849)
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef 45, float noundef 0x3FC3333320000000) #4, !dbg !1850
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 14) #4, !dbg !1851
  tail call void @BtlChar_PlayVoice(ptr noundef %0, i32 noundef 5) #4, !dbg !1852
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 6) #4, !dbg !1853
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 152, !dbg !1854
  store float 0.000000e+00, ptr addrspace(271) %11, align 4, !dbg !1855
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 156, !dbg !1856
  store float 0.000000e+00, ptr addrspace(271) %12, align 4, !dbg !1857
  %13 = tail call float @BtlOpp_GetYawFromItsFacing(ptr noundef %0) #4, !dbg !1858
  %14 = fcmp ogt float %13, 0.000000e+00, !dbg !1860
  br i1 %14, label %15, label %18, !dbg !1861

15:                                               ; preds = %8
  %16 = load i32, ptr %3, align 4, !dbg !1862
  %17 = or i32 %16, 1, !dbg !1864
  store i32 %17, ptr %3, align 4, !dbg !1865
  br label %18, !dbg !1866

18:                                               ; preds = %15, %8
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 20, !dbg !1867
  %20 = load float, ptr addrspace(271) %19, align 4, !dbg !1867
  %21 = fadd float %20, 0x400921FB40000000, !dbg !1868
  %22 = tail call float @BtlUtil_WrapAngle(float noundef %21) #4, !dbg !1869
  store float %22, ptr addrspace(271) %7, align 4, !dbg !1870
  br label %137, !dbg !1871

23:                                               ; preds = %2
    #dbg_value(i32 0, !1793, !DIExpression(), !1840)
    #dbg_value(float 0.000000e+00, !1794, !DIExpression(), !1840)
  %24 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #4, !dbg !1872
  switch i32 %24, label %53 [
    i32 45, label %25
    i32 25, label %27
    i32 26, label %32
  ], !dbg !1873

25:                                               ; preds = %23
  %26 = tail call i32 @BtlAnim_AdvanceThen(ptr noundef %0, i32 noundef 25, float noundef 0x3FC3333320000000, i32 noundef 0) #4, !dbg !1874
    #dbg_value(float 1.000000e+00, !1794, !DIExpression(), !1840)
  br label %53, !dbg !1875

27:                                               ; preds = %23
  tail call void @BtlAnim_AdvanceLoop(ptr noundef %0, i32 noundef 0) #4, !dbg !1876
    #dbg_value(float 1.000000e+00, !1794, !DIExpression(), !1840)
    #dbg_value(i32 1, !1793, !DIExpression(), !1840)
  %28 = tail call i32 @BtlAnim_IsNew(ptr noundef %0) #4, !dbg !1877
  %29 = icmp eq i32 %28, 0, !dbg !1878
  br i1 %29, label %39, label %30, !dbg !1879

30:                                               ; preds = %27
  %31 = tail call i32 @BtlParam_GetDashSound(ptr noundef %0) #4, !dbg !1880
    #dbg_value(i32 %31, !1799, !DIExpression(), !1881)
    #dbg_value(ptr %0, !1806, !DIExpression(), !1881)
  tail call void @BtlCharSnd_PlayCommon(ptr noundef %0, i32 noundef %31) #4, !dbg !1882
  tail call void @BtlChar_Vibrate(ptr noundef %0, float noundef 1.000000e+00, float noundef 0x3FD3333320000000) #4, !dbg !1883
  tail call void @ChrCam_RequestCut(ptr noundef %0, i32 noundef 1, i32 noundef 4) #4, !dbg !1884
  br label %39, !dbg !1885

32:                                               ; preds = %23
  tail call void @BtlAnim_SetDuration(ptr noundef %0, float noundef 0x3FD3333320000000) #4, !dbg !1886
  %33 = tail call i32 @BtlAnim_Advance(ptr noundef %0, i32 noundef 0) #4, !dbg !1887
  %34 = icmp eq i32 %33, 0, !dbg !1889
  br i1 %34, label %36, label %35, !dbg !1890

35:                                               ; preds = %32
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 11) #4, !dbg !1891
  br label %36, !dbg !1893

36:                                               ; preds = %35, %32
  %37 = tail call float @BtlAnim_GetProgress(ptr noundef %0) #4, !dbg !1894
  %38 = fsub float 1.000000e+00, %37, !dbg !1895
    #dbg_value(float %38, !1794, !DIExpression(), !1840)
  br label %53, !dbg !1896

39:                                               ; preds = %30, %27
    #dbg_value(i32 poison, !1793, !DIExpression(), !1840)
    #dbg_value(float 1.000000e+00, !1794, !DIExpression(), !1840)
  %40 = tail call float @BtlMoveParam_GetSpeed(ptr noundef %0, i32 noundef 19) #4, !dbg !1897
    #dbg_value(float %40, !1795, !DIExpression(), !1840)
    #dbg_value(float %40, !1807, !DIExpression(), !1898)
  %41 = load float, ptr addrspace(271) %7, align 4, !dbg !1899
    #dbg_value(float %41, !1812, !DIExpression(), !1898)
  %42 = tail call i32 @BtlOpp_GetSeenAction(ptr noundef %0) #4, !dbg !1900
  %43 = icmp eq i32 %42, 213, !dbg !1901
  %44 = zext i1 %43 to i32, !dbg !1902
    #dbg_value(i32 %44, !1813, !DIExpression(), !1898)
  %45 = load i32, ptr %3, align 4, !dbg !1903
  %46 = and i32 %45, 1, !dbg !1904
    #dbg_value(i32 %46, !1814, !DIExpression(), !1898)
    #dbg_value(ptr %0, !1815, !DIExpression(), !1898)
  %47 = tail call i32 @BtlMove_CircleOpponent(ptr noundef %0, i32 noundef %46, i32 noundef %44, float noundef %41, float noundef %40) #4, !dbg !1905
  %48 = icmp eq i32 %47, 0, !dbg !1906
  br i1 %48, label %52, label %49, !dbg !1907

49:                                               ; preds = %39
  %50 = load i32, ptr %3, align 4, !dbg !1908
  %51 = or i32 %50, 2, !dbg !1910
  store i32 %51, ptr %3, align 4, !dbg !1911
  br label %52, !dbg !1912

52:                                               ; preds = %49, %39
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 9) #4, !dbg !1913
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 80) #4, !dbg !1914
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 81) #4, !dbg !1915
  tail call void @BtlChar_SetFxBit(ptr noundef nonnull %0, i32 noundef 4) #4, !dbg !1916
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 71) #4, !dbg !1917
  br label %59, !dbg !1918

53:                                               ; preds = %23, %25, %36
  %54 = phi float [ %38, %36 ], [ 1.000000e+00, %25 ], [ 0.000000e+00, %23 ]
    #dbg_value(i32 poison, !1793, !DIExpression(), !1840)
    #dbg_value(float %54, !1794, !DIExpression(), !1840)
  %55 = load i32, ptr %3, align 4, !dbg !1919
  %56 = and i32 %55, 2, !dbg !1921
  %57 = icmp eq i32 %56, 0, !dbg !1922
  %58 = select i1 %57, i32 6, i32 2, !dbg !1922
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef %58, i32 noundef 6, i32 noundef 7, float noundef 0.000000e+00, float noundef 0x3FEDA12F20000000) #4, !dbg !1923
  tail call void @BtlMove_ApplyGravity(ptr noundef %0) #4, !dbg !1924
  br label %59

59:                                               ; preds = %53, %52
  %60 = phi float [ %54, %53 ], [ 1.000000e+00, %52 ]
  %61 = tail call ptr @BtlChar_GetPos(ptr noundef nonnull %0) #4, !dbg !1925
  %62 = getelementptr inbounds nuw i8, ptr %61, i64 144, !dbg !1926
  %63 = load float, ptr %62, align 4, !dbg !1926
  %64 = fmul float %60, %63, !dbg !1927
    #dbg_value(float %64, !1816, !DIExpression(), !1928)
    #dbg_value(ptr %0, !1818, !DIExpression(), !1928)
  tail call void @BtlMove_SetLeanX(ptr noundef nonnull %0, float noundef %64) #4, !dbg !1929
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 137) #4, !dbg !1930
  br label %137, !dbg !1931

65:                                               ; preds = %2
    #dbg_value(i32 0, !1793, !DIExpression(), !1840)
  %66 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #4, !dbg !1932
  switch i32 %66, label %114 [
    i32 45, label %67
    i32 25, label %70
  ], !dbg !1933

67:                                               ; preds = %65
  %68 = tail call i32 @BtlMove_IsBlockedByOpponent(ptr noundef %0) #4, !dbg !1934
  %69 = icmp eq i32 %68, 0, !dbg !1936
  br i1 %69, label %114, label %110, !dbg !1937

70:                                               ; preds = %65
  %71 = tail call i32 @BtlMove_IsBlockedByOpponent(ptr noundef %0) #4, !dbg !1938
  %72 = icmp eq i32 %71, 0, !dbg !1940
  br i1 %72, label %76, label %73, !dbg !1941

73:                                               ; preds = %70
    #dbg_value(i32 1, !1793, !DIExpression(), !1840)
  %74 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #4, !dbg !1942
  %75 = getelementptr inbounds nuw i8, ptr %74, i64 152, !dbg !1944
  store float 0.000000e+00, ptr %75, align 4, !dbg !1945
  br label %76, !dbg !1946

76:                                               ; preds = %73, %70
  %77 = phi i32 [ 1, %73 ], [ 0, %70 ], !dbg !1947
    #dbg_value(i32 %77, !1793, !DIExpression(), !1840)
  %78 = load i32, ptr %3, align 4, !dbg !1948
  %79 = and i32 %78, 2, !dbg !1950
  %80 = icmp eq i32 %79, 0, !dbg !1951
  br i1 %80, label %84, label %81, !dbg !1952

81:                                               ; preds = %76
    #dbg_value(i32 1, !1793, !DIExpression(), !1840)
  %82 = tail call ptr @BtlChar_GetPos(ptr noundef nonnull %0) #4, !dbg !1953
  %83 = getelementptr inbounds nuw i8, ptr %82, i64 152, !dbg !1955
  store float 0.000000e+00, ptr %83, align 4, !dbg !1956
  br label %84, !dbg !1957

84:                                               ; preds = %81, %76
  %85 = phi i32 [ 1, %81 ], [ %77, %76 ], !dbg !1958
    #dbg_value(i32 %85, !1793, !DIExpression(), !1840)
  %86 = tail call i32 @BtlMoveParam_GetKiCost(ptr noundef nonnull %0, i32 noundef 3) #4, !dbg !1959
    #dbg_value(i32 %86, !1819, !DIExpression(), !1960)
    #dbg_value(ptr %0, !1825, !DIExpression(), !1960)
  %87 = tail call i32 @BtlMember_SpendKi(ptr noundef nonnull %0, i32 noundef %86, i32 noundef 0) #4, !dbg !1961
  %88 = icmp eq i32 %87, 0, !dbg !1962
  br i1 %88, label %94, label %89, !dbg !1963

89:                                               ; preds = %84
    #dbg_value(i32 1, !1793, !DIExpression(), !1840)
  %90 = tail call ptr @BtlChar_GetPos(ptr noundef nonnull %0) #4, !dbg !1964
  %91 = getelementptr inbounds nuw i8, ptr %90, i64 152, !dbg !1966
  %92 = load float, ptr %91, align 4, !dbg !1967
  %93 = fmul float %92, 0x3FC9999980000000, !dbg !1968
  store float %93, ptr %91, align 4, !dbg !1969
  br label %94, !dbg !1970

94:                                               ; preds = %89, %84
  %95 = phi i32 [ 1, %89 ], [ %85, %84 ], !dbg !1958
    #dbg_value(i32 %95, !1793, !DIExpression(), !1840)
  %96 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 5) #4, !dbg !1971
  %97 = icmp ne i32 %96, 0, !dbg !1973
    #dbg_value(i32 poison, !1793, !DIExpression(), !1840)
  %98 = tail call ptr @BtlChar_GetPos(ptr noundef nonnull %0) #4, !dbg !1974
  %99 = getelementptr inbounds nuw i8, ptr %98, i64 64, !dbg !1976
  %100 = tail call float @Vec3_Length(ptr noundef nonnull %99) #4, !dbg !1977
  %101 = fcmp olt float %100, 0x402284BD80000000, !dbg !1978
  br i1 %101, label %102, label %106, !dbg !1979

102:                                              ; preds = %94
  %103 = load i32, ptr addrspace(271) %5, align 4, !dbg !1980
  %104 = add nsw i32 %103, 1, !dbg !1983
  store i32 %104, ptr addrspace(271) %5, align 4, !dbg !1984
  %105 = icmp sgt i32 %103, 4, !dbg !1985
  br i1 %105, label %110, label %107, !dbg !1986

106:                                              ; preds = %94
  store i32 0, ptr addrspace(271) %5, align 4, !dbg !1987
  br label %107

107:                                              ; preds = %106, %102
    #dbg_value(i32 poison, !1793, !DIExpression(), !1840)
  %108 = icmp eq i32 %95, 0, !dbg !1989
  %109 = and i1 %108, %97, !dbg !1989
  br i1 %109, label %114, label %113, !dbg !1991

110:                                              ; preds = %102, %67
  %111 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #4, !dbg !1958
  %112 = getelementptr inbounds nuw i8, ptr %111, i64 152, !dbg !1958
  store float 0.000000e+00, ptr %112, align 4, !dbg !1958
  br label %113, !dbg !1992

113:                                              ; preds = %110, %107
  tail call void @BtlAnim_Request(ptr noundef %0, i32 noundef 26, float noundef 0x3FC3333320000000) #4, !dbg !1992
  br label %114, !dbg !1994

114:                                              ; preds = %67, %65, %113, %107
  %115 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 19) #4, !dbg !1995
  %116 = icmp eq i32 %115, 0, !dbg !1996
  br i1 %116, label %137, label %117, !dbg !1997

117:                                              ; preds = %114
    #dbg_value(float 0x3FE921FB40000000, !1795, !DIExpression(), !1840)
  %118 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #4, !dbg !1998
  %119 = icmp eq i32 %118, 26, !dbg !2000
  %120 = select i1 %119, float 0x3FF921FB40000000, float 0x3FE921FB40000000, !dbg !2001
    #dbg_value(float %120, !1795, !DIExpression(), !1840)
  %121 = tail call float @BtlOpp_GetYaw(ptr noundef %0) #4, !dbg !2002
  %122 = load float, ptr addrspace(271) %7, align 4, !dbg !2003
  %123 = fsub float %121, %122, !dbg !2004
  %124 = tail call float @BtlUtil_WrapAngle(float noundef %123) #4, !dbg !2005
  %125 = tail call float @llvm.fabs.f32(float %124), !dbg !2006
  %126 = fcmp olt float %125, %120, !dbg !2007
  br i1 %126, label %127, label %137, !dbg !2008

127:                                              ; preds = %117
  %128 = tail call i32 @BtlDecide_QueueAttack(ptr noundef %0, i32 noundef 144) #4, !dbg !2009
  %129 = icmp eq i32 %128, 0, !dbg !2010
  br i1 %129, label %132, label %130, !dbg !2011

130:                                              ; preds = %127
  %131 = tail call i32 @BtlAct_GetQueued(ptr noundef %0) #4, !dbg !2012
    #dbg_value(i32 %131, !1826, !DIExpression(), !2013)
    #dbg_value(ptr %0, !1834, !DIExpression(), !2013)
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %131) #4, !dbg !2014
  br label %132, !dbg !2015

132:                                              ; preds = %130, %127
  %133 = tail call i32 @BtlDecide_Attack(ptr noundef %0, i32 noundef 67108864) #4, !dbg !2016
  %134 = icmp eq i32 %133, 0, !dbg !2017
  br i1 %134, label %137, label %135, !dbg !2018

135:                                              ; preds = %132
  %136 = tail call i32 @BtlAct_GetQueued(ptr noundef %0) #4, !dbg !2019
    #dbg_value(i32 %136, !1835, !DIExpression(), !2020)
    #dbg_value(ptr %0, !1839, !DIExpression(), !2020)
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %136) #4, !dbg !2021
  br label %137, !dbg !2022

137:                                              ; preds = %59, %18, %2, %114, %132, %135, %117
  ret i32 undef, !dbg !2023
}

; Function Attrs: noimplicitfloat
declare !dbg !2024 dso_local float @BtlOpp_GetYawFromItsFacing(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2025 dso_local void @ChrCam_RequestCut(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2028 dso_local void @BtlAnim_SetDuration(ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2029 dso_local i32 @BtlOpp_GetSeenAction(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2030 dso_local i32 @BtlMove_CircleOpponent(ptr noundef, i32 noundef, i32 noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2033 dso_local void @BtlMove_SetLeanX(ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAct_RushDashHandler(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !2034 {
    #dbg_value(ptr %0, !2036, !DIExpression(), !2052)
    #dbg_value(i32 %1, !2037, !DIExpression(), !2052)
  %3 = tail call i32 @BtlParam_GetFlags(ptr noundef %0) #4, !dbg !2053
  %4 = lshr i32 %3, 20, !dbg !2054
  %5 = and i32 %4, 1, !dbg !2055
    #dbg_value(i32 %5, !2038, !DIExpression(), !2052)
  switch i32 %1, label %57 [
    i32 0, label %6
    i32 1, label %11
    i32 2, label %37
  ], !dbg !2056

6:                                                ; preds = %2
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef 35, float noundef 0x3FC3333320000000) #4, !dbg !2058
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 14) #4, !dbg !2060
  %7 = icmp eq i32 %5, 0, !dbg !2061
  br i1 %7, label %9, label %8, !dbg !2063

8:                                                ; preds = %6
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 14) #4, !dbg !2064
  br label %9, !dbg !2066

9:                                                ; preds = %6, %8
  %10 = phi i32 [ 32, %8 ], [ 49, %6 ]
  tail call void @BtlCharSnd_PlayCommon(ptr noundef %0, i32 noundef %10) #4, !dbg !2067
  tail call void @BtlChar_SetSmallVibration(ptr noundef %0, float noundef 0x3FC9999980000000) #4, !dbg !2068
  br label %62, !dbg !2069

11:                                               ; preds = %2
    #dbg_value(i32 2, !2039, !DIExpression(), !2070)
    #dbg_value(float 1.000000e+04, !2042, !DIExpression(), !2070)
    #dbg_value(i32 1, !2043, !DIExpression(), !2070)
  %12 = icmp eq i32 %5, 0, !dbg !2071
  br i1 %12, label %18, label %13, !dbg !2073

13:                                               ; preds = %11
    #dbg_value(float 0.000000e+00, !2044, !DIExpression(), !2070)
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 11) #4, !dbg !2074
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 66) #4, !dbg !2076
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 67) #4, !dbg !2077
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 68) #4, !dbg !2078
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 69) #4, !dbg !2079
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 70) #4, !dbg !2080
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 2404, !dbg !2081
  %15 = load i32, ptr %14, align 4, !dbg !2081
  %16 = icmp eq i32 %15, 0, !dbg !2083
  %17 = select i1 %16, float 0.000000e+00, float 0x40345ED060000000, !dbg !2084
  br label %18, !dbg !2084

18:                                               ; preds = %13, %11
  %19 = phi float [ 0x4030AAAA80000000, %11 ], [ %17, %13 ], !dbg !2085
    #dbg_value(float %19, !2044, !DIExpression(), !2070)
  %20 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #4, !dbg !2086
  switch i32 %20, label %32 [
    i32 35, label %21
    i32 36, label %23
    i32 37, label %24
  ], !dbg !2087

21:                                               ; preds = %18
  %22 = tail call i32 @BtlAnim_AdvanceThen(ptr noundef %0, i32 noundef 36, float noundef 0x3FC3333320000000, i32 noundef 0) #4, !dbg !2088
  br label %32, !dbg !2090

23:                                               ; preds = %18
  tail call void @BtlAnim_AdvanceLoop(ptr noundef %0, i32 noundef 0) #4, !dbg !2091
  br label %32, !dbg !2092

24:                                               ; preds = %18
  tail call void @BtlAnim_SetDuration(ptr noundef %0, float noundef 0x3FB9999980000000) #4, !dbg !2093
  %25 = tail call i32 @BtlAnim_Advance(ptr noundef %0, i32 noundef 0) #4, !dbg !2094
  %26 = icmp eq i32 %25, 0, !dbg !2096
  br i1 %26, label %32, label %27, !dbg !2097

27:                                               ; preds = %24
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 11) #4, !dbg !2098
  %28 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #4, !dbg !2100
  %29 = getelementptr inbounds nuw i8, ptr %28, i64 152, !dbg !2101
  store float 0.000000e+00, ptr %29, align 4, !dbg !2102
  %30 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #4, !dbg !2103
  %31 = getelementptr inbounds nuw i8, ptr %30, i64 156, !dbg !2104
  store float 0.000000e+00, ptr %31, align 4, !dbg !2105
  br label %32, !dbg !2106

32:                                               ; preds = %24, %27, %18, %23, %21
  %33 = phi i32 [ 1, %18 ], [ 1, %21 ], [ 1, %23 ], [ 6, %27 ], [ 6, %24 ], !dbg !2070
  %34 = phi float [ %19, %18 ], [ %19, %21 ], [ %19, %23 ], [ 0.000000e+00, %27 ], [ 0.000000e+00, %24 ], !dbg !2070
  %35 = phi float [ 1.000000e+04, %18 ], [ 1.000000e+04, %21 ], [ 1.000000e+04, %23 ], [ 0x3FEDA12F20000000, %27 ], [ 0x3FEDA12F20000000, %24 ], !dbg !2070
  %36 = phi i32 [ 2, %18 ], [ 2, %21 ], [ 2, %23 ], [ 6, %27 ], [ 6, %24 ], !dbg !2070
    #dbg_value(i32 %36, !2039, !DIExpression(), !2070)
    #dbg_value(float %35, !2042, !DIExpression(), !2070)
    #dbg_value(float %34, !2044, !DIExpression(), !2070)
    #dbg_value(i32 %33, !2043, !DIExpression(), !2070)
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef %36, i32 noundef %33, i32 noundef 3, float noundef %34, float noundef %35) #4, !dbg !2107
  tail call void @BtlMove_ApplyGravity(ptr noundef %0) #4, !dbg !2108
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 9) #4, !dbg !2109
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 58) #4, !dbg !2110
  br label %62, !dbg !2111

37:                                               ; preds = %2
  %38 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #4, !dbg !2112
  %39 = icmp eq i32 %38, 36, !dbg !2114
  br i1 %39, label %40, label %44, !dbg !2115

40:                                               ; preds = %37
  %41 = tail call i32 @BtlMove_IsBlockedByOpponent(ptr noundef %0) #4, !dbg !2116
  %42 = icmp eq i32 %41, 0, !dbg !2119
  br i1 %42, label %44, label %43, !dbg !2120

43:                                               ; preds = %40
  tail call void @BtlAnim_Request(ptr noundef %0, i32 noundef 37, float noundef 0.000000e+00) #4, !dbg !2121
  br label %44, !dbg !2123

44:                                               ; preds = %40, %43, %37
  %45 = tail call i32 @BtlDecide_QueueAttack(ptr noundef %0, i32 noundef 156) #4, !dbg !2124
  %46 = icmp eq i32 %45, 0, !dbg !2125
  br i1 %46, label %49, label %47, !dbg !2126

47:                                               ; preds = %44
  %48 = tail call i32 @BtlAct_GetQueued(ptr noundef %0) #4, !dbg !2127
    #dbg_value(i32 %48, !2045, !DIExpression(), !2128)
    #dbg_value(ptr %0, !2051, !DIExpression(), !2128)
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %48) #4, !dbg !2129
  br label %49, !dbg !2130

49:                                               ; preds = %47, %44
  %50 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 52, i32 noundef 1) #4, !dbg !2131
  %51 = icmp eq i32 %50, 0, !dbg !2133
  br i1 %51, label %53, label %52, !dbg !2134

52:                                               ; preds = %49
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 70) #4, !dbg !2135
  br label %53, !dbg !2137

53:                                               ; preds = %52, %49
  %54 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 93, i32 noundef 1) #4, !dbg !2138
  %55 = icmp eq i32 %54, 0, !dbg !2140
  br i1 %55, label %62, label %56, !dbg !2141

56:                                               ; preds = %53
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 181) #4, !dbg !2142
  br label %62, !dbg !2144

57:                                               ; preds = %2
  %58 = icmp eq i32 %1, 3, !dbg !2145
  %59 = icmp ne i32 %5, 0
  %60 = select i1 %58, i1 %59, i1 false, !dbg !2147
  br i1 %60, label %61, label %62, !dbg !2147

61:                                               ; preds = %57
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 13) #4, !dbg !2148
  br label %62, !dbg !2152

62:                                               ; preds = %56, %53, %9, %32, %61, %57
  ret void, !dbg !2153
}

; Function Attrs: noimplicitfloat
declare !dbg !2154 dso_local i32 @BtlParam_GetFlags(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_VanishDashHandler(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !2155 {
    #dbg_value(ptr %0, !2157, !DIExpression(), !2171)
    #dbg_value(i32 %1, !2158, !DIExpression(), !2171)
  switch i32 %1, label %54 [
    i32 0, label %3
    i32 1, label %4
    i32 2, label %30
  ], !dbg !2172

3:                                                ; preds = %2
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef 12, float noundef 0x3FC3333320000000) #4, !dbg !2174
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 14) #4, !dbg !2176
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 14) #4, !dbg !2177
  tail call void @BtlCharSnd_PlayCommon(ptr noundef %0, i32 noundef 32) #4, !dbg !2178
  tail call void @BtlMove_TurnYaw(ptr noundef %0, i32 noundef 0, float noundef 0x400921FB40000000) #4, !dbg !2179
  tail call void @BtlMove_TurnPitch(ptr noundef %0, i32 noundef 2, float noundef 0x400921FB40000000) #4, !dbg !2180
  tail call void @BtlMove_TurnModelYaw(ptr noundef %0, float noundef 0x400921FB40000000, float noundef 1.000000e+00) #4, !dbg !2181
  br label %54, !dbg !2182

4:                                                ; preds = %2
    #dbg_value(i32 1, !2159, !DIExpression(), !2171)
  %5 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #4, !dbg !2184
  switch i32 %5, label %27 [
    i32 12, label %6
    i32 13, label %10
    i32 14, label %11
  ], !dbg !2186

6:                                                ; preds = %4
  tail call void @BtlAnim_SetDuration(ptr noundef %0, float noundef 0x3FA9999980000000) #4, !dbg !2187
  %7 = tail call i32 @BtlAnim_AdvanceThen(ptr noundef %0, i32 noundef 13, float noundef 0x3FC3333320000000, i32 noundef 0) #4, !dbg !2189
  %8 = tail call i32 @BtlAnim_IsNew(ptr noundef %0) #4, !dbg !2190
  %9 = icmp eq i32 %8, 0, !dbg !2192
    #dbg_value(i32 poison, !2159, !DIExpression(), !2171)
  br i1 %9, label %27, label %28, !dbg !2193

10:                                               ; preds = %4
  tail call void @BtlAnim_AdvanceLoop(ptr noundef %0, i32 noundef 0) #4, !dbg !2195
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 11) #4, !dbg !2196
  br label %27, !dbg !2197

11:                                               ; preds = %4
  %12 = tail call i32 @BtlAnim_Advance(ptr noundef %0, i32 noundef 0) #4, !dbg !2198
  %13 = icmp eq i32 %12, 0, !dbg !2200
  br i1 %13, label %15, label %14, !dbg !2201

14:                                               ; preds = %11
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 11) #4, !dbg !2202
  br label %15, !dbg !2204

15:                                               ; preds = %14, %11
  %16 = tail call i32 @BtlAnim_IsNew(ptr noundef %0) #4, !dbg !2205
  %17 = icmp eq i32 %16, 0, !dbg !2207
  br i1 %17, label %21, label %18, !dbg !2208

18:                                               ; preds = %15
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 13) #4, !dbg !2209
  %19 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #4, !dbg !2211
  %20 = getelementptr inbounds nuw i8, ptr %19, i64 152, !dbg !2212
  store float 0x402284BD80000000, ptr %20, align 4, !dbg !2213
  br label %21, !dbg !2214

21:                                               ; preds = %18, %15
  %22 = tail call i32 @BtlMove_IsBlockedByOpponent(ptr noundef %0) #4, !dbg !2215
  %23 = icmp eq i32 %22, 0, !dbg !2217
  br i1 %23, label %28, label %24, !dbg !2218

24:                                               ; preds = %21
  %25 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #4, !dbg !2219
  %26 = getelementptr inbounds nuw i8, ptr %25, i64 152, !dbg !2221
  store float 0.000000e+00, ptr %26, align 4, !dbg !2222
  br label %28, !dbg !2223

27:                                               ; preds = %4, %10, %6
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef 6, i32 noundef 6, i32 noundef 3, float noundef 0x403284BD80000000, float noundef 1.000000e+04) #4, !dbg !2224
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 9) #4, !dbg !2226
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 66) #4, !dbg !2227
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 67) #4, !dbg !2228
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 68) #4, !dbg !2229
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 69) #4, !dbg !2230
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 70) #4, !dbg !2231
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 71) #4, !dbg !2232
  br label %29, !dbg !2233

28:                                               ; preds = %24, %21, %6
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef 6, i32 noundef 6, i32 noundef 3, float noundef 0.000000e+00, float noundef 0x3FEDA12F20000000) #4, !dbg !2234
  br label %29

29:                                               ; preds = %28, %27
  tail call void @BtlMove_ApplyGravity(ptr noundef %0) #4, !dbg !2236
  tail call void @BtlMove_RequestOrbit(ptr noundef %0, float noundef 5.000000e+01, float noundef 1.000000e+02) #4, !dbg !2237
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 188) #4, !dbg !2238
  br label %54, !dbg !2239

30:                                               ; preds = %2
  %31 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #4, !dbg !2240
  switch i32 %31, label %48 [
    i32 12, label %32
    i32 13, label %32
    i32 14, label %45
  ], !dbg !2241

32:                                               ; preds = %30, %30
    #dbg_value(i32 1, !2159, !DIExpression(), !2171)
  %33 = getelementptr inbounds nuw i8, ptr %0, i64 2404, !dbg !2242
  %34 = load i32, ptr %33, align 4, !dbg !2242
  %35 = icmp sgt i32 %34, 12, !dbg !2244
    #dbg_value(i1 %35, !2159, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !2171)
  %36 = tail call i32 @BtlMove_IsBlockedByOpponent(ptr noundef %0) #4, !dbg !2245
  %37 = icmp eq i32 %36, 0, !dbg !2247
  br i1 %37, label %43, label %38, !dbg !2248

38:                                               ; preds = %32
  %39 = tail call float @BtlOpp_GetYawFromFacing(ptr noundef nonnull %0) #4, !dbg !2249
  %40 = tail call float @llvm.fabs.f32(float %39), !dbg !2252
  %41 = fcmp olt float %40, 0x3FE921FB40000000, !dbg !2253
  %42 = select i1 %41, i1 true, i1 %35, !dbg !2254
  br i1 %42, label %44, label %48, !dbg !2254

43:                                               ; preds = %32
    #dbg_value(i1 %35, !2159, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !2171)
  br i1 %35, label %44, label %48, !dbg !2255

44:                                               ; preds = %38, %43
  tail call void @BtlAnim_Request(ptr noundef nonnull %0, i32 noundef 14, float noundef 0x3FC3333320000000) #4, !dbg !2257
  br label %48, !dbg !2259

45:                                               ; preds = %30
  %46 = tail call i32 @BtlDecide_Attack(ptr noundef %0, i32 noundef 3) #4, !dbg !2260
  %47 = tail call i32 @BtlAct_GetQueued(ptr noundef %0) #4, !dbg !2261
    #dbg_value(i32 %47, !2160, !DIExpression(), !2262)
    #dbg_value(ptr %0, !2165, !DIExpression(), !2262)
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %47) #4, !dbg !2263
  br label %48, !dbg !2264

48:                                               ; preds = %38, %43, %44, %30, %45
  %49 = getelementptr inbounds nuw i8, ptr %0, i64 2404, !dbg !2265
  %50 = load i32, ptr %49, align 4, !dbg !2265
  %51 = icmp sgt i32 %50, 6, !dbg !2266
  br i1 %51, label %52, label %54, !dbg !2267

52:                                               ; preds = %48
  tail call void @BtlDecide_Main(ptr noundef nonnull %0, i32 noundef 536870912) #4, !dbg !2268
  %53 = tail call i32 @BtlAct_GetQueued(ptr noundef nonnull %0) #4, !dbg !2269
    #dbg_value(i32 %53, !2166, !DIExpression(), !2270)
    #dbg_value(ptr %0, !2170, !DIExpression(), !2270)
  tail call void @BtlAct_Request(ptr noundef nonnull %0, i32 noundef %53) #4, !dbg !2271
  br label %54, !dbg !2272

54:                                               ; preds = %29, %3, %2, %48, %52
  ret i32 undef, !dbg !2273
}

; Function Attrs: noimplicitfloat
declare !dbg !2274 dso_local float @BtlOpp_GetYawFromFacing(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_AssistRushVictim(i32 noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !2275 {
    #dbg_value(i32 %0, !2279, !DIExpression(), !2297)
    #dbg_value(i32 %1, !2280, !DIExpression(), !2297)
    #dbg_value(i32 %2, !2281, !DIExpression(), !2297)
  %4 = tail call ptr @BtlChar_Get(i32 noundef %0) #4, !dbg !2298
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !2299
    #dbg_value(ptr addrspace(271) %5, !2282, !DIExpression(), !2297)
  %6 = tail call ptr @BtlChar_Get(i32 noundef %1) #4, !dbg !2300
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !2301
    #dbg_value(ptr addrspace(271) %7, !2284, !DIExpression(), !2297)
  %8 = icmp ne ptr addrspace(271) %5, null, !dbg !2302
  %9 = icmp ne ptr addrspace(271) %7, null
  %10 = select i1 %8, i1 %9, i1 false, !dbg !2304
  br i1 %10, label %11, label %40, !dbg !2304

11:                                               ; preds = %3
  %12 = tail call ptr @BtlChar_GetPos(ptr noundef %4) #4, !dbg !2305
  %13 = addrspacecast ptr %12 to ptr addrspace(271), !dbg !2306
    #dbg_value(ptr addrspace(271) %13, !2285, !DIExpression(), !2297)
  %14 = tail call ptr @BtlChar_GetPos(ptr noundef %6) #4, !dbg !2307
  %15 = addrspacecast ptr %14 to ptr addrspace(271), !dbg !2308
    #dbg_value(ptr addrspace(271) %15, !2286, !DIExpression(), !2297)
  %16 = icmp ne ptr addrspace(271) %13, null, !dbg !2309
  %17 = icmp ne ptr addrspace(271) %15, null
  %18 = select i1 %16, i1 %17, i1 false, !dbg !2311
  br i1 %18, label %19, label %40, !dbg !2311

19:                                               ; preds = %11
  %20 = sext i32 %0 to i64, !dbg !2312
  %21 = getelementptr inbounds i32, ptr @gPortTarget, i64 %20, !dbg !2312
  %22 = load i32, ptr %21, align 4, !dbg !2313
    #dbg_value(i32 %22, !2287, !DIExpression(), !2297)
  store i32 %1, ptr %21, align 4, !dbg !2314
  %23 = icmp sgt i32 %2, 0, !dbg !2315
  br i1 %23, label %24, label %26, !dbg !2317

24:                                               ; preds = %19
  %25 = tail call i32 @BtlMember_Damage(ptr noundef %4, i32 noundef %2, i32 noundef 395) #4, !dbg !2318
  br label %26, !dbg !2318

26:                                               ; preds = %24, %19
  store i32 %22, ptr %21, align 4, !dbg !2319
  %27 = tail call i32 @BtlAct_IsAirMotion(ptr noundef %4, i32 noundef 1) #4, !dbg !2320
  %28 = icmp eq i32 %27, 0, !dbg !2321
  %29 = select i1 %28, ptr addrspace(271) %15, ptr addrspace(271) %13
  %30 = select i1 %28, ptr addrspace(271) %13, ptr addrspace(271) %15
  %31 = load float, ptr addrspace(271) %29, align 4, !dbg !2322
  %32 = load float, ptr addrspace(271) %30, align 4, !dbg !2322
  %33 = fsub float %31, %32, !dbg !2322
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 8, !dbg !2322
  %35 = load float, ptr addrspace(271) %34, align 4, !dbg !2322
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 8, !dbg !2322
  %37 = load float, ptr addrspace(271) %36, align 4, !dbg !2322
  %38 = fsub float %35, %37, !dbg !2322
  %39 = tail call float @Port_atan2f(float noundef %33, float noundef %38) #4, !dbg !2322
  tail call void @BtlMove_SetHeading(ptr noundef %4, float noundef %39, float noundef 0.000000e+00) #4, !dbg !2322
  tail call void @BtlAct_Request(ptr noundef %4, i32 noundef 213) #4, !dbg !2323
  br label %40, !dbg !2324

40:                                               ; preds = %11, %3, %26
  ret void, !dbg !2325
}

; Function Attrs: noimplicitfloat
declare !dbg !2326 dso_local ptr @BtlChar_Get(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2329 dso_local i32 @BtlMember_Damage(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2330 dso_local float @Port_atan2f(float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2333 dso_local void @BtlMove_SetHeading(ptr noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_StoryBeamVictim(i32 noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !2334 {
    #dbg_value(i32 %0, !2336, !DIExpression(), !2341)
    #dbg_value(i32 %1, !2337, !DIExpression(), !2341)
    #dbg_value(i32 %2, !2338, !DIExpression(), !2341)
  %4 = tail call ptr @BtlChar_Get(i32 noundef %0) #4, !dbg !2342
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !2343
    #dbg_value(ptr addrspace(271) %5, !2339, !DIExpression(), !2341)
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !2344
  br i1 %6, label %15, label %7, !dbg !2346

7:                                                ; preds = %3
  %8 = sext i32 %0 to i64, !dbg !2347
  %9 = getelementptr inbounds i32, ptr @gPortTarget, i64 %8, !dbg !2347
  %10 = load i32, ptr %9, align 4, !dbg !2348
    #dbg_value(i32 %10, !2340, !DIExpression(), !2341)
  tail call void @BtlChar_ClearFlag(ptr noundef %4, i32 noundef 250) #4, !dbg !2349
  tail call void @BtlChar_ClearFlag(ptr noundef %4, i32 noundef 251) #4, !dbg !2350
  store i32 %1, ptr %9, align 4, !dbg !2351
  %11 = icmp sgt i32 %2, 0, !dbg !2352
  br i1 %11, label %12, label %14, !dbg !2354

12:                                               ; preds = %7
  %13 = tail call i32 @BtlMember_Damage(ptr noundef %4, i32 noundef %2, i32 noundef 451) #4, !dbg !2355
  br label %14, !dbg !2355

14:                                               ; preds = %12, %7
  store i32 %10, ptr %9, align 4, !dbg !2356
  tail call void @Port_AssistRushVictim(i32 noundef %0, i32 noundef %1, i32 noundef 0) #6, !dbg !2357
  br label %15, !dbg !2358

15:                                               ; preds = %3, %14
  ret void, !dbg !2359
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAct_ClashBlowsHandler(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !2360 {
    #dbg_value(ptr %0, !2362, !DIExpression(), !2381)
    #dbg_value(i32 %1, !2363, !DIExpression(), !2381)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 976, !dbg !2382
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 984, !dbg !2383
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !2384
    #dbg_value(ptr addrspace(271) %5, !2364, !DIExpression(), !2381)
  switch i32 %1, label %161 [
    i32 0, label %6
    i32 1, label %27
    i32 3, label %159
  ], !dbg !2385

6:                                                ; preds = %2
  %7 = load i32, ptr %0, align 4, !dbg !2387
  %8 = load i32, ptr @gPortClash, align 4, !dbg !2389
  %9 = icmp eq i32 %7, %8, !dbg !2390
  %10 = select i1 %9, i32 371, i32 372, !dbg !2391
  tail call void @BtlAnim_Play(ptr noundef nonnull %0, i32 noundef %10, float noundef 0x3FC3333320000000) #4, !dbg !2392
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 3664, !dbg !2393
  store i32 0, ptr %11, align 4, !dbg !2394
  %12 = tail call i32 @BtlAct_GetPrev(ptr noundef nonnull %0) #4, !dbg !2395
  %13 = tail call i32 @BtlAct_IsTechniqueId(i32 noundef %12) #4, !dbg !2397
  %14 = icmp eq i32 %13, 0, !dbg !2398
  br i1 %14, label %24, label %15, !dbg !2399

15:                                               ; preds = %6
  %16 = load i32, ptr %3, align 4, !dbg !2400
  %17 = or i32 %16, 1, !dbg !2402
  store i32 %17, ptr %3, align 4, !dbg !2403
  %18 = tail call i32 @BtlAct_GetPrevClass(ptr noundef nonnull %0) #4, !dbg !2404
  switch i32 %18, label %24 [
    i32 2, label %19
    i32 3, label %19
    i32 4, label %22
  ], !dbg !2405

19:                                               ; preds = %15, %15
  %20 = tail call i32 @BtlSuper_GetKiCost(ptr noundef nonnull %0, i32 noundef %18) #4, !dbg !2406
  %21 = sdiv i32 %20, 2, !dbg !2406
  br label %22, !dbg !2406

22:                                               ; preds = %19, %15
  %23 = phi i32 [ 100000, %15 ], [ %21, %19 ]
  store i32 %23, ptr addrspace(271) %5, align 4, !dbg !2406
  br label %24, !dbg !2408

24:                                               ; preds = %22, %15, %6
  tail call void @BtlChar_ClearFlagRange(ptr noundef nonnull %0, i32 noundef 191, i32 noundef 195) #4, !dbg !2408
  %25 = load i32, ptr %0, align 4, !dbg !2409
  %26 = load i32, ptr %11, align 4, !dbg !2412
  tail call void @Port_ClashCpuReset(i32 noundef %25, i32 noundef %26, i32 noundef 0) #4, !dbg !2413
  br label %161, !dbg !2414

27:                                               ; preds = %2
  %28 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #4, !dbg !2415
  switch i32 %28, label %151 [
    i32 371, label %29
    i32 372, label %29
    i32 373, label %126
    i32 374, label %130
  ], !dbg !2416

29:                                               ; preds = %27, %27
  tail call void @BtlAnim_AdvanceLoop(ptr noundef %0, i32 noundef 0) #4, !dbg !2417
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 230) #4, !dbg !2418
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 237) #4, !dbg !2419
  %30 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 51, i32 noundef 1) #4, !dbg !2420
  %31 = icmp eq i32 %30, 0, !dbg !2422
  br i1 %31, label %44, label %32, !dbg !2423

32:                                               ; preds = %29
  %33 = load i32, ptr %0, align 4, !dbg !2424
  %34 = getelementptr inbounds nuw i8, ptr %0, i64 2404, !dbg !2427
  %35 = load i32, ptr %34, align 4, !dbg !2427
  %36 = tail call i32 @Port_ClashCpuPoint(i32 noundef %33, i32 noundef %35, i32 noundef 0) #4, !dbg !2428
  %37 = icmp eq i32 %36, 0, !dbg !2429
  br i1 %37, label %75, label %38, !dbg !2430

38:                                               ; preds = %32
  tail call void @BtlAct_CountAndMarkOpponent(ptr noundef nonnull %0) #4, !dbg !2431
  %39 = load i32, ptr %0, align 4, !dbg !2433
  %40 = getelementptr inbounds nuw i8, ptr %0, i64 3664, !dbg !2434
  %41 = load i32, ptr %40, align 4, !dbg !2434
  %42 = load i32, ptr %34, align 4, !dbg !2435
  %43 = tail call i32 @Port_ClashLog(i32 noundef %39, ptr noundef nonnull @.str, i32 noundef 1, i32 noundef %41, i32 noundef %42) #4, !dbg !2436
  br label %75, !dbg !2437

44:                                               ; preds = %29
  %45 = tail call i32 @BtlMember_HasAbility(ptr noundef %0, i32 noundef 106) #4, !dbg !2438
  %46 = icmp eq i32 %45, 0, !dbg !2440
  br i1 %46, label %53, label %47, !dbg !2441

47:                                               ; preds = %44
  %48 = getelementptr inbounds nuw i8, ptr %0, i64 2404, !dbg !2442
  %49 = load i32, ptr %48, align 4, !dbg !2442
  %50 = srem i32 %49, 28, !dbg !2445
  %51 = icmp eq i32 %50, 0, !dbg !2446
  br i1 %51, label %52, label %75, !dbg !2447

52:                                               ; preds = %47
  tail call void @BtlAct_CountAndMarkOpponent(ptr noundef nonnull %0) #4, !dbg !2448
  br label %75, !dbg !2450

53:                                               ; preds = %44
  %54 = tail call i32 @BtlMember_HasAbility(ptr noundef %0, i32 noundef 105) #4, !dbg !2451
  %55 = icmp eq i32 %54, 0, !dbg !2453
  br i1 %55, label %62, label %56, !dbg !2454

56:                                               ; preds = %53
  %57 = getelementptr inbounds nuw i8, ptr %0, i64 2404, !dbg !2455
  %58 = load i32, ptr %57, align 4, !dbg !2455
  %59 = and i32 %58, 7, !dbg !2458
  %60 = icmp eq i32 %59, 0, !dbg !2458
  br i1 %60, label %61, label %75, !dbg !2459

61:                                               ; preds = %56
  tail call void @BtlAct_CountAndMarkOpponent(ptr noundef nonnull %0) #4, !dbg !2460
  br label %75, !dbg !2462

62:                                               ; preds = %53
  %63 = tail call i32 @BtlMember_HasAbility(ptr noundef %0, i32 noundef 104) #4, !dbg !2463
  %64 = icmp eq i32 %63, 0, !dbg !2465
  %65 = getelementptr inbounds nuw i8, ptr %0, i64 2404, !dbg !2466
  %66 = load i32, ptr %65, align 4, !dbg !2466
  br i1 %64, label %71, label %67, !dbg !2467

67:                                               ; preds = %62
  %68 = srem i32 %66, 5, !dbg !2468
  %69 = icmp eq i32 %68, 0, !dbg !2471
  br i1 %69, label %70, label %75, !dbg !2472

70:                                               ; preds = %67
  tail call void @BtlAct_CountAndMarkOpponent(ptr noundef nonnull %0) #4, !dbg !2473
  br label %75, !dbg !2475

71:                                               ; preds = %62
  %72 = and i32 %66, 3, !dbg !2476
  %73 = icmp eq i32 %72, 0, !dbg !2476
  br i1 %73, label %74, label %75, !dbg !2479

74:                                               ; preds = %71
  tail call void @BtlAct_CountAndMarkOpponent(ptr noundef nonnull %0) #4, !dbg !2480
  br label %75, !dbg !2482

75:                                               ; preds = %52, %47, %70, %67, %74, %71, %56, %61, %32, %38
  %76 = load i32, ptr %3, align 4, !dbg !2483
  %77 = and i32 %76, 1, !dbg !2485
  %78 = icmp eq i32 %77, 0, !dbg !2486
  br i1 %78, label %85, label %79, !dbg !2487

79:                                               ; preds = %75
  %80 = getelementptr inbounds nuw i8, ptr %0, i64 2404, !dbg !2488
  %81 = load i32, ptr %80, align 4, !dbg !2488
  %82 = srem i32 %81, 15, !dbg !2491
  %83 = icmp eq i32 %82, 0, !dbg !2492
  br i1 %83, label %84, label %85, !dbg !2493

84:                                               ; preds = %79
  tail call void @BtlAct_CountAndMarkOpponent(ptr noundef nonnull %0) #4, !dbg !2494
  br label %85, !dbg !2496

85:                                               ; preds = %79, %84, %75
  %86 = tail call i32 @BtlMember_HasAbility(ptr noundef nonnull %0, i32 noundef 20) #4, !dbg !2497
  %87 = icmp eq i32 %86, 0, !dbg !2499
  br i1 %87, label %93, label %88, !dbg !2500

88:                                               ; preds = %85
  %89 = getelementptr inbounds nuw i8, ptr %0, i64 2404, !dbg !2501
  %90 = load i32, ptr %89, align 4, !dbg !2501
  %91 = srem i32 %90, 5, !dbg !2504
  %92 = icmp eq i32 %91, 0, !dbg !2505
  br i1 %92, label %109, label %110, !dbg !2506

93:                                               ; preds = %85
  %94 = tail call i32 @BtlMember_HasAbility(ptr noundef nonnull %0, i32 noundef 19) #4, !dbg !2507
  %95 = icmp eq i32 %94, 0, !dbg !2509
  br i1 %95, label %101, label %96, !dbg !2510

96:                                               ; preds = %93
  %97 = getelementptr inbounds nuw i8, ptr %0, i64 2404, !dbg !2511
  %98 = load i32, ptr %97, align 4, !dbg !2511
  %99 = srem i32 %98, 11, !dbg !2514
  %100 = icmp eq i32 %99, 0, !dbg !2515
  br i1 %100, label %109, label %110, !dbg !2516

101:                                              ; preds = %93
  %102 = tail call i32 @BtlMember_HasAbility(ptr noundef nonnull %0, i32 noundef 18) #4, !dbg !2517
  %103 = icmp eq i32 %102, 0, !dbg !2519
  br i1 %103, label %110, label %104, !dbg !2520

104:                                              ; preds = %101
  %105 = getelementptr inbounds nuw i8, ptr %0, i64 2404, !dbg !2521
  %106 = load i32, ptr %105, align 4, !dbg !2521
  %107 = srem i32 %106, 17, !dbg !2524
  %108 = icmp eq i32 %107, 0, !dbg !2525
  br i1 %108, label %109, label %110, !dbg !2526

109:                                              ; preds = %104, %96, %88
  tail call void @BtlAct_CountAndMarkOpponent(ptr noundef nonnull %0) #4, !dbg !2527
  br label %110, !dbg !2528

110:                                              ; preds = %109, %96, %104, %101, %88
  %111 = getelementptr inbounds nuw i8, ptr %0, i64 3400, !dbg !2528
  store i32 30, ptr %111, align 4, !dbg !2529
  %112 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 191) #4, !dbg !2530
  %113 = icmp eq i32 %112, 0, !dbg !2532
  br i1 %113, label %122, label %114, !dbg !2533

114:                                              ; preds = %110
  tail call void @BtlAnim_Request(ptr noundef nonnull %0, i32 noundef 373, float noundef 0x3FC3333320000000) #4, !dbg !2534
  tail call void @BtlAct_CountAndMarkOpponent(ptr noundef nonnull %0) #4, !dbg !2536
  store i32 0, ptr %111, align 4, !dbg !2537
  %115 = load i32, ptr addrspace(271) %5, align 4, !dbg !2538
  %116 = icmp sgt i32 %115, 0, !dbg !2540
  br i1 %116, label %117, label %122, !dbg !2541

117:                                              ; preds = %114
  %118 = tail call i32 @BtlMember_AddKi(ptr noundef nonnull %0, i32 noundef %115) #4, !dbg !2542
  %119 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 6) #4, !dbg !2544
  %120 = icmp eq i32 %119, 0, !dbg !2546
  br i1 %120, label %122, label %121, !dbg !2547

121:                                              ; preds = %117
  tail call void @BtlMember_AddMaxPower(ptr noundef nonnull %0, i32 noundef 30000) #4, !dbg !2548
  br label %122, !dbg !2550

122:                                              ; preds = %114, %121, %117, %110
  %123 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 192) #4, !dbg !2551
  %124 = icmp eq i32 %123, 0, !dbg !2553
  br i1 %124, label %151, label %125, !dbg !2554

125:                                              ; preds = %122
  tail call void @BtlAnim_Request(ptr noundef nonnull %0, i32 noundef 374, float noundef 0x3FC3333320000000) #4, !dbg !2555
  br label %151, !dbg !2557

126:                                              ; preds = %27
  %127 = tail call i32 @BtlAnim_Advance(ptr noundef %0, i32 noundef 0) #4, !dbg !2558
  %128 = icmp eq i32 %127, 0, !dbg !2560
  br i1 %128, label %151, label %129, !dbg !2561

129:                                              ; preds = %126
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 11) #4, !dbg !2562
  br label %151, !dbg !2564

130:                                              ; preds = %27
  %131 = tail call i32 @BtlAnim_Advance(ptr noundef %0, i32 noundef 0) #4, !dbg !2565
  %132 = icmp eq i32 %131, 0, !dbg !2567
  br i1 %132, label %135, label %133, !dbg !2568

133:                                              ; preds = %130
  %134 = load i32, ptr %0, align 4, !dbg !2569
  tail call void @Port_AssistRushLaunch(i32 noundef %134) #4, !dbg !2572
  tail call void @BtlAct_Request(ptr noundef nonnull %0, i32 noundef 213) #4, !dbg !2573
  br label %135, !dbg !2574

135:                                              ; preds = %133, %130
  %136 = tail call i32 @BtlAnim_PassedRatio(ptr noundef %0, float noundef 5.000000e-01) #4, !dbg !2575
  %137 = icmp eq i32 %136, 0, !dbg !2576
  br i1 %137, label %150, label %138, !dbg !2577

138:                                              ; preds = %135
  %139 = tail call i32 @Port_AssistRushLocal() #4, !dbg !2578
  %140 = icmp eq i32 %139, 0, !dbg !2579
  %141 = tail call i32 @BtlOpp_GetClashCountB(ptr noundef %0) #4, !dbg !2580
  br i1 %140, label %146, label %142, !dbg !2581

142:                                              ; preds = %138
    #dbg_value(i32 %141, !2374, !DIExpression(), !2582)
  %143 = load i32, ptr %0, align 4, !dbg !2583
    #dbg_value(i32 %143, !2376, !DIExpression(), !2582)
  %144 = tail call i32 @Port_AssistRushFinish(i32 noundef %143, i32 noundef %141, i32 noundef 60) #4, !dbg !2584
    #dbg_value(i32 %144, !2365, !DIExpression(), !2585)
    #dbg_value(ptr %0, !2377, !DIExpression(), !2585)
  %145 = tail call i32 @BtlMember_Damage(ptr noundef nonnull %0, i32 noundef %144, i32 noundef 395) #4, !dbg !2586
  br label %149, !dbg !2587

146:                                              ; preds = %138
  %147 = mul nsw i32 %141, 60, !dbg !2588
    #dbg_value(i32 %147, !2378, !DIExpression(), !2589)
    #dbg_value(ptr %0, !2380, !DIExpression(), !2589)
  %148 = tail call i32 @BtlMember_Damage(ptr noundef %0, i32 noundef %147, i32 noundef 8) #4, !dbg !2590
  br label %149

149:                                              ; preds = %146, %142
  tail call void @BtlChar_PlayVoice(ptr noundef %0, i32 noundef 26) #4, !dbg !2591
  br label %150, !dbg !2592

150:                                              ; preds = %149, %135
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 149) #4, !dbg !2593
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 150) #4, !dbg !2594
  br label %151, !dbg !2595

151:                                              ; preds = %126, %129, %122, %125, %27, %150
  tail call void @BtlMove_SteerAtOpponent(ptr noundef %0, float noundef 0x3FEDA12F20000000, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 0x3FE921FB40000000) #4, !dbg !2596
  tail call void @BtlMove_TurnModelYaw(ptr noundef %0, float noundef 0x3FE41B2F40000000, float noundef 0x3FD3333320000000) #4, !dbg !2597
  %152 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #4, !dbg !2598
  %153 = getelementptr inbounds nuw i8, ptr %152, i64 148, !dbg !2599
  %154 = load float, ptr %153, align 4, !dbg !2599
  %155 = fadd float %154, 5.000000e-01, !dbg !2600
  %156 = tail call float @BtlUtil_WrapAngle(float noundef %155) #4, !dbg !2601
  %157 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #4, !dbg !2602
  %158 = getelementptr inbounds nuw i8, ptr %157, i64 148, !dbg !2603
  store float %156, ptr %158, align 4, !dbg !2604
  tail call void @BtlMove_SetDirection(ptr noundef %0, i32 noundef 3) #4, !dbg !2605
  tail call void @BtlMove_Advance(ptr noundef %0, float noundef 0x3FEDA12F20000000, float noundef 1.000000e+04) #4, !dbg !2606
  tail call void @BtlMove_ApplyGravity(ptr noundef %0) #4, !dbg !2607
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 187) #4, !dbg !2608
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 296) #4, !dbg !2609
  tail call void @BtlChar_Vibrate(ptr noundef %0, float noundef 1.000000e+00, float noundef 0x3FB9999980000000) #4, !dbg !2610
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 210) #4, !dbg !2611
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 308) #4, !dbg !2612
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 238) #4, !dbg !2613
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 315) #4, !dbg !2614
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 66) #4, !dbg !2615
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 67) #4, !dbg !2616
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 68) #4, !dbg !2617
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 69) #4, !dbg !2618
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 70) #4, !dbg !2619
  br label %161, !dbg !2620

159:                                              ; preds = %2
  %160 = getelementptr inbounds nuw i8, ptr %0, i64 3664, !dbg !2622
  store i32 0, ptr %160, align 4, !dbg !2624
  tail call void @BtlChar_ClearFlagRange(ptr noundef %0, i32 noundef 191, i32 noundef 195) #4, !dbg !2625
  br label %161, !dbg !2626

161:                                              ; preds = %2, %151, %24, %159
  ret void, !dbg !2627
}

; Function Attrs: noimplicitfloat
declare !dbg !2628 dso_local i32 @BtlAct_IsTechniqueId(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2631 dso_local i32 @BtlAct_GetPrevClass(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2632 dso_local i32 @BtlSuper_GetKiCost(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2633 dso_local void @BtlChar_ClearFlagRange(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2636 dso_local void @Port_ClashCpuReset(i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2637 dso_local i32 @Port_ClashCpuPoint(i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2640 dso_local void @BtlAct_CountAndMarkOpponent(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2641 dso_local i32 @Port_ClashLog(...) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2644 dso_local i32 @BtlMember_HasAbility(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2645 dso_local i32 @BtlMember_AddKi(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2646 dso_local void @BtlMember_AddMaxPower(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2647 dso_local void @Port_AssistRushLaunch(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2650 dso_local i32 @BtlAnim_PassedRatio(ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2653 dso_local i32 @Port_AssistRushLocal() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2654 dso_local i32 @BtlOpp_GetClashCountB(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2655 dso_local i32 @Port_AssistRushFinish(i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2656 dso_local void @BtlMove_SteerAtOpponent(ptr noundef, float noundef, float noundef, float noundef, float noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_ClashVanishHandler(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !2659 {
    #dbg_value(ptr %0, !2661, !DIExpression(), !2664)
    #dbg_value(i32 %1, !2662, !DIExpression(), !2664)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 984, !dbg !2665
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !2666
    #dbg_value(ptr addrspace(271) %4, !2663, !DIExpression(), !2664)
  switch i32 %1, label %20 [
    i32 0, label %5
    i32 1, label %11
  ], !dbg !2667

5:                                                ; preds = %2
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef 246, float noundef 0x3FB9999980000000) #4, !dbg !2669
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 3664, !dbg !2671
  store i32 0, ptr %6, align 4, !dbg !2672
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 12) #4, !dbg !2673
  tail call void @BtlCharSnd_PlayCommon(ptr noundef %0, i32 noundef 32) #4, !dbg !2674
  %7 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #4, !dbg !2675
  %8 = getelementptr inbounds nuw i8, ptr %7, i64 152, !dbg !2676
  store float 0.000000e+00, ptr %8, align 4, !dbg !2677
  %9 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #4, !dbg !2678
  %10 = getelementptr inbounds nuw i8, ptr %9, i64 156, !dbg !2679
  store float 0.000000e+00, ptr %10, align 4, !dbg !2680
  br label %20, !dbg !2681

11:                                               ; preds = %2
  %12 = tail call i32 @BtlAnim_Advance(ptr noundef %0, i32 noundef 0) #4, !dbg !2683
  %13 = icmp eq i32 %12, 0, !dbg !2686
  br i1 %13, label %19, label %14, !dbg !2687

14:                                               ; preds = %11
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 11) #4, !dbg !2688
  %15 = load i32, ptr addrspace(271) %4, align 4, !dbg !2690
  %16 = add nsw i32 %15, 1, !dbg !2692
  store i32 %16, ptr addrspace(271) %4, align 4, !dbg !2693
  %17 = icmp sgt i32 %15, 5, !dbg !2694
  br i1 %17, label %18, label %19, !dbg !2695

18:                                               ; preds = %14
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 252) #4, !dbg !2696
  br label %19, !dbg !2698

19:                                               ; preds = %14, %18, %11
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef 2, i32 noundef 5, i32 noundef 2, float noundef 0.000000e+00, float noundef 0x3FEDA12F20000000) #4, !dbg !2699
  tail call void @BtlMove_ApplyGravity(ptr noundef %0) #4, !dbg !2700
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 187) #4, !dbg !2701
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 296) #4, !dbg !2702
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 66) #4, !dbg !2703
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 67) #4, !dbg !2704
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 68) #4, !dbg !2705
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 69) #4, !dbg !2706
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 70) #4, !dbg !2707
  br label %20, !dbg !2708

20:                                               ; preds = %5, %2, %19
  ret i32 undef, !dbg !2709
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_ClashExchangeHandler(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !2710 {
    #dbg_value(ptr %0, !2712, !DIExpression(), !2749)
    #dbg_value(i32 %1, !2713, !DIExpression(), !2749)
  %3 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !2750
    #dbg_value(ptr addrspace(271) %3, !2714, !DIExpression(DW_OP_plus_uconst, 124, DW_OP_stack_value), !2749)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 984, !dbg !2751
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !2752
    #dbg_value(ptr addrspace(271) %5, !2726, !DIExpression(), !2749)
  switch i32 %1, label %148 [
    i32 0, label %6
    i32 1, label %27
    i32 2, label %126
    i32 3, label %143
  ], !dbg !2753

6:                                                ; preds = %2
    #dbg_value(i32 0, !2730, !DIExpression(), !2754)
  %7 = tail call i32 @BtlAct_GetPrev(ptr noundef %0) #4, !dbg !2755
  %8 = icmp eq i32 %7, 252, !dbg !2757
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 3668, !dbg !2758
  br i1 %8, label %11, label %10, !dbg !2759

10:                                               ; preds = %6
  store i32 0, ptr %9, align 4, !dbg !2760
    #dbg_value(i32 76, !2730, !DIExpression(), !2754)
  br label %20, !dbg !2762

11:                                               ; preds = %6
  %12 = load i32, ptr %9, align 4, !dbg !2764
  %13 = add nsw i32 %12, 1, !dbg !2766
  store i32 %13, ptr %9, align 4, !dbg !2767
  %14 = srem i32 %13, 4, !dbg !2768
  %15 = icmp sgt i32 %14, -1, !dbg !2769
  br i1 %15, label %16, label %20, !dbg !2769

16:                                               ; preds = %11
  %17 = zext nneg i32 %14 to i64, !dbg !2769
  %18 = getelementptr inbounds nuw i32, ptr @switch.table.BtlAct_ClashExchangeHandler, i64 %17, !dbg !2769
  %19 = load i32, ptr %18, align 4, !dbg !2769
  br label %20, !dbg !2769

20:                                               ; preds = %16, %11, %10
  %21 = phi i32 [ 0, %11 ], [ 76, %10 ], [ %19, %16 ], !dbg !2754
    #dbg_value(i32 %21, !2730, !DIExpression(), !2754)
  tail call void @BtlAnim_Play(ptr noundef nonnull %0, i32 noundef %21, float noundef 0x3FC3333320000000) #4, !dbg !2770
  tail call void @BtlAnim_EnableHandle(ptr noundef nonnull %0) #4, !dbg !2771
  %22 = tail call ptr @BtlChar_GetPos(ptr noundef nonnull %0) #4, !dbg !2772
  %23 = getelementptr inbounds nuw i8, ptr %22, i64 152, !dbg !2773
  store float 0.000000e+00, ptr %23, align 4, !dbg !2774
  %24 = tail call ptr @BtlChar_GetPos(ptr noundef nonnull %0) #4, !dbg !2775
  %25 = getelementptr inbounds nuw i8, ptr %24, i64 156, !dbg !2776
  store float 0.000000e+00, ptr %25, align 4, !dbg !2777
  tail call void @BtlChar_SetHeldFlag(ptr noundef nonnull %0, i32 noundef 14) #4, !dbg !2778
  tail call void @BtlChar_RequestPlaceOnPath(ptr noundef nonnull %0) #4, !dbg !2779
  %26 = getelementptr inbounds nuw i8, ptr %0, i64 3672, !dbg !2780
  store i32 -1, ptr %26, align 4, !dbg !2781
  br label %148, !dbg !2782

27:                                               ; preds = %2
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 124, !dbg !2783
    #dbg_value(ptr addrspace(271) %28, !2714, !DIExpression(), !2749)
    #dbg_value(float 0x3FD9999980000000, !2728, !DIExpression(), !2749)
    #dbg_value(float 0.000000e+00, !2729, !DIExpression(), !2749)
    #dbg_value(i32 15, !2727, !DIExpression(), !2749)
  %29 = load i32, ptr addrspace(271) %28, align 4, !dbg !2784
  switch i32 %29, label %32 [
    i32 0, label %30
    i32 2, label %31
  ], !dbg !2785

30:                                               ; preds = %27
    #dbg_value(float 5.000000e-01, !2728, !DIExpression(), !2749)
    #dbg_value(i32 18, !2727, !DIExpression(), !2749)
  br label %32, !dbg !2786

31:                                               ; preds = %27
    #dbg_value(i32 12, !2727, !DIExpression(), !2749)
    #dbg_value(float 0x3FD3333320000000, !2728, !DIExpression(), !2749)
  br label %32, !dbg !2788

32:                                               ; preds = %27, %31, %30
  %33 = phi float [ 0x3FD9999980000000, %27 ], [ 5.000000e-01, %30 ], [ 0x3FD3333320000000, %31 ], !dbg !2789
  %34 = phi i32 [ 15, %27 ], [ 18, %30 ], [ 12, %31 ], !dbg !2789
    #dbg_value(i32 %34, !2727, !DIExpression(), !2749)
    #dbg_value(float %33, !2728, !DIExpression(), !2749)
  %35 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #4, !dbg !2790
  switch i32 %35, label %124 [
    i32 59, label %36
    i32 64, label %36
    i32 76, label %36
    i32 79, label %36
    i32 373, label %99
    i32 374, label %103
  ], !dbg !2791

36:                                               ; preds = %32, %32, %32, %32
  %37 = load i32, ptr addrspace(271) %5, align 4, !dbg !2792
  %38 = icmp slt i32 %37, %34, !dbg !2794
  br i1 %38, label %39, label %41, !dbg !2795

39:                                               ; preds = %36
  %40 = add nsw i32 %37, 1, !dbg !2796
  store i32 %40, ptr addrspace(271) %5, align 4, !dbg !2798
  br label %59, !dbg !2799

41:                                               ; preds = %36
  tail call void @BtlAnim_SetDuration(ptr noundef %0, float noundef %33) #4, !dbg !2800
  %42 = tail call i32 @BtlAnim_Advance(ptr noundef %0, i32 noundef 0) #4, !dbg !2802
  %43 = tail call float @BtlAnim_GetProgress(ptr noundef %0) #4, !dbg !2803
  %44 = fcmp olt float %43, 0x3FB9999980000000, !dbg !2805
  br i1 %44, label %45, label %46, !dbg !2806

45:                                               ; preds = %41
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 11) #4, !dbg !2807
  br label %46, !dbg !2809

46:                                               ; preds = %41, %45
  %47 = phi float [ 0.000000e+00, %45 ], [ 0x403284BD80000000, %41 ], !dbg !2789
    #dbg_value(float %47, !2729, !DIExpression(), !2749)
  %48 = tail call i32 @BtlAnim_PassedRatio(ptr noundef %0, float noundef 0x3FB9999980000000) #4, !dbg !2810
  %49 = icmp eq i32 %48, 0, !dbg !2812
  br i1 %49, label %55, label %50, !dbg !2813

50:                                               ; preds = %46
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 12) #4, !dbg !2814
  tail call void @BtlChar_Vibrate(ptr noundef %0, float noundef 1.000000e+00, float noundef 0x3FD3333320000000) #4, !dbg !2816
  %51 = load i32, ptr %0, align 4, !dbg !2817
  %52 = load i32, ptr @gPortClash, align 4, !dbg !2819
  %53 = icmp eq i32 %51, %52, !dbg !2820
  br i1 %53, label %54, label %55, !dbg !2821

54:                                               ; preds = %50
  tail call void @BtlChar_SetFxBit(ptr noundef nonnull %0, i32 noundef 45) #4, !dbg !2822
  tail call void @BtlCharSnd_PlayCommon(ptr noundef nonnull %0, i32 noundef 79) #4, !dbg !2824
  tail call void @BtlCharSnd_PlayCommon(ptr noundef nonnull %0, i32 noundef 75) #4, !dbg !2825
  br label %55, !dbg !2826

55:                                               ; preds = %50, %54, %46
  %56 = tail call float @BtlAnim_GetProgress(ptr noundef %0) #4, !dbg !2827
  %57 = fcmp ogt float %56, 0x3FE6666660000000, !dbg !2829
  br i1 %57, label %58, label %62, !dbg !2830

58:                                               ; preds = %55
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 11) #4, !dbg !2831
  br label %59, !dbg !2833

59:                                               ; preds = %39, %58
  %60 = phi i32 [ 196, %58 ], [ 11, %39 ]
  %61 = phi float [ %47, %58 ], [ 0.000000e+00, %39 ]
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef %60) #4, !dbg !2834
  br label %62, !dbg !2835

62:                                               ; preds = %59, %55
  %63 = phi float [ %47, %55 ], [ %61, %59 ], !dbg !2837
    #dbg_value(float %63, !2729, !DIExpression(), !2749)
  %64 = getelementptr inbounds nuw i8, ptr %0, i64 2404, !dbg !2835
  %65 = load i32, ptr %64, align 4, !dbg !2835
  %66 = icmp sgt i32 %65, 0, !dbg !2838
  br i1 %66, label %67, label %97, !dbg !2839

67:                                               ; preds = %62
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 144, !dbg !2840
  %69 = load i32, ptr addrspace(271) %68, align 4, !dbg !2840
  %70 = add nsw i32 %69, 233, !dbg !2842
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef %70) #4, !dbg !2843
  %71 = getelementptr inbounds nuw i8, ptr %0, i64 3672, !dbg !2844
  %72 = load i32, ptr %71, align 4, !dbg !2844
  %73 = icmp eq i32 %72, -1, !dbg !2846
  br i1 %73, label %74, label %97, !dbg !2847

74:                                               ; preds = %67
  %75 = tail call i32 @BtlInput_IsPressed(ptr noundef nonnull %0, i32 noundef 2013265920) #4, !dbg !2848
  %76 = icmp eq i32 %75, 0, !dbg !2851
  br i1 %76, label %97, label %77, !dbg !2852

77:                                               ; preds = %74
  %78 = load i32, ptr addrspace(271) %68, align 4, !dbg !2853
  %79 = shl i32 134217728, %78, !dbg !2856
  %80 = tail call i32 @BtlInput_IsPressed(ptr noundef nonnull %0, i32 noundef %79) #4, !dbg !2857
  %81 = icmp eq i32 %80, 0, !dbg !2858
  br i1 %81, label %88, label %82, !dbg !2859

82:                                               ; preds = %77
  %83 = load i32, ptr %64, align 4, !dbg !2860
  store i32 %83, ptr %71, align 4, !dbg !2862
  %84 = getelementptr inbounds nuw i8, ptr %0, i64 4728, !dbg !2863
  %85 = load i32, ptr %84, align 4, !dbg !2863
  %86 = icmp eq i32 %85, 0, !dbg !2865
  br i1 %86, label %87, label %97, !dbg !2866

87:                                               ; preds = %82
  tail call void @BtlCharSnd_PlayCommonFar(ptr noundef nonnull %0, i32 noundef 20) #4, !dbg !2867
  br label %97, !dbg !2869

88:                                               ; preds = %77
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 148, !dbg !2870
  %90 = load i32, ptr addrspace(271) %89, align 4, !dbg !2870
  %91 = icmp slt i32 %90, 0, !dbg !2872
  br i1 %91, label %96, label %92, !dbg !2873

92:                                               ; preds = %88
  %93 = shl i32 134217728, %90, !dbg !2874
  %94 = tail call i32 @BtlInput_IsPressed(ptr noundef nonnull %0, i32 noundef %93) #4, !dbg !2875
  %95 = icmp eq i32 %94, 0, !dbg !2876
  br i1 %95, label %96, label %97, !dbg !2877

96:                                               ; preds = %92, %88
  store i32 -2, ptr %71, align 4, !dbg !2878
  br label %97, !dbg !2880

97:                                               ; preds = %67, %87, %82, %96, %92, %74, %62
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 24) #4, !dbg !2881
  %98 = getelementptr inbounds nuw i8, ptr %0, i64 3400, !dbg !2882
  store i32 30, ptr %98, align 4, !dbg !2883
  br label %124, !dbg !2884

99:                                               ; preds = %32
  %100 = tail call i32 @BtlAnim_Advance(ptr noundef %0, i32 noundef 0) #4, !dbg !2885
  %101 = icmp eq i32 %100, 0, !dbg !2887
  br i1 %101, label %124, label %102, !dbg !2888

102:                                              ; preds = %99
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 11) #4, !dbg !2889
  br label %124, !dbg !2891

103:                                              ; preds = %32
  %104 = tail call i32 @BtlAnim_Advance(ptr noundef %0, i32 noundef 0) #4, !dbg !2892
  %105 = icmp eq i32 %104, 0, !dbg !2894
  br i1 %105, label %108, label %106, !dbg !2895

106:                                              ; preds = %103
  %107 = load i32, ptr %0, align 4, !dbg !2896
  tail call void @Port_AssistRushLaunch(i32 noundef %107) #4, !dbg !2899
  tail call void @BtlAct_Request(ptr noundef nonnull %0, i32 noundef 213) #4, !dbg !2900
  br label %108, !dbg !2901

108:                                              ; preds = %106, %103
  %109 = tail call i32 @BtlAnim_PassedRatio(ptr noundef %0, float noundef 5.000000e-01) #4, !dbg !2902
  %110 = icmp eq i32 %109, 0, !dbg !2903
  br i1 %110, label %123, label %111, !dbg !2904

111:                                              ; preds = %108
  %112 = tail call i32 @Port_AssistRushLocal() #4, !dbg !2905
  %113 = icmp eq i32 %112, 0, !dbg !2906
  %114 = tail call i32 @BtlOpp_GetClashCountB(ptr noundef %0) #4, !dbg !2907
  br i1 %113, label %119, label %115, !dbg !2908

115:                                              ; preds = %111
    #dbg_value(i32 %114, !2742, !DIExpression(), !2909)
  %116 = load i32, ptr %0, align 4, !dbg !2910
    #dbg_value(i32 %116, !2744, !DIExpression(), !2909)
  %117 = tail call i32 @Port_AssistRushFinish(i32 noundef %116, i32 noundef %114, i32 noundef 600) #4, !dbg !2911
    #dbg_value(i32 %117, !2733, !DIExpression(), !2912)
    #dbg_value(ptr %0, !2745, !DIExpression(), !2912)
  %118 = tail call i32 @BtlMember_Damage(ptr noundef nonnull %0, i32 noundef %117, i32 noundef 395) #4, !dbg !2913
  br label %122, !dbg !2914

119:                                              ; preds = %111
  %120 = mul nsw i32 %114, 600, !dbg !2915
    #dbg_value(i32 %120, !2746, !DIExpression(), !2916)
    #dbg_value(ptr %0, !2748, !DIExpression(), !2916)
  %121 = tail call i32 @BtlMember_Damage(ptr noundef %0, i32 noundef %120, i32 noundef 8) #4, !dbg !2917
  br label %122

122:                                              ; preds = %119, %115
  tail call void @BtlChar_PlayVoice(ptr noundef %0, i32 noundef 26) #4, !dbg !2918
  br label %123, !dbg !2919

123:                                              ; preds = %122, %108
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 149) #4, !dbg !2920
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 150) #4, !dbg !2921
  br label %124, !dbg !2922

124:                                              ; preds = %99, %102, %32, %123, %97
  %125 = phi float [ 0.000000e+00, %32 ], [ %63, %97 ], [ 0.000000e+00, %102 ], [ 0.000000e+00, %99 ], [ 0.000000e+00, %123 ], !dbg !2837
    #dbg_value(float %125, !2729, !DIExpression(), !2749)
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef 2, i32 noundef 5, i32 noundef 2, float noundef %125, float noundef 1.000000e+04) #4, !dbg !2923
  tail call void @BtlMove_ApplyGravity(ptr noundef %0) #4, !dbg !2924
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 187) #4, !dbg !2925
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 296) #4, !dbg !2926
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 308) #4, !dbg !2927
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 238) #4, !dbg !2928
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 66) #4, !dbg !2929
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 67) #4, !dbg !2930
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 68) #4, !dbg !2931
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 69) #4, !dbg !2932
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 70) #4, !dbg !2933
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 145) #4, !dbg !2934
  br label %148, !dbg !2935

126:                                              ; preds = %2
  %127 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 197) #4, !dbg !2937
  %128 = icmp eq i32 %127, 0, !dbg !2940
  br i1 %128, label %130, label %129, !dbg !2941

129:                                              ; preds = %126
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 252) #4, !dbg !2942
  br label %130, !dbg !2944

130:                                              ; preds = %129, %126
  %131 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 198) #4, !dbg !2945
  %132 = icmp eq i32 %131, 0, !dbg !2947
  br i1 %132, label %134, label %133, !dbg !2948

133:                                              ; preds = %130
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 11) #4, !dbg !2949
  br label %134, !dbg !2951

134:                                              ; preds = %133, %130
  %135 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 199) #4, !dbg !2952
  %136 = icmp eq i32 %135, 0, !dbg !2954
  br i1 %136, label %139, label %137, !dbg !2955

137:                                              ; preds = %134
  tail call void @BtlAnim_Request(ptr noundef %0, i32 noundef 373, float noundef 0.000000e+00) #4, !dbg !2956
  %138 = getelementptr inbounds nuw i8, ptr %0, i64 3400, !dbg !2958
  store i32 0, ptr %138, align 4, !dbg !2959
  br label %139, !dbg !2960

139:                                              ; preds = %137, %134
  %140 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 200) #4, !dbg !2961
  %141 = icmp eq i32 %140, 0, !dbg !2963
  br i1 %141, label %148, label %142, !dbg !2964

142:                                              ; preds = %139
  tail call void @BtlAnim_Request(ptr noundef %0, i32 noundef 374, float noundef 0.000000e+00) #4, !dbg !2965
  br label %148, !dbg !2967

143:                                              ; preds = %2
  %144 = tail call i32 @BtlAct_GetRequested(ptr noundef %0) #4, !dbg !2968
  %145 = icmp eq i32 %144, 252, !dbg !2972
  br i1 %145, label %148, label %146, !dbg !2973

146:                                              ; preds = %143
  %147 = getelementptr inbounds nuw i8, ptr %0, i64 3664, !dbg !2974
  store i32 0, ptr %147, align 4, !dbg !2976
  br label %148, !dbg !2977

148:                                              ; preds = %142, %139, %124, %20, %2, %143, %146
  ret i32 undef, !dbg !2978
}

; Function Attrs: noimplicitfloat
declare !dbg !2979 dso_local void @BtlAnim_EnableHandle(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2980 dso_local void @BtlChar_RequestPlaceOnPath(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2981 dso_local i32 @BtlInput_IsPressed(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2982 dso_local void @BtlCharSnd_PlayCommonFar(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2983 dso_local i32 @BtlAct_GetRequested(ptr noundef) local_unnamed_addr #2

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #4 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #5 = { nounwind }
attributes #6 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!7}
!llvm.module.flags = !{!24, !25, !26, !27, !28, !29, !30}
!llvm.ident = !{!31}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(scope: null, file: !2, line: 1412, type: !3, isLocal: true, isDefinition: true)
!2 = !DIFile(filename: "src/battle/btl_act_e.c", directory: "/src")
!3 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 88, elements: !5)
!4 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!5 = !{!6}
!6 = !DISubrange(count: 11)
!7 = distinct !DICompileUnit(language: DW_LANG_C89, file: !8, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !9, globals: !23, splitDebugInlining: false, nameTableKind: None)
!8 = !DIFile(filename: "/src/src/battle/btl_act_e.c", directory: "/src")
!9 = !{!10, !13, !22}
!10 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !11, line: 21, baseType: !12)
!11 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!12 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!13 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !14, size: 32)
!14 = !DIDerivedType(tag: DW_TAG_typedef, name: "Vec4", file: !15, line: 13, baseType: !16)
!15 = !DIFile(filename: "include/sys/math3d.h", directory: "/src")
!16 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Vec4", file: !15, line: 8, size: 128, elements: !17)
!17 = !{!18, !19, !20, !21}
!18 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !16, file: !15, line: 9, baseType: !12, size: 32)
!19 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !16, file: !15, line: 10, baseType: !12, size: 32, offset: 32)
!20 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !16, file: !15, line: 11, baseType: !12, size: 32, offset: 64)
!21 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !16, file: !15, line: 12, baseType: !12, size: 32, offset: 96)
!22 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !10, size: 32)
!23 = !{!0}
!24 = !{i32 7, !"Dwarf Version", i32 4}
!25 = !{i32 2, !"Debug Info Version", i32 3}
!26 = !{i32 1, !"wchar_size", i32 2}
!27 = !{i32 8, !"PIC Level", i32 2}
!28 = !{i32 7, !"uwtable", i32 2}
!29 = !{i32 1, !"MaxTLSAlign", i32 65536}
!30 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!31 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!32 = distinct !DISubprogram(name: "BtlAct_DragonDashHandler", scope: !2, file: !2, line: 144, type: !33, scopeLine: 144, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !115, keyInstructions: true)
!33 = !DISubroutineType(types: !34)
!34 = !{!35, !37, !35}
!35 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !11, line: 17, baseType: !36)
!36 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!37 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !38, size: 64)
!38 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlActEChr", file: !39, line: 81, baseType: !40)
!39 = !DIFile(filename: "include/battle/btl_act_e.h", directory: "/src")
!40 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlActEChr", file: !39, line: 58, size: 45056, elements: !41)
!41 = !{!42, !43, !44, !45, !46, !52, !56, !60, !61, !65, !88, !89, !93, !94, !98, !99, !100, !101, !105, !106, !110, !111}
!42 = !DIDerivedType(tag: DW_TAG_member, name: "player", scope: !40, file: !39, line: 59, baseType: !35, size: 32)
!43 = !DIDerivedType(tag: DW_TAG_member, name: "pad", scope: !40, file: !39, line: 60, baseType: !35, size: 32, offset: 32)
!44 = !DIDerivedType(tag: DW_TAG_member, name: "side", scope: !40, file: !39, line: 61, baseType: !35, size: 32, offset: 64)
!45 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !40, file: !39, line: 62, baseType: !35, size: 32, offset: 96)
!46 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !40, file: !39, line: 63, baseType: !47, size: 7680, offset: 128)
!47 = !DICompositeType(tag: DW_TAG_array_type, baseType: !48, size: 7680, elements: !50)
!48 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !11, line: 14, baseType: !49)
!49 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!50 = !{!51}
!51 = !DISubrange(count: 960)
!52 = !DIDerivedType(tag: DW_TAG_member, name: "work", scope: !40, file: !39, line: 64, baseType: !53, size: 640, offset: 7808)
!53 = !DICompositeType(tag: DW_TAG_array_type, baseType: !35, size: 640, elements: !54)
!54 = !{!55}
!55 = !DISubrange(count: 20)
!56 = !DIDerivedType(tag: DW_TAG_member, name: "unk420", scope: !40, file: !39, line: 65, baseType: !57, size: 10784, offset: 8448)
!57 = !DICompositeType(tag: DW_TAG_array_type, baseType: !48, size: 10784, elements: !58)
!58 = !{!59}
!59 = !DISubrange(count: 1348)
!60 = !DIDerivedType(tag: DW_TAG_member, name: "actionFrame", scope: !40, file: !39, line: 66, baseType: !35, size: 32, offset: 19232)
!61 = !DIDerivedType(tag: DW_TAG_member, name: "unk968", scope: !40, file: !39, line: 67, baseType: !62, size: 7296, offset: 19264)
!62 = !DICompositeType(tag: DW_TAG_array_type, baseType: !48, size: 7296, elements: !63)
!63 = !{!64}
!64 = !DISubrange(count: 912)
!65 = !DIDerivedType(tag: DW_TAG_member, name: "attack", scope: !40, file: !39, line: 68, baseType: !66, size: 288, offset: 26560)
!66 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlActEAttack", file: !39, line: 49, baseType: !67)
!67 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlActEAttack", file: !39, line: 39, size: 288, elements: !68)
!68 = !{!69, !70, !76, !79, !83, !84, !85, !86, !87}
!69 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !67, file: !39, line: 40, baseType: !35, size: 32)
!70 = !DIDerivedType(tag: DW_TAG_member, name: "motion", scope: !67, file: !39, line: 41, baseType: !71, size: 32, offset: 32)
!71 = !DICompositeType(tag: DW_TAG_array_type, baseType: !72, size: 32, elements: !74)
!72 = !DIDerivedType(tag: DW_TAG_typedef, name: "s16", file: !11, line: 15, baseType: !73)
!73 = !DIBasicType(name: "short", size: 16, encoding: DW_ATE_signed)
!74 = !{!75}
!75 = !DISubrange(count: 2)
!76 = !DIDerivedType(tag: DW_TAG_member, name: "parts", scope: !67, file: !39, line: 42, baseType: !77, size: 8, offset: 64)
!77 = !DIDerivedType(tag: DW_TAG_typedef, name: "s8", file: !11, line: 13, baseType: !78)
!78 = !DIBasicType(name: "signed char", size: 8, encoding: DW_ATE_signed_char)
!79 = !DIDerivedType(tag: DW_TAG_member, name: "unk9", scope: !67, file: !39, line: 43, baseType: !80, size: 56, offset: 72)
!80 = !DICompositeType(tag: DW_TAG_array_type, baseType: !48, size: 56, elements: !81)
!81 = !{!82}
!82 = !DISubrange(count: 7)
!83 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !67, file: !39, line: 44, baseType: !10, size: 32, offset: 128)
!84 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !67, file: !39, line: 45, baseType: !10, size: 32, offset: 160)
!85 = !DIDerivedType(tag: DW_TAG_member, name: "unk18", scope: !67, file: !39, line: 46, baseType: !10, size: 32, offset: 192)
!86 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C", scope: !67, file: !39, line: 47, baseType: !10, size: 32, offset: 224)
!87 = !DIDerivedType(tag: DW_TAG_member, name: "unk20", scope: !67, file: !39, line: 48, baseType: !35, size: 32, offset: 256)
!88 = !DIDerivedType(tag: DW_TAG_member, name: "nextAttack", scope: !40, file: !39, line: 69, baseType: !66, size: 288, offset: 26848)
!89 = !DIDerivedType(tag: DW_TAG_member, name: "unkD40", scope: !40, file: !39, line: 70, baseType: !90, size: 64, offset: 27136)
!90 = !DICompositeType(tag: DW_TAG_array_type, baseType: !48, size: 64, elements: !91)
!91 = !{!92}
!92 = !DISubrange(count: 8)
!93 = !DIDerivedType(tag: DW_TAG_member, name: "unkD48", scope: !40, file: !39, line: 71, baseType: !35, size: 32, offset: 27200)
!94 = !DIDerivedType(tag: DW_TAG_member, name: "unkD4C", scope: !40, file: !39, line: 72, baseType: !95, size: 2080, offset: 27232)
!95 = !DICompositeType(tag: DW_TAG_array_type, baseType: !48, size: 2080, elements: !96)
!96 = !{!97}
!97 = !DISubrange(count: 260)
!98 = !DIDerivedType(tag: DW_TAG_member, name: "clashCountB", scope: !40, file: !39, line: 73, baseType: !35, size: 32, offset: 29312)
!99 = !DIDerivedType(tag: DW_TAG_member, name: "unkE54", scope: !40, file: !39, line: 74, baseType: !35, size: 32, offset: 29344)
!100 = !DIDerivedType(tag: DW_TAG_member, name: "unkE58", scope: !40, file: !39, line: 75, baseType: !35, size: 32, offset: 29376)
!101 = !DIDerivedType(tag: DW_TAG_member, name: "unkE5C", scope: !40, file: !39, line: 76, baseType: !102, size: 3232, offset: 29408)
!102 = !DICompositeType(tag: DW_TAG_array_type, baseType: !48, size: 3232, elements: !103)
!103 = !{!104}
!104 = !DISubrange(count: 404)
!105 = !DIDerivedType(tag: DW_TAG_member, name: "unkFF0", scope: !40, file: !39, line: 77, baseType: !35, size: 32, offset: 32640)
!106 = !DIDerivedType(tag: DW_TAG_member, name: "unkFF4", scope: !40, file: !39, line: 78, baseType: !107, size: 5152, offset: 32672)
!107 = !DICompositeType(tag: DW_TAG_array_type, baseType: !48, size: 5152, elements: !108)
!108 = !{!109}
!109 = !DISubrange(count: 644)
!110 = !DIDerivedType(tag: DW_TAG_member, name: "injected", scope: !40, file: !39, line: 79, baseType: !35, size: 32, offset: 37824)
!111 = !DIDerivedType(tag: DW_TAG_member, name: "unk127C", scope: !40, file: !39, line: 80, baseType: !112, size: 7200, offset: 37856)
!112 = !DICompositeType(tag: DW_TAG_array_type, baseType: !48, size: 7200, elements: !113)
!113 = !{!114}
!114 = !DISubrange(count: 900)
!115 = !{!116, !117, !118, !120, !121, !122, !123, !124, !127, !134, !135, !141, !142, !144}
!116 = !DILocalVariable(name: "chr", arg: 1, scope: !32, file: !2, line: 144, type: !37)
!117 = !DILocalVariable(name: "phase", arg: 2, scope: !32, file: !2, line: 144, type: !35)
!118 = !DILocalVariable(name: "counter", scope: !32, file: !2, line: 145, type: !119)
!119 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !35, size: 32)
!120 = !DILocalVariable(name: "flag", scope: !32, file: !2, line: 146, type: !35)
!121 = !DILocalVariable(name: "speed", scope: !32, file: !2, line: 147, type: !10)
!122 = !DILocalVariable(name: "turn", scope: !32, file: !2, line: 148, type: !10)
!123 = !DILocalVariable(name: "vspeed", scope: !32, file: !2, line: 149, type: !10)
!124 = !DILocalVariable(name: "anim", scope: !125, file: !2, line: 152, type: !35)
!125 = distinct !DILexicalBlock(scope: !126, file: !2, line: 151, column: 21)
!126 = distinct !DILexicalBlock(scope: !32, file: !2, line: 151, column: 9)
!127 = !DILocalVariable(name: "__r2l1", scope: !128, file: !2, line: 181, type: !35)
!128 = distinct !DILexicalBlock(scope: !129, file: !2, line: 181, column: 22)
!129 = distinct !DILexicalBlock(scope: !130, file: !2, line: 180, column: 41)
!130 = distinct !DILexicalBlock(scope: !131, file: !2, line: 180, column: 21)
!131 = distinct !DILexicalBlock(scope: !132, file: !2, line: 172, column: 37)
!132 = distinct !DILexicalBlock(scope: !133, file: !2, line: 170, column: 21)
!133 = distinct !DILexicalBlock(scope: !32, file: !2, line: 170, column: 9)
!134 = !DILocalVariable(name: "__r2l2", scope: !128, file: !2, line: 181, type: !37)
!135 = !DILocalVariable(name: "__r2l3", scope: !136, file: !2, line: 239, type: !35)
!136 = distinct !DILexicalBlock(scope: !137, file: !2, line: 239, column: 22)
!137 = distinct !DILexicalBlock(scope: !138, file: !2, line: 239, column: 21)
!138 = distinct !DILexicalBlock(scope: !139, file: !2, line: 226, column: 37)
!139 = distinct !DILexicalBlock(scope: !140, file: !2, line: 225, column: 21)
!140 = distinct !DILexicalBlock(scope: !32, file: !2, line: 225, column: 9)
!141 = !DILocalVariable(name: "__r2l4", scope: !136, file: !2, line: 239, type: !37)
!142 = !DILocalVariable(name: "__r2l5", scope: !143, file: !2, line: 283, type: !35)
!143 = distinct !DILexicalBlock(scope: !139, file: !2, line: 283, column: 10)
!144 = !DILocalVariable(name: "__r2l6", scope: !143, file: !2, line: 283, type: !37)
!145 = !DILocation(line: 0, scope: !32)
!146 = !DILocation(line: 145, column: 42, scope: !32)
!147 = !DILocation(line: 145, column: 37, scope: !32, atomGroup: 1, atomRank: 3)
!148 = !DILocation(line: 145, column: 36, scope: !32, atomGroup: 1, atomRank: 2)
!149 = !DILocation(line: 151, column: 15, scope: !126, atomGroup: 2, atomRank: 1)
!150 = !DILocation(line: 154, column: 17, scope: !125, atomGroup: 3, atomRank: 2)
!151 = !DILocation(line: 154, column: 9, scope: !125, atomGroup: 3, atomRank: 1)
!152 = !DILocation(line: 0, scope: !153)
!153 = distinct !DILexicalBlock(scope: !125, file: !2, line: 154, column: 38)
!154 = !DILocation(line: 0, scope: !125)
!155 = !DILocation(line: 163, column: 18, scope: !156)
!156 = distinct !DILexicalBlock(scope: !125, file: !2, line: 163, column: 13)
!157 = !DILocation(line: 163, column: 25, scope: !156, atomGroup: 8, atomRank: 2)
!158 = !DILocation(line: 163, column: 25, scope: !156, atomGroup: 8, atomRank: 1)
!159 = !DILocation(line: 166, column: 9, scope: !125)
!160 = !DILocation(line: 167, column: 9, scope: !125)
!161 = !DILocation(line: 168, column: 9, scope: !125)
!162 = !DILocation(line: 170, column: 15, scope: !133, atomGroup: 10, atomRank: 1)
!163 = !DILocation(line: 172, column: 17, scope: !132, atomGroup: 12, atomRank: 2)
!164 = !DILocation(line: 172, column: 9, scope: !132, atomGroup: 12, atomRank: 1)
!165 = !DILocation(line: 175, column: 17, scope: !131)
!166 = !DILocation(line: 177, column: 17, scope: !131, atomGroup: 14, atomRank: 1)
!167 = !DILocation(line: 179, column: 17, scope: !131)
!168 = !DILocation(line: 180, column: 21, scope: !130)
!169 = !DILocation(line: 180, column: 21, scope: !130, atomGroup: 15, atomRank: 2)
!170 = !DILocation(line: 180, column: 21, scope: !130, atomGroup: 15, atomRank: 1)
!171 = !DILocation(line: 181, column: 46, scope: !128, atomGroup: 16, atomRank: 2)
!172 = !DILocation(line: 0, scope: !128)
!173 = !DILocation(line: 181, column: 103, scope: !128)
!174 = !DILocation(line: 182, column: 21, scope: !129)
!175 = !DILocation(line: 183, column: 17, scope: !129)
!176 = !DILocation(line: 184, column: 21, scope: !177)
!177 = distinct !DILexicalBlock(scope: !130, file: !2, line: 183, column: 24)
!178 = !DILocation(line: 190, column: 21, scope: !179)
!179 = distinct !DILexicalBlock(scope: !131, file: !2, line: 190, column: 21)
!180 = !DILocation(line: 190, column: 21, scope: !179, atomGroup: 20, atomRank: 2)
!181 = !DILocation(line: 190, column: 21, scope: !179, atomGroup: 20, atomRank: 1)
!182 = !DILocation(line: 191, column: 21, scope: !183)
!183 = distinct !DILexicalBlock(scope: !179, file: !2, line: 190, column: 46)
!184 = !DILocation(line: 192, column: 21, scope: !183)
!185 = !DILocation(line: 192, column: 42, scope: !183)
!186 = !DILocation(line: 192, column: 48, scope: !183, atomGroup: 21, atomRank: 1)
!187 = !DILocation(line: 193, column: 17, scope: !183)
!188 = !DILocation(line: 198, column: 21, scope: !189, atomGroup: 25, atomRank: 2)
!189 = distinct !DILexicalBlock(scope: !190, file: !2, line: 197, column: 19)
!190 = distinct !DILexicalBlock(scope: !132, file: !2, line: 197, column: 13)
!191 = !DILocation(line: 199, column: 20, scope: !189, atomGroup: 26, atomRank: 2)
!192 = !DILocation(line: 200, column: 22, scope: !189, atomGroup: 27, atomRank: 2)
!193 = !DILocation(line: 201, column: 13, scope: !189)
!194 = !DILocation(line: 202, column: 13, scope: !189)
!195 = !DILocation(line: 203, column: 13, scope: !189)
!196 = !DILocation(line: 204, column: 13, scope: !189)
!197 = !DILocation(line: 205, column: 13, scope: !189)
!198 = !DILocation(line: 206, column: 17, scope: !199)
!199 = distinct !DILexicalBlock(scope: !189, file: !2, line: 206, column: 17)
!200 = !DILocation(line: 206, column: 17, scope: !199, atomGroup: 28, atomRank: 2)
!201 = !DILocation(line: 206, column: 17, scope: !199, atomGroup: 28, atomRank: 1)
!202 = !DILocation(line: 207, column: 43, scope: !203)
!203 = distinct !DILexicalBlock(scope: !199, file: !2, line: 206, column: 46)
!204 = !DILocation(line: 207, column: 17, scope: !203)
!205 = !DILocation(line: 208, column: 13, scope: !203)
!206 = !DILocation(line: 208, column: 24, scope: !207)
!207 = distinct !DILexicalBlock(scope: !199, file: !2, line: 208, column: 24)
!208 = !DILocation(line: 208, column: 24, scope: !207, atomGroup: 29, atomRank: 2)
!209 = !DILocation(line: 208, column: 24, scope: !207, atomGroup: 29, atomRank: 1)
!210 = !DILocation(line: 209, column: 17, scope: !211)
!211 = distinct !DILexicalBlock(scope: !207, file: !2, line: 208, column: 54)
!212 = !DILocation(line: 210, column: 13, scope: !211)
!213 = !DILocation(line: 211, column: 17, scope: !214)
!214 = distinct !DILexicalBlock(scope: !207, file: !2, line: 210, column: 20)
!215 = !DILocation(line: 213, column: 13, scope: !189)
!216 = !DILocation(line: 214, column: 13, scope: !189)
!217 = !DILocation(line: 215, column: 13, scope: !189)
!218 = !DILocation(line: 216, column: 13, scope: !189)
!219 = !DILocation(line: 217, column: 9, scope: !189)
!220 = !DILocation(line: 218, column: 13, scope: !221)
!221 = distinct !DILexicalBlock(scope: !190, file: !2, line: 217, column: 16)
!222 = !DILocation(line: 219, column: 13, scope: !221)
!223 = !DILocation(line: 221, column: 9, scope: !132)
!224 = !DILocation(line: 222, column: 9, scope: !132)
!225 = !DILocation(line: 223, column: 9, scope: !132)
!226 = !DILocation(line: 225, column: 15, scope: !140, atomGroup: 30, atomRank: 1)
!227 = !DILocation(line: 226, column: 17, scope: !139, atomGroup: 31, atomRank: 2)
!228 = !DILocation(line: 226, column: 9, scope: !139, atomGroup: 31, atomRank: 1)
!229 = !DILocation(line: 231, column: 24, scope: !138)
!230 = !DILocation(line: 231, column: 57, scope: !138, atomGroup: 33, atomRank: 3)
!231 = !DILocation(line: 232, column: 34, scope: !232)
!232 = distinct !DILexicalBlock(scope: !138, file: !2, line: 232, column: 21)
!233 = !DILocation(line: 232, column: 55, scope: !232)
!234 = !DILocation(line: 232, column: 21, scope: !232)
!235 = !DILocation(line: 232, column: 62, scope: !232, atomGroup: 34, atomRank: 2)
!236 = !DILocation(line: 232, column: 62, scope: !232, atomGroup: 34, atomRank: 1)
!237 = !DILocation(line: 233, column: 25, scope: !238)
!238 = distinct !DILexicalBlock(scope: !239, file: !2, line: 233, column: 25)
!239 = distinct !DILexicalBlock(scope: !232, file: !2, line: 232, column: 79)
!240 = !DILocation(line: 233, column: 25, scope: !238, atomGroup: 35, atomRank: 2)
!241 = !DILocation(line: 233, column: 36, scope: !238, atomGroup: 36, atomRank: 2)
!242 = !DILocation(line: 233, column: 36, scope: !238, atomGroup: 36, atomRank: 1)
!243 = !DILocation(line: 0, scope: !232)
!244 = !DILocation(line: 239, column: 46, scope: !136, atomGroup: 39, atomRank: 2)
!245 = !DILocation(line: 0, scope: !136)
!246 = !DILocation(line: 239, column: 107, scope: !136)
!247 = !DILocation(line: 239, column: 21, scope: !137, atomGroup: 41, atomRank: 2)
!248 = !DILocation(line: 242, column: 21, scope: !249)
!249 = distinct !DILexicalBlock(scope: !138, file: !2, line: 242, column: 21)
!250 = !DILocation(line: 242, column: 21, scope: !249, atomGroup: 43, atomRank: 2)
!251 = !DILocation(line: 242, column: 21, scope: !249, atomGroup: 43, atomRank: 1)
!252 = !DILocation(line: 243, column: 21, scope: !253)
!253 = distinct !DILexicalBlock(scope: !249, file: !2, line: 242, column: 56)
!254 = !DILocation(line: 244, column: 17, scope: !253)
!255 = !DILocation(line: 245, column: 21, scope: !256)
!256 = distinct !DILexicalBlock(scope: !138, file: !2, line: 245, column: 21)
!257 = !DILocation(line: 245, column: 21, scope: !256, atomGroup: 44, atomRank: 2)
!258 = !DILocation(line: 245, column: 21, scope: !256, atomGroup: 44, atomRank: 1)
!259 = !DILocation(line: 246, column: 21, scope: !260)
!260 = distinct !DILexicalBlock(scope: !256, file: !2, line: 245, column: 56)
!261 = !DILocation(line: 247, column: 34, scope: !260)
!262 = !DILocation(line: 247, column: 34, scope: !260, atomGroup: 45, atomRank: 2)
!263 = !DILocation(line: 247, column: 34, scope: !260, atomGroup: 45, atomRank: 1)
!264 = !DILocation(line: 248, column: 17, scope: !260)
!265 = !DILocation(line: 249, column: 21, scope: !266)
!266 = distinct !DILexicalBlock(scope: !138, file: !2, line: 249, column: 21)
!267 = !DILocation(line: 249, column: 21, scope: !266, atomGroup: 46, atomRank: 2)
!268 = !DILocation(line: 249, column: 21, scope: !266, atomGroup: 46, atomRank: 1)
!269 = !DILocation(line: 250, column: 21, scope: !270)
!270 = distinct !DILexicalBlock(scope: !266, file: !2, line: 249, column: 56)
!271 = !DILocation(line: 251, column: 34, scope: !270)
!272 = !DILocation(line: 251, column: 34, scope: !270, atomGroup: 47, atomRank: 2)
!273 = !DILocation(line: 251, column: 34, scope: !270, atomGroup: 47, atomRank: 1)
!274 = !DILocation(line: 252, column: 17, scope: !270)
!275 = !DILocation(line: 253, column: 21, scope: !276, atomGroup: 48, atomRank: 1)
!276 = distinct !DILexicalBlock(scope: !138, file: !2, line: 253, column: 21)
!277 = !DILocation(line: 254, column: 21, scope: !278)
!278 = distinct !DILexicalBlock(scope: !276, file: !2, line: 253, column: 27)
!279 = !DILocation(line: 255, column: 21, scope: !278)
!280 = !DILocation(line: 255, column: 42, scope: !278)
!281 = !DILocation(line: 255, column: 48, scope: !278)
!282 = !DILocation(line: 255, column: 48, scope: !278, atomGroup: 49, atomRank: 2)
!283 = !DILocation(line: 255, column: 48, scope: !278, atomGroup: 49, atomRank: 1)
!284 = !DILocation(line: 256, column: 17, scope: !278)
!285 = !DILocation(line: 259, column: 21, scope: !286)
!286 = distinct !DILexicalBlock(scope: !138, file: !2, line: 259, column: 21)
!287 = !DILocation(line: 259, column: 21, scope: !286, atomGroup: 51, atomRank: 2)
!288 = !DILocation(line: 259, column: 21, scope: !286, atomGroup: 51, atomRank: 1)
!289 = !DILocation(line: 260, column: 21, scope: !290)
!290 = distinct !DILexicalBlock(scope: !286, file: !2, line: 259, column: 55)
!291 = !DILocation(line: 260, column: 42, scope: !290)
!292 = !DILocation(line: 260, column: 48, scope: !290, atomGroup: 52, atomRank: 1)
!293 = !DILocation(line: 261, column: 17, scope: !290)
!294 = !DILocation(line: 264, column: 21, scope: !295)
!295 = distinct !DILexicalBlock(scope: !138, file: !2, line: 264, column: 21)
!296 = !DILocation(line: 264, column: 21, scope: !295, atomGroup: 54, atomRank: 2)
!297 = !DILocation(line: 264, column: 21, scope: !295, atomGroup: 54, atomRank: 1)
!298 = !DILocation(line: 265, column: 34, scope: !299)
!299 = distinct !DILexicalBlock(scope: !295, file: !2, line: 264, column: 56)
!300 = !DILocation(line: 265, column: 34, scope: !299, atomGroup: 55, atomRank: 2)
!301 = !DILocation(line: 265, column: 34, scope: !299, atomGroup: 55, atomRank: 1)
!302 = !DILocation(line: 266, column: 17, scope: !299)
!303 = !DILocation(line: 267, column: 21, scope: !304)
!304 = distinct !DILexicalBlock(scope: !138, file: !2, line: 267, column: 21)
!305 = !DILocation(line: 267, column: 21, scope: !304, atomGroup: 56, atomRank: 2)
!306 = !DILocation(line: 267, column: 21, scope: !304, atomGroup: 56, atomRank: 1)
!307 = !DILocation(line: 268, column: 34, scope: !308)
!308 = distinct !DILexicalBlock(scope: !304, file: !2, line: 267, column: 56)
!309 = !DILocation(line: 268, column: 34, scope: !308, atomGroup: 57, atomRank: 2)
!310 = !DILocation(line: 268, column: 34, scope: !308, atomGroup: 57, atomRank: 1)
!311 = !DILocation(line: 269, column: 17, scope: !308)
!312 = !DILocation(line: 270, column: 21, scope: !313)
!313 = distinct !DILexicalBlock(scope: !138, file: !2, line: 270, column: 21)
!314 = !DILocation(line: 270, column: 46, scope: !313, atomGroup: 58, atomRank: 2)
!315 = !DILocation(line: 270, column: 46, scope: !313, atomGroup: 58, atomRank: 1)
!316 = !DILocation(line: 271, column: 25, scope: !317)
!317 = distinct !DILexicalBlock(scope: !318, file: !2, line: 271, column: 25)
!318 = distinct !DILexicalBlock(scope: !313, file: !2, line: 270, column: 63)
!319 = !DILocation(line: 271, column: 38, scope: !317)
!320 = !DILocation(line: 271, column: 38, scope: !317, atomGroup: 59, atomRank: 2)
!321 = !DILocation(line: 271, column: 38, scope: !317, atomGroup: 59, atomRank: 1)
!322 = !DILocation(line: 272, column: 29, scope: !323)
!323 = distinct !DILexicalBlock(scope: !324, file: !2, line: 272, column: 29)
!324 = distinct !DILexicalBlock(scope: !317, file: !2, line: 271, column: 43)
!325 = !DILocation(line: 272, column: 29, scope: !323, atomGroup: 60, atomRank: 2)
!326 = !DILocation(line: 272, column: 29, scope: !323, atomGroup: 60, atomRank: 1)
!327 = !DILocation(line: 273, column: 29, scope: !328)
!328 = distinct !DILexicalBlock(scope: !323, file: !2, line: 272, column: 55)
!329 = !DILocation(line: 274, column: 25, scope: !328)
!330 = !DILocation(line: 276, column: 25, scope: !331)
!331 = distinct !DILexicalBlock(scope: !318, file: !2, line: 276, column: 25)
!332 = !DILocation(line: 276, column: 38, scope: !331)
!333 = !DILocation(line: 276, column: 38, scope: !331, atomGroup: 61, atomRank: 2)
!334 = !DILocation(line: 276, column: 38, scope: !331, atomGroup: 61, atomRank: 1)
!335 = !DILocation(line: 277, column: 25, scope: !336)
!336 = distinct !DILexicalBlock(scope: !331, file: !2, line: 276, column: 43)
!337 = !DILocation(line: 278, column: 21, scope: !336)
!338 = !DILocation(line: 282, column: 9, scope: !139)
!339 = !DILocation(line: 283, column: 34, scope: !143, atomGroup: 63, atomRank: 2)
!340 = !DILocation(line: 0, scope: !143)
!341 = !DILocation(line: 283, column: 86, scope: !143)
!342 = !DILocation(line: 284, column: 5, scope: !139)
!343 = !DILocation(line: 285, column: 1, scope: !32, atomGroup: 65, atomRank: 1)
!344 = !DISubprogram(name: "BtlAct_GetPrev", scope: !2, file: !2, line: 120, type: !345, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!345 = !DISubroutineType(types: !346)
!346 = !{!35, !37}
!347 = !DISubprogram(name: "BtlAnim_Play", scope: !2, file: !2, line: 95, type: !348, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!348 = !DISubroutineType(types: !349)
!349 = !{null, !37, !35, !10}
!350 = !DISubprogram(name: "BtlChar_SetHeldFlag", scope: !2, file: !2, line: 53, type: !351, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!351 = !DISubroutineType(types: !352)
!352 = !{null, !37, !35}
!353 = !DISubprogram(name: "BtlMove_TurnYaw", scope: !2, file: !2, line: 106, type: !348, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!354 = !DISubprogram(name: "BtlAnim_GetId", scope: !2, file: !2, line: 97, type: !345, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!355 = !DISubprogram(name: "BtlAnim_AdvanceThen", scope: !2, file: !2, line: 102, type: !356, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!356 = !DISubroutineType(types: !357)
!357 = !{!35, !37, !35, !10, !35}
!358 = !DISubprogram(name: "BtlAnim_AdvanceLoop", scope: !2, file: !2, line: 103, type: !351, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!359 = !DISubprogram(name: "BtlAnim_IsNew", scope: !2, file: !2, line: 104, type: !345, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!360 = !DISubprogram(name: "BtlParam_GetDashSound", scope: !2, file: !2, line: 133, type: !345, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!361 = !DISubprogram(name: "BtlCharSnd_PlayCommon", scope: !2, file: !2, line: 59, type: !351, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!362 = !DISubprogram(name: "BtlChar_Vibrate", scope: !2, file: !2, line: 56, type: !363, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!363 = !DISubroutineType(types: !364)
!364 = !{null, !37, !10, !10}
!365 = !DISubprogram(name: "BtlChar_SetVibration", scope: !2, file: !2, line: 57, type: !363, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!366 = !DISubprogram(name: "BtlAnim_Advance", scope: !2, file: !2, line: 101, type: !33, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!367 = !DISubprogram(name: "BtlAct_Request", scope: !2, file: !2, line: 117, type: !351, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!368 = !DISubprogram(name: "BtlChar_GetPos", scope: !2, file: !2, line: 49, type: !369, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!369 = !DISubroutineType(types: !370)
!370 = !{!371, !37}
!371 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !372, size: 64)
!372 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlActEPose", file: !39, line: 25, baseType: !373)
!373 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlActEPose", file: !39, line: 14, size: 1280, elements: !374)
!374 = !{!375, !376, !377, !381, !382, !386, !387, !388, !389, !390}
!375 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !373, file: !39, line: 15, baseType: !14, size: 128)
!376 = !DIDerivedType(tag: DW_TAG_member, name: "rot", scope: !373, file: !39, line: 16, baseType: !14, size: 128, offset: 128)
!377 = !DIDerivedType(tag: DW_TAG_member, name: "unk20", scope: !373, file: !39, line: 17, baseType: !378, size: 256, offset: 256)
!378 = !DICompositeType(tag: DW_TAG_array_type, baseType: !48, size: 256, elements: !379)
!379 = !{!380}
!380 = !DISubrange(count: 32)
!381 = !DIDerivedType(tag: DW_TAG_member, name: "unk40", scope: !373, file: !39, line: 18, baseType: !14, size: 128, offset: 512)
!382 = !DIDerivedType(tag: DW_TAG_member, name: "unk50", scope: !373, file: !39, line: 19, baseType: !383, size: 384, offset: 640)
!383 = !DICompositeType(tag: DW_TAG_array_type, baseType: !48, size: 384, elements: !384)
!384 = !{!385}
!385 = !DISubrange(count: 48)
!386 = !DIDerivedType(tag: DW_TAG_member, name: "vel", scope: !373, file: !39, line: 20, baseType: !14, size: 128, offset: 1024)
!387 = !DIDerivedType(tag: DW_TAG_member, name: "speed", scope: !373, file: !39, line: 21, baseType: !10, size: 32, offset: 1152)
!388 = !DIDerivedType(tag: DW_TAG_member, name: "facing", scope: !373, file: !39, line: 22, baseType: !10, size: 32, offset: 1184)
!389 = !DIDerivedType(tag: DW_TAG_member, name: "unk98", scope: !373, file: !39, line: 23, baseType: !10, size: 32, offset: 1216)
!390 = !DIDerivedType(tag: DW_TAG_member, name: "unk9C", scope: !373, file: !39, line: 24, baseType: !10, size: 32, offset: 1248)
!391 = !DISubprogram(name: "BtlMoveParam_GetSpeed", scope: !2, file: !2, line: 134, type: !392, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!392 = !DISubroutineType(types: !393)
!393 = !{!10, !37, !35}
!394 = !DISubprogram(name: "BtlMoveParam_GetTurnRate", scope: !2, file: !2, line: 136, type: !392, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!395 = !DISubprogram(name: "BtlMove_TurnPitch", scope: !2, file: !2, line: 107, type: !348, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!396 = !DISubprogram(name: "BtlMove_TurnModelYaw", scope: !2, file: !2, line: 108, type: !363, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!397 = !DISubprogram(name: "BtlMove_SetDirection", scope: !2, file: !2, line: 109, type: !351, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!398 = !DISubprogram(name: "BtlMove_Advance", scope: !2, file: !2, line: 110, type: !363, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!399 = !DISubprogram(name: "BtlInput_IsHeld", scope: !2, file: !2, line: 61, type: !400, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!400 = !DISubroutineType(types: !401)
!401 = !{!35, !37, !402}
!402 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !11, line: 18, baseType: !403)
!403 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!404 = !DISubprogram(name: "BtlMove_MoveVertical", scope: !2, file: !2, line: 112, type: !363, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!405 = !DISubprogram(name: "BtlMove_ApplyGravity", scope: !2, file: !2, line: 113, type: !406, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!406 = !DISubroutineType(types: !407)
!407 = !{null, !37}
!408 = !DISubprogram(name: "BtlChar_SetFlag", scope: !2, file: !2, line: 52, type: !351, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!409 = !DISubprogram(name: "BtlChar_SetFxBit", scope: !2, file: !2, line: 58, type: !351, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!410 = !DISubprogram(name: "BtlMove_Step", scope: !2, file: !2, line: 111, type: !411, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!411 = !DISubroutineType(types: !412)
!412 = !{null, !37, !35, !35, !35, !10, !10}
!413 = !DISubprogram(name: "BtlMove_RequestOrbit", scope: !2, file: !2, line: 115, type: !363, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!414 = !DISubprogram(name: "BtlMove_IsBlockedByOpponent", scope: !2, file: !2, line: 114, type: !345, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!415 = !DISubprogram(name: "Vec3_Length", scope: !2, file: !2, line: 22, type: !416, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!416 = !DISubroutineType(types: !417)
!417 = !{!10, !418}
!418 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !14, size: 64)
!419 = !DISubprogram(name: "BtlMoveParam_GetKiCost", scope: !2, file: !2, line: 135, type: !33, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!420 = !DISubprogram(name: "BtlMember_SpendKi", scope: !2, file: !2, line: 64, type: !421, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!421 = !DISubroutineType(types: !422)
!422 = !{!35, !37, !35, !35}
!423 = !DISubprogram(name: "BtlInput_TestAction", scope: !2, file: !2, line: 62, type: !421, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!424 = !DISubprogram(name: "BtlAnim_Request", scope: !2, file: !2, line: 96, type: !348, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!425 = !DISubprogram(name: "BtlAnim_GetProgress", scope: !2, file: !2, line: 98, type: !426, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!426 = !DISubroutineType(types: !427)
!427 = !{!10, !37}
!428 = !DISubprogram(name: "BtlChar_TestFlag", scope: !2, file: !2, line: 51, type: !33, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!429 = !DISubprogram(name: "BtlDecide_Main", scope: !2, file: !2, line: 126, type: !351, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!430 = !DISubprogram(name: "BtlAct_GetQueued", scope: !2, file: !2, line: 121, type: !345, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!431 = distinct !DISubprogram(name: "BtlAct_StepHandler", scope: !2, file: !2, line: 291, type: !33, scopeLine: 291, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !432, keyInstructions: true)
!432 = !{!433, !434, !435, !436, !437, !438, !439, !445, !446, !450}
!433 = !DILocalVariable(name: "chr", arg: 1, scope: !431, file: !2, line: 291, type: !37)
!434 = !DILocalVariable(name: "phase", arg: 2, scope: !431, file: !2, line: 291, type: !35)
!435 = !DILocalVariable(name: "voice", scope: !431, file: !2, line: 292, type: !35)
!436 = !DILocalVariable(name: "anim", scope: !431, file: !2, line: 293, type: !35)
!437 = !DILocalVariable(name: "yaw", scope: !431, file: !2, line: 294, type: !10)
!438 = !DILocalVariable(name: "speed", scope: !431, file: !2, line: 295, type: !10)
!439 = !DILocalVariable(name: "__r2l7", scope: !440, file: !2, line: 393, type: !35)
!440 = distinct !DILexicalBlock(scope: !441, file: !2, line: 393, column: 14)
!441 = distinct !DILexicalBlock(scope: !442, file: !2, line: 386, column: 27)
!442 = distinct !DILexicalBlock(scope: !443, file: !2, line: 386, column: 13)
!443 = distinct !DILexicalBlock(scope: !444, file: !2, line: 380, column: 21)
!444 = distinct !DILexicalBlock(scope: !431, file: !2, line: 380, column: 9)
!445 = !DILocalVariable(name: "__r2l8", scope: !440, file: !2, line: 393, type: !37)
!446 = !DILocalVariable(name: "__r2l9", scope: !447, file: !2, line: 400, type: !35)
!447 = distinct !DILexicalBlock(scope: !448, file: !2, line: 400, column: 14)
!448 = distinct !DILexicalBlock(scope: !449, file: !2, line: 399, column: 45)
!449 = distinct !DILexicalBlock(scope: !443, file: !2, line: 399, column: 13)
!450 = !DILocalVariable(name: "__r2l10", scope: !447, file: !2, line: 400, type: !37)
!451 = !DILocation(line: 0, scope: !431)
!452 = !DILocation(line: 297, column: 15, scope: !453, atomGroup: 1, atomRank: 1)
!453 = distinct !DILexicalBlock(scope: !431, file: !2, line: 297, column: 9)
!454 = !DILocation(line: 300, column: 13, scope: !455)
!455 = distinct !DILexicalBlock(scope: !456, file: !2, line: 300, column: 13)
!456 = distinct !DILexicalBlock(scope: !453, file: !2, line: 297, column: 21)
!457 = !DILocation(line: 300, column: 35, scope: !455, atomGroup: 4, atomRank: 2)
!458 = !DILocation(line: 300, column: 35, scope: !455, atomGroup: 4, atomRank: 1)
!459 = !DILocation(line: 301, column: 13, scope: !460)
!460 = distinct !DILexicalBlock(scope: !455, file: !2, line: 300, column: 52)
!461 = !DILocation(line: 302, column: 9, scope: !460)
!462 = !DILocation(line: 303, column: 15, scope: !456, atomGroup: 5, atomRank: 2)
!463 = !DILocation(line: 304, column: 17, scope: !456, atomGroup: 6, atomRank: 2)
!464 = !DILocation(line: 304, column: 9, scope: !456, atomGroup: 6, atomRank: 1)
!465 = !DILocation(line: 306, column: 24, scope: !466)
!466 = distinct !DILexicalBlock(scope: !456, file: !2, line: 304, column: 41)
!467 = !DILocation(line: 306, column: 24, scope: !466, atomGroup: 7, atomRank: 2)
!468 = !DILocation(line: 309, column: 17, scope: !466, atomGroup: 10, atomRank: 1)
!469 = !DILocation(line: 311, column: 24, scope: !466)
!470 = !DILocation(line: 311, column: 24, scope: !466, atomGroup: 11, atomRank: 2)
!471 = !DILocation(line: 314, column: 17, scope: !466, atomGroup: 14, atomRank: 1)
!472 = !DILocation(line: 316, column: 24, scope: !466)
!473 = !DILocation(line: 316, column: 24, scope: !466, atomGroup: 15, atomRank: 2)
!474 = !DILocation(line: 319, column: 17, scope: !466, atomGroup: 18, atomRank: 1)
!475 = !DILocation(line: 0, scope: !466)
!476 = !DILocation(line: 321, column: 9, scope: !456)
!477 = !DILocation(line: 0, scope: !456)
!478 = !DILocation(line: 322, column: 38, scope: !456, atomGroup: 19, atomRank: 2)
!479 = !DILocation(line: 322, column: 9, scope: !456)
!480 = !DILocation(line: 322, column: 30, scope: !456)
!481 = !DILocation(line: 322, column: 36, scope: !456, atomGroup: 19, atomRank: 1)
!482 = !DILocation(line: 323, column: 9, scope: !456)
!483 = !DILocation(line: 323, column: 34, scope: !456)
!484 = !DILocation(line: 323, column: 36, scope: !456, atomGroup: 20, atomRank: 1)
!485 = !DILocation(line: 324, column: 38, scope: !456, atomGroup: 21, atomRank: 2)
!486 = !DILocation(line: 324, column: 9, scope: !456)
!487 = !DILocation(line: 324, column: 34, scope: !456)
!488 = !DILocation(line: 324, column: 36, scope: !456, atomGroup: 21, atomRank: 1)
!489 = !DILocation(line: 325, column: 13, scope: !490)
!490 = distinct !DILexicalBlock(scope: !456, file: !2, line: 325, column: 13)
!491 = !DILocation(line: 325, column: 13, scope: !490, atomGroup: 22, atomRank: 2)
!492 = !DILocation(line: 325, column: 13, scope: !490, atomGroup: 22, atomRank: 1)
!493 = !DILocation(line: 326, column: 13, scope: !494)
!494 = distinct !DILexicalBlock(scope: !490, file: !2, line: 325, column: 41)
!495 = !DILocation(line: 327, column: 9, scope: !494)
!496 = !DILocation(line: 327, column: 20, scope: !497)
!497 = distinct !DILexicalBlock(scope: !490, file: !2, line: 327, column: 20)
!498 = !DILocation(line: 327, column: 43, scope: !497, atomGroup: 23, atomRank: 2)
!499 = !DILocation(line: 327, column: 43, scope: !497, atomGroup: 23, atomRank: 1)
!500 = !DILocation(line: 328, column: 13, scope: !501)
!501 = distinct !DILexicalBlock(scope: !497, file: !2, line: 327, column: 52)
!502 = !DILocation(line: 329, column: 9, scope: !501)
!503 = !DILocation(line: 330, column: 13, scope: !504)
!504 = distinct !DILexicalBlock(scope: !497, file: !2, line: 329, column: 16)
!505 = !DILocation(line: 332, column: 19, scope: !506, atomGroup: 24, atomRank: 1)
!506 = distinct !DILexicalBlock(scope: !456, file: !2, line: 332, column: 13)
!507 = !DILocation(line: 333, column: 13, scope: !508)
!508 = distinct !DILexicalBlock(scope: !506, file: !2, line: 332, column: 25)
!509 = !DILocation(line: 334, column: 9, scope: !508)
!510 = !DILocation(line: 338, column: 15, scope: !511, atomGroup: 27, atomRank: 2)
!511 = distinct !DILexicalBlock(scope: !512, file: !2, line: 336, column: 21)
!512 = distinct !DILexicalBlock(scope: !431, file: !2, line: 336, column: 9)
!513 = !DILocation(line: 340, column: 13, scope: !514)
!514 = distinct !DILexicalBlock(scope: !511, file: !2, line: 340, column: 13)
!515 = !DILocation(line: 340, column: 13, scope: !514, atomGroup: 28, atomRank: 2)
!516 = !DILocation(line: 340, column: 13, scope: !514, atomGroup: 28, atomRank: 1)
!517 = !DILocation(line: 341, column: 13, scope: !518)
!518 = distinct !DILexicalBlock(scope: !514, file: !2, line: 340, column: 38)
!519 = !DILocation(line: 341, column: 26, scope: !518, atomGroup: 29, atomRank: 1)
!520 = !DILocation(line: 342, column: 9, scope: !518)
!521 = !DILocation(line: 343, column: 13, scope: !522)
!522 = distinct !DILexicalBlock(scope: !511, file: !2, line: 343, column: 13)
!523 = !DILocation(line: 343, column: 38, scope: !522, atomGroup: 30, atomRank: 2)
!524 = !DILocation(line: 343, column: 38, scope: !522, atomGroup: 30, atomRank: 1)
!525 = !DILocation(line: 344, column: 13, scope: !526)
!526 = distinct !DILexicalBlock(scope: !522, file: !2, line: 343, column: 55)
!527 = !DILocation(line: 345, column: 9, scope: !526)
!528 = !DILocation(line: 346, column: 17, scope: !511, atomGroup: 31, atomRank: 2)
!529 = !DILocation(line: 346, column: 9, scope: !511, atomGroup: 31, atomRank: 1)
!530 = !DILocation(line: 349, column: 35, scope: !531, atomGroup: 32, atomRank: 2)
!531 = distinct !DILexicalBlock(scope: !532, file: !2, line: 349, column: 21)
!532 = distinct !DILexicalBlock(scope: !511, file: !2, line: 346, column: 37)
!533 = !DILocation(line: 349, column: 41, scope: !531, atomGroup: 32, atomRank: 1)
!534 = !DILocation(line: 350, column: 29, scope: !535, atomGroup: 34, atomRank: 2)
!535 = distinct !DILexicalBlock(scope: !531, file: !2, line: 349, column: 65)
!536 = !DILocation(line: 351, column: 17, scope: !535)
!537 = !DILocation(line: 359, column: 35, scope: !538, atomGroup: 37, atomRank: 2)
!538 = distinct !DILexicalBlock(scope: !532, file: !2, line: 359, column: 21)
!539 = !DILocation(line: 359, column: 41, scope: !538, atomGroup: 37, atomRank: 1)
!540 = !DILocation(line: 360, column: 27, scope: !541, atomGroup: 39, atomRank: 2)
!541 = distinct !DILexicalBlock(scope: !538, file: !2, line: 359, column: 65)
!542 = !DILocation(line: 361, column: 29, scope: !541, atomGroup: 40, atomRank: 2)
!543 = !DILocation(line: 362, column: 30, scope: !541)
!544 = !DILocation(line: 362, column: 27, scope: !541, atomGroup: 41, atomRank: 2)
!545 = !DILocation(line: 363, column: 84, scope: !541)
!546 = !DILocation(line: 363, column: 29, scope: !541, atomGroup: 42, atomRank: 2)
!547 = !DILocation(line: 364, column: 17, scope: !541)
!548 = !DILocation(line: 0, scope: !511)
!549 = !DILocation(line: 369, column: 9, scope: !511)
!550 = !DILocation(line: 370, column: 9, scope: !511)
!551 = !DILocation(line: 371, column: 9, scope: !511)
!552 = !DILocation(line: 372, column: 13, scope: !553)
!553 = distinct !DILexicalBlock(scope: !511, file: !2, line: 372, column: 13)
!554 = !DILocation(line: 372, column: 13, scope: !553, atomGroup: 45, atomRank: 2)
!555 = !DILocation(line: 372, column: 13, scope: !553, atomGroup: 45, atomRank: 1)
!556 = !DILocation(line: 373, column: 13, scope: !557)
!557 = distinct !DILexicalBlock(scope: !553, file: !2, line: 372, column: 42)
!558 = !DILocation(line: 374, column: 9, scope: !557)
!559 = !DILocation(line: 375, column: 13, scope: !560)
!560 = distinct !DILexicalBlock(scope: !511, file: !2, line: 375, column: 13)
!561 = !DILocation(line: 375, column: 44, scope: !560)
!562 = !DILocation(line: 375, column: 13, scope: !560, atomGroup: 46, atomRank: 2)
!563 = !DILocation(line: 375, column: 13, scope: !560, atomGroup: 46, atomRank: 1)
!564 = !DILocation(line: 376, column: 13, scope: !565)
!565 = distinct !DILexicalBlock(scope: !560, file: !2, line: 375, column: 51)
!566 = !DILocation(line: 377, column: 9, scope: !565)
!567 = !DILocation(line: 378, column: 9, scope: !511)
!568 = !DILocation(line: 380, column: 15, scope: !444, atomGroup: 47, atomRank: 1)
!569 = !DILocation(line: 381, column: 13, scope: !570)
!570 = distinct !DILexicalBlock(scope: !443, file: !2, line: 381, column: 13)
!571 = !DILocation(line: 381, column: 32, scope: !570, atomGroup: 48, atomRank: 2)
!572 = !DILocation(line: 381, column: 32, scope: !570, atomGroup: 48, atomRank: 1)
!573 = !DILocation(line: 382, column: 19, scope: !574, atomGroup: 49, atomRank: 2)
!574 = distinct !DILexicalBlock(scope: !570, file: !2, line: 381, column: 41)
!575 = !DILocation(line: 383, column: 9, scope: !574)
!576 = !DILocation(line: 384, column: 19, scope: !577, atomGroup: 50, atomRank: 2)
!577 = distinct !DILexicalBlock(scope: !570, file: !2, line: 383, column: 16)
!578 = !DILocation(line: 0, scope: !570)
!579 = !DILocation(line: 386, column: 13, scope: !442)
!580 = !DILocation(line: 386, column: 13, scope: !442, atomGroup: 51, atomRank: 2)
!581 = !DILocation(line: 386, column: 13, scope: !442, atomGroup: 51, atomRank: 1)
!582 = !DILocation(line: 387, column: 13, scope: !441)
!583 = !DILocation(line: 389, column: 17, scope: !584)
!584 = distinct !DILexicalBlock(scope: !441, file: !2, line: 389, column: 17)
!585 = !DILocation(line: 389, column: 17, scope: !584, atomGroup: 53, atomRank: 2)
!586 = !DILocation(line: 389, column: 17, scope: !584, atomGroup: 53, atomRank: 1)
!587 = !DILocation(line: 392, column: 13, scope: !441)
!588 = !DILocation(line: 393, column: 38, scope: !440, atomGroup: 55, atomRank: 2)
!589 = !DILocation(line: 0, scope: !440)
!590 = !DILocation(line: 393, column: 90, scope: !440)
!591 = !DILocation(line: 394, column: 9, scope: !441)
!592 = !DILocation(line: 395, column: 14, scope: !593)
!593 = distinct !DILexicalBlock(scope: !443, file: !2, line: 395, column: 13)
!594 = !DILocation(line: 395, column: 14, scope: !593, atomGroup: 57, atomRank: 2)
!595 = !DILocation(line: 395, column: 36, scope: !593, atomGroup: 57, atomRank: 1)
!596 = !DILocation(line: 395, column: 39, scope: !593)
!597 = !DILocation(line: 395, column: 64, scope: !593, atomGroup: 58, atomRank: 2)
!598 = !DILocation(line: 395, column: 36, scope: !593, atomGroup: 58, atomRank: 1)
!599 = !DILocation(line: 396, column: 13, scope: !600)
!600 = distinct !DILexicalBlock(scope: !593, file: !2, line: 395, column: 81)
!601 = !DILocation(line: 397, column: 13, scope: !600)
!602 = !DILocation(line: 398, column: 9, scope: !600)
!603 = !DILocation(line: 399, column: 19, scope: !449)
!604 = !DILocation(line: 399, column: 17, scope: !449, atomGroup: 59, atomRank: 2)
!605 = !DILocation(line: 399, column: 17, scope: !449, atomGroup: 59, atomRank: 1)
!606 = !DILocation(line: 400, column: 38, scope: !447, atomGroup: 60, atomRank: 2)
!607 = !DILocation(line: 0, scope: !447)
!608 = !DILocation(line: 400, column: 91, scope: !447)
!609 = !DILocation(line: 401, column: 9, scope: !448)
!610 = !DILocation(line: 403, column: 1, scope: !431, atomGroup: 62, atomRank: 1)
!611 = !DISubprogram(name: "BtlAct_GetHeight", scope: !2, file: !2, line: 122, type: !426, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!612 = !DISubprogram(name: "BtlChar_ClearFlag", scope: !2, file: !2, line: 54, type: !351, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!613 = !DISubprogram(name: "BtlOpp_GetYaw", scope: !2, file: !2, line: 65, type: !426, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!614 = !DISubprogram(name: "BtlAct_GetCurrent", scope: !2, file: !2, line: 119, type: !345, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!615 = !DISubprogram(name: "BtlUtil_WrapAngle", scope: !2, file: !2, line: 23, type: !616, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!616 = !DISubroutineType(types: !617)
!617 = !{!10, !10}
!618 = !DISubprogram(name: "Mathf_Sin", scope: !2, file: !2, line: 20, type: !616, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!619 = !DISubprogram(name: "Mathf_Cos", scope: !2, file: !2, line: 21, type: !616, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!620 = !DISubprogram(name: "BtlCharSnd_PlayBank8", scope: !2, file: !2, line: 60, type: !351, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!621 = !DISubprogram(name: "BtlChar_PlayVoice", scope: !2, file: !2, line: 55, type: !351, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!622 = !DISubprogram(name: "BtlAnim_GetLength", scope: !2, file: !2, line: 99, type: !426, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!623 = !DISubprogram(name: "BtlAnim_GetStep", scope: !2, file: !2, line: 100, type: !426, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!624 = !DISubprogram(name: "BtlAct_ScaleSpeedByDist", scope: !2, file: !2, line: 123, type: !625, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!625 = !DISubroutineType(types: !626)
!626 = !{!10, !37, !10, !10, !10}
!627 = !DISubprogram(name: "BtlMember_GetActiveGauge", scope: !2, file: !2, line: 63, type: !628, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!628 = !DISubroutineType(types: !629)
!629 = !{!630, !37}
!630 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !631, size: 64)
!631 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlActEGauge", file: !39, line: 36, baseType: !632)
!632 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlActEGauge", file: !39, line: 28, size: 352, elements: !633)
!633 = !{!634, !635, !636, !637, !638, !639, !641}
!634 = !DIDerivedType(tag: DW_TAG_member, name: "hp", scope: !632, file: !39, line: 29, baseType: !35, size: 32)
!635 = !DIDerivedType(tag: DW_TAG_member, name: "hpMax", scope: !632, file: !39, line: 30, baseType: !35, size: 32, offset: 32)
!636 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !632, file: !39, line: 31, baseType: !35, size: 32, offset: 64)
!637 = !DIDerivedType(tag: DW_TAG_member, name: "ki", scope: !632, file: !39, line: 32, baseType: !35, size: 32, offset: 96)
!638 = !DIDerivedType(tag: DW_TAG_member, name: "kiMax", scope: !632, file: !39, line: 33, baseType: !35, size: 32, offset: 128)
!639 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !632, file: !39, line: 34, baseType: !640, size: 160, offset: 160)
!640 = !DICompositeType(tag: DW_TAG_array_type, baseType: !48, size: 160, elements: !54)
!641 = !DIDerivedType(tag: DW_TAG_member, name: "unk28", scope: !632, file: !39, line: 35, baseType: !35, size: 32, offset: 320)
!642 = !DISubprogram(name: "BtlParam_GetUnk6C", scope: !2, file: !2, line: 132, type: !426, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!643 = !DISubprogram(name: "BtlParam_GetUnk68", scope: !2, file: !2, line: 131, type: !426, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!644 = !DISubprogram(name: "BtlAct_HasQueued", scope: !2, file: !2, line: 118, type: !345, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!645 = !DISubprogram(name: "BtlDecide_Attack", scope: !2, file: !2, line: 127, type: !33, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!646 = distinct !DISubprogram(name: "BtlAct_StepInHandler", scope: !2, file: !2, line: 406, type: !33, scopeLine: 406, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !647, keyInstructions: true)
!647 = !{!648, !649, !650, !651, !652, !659, !660, !664, !665, !669}
!648 = !DILocalVariable(name: "chr", arg: 1, scope: !646, file: !2, line: 406, type: !37)
!649 = !DILocalVariable(name: "phase", arg: 2, scope: !646, file: !2, line: 406, type: !35)
!650 = !DILocalVariable(name: "speed", scope: !646, file: !2, line: 407, type: !10)
!651 = !DILocalVariable(name: "accel", scope: !646, file: !2, line: 408, type: !10)
!652 = !DILocalVariable(name: "__r2l11", scope: !653, file: !2, line: 445, type: !35)
!653 = distinct !DILexicalBlock(scope: !654, file: !2, line: 445, column: 22)
!654 = distinct !DILexicalBlock(scope: !655, file: !2, line: 444, column: 63)
!655 = distinct !DILexicalBlock(scope: !656, file: !2, line: 444, column: 21)
!656 = distinct !DILexicalBlock(scope: !657, file: !2, line: 441, column: 41)
!657 = distinct !DILexicalBlock(scope: !658, file: !2, line: 440, column: 21)
!658 = distinct !DILexicalBlock(scope: !646, file: !2, line: 440, column: 9)
!659 = !DILocalVariable(name: "__r2l12", scope: !653, file: !2, line: 445, type: !37)
!660 = !DILocalVariable(name: "__r2l13", scope: !661, file: !2, line: 448, type: !35)
!661 = distinct !DILexicalBlock(scope: !662, file: !2, line: 448, column: 22)
!662 = distinct !DILexicalBlock(scope: !663, file: !2, line: 447, column: 50)
!663 = distinct !DILexicalBlock(scope: !656, file: !2, line: 447, column: 21)
!664 = !DILocalVariable(name: "__r2l14", scope: !661, file: !2, line: 448, type: !37)
!665 = !DILocalVariable(name: "__r2l15", scope: !666, file: !2, line: 457, type: !35)
!666 = distinct !DILexicalBlock(scope: !667, file: !2, line: 457, column: 22)
!667 = distinct !DILexicalBlock(scope: !668, file: !2, line: 456, column: 63)
!668 = distinct !DILexicalBlock(scope: !656, file: !2, line: 456, column: 21)
!669 = !DILocalVariable(name: "__r2l16", scope: !666, file: !2, line: 457, type: !37)
!670 = !DILocation(line: 0, scope: !646)
!671 = !DILocation(line: 410, column: 15, scope: !672, atomGroup: 1, atomRank: 1)
!672 = distinct !DILexicalBlock(scope: !646, file: !2, line: 410, column: 9)
!673 = !DILocation(line: 411, column: 9, scope: !674)
!674 = distinct !DILexicalBlock(scope: !672, file: !2, line: 410, column: 21)
!675 = !DILocation(line: 412, column: 9, scope: !674)
!676 = !DILocation(line: 413, column: 9, scope: !674)
!677 = !DILocation(line: 415, column: 15, scope: !678, atomGroup: 2, atomRank: 1)
!678 = distinct !DILexicalBlock(scope: !646, file: !2, line: 415, column: 9)
!679 = !DILocation(line: 416, column: 13, scope: !680)
!680 = distinct !DILexicalBlock(scope: !681, file: !2, line: 416, column: 13)
!681 = distinct !DILexicalBlock(scope: !678, file: !2, line: 415, column: 21)
!682 = !DILocation(line: 416, column: 13, scope: !680, atomGroup: 3, atomRank: 2)
!683 = !DILocation(line: 416, column: 13, scope: !680, atomGroup: 3, atomRank: 1)
!684 = !DILocation(line: 417, column: 13, scope: !685)
!685 = distinct !DILexicalBlock(scope: !680, file: !2, line: 416, column: 38)
!686 = !DILocation(line: 418, column: 9, scope: !685)
!687 = !DILocation(line: 419, column: 13, scope: !688)
!688 = distinct !DILexicalBlock(scope: !681, file: !2, line: 419, column: 13)
!689 = !DILocation(line: 419, column: 38, scope: !688, atomGroup: 4, atomRank: 2)
!690 = !DILocation(line: 419, column: 38, scope: !688, atomGroup: 4, atomRank: 1)
!691 = !DILocation(line: 420, column: 13, scope: !692)
!692 = distinct !DILexicalBlock(scope: !688, file: !2, line: 419, column: 55)
!693 = !DILocation(line: 421, column: 9, scope: !692)
!694 = !DILocation(line: 422, column: 13, scope: !695)
!695 = distinct !DILexicalBlock(scope: !681, file: !2, line: 422, column: 13)
!696 = !DILocation(line: 422, column: 38, scope: !695, atomGroup: 5, atomRank: 2)
!697 = !DILocation(line: 422, column: 38, scope: !695, atomGroup: 5, atomRank: 1)
!698 = !DILocation(line: 423, column: 21, scope: !699, atomGroup: 6, atomRank: 2)
!699 = distinct !DILexicalBlock(scope: !695, file: !2, line: 422, column: 55)
!700 = !DILocation(line: 425, column: 9, scope: !699)
!701 = !DILocation(line: 0, scope: !695)
!702 = !DILocation(line: 429, column: 9, scope: !681)
!703 = !DILocation(line: 430, column: 9, scope: !681)
!704 = !DILocation(line: 431, column: 9, scope: !681)
!705 = !DILocation(line: 432, column: 9, scope: !681)
!706 = !DILocation(line: 433, column: 13, scope: !707)
!707 = distinct !DILexicalBlock(scope: !681, file: !2, line: 433, column: 13)
!708 = !DILocation(line: 433, column: 13, scope: !707, atomGroup: 10, atomRank: 2)
!709 = !DILocation(line: 433, column: 13, scope: !707, atomGroup: 10, atomRank: 1)
!710 = !DILocation(line: 434, column: 13, scope: !711)
!711 = distinct !DILexicalBlock(scope: !707, file: !2, line: 433, column: 42)
!712 = !DILocation(line: 435, column: 9, scope: !711)
!713 = !DILocation(line: 436, column: 13, scope: !714)
!714 = distinct !DILexicalBlock(scope: !681, file: !2, line: 436, column: 13)
!715 = !DILocation(line: 436, column: 44, scope: !714)
!716 = !DILocation(line: 436, column: 13, scope: !714, atomGroup: 11, atomRank: 2)
!717 = !DILocation(line: 436, column: 13, scope: !714, atomGroup: 11, atomRank: 1)
!718 = !DILocation(line: 437, column: 13, scope: !719)
!719 = distinct !DILexicalBlock(scope: !714, file: !2, line: 436, column: 51)
!720 = !DILocation(line: 438, column: 9, scope: !719)
!721 = !DILocation(line: 441, column: 17, scope: !657, atomGroup: 13, atomRank: 2)
!722 = !DILocation(line: 441, column: 9, scope: !657, atomGroup: 13, atomRank: 1)
!723 = !DILocation(line: 443, column: 17, scope: !656)
!724 = !DILocation(line: 444, column: 21, scope: !655)
!725 = !DILocation(line: 444, column: 46, scope: !655, atomGroup: 14, atomRank: 2)
!726 = !DILocation(line: 444, column: 46, scope: !655, atomGroup: 14, atomRank: 1)
!727 = !DILocation(line: 445, column: 47, scope: !653, atomGroup: 15, atomRank: 2)
!728 = !DILocation(line: 0, scope: !653)
!729 = !DILocation(line: 445, column: 100, scope: !653)
!730 = !DILocation(line: 446, column: 17, scope: !654)
!731 = !DILocation(line: 447, column: 21, scope: !663)
!732 = !DILocation(line: 447, column: 21, scope: !663, atomGroup: 17, atomRank: 2)
!733 = !DILocation(line: 447, column: 21, scope: !663, atomGroup: 17, atomRank: 1)
!734 = !DILocation(line: 448, column: 47, scope: !661, atomGroup: 18, atomRank: 2)
!735 = !DILocation(line: 0, scope: !661)
!736 = !DILocation(line: 448, column: 100, scope: !661)
!737 = !DILocation(line: 449, column: 17, scope: !662)
!738 = !DILocation(line: 452, column: 17, scope: !656)
!739 = !DILocation(line: 453, column: 17, scope: !656)
!740 = !DILocation(line: 454, column: 17, scope: !656)
!741 = !DILocation(line: 455, column: 17, scope: !656)
!742 = !DILocation(line: 456, column: 21, scope: !668)
!743 = !DILocation(line: 456, column: 46, scope: !668, atomGroup: 21, atomRank: 2)
!744 = !DILocation(line: 456, column: 46, scope: !668, atomGroup: 21, atomRank: 1)
!745 = !DILocation(line: 457, column: 47, scope: !666, atomGroup: 22, atomRank: 2)
!746 = !DILocation(line: 0, scope: !666)
!747 = !DILocation(line: 457, column: 100, scope: !666)
!748 = !DILocation(line: 458, column: 17, scope: !667)
!749 = !DILocation(line: 462, column: 1, scope: !646, atomGroup: 25, atomRank: 1)
!750 = !DISubprogram(name: "BtlDecide_QueueAttack", scope: !2, file: !2, line: 128, type: !33, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!751 = distinct !DISubprogram(name: "BtlAct_VanishStepHandler", scope: !2, file: !2, line: 468, type: !33, scopeLine: 468, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !752, keyInstructions: true)
!752 = !{!753, !754, !755, !756, !757, !758, !759, !761, !762, !763, !764, !770, !771, !779, !780, !781, !782, !788}
!753 = !DILocalVariable(name: "chr", arg: 1, scope: !751, file: !2, line: 468, type: !37)
!754 = !DILocalVariable(name: "phase", arg: 2, scope: !751, file: !2, line: 468, type: !35)
!755 = !DILocalVariable(name: "dir", scope: !751, file: !2, line: 469, type: !14)
!756 = !DILocalVariable(name: "delta", scope: !751, file: !2, line: 470, type: !14)
!757 = !DILocalVariable(name: "oppVel", scope: !751, file: !2, line: 471, type: !14)
!758 = !DILocalVariable(name: "counter", scope: !751, file: !2, line: 472, type: !119)
!759 = !DILocalVariable(name: "pose", scope: !751, file: !2, line: 473, type: !760)
!760 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !372, size: 32)
!761 = !DILocalVariable(name: "yaw", scope: !751, file: !2, line: 474, type: !10)
!762 = !DILocalVariable(name: "c", scope: !751, file: !2, line: 475, type: !10)
!763 = !DILocalVariable(name: "sn", scope: !751, file: !2, line: 476, type: !10)
!764 = !DILocalVariable(name: "__r2l17", scope: !765, file: !2, line: 482, type: !35)
!765 = distinct !DILexicalBlock(scope: !766, file: !2, line: 482, column: 14)
!766 = distinct !DILexicalBlock(scope: !767, file: !2, line: 480, column: 42)
!767 = distinct !DILexicalBlock(scope: !768, file: !2, line: 480, column: 13)
!768 = distinct !DILexicalBlock(scope: !769, file: !2, line: 478, column: 21)
!769 = distinct !DILexicalBlock(scope: !751, file: !2, line: 478, column: 9)
!770 = !DILocalVariable(name: "__r2l18", scope: !765, file: !2, line: 482, type: !37)
!771 = !DILocalVariable(name: "__r2l19", scope: !772, file: !2, line: 549, type: !12)
!772 = distinct !DILexicalBlock(scope: !773, file: !2, line: 549, column: 22)
!773 = distinct !DILexicalBlock(scope: !774, file: !2, line: 548, column: 32)
!774 = distinct !DILexicalBlock(scope: !775, file: !2, line: 548, column: 17)
!775 = distinct !DILexicalBlock(scope: !776, file: !2, line: 519, column: 16)
!776 = distinct !DILexicalBlock(scope: !777, file: !2, line: 516, column: 13)
!777 = distinct !DILexicalBlock(scope: !778, file: !2, line: 512, column: 21)
!778 = distinct !DILexicalBlock(scope: !751, file: !2, line: 512, column: 9)
!779 = !DILocalVariable(name: "__r2l20", scope: !772, file: !2, line: 549, type: !12)
!780 = !DILocalVariable(name: "__r2l21", scope: !772, file: !2, line: 549, type: !10)
!781 = !DILocalVariable(name: "__r2l22", scope: !772, file: !2, line: 549, type: !37)
!782 = !DILocalVariable(name: "__r2l23", scope: !783, file: !2, line: 584, type: !35)
!783 = distinct !DILexicalBlock(scope: !784, file: !2, line: 584, column: 14)
!784 = distinct !DILexicalBlock(scope: !785, file: !2, line: 582, column: 28)
!785 = distinct !DILexicalBlock(scope: !786, file: !2, line: 582, column: 13)
!786 = distinct !DILexicalBlock(scope: !787, file: !2, line: 578, column: 21)
!787 = distinct !DILexicalBlock(scope: !751, file: !2, line: 578, column: 9)
!788 = !DILocalVariable(name: "__r2l24", scope: !783, file: !2, line: 584, type: !37)
!789 = distinct !DIAssignID()
!790 = !DILocation(line: 0, scope: !751)
!791 = distinct !DIAssignID()
!792 = distinct !DIAssignID()
!793 = !DILocation(line: 469, column: 5, scope: !751)
!794 = !DILocation(line: 470, column: 5, scope: !751)
!795 = !DILocation(line: 471, column: 5, scope: !751)
!796 = !DILocation(line: 472, column: 42, scope: !751)
!797 = !DILocation(line: 472, column: 37, scope: !751, atomGroup: 1, atomRank: 3)
!798 = !DILocation(line: 472, column: 36, scope: !751, atomGroup: 1, atomRank: 2)
!799 = !DILocation(line: 473, column: 41, scope: !751, atomGroup: 2, atomRank: 3)
!800 = !DILocation(line: 473, column: 41, scope: !751, atomGroup: 2, atomRank: 2)
!801 = !DILocation(line: 478, column: 15, scope: !769, atomGroup: 3, atomRank: 1)
!802 = !DILocation(line: 479, column: 9, scope: !768)
!803 = !DILocation(line: 480, column: 13, scope: !767)
!804 = !DILocation(line: 480, column: 33, scope: !767, atomGroup: 4, atomRank: 2)
!805 = !DILocation(line: 480, column: 33, scope: !767, atomGroup: 4, atomRank: 1)
!806 = !DILocation(line: 481, column: 13, scope: !766)
!807 = !DILocation(line: 482, column: 39, scope: !765, atomGroup: 5, atomRank: 2)
!808 = !DILocation(line: 0, scope: !765)
!809 = !DILocation(line: 482, column: 95, scope: !765)
!810 = !DILocation(line: 483, column: 9, scope: !766)
!811 = !DILocation(line: 484, column: 13, scope: !812)
!812 = distinct !DILexicalBlock(scope: !768, file: !2, line: 484, column: 13)
!813 = !DILocation(line: 484, column: 13, scope: !812, atomGroup: 7, atomRank: 2)
!814 = !DILocation(line: 484, column: 41, scope: !812, atomGroup: 7, atomRank: 1)
!815 = !DILocation(line: 484, column: 44, scope: !812)
!816 = !DILocation(line: 484, column: 44, scope: !812, atomGroup: 8, atomRank: 2)
!817 = !DILocation(line: 484, column: 72, scope: !812, atomGroup: 8, atomRank: 1)
!818 = !DILocation(line: 484, column: 75, scope: !812)
!819 = !DILocation(line: 484, column: 75, scope: !812, atomGroup: 9, atomRank: 2)
!820 = !DILocation(line: 484, column: 72, scope: !812, atomGroup: 9, atomRank: 1)
!821 = !DILocation(line: 485, column: 26, scope: !822)
!822 = distinct !DILexicalBlock(scope: !812, file: !2, line: 484, column: 104)
!823 = !DILocation(line: 485, column: 26, scope: !822, atomGroup: 10, atomRank: 2)
!824 = !DILocation(line: 485, column: 26, scope: !822, atomGroup: 10, atomRank: 1)
!825 = !DILocation(line: 486, column: 13, scope: !822)
!826 = !DILocation(line: 487, column: 33, scope: !822)
!827 = !DILocation(line: 487, column: 13, scope: !822)
!828 = !DILocation(line: 488, column: 13, scope: !822)
!829 = !DILocation(line: 489, column: 13, scope: !822)
!830 = !DILocation(line: 490, column: 9, scope: !822)
!831 = !DILocation(line: 491, column: 18, scope: !768, atomGroup: 11, atomRank: 1)
!832 = !DILocation(line: 492, column: 9, scope: !768)
!833 = !DILocation(line: 493, column: 9, scope: !768)
!834 = !DILocation(line: 494, column: 9, scope: !768)
!835 = !DILocation(line: 495, column: 9, scope: !768)
!836 = !DILocation(line: 495, column: 30, scope: !768)
!837 = !DILocation(line: 495, column: 36, scope: !768, atomGroup: 12, atomRank: 1)
!838 = !DILocation(line: 496, column: 9, scope: !768)
!839 = !DILocation(line: 496, column: 30, scope: !768)
!840 = !DILocation(line: 496, column: 36, scope: !768, atomGroup: 13, atomRank: 1)
!841 = !DILocation(line: 497, column: 17, scope: !768, atomGroup: 14, atomRank: 2)
!842 = !DILocation(line: 497, column: 9, scope: !768, atomGroup: 14, atomRank: 1)
!843 = !DILocation(line: 500, column: 21, scope: !844)
!844 = distinct !DILexicalBlock(scope: !845, file: !2, line: 500, column: 21)
!845 = distinct !DILexicalBlock(scope: !768, file: !2, line: 497, column: 41)
!846 = !DILocation(line: 500, column: 21, scope: !844, atomGroup: 15, atomRank: 2)
!847 = !DILocation(line: 500, column: 21, scope: !844, atomGroup: 15, atomRank: 1)
!848 = !DILocation(line: 501, column: 21, scope: !849)
!849 = distinct !DILexicalBlock(scope: !844, file: !2, line: 500, column: 50)
!850 = !DILocation(line: 502, column: 65, scope: !851)
!851 = distinct !DILexicalBlock(scope: !849, file: !2, line: 502, column: 25)
!852 = !DILocation(line: 502, column: 78, scope: !851)
!853 = !DILocation(line: 502, column: 72, scope: !851)
!854 = !DILocation(line: 502, column: 41, scope: !851)
!855 = !DILocation(line: 502, column: 25, scope: !851)
!856 = !DILocation(line: 502, column: 82, scope: !851, atomGroup: 16, atomRank: 2)
!857 = !DILocation(line: 502, column: 82, scope: !851, atomGroup: 16, atomRank: 1)
!858 = !DILocation(line: 503, column: 25, scope: !859)
!859 = distinct !DILexicalBlock(scope: !851, file: !2, line: 502, column: 99)
!860 = !DILocation(line: 504, column: 21, scope: !859)
!861 = !DILocation(line: 508, column: 13, scope: !862)
!862 = distinct !DILexicalBlock(scope: !768, file: !2, line: 508, column: 13)
!863 = !DILocation(line: 508, column: 13, scope: !862, atomGroup: 18, atomRank: 2)
!864 = !DILocation(line: 508, column: 13, scope: !862, atomGroup: 18, atomRank: 1)
!865 = !DILocation(line: 509, column: 26, scope: !866)
!866 = distinct !DILexicalBlock(scope: !862, file: !2, line: 508, column: 42)
!867 = !DILocation(line: 509, column: 26, scope: !866, atomGroup: 19, atomRank: 2)
!868 = !DILocation(line: 509, column: 26, scope: !866, atomGroup: 19, atomRank: 1)
!869 = !DILocation(line: 510, column: 9, scope: !866)
!870 = !DILocation(line: 513, column: 13, scope: !871)
!871 = distinct !DILexicalBlock(scope: !777, file: !2, line: 513, column: 13)
!872 = !DILocation(line: 513, column: 13, scope: !871, atomGroup: 21, atomRank: 2)
!873 = !DILocation(line: 516, column: 15, scope: !776)
!874 = !DILocation(line: 513, column: 13, scope: !871, atomGroup: 21, atomRank: 1)
!875 = !DILocation(line: 514, column: 26, scope: !876, atomGroup: 22, atomRank: 2)
!876 = distinct !DILexicalBlock(scope: !871, file: !2, line: 513, column: 38)
!877 = !DILocation(line: 514, column: 26, scope: !876, atomGroup: 22, atomRank: 1)
!878 = !DILocation(line: 515, column: 9, scope: !876)
!879 = !DILocation(line: 516, column: 28, scope: !776)
!880 = !DILocation(line: 516, column: 28, scope: !776, atomGroup: 23, atomRank: 2)
!881 = !DILocation(line: 516, column: 13, scope: !776, atomGroup: 23, atomRank: 1)
!882 = !DILocation(line: 517, column: 13, scope: !883)
!883 = distinct !DILexicalBlock(scope: !776, file: !2, line: 516, column: 34)
!884 = !DILocation(line: 518, column: 13, scope: !883)
!885 = !DILocation(line: 519, column: 9, scope: !883)
!886 = !DILocation(line: 520, column: 17, scope: !887)
!887 = distinct !DILexicalBlock(scope: !775, file: !2, line: 520, column: 17)
!888 = !DILocation(line: 520, column: 26, scope: !887, atomGroup: 24, atomRank: 2)
!889 = !DILocation(line: 520, column: 26, scope: !887, atomGroup: 24, atomRank: 1)
!890 = !DILocation(line: 521, column: 17, scope: !891)
!891 = distinct !DILexicalBlock(scope: !887, file: !2, line: 520, column: 32)
!892 = !DILocation(line: 522, column: 17, scope: !891)
!893 = !DILocation(line: 523, column: 17, scope: !891)
!894 = !DILocation(line: 524, column: 24, scope: !891)
!895 = !DILocation(line: 524, column: 23, scope: !891, atomGroup: 25, atomRank: 2)
!896 = !DILocation(line: 525, column: 25, scope: !891, atomGroup: 26, atomRank: 2)
!897 = !DILocation(line: 525, column: 17, scope: !891, atomGroup: 26, atomRank: 1)
!898 = !DILocation(line: 527, column: 31, scope: !899, atomGroup: 27, atomRank: 1)
!899 = distinct !DILexicalBlock(scope: !891, file: !2, line: 525, column: 49)
!900 = distinct !DIAssignID()
!901 = !DILocation(line: 528, column: 25, scope: !899, atomGroup: 28, atomRank: 1)
!902 = !DILocation(line: 530, column: 31, scope: !899, atomGroup: 29, atomRank: 1)
!903 = distinct !DIAssignID()
!904 = !DILocation(line: 531, column: 25, scope: !899, atomGroup: 30, atomRank: 1)
!905 = !DILocation(line: 533, column: 39, scope: !899)
!906 = !DILocation(line: 533, column: 39, scope: !899, atomGroup: 31, atomRank: 2)
!907 = !DILocation(line: 533, column: 29, scope: !899)
!908 = !DILocation(line: 533, column: 31, scope: !899, atomGroup: 31, atomRank: 1)
!909 = distinct !DIAssignID()
!910 = !DILocation(line: 534, column: 68, scope: !899)
!911 = !DILocation(line: 534, column: 58, scope: !899)
!912 = !DILocation(line: 534, column: 33, scope: !899, atomGroup: 32, atomRank: 2)
!913 = !DILocation(line: 534, column: 29, scope: !899)
!914 = !DILocation(line: 534, column: 31, scope: !899, atomGroup: 32, atomRank: 1)
!915 = distinct !DIAssignID()
!916 = !DILocation(line: 535, column: 25, scope: !899, atomGroup: 33, atomRank: 1)
!917 = !DILocation(line: 537, column: 29, scope: !899)
!918 = !DILocation(line: 537, column: 31, scope: !899, atomGroup: 34, atomRank: 1)
!919 = distinct !DIAssignID()
!920 = !DILocation(line: 538, column: 25, scope: !899, atomGroup: 35, atomRank: 1)
!921 = !DILocation(line: 540, column: 17, scope: !891)
!922 = !DILocation(line: 541, column: 21, scope: !891, atomGroup: 36, atomRank: 2)
!923 = !DILocation(line: 542, column: 22, scope: !891, atomGroup: 37, atomRank: 2)
!924 = !DILocation(line: 543, column: 35, scope: !891)
!925 = !DILocation(line: 543, column: 37, scope: !891)
!926 = !DILocation(line: 543, column: 47, scope: !891)
!927 = !DILocation(line: 543, column: 49, scope: !891)
!928 = !DILocation(line: 543, column: 41, scope: !891, atomGroup: 38, atomRank: 2)
!929 = !DILocation(line: 543, column: 23, scope: !891)
!930 = !DILocation(line: 543, column: 29, scope: !891, atomGroup: 38, atomRank: 1)
!931 = !DILocation(line: 544, column: 35, scope: !891)
!932 = !DILocation(line: 544, column: 35, scope: !891, atomGroup: 39, atomRank: 2)
!933 = !DILocation(line: 544, column: 27, scope: !891)
!934 = !DILocation(line: 544, column: 29, scope: !891, atomGroup: 39, atomRank: 1)
!935 = !DILocation(line: 545, column: 37, scope: !891)
!936 = !DILocation(line: 545, column: 50, scope: !891)
!937 = !DILocation(line: 545, column: 42, scope: !891, atomGroup: 40, atomRank: 2)
!938 = !DILocation(line: 545, column: 27, scope: !891)
!939 = !DILocation(line: 545, column: 29, scope: !891, atomGroup: 40, atomRank: 1)
!940 = !DILocation(line: 547, column: 13, scope: !775)
!941 = !DILocation(line: 546, column: 13, scope: !891)
!942 = !DILocation(line: 547, column: 13, scope: !775, atomGroup: 41, atomRank: 2)
!943 = !DILocation(line: 547, column: 13, scope: !775, atomGroup: 41, atomRank: 1)
!944 = !DILocation(line: 548, column: 26, scope: !774, atomGroup: 42, atomRank: 2)
!945 = !DILocation(line: 548, column: 26, scope: !774, atomGroup: 42, atomRank: 1)
!946 = !DILocation(line: 0, scope: !772)
!947 = !DILocation(line: 549, column: 125, scope: !772, atomGroup: 46, atomRank: 2)
!948 = !DILocation(line: 549, column: 189, scope: !772, atomGroup: 43, atomRank: 2)
!949 = !DILocation(line: 550, column: 13, scope: !773)
!950 = !DILocation(line: 550, column: 33, scope: !951, atomGroup: 48, atomRank: 2)
!951 = distinct !DILexicalBlock(scope: !774, file: !2, line: 550, column: 24)
!952 = !DILocation(line: 550, column: 33, scope: !951, atomGroup: 48, atomRank: 1)
!953 = !DILocation(line: 552, column: 17, scope: !954)
!954 = distinct !DILexicalBlock(scope: !951, file: !2, line: 550, column: 39)
!955 = !DILocation(line: 553, column: 13, scope: !954)
!956 = !DILocation(line: 0, scope: !774)
!957 = !DILocation(line: 556, column: 13, scope: !775)
!958 = !DILocation(line: 557, column: 13, scope: !775)
!959 = !DILocation(line: 558, column: 19, scope: !960)
!960 = distinct !DILexicalBlock(scope: !775, file: !2, line: 558, column: 17)
!961 = !DILocation(line: 558, column: 32, scope: !960)
!962 = !DILocation(line: 558, column: 32, scope: !960, atomGroup: 51, atomRank: 2)
!963 = !DILocation(line: 558, column: 17, scope: !960, atomGroup: 51, atomRank: 1)
!964 = !DILocation(line: 559, column: 21, scope: !965)
!965 = distinct !DILexicalBlock(scope: !966, file: !2, line: 559, column: 21)
!966 = distinct !DILexicalBlock(scope: !960, file: !2, line: 558, column: 38)
!967 = !DILocation(line: 559, column: 21, scope: !965, atomGroup: 52, atomRank: 2)
!968 = !DILocation(line: 559, column: 21, scope: !965, atomGroup: 52, atomRank: 1)
!969 = !DILocation(line: 560, column: 21, scope: !970)
!970 = distinct !DILexicalBlock(scope: !965, file: !2, line: 559, column: 47)
!971 = !DILocation(line: 561, column: 21, scope: !970)
!972 = !DILocation(line: 562, column: 17, scope: !970)
!973 = !DILocation(line: 564, column: 13, scope: !775)
!974 = !DILocation(line: 566, column: 9, scope: !777)
!975 = !DILocation(line: 567, column: 9, scope: !777)
!976 = !DILocation(line: 568, column: 9, scope: !777)
!977 = !DILocation(line: 569, column: 9, scope: !777)
!978 = !DILocation(line: 570, column: 9, scope: !777)
!979 = !DILocation(line: 571, column: 9, scope: !777)
!980 = !DILocation(line: 572, column: 9, scope: !777)
!981 = !DILocation(line: 573, column: 9, scope: !777)
!982 = !DILocation(line: 574, column: 13, scope: !983)
!983 = distinct !DILexicalBlock(scope: !777, file: !2, line: 574, column: 13)
!984 = !DILocation(line: 574, column: 13, scope: !983, atomGroup: 53, atomRank: 2)
!985 = !DILocation(line: 574, column: 13, scope: !983, atomGroup: 53, atomRank: 1)
!986 = !DILocation(line: 575, column: 13, scope: !987)
!987 = distinct !DILexicalBlock(scope: !983, file: !2, line: 574, column: 42)
!988 = !DILocation(line: 576, column: 9, scope: !987)
!989 = !DILocation(line: 579, column: 14, scope: !990)
!990 = distinct !DILexicalBlock(scope: !786, file: !2, line: 579, column: 13)
!991 = !DILocation(line: 579, column: 14, scope: !990, atomGroup: 55, atomRank: 2)
!992 = !DILocation(line: 579, column: 13, scope: !990, atomGroup: 55, atomRank: 1)
!993 = !DILocation(line: 580, column: 13, scope: !994)
!994 = distinct !DILexicalBlock(scope: !990, file: !2, line: 579, column: 37)
!995 = !DILocation(line: 581, column: 9, scope: !994)
!996 = !DILocation(line: 582, column: 13, scope: !785)
!997 = !DILocation(line: 582, column: 22, scope: !785, atomGroup: 56, atomRank: 2)
!998 = !DILocation(line: 582, column: 22, scope: !785, atomGroup: 56, atomRank: 1)
!999 = !DILocation(line: 583, column: 13, scope: !784)
!1000 = !DILocation(line: 584, column: 39, scope: !783, atomGroup: 57, atomRank: 2)
!1001 = !DILocation(line: 0, scope: !783)
!1002 = !DILocation(line: 584, column: 92, scope: !783)
!1003 = !DILocation(line: 585, column: 9, scope: !784)
!1004 = !DILocation(line: 587, column: 1, scope: !751)
!1005 = !DILocation(line: 587, column: 1, scope: !751, atomGroup: 59, atomRank: 1)
!1006 = !DISubprogram(name: "BtlParam_GetAmountA", scope: !2, file: !2, line: 129, type: !345, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1007 = !DISubprogram(name: "BtlEvent_Raise", scope: !2, file: !2, line: 28, type: !1008, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1008 = !DISubroutineType(types: !1009)
!1009 = !{null, !35, !35}
!1010 = !DISubprogram(name: "BtlChar_SetFrameBits", scope: !2, file: !2, line: 31, type: !1011, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1011 = !DISubroutineType(types: !1012)
!1012 = !{null, !37, !1013}
!1013 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !11, line: 20, baseType: !1014)
!1014 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!1015 = !DISubprogram(name: "BtlChar_AddStageTimer", scope: !2, file: !2, line: 29, type: !1016, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1016 = !DISubroutineType(types: !1017)
!1017 = !{null, !10}
!1018 = !DISubprogram(name: "BtlOpp_GetTargetRot", scope: !2, file: !2, line: 32, type: !1019, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1019 = !DISubroutineType(types: !1020)
!1020 = !{null, !37, !418}
!1021 = !DISubprogram(name: "Vec4_SetZero", scope: !2, file: !2, line: 27, type: !1022, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1022 = !DISubroutineType(types: !1023)
!1023 = !{null, !418}
!1024 = !DISubprogram(name: "BtlOpp_GetDelta", scope: !2, file: !2, line: 33, type: !1019, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1025 = !DISubprogram(name: "Vec3_Normalize", scope: !2, file: !2, line: 25, type: !1026, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1026 = !DISubroutineType(types: !1027)
!1027 = !{null, !418, !418}
!1028 = !DISubprogram(name: "Port_sqrtf", scope: !2, file: !2, line: 24, type: !1029, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1029 = !DISubroutineType(types: !1030)
!1030 = !{!12, !10}
!1031 = !DISubprogram(name: "BtlOpp_GetVelocity", scope: !2, file: !2, line: 34, type: !1019, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1032 = !DISubprogram(name: "Vec4_Add", scope: !2, file: !2, line: 26, type: !1033, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1033 = !DISubroutineType(types: !1034)
!1034 = !{null, !418, !418, !418}
!1035 = distinct !DISubprogram(name: "BtlAct_VanishBehindHandler", scope: !2, file: !2, line: 590, type: !33, scopeLine: 590, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !1036, keyInstructions: true)
!1036 = !{!1037, !1038, !1039, !1040, !1044, !1045, !1051}
!1037 = !DILocalVariable(name: "chr", arg: 1, scope: !1035, file: !2, line: 590, type: !37)
!1038 = !DILocalVariable(name: "phase", arg: 2, scope: !1035, file: !2, line: 590, type: !35)
!1039 = !DILocalVariable(name: "counter", scope: !1035, file: !2, line: 591, type: !119)
!1040 = !DILocalVariable(name: "__r2l25", scope: !1041, file: !2, line: 595, type: !35)
!1041 = distinct !DILexicalBlock(scope: !1042, file: !2, line: 595, column: 10)
!1042 = distinct !DILexicalBlock(scope: !1043, file: !2, line: 593, column: 21)
!1043 = distinct !DILexicalBlock(scope: !1035, file: !2, line: 593, column: 9)
!1044 = !DILocalVariable(name: "__r2l26", scope: !1041, file: !2, line: 595, type: !37)
!1045 = !DILocalVariable(name: "__r2l27", scope: !1046, file: !2, line: 642, type: !35)
!1046 = distinct !DILexicalBlock(scope: !1047, file: !2, line: 642, column: 14)
!1047 = distinct !DILexicalBlock(scope: !1048, file: !2, line: 640, column: 28)
!1048 = distinct !DILexicalBlock(scope: !1049, file: !2, line: 640, column: 13)
!1049 = distinct !DILexicalBlock(scope: !1050, file: !2, line: 636, column: 21)
!1050 = distinct !DILexicalBlock(scope: !1035, file: !2, line: 636, column: 9)
!1051 = !DILocalVariable(name: "__r2l28", scope: !1046, file: !2, line: 642, type: !37)
!1052 = !DILocation(line: 0, scope: !1035)
!1053 = !DILocation(line: 591, column: 37, scope: !1035, atomGroup: 1, atomRank: 3)
!1054 = !DILocation(line: 591, column: 36, scope: !1035, atomGroup: 1, atomRank: 2)
!1055 = !DILocation(line: 593, column: 15, scope: !1043, atomGroup: 2, atomRank: 1)
!1056 = !DILocation(line: 594, column: 9, scope: !1042)
!1057 = !DILocation(line: 595, column: 35, scope: !1041, atomGroup: 3, atomRank: 2)
!1058 = !DILocation(line: 0, scope: !1041)
!1059 = !DILocation(line: 595, column: 91, scope: !1041)
!1060 = !DILocation(line: 596, column: 9, scope: !1042)
!1061 = !DILocation(line: 597, column: 9, scope: !1042)
!1062 = !DILocation(line: 598, column: 9, scope: !1042)
!1063 = !DILocation(line: 599, column: 9, scope: !1042)
!1064 = !DILocation(line: 600, column: 9, scope: !1042)
!1065 = !DILocation(line: 600, column: 30, scope: !1042)
!1066 = !DILocation(line: 600, column: 36, scope: !1042, atomGroup: 5, atomRank: 1)
!1067 = !DILocation(line: 601, column: 9, scope: !1042)
!1068 = !DILocation(line: 601, column: 30, scope: !1042)
!1069 = !DILocation(line: 601, column: 36, scope: !1042, atomGroup: 6, atomRank: 1)
!1070 = !DILocation(line: 602, column: 18, scope: !1042, atomGroup: 7, atomRank: 1)
!1071 = !DILocation(line: 603, column: 9, scope: !1042)
!1072 = !DILocation(line: 605, column: 15, scope: !1073, atomGroup: 8, atomRank: 1)
!1073 = distinct !DILexicalBlock(scope: !1035, file: !2, line: 605, column: 9)
!1074 = !DILocation(line: 606, column: 14, scope: !1075)
!1075 = distinct !DILexicalBlock(scope: !1076, file: !2, line: 606, column: 13)
!1076 = distinct !DILexicalBlock(scope: !1073, file: !2, line: 605, column: 21)
!1077 = !DILocation(line: 606, column: 14, scope: !1075, atomGroup: 9, atomRank: 2)
!1078 = !DILocation(line: 606, column: 13, scope: !1075, atomGroup: 9, atomRank: 1)
!1079 = !DILocation(line: 607, column: 13, scope: !1080)
!1080 = distinct !DILexicalBlock(scope: !1075, file: !2, line: 606, column: 39)
!1081 = !DILocation(line: 608, column: 13, scope: !1080)
!1082 = !DILocation(line: 609, column: 9, scope: !1080)
!1083 = !DILocation(line: 610, column: 13, scope: !1084)
!1084 = distinct !DILexicalBlock(scope: !1075, file: !2, line: 609, column: 16)
!1085 = !DILocation(line: 610, column: 13, scope: !1084, atomGroup: 10, atomRank: 2)
!1086 = !DILocation(line: 610, column: 13, scope: !1084, atomGroup: 10, atomRank: 1)
!1087 = !DILocation(line: 611, column: 26, scope: !1088, atomGroup: 11, atomRank: 2)
!1088 = distinct !DILexicalBlock(scope: !1084, file: !2, line: 611, column: 17)
!1089 = !DILocation(line: 611, column: 26, scope: !1088, atomGroup: 11, atomRank: 1)
!1090 = !DILocation(line: 612, column: 17, scope: !1091)
!1091 = distinct !DILexicalBlock(scope: !1088, file: !2, line: 611, column: 32)
!1092 = !DILocation(line: 612, column: 38, scope: !1091)
!1093 = !DILocation(line: 612, column: 44, scope: !1091, atomGroup: 12, atomRank: 1)
!1094 = !DILocation(line: 613, column: 17, scope: !1091)
!1095 = !DILocation(line: 613, column: 38, scope: !1091)
!1096 = !DILocation(line: 613, column: 44, scope: !1091, atomGroup: 13, atomRank: 1)
!1097 = !DILocation(line: 614, column: 13, scope: !1091)
!1098 = !DILocation(line: 614, column: 33, scope: !1099, atomGroup: 14, atomRank: 2)
!1099 = distinct !DILexicalBlock(scope: !1088, file: !2, line: 614, column: 24)
!1100 = !DILocation(line: 614, column: 33, scope: !1099, atomGroup: 14, atomRank: 1)
!1101 = !DILocation(line: 615, column: 17, scope: !1102)
!1102 = distinct !DILexicalBlock(scope: !1099, file: !2, line: 614, column: 39)
!1103 = !DILocation(line: 616, column: 22, scope: !1104)
!1104 = distinct !DILexicalBlock(scope: !1102, file: !2, line: 616, column: 21)
!1105 = !DILocation(line: 616, column: 22, scope: !1104, atomGroup: 15, atomRank: 2)
!1106 = !DILocation(line: 616, column: 21, scope: !1104, atomGroup: 15, atomRank: 1)
!1107 = !DILocation(line: 617, column: 21, scope: !1108)
!1108 = distinct !DILexicalBlock(scope: !1104, file: !2, line: 616, column: 51)
!1109 = !DILocation(line: 618, column: 21, scope: !1108)
!1110 = !DILocation(line: 619, column: 21, scope: !1108)
!1111 = !DILocation(line: 620, column: 21, scope: !1108)
!1112 = !DILocation(line: 621, column: 21, scope: !1108)
!1113 = !DILocation(line: 622, column: 21, scope: !1108)
!1114 = !DILocation(line: 623, column: 21, scope: !1108)
!1115 = !DILocation(line: 624, column: 21, scope: !1108)
!1116 = !DILocation(line: 625, column: 21, scope: !1108)
!1117 = !DILocation(line: 626, column: 17, scope: !1108)
!1118 = !DILocation(line: 628, column: 13, scope: !1084)
!1119 = !DILocation(line: 630, column: 9, scope: !1076)
!1120 = !DILocation(line: 631, column: 9, scope: !1076)
!1121 = !DILocation(line: 632, column: 9, scope: !1076)
!1122 = !DILocation(line: 633, column: 9, scope: !1076)
!1123 = !DILocation(line: 634, column: 9, scope: !1076)
!1124 = !DILocation(line: 636, column: 15, scope: !1050, atomGroup: 16, atomRank: 1)
!1125 = !DILocation(line: 637, column: 14, scope: !1126)
!1126 = distinct !DILexicalBlock(scope: !1049, file: !2, line: 637, column: 13)
!1127 = !DILocation(line: 637, column: 14, scope: !1126, atomGroup: 17, atomRank: 2)
!1128 = !DILocation(line: 637, column: 13, scope: !1126, atomGroup: 17, atomRank: 1)
!1129 = !DILocation(line: 638, column: 13, scope: !1130)
!1130 = distinct !DILexicalBlock(scope: !1126, file: !2, line: 637, column: 37)
!1131 = !DILocation(line: 639, column: 9, scope: !1130)
!1132 = !DILocation(line: 640, column: 13, scope: !1048)
!1133 = !DILocation(line: 640, column: 22, scope: !1048, atomGroup: 18, atomRank: 2)
!1134 = !DILocation(line: 640, column: 22, scope: !1048, atomGroup: 18, atomRank: 1)
!1135 = !DILocation(line: 641, column: 13, scope: !1047)
!1136 = !DILocation(line: 642, column: 39, scope: !1046, atomGroup: 19, atomRank: 2)
!1137 = !DILocation(line: 0, scope: !1046)
!1138 = !DILocation(line: 642, column: 92, scope: !1046)
!1139 = !DILocation(line: 643, column: 9, scope: !1047)
!1140 = !DILocation(line: 645, column: 1, scope: !1035, atomGroup: 21, atomRank: 1)
!1141 = !DISubprogram(name: "BtlParam_GetAmountB", scope: !2, file: !2, line: 130, type: !345, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1142 = !DISubprogram(name: "BtlChar_SetSmallVibration", scope: !2, file: !2, line: 30, type: !1143, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1143 = !DISubroutineType(types: !1144)
!1144 = !{null, !37, !10}
!1145 = !DISubprogram(name: "BtlMove_WarpBehindOpponent", scope: !2, file: !2, line: 35, type: !1143, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1146 = distinct !DISubprogram(name: "BtlAct_RecoverHandler", scope: !2, file: !2, line: 651, type: !351, scopeLine: 651, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !1147, keyInstructions: true)
!1147 = !{!1148, !1149, !1150, !1153, !1154, !1156}
!1148 = !DILocalVariable(name: "chr", arg: 1, scope: !1146, file: !2, line: 651, type: !37)
!1149 = !DILocalVariable(name: "phase", arg: 2, scope: !1146, file: !2, line: 651, type: !35)
!1150 = !DILocalVariable(name: "pose", scope: !1151, file: !2, line: 653, type: !760)
!1151 = distinct !DILexicalBlock(scope: !1152, file: !2, line: 652, column: 21)
!1152 = distinct !DILexicalBlock(scope: !1146, file: !2, line: 652, column: 9)
!1153 = !DILocalVariable(name: "anim", scope: !1151, file: !2, line: 654, type: !35)
!1154 = !DILocalVariable(name: "__r2l29", scope: !1155, file: !2, line: 683, type: !35)
!1155 = distinct !DILexicalBlock(scope: !1151, file: !2, line: 683, column: 10)
!1156 = !DILocalVariable(name: "__r2l30", scope: !1155, file: !2, line: 683, type: !37)
!1157 = !DILocation(line: 0, scope: !1146)
!1158 = !DILocation(line: 652, column: 15, scope: !1152, atomGroup: 1, atomRank: 1)
!1159 = !DILocation(line: 653, column: 45, scope: !1151, atomGroup: 2, atomRank: 3)
!1160 = !DILocation(line: 653, column: 45, scope: !1151, atomGroup: 2, atomRank: 2)
!1161 = !DILocation(line: 0, scope: !1151)
!1162 = !DILocation(line: 656, column: 13, scope: !1163)
!1163 = distinct !DILexicalBlock(scope: !1151, file: !2, line: 656, column: 13)
!1164 = !DILocation(line: 656, column: 13, scope: !1163, atomGroup: 4, atomRank: 2)
!1165 = !DILocation(line: 656, column: 13, scope: !1163, atomGroup: 4, atomRank: 1)
!1166 = !DILocation(line: 657, column: 52, scope: !1167)
!1167 = distinct !DILexicalBlock(scope: !1163, file: !2, line: 656, column: 41)
!1168 = !DILocation(line: 657, column: 59, scope: !1167)
!1169 = !DILocation(line: 657, column: 28, scope: !1167, atomGroup: 5, atomRank: 2)
!1170 = !DILocation(line: 657, column: 26, scope: !1167, atomGroup: 5, atomRank: 1)
!1171 = !DILocation(line: 658, column: 9, scope: !1167)
!1172 = !DILocation(line: 659, column: 17, scope: !1151, atomGroup: 6, atomRank: 2)
!1173 = !DILocation(line: 659, column: 9, scope: !1151, atomGroup: 6, atomRank: 1)
!1174 = !DILocation(line: 666, column: 17, scope: !1175, atomGroup: 10, atomRank: 1)
!1175 = distinct !DILexicalBlock(scope: !1151, file: !2, line: 659, column: 41)
!1176 = !DILocation(line: 669, column: 23, scope: !1175)
!1177 = !DILocation(line: 669, column: 29, scope: !1175, atomGroup: 12, atomRank: 1)
!1178 = !DILocation(line: 670, column: 70, scope: !1175)
!1179 = !DILocation(line: 670, column: 77, scope: !1175)
!1180 = !DILocation(line: 670, column: 46, scope: !1175, atomGroup: 13, atomRank: 2)
!1181 = !DILocation(line: 670, column: 44, scope: !1175, atomGroup: 14, atomRank: 1)
!1182 = !DILocation(line: 670, column: 27, scope: !1175)
!1183 = !DILocation(line: 670, column: 29, scope: !1175, atomGroup: 13, atomRank: 1)
!1184 = !DILocation(line: 671, column: 17, scope: !1175, atomGroup: 15, atomRank: 1)
!1185 = !DILocation(line: 674, column: 17, scope: !1175, atomGroup: 17, atomRank: 1)
!1186 = !DILocation(line: 677, column: 23, scope: !1175)
!1187 = !DILocation(line: 677, column: 29, scope: !1175, atomGroup: 19, atomRank: 1)
!1188 = !DILocation(line: 678, column: 70, scope: !1175)
!1189 = !DILocation(line: 678, column: 77, scope: !1175)
!1190 = !DILocation(line: 678, column: 46, scope: !1175, atomGroup: 20, atomRank: 2)
!1191 = !DILocation(line: 678, column: 44, scope: !1175, atomGroup: 21, atomRank: 1)
!1192 = !DILocation(line: 678, column: 27, scope: !1175)
!1193 = !DILocation(line: 678, column: 29, scope: !1175, atomGroup: 20, atomRank: 1)
!1194 = !DILocation(line: 679, column: 17, scope: !1175, atomGroup: 22, atomRank: 1)
!1195 = !DILocation(line: 681, column: 9, scope: !1151)
!1196 = !DILocation(line: 682, column: 9, scope: !1151)
!1197 = !DILocation(line: 683, column: 35, scope: !1155, atomGroup: 23, atomRank: 2)
!1198 = !DILocation(line: 0, scope: !1155)
!1199 = !DILocation(line: 683, column: 97, scope: !1155)
!1200 = !DILocation(line: 684, column: 9, scope: !1151)
!1201 = !DILocation(line: 686, column: 15, scope: !1202, atomGroup: 25, atomRank: 1)
!1202 = distinct !DILexicalBlock(scope: !1146, file: !2, line: 686, column: 9)
!1203 = !DILocation(line: 687, column: 17, scope: !1204, atomGroup: 26, atomRank: 2)
!1204 = distinct !DILexicalBlock(scope: !1202, file: !2, line: 686, column: 21)
!1205 = !DILocation(line: 687, column: 9, scope: !1204, atomGroup: 26, atomRank: 1)
!1206 = !DILocation(line: 689, column: 17, scope: !1207)
!1207 = distinct !DILexicalBlock(scope: !1204, file: !2, line: 687, column: 41)
!1208 = !DILocation(line: 690, column: 21, scope: !1209)
!1209 = distinct !DILexicalBlock(scope: !1207, file: !2, line: 690, column: 21)
!1210 = !DILocation(line: 690, column: 46, scope: !1209, atomGroup: 27, atomRank: 2)
!1211 = !DILocation(line: 690, column: 46, scope: !1209, atomGroup: 27, atomRank: 1)
!1212 = !DILocation(line: 697, column: 21, scope: !1213)
!1213 = distinct !DILexicalBlock(scope: !1207, file: !2, line: 697, column: 21)
!1214 = !DILocation(line: 697, column: 21, scope: !1213, atomGroup: 29, atomRank: 2)
!1215 = !DILocation(line: 697, column: 21, scope: !1213, atomGroup: 29, atomRank: 1)
!1216 = !DILocation(line: 703, column: 21, scope: !1217)
!1217 = distinct !DILexicalBlock(scope: !1207, file: !2, line: 703, column: 21)
!1218 = !DILocation(line: 703, column: 21, scope: !1217, atomGroup: 31, atomRank: 2)
!1219 = !DILocation(line: 703, column: 21, scope: !1217, atomGroup: 31, atomRank: 1)
!1220 = !DILocation(line: 0, scope: !1207)
!1221 = !DILocation(line: 708, column: 9, scope: !1204)
!1222 = !DILocation(line: 709, column: 9, scope: !1204)
!1223 = !DILocation(line: 710, column: 13, scope: !1224)
!1224 = distinct !DILexicalBlock(scope: !1204, file: !2, line: 710, column: 13)
!1225 = !DILocation(line: 710, column: 13, scope: !1224, atomGroup: 33, atomRank: 2)
!1226 = !DILocation(line: 710, column: 13, scope: !1224, atomGroup: 33, atomRank: 1)
!1227 = !DILocation(line: 711, column: 13, scope: !1228)
!1228 = distinct !DILexicalBlock(scope: !1224, file: !2, line: 710, column: 42)
!1229 = !DILocation(line: 712, column: 9, scope: !1228)
!1230 = !DILocation(line: 715, column: 9, scope: !1231)
!1231 = distinct !DILexicalBlock(scope: !1232, file: !2, line: 714, column: 21)
!1232 = distinct !DILexicalBlock(scope: !1146, file: !2, line: 714, column: 9)
!1233 = !DILocation(line: 716, column: 5, scope: !1231)
!1234 = !DILocation(line: 717, column: 1, scope: !1146, atomGroup: 35, atomRank: 1)
!1235 = !DISubprogram(name: "BtlAct_IsAirMotion", scope: !2, file: !2, line: 45, type: !33, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1236 = !DISubprogram(name: "BtlParam_GetRecoverKiCost", scope: !2, file: !2, line: 46, type: !345, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1237 = distinct !DISubprogram(name: "BtlAct_PlayAttackPart", scope: !2, file: !2, line: 724, type: !1238, scopeLine: 724, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !1241, keyInstructions: true)
!1238 = !DISubroutineType(types: !1239)
!1239 = !{!10, !37, !1240, !35, !10}
!1240 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !66, size: 64)
!1241 = !{!1242, !1243, !1244, !1245, !1246, !1256}
!1242 = !DILocalVariable(name: "chr", arg: 1, scope: !1237, file: !2, line: 724, type: !37)
!1243 = !DILocalVariable(name: "atk", arg: 2, scope: !1237, file: !2, line: 724, type: !1240)
!1244 = !DILocalVariable(name: "frame", arg: 3, scope: !1237, file: !2, line: 724, type: !35)
!1245 = !DILocalVariable(name: "time", arg: 4, scope: !1237, file: !2, line: 724, type: !10)
!1246 = !DILocalVariable(name: "obj", scope: !1237, file: !2, line: 725, type: !1247)
!1247 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1248, size: 32)
!1248 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlActEObj", file: !39, line: 55, baseType: !1249)
!1249 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlActEObj", file: !39, line: 52, size: 24320, elements: !1250)
!1250 = !{!1251, !1255}
!1251 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !1249, file: !39, line: 53, baseType: !1252, size: 24288)
!1252 = !DICompositeType(tag: DW_TAG_array_type, baseType: !48, size: 24288, elements: !1253)
!1253 = !{!1254}
!1254 = !DISubrange(count: 3036)
!1255 = !DIDerivedType(tag: DW_TAG_member, name: "unkBDC", scope: !1249, file: !39, line: 54, baseType: !10, size: 32, offset: 24288)
!1256 = !DILocalVariable(name: "n", scope: !1257, file: !2, line: 731, type: !35)
!1257 = distinct !DILexicalBlock(scope: !1258, file: !2, line: 730, column: 41)
!1258 = distinct !DILexicalBlock(scope: !1259, file: !2, line: 730, column: 16)
!1259 = distinct !DILexicalBlock(scope: !1237, file: !2, line: 727, column: 9)
!1260 = !DILocation(line: 0, scope: !1237)
!1261 = !DILocation(line: 725, column: 39, scope: !1237, atomGroup: 1, atomRank: 3)
!1262 = !DILocation(line: 727, column: 22, scope: !1259)
!1263 = !DILocation(line: 727, column: 17, scope: !1259)
!1264 = !DILocation(line: 727, column: 28, scope: !1259)
!1265 = !DILocation(line: 727, column: 15, scope: !1259, atomGroup: 2, atomRank: 2)
!1266 = !DILocation(line: 727, column: 15, scope: !1259, atomGroup: 2, atomRank: 1)
!1267 = !DILocation(line: 725, column: 39, scope: !1237, atomGroup: 1, atomRank: 2)
!1268 = !DILocation(line: 728, column: 35, scope: !1269)
!1269 = distinct !DILexicalBlock(scope: !1259, file: !2, line: 727, column: 33)
!1270 = !DILocation(line: 728, column: 30, scope: !1269)
!1271 = !DILocation(line: 728, column: 9, scope: !1269)
!1272 = !DILocation(line: 729, column: 22, scope: !1269)
!1273 = !DILocation(line: 729, column: 29, scope: !1269)
!1274 = !DILocation(line: 729, column: 45, scope: !1269)
!1275 = !DILocation(line: 729, column: 68, scope: !1269)
!1276 = !DILocation(line: 729, column: 61, scope: !1269)
!1277 = !DILocation(line: 729, column: 14, scope: !1269, atomGroup: 3, atomRank: 2)
!1278 = !DILocation(line: 730, column: 5, scope: !1269)
!1279 = !DILocation(line: 730, column: 22, scope: !1258, atomGroup: 4, atomRank: 2)
!1280 = !DILocation(line: 730, column: 22, scope: !1258, atomGroup: 4, atomRank: 1)
!1281 = !DILocation(line: 733, column: 35, scope: !1257)
!1282 = !DILocation(line: 733, column: 30, scope: !1257)
!1283 = !DILocation(line: 733, column: 9, scope: !1257)
!1284 = !DILocation(line: 734, column: 13, scope: !1257, atomGroup: 5, atomRank: 2)
!1285 = !DILocation(line: 0, scope: !1257)
!1286 = !DILocation(line: 735, column: 14, scope: !1257)
!1287 = !DILocation(line: 735, column: 11, scope: !1257, atomGroup: 6, atomRank: 2)
!1288 = !DILocation(line: 736, column: 17, scope: !1257)
!1289 = !DILocation(line: 736, column: 24, scope: !1257)
!1290 = !DILocation(line: 736, column: 40, scope: !1257)
!1291 = !DILocation(line: 736, column: 56, scope: !1257)
!1292 = !DILocation(line: 736, column: 14, scope: !1257, atomGroup: 7, atomRank: 2)
!1293 = !DILocation(line: 737, column: 33, scope: !1257)
!1294 = !DILocation(line: 737, column: 16, scope: !1257, atomGroup: 8, atomRank: 2)
!1295 = !DILocation(line: 738, column: 5, scope: !1257)
!1296 = !DILocation(line: 739, column: 5, scope: !1237, atomGroup: 10, atomRank: 1)
!1297 = !DISubprogram(name: "BtlChar_GetObj", scope: !2, file: !2, line: 50, type: !1298, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1298 = !DISubroutineType(types: !1299)
!1299 = !{!1300, !37}
!1300 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1248, size: 64)
!1301 = !DISubprogram(name: "BtlAnim_PlaySub", scope: !2, file: !2, line: 44, type: !351, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1302 = !DISubprogram(name: "BtlObjAnim_QueryEvent", scope: !2, file: !2, line: 47, type: !1303, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1303 = !DISubroutineType(types: !1304)
!1304 = !{!35, !1300, !1013, !35, !35}
!1305 = !DISubprogram(name: "Port_floorf", scope: !2, file: !2, line: 43, type: !1029, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1306 = distinct !DISubprogram(name: "BtlAct_VanishAttackHandler", scope: !2, file: !2, line: 743, type: !351, scopeLine: 743, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !1307, keyInstructions: true)
!1307 = !{!1308, !1309, !1310, !1311, !1312, !1319}
!1308 = !DILocalVariable(name: "chr", arg: 1, scope: !1306, file: !2, line: 743, type: !37)
!1309 = !DILocalVariable(name: "phase", arg: 2, scope: !1306, file: !2, line: 743, type: !35)
!1310 = !DILocalVariable(name: "timer", scope: !1306, file: !2, line: 744, type: !119)
!1311 = !DILocalVariable(name: "step", scope: !1306, file: !2, line: 745, type: !119)
!1312 = !DILocalVariable(name: "__r2l31", scope: !1313, file: !2, line: 771, type: !35)
!1313 = distinct !DILexicalBlock(scope: !1314, file: !2, line: 771, column: 22)
!1314 = distinct !DILexicalBlock(scope: !1315, file: !2, line: 770, column: 44)
!1315 = distinct !DILexicalBlock(scope: !1316, file: !2, line: 770, column: 21)
!1316 = distinct !DILexicalBlock(scope: !1317, file: !2, line: 756, column: 24)
!1317 = distinct !DILexicalBlock(scope: !1318, file: !2, line: 753, column: 21)
!1318 = distinct !DILexicalBlock(scope: !1306, file: !2, line: 753, column: 9)
!1319 = !DILocalVariable(name: "__r2l32", scope: !1313, file: !2, line: 771, type: !37)
!1320 = !DILocation(line: 0, scope: !1306)
!1321 = !DILocation(line: 744, column: 35, scope: !1306, atomGroup: 1, atomRank: 3)
!1322 = !DILocation(line: 744, column: 34, scope: !1306, atomGroup: 1, atomRank: 2)
!1323 = !DILocation(line: 745, column: 34, scope: !1306, atomGroup: 2, atomRank: 3)
!1324 = !DILocation(line: 745, column: 33, scope: !1306, atomGroup: 2, atomRank: 2)
!1325 = !DILocation(line: 747, column: 15, scope: !1326, atomGroup: 3, atomRank: 1)
!1326 = distinct !DILexicalBlock(scope: !1306, file: !2, line: 747, column: 9)
!1327 = !DILocation(line: 748, column: 9, scope: !1328)
!1328 = distinct !DILexicalBlock(scope: !1326, file: !2, line: 747, column: 21)
!1329 = !DILocation(line: 749, column: 9, scope: !1328)
!1330 = !DILocation(line: 750, column: 9, scope: !1328)
!1331 = !DILocation(line: 751, column: 9, scope: !1328)
!1332 = !DILocation(line: 753, column: 15, scope: !1318, atomGroup: 4, atomRank: 1)
!1333 = !DILocation(line: 754, column: 9, scope: !1317)
!1334 = !DILocation(line: 755, column: 66, scope: !1317)
!1335 = !DILocation(line: 755, column: 83, scope: !1317)
!1336 = !DILocation(line: 755, column: 112, scope: !1317)
!1337 = !DILocation(line: 755, column: 33, scope: !1317, atomGroup: 5, atomRank: 2)
!1338 = !DILocation(line: 755, column: 31, scope: !1317, atomGroup: 5, atomRank: 1)
!1339 = !DILocation(line: 756, column: 17, scope: !1317, atomGroup: 6, atomRank: 2)
!1340 = !DILocation(line: 756, column: 9, scope: !1317, atomGroup: 6, atomRank: 1)
!1341 = !DILocation(line: 758, column: 21, scope: !1342)
!1342 = distinct !DILexicalBlock(scope: !1316, file: !2, line: 758, column: 21)
!1343 = !DILocation(line: 758, column: 21, scope: !1342, atomGroup: 7, atomRank: 2)
!1344 = !DILocation(line: 758, column: 21, scope: !1342, atomGroup: 7, atomRank: 1)
!1345 = !DILocation(line: 758, column: 30, scope: !1342, atomGroup: 8, atomRank: 2)
!1346 = !DILocation(line: 758, column: 30, scope: !1342, atomGroup: 8, atomRank: 1)
!1347 = !DILocation(line: 759, column: 21, scope: !1348)
!1348 = distinct !DILexicalBlock(scope: !1342, file: !2, line: 758, column: 36)
!1349 = !DILocation(line: 761, column: 21, scope: !1350)
!1350 = distinct !DILexicalBlock(scope: !1316, file: !2, line: 761, column: 21)
!1351 = !DILocation(line: 761, column: 28, scope: !1350, atomGroup: 9, atomRank: 2)
!1352 = !DILocation(line: 761, column: 28, scope: !1350, atomGroup: 9, atomRank: 1)
!1353 = !DILocation(line: 762, column: 28, scope: !1354, atomGroup: 10, atomRank: 1)
!1354 = distinct !DILexicalBlock(scope: !1350, file: !2, line: 761, column: 34)
!1355 = !DILocation(line: 763, column: 21, scope: !1354)
!1356 = !DILocation(line: 763, column: 21, scope: !1354, atomGroup: 11, atomRank: 2)
!1357 = !DILocation(line: 763, column: 21, scope: !1354, atomGroup: 11, atomRank: 1)
!1358 = !DILocation(line: 764, column: 17, scope: !1354)
!1359 = !DILocation(line: 767, column: 17, scope: !1316)
!1360 = !DILocation(line: 768, column: 17, scope: !1316)
!1361 = !DILocation(line: 769, column: 17, scope: !1316)
!1362 = !DILocation(line: 770, column: 21, scope: !1315)
!1363 = !DILocation(line: 770, column: 21, scope: !1315, atomGroup: 13, atomRank: 2)
!1364 = !DILocation(line: 770, column: 21, scope: !1315, atomGroup: 13, atomRank: 1)
!1365 = !DILocation(line: 771, column: 47, scope: !1313, atomGroup: 14, atomRank: 2)
!1366 = !DILocation(line: 0, scope: !1313)
!1367 = !DILocation(line: 771, column: 100, scope: !1313)
!1368 = !DILocation(line: 772, column: 17, scope: !1314)
!1369 = !DILocation(line: 773, column: 21, scope: !1370)
!1370 = distinct !DILexicalBlock(scope: !1315, file: !2, line: 772, column: 24)
!1371 = !DILocation(line: 779, column: 9, scope: !1372)
!1372 = distinct !DILexicalBlock(scope: !1373, file: !2, line: 778, column: 21)
!1373 = distinct !DILexicalBlock(scope: !1306, file: !2, line: 778, column: 9)
!1374 = !DILocation(line: 780, column: 5, scope: !1372)
!1375 = !DILocation(line: 781, column: 1, scope: !1306, atomGroup: 18, atomRank: 1)
!1376 = !DISubprogram(name: "BtlMove_SnapToOpponent", scope: !2, file: !2, line: 36, type: !406, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1377 = distinct !DISubprogram(name: "BtlAct_VanishAttackQuickHandler", scope: !2, file: !2, line: 784, type: !351, scopeLine: 784, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !1378, keyInstructions: true)
!1378 = !{!1379, !1380, !1381, !1382, !1389}
!1379 = !DILocalVariable(name: "chr", arg: 1, scope: !1377, file: !2, line: 784, type: !37)
!1380 = !DILocalVariable(name: "phase", arg: 2, scope: !1377, file: !2, line: 784, type: !35)
!1381 = !DILocalVariable(name: "step", scope: !1377, file: !2, line: 785, type: !119)
!1382 = !DILocalVariable(name: "__r2l33", scope: !1383, file: !2, line: 806, type: !35)
!1383 = distinct !DILexicalBlock(scope: !1384, file: !2, line: 806, column: 22)
!1384 = distinct !DILexicalBlock(scope: !1385, file: !2, line: 805, column: 44)
!1385 = distinct !DILexicalBlock(scope: !1386, file: !2, line: 805, column: 21)
!1386 = distinct !DILexicalBlock(scope: !1387, file: !2, line: 796, column: 24)
!1387 = distinct !DILexicalBlock(scope: !1388, file: !2, line: 793, column: 21)
!1388 = distinct !DILexicalBlock(scope: !1377, file: !2, line: 793, column: 9)
!1389 = !DILocalVariable(name: "__r2l34", scope: !1383, file: !2, line: 806, type: !37)
!1390 = !DILocation(line: 0, scope: !1377)
!1391 = !DILocation(line: 785, column: 34, scope: !1377, atomGroup: 1, atomRank: 3)
!1392 = !DILocation(line: 785, column: 33, scope: !1377, atomGroup: 1, atomRank: 2)
!1393 = !DILocation(line: 787, column: 15, scope: !1394, atomGroup: 2, atomRank: 1)
!1394 = distinct !DILexicalBlock(scope: !1377, file: !2, line: 787, column: 9)
!1395 = !DILocation(line: 788, column: 9, scope: !1396)
!1396 = distinct !DILexicalBlock(scope: !1394, file: !2, line: 787, column: 21)
!1397 = !DILocation(line: 789, column: 9, scope: !1396)
!1398 = !DILocation(line: 790, column: 9, scope: !1396)
!1399 = !DILocation(line: 791, column: 9, scope: !1396)
!1400 = !DILocation(line: 793, column: 15, scope: !1388, atomGroup: 3, atomRank: 1)
!1401 = !DILocation(line: 794, column: 9, scope: !1387)
!1402 = !DILocation(line: 795, column: 66, scope: !1387)
!1403 = !DILocation(line: 795, column: 83, scope: !1387)
!1404 = !DILocation(line: 795, column: 112, scope: !1387)
!1405 = !DILocation(line: 795, column: 33, scope: !1387, atomGroup: 4, atomRank: 2)
!1406 = !DILocation(line: 795, column: 31, scope: !1387, atomGroup: 4, atomRank: 1)
!1407 = !DILocation(line: 796, column: 17, scope: !1387, atomGroup: 5, atomRank: 2)
!1408 = !DILocation(line: 796, column: 9, scope: !1387, atomGroup: 5, atomRank: 1)
!1409 = !DILocation(line: 798, column: 17, scope: !1386)
!1410 = !DILocation(line: 799, column: 17, scope: !1386)
!1411 = !DILocation(line: 799, column: 17, scope: !1386, atomGroup: 6, atomRank: 2)
!1412 = !DILocation(line: 799, column: 17, scope: !1386, atomGroup: 6, atomRank: 1)
!1413 = !DILocation(line: 800, column: 17, scope: !1386, atomGroup: 7, atomRank: 1)
!1414 = !DILocation(line: 802, column: 17, scope: !1386)
!1415 = !DILocation(line: 803, column: 17, scope: !1386)
!1416 = !DILocation(line: 804, column: 17, scope: !1386)
!1417 = !DILocation(line: 805, column: 21, scope: !1385)
!1418 = !DILocation(line: 805, column: 21, scope: !1385, atomGroup: 8, atomRank: 2)
!1419 = !DILocation(line: 805, column: 21, scope: !1385, atomGroup: 8, atomRank: 1)
!1420 = !DILocation(line: 806, column: 47, scope: !1383, atomGroup: 9, atomRank: 2)
!1421 = !DILocation(line: 0, scope: !1383)
!1422 = !DILocation(line: 806, column: 100, scope: !1383)
!1423 = !DILocation(line: 807, column: 17, scope: !1384)
!1424 = !DILocation(line: 808, column: 21, scope: !1425)
!1425 = distinct !DILexicalBlock(scope: !1385, file: !2, line: 807, column: 24)
!1426 = !DILocation(line: 814, column: 9, scope: !1427)
!1427 = distinct !DILexicalBlock(scope: !1428, file: !2, line: 813, column: 21)
!1428 = distinct !DILexicalBlock(scope: !1377, file: !2, line: 813, column: 9)
!1429 = !DILocation(line: 815, column: 5, scope: !1427)
!1430 = !DILocation(line: 816, column: 1, scope: !1377, atomGroup: 13, atomRank: 1)
!1431 = distinct !DISubprogram(name: "BtlAct_WarpBehindAttackHandler", scope: !2, file: !2, line: 819, type: !351, scopeLine: 819, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !1432, keyInstructions: true)
!1432 = !{!1433, !1434, !1435, !1441}
!1433 = !DILocalVariable(name: "chr", arg: 1, scope: !1431, file: !2, line: 819, type: !37)
!1434 = !DILocalVariable(name: "phase", arg: 2, scope: !1431, file: !2, line: 819, type: !35)
!1435 = !DILocalVariable(name: "__r2l35", scope: !1436, file: !2, line: 835, type: !35)
!1436 = distinct !DILexicalBlock(scope: !1437, file: !2, line: 835, column: 14)
!1437 = distinct !DILexicalBlock(scope: !1438, file: !2, line: 834, column: 36)
!1438 = distinct !DILexicalBlock(scope: !1439, file: !2, line: 834, column: 13)
!1439 = distinct !DILexicalBlock(scope: !1440, file: !2, line: 820, column: 21)
!1440 = distinct !DILexicalBlock(scope: !1431, file: !2, line: 820, column: 9)
!1441 = !DILocalVariable(name: "__r2l36", scope: !1436, file: !2, line: 835, type: !37)
!1442 = !DILocation(line: 0, scope: !1431)
!1443 = !DILocation(line: 820, column: 15, scope: !1440, atomGroup: 1, atomRank: 1)
!1444 = !DILocation(line: 821, column: 9, scope: !1439)
!1445 = !DILocation(line: 821, column: 30, scope: !1439)
!1446 = !DILocation(line: 821, column: 36, scope: !1439, atomGroup: 2, atomRank: 1)
!1447 = !DILocation(line: 822, column: 9, scope: !1439)
!1448 = !DILocation(line: 822, column: 30, scope: !1439)
!1449 = !DILocation(line: 822, column: 36, scope: !1439, atomGroup: 3, atomRank: 1)
!1450 = !DILocation(line: 823, column: 14, scope: !1451)
!1451 = distinct !DILexicalBlock(scope: !1439, file: !2, line: 823, column: 13)
!1452 = !DILocation(line: 823, column: 14, scope: !1451, atomGroup: 4, atomRank: 2)
!1453 = !DILocation(line: 823, column: 13, scope: !1451, atomGroup: 4, atomRank: 1)
!1454 = !DILocation(line: 824, column: 13, scope: !1455)
!1455 = distinct !DILexicalBlock(scope: !1451, file: !2, line: 823, column: 43)
!1456 = !DILocation(line: 825, column: 13, scope: !1455)
!1457 = !DILocation(line: 826, column: 13, scope: !1455)
!1458 = !DILocation(line: 827, column: 13, scope: !1455)
!1459 = !DILocation(line: 828, column: 13, scope: !1455)
!1460 = !DILocation(line: 829, column: 13, scope: !1455)
!1461 = !DILocation(line: 830, column: 13, scope: !1455)
!1462 = !DILocation(line: 831, column: 13, scope: !1455)
!1463 = !DILocation(line: 832, column: 13, scope: !1455)
!1464 = !DILocation(line: 833, column: 9, scope: !1455)
!1465 = !DILocation(line: 834, column: 13, scope: !1438)
!1466 = !DILocation(line: 834, column: 13, scope: !1438, atomGroup: 5, atomRank: 2)
!1467 = !DILocation(line: 834, column: 13, scope: !1438, atomGroup: 5, atomRank: 1)
!1468 = !DILocation(line: 835, column: 39, scope: !1436, atomGroup: 6, atomRank: 2)
!1469 = !DILocation(line: 0, scope: !1436)
!1470 = !DILocation(line: 835, column: 92, scope: !1436)
!1471 = !DILocation(line: 836, column: 9, scope: !1437)
!1472 = !DILocation(line: 837, column: 13, scope: !1473)
!1473 = distinct !DILexicalBlock(scope: !1438, file: !2, line: 836, column: 16)
!1474 = !DILocation(line: 841, column: 9, scope: !1475)
!1475 = distinct !DILexicalBlock(scope: !1476, file: !2, line: 840, column: 21)
!1476 = distinct !DILexicalBlock(scope: !1431, file: !2, line: 840, column: 9)
!1477 = !DILocation(line: 842, column: 5, scope: !1475)
!1478 = !DILocation(line: 843, column: 1, scope: !1431, atomGroup: 9, atomRank: 1)
!1479 = distinct !DISubprogram(name: "BtlAct_WarpAheadAttackHandler", scope: !2, file: !2, line: 846, type: !351, scopeLine: 846, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !1480, keyInstructions: true)
!1480 = !{!1481, !1482, !1483, !1489}
!1481 = !DILocalVariable(name: "chr", arg: 1, scope: !1479, file: !2, line: 846, type: !37)
!1482 = !DILocalVariable(name: "phase", arg: 2, scope: !1479, file: !2, line: 846, type: !35)
!1483 = !DILocalVariable(name: "__r2l37", scope: !1484, file: !2, line: 862, type: !35)
!1484 = distinct !DILexicalBlock(scope: !1485, file: !2, line: 862, column: 14)
!1485 = distinct !DILexicalBlock(scope: !1486, file: !2, line: 861, column: 36)
!1486 = distinct !DILexicalBlock(scope: !1487, file: !2, line: 861, column: 13)
!1487 = distinct !DILexicalBlock(scope: !1488, file: !2, line: 847, column: 21)
!1488 = distinct !DILexicalBlock(scope: !1479, file: !2, line: 847, column: 9)
!1489 = !DILocalVariable(name: "__r2l38", scope: !1484, file: !2, line: 862, type: !37)
!1490 = !DILocation(line: 0, scope: !1479)
!1491 = !DILocation(line: 847, column: 15, scope: !1488, atomGroup: 1, atomRank: 1)
!1492 = !DILocation(line: 848, column: 9, scope: !1487)
!1493 = !DILocation(line: 848, column: 30, scope: !1487)
!1494 = !DILocation(line: 848, column: 36, scope: !1487, atomGroup: 2, atomRank: 1)
!1495 = !DILocation(line: 849, column: 9, scope: !1487)
!1496 = !DILocation(line: 849, column: 30, scope: !1487)
!1497 = !DILocation(line: 849, column: 36, scope: !1487, atomGroup: 3, atomRank: 1)
!1498 = !DILocation(line: 850, column: 14, scope: !1499)
!1499 = distinct !DILexicalBlock(scope: !1487, file: !2, line: 850, column: 13)
!1500 = !DILocation(line: 850, column: 14, scope: !1499, atomGroup: 4, atomRank: 2)
!1501 = !DILocation(line: 850, column: 13, scope: !1499, atomGroup: 4, atomRank: 1)
!1502 = !DILocation(line: 851, column: 62, scope: !1503)
!1503 = distinct !DILexicalBlock(scope: !1499, file: !2, line: 850, column: 43)
!1504 = !DILocation(line: 851, column: 13, scope: !1503)
!1505 = !DILocation(line: 852, column: 13, scope: !1503)
!1506 = !DILocation(line: 853, column: 13, scope: !1503)
!1507 = !DILocation(line: 854, column: 13, scope: !1503)
!1508 = !DILocation(line: 855, column: 13, scope: !1503)
!1509 = !DILocation(line: 856, column: 13, scope: !1503)
!1510 = !DILocation(line: 857, column: 13, scope: !1503)
!1511 = !DILocation(line: 858, column: 13, scope: !1503)
!1512 = !DILocation(line: 859, column: 13, scope: !1503)
!1513 = !DILocation(line: 860, column: 9, scope: !1503)
!1514 = !DILocation(line: 861, column: 13, scope: !1486)
!1515 = !DILocation(line: 861, column: 13, scope: !1486, atomGroup: 5, atomRank: 2)
!1516 = !DILocation(line: 861, column: 13, scope: !1486, atomGroup: 5, atomRank: 1)
!1517 = !DILocation(line: 862, column: 39, scope: !1484, atomGroup: 6, atomRank: 2)
!1518 = !DILocation(line: 0, scope: !1484)
!1519 = !DILocation(line: 862, column: 92, scope: !1484)
!1520 = !DILocation(line: 863, column: 9, scope: !1485)
!1521 = !DILocation(line: 864, column: 13, scope: !1522)
!1522 = distinct !DILexicalBlock(scope: !1486, file: !2, line: 863, column: 16)
!1523 = !DILocation(line: 868, column: 9, scope: !1524)
!1524 = distinct !DILexicalBlock(scope: !1525, file: !2, line: 867, column: 21)
!1525 = distinct !DILexicalBlock(scope: !1479, file: !2, line: 867, column: 9)
!1526 = !DILocation(line: 869, column: 5, scope: !1524)
!1527 = !DILocation(line: 870, column: 1, scope: !1479, atomGroup: 9, atomRank: 1)
!1528 = !DISubprogram(name: "BtlMove_WarpAheadOfOpponent", scope: !2, file: !2, line: 37, type: !1143, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1529 = distinct !DISubprogram(name: "BtlAct_SlideToAttackHandler", scope: !2, file: !2, line: 876, type: !33, scopeLine: 876, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !1530, keyInstructions: true)
!1530 = !{!1531, !1532, !1533, !1534, !1535, !1536, !1537, !1538, !1539, !1542, !1543, !1544, !1545, !1553}
!1531 = !DILocalVariable(name: "chr", arg: 1, scope: !1529, file: !2, line: 876, type: !37)
!1532 = !DILocalVariable(name: "phase", arg: 2, scope: !1529, file: !2, line: 876, type: !35)
!1533 = !DILocalVariable(name: "point", scope: !1529, file: !2, line: 877, type: !14)
!1534 = !DILocalVariable(name: "target", scope: !1529, file: !2, line: 878, type: !14)
!1535 = !DILocalVariable(name: "step", scope: !1529, file: !2, line: 879, type: !13)
!1536 = !DILocalVariable(name: "counter", scope: !1529, file: !2, line: 880, type: !119)
!1537 = !DILocalVariable(name: "face", scope: !1529, file: !2, line: 881, type: !13)
!1538 = !DILocalVariable(name: "pose", scope: !1529, file: !2, line: 882, type: !760)
!1539 = !DILocalVariable(name: "dist", scope: !1540, file: !2, line: 885, type: !10)
!1540 = distinct !DILexicalBlock(scope: !1541, file: !2, line: 884, column: 21)
!1541 = distinct !DILexicalBlock(scope: !1529, file: !2, line: 884, column: 9)
!1542 = !DILocalVariable(name: "angle", scope: !1540, file: !2, line: 886, type: !10)
!1543 = !DILocalVariable(name: "extra", scope: !1540, file: !2, line: 887, type: !10)
!1544 = !DILocalVariable(name: "frames", scope: !1540, file: !2, line: 888, type: !35)
!1545 = !DILocalVariable(name: "__r2l39", scope: !1546, file: !2, line: 913, type: !35)
!1546 = distinct !DILexicalBlock(scope: !1547, file: !2, line: 913, column: 18)
!1547 = distinct !DILexicalBlock(scope: !1548, file: !2, line: 912, column: 40)
!1548 = distinct !DILexicalBlock(scope: !1549, file: !2, line: 912, column: 17)
!1549 = distinct !DILexicalBlock(scope: !1550, file: !2, line: 911, column: 30)
!1550 = distinct !DILexicalBlock(scope: !1551, file: !2, line: 911, column: 13)
!1551 = distinct !DILexicalBlock(scope: !1552, file: !2, line: 907, column: 21)
!1552 = distinct !DILexicalBlock(scope: !1529, file: !2, line: 907, column: 9)
!1553 = !DILocalVariable(name: "__r2l40", scope: !1546, file: !2, line: 913, type: !37)
!1554 = distinct !DIAssignID()
!1555 = !DILocation(line: 0, scope: !1529)
!1556 = distinct !DIAssignID()
!1557 = !DILocation(line: 877, column: 5, scope: !1529)
!1558 = !DILocation(line: 878, column: 5, scope: !1529)
!1559 = !DILocation(line: 879, column: 59, scope: !1529, atomGroup: 1, atomRank: 3)
!1560 = !DILocation(line: 881, column: 59, scope: !1529, atomGroup: 3, atomRank: 3)
!1561 = !DILocation(line: 882, column: 41, scope: !1529, atomGroup: 4, atomRank: 3)
!1562 = !DILocation(line: 884, column: 15, scope: !1541, atomGroup: 5, atomRank: 1)
!1563 = !DILocation(line: 0, scope: !1540)
!1564 = !DILocation(line: 890, column: 17, scope: !1540, atomGroup: 10, atomRank: 2)
!1565 = !DILocation(line: 890, column: 9, scope: !1540, atomGroup: 10, atomRank: 1)
!1566 = !DILocation(line: 896, column: 17, scope: !1567, atomGroup: 15, atomRank: 1)
!1567 = distinct !DILexicalBlock(scope: !1540, file: !2, line: 890, column: 41)
!1568 = !DILocation(line: 900, column: 17, scope: !1567, atomGroup: 18, atomRank: 1)
!1569 = !DILocation(line: 902, column: 73, scope: !1540)
!1570 = !DILocation(line: 902, column: 98, scope: !1540)
!1571 = !DILocation(line: 902, column: 107, scope: !1540)
!1572 = !DILocation(line: 902, column: 9, scope: !1540)
!1573 = !DILocation(line: 903, column: 9, scope: !1540)
!1574 = !DILocation(line: 904, column: 9, scope: !1540)
!1575 = !DILocation(line: 905, column: 9, scope: !1540)
!1576 = !DILocation(line: 907, column: 15, scope: !1552, atomGroup: 19, atomRank: 1)
!1577 = !DILocation(line: 882, column: 41, scope: !1529, atomGroup: 4, atomRank: 2)
!1578 = !DILocation(line: 880, column: 37, scope: !1529, atomGroup: 2, atomRank: 3)
!1579 = !DILocation(line: 880, column: 36, scope: !1529, atomGroup: 2, atomRank: 2)
!1580 = !DILocation(line: 908, column: 15, scope: !1551)
!1581 = !DILocation(line: 908, column: 21, scope: !1551, atomGroup: 20, atomRank: 1)
!1582 = !DILocation(line: 909, column: 15, scope: !1551)
!1583 = !DILocation(line: 909, column: 21, scope: !1551, atomGroup: 21, atomRank: 1)
!1584 = !DILocation(line: 910, column: 9, scope: !1551)
!1585 = !DILocation(line: 911, column: 13, scope: !1550)
!1586 = !DILocation(line: 911, column: 13, scope: !1550, atomGroup: 22, atomRank: 2)
!1587 = !DILocation(line: 911, column: 13, scope: !1550, atomGroup: 22, atomRank: 1)
!1588 = !DILocation(line: 911, column: 24, scope: !1550, atomGroup: 23, atomRank: 2)
!1589 = !DILocation(line: 911, column: 24, scope: !1550, atomGroup: 23, atomRank: 1)
!1590 = !DILocation(line: 912, column: 17, scope: !1548)
!1591 = !DILocation(line: 912, column: 17, scope: !1548, atomGroup: 24, atomRank: 2)
!1592 = !DILocation(line: 912, column: 17, scope: !1548, atomGroup: 24, atomRank: 1)
!1593 = !DILocation(line: 913, column: 43, scope: !1546, atomGroup: 25, atomRank: 2)
!1594 = !DILocation(line: 0, scope: !1546)
!1595 = !DILocation(line: 914, column: 13, scope: !1547)
!1596 = !DILocation(line: 0, scope: !1548)
!1597 = !DILocation(line: 918, column: 9, scope: !1551)
!1598 = !DILocation(line: 919, column: 9, scope: !1551)
!1599 = !DILocation(line: 920, column: 9, scope: !1551)
!1600 = !DILocation(line: 921, column: 9, scope: !1551)
!1601 = !DILocation(line: 923, column: 15, scope: !1602, atomGroup: 27, atomRank: 1)
!1602 = distinct !DILexicalBlock(scope: !1529, file: !2, line: 923, column: 9)
!1603 = !DILocation(line: 924, column: 9, scope: !1604)
!1604 = distinct !DILexicalBlock(scope: !1602, file: !2, line: 923, column: 21)
!1605 = !DILocation(line: 925, column: 9, scope: !1604)
!1606 = !DILocation(line: 926, column: 5, scope: !1604)
!1607 = !DILocation(line: 927, column: 1, scope: !1529)
!1608 = !DILocation(line: 927, column: 1, scope: !1529, atomGroup: 28, atomRank: 1)
!1609 = !DISubprogram(name: "BtlMove_CalcApproachPoint", scope: !2, file: !2, line: 38, type: !1610, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1610 = !DISubroutineType(types: !1611)
!1611 = !{null, !37, !418, !418, !10, !10, !10, !10}
!1612 = !DISubprogram(name: "Vec4_Sub", scope: !2, file: !2, line: 40, type: !1033, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1613 = !DISubprogram(name: "Vec4_Scale", scope: !2, file: !2, line: 41, type: !1614, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1614 = !DISubroutineType(types: !1615)
!1615 = !{null, !418, !418, !10}
!1616 = !DISubprogram(name: "Vec4_Copy", scope: !2, file: !2, line: 42, type: !1026, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1617 = !DISubprogram(name: "BtlMove_TurnToPoint", scope: !2, file: !2, line: 39, type: !1618, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1618 = !DISubroutineType(types: !1619)
!1619 = !{null, !37, !418, !10, !10}
!1620 = distinct !DISubprogram(name: "BtlAct_RushToAttackHandler", scope: !2, file: !2, line: 933, type: !351, scopeLine: 933, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !1621, keyInstructions: true)
!1621 = !{!1622, !1623, !1624, !1625, !1626, !1627, !1628, !1629, !1630, !1634, !1635, !1645}
!1622 = !DILocalVariable(name: "chr", arg: 1, scope: !1620, file: !2, line: 933, type: !37)
!1623 = !DILocalVariable(name: "phase", arg: 2, scope: !1620, file: !2, line: 933, type: !35)
!1624 = !DILocalVariable(name: "lead", scope: !1620, file: !2, line: 934, type: !22)
!1625 = !DILocalVariable(name: "counter", scope: !1620, file: !2, line: 935, type: !119)
!1626 = !DILocalVariable(name: "reach", scope: !1620, file: !2, line: 936, type: !35)
!1627 = !DILocalVariable(name: "stuck", scope: !1620, file: !2, line: 937, type: !35)
!1628 = !DILocalVariable(name: "speed", scope: !1620, file: !2, line: 938, type: !10)
!1629 = !DILocalVariable(name: "accel", scope: !1620, file: !2, line: 939, type: !10)
!1630 = !DILocalVariable(name: "__r2l41", scope: !1631, file: !2, line: 945, type: !35)
!1631 = distinct !DILexicalBlock(scope: !1632, file: !2, line: 945, column: 10)
!1632 = distinct !DILexicalBlock(scope: !1633, file: !2, line: 941, column: 21)
!1633 = distinct !DILexicalBlock(scope: !1620, file: !2, line: 941, column: 9)
!1634 = !DILocalVariable(name: "__r2l42", scope: !1631, file: !2, line: 945, type: !37)
!1635 = !DILocalVariable(name: "__r2l43", scope: !1636, file: !2, line: 998, type: !35)
!1636 = distinct !DILexicalBlock(scope: !1637, file: !2, line: 998, column: 22)
!1637 = distinct !DILexicalBlock(scope: !1638, file: !2, line: 997, column: 54)
!1638 = distinct !DILexicalBlock(scope: !1639, file: !2, line: 997, column: 21)
!1639 = distinct !DILexicalBlock(scope: !1640, file: !2, line: 995, column: 33)
!1640 = distinct !DILexicalBlock(scope: !1641, file: !2, line: 995, column: 17)
!1641 = distinct !DILexicalBlock(scope: !1642, file: !2, line: 976, column: 40)
!1642 = distinct !DILexicalBlock(scope: !1643, file: !2, line: 976, column: 13)
!1643 = distinct !DILexicalBlock(scope: !1644, file: !2, line: 975, column: 21)
!1644 = distinct !DILexicalBlock(scope: !1620, file: !2, line: 975, column: 9)
!1645 = !DILocalVariable(name: "__r2l44", scope: !1636, file: !2, line: 998, type: !37)
!1646 = !DILocation(line: 0, scope: !1620)
!1647 = !DILocation(line: 934, column: 57, scope: !1620, atomGroup: 1, atomRank: 3)
!1648 = !DILocation(line: 934, column: 33, scope: !1620, atomGroup: 1, atomRank: 2)
!1649 = !DILocation(line: 935, column: 37, scope: !1620, atomGroup: 2, atomRank: 3)
!1650 = !DILocation(line: 935, column: 36, scope: !1620, atomGroup: 2, atomRank: 2)
!1651 = !DILocation(line: 941, column: 15, scope: !1633, atomGroup: 3, atomRank: 1)
!1652 = !DILocation(line: 942, column: 9, scope: !1632)
!1653 = !DILocation(line: 943, column: 9, scope: !1632)
!1654 = !DILocation(line: 944, column: 9, scope: !1632)
!1655 = !DILocation(line: 945, column: 35, scope: !1631, atomGroup: 4, atomRank: 2)
!1656 = !DILocation(line: 0, scope: !1631)
!1657 = !DILocation(line: 945, column: 93, scope: !1631)
!1658 = !DILocation(line: 946, column: 9, scope: !1632)
!1659 = !DILocation(line: 948, column: 15, scope: !1660, atomGroup: 6, atomRank: 1)
!1660 = distinct !DILexicalBlock(scope: !1620, file: !2, line: 948, column: 9)
!1661 = !DILocation(line: 950, column: 50, scope: !1662)
!1662 = distinct !DILexicalBlock(scope: !1660, file: !2, line: 948, column: 21)
!1663 = !DILocation(line: 950, column: 67, scope: !1662)
!1664 = !DILocation(line: 950, column: 80, scope: !1662)
!1665 = !DILocation(line: 950, column: 17, scope: !1662, atomGroup: 8, atomRank: 2)
!1666 = !DILocation(line: 950, column: 15, scope: !1662, atomGroup: 8, atomRank: 1)
!1667 = !DILocation(line: 952, column: 17, scope: !1662, atomGroup: 10, atomRank: 2)
!1668 = !DILocation(line: 952, column: 9, scope: !1662, atomGroup: 10, atomRank: 1)
!1669 = !DILocation(line: 954, column: 17, scope: !1670)
!1670 = distinct !DILexicalBlock(scope: !1662, file: !2, line: 952, column: 37)
!1671 = !DILocation(line: 955, column: 41, scope: !1670)
!1672 = !DILocation(line: 955, column: 41, scope: !1670, atomGroup: 11, atomRank: 2)
!1673 = !DILocation(line: 957, column: 17, scope: !1670)
!1674 = !DILocation(line: 958, column: 21, scope: !1675)
!1675 = distinct !DILexicalBlock(scope: !1670, file: !2, line: 958, column: 21)
!1676 = !DILocation(line: 958, column: 21, scope: !1675, atomGroup: 13, atomRank: 2)
!1677 = !DILocation(line: 958, column: 21, scope: !1675, atomGroup: 13, atomRank: 1)
!1678 = !DILocation(line: 959, column: 21, scope: !1679)
!1679 = distinct !DILexicalBlock(scope: !1675, file: !2, line: 958, column: 49)
!1680 = !DILocation(line: 960, column: 17, scope: !1679)
!1681 = !DILocation(line: 961, column: 17, scope: !1670)
!1682 = !DILocation(line: 962, column: 17, scope: !1670)
!1683 = !DILocation(line: 963, column: 17, scope: !1670)
!1684 = !DILocation(line: 964, column: 17, scope: !1670)
!1685 = !DILocation(line: 965, column: 17, scope: !1670, atomGroup: 14, atomRank: 1)
!1686 = !DILocation(line: 967, column: 21, scope: !1687)
!1687 = distinct !DILexicalBlock(scope: !1670, file: !2, line: 967, column: 21)
!1688 = !DILocation(line: 967, column: 21, scope: !1687, atomGroup: 15, atomRank: 2)
!1689 = !DILocation(line: 967, column: 21, scope: !1687, atomGroup: 15, atomRank: 1)
!1690 = !DILocation(line: 968, column: 21, scope: !1691)
!1691 = distinct !DILexicalBlock(scope: !1687, file: !2, line: 967, column: 46)
!1692 = !DILocation(line: 969, column: 17, scope: !1691)
!1693 = !DILocation(line: 0, scope: !1662)
!1694 = !DILocation(line: 972, column: 9, scope: !1662)
!1695 = !DILocation(line: 973, column: 9, scope: !1662)
!1696 = !DILocation(line: 975, column: 15, scope: !1644, atomGroup: 17, atomRank: 1)
!1697 = !DILocation(line: 976, column: 13, scope: !1642)
!1698 = !DILocation(line: 976, column: 32, scope: !1642, atomGroup: 18, atomRank: 2)
!1699 = !DILocation(line: 976, column: 32, scope: !1642, atomGroup: 18, atomRank: 1)
!1700 = !DILocation(line: 979, column: 17, scope: !1701)
!1701 = distinct !DILexicalBlock(scope: !1641, file: !2, line: 979, column: 17)
!1702 = !DILocation(line: 979, column: 46, scope: !1701)
!1703 = !DILocation(line: 979, column: 44, scope: !1701, atomGroup: 21, atomRank: 2)
!1704 = !DILocation(line: 982, column: 17, scope: !1705)
!1705 = distinct !DILexicalBlock(scope: !1641, file: !2, line: 982, column: 17)
!1706 = !DILocation(line: 982, column: 17, scope: !1705, atomGroup: 23, atomRank: 2)
!1707 = !DILocation(line: 985, column: 30, scope: !1708)
!1708 = distinct !DILexicalBlock(scope: !1641, file: !2, line: 985, column: 17)
!1709 = !DILocation(line: 985, column: 51, scope: !1708)
!1710 = !DILocation(line: 985, column: 17, scope: !1708)
!1711 = !DILocation(line: 985, column: 58, scope: !1708, atomGroup: 25, atomRank: 2)
!1712 = !DILocation(line: 985, column: 58, scope: !1708, atomGroup: 25, atomRank: 1)
!1713 = !DILocation(line: 986, column: 21, scope: !1714)
!1714 = distinct !DILexicalBlock(scope: !1715, file: !2, line: 986, column: 21)
!1715 = distinct !DILexicalBlock(scope: !1708, file: !2, line: 985, column: 75)
!1716 = !DILocation(line: 986, column: 21, scope: !1714, atomGroup: 26, atomRank: 2)
!1717 = !DILocation(line: 986, column: 32, scope: !1714, atomGroup: 27, atomRank: 2)
!1718 = !DILocation(line: 986, column: 32, scope: !1714, atomGroup: 27, atomRank: 1)
!1719 = !DILocation(line: 0, scope: !1708)
!1720 = !DILocation(line: 0, scope: !1641)
!1721 = !DILocation(line: 992, column: 18, scope: !1722)
!1722 = distinct !DILexicalBlock(scope: !1641, file: !2, line: 992, column: 17)
!1723 = !DILocation(line: 992, column: 18, scope: !1722, atomGroup: 30, atomRank: 2)
!1724 = !DILocation(line: 992, column: 17, scope: !1722, atomGroup: 30, atomRank: 1)
!1725 = !DILocation(line: 995, column: 23, scope: !1640, atomGroup: 32, atomRank: 1)
!1726 = !DILocation(line: 996, column: 17, scope: !1639)
!1727 = !DILocation(line: 996, column: 38, scope: !1639)
!1728 = !DILocation(line: 996, column: 44, scope: !1639, atomGroup: 34, atomRank: 1)
!1729 = !DILocation(line: 997, column: 21, scope: !1638)
!1730 = !DILocation(line: 997, column: 21, scope: !1638, atomGroup: 35, atomRank: 2)
!1731 = !DILocation(line: 997, column: 43, scope: !1638, atomGroup: 35, atomRank: 1)
!1732 = !DILocation(line: 998, column: 47, scope: !1636, atomGroup: 37, atomRank: 2)
!1733 = !DILocation(line: 0, scope: !1636)
!1734 = !DILocation(line: 998, column: 100, scope: !1636)
!1735 = !DILocation(line: 999, column: 17, scope: !1637)
!1736 = !DILocation(line: 1000, column: 21, scope: !1737)
!1737 = distinct !DILexicalBlock(scope: !1638, file: !2, line: 999, column: 24)
!1738 = !DILocation(line: 1006, column: 9, scope: !1739)
!1739 = distinct !DILexicalBlock(scope: !1740, file: !2, line: 1005, column: 21)
!1740 = distinct !DILexicalBlock(scope: !1620, file: !2, line: 1005, column: 9)
!1741 = !DILocation(line: 1007, column: 5, scope: !1739)
!1742 = !DILocation(line: 1008, column: 1, scope: !1620, atomGroup: 40, atomRank: 1)
!1743 = !DISubprogram(name: "BtlOpp_GetClosingTime", scope: !2, file: !2, line: 66, type: !426, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1744 = distinct !DISubprogram(name: "BtlAct_HopBackAttackHandler", scope: !2, file: !2, line: 1011, type: !351, scopeLine: 1011, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !1745, keyInstructions: true)
!1745 = !{!1746, !1747, !1748, !1751, !1757}
!1746 = !DILocalVariable(name: "chr", arg: 1, scope: !1744, file: !2, line: 1011, type: !37)
!1747 = !DILocalVariable(name: "phase", arg: 2, scope: !1744, file: !2, line: 1011, type: !35)
!1748 = !DILocalVariable(name: "speed", scope: !1749, file: !2, line: 1018, type: !10)
!1749 = distinct !DILexicalBlock(scope: !1750, file: !2, line: 1017, column: 21)
!1750 = distinct !DILexicalBlock(scope: !1744, file: !2, line: 1017, column: 9)
!1751 = !DILocalVariable(name: "__r2l45", scope: !1752, file: !2, line: 1023, type: !35)
!1752 = distinct !DILexicalBlock(scope: !1753, file: !2, line: 1023, column: 18)
!1753 = distinct !DILexicalBlock(scope: !1754, file: !2, line: 1022, column: 40)
!1754 = distinct !DILexicalBlock(scope: !1755, file: !2, line: 1022, column: 17)
!1755 = distinct !DILexicalBlock(scope: !1756, file: !2, line: 1021, column: 55)
!1756 = distinct !DILexicalBlock(scope: !1749, file: !2, line: 1021, column: 13)
!1757 = !DILocalVariable(name: "__r2l46", scope: !1752, file: !2, line: 1023, type: !37)
!1758 = !DILocation(line: 0, scope: !1744)
!1759 = !DILocation(line: 1012, column: 15, scope: !1760, atomGroup: 1, atomRank: 1)
!1760 = distinct !DILexicalBlock(scope: !1744, file: !2, line: 1012, column: 9)
!1761 = !DILocation(line: 1013, column: 9, scope: !1762)
!1762 = distinct !DILexicalBlock(scope: !1760, file: !2, line: 1012, column: 21)
!1763 = !DILocation(line: 1014, column: 9, scope: !1762)
!1764 = !DILocation(line: 1015, column: 9, scope: !1762)
!1765 = !DILocation(line: 1017, column: 15, scope: !1750, atomGroup: 2, atomRank: 1)
!1766 = !DILocation(line: 1018, column: 21, scope: !1749, atomGroup: 3, atomRank: 2)
!1767 = !DILocation(line: 0, scope: !1749)
!1768 = !DILocation(line: 1020, column: 9, scope: !1749)
!1769 = !DILocation(line: 1021, column: 13, scope: !1756)
!1770 = !DILocation(line: 1021, column: 38, scope: !1756, atomGroup: 4, atomRank: 2)
!1771 = !DILocation(line: 1021, column: 38, scope: !1756, atomGroup: 4, atomRank: 1)
!1772 = !DILocation(line: 1022, column: 17, scope: !1754)
!1773 = !DILocation(line: 1022, column: 17, scope: !1754, atomGroup: 5, atomRank: 2)
!1774 = !DILocation(line: 1022, column: 17, scope: !1754, atomGroup: 5, atomRank: 1)
!1775 = !DILocation(line: 1023, column: 43, scope: !1752, atomGroup: 6, atomRank: 2)
!1776 = !DILocation(line: 0, scope: !1752)
!1777 = !DILocation(line: 1024, column: 13, scope: !1753)
!1778 = !DILocation(line: 0, scope: !1754)
!1779 = !DILocation(line: 1028, column: 9, scope: !1749)
!1780 = !DILocation(line: 1029, column: 9, scope: !1749)
!1781 = !DILocation(line: 1031, column: 15, scope: !1782, atomGroup: 8, atomRank: 1)
!1782 = distinct !DILexicalBlock(scope: !1744, file: !2, line: 1031, column: 9)
!1783 = !DILocation(line: 1032, column: 9, scope: !1784)
!1784 = distinct !DILexicalBlock(scope: !1782, file: !2, line: 1031, column: 21)
!1785 = !DILocation(line: 1033, column: 5, scope: !1784)
!1786 = !DILocation(line: 1034, column: 1, scope: !1744, atomGroup: 9, atomRank: 1)
!1787 = distinct !DISubprogram(name: "BtlAct_CircleDashHandler", scope: !2, file: !2, line: 1040, type: !33, scopeLine: 1040, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !1788, keyInstructions: true)
!1788 = !{!1789, !1790, !1791, !1792, !1793, !1794, !1795, !1796, !1799, !1806, !1807, !1812, !1813, !1814, !1815, !1816, !1818, !1819, !1825, !1826, !1834, !1835, !1839}
!1789 = !DILocalVariable(name: "chr", arg: 1, scope: !1787, file: !2, line: 1040, type: !37)
!1790 = !DILocalVariable(name: "phase", arg: 2, scope: !1787, file: !2, line: 1040, type: !35)
!1791 = !DILocalVariable(name: "counter", scope: !1787, file: !2, line: 1041, type: !119)
!1792 = !DILocalVariable(name: "baseYaw", scope: !1787, file: !2, line: 1042, type: !22)
!1793 = !DILocalVariable(name: "flag", scope: !1787, file: !2, line: 1043, type: !35)
!1794 = !DILocalVariable(name: "lean", scope: !1787, file: !2, line: 1044, type: !10)
!1795 = !DILocalVariable(name: "speed", scope: !1787, file: !2, line: 1045, type: !10)
!1796 = !DILocalVariable(name: "pose", scope: !1797, file: !2, line: 1048, type: !760)
!1797 = distinct !DILexicalBlock(scope: !1798, file: !2, line: 1047, column: 21)
!1798 = distinct !DILexicalBlock(scope: !1787, file: !2, line: 1047, column: 9)
!1799 = !DILocalVariable(name: "__r2l47", scope: !1800, file: !2, line: 1074, type: !35)
!1800 = distinct !DILexicalBlock(scope: !1801, file: !2, line: 1074, column: 22)
!1801 = distinct !DILexicalBlock(scope: !1802, file: !2, line: 1073, column: 41)
!1802 = distinct !DILexicalBlock(scope: !1803, file: !2, line: 1073, column: 21)
!1803 = distinct !DILexicalBlock(scope: !1804, file: !2, line: 1064, column: 37)
!1804 = distinct !DILexicalBlock(scope: !1805, file: !2, line: 1061, column: 21)
!1805 = distinct !DILexicalBlock(scope: !1787, file: !2, line: 1061, column: 9)
!1806 = !DILocalVariable(name: "__r2l48", scope: !1800, file: !2, line: 1074, type: !37)
!1807 = !DILocalVariable(name: "__r2l49", scope: !1808, file: !2, line: 1089, type: !10)
!1808 = distinct !DILexicalBlock(scope: !1809, file: !2, line: 1089, column: 18)
!1809 = distinct !DILexicalBlock(scope: !1810, file: !2, line: 1089, column: 17)
!1810 = distinct !DILexicalBlock(scope: !1811, file: !2, line: 1087, column: 19)
!1811 = distinct !DILexicalBlock(scope: !1804, file: !2, line: 1087, column: 13)
!1812 = !DILocalVariable(name: "__r2l50", scope: !1808, file: !2, line: 1089, type: !10)
!1813 = !DILocalVariable(name: "__r2l51", scope: !1808, file: !2, line: 1089, type: !36)
!1814 = !DILocalVariable(name: "__r2l52", scope: !1808, file: !2, line: 1089, type: !36)
!1815 = !DILocalVariable(name: "__r2l53", scope: !1808, file: !2, line: 1089, type: !37)
!1816 = !DILocalVariable(name: "__r2l54", scope: !1817, file: !2, line: 1101, type: !10)
!1817 = distinct !DILexicalBlock(scope: !1804, file: !2, line: 1101, column: 10)
!1818 = !DILocalVariable(name: "__r2l55", scope: !1817, file: !2, line: 1101, type: !37)
!1819 = !DILocalVariable(name: "__r2l56", scope: !1820, file: !2, line: 1122, type: !35)
!1820 = distinct !DILexicalBlock(scope: !1821, file: !2, line: 1122, column: 22)
!1821 = distinct !DILexicalBlock(scope: !1822, file: !2, line: 1122, column: 21)
!1822 = distinct !DILexicalBlock(scope: !1823, file: !2, line: 1106, column: 37)
!1823 = distinct !DILexicalBlock(scope: !1824, file: !2, line: 1104, column: 21)
!1824 = distinct !DILexicalBlock(scope: !1787, file: !2, line: 1104, column: 9)
!1825 = !DILocalVariable(name: "__r2l57", scope: !1820, file: !2, line: 1122, type: !37)
!1826 = !DILocalVariable(name: "__r2l58", scope: !1827, file: !2, line: 1151, type: !35)
!1827 = distinct !DILexicalBlock(scope: !1828, file: !2, line: 1151, column: 22)
!1828 = distinct !DILexicalBlock(scope: !1829, file: !2, line: 1150, column: 55)
!1829 = distinct !DILexicalBlock(scope: !1830, file: !2, line: 1150, column: 21)
!1830 = distinct !DILexicalBlock(scope: !1831, file: !2, line: 1149, column: 92)
!1831 = distinct !DILexicalBlock(scope: !1832, file: !2, line: 1149, column: 17)
!1832 = distinct !DILexicalBlock(scope: !1833, file: !2, line: 1144, column: 42)
!1833 = distinct !DILexicalBlock(scope: !1823, file: !2, line: 1144, column: 13)
!1834 = !DILocalVariable(name: "__r2l59", scope: !1827, file: !2, line: 1151, type: !37)
!1835 = !DILocalVariable(name: "__r2l60", scope: !1836, file: !2, line: 1154, type: !35)
!1836 = distinct !DILexicalBlock(scope: !1837, file: !2, line: 1154, column: 22)
!1837 = distinct !DILexicalBlock(scope: !1838, file: !2, line: 1153, column: 55)
!1838 = distinct !DILexicalBlock(scope: !1830, file: !2, line: 1153, column: 21)
!1839 = !DILocalVariable(name: "__r2l61", scope: !1836, file: !2, line: 1154, type: !37)
!1840 = !DILocation(line: 0, scope: !1787)
!1841 = !DILocation(line: 1041, column: 42, scope: !1787)
!1842 = !DILocation(line: 1041, column: 37, scope: !1787, atomGroup: 1, atomRank: 3)
!1843 = !DILocation(line: 1041, column: 36, scope: !1787, atomGroup: 1, atomRank: 2)
!1844 = !DILocation(line: 1042, column: 60, scope: !1787, atomGroup: 2, atomRank: 3)
!1845 = !DILocation(line: 1042, column: 36, scope: !1787, atomGroup: 2, atomRank: 2)
!1846 = !DILocation(line: 1047, column: 15, scope: !1798, atomGroup: 3, atomRank: 1)
!1847 = !DILocation(line: 1048, column: 45, scope: !1797, atomGroup: 4, atomRank: 3)
!1848 = !DILocation(line: 1048, column: 45, scope: !1797, atomGroup: 4, atomRank: 2)
!1849 = !DILocation(line: 0, scope: !1797)
!1850 = !DILocation(line: 1050, column: 9, scope: !1797)
!1851 = !DILocation(line: 1051, column: 9, scope: !1797)
!1852 = !DILocation(line: 1052, column: 9, scope: !1797)
!1853 = !DILocation(line: 1053, column: 9, scope: !1797)
!1854 = !DILocation(line: 1054, column: 15, scope: !1797)
!1855 = !DILocation(line: 1054, column: 21, scope: !1797, atomGroup: 5, atomRank: 1)
!1856 = !DILocation(line: 1055, column: 15, scope: !1797)
!1857 = !DILocation(line: 1055, column: 21, scope: !1797, atomGroup: 6, atomRank: 1)
!1858 = !DILocation(line: 1056, column: 22, scope: !1859)
!1859 = distinct !DILexicalBlock(scope: !1797, file: !2, line: 1056, column: 13)
!1860 = !DILocation(line: 1056, column: 20, scope: !1859, atomGroup: 7, atomRank: 2)
!1861 = !DILocation(line: 1056, column: 20, scope: !1859, atomGroup: 7, atomRank: 1)
!1862 = !DILocation(line: 1057, column: 26, scope: !1863)
!1863 = distinct !DILexicalBlock(scope: !1859, file: !2, line: 1056, column: 55)
!1864 = !DILocation(line: 1057, column: 26, scope: !1863, atomGroup: 8, atomRank: 2)
!1865 = !DILocation(line: 1057, column: 26, scope: !1863, atomGroup: 8, atomRank: 1)
!1866 = !DILocation(line: 1058, column: 9, scope: !1863)
!1867 = !DILocation(line: 1059, column: 48, scope: !1797)
!1868 = !DILocation(line: 1059, column: 50, scope: !1797)
!1869 = !DILocation(line: 1059, column: 20, scope: !1797, atomGroup: 9, atomRank: 2)
!1870 = !DILocation(line: 1059, column: 18, scope: !1797, atomGroup: 9, atomRank: 1)
!1871 = !DILocation(line: 1061, column: 15, scope: !1805, atomGroup: 10, atomRank: 1)
!1872 = !DILocation(line: 1064, column: 17, scope: !1804, atomGroup: 13, atomRank: 2)
!1873 = !DILocation(line: 1064, column: 9, scope: !1804, atomGroup: 13, atomRank: 1)
!1874 = !DILocation(line: 1066, column: 17, scope: !1803)
!1875 = !DILocation(line: 1068, column: 17, scope: !1803, atomGroup: 15, atomRank: 1)
!1876 = !DILocation(line: 1070, column: 17, scope: !1803)
!1877 = !DILocation(line: 1073, column: 21, scope: !1802)
!1878 = !DILocation(line: 1073, column: 21, scope: !1802, atomGroup: 18, atomRank: 2)
!1879 = !DILocation(line: 1073, column: 21, scope: !1802, atomGroup: 18, atomRank: 1)
!1880 = !DILocation(line: 1074, column: 47, scope: !1800, atomGroup: 19, atomRank: 2)
!1881 = !DILocation(line: 0, scope: !1800)
!1882 = !DILocation(line: 1074, column: 105, scope: !1800)
!1883 = !DILocation(line: 1075, column: 21, scope: !1801)
!1884 = !DILocation(line: 1076, column: 21, scope: !1801)
!1885 = !DILocation(line: 1077, column: 17, scope: !1801)
!1886 = !DILocation(line: 1080, column: 17, scope: !1803)
!1887 = !DILocation(line: 1081, column: 21, scope: !1888)
!1888 = distinct !DILexicalBlock(scope: !1803, file: !2, line: 1081, column: 21)
!1889 = !DILocation(line: 1081, column: 21, scope: !1888, atomGroup: 22, atomRank: 2)
!1890 = !DILocation(line: 1081, column: 21, scope: !1888, atomGroup: 22, atomRank: 1)
!1891 = !DILocation(line: 1082, column: 21, scope: !1892)
!1892 = distinct !DILexicalBlock(scope: !1888, file: !2, line: 1081, column: 46)
!1893 = !DILocation(line: 1083, column: 17, scope: !1892)
!1894 = !DILocation(line: 1084, column: 40, scope: !1803)
!1895 = !DILocation(line: 1084, column: 38, scope: !1803, atomGroup: 23, atomRank: 2)
!1896 = !DILocation(line: 1085, column: 17, scope: !1803, atomGroup: 24, atomRank: 1)
!1897 = !DILocation(line: 1088, column: 21, scope: !1810, atomGroup: 26, atomRank: 2)
!1898 = !DILocation(line: 0, scope: !1808)
!1899 = !DILocation(line: 1089, column: 74, scope: !1808, atomGroup: 28, atomRank: 2)
!1900 = !DILocation(line: 1089, column: 108, scope: !1808)
!1901 = !DILocation(line: 1089, column: 134, scope: !1808, atomGroup: 29, atomRank: 3)
!1902 = !DILocation(line: 1089, column: 134, scope: !1808, atomGroup: 29, atomRank: 2)
!1903 = !DILocation(line: 1089, column: 167, scope: !1808)
!1904 = !DILocation(line: 1089, column: 180, scope: !1808, atomGroup: 30, atomRank: 2)
!1905 = !DILocation(line: 1089, column: 215, scope: !1808)
!1906 = !DILocation(line: 1089, column: 17, scope: !1809, atomGroup: 32, atomRank: 2)
!1907 = !DILocation(line: 1089, column: 17, scope: !1809, atomGroup: 32, atomRank: 1)
!1908 = !DILocation(line: 1090, column: 30, scope: !1909)
!1909 = distinct !DILexicalBlock(scope: !1809, file: !2, line: 1089, column: 288)
!1910 = !DILocation(line: 1090, column: 30, scope: !1909, atomGroup: 33, atomRank: 2)
!1911 = !DILocation(line: 1090, column: 30, scope: !1909, atomGroup: 33, atomRank: 1)
!1912 = !DILocation(line: 1091, column: 13, scope: !1909)
!1913 = !DILocation(line: 1092, column: 13, scope: !1810)
!1914 = !DILocation(line: 1093, column: 13, scope: !1810)
!1915 = !DILocation(line: 1094, column: 13, scope: !1810)
!1916 = !DILocation(line: 1095, column: 13, scope: !1810)
!1917 = !DILocation(line: 1096, column: 13, scope: !1810)
!1918 = !DILocation(line: 1097, column: 9, scope: !1810)
!1919 = !DILocation(line: 1098, column: 32, scope: !1920)
!1920 = distinct !DILexicalBlock(scope: !1811, file: !2, line: 1097, column: 16)
!1921 = !DILocation(line: 1098, column: 45, scope: !1920)
!1922 = !DILocation(line: 1098, column: 31, scope: !1920)
!1923 = !DILocation(line: 1098, column: 13, scope: !1920)
!1924 = !DILocation(line: 1099, column: 13, scope: !1920)
!1925 = !DILocation(line: 1101, column: 35, scope: !1817)
!1926 = !DILocation(line: 1101, column: 56, scope: !1817)
!1927 = !DILocation(line: 1101, column: 62, scope: !1817, atomGroup: 34, atomRank: 2)
!1928 = !DILocation(line: 0, scope: !1817)
!1929 = !DILocation(line: 1101, column: 100, scope: !1817)
!1930 = !DILocation(line: 1102, column: 9, scope: !1804)
!1931 = !DILocation(line: 1104, column: 15, scope: !1824, atomGroup: 36, atomRank: 1)
!1932 = !DILocation(line: 1106, column: 17, scope: !1823, atomGroup: 38, atomRank: 2)
!1933 = !DILocation(line: 1106, column: 9, scope: !1823, atomGroup: 38, atomRank: 1)
!1934 = !DILocation(line: 1108, column: 21, scope: !1935)
!1935 = distinct !DILexicalBlock(scope: !1822, file: !2, line: 1108, column: 21)
!1936 = !DILocation(line: 1108, column: 21, scope: !1935, atomGroup: 39, atomRank: 2)
!1937 = !DILocation(line: 1108, column: 21, scope: !1935, atomGroup: 39, atomRank: 1)
!1938 = !DILocation(line: 1114, column: 21, scope: !1939)
!1939 = distinct !DILexicalBlock(scope: !1822, file: !2, line: 1114, column: 21)
!1940 = !DILocation(line: 1114, column: 21, scope: !1939, atomGroup: 43, atomRank: 2)
!1941 = !DILocation(line: 1114, column: 21, scope: !1939, atomGroup: 43, atomRank: 1)
!1942 = !DILocation(line: 1116, column: 21, scope: !1943)
!1943 = distinct !DILexicalBlock(scope: !1939, file: !2, line: 1114, column: 55)
!1944 = !DILocation(line: 1116, column: 42, scope: !1943)
!1945 = !DILocation(line: 1116, column: 48, scope: !1943, atomGroup: 45, atomRank: 1)
!1946 = !DILocation(line: 1117, column: 17, scope: !1943)
!1947 = !DILocation(line: 0, scope: !1823)
!1948 = !DILocation(line: 1118, column: 21, scope: !1949)
!1949 = distinct !DILexicalBlock(scope: !1822, file: !2, line: 1118, column: 21)
!1950 = !DILocation(line: 1118, column: 34, scope: !1949)
!1951 = !DILocation(line: 1118, column: 34, scope: !1949, atomGroup: 46, atomRank: 2)
!1952 = !DILocation(line: 1118, column: 34, scope: !1949, atomGroup: 46, atomRank: 1)
!1953 = !DILocation(line: 1120, column: 21, scope: !1954)
!1954 = distinct !DILexicalBlock(scope: !1949, file: !2, line: 1118, column: 39)
!1955 = !DILocation(line: 1120, column: 42, scope: !1954)
!1956 = !DILocation(line: 1120, column: 48, scope: !1954, atomGroup: 48, atomRank: 1)
!1957 = !DILocation(line: 1121, column: 17, scope: !1954)
!1958 = !DILocation(line: 0, scope: !1822)
!1959 = !DILocation(line: 1122, column: 47, scope: !1820, atomGroup: 49, atomRank: 2)
!1960 = !DILocation(line: 0, scope: !1820)
!1961 = !DILocation(line: 1122, column: 109, scope: !1820)
!1962 = !DILocation(line: 1122, column: 21, scope: !1821, atomGroup: 51, atomRank: 2)
!1963 = !DILocation(line: 1122, column: 21, scope: !1821, atomGroup: 51, atomRank: 1)
!1964 = !DILocation(line: 1124, column: 21, scope: !1965)
!1965 = distinct !DILexicalBlock(scope: !1821, file: !2, line: 1122, column: 153)
!1966 = !DILocation(line: 1124, column: 42, scope: !1965)
!1967 = !DILocation(line: 1124, column: 48, scope: !1965)
!1968 = !DILocation(line: 1124, column: 48, scope: !1965, atomGroup: 53, atomRank: 2)
!1969 = !DILocation(line: 1124, column: 48, scope: !1965, atomGroup: 53, atomRank: 1)
!1970 = !DILocation(line: 1125, column: 17, scope: !1965)
!1971 = !DILocation(line: 1126, column: 22, scope: !1972)
!1972 = distinct !DILexicalBlock(scope: !1822, file: !2, line: 1126, column: 21)
!1973 = !DILocation(line: 1126, column: 22, scope: !1972, atomGroup: 54, atomRank: 2)
!1974 = !DILocation(line: 1129, column: 34, scope: !1975)
!1975 = distinct !DILexicalBlock(scope: !1822, file: !2, line: 1129, column: 21)
!1976 = !DILocation(line: 1129, column: 55, scope: !1975)
!1977 = !DILocation(line: 1129, column: 21, scope: !1975)
!1978 = !DILocation(line: 1129, column: 62, scope: !1975, atomGroup: 56, atomRank: 2)
!1979 = !DILocation(line: 1129, column: 62, scope: !1975, atomGroup: 56, atomRank: 1)
!1980 = !DILocation(line: 1130, column: 25, scope: !1981)
!1981 = distinct !DILexicalBlock(scope: !1982, file: !2, line: 1130, column: 25)
!1982 = distinct !DILexicalBlock(scope: !1975, file: !2, line: 1129, column: 79)
!1983 = !DILocation(line: 1130, column: 25, scope: !1981, atomGroup: 57, atomRank: 2)
!1984 = !DILocation(line: 1130, column: 25, scope: !1981, atomGroup: 57, atomRank: 1)
!1985 = !DILocation(line: 1130, column: 36, scope: !1981, atomGroup: 58, atomRank: 2)
!1986 = !DILocation(line: 1130, column: 36, scope: !1981, atomGroup: 58, atomRank: 1)
!1987 = !DILocation(line: 1135, column: 30, scope: !1988, atomGroup: 61, atomRank: 1)
!1988 = distinct !DILexicalBlock(scope: !1975, file: !2, line: 1134, column: 24)
!1989 = !DILocation(line: 1141, column: 13, scope: !1990, atomGroup: 63, atomRank: 2)
!1990 = distinct !DILexicalBlock(scope: !1823, file: !2, line: 1141, column: 13)
!1991 = !DILocation(line: 1141, column: 13, scope: !1990, atomGroup: 63, atomRank: 1)
!1992 = !DILocation(line: 1142, column: 13, scope: !1993)
!1993 = distinct !DILexicalBlock(scope: !1990, file: !2, line: 1141, column: 19)
!1994 = !DILocation(line: 1143, column: 9, scope: !1993)
!1995 = !DILocation(line: 1144, column: 13, scope: !1833)
!1996 = !DILocation(line: 1144, column: 13, scope: !1833, atomGroup: 64, atomRank: 2)
!1997 = !DILocation(line: 1144, column: 13, scope: !1833, atomGroup: 64, atomRank: 1)
!1998 = !DILocation(line: 1146, column: 17, scope: !1999)
!1999 = distinct !DILexicalBlock(scope: !1832, file: !2, line: 1146, column: 17)
!2000 = !DILocation(line: 1146, column: 36, scope: !1999, atomGroup: 66, atomRank: 2)
!2001 = !DILocation(line: 1146, column: 36, scope: !1999, atomGroup: 66, atomRank: 1)
!2002 = !DILocation(line: 1149, column: 51, scope: !1831)
!2003 = !DILocation(line: 1149, column: 72, scope: !1831)
!2004 = !DILocation(line: 1149, column: 70, scope: !1831)
!2005 = !DILocation(line: 1149, column: 33, scope: !1831)
!2006 = !DILocation(line: 1149, column: 17, scope: !1831)
!2007 = !DILocation(line: 1149, column: 83, scope: !1831, atomGroup: 68, atomRank: 2)
!2008 = !DILocation(line: 1149, column: 83, scope: !1831, atomGroup: 68, atomRank: 1)
!2009 = !DILocation(line: 1150, column: 21, scope: !1829)
!2010 = !DILocation(line: 1150, column: 21, scope: !1829, atomGroup: 69, atomRank: 2)
!2011 = !DILocation(line: 1150, column: 21, scope: !1829, atomGroup: 69, atomRank: 1)
!2012 = !DILocation(line: 1151, column: 47, scope: !1827, atomGroup: 70, atomRank: 2)
!2013 = !DILocation(line: 0, scope: !1827)
!2014 = !DILocation(line: 1151, column: 100, scope: !1827)
!2015 = !DILocation(line: 1152, column: 17, scope: !1828)
!2016 = !DILocation(line: 1153, column: 21, scope: !1838)
!2017 = !DILocation(line: 1153, column: 21, scope: !1838, atomGroup: 72, atomRank: 2)
!2018 = !DILocation(line: 1153, column: 21, scope: !1838, atomGroup: 72, atomRank: 1)
!2019 = !DILocation(line: 1154, column: 47, scope: !1836, atomGroup: 73, atomRank: 2)
!2020 = !DILocation(line: 0, scope: !1836)
!2021 = !DILocation(line: 1154, column: 100, scope: !1836)
!2022 = !DILocation(line: 1155, column: 17, scope: !1837)
!2023 = !DILocation(line: 1159, column: 1, scope: !1787, atomGroup: 75, atomRank: 1)
!2024 = !DISubprogram(name: "BtlOpp_GetYawFromItsFacing", scope: !2, file: !2, line: 88, type: !426, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2025 = !DISubprogram(name: "ChrCam_RequestCut", scope: !2, file: !2, line: 93, type: !2026, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2026 = !DISubroutineType(types: !2027)
!2027 = !{null, !37, !35, !35}
!2028 = !DISubprogram(name: "BtlAnim_SetDuration", scope: !2, file: !2, line: 90, type: !1143, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2029 = !DISubprogram(name: "BtlOpp_GetSeenAction", scope: !2, file: !2, line: 89, type: !345, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2030 = !DISubprogram(name: "BtlMove_CircleOpponent", scope: !2, file: !2, line: 91, type: !2031, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2031 = !DISubroutineType(types: !2032)
!2032 = !{!35, !37, !35, !35, !10, !10}
!2033 = !DISubprogram(name: "BtlMove_SetLeanX", scope: !2, file: !2, line: 92, type: !1143, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2034 = distinct !DISubprogram(name: "BtlAct_RushDashHandler", scope: !2, file: !2, line: 1165, type: !351, scopeLine: 1165, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !2035, keyInstructions: true)
!2035 = !{!2036, !2037, !2038, !2039, !2042, !2043, !2044, !2045, !2051}
!2036 = !DILocalVariable(name: "chr", arg: 1, scope: !2034, file: !2, line: 1165, type: !37)
!2037 = !DILocalVariable(name: "phase", arg: 2, scope: !2034, file: !2, line: 1165, type: !35)
!2038 = !DILocalVariable(name: "fast", scope: !2034, file: !2, line: 1166, type: !35)
!2039 = !DILocalVariable(name: "yawMode", scope: !2040, file: !2, line: 1180, type: !35)
!2040 = distinct !DILexicalBlock(scope: !2041, file: !2, line: 1179, column: 21)
!2041 = distinct !DILexicalBlock(scope: !2034, file: !2, line: 1179, column: 9)
!2042 = !DILocalVariable(name: "accel", scope: !2040, file: !2, line: 1181, type: !10)
!2043 = !DILocalVariable(name: "pitchMode", scope: !2040, file: !2, line: 1182, type: !35)
!2044 = !DILocalVariable(name: "speed", scope: !2040, file: !2, line: 1183, type: !10)
!2045 = !DILocalVariable(name: "__r2l62", scope: !2046, file: !2, line: 1231, type: !35)
!2046 = distinct !DILexicalBlock(scope: !2047, file: !2, line: 1231, column: 14)
!2047 = distinct !DILexicalBlock(scope: !2048, file: !2, line: 1230, column: 47)
!2048 = distinct !DILexicalBlock(scope: !2049, file: !2, line: 1230, column: 13)
!2049 = distinct !DILexicalBlock(scope: !2050, file: !2, line: 1224, column: 21)
!2050 = distinct !DILexicalBlock(scope: !2034, file: !2, line: 1224, column: 9)
!2051 = !DILocalVariable(name: "__r2l63", scope: !2046, file: !2, line: 1231, type: !37)
!2052 = !DILocation(line: 0, scope: !2034)
!2053 = !DILocation(line: 1166, column: 17, scope: !2034)
!2054 = !DILocation(line: 1166, column: 40, scope: !2034)
!2055 = !DILocation(line: 1166, column: 47, scope: !2034, atomGroup: 1, atomRank: 2)
!2056 = !DILocation(line: 1168, column: 15, scope: !2057, atomGroup: 2, atomRank: 1)
!2057 = distinct !DILexicalBlock(scope: !2034, file: !2, line: 1168, column: 9)
!2058 = !DILocation(line: 1169, column: 9, scope: !2059)
!2059 = distinct !DILexicalBlock(scope: !2057, file: !2, line: 1168, column: 21)
!2060 = !DILocation(line: 1170, column: 9, scope: !2059)
!2061 = !DILocation(line: 1171, column: 13, scope: !2062, atomGroup: 3, atomRank: 2)
!2062 = distinct !DILexicalBlock(scope: !2059, file: !2, line: 1171, column: 13)
!2063 = !DILocation(line: 1171, column: 13, scope: !2062, atomGroup: 3, atomRank: 1)
!2064 = !DILocation(line: 1172, column: 13, scope: !2065)
!2065 = distinct !DILexicalBlock(scope: !2062, file: !2, line: 1171, column: 19)
!2066 = !DILocation(line: 1174, column: 9, scope: !2065)
!2067 = !DILocation(line: 0, scope: !2062)
!2068 = !DILocation(line: 1177, column: 9, scope: !2059)
!2069 = !DILocation(line: 1179, column: 15, scope: !2041, atomGroup: 4, atomRank: 1)
!2070 = !DILocation(line: 0, scope: !2040)
!2071 = !DILocation(line: 1185, column: 13, scope: !2072, atomGroup: 8, atomRank: 2)
!2072 = distinct !DILexicalBlock(scope: !2040, file: !2, line: 1185, column: 13)
!2073 = !DILocation(line: 1185, column: 13, scope: !2072, atomGroup: 8, atomRank: 1)
!2074 = !DILocation(line: 1187, column: 13, scope: !2075)
!2075 = distinct !DILexicalBlock(scope: !2072, file: !2, line: 1185, column: 19)
!2076 = !DILocation(line: 1188, column: 13, scope: !2075)
!2077 = !DILocation(line: 1189, column: 13, scope: !2075)
!2078 = !DILocation(line: 1190, column: 13, scope: !2075)
!2079 = !DILocation(line: 1191, column: 13, scope: !2075)
!2080 = !DILocation(line: 1192, column: 13, scope: !2075)
!2081 = !DILocation(line: 1193, column: 22, scope: !2082)
!2082 = distinct !DILexicalBlock(scope: !2075, file: !2, line: 1193, column: 17)
!2083 = !DILocation(line: 1193, column: 34, scope: !2082, atomGroup: 10, atomRank: 2)
!2084 = !DILocation(line: 1193, column: 34, scope: !2082, atomGroup: 10, atomRank: 1)
!2085 = !DILocation(line: 0, scope: !2072)
!2086 = !DILocation(line: 1199, column: 17, scope: !2040, atomGroup: 13, atomRank: 2)
!2087 = !DILocation(line: 1199, column: 9, scope: !2040, atomGroup: 13, atomRank: 1)
!2088 = !DILocation(line: 1201, column: 17, scope: !2089)
!2089 = distinct !DILexicalBlock(scope: !2040, file: !2, line: 1199, column: 37)
!2090 = !DILocation(line: 1202, column: 17, scope: !2089, atomGroup: 14, atomRank: 1)
!2091 = !DILocation(line: 1204, column: 17, scope: !2089)
!2092 = !DILocation(line: 1205, column: 17, scope: !2089, atomGroup: 15, atomRank: 1)
!2093 = !DILocation(line: 1207, column: 17, scope: !2089)
!2094 = !DILocation(line: 1208, column: 21, scope: !2095)
!2095 = distinct !DILexicalBlock(scope: !2089, file: !2, line: 1208, column: 21)
!2096 = !DILocation(line: 1208, column: 21, scope: !2095, atomGroup: 16, atomRank: 2)
!2097 = !DILocation(line: 1208, column: 21, scope: !2095, atomGroup: 16, atomRank: 1)
!2098 = !DILocation(line: 1209, column: 21, scope: !2099)
!2099 = distinct !DILexicalBlock(scope: !2095, file: !2, line: 1208, column: 46)
!2100 = !DILocation(line: 1210, column: 21, scope: !2099)
!2101 = !DILocation(line: 1210, column: 42, scope: !2099)
!2102 = !DILocation(line: 1210, column: 48, scope: !2099, atomGroup: 17, atomRank: 1)
!2103 = !DILocation(line: 1211, column: 21, scope: !2099)
!2104 = !DILocation(line: 1211, column: 42, scope: !2099)
!2105 = !DILocation(line: 1211, column: 48, scope: !2099, atomGroup: 18, atomRank: 1)
!2106 = !DILocation(line: 1212, column: 17, scope: !2099)
!2107 = !DILocation(line: 1219, column: 9, scope: !2040)
!2108 = !DILocation(line: 1220, column: 9, scope: !2040)
!2109 = !DILocation(line: 1221, column: 9, scope: !2040)
!2110 = !DILocation(line: 1222, column: 9, scope: !2040)
!2111 = !DILocation(line: 1224, column: 15, scope: !2050, atomGroup: 24, atomRank: 1)
!2112 = !DILocation(line: 1225, column: 13, scope: !2113)
!2113 = distinct !DILexicalBlock(scope: !2049, file: !2, line: 1225, column: 13)
!2114 = !DILocation(line: 1225, column: 32, scope: !2113, atomGroup: 25, atomRank: 2)
!2115 = !DILocation(line: 1225, column: 32, scope: !2113, atomGroup: 25, atomRank: 1)
!2116 = !DILocation(line: 1226, column: 17, scope: !2117)
!2117 = distinct !DILexicalBlock(scope: !2118, file: !2, line: 1226, column: 17)
!2118 = distinct !DILexicalBlock(scope: !2113, file: !2, line: 1225, column: 41)
!2119 = !DILocation(line: 1226, column: 17, scope: !2117, atomGroup: 26, atomRank: 2)
!2120 = !DILocation(line: 1226, column: 17, scope: !2117, atomGroup: 26, atomRank: 1)
!2121 = !DILocation(line: 1227, column: 17, scope: !2122)
!2122 = distinct !DILexicalBlock(scope: !2117, file: !2, line: 1226, column: 51)
!2123 = !DILocation(line: 1228, column: 13, scope: !2122)
!2124 = !DILocation(line: 1230, column: 13, scope: !2048)
!2125 = !DILocation(line: 1230, column: 13, scope: !2048, atomGroup: 27, atomRank: 2)
!2126 = !DILocation(line: 1230, column: 13, scope: !2048, atomGroup: 27, atomRank: 1)
!2127 = !DILocation(line: 1231, column: 39, scope: !2046, atomGroup: 28, atomRank: 2)
!2128 = !DILocation(line: 0, scope: !2046)
!2129 = !DILocation(line: 1231, column: 92, scope: !2046)
!2130 = !DILocation(line: 1232, column: 9, scope: !2047)
!2131 = !DILocation(line: 1233, column: 13, scope: !2132)
!2132 = distinct !DILexicalBlock(scope: !2049, file: !2, line: 1233, column: 13)
!2133 = !DILocation(line: 1233, column: 13, scope: !2132, atomGroup: 30, atomRank: 2)
!2134 = !DILocation(line: 1233, column: 13, scope: !2132, atomGroup: 30, atomRank: 1)
!2135 = !DILocation(line: 1234, column: 13, scope: !2136)
!2136 = distinct !DILexicalBlock(scope: !2132, file: !2, line: 1233, column: 48)
!2137 = !DILocation(line: 1235, column: 9, scope: !2136)
!2138 = !DILocation(line: 1236, column: 13, scope: !2139)
!2139 = distinct !DILexicalBlock(scope: !2049, file: !2, line: 1236, column: 13)
!2140 = !DILocation(line: 1236, column: 13, scope: !2139, atomGroup: 31, atomRank: 2)
!2141 = !DILocation(line: 1236, column: 13, scope: !2139, atomGroup: 31, atomRank: 1)
!2142 = !DILocation(line: 1237, column: 13, scope: !2143)
!2143 = distinct !DILexicalBlock(scope: !2139, file: !2, line: 1236, column: 48)
!2144 = !DILocation(line: 1238, column: 9, scope: !2143)
!2145 = !DILocation(line: 1240, column: 15, scope: !2146, atomGroup: 32, atomRank: 2)
!2146 = distinct !DILexicalBlock(scope: !2034, file: !2, line: 1240, column: 9)
!2147 = !DILocation(line: 1240, column: 15, scope: !2146, atomGroup: 32, atomRank: 1)
!2148 = !DILocation(line: 1242, column: 13, scope: !2149)
!2149 = distinct !DILexicalBlock(scope: !2150, file: !2, line: 1241, column: 19)
!2150 = distinct !DILexicalBlock(scope: !2151, file: !2, line: 1241, column: 13)
!2151 = distinct !DILexicalBlock(scope: !2146, file: !2, line: 1240, column: 21)
!2152 = !DILocation(line: 1243, column: 9, scope: !2149)
!2153 = !DILocation(line: 1245, column: 1, scope: !2034, atomGroup: 34, atomRank: 1)
!2154 = !DISubprogram(name: "BtlParam_GetFlags", scope: !2, file: !2, line: 87, type: !345, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2155 = distinct !DISubprogram(name: "BtlAct_VanishDashHandler", scope: !2, file: !2, line: 1251, type: !33, scopeLine: 1251, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !2156, keyInstructions: true)
!2156 = !{!2157, !2158, !2159, !2160, !2165, !2166, !2170}
!2157 = !DILocalVariable(name: "chr", arg: 1, scope: !2155, file: !2, line: 1251, type: !37)
!2158 = !DILocalVariable(name: "phase", arg: 2, scope: !2155, file: !2, line: 1251, type: !35)
!2159 = !DILocalVariable(name: "flag", scope: !2155, file: !2, line: 1252, type: !35)
!2160 = !DILocalVariable(name: "__r2l64", scope: !2161, file: !2, line: 1323, type: !35)
!2161 = distinct !DILexicalBlock(scope: !2162, file: !2, line: 1323, column: 18)
!2162 = distinct !DILexicalBlock(scope: !2163, file: !2, line: 1308, column: 37)
!2163 = distinct !DILexicalBlock(scope: !2164, file: !2, line: 1307, column: 21)
!2164 = distinct !DILexicalBlock(scope: !2155, file: !2, line: 1307, column: 9)
!2165 = !DILocalVariable(name: "__r2l65", scope: !2161, file: !2, line: 1323, type: !37)
!2166 = !DILocalVariable(name: "__r2l66", scope: !2167, file: !2, line: 1328, type: !35)
!2167 = distinct !DILexicalBlock(scope: !2168, file: !2, line: 1328, column: 14)
!2168 = distinct !DILexicalBlock(scope: !2169, file: !2, line: 1326, column: 36)
!2169 = distinct !DILexicalBlock(scope: !2163, file: !2, line: 1326, column: 13)
!2170 = !DILocalVariable(name: "__r2l67", scope: !2167, file: !2, line: 1328, type: !37)
!2171 = !DILocation(line: 0, scope: !2155)
!2172 = !DILocation(line: 1254, column: 15, scope: !2173, atomGroup: 1, atomRank: 1)
!2173 = distinct !DILexicalBlock(scope: !2155, file: !2, line: 1254, column: 9)
!2174 = !DILocation(line: 1255, column: 9, scope: !2175)
!2175 = distinct !DILexicalBlock(scope: !2173, file: !2, line: 1254, column: 21)
!2176 = !DILocation(line: 1256, column: 9, scope: !2175)
!2177 = !DILocation(line: 1257, column: 9, scope: !2175)
!2178 = !DILocation(line: 1258, column: 9, scope: !2175)
!2179 = !DILocation(line: 1259, column: 9, scope: !2175)
!2180 = !DILocation(line: 1260, column: 9, scope: !2175)
!2181 = !DILocation(line: 1261, column: 9, scope: !2175)
!2182 = !DILocation(line: 1263, column: 15, scope: !2183, atomGroup: 2, atomRank: 1)
!2183 = distinct !DILexicalBlock(scope: !2155, file: !2, line: 1263, column: 9)
!2184 = !DILocation(line: 1265, column: 17, scope: !2185, atomGroup: 4, atomRank: 2)
!2185 = distinct !DILexicalBlock(scope: !2183, file: !2, line: 1263, column: 21)
!2186 = !DILocation(line: 1265, column: 9, scope: !2185, atomGroup: 4, atomRank: 1)
!2187 = !DILocation(line: 1267, column: 17, scope: !2188)
!2188 = distinct !DILexicalBlock(scope: !2185, file: !2, line: 1265, column: 37)
!2189 = !DILocation(line: 1268, column: 17, scope: !2188)
!2190 = !DILocation(line: 1269, column: 21, scope: !2191)
!2191 = distinct !DILexicalBlock(scope: !2188, file: !2, line: 1269, column: 21)
!2192 = !DILocation(line: 1269, column: 21, scope: !2191, atomGroup: 5, atomRank: 2)
!2193 = !DILocation(line: 1291, column: 13, scope: !2194, atomGroup: 16, atomRank: 1)
!2194 = distinct !DILexicalBlock(scope: !2185, file: !2, line: 1291, column: 13)
!2195 = !DILocation(line: 1274, column: 17, scope: !2188)
!2196 = !DILocation(line: 1275, column: 17, scope: !2188)
!2197 = !DILocation(line: 1276, column: 17, scope: !2188, atomGroup: 8, atomRank: 1)
!2198 = !DILocation(line: 1278, column: 21, scope: !2199)
!2199 = distinct !DILexicalBlock(scope: !2188, file: !2, line: 1278, column: 21)
!2200 = !DILocation(line: 1278, column: 21, scope: !2199, atomGroup: 9, atomRank: 2)
!2201 = !DILocation(line: 1278, column: 21, scope: !2199, atomGroup: 9, atomRank: 1)
!2202 = !DILocation(line: 1279, column: 21, scope: !2203)
!2203 = distinct !DILexicalBlock(scope: !2199, file: !2, line: 1278, column: 46)
!2204 = !DILocation(line: 1280, column: 17, scope: !2203)
!2205 = !DILocation(line: 1281, column: 21, scope: !2206)
!2206 = distinct !DILexicalBlock(scope: !2188, file: !2, line: 1281, column: 21)
!2207 = !DILocation(line: 1281, column: 21, scope: !2206, atomGroup: 10, atomRank: 2)
!2208 = !DILocation(line: 1281, column: 21, scope: !2206, atomGroup: 10, atomRank: 1)
!2209 = !DILocation(line: 1282, column: 21, scope: !2210)
!2210 = distinct !DILexicalBlock(scope: !2206, file: !2, line: 1281, column: 41)
!2211 = !DILocation(line: 1283, column: 21, scope: !2210)
!2212 = !DILocation(line: 1283, column: 42, scope: !2210)
!2213 = !DILocation(line: 1283, column: 48, scope: !2210, atomGroup: 11, atomRank: 1)
!2214 = !DILocation(line: 1284, column: 17, scope: !2210)
!2215 = !DILocation(line: 1285, column: 21, scope: !2216)
!2216 = distinct !DILexicalBlock(scope: !2188, file: !2, line: 1285, column: 21)
!2217 = !DILocation(line: 1285, column: 21, scope: !2216, atomGroup: 12, atomRank: 2)
!2218 = !DILocation(line: 1285, column: 21, scope: !2216, atomGroup: 12, atomRank: 1)
!2219 = !DILocation(line: 1286, column: 21, scope: !2220)
!2220 = distinct !DILexicalBlock(scope: !2216, file: !2, line: 1285, column: 55)
!2221 = !DILocation(line: 1286, column: 42, scope: !2220)
!2222 = !DILocation(line: 1286, column: 48, scope: !2220, atomGroup: 13, atomRank: 1)
!2223 = !DILocation(line: 1287, column: 17, scope: !2220)
!2224 = !DILocation(line: 1292, column: 13, scope: !2225)
!2225 = distinct !DILexicalBlock(scope: !2194, file: !2, line: 1291, column: 19)
!2226 = !DILocation(line: 1293, column: 13, scope: !2225)
!2227 = !DILocation(line: 1294, column: 13, scope: !2225)
!2228 = !DILocation(line: 1295, column: 13, scope: !2225)
!2229 = !DILocation(line: 1296, column: 13, scope: !2225)
!2230 = !DILocation(line: 1297, column: 13, scope: !2225)
!2231 = !DILocation(line: 1298, column: 13, scope: !2225)
!2232 = !DILocation(line: 1299, column: 13, scope: !2225)
!2233 = !DILocation(line: 1300, column: 9, scope: !2225)
!2234 = !DILocation(line: 1301, column: 13, scope: !2235)
!2235 = distinct !DILexicalBlock(scope: !2194, file: !2, line: 1300, column: 16)
!2236 = !DILocation(line: 1303, column: 9, scope: !2185)
!2237 = !DILocation(line: 1304, column: 9, scope: !2185)
!2238 = !DILocation(line: 1305, column: 9, scope: !2185)
!2239 = !DILocation(line: 1307, column: 15, scope: !2164, atomGroup: 17, atomRank: 1)
!2240 = !DILocation(line: 1308, column: 17, scope: !2163, atomGroup: 18, atomRank: 2)
!2241 = !DILocation(line: 1308, column: 9, scope: !2163, atomGroup: 18, atomRank: 1)
!2242 = !DILocation(line: 1311, column: 36, scope: !2243)
!2243 = distinct !DILexicalBlock(scope: !2162, file: !2, line: 1311, column: 31)
!2244 = !DILocation(line: 1311, column: 48, scope: !2243, atomGroup: 20, atomRank: 2)
!2245 = !DILocation(line: 1312, column: 21, scope: !2246)
!2246 = distinct !DILexicalBlock(scope: !2162, file: !2, line: 1312, column: 21)
!2247 = !DILocation(line: 1312, column: 21, scope: !2246, atomGroup: 22, atomRank: 2)
!2248 = !DILocation(line: 1312, column: 21, scope: !2246, atomGroup: 22, atomRank: 1)
!2249 = !DILocation(line: 1313, column: 41, scope: !2250)
!2250 = distinct !DILexicalBlock(scope: !2251, file: !2, line: 1313, column: 25)
!2251 = distinct !DILexicalBlock(scope: !2246, file: !2, line: 1312, column: 55)
!2252 = !DILocation(line: 1313, column: 25, scope: !2250)
!2253 = !DILocation(line: 1313, column: 71, scope: !2250, atomGroup: 23, atomRank: 2)
!2254 = !DILocation(line: 1313, column: 71, scope: !2250, atomGroup: 23, atomRank: 1)
!2255 = !DILocation(line: 1317, column: 21, scope: !2256, atomGroup: 25, atomRank: 1)
!2256 = distinct !DILexicalBlock(scope: !2162, file: !2, line: 1317, column: 21)
!2257 = !DILocation(line: 1318, column: 21, scope: !2258)
!2258 = distinct !DILexicalBlock(scope: !2256, file: !2, line: 1317, column: 27)
!2259 = !DILocation(line: 1319, column: 17, scope: !2258)
!2260 = !DILocation(line: 1322, column: 17, scope: !2162)
!2261 = !DILocation(line: 1323, column: 43, scope: !2161, atomGroup: 27, atomRank: 2)
!2262 = !DILocation(line: 0, scope: !2161)
!2263 = !DILocation(line: 1323, column: 96, scope: !2161)
!2264 = !DILocation(line: 1324, column: 17, scope: !2162, atomGroup: 29, atomRank: 1)
!2265 = !DILocation(line: 1326, column: 18, scope: !2169)
!2266 = !DILocation(line: 1326, column: 30, scope: !2169, atomGroup: 30, atomRank: 2)
!2267 = !DILocation(line: 1326, column: 30, scope: !2169, atomGroup: 30, atomRank: 1)
!2268 = !DILocation(line: 1327, column: 13, scope: !2168)
!2269 = !DILocation(line: 1328, column: 39, scope: !2167, atomGroup: 31, atomRank: 2)
!2270 = !DILocation(line: 0, scope: !2167)
!2271 = !DILocation(line: 1328, column: 92, scope: !2167)
!2272 = !DILocation(line: 1329, column: 9, scope: !2168)
!2273 = !DILocation(line: 1331, column: 1, scope: !2155, atomGroup: 33, atomRank: 1)
!2274 = !DISubprogram(name: "BtlOpp_GetYawFromFacing", scope: !2, file: !2, line: 86, type: !426, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2275 = distinct !DISubprogram(name: "Port_AssistRushVictim", scope: !2, file: !2, line: 1344, type: !2276, scopeLine: 1344, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !2278, keyInstructions: true)
!2276 = !DISubroutineType(types: !2277)
!2277 = !{null, !36, !36, !36}
!2278 = !{!2279, !2280, !2281, !2282, !2284, !2285, !2286, !2287, !2288, !2291, !2292, !2293, !2295, !2296}
!2279 = !DILocalVariable(name: "who", arg: 1, scope: !2275, file: !2, line: 1344, type: !36)
!2280 = !DILocalVariable(name: "winner", arg: 2, scope: !2275, file: !2, line: 1344, type: !36)
!2281 = !DILocalVariable(name: "damage", arg: 3, scope: !2275, file: !2, line: 1344, type: !36)
!2282 = !DILocalVariable(name: "c", scope: !2275, file: !2, line: 1346, type: !2283)
!2283 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !38, size: 32)
!2284 = !DILocalVariable(name: "w", scope: !2275, file: !2, line: 1346, type: !2283)
!2285 = !DILocalVariable(name: "p", scope: !2275, file: !2, line: 1346, type: !760)
!2286 = !DILocalVariable(name: "q", scope: !2275, file: !2, line: 1346, type: !760)
!2287 = !DILocalVariable(name: "old", scope: !2275, file: !2, line: 1346, type: !35)
!2288 = !DILocalVariable(name: "__r2l68", scope: !2289, file: !2, line: 1350, type: !12)
!2289 = distinct !DILexicalBlock(scope: !2290, file: !2, line: 1350, column: 30)
!2290 = distinct !DILexicalBlock(scope: !2275, file: !2, line: 1350, column: 5)
!2291 = !DILocalVariable(name: "__r2l69", scope: !2289, file: !2, line: 1350, type: !12)
!2292 = !DILocalVariable(name: "__r2l70", scope: !2289, file: !2, line: 1350, type: !2283)
!2293 = !DILocalVariable(name: "__r2l71", scope: !2294, file: !2, line: 1351, type: !12)
!2294 = distinct !DILexicalBlock(scope: !2290, file: !2, line: 1351, column: 8)
!2295 = !DILocalVariable(name: "__r2l72", scope: !2294, file: !2, line: 1351, type: !12)
!2296 = !DILocalVariable(name: "__r2l73", scope: !2294, file: !2, line: 1351, type: !2283)
!2297 = !DILocation(line: 0, scope: !2275)
!2298 = !DILocation(line: 1346, column: 31, scope: !2275, atomGroup: 1, atomRank: 3)
!2299 = !DILocation(line: 1346, column: 31, scope: !2275, atomGroup: 1, atomRank: 2)
!2300 = !DILocation(line: 1346, column: 67, scope: !2275, atomGroup: 2, atomRank: 3)
!2301 = !DILocation(line: 1346, column: 67, scope: !2275, atomGroup: 2, atomRank: 2)
!2302 = !DILocation(line: 1347, column: 6, scope: !2303, atomGroup: 3, atomRank: 2)
!2303 = distinct !DILexicalBlock(scope: !2275, file: !2, line: 1347, column: 5)
!2304 = !DILocation(line: 1347, column: 7, scope: !2303, atomGroup: 3, atomRank: 1)
!2305 = !DILocation(line: 1347, column: 21, scope: !2275, atomGroup: 6, atomRank: 3)
!2306 = !DILocation(line: 1347, column: 21, scope: !2275, atomGroup: 6, atomRank: 2)
!2307 = !DILocation(line: 1347, column: 41, scope: !2275, atomGroup: 7, atomRank: 3)
!2308 = !DILocation(line: 1347, column: 41, scope: !2275, atomGroup: 7, atomRank: 2)
!2309 = !DILocation(line: 1347, column: 63, scope: !2310, atomGroup: 8, atomRank: 2)
!2310 = distinct !DILexicalBlock(scope: !2275, file: !2, line: 1347, column: 62)
!2311 = !DILocation(line: 1347, column: 64, scope: !2310, atomGroup: 8, atomRank: 1)
!2312 = !DILocation(line: 1348, column: 6, scope: !2275)
!2313 = !DILocation(line: 1348, column: 6, scope: !2275, atomGroup: 11, atomRank: 2)
!2314 = !DILocation(line: 1348, column: 39, scope: !2275, atomGroup: 12, atomRank: 1)
!2315 = !DILocation(line: 1348, column: 56, scope: !2316, atomGroup: 13, atomRank: 2)
!2316 = distinct !DILexicalBlock(scope: !2275, file: !2, line: 1348, column: 50)
!2317 = !DILocation(line: 1348, column: 56, scope: !2316, atomGroup: 13, atomRank: 1)
!2318 = !DILocation(line: 1348, column: 59, scope: !2316)
!2319 = !DILocation(line: 1348, column: 108, scope: !2275, atomGroup: 14, atomRank: 1)
!2320 = !DILocation(line: 1350, column: 5, scope: !2290)
!2321 = !DILocation(line: 1350, column: 5, scope: !2290, atomGroup: 15, atomRank: 2)
!2322 = !DILocation(line: 0, scope: !2290)
!2323 = !DILocation(line: 1352, column: 2, scope: !2275)
!2324 = !DILocation(line: 1353, column: 1, scope: !2275)
!2325 = !DILocation(line: 1353, column: 1, scope: !2275, atomGroup: 22, atomRank: 1)
!2326 = !DISubprogram(name: "BtlChar_Get", scope: !2, file: !2, line: 1345, type: !2327, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2327 = !DISubroutineType(types: !2328)
!2328 = !{!37, !35}
!2329 = !DISubprogram(name: "BtlMember_Damage", scope: !2, file: !2, line: 79, type: !421, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2330 = !DISubprogram(name: "Port_atan2f", scope: !2, file: !2, line: 1345, type: !2331, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2331 = !DISubroutineType(types: !2332)
!2332 = !{!12, !10, !10}
!2333 = !DISubprogram(name: "BtlMove_SetHeading", scope: !2, file: !2, line: 1345, type: !363, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2334 = distinct !DISubprogram(name: "Port_StoryBeamVictim", scope: !2, file: !2, line: 1354, type: !2276, scopeLine: 1354, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !2335, keyInstructions: true)
!2335 = !{!2336, !2337, !2338, !2339, !2340}
!2336 = !DILocalVariable(name: "who", arg: 1, scope: !2334, file: !2, line: 1354, type: !36)
!2337 = !DILocalVariable(name: "winner", arg: 2, scope: !2334, file: !2, line: 1354, type: !36)
!2338 = !DILocalVariable(name: "damage", arg: 3, scope: !2334, file: !2, line: 1354, type: !36)
!2339 = !DILocalVariable(name: "c", scope: !2334, file: !2, line: 1355, type: !2283)
!2340 = !DILocalVariable(name: "old", scope: !2334, file: !2, line: 1356, type: !35)
!2341 = !DILocation(line: 0, scope: !2334)
!2342 = !DILocation(line: 1355, column: 66, scope: !2334, atomGroup: 1, atomRank: 3)
!2343 = !DILocation(line: 1355, column: 66, scope: !2334, atomGroup: 1, atomRank: 2)
!2344 = !DILocation(line: 1355, column: 87, scope: !2345, atomGroup: 2, atomRank: 2)
!2345 = distinct !DILexicalBlock(scope: !2334, file: !2, line: 1355, column: 86)
!2346 = !DILocation(line: 1355, column: 86, scope: !2345, atomGroup: 2, atomRank: 1)
!2347 = !DILocation(line: 1356, column: 35, scope: !2334)
!2348 = !DILocation(line: 1356, column: 35, scope: !2334, atomGroup: 4, atomRank: 2)
!2349 = !DILocation(line: 1357, column: 2, scope: !2334)
!2350 = !DILocation(line: 1357, column: 28, scope: !2334)
!2351 = !DILocation(line: 1359, column: 18, scope: !2334, atomGroup: 5, atomRank: 1)
!2352 = !DILocation(line: 1359, column: 35, scope: !2353, atomGroup: 6, atomRank: 2)
!2353 = distinct !DILexicalBlock(scope: !2334, file: !2, line: 1359, column: 29)
!2354 = !DILocation(line: 1359, column: 35, scope: !2353, atomGroup: 6, atomRank: 1)
!2355 = !DILocation(line: 1359, column: 38, scope: !2353)
!2356 = !DILocation(line: 1359, column: 87, scope: !2334, atomGroup: 7, atomRank: 1)
!2357 = !DILocation(line: 1360, column: 2, scope: !2334)
!2358 = !DILocation(line: 1361, column: 1, scope: !2334)
!2359 = !DILocation(line: 1361, column: 1, scope: !2334, atomGroup: 8, atomRank: 1)
!2360 = distinct !DISubprogram(name: "BtlAct_ClashBlowsHandler", scope: !2, file: !2, line: 1370, type: !351, scopeLine: 1370, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !2361, keyInstructions: true)
!2361 = !{!2362, !2363, !2364, !2365, !2374, !2376, !2377, !2378, !2380}
!2362 = !DILocalVariable(name: "chr", arg: 1, scope: !2360, file: !2, line: 1370, type: !37)
!2363 = !DILocalVariable(name: "phase", arg: 2, scope: !2360, file: !2, line: 1370, type: !35)
!2364 = !DILocalVariable(name: "bonus", scope: !2360, file: !2, line: 1371, type: !119)
!2365 = !DILocalVariable(name: "__r2l82", scope: !2366, file: !2, line: 1481, type: !36)
!2366 = distinct !DILexicalBlock(scope: !2367, file: !2, line: 1481, column: 49)
!2367 = distinct !DILexicalBlock(scope: !2368, file: !2, line: 1481, column: 25)
!2368 = distinct !DILexicalBlock(scope: !2369, file: !2, line: 1480, column: 21)
!2369 = distinct !DILexicalBlock(scope: !2370, file: !2, line: 1478, column: 62)
!2370 = distinct !DILexicalBlock(scope: !2371, file: !2, line: 1478, column: 21)
!2371 = distinct !DILexicalBlock(scope: !2372, file: !2, line: 1399, column: 37)
!2372 = distinct !DILexicalBlock(scope: !2373, file: !2, line: 1398, column: 21)
!2373 = distinct !DILexicalBlock(scope: !2360, file: !2, line: 1398, column: 9)
!2374 = !DILocalVariable(name: "__r2l74", scope: !2375, file: !2, line: 1481, type: !35)
!2375 = distinct !DILexicalBlock(scope: !2366, file: !2, line: 1481, column: 75)
!2376 = !DILocalVariable(name: "__r2l75", scope: !2375, file: !2, line: 1481, type: !35)
!2377 = !DILocalVariable(name: "__r2l83", scope: !2366, file: !2, line: 1481, type: !37)
!2378 = !DILocalVariable(name: "__r2l76", scope: !2379, file: !2, line: 1482, type: !36)
!2379 = distinct !DILexicalBlock(scope: !2367, file: !2, line: 1482, column: 28)
!2380 = !DILocalVariable(name: "__r2l77", scope: !2379, file: !2, line: 1482, type: !37)
!2381 = !DILocation(line: 0, scope: !2360)
!2382 = !DILocation(line: 1371, column: 40, scope: !2360)
!2383 = !DILocation(line: 1371, column: 35, scope: !2360, atomGroup: 1, atomRank: 3)
!2384 = !DILocation(line: 1371, column: 34, scope: !2360, atomGroup: 1, atomRank: 2)
!2385 = !DILocation(line: 1373, column: 15, scope: !2386, atomGroup: 2, atomRank: 1)
!2386 = distinct !DILexicalBlock(scope: !2360, file: !2, line: 1373, column: 9)
!2387 = !DILocation(line: 1374, column: 32, scope: !2388)
!2388 = distinct !DILexicalBlock(scope: !2386, file: !2, line: 1373, column: 21)
!2389 = !DILocation(line: 1374, column: 42, scope: !2388)
!2390 = !DILocation(line: 1374, column: 39, scope: !2388)
!2391 = !DILocation(line: 1374, column: 27, scope: !2388)
!2392 = !DILocation(line: 1374, column: 9, scope: !2388)
!2393 = !DILocation(line: 1375, column: 14, scope: !2388)
!2394 = !DILocation(line: 1375, column: 26, scope: !2388, atomGroup: 3, atomRank: 1)
!2395 = !DILocation(line: 1376, column: 34, scope: !2396)
!2396 = distinct !DILexicalBlock(scope: !2388, file: !2, line: 1376, column: 13)
!2397 = !DILocation(line: 1376, column: 13, scope: !2396)
!2398 = !DILocation(line: 1376, column: 13, scope: !2396, atomGroup: 4, atomRank: 2)
!2399 = !DILocation(line: 1376, column: 13, scope: !2396, atomGroup: 4, atomRank: 1)
!2400 = !DILocation(line: 1377, column: 26, scope: !2401)
!2401 = distinct !DILexicalBlock(scope: !2396, file: !2, line: 1376, column: 56)
!2402 = !DILocation(line: 1377, column: 26, scope: !2401, atomGroup: 5, atomRank: 2)
!2403 = !DILocation(line: 1377, column: 26, scope: !2401, atomGroup: 5, atomRank: 1)
!2404 = !DILocation(line: 1378, column: 21, scope: !2401, atomGroup: 6, atomRank: 2)
!2405 = !DILocation(line: 1378, column: 13, scope: !2401, atomGroup: 6, atomRank: 1)
!2406 = !DILocation(line: 0, scope: !2407)
!2407 = distinct !DILexicalBlock(scope: !2401, file: !2, line: 1378, column: 47)
!2408 = !DILocation(line: 1390, column: 9, scope: !2388)
!2409 = !DILocation(line: 1393, column: 86, scope: !2410)
!2410 = distinct !DILexicalBlock(scope: !2411, file: !2, line: 1393, column: 17)
!2411 = distinct !DILexicalBlock(scope: !2360, file: !2, line: 1393, column: 8)
!2412 = !DILocation(line: 1393, column: 98, scope: !2410)
!2413 = !DILocation(line: 1393, column: 62, scope: !2410)
!2414 = !DILocation(line: 1398, column: 15, scope: !2373, atomGroup: 14, atomRank: 1)
!2415 = !DILocation(line: 1399, column: 17, scope: !2372, atomGroup: 15, atomRank: 2)
!2416 = !DILocation(line: 1399, column: 9, scope: !2372, atomGroup: 15, atomRank: 1)
!2417 = !DILocation(line: 1402, column: 17, scope: !2371)
!2418 = !DILocation(line: 1403, column: 17, scope: !2371)
!2419 = !DILocation(line: 1404, column: 17, scope: !2371)
!2420 = !DILocation(line: 1405, column: 21, scope: !2421)
!2421 = distinct !DILexicalBlock(scope: !2371, file: !2, line: 1405, column: 21)
!2422 = !DILocation(line: 1405, column: 21, scope: !2421, atomGroup: 16, atomRank: 2)
!2423 = !DILocation(line: 1405, column: 21, scope: !2421, atomGroup: 16, atomRank: 1)
!2424 = !DILocation(line: 1408, column: 48, scope: !2425)
!2425 = distinct !DILexicalBlock(scope: !2426, file: !2, line: 1408, column: 24)
!2426 = distinct !DILexicalBlock(scope: !2421, file: !2, line: 1405, column: 56)
!2427 = !DILocation(line: 1408, column: 60, scope: !2425)
!2428 = !DILocation(line: 1408, column: 24, scope: !2425)
!2429 = !DILocation(line: 1408, column: 24, scope: !2425, atomGroup: 17, atomRank: 2)
!2430 = !DILocation(line: 1408, column: 24, scope: !2425, atomGroup: 17, atomRank: 1)
!2431 = !DILocation(line: 1410, column: 21, scope: !2432)
!2432 = distinct !DILexicalBlock(scope: !2425, file: !2, line: 1408, column: 75)
!2433 = !DILocation(line: 1412, column: 40, scope: !2432)
!2434 = !DILocation(line: 1412, column: 70, scope: !2432)
!2435 = !DILocation(line: 1412, column: 88, scope: !2432)
!2436 = !DILocation(line: 1412, column: 21, scope: !2432)
!2437 = !DILocation(line: 1413, column: 21, scope: !2432)
!2438 = !DILocation(line: 1415, column: 28, scope: !2439)
!2439 = distinct !DILexicalBlock(scope: !2421, file: !2, line: 1415, column: 28)
!2440 = !DILocation(line: 1415, column: 28, scope: !2439, atomGroup: 18, atomRank: 2)
!2441 = !DILocation(line: 1415, column: 28, scope: !2439, atomGroup: 18, atomRank: 1)
!2442 = !DILocation(line: 1416, column: 30, scope: !2443)
!2443 = distinct !DILexicalBlock(scope: !2444, file: !2, line: 1416, column: 25)
!2444 = distinct !DILexicalBlock(scope: !2439, file: !2, line: 1415, column: 61)
!2445 = !DILocation(line: 1416, column: 42, scope: !2443)
!2446 = !DILocation(line: 1416, column: 47, scope: !2443, atomGroup: 19, atomRank: 2)
!2447 = !DILocation(line: 1416, column: 47, scope: !2443, atomGroup: 19, atomRank: 1)
!2448 = !DILocation(line: 1417, column: 25, scope: !2449)
!2449 = distinct !DILexicalBlock(scope: !2443, file: !2, line: 1416, column: 53)
!2450 = !DILocation(line: 1418, column: 21, scope: !2449)
!2451 = !DILocation(line: 1419, column: 28, scope: !2452)
!2452 = distinct !DILexicalBlock(scope: !2439, file: !2, line: 1419, column: 28)
!2453 = !DILocation(line: 1419, column: 28, scope: !2452, atomGroup: 20, atomRank: 2)
!2454 = !DILocation(line: 1419, column: 28, scope: !2452, atomGroup: 20, atomRank: 1)
!2455 = !DILocation(line: 1420, column: 30, scope: !2456)
!2456 = distinct !DILexicalBlock(scope: !2457, file: !2, line: 1420, column: 25)
!2457 = distinct !DILexicalBlock(scope: !2452, file: !2, line: 1419, column: 61)
!2458 = !DILocation(line: 1420, column: 46, scope: !2456, atomGroup: 21, atomRank: 2)
!2459 = !DILocation(line: 1420, column: 46, scope: !2456, atomGroup: 21, atomRank: 1)
!2460 = !DILocation(line: 1421, column: 25, scope: !2461)
!2461 = distinct !DILexicalBlock(scope: !2456, file: !2, line: 1420, column: 52)
!2462 = !DILocation(line: 1422, column: 21, scope: !2461)
!2463 = !DILocation(line: 1423, column: 28, scope: !2464)
!2464 = distinct !DILexicalBlock(scope: !2452, file: !2, line: 1423, column: 28)
!2465 = !DILocation(line: 1423, column: 28, scope: !2464, atomGroup: 22, atomRank: 2)
!2466 = !DILocation(line: 0, scope: !2464)
!2467 = !DILocation(line: 1423, column: 28, scope: !2464, atomGroup: 22, atomRank: 1)
!2468 = !DILocation(line: 1424, column: 42, scope: !2469)
!2469 = distinct !DILexicalBlock(scope: !2470, file: !2, line: 1424, column: 25)
!2470 = distinct !DILexicalBlock(scope: !2464, file: !2, line: 1423, column: 61)
!2471 = !DILocation(line: 1424, column: 46, scope: !2469, atomGroup: 23, atomRank: 2)
!2472 = !DILocation(line: 1424, column: 46, scope: !2469, atomGroup: 23, atomRank: 1)
!2473 = !DILocation(line: 1425, column: 25, scope: !2474)
!2474 = distinct !DILexicalBlock(scope: !2469, file: !2, line: 1424, column: 52)
!2475 = !DILocation(line: 1426, column: 21, scope: !2474)
!2476 = !DILocation(line: 1428, column: 46, scope: !2477, atomGroup: 24, atomRank: 2)
!2477 = distinct !DILexicalBlock(scope: !2478, file: !2, line: 1428, column: 25)
!2478 = distinct !DILexicalBlock(scope: !2464, file: !2, line: 1427, column: 24)
!2479 = !DILocation(line: 1428, column: 46, scope: !2477, atomGroup: 24, atomRank: 1)
!2480 = !DILocation(line: 1429, column: 25, scope: !2481)
!2481 = distinct !DILexicalBlock(scope: !2477, file: !2, line: 1428, column: 52)
!2482 = !DILocation(line: 1430, column: 21, scope: !2481)
!2483 = !DILocation(line: 1432, column: 21, scope: !2484)
!2484 = distinct !DILexicalBlock(scope: !2371, file: !2, line: 1432, column: 21)
!2485 = !DILocation(line: 1432, column: 34, scope: !2484)
!2486 = !DILocation(line: 1432, column: 34, scope: !2484, atomGroup: 25, atomRank: 2)
!2487 = !DILocation(line: 1432, column: 34, scope: !2484, atomGroup: 25, atomRank: 1)
!2488 = !DILocation(line: 1433, column: 30, scope: !2489)
!2489 = distinct !DILexicalBlock(scope: !2490, file: !2, line: 1433, column: 25)
!2490 = distinct !DILexicalBlock(scope: !2484, file: !2, line: 1432, column: 39)
!2491 = !DILocation(line: 1433, column: 42, scope: !2489)
!2492 = !DILocation(line: 1433, column: 47, scope: !2489, atomGroup: 26, atomRank: 2)
!2493 = !DILocation(line: 1433, column: 47, scope: !2489, atomGroup: 26, atomRank: 1)
!2494 = !DILocation(line: 1434, column: 25, scope: !2495)
!2495 = distinct !DILexicalBlock(scope: !2489, file: !2, line: 1433, column: 53)
!2496 = !DILocation(line: 1435, column: 21, scope: !2495)
!2497 = !DILocation(line: 1437, column: 21, scope: !2498)
!2498 = distinct !DILexicalBlock(scope: !2371, file: !2, line: 1437, column: 21)
!2499 = !DILocation(line: 1437, column: 21, scope: !2498, atomGroup: 27, atomRank: 2)
!2500 = !DILocation(line: 1437, column: 21, scope: !2498, atomGroup: 27, atomRank: 1)
!2501 = !DILocation(line: 1438, column: 30, scope: !2502)
!2502 = distinct !DILexicalBlock(scope: !2503, file: !2, line: 1438, column: 25)
!2503 = distinct !DILexicalBlock(scope: !2498, file: !2, line: 1437, column: 54)
!2504 = !DILocation(line: 1438, column: 42, scope: !2502)
!2505 = !DILocation(line: 1438, column: 46, scope: !2502, atomGroup: 28, atomRank: 2)
!2506 = !DILocation(line: 1438, column: 46, scope: !2502, atomGroup: 28, atomRank: 1)
!2507 = !DILocation(line: 1441, column: 28, scope: !2508)
!2508 = distinct !DILexicalBlock(scope: !2498, file: !2, line: 1441, column: 28)
!2509 = !DILocation(line: 1441, column: 28, scope: !2508, atomGroup: 29, atomRank: 2)
!2510 = !DILocation(line: 1441, column: 28, scope: !2508, atomGroup: 29, atomRank: 1)
!2511 = !DILocation(line: 1442, column: 30, scope: !2512)
!2512 = distinct !DILexicalBlock(scope: !2513, file: !2, line: 1442, column: 25)
!2513 = distinct !DILexicalBlock(scope: !2508, file: !2, line: 1441, column: 61)
!2514 = !DILocation(line: 1442, column: 42, scope: !2512)
!2515 = !DILocation(line: 1442, column: 47, scope: !2512, atomGroup: 30, atomRank: 2)
!2516 = !DILocation(line: 1442, column: 47, scope: !2512, atomGroup: 30, atomRank: 1)
!2517 = !DILocation(line: 1445, column: 28, scope: !2518)
!2518 = distinct !DILexicalBlock(scope: !2508, file: !2, line: 1445, column: 28)
!2519 = !DILocation(line: 1445, column: 28, scope: !2518, atomGroup: 31, atomRank: 2)
!2520 = !DILocation(line: 1445, column: 28, scope: !2518, atomGroup: 31, atomRank: 1)
!2521 = !DILocation(line: 1446, column: 30, scope: !2522)
!2522 = distinct !DILexicalBlock(scope: !2523, file: !2, line: 1446, column: 25)
!2523 = distinct !DILexicalBlock(scope: !2518, file: !2, line: 1445, column: 61)
!2524 = !DILocation(line: 1446, column: 42, scope: !2522)
!2525 = !DILocation(line: 1446, column: 47, scope: !2522, atomGroup: 32, atomRank: 2)
!2526 = !DILocation(line: 1446, column: 47, scope: !2522, atomGroup: 32, atomRank: 1)
!2527 = !DILocation(line: 0, scope: !2498)
!2528 = !DILocation(line: 1450, column: 22, scope: !2371)
!2529 = !DILocation(line: 1450, column: 29, scope: !2371, atomGroup: 33, atomRank: 1)
!2530 = !DILocation(line: 1451, column: 21, scope: !2531)
!2531 = distinct !DILexicalBlock(scope: !2371, file: !2, line: 1451, column: 21)
!2532 = !DILocation(line: 1451, column: 21, scope: !2531, atomGroup: 34, atomRank: 2)
!2533 = !DILocation(line: 1451, column: 21, scope: !2531, atomGroup: 34, atomRank: 1)
!2534 = !DILocation(line: 1452, column: 21, scope: !2535)
!2535 = distinct !DILexicalBlock(scope: !2531, file: !2, line: 1451, column: 50)
!2536 = !DILocation(line: 1453, column: 21, scope: !2535)
!2537 = !DILocation(line: 1454, column: 33, scope: !2535, atomGroup: 35, atomRank: 1)
!2538 = !DILocation(line: 1455, column: 25, scope: !2539)
!2539 = distinct !DILexicalBlock(scope: !2535, file: !2, line: 1455, column: 25)
!2540 = !DILocation(line: 1455, column: 32, scope: !2539, atomGroup: 36, atomRank: 2)
!2541 = !DILocation(line: 1455, column: 32, scope: !2539, atomGroup: 36, atomRank: 1)
!2542 = !DILocation(line: 1456, column: 25, scope: !2543)
!2543 = distinct !DILexicalBlock(scope: !2539, file: !2, line: 1455, column: 37)
!2544 = !DILocation(line: 1457, column: 29, scope: !2545)
!2545 = distinct !DILexicalBlock(scope: !2543, file: !2, line: 1457, column: 29)
!2546 = !DILocation(line: 1457, column: 29, scope: !2545, atomGroup: 37, atomRank: 2)
!2547 = !DILocation(line: 1457, column: 29, scope: !2545, atomGroup: 37, atomRank: 1)
!2548 = !DILocation(line: 1458, column: 29, scope: !2549)
!2549 = distinct !DILexicalBlock(scope: !2545, file: !2, line: 1457, column: 55)
!2550 = !DILocation(line: 1459, column: 25, scope: !2549)
!2551 = !DILocation(line: 1462, column: 21, scope: !2552)
!2552 = distinct !DILexicalBlock(scope: !2371, file: !2, line: 1462, column: 21)
!2553 = !DILocation(line: 1462, column: 21, scope: !2552, atomGroup: 38, atomRank: 2)
!2554 = !DILocation(line: 1462, column: 21, scope: !2552, atomGroup: 38, atomRank: 1)
!2555 = !DILocation(line: 1463, column: 21, scope: !2556)
!2556 = distinct !DILexicalBlock(scope: !2552, file: !2, line: 1462, column: 50)
!2557 = !DILocation(line: 1464, column: 17, scope: !2556)
!2558 = !DILocation(line: 1467, column: 21, scope: !2559)
!2559 = distinct !DILexicalBlock(scope: !2371, file: !2, line: 1467, column: 21)
!2560 = !DILocation(line: 1467, column: 21, scope: !2559, atomGroup: 40, atomRank: 2)
!2561 = !DILocation(line: 1467, column: 21, scope: !2559, atomGroup: 40, atomRank: 1)
!2562 = !DILocation(line: 1468, column: 21, scope: !2563)
!2563 = distinct !DILexicalBlock(scope: !2559, file: !2, line: 1467, column: 46)
!2564 = !DILocation(line: 1469, column: 17, scope: !2563)
!2565 = !DILocation(line: 1472, column: 21, scope: !2566)
!2566 = distinct !DILexicalBlock(scope: !2371, file: !2, line: 1472, column: 21)
!2567 = !DILocation(line: 1472, column: 21, scope: !2566, atomGroup: 42, atomRank: 2)
!2568 = !DILocation(line: 1472, column: 21, scope: !2566, atomGroup: 42, atomRank: 1)
!2569 = !DILocation(line: 1474, column: 88, scope: !2570)
!2570 = distinct !DILexicalBlock(scope: !2571, file: !2, line: 1474, column: 21)
!2571 = distinct !DILexicalBlock(scope: !2566, file: !2, line: 1472, column: 46)
!2572 = !DILocation(line: 1474, column: 61, scope: !2570)
!2573 = !DILocation(line: 1476, column: 21, scope: !2571)
!2574 = !DILocation(line: 1477, column: 17, scope: !2571)
!2575 = !DILocation(line: 1478, column: 21, scope: !2370)
!2576 = !DILocation(line: 1478, column: 21, scope: !2370, atomGroup: 43, atomRank: 2)
!2577 = !DILocation(line: 1478, column: 21, scope: !2370, atomGroup: 43, atomRank: 1)
!2578 = !DILocation(line: 1481, column: 25, scope: !2367)
!2579 = !DILocation(line: 1481, column: 25, scope: !2367, atomGroup: 44, atomRank: 2)
!2580 = !DILocation(line: 0, scope: !2367)
!2581 = !DILocation(line: 1481, column: 25, scope: !2367, atomGroup: 44, atomRank: 1)
!2582 = !DILocation(line: 0, scope: !2375)
!2583 = !DILocation(line: 1481, column: 157, scope: !2375, atomGroup: 47, atomRank: 2)
!2584 = !DILocation(line: 1481, column: 166, scope: !2375, atomGroup: 45, atomRank: 2)
!2585 = !DILocation(line: 0, scope: !2366)
!2586 = !DILocation(line: 1481, column: 245, scope: !2366)
!2587 = !DILocation(line: 1481, column: 48, scope: !2367)
!2588 = !DILocation(line: 1482, column: 79, scope: !2379, atomGroup: 49, atomRank: 2)
!2589 = !DILocation(line: 0, scope: !2379)
!2590 = !DILocation(line: 1482, column: 114, scope: !2379)
!2591 = !DILocation(line: 1486, column: 21, scope: !2369)
!2592 = !DILocation(line: 1487, column: 17, scope: !2369)
!2593 = !DILocation(line: 1488, column: 17, scope: !2371)
!2594 = !DILocation(line: 1489, column: 17, scope: !2371)
!2595 = !DILocation(line: 1490, column: 17, scope: !2371, atomGroup: 51, atomRank: 1)
!2596 = !DILocation(line: 1492, column: 9, scope: !2372)
!2597 = !DILocation(line: 1493, column: 9, scope: !2372)
!2598 = !DILocation(line: 1494, column: 57, scope: !2372)
!2599 = !DILocation(line: 1494, column: 78, scope: !2372)
!2600 = !DILocation(line: 1494, column: 85, scope: !2372)
!2601 = !DILocation(line: 1494, column: 39, scope: !2372, atomGroup: 52, atomRank: 2)
!2602 = !DILocation(line: 1494, column: 9, scope: !2372)
!2603 = !DILocation(line: 1494, column: 30, scope: !2372)
!2604 = !DILocation(line: 1494, column: 37, scope: !2372, atomGroup: 52, atomRank: 1)
!2605 = !DILocation(line: 1495, column: 9, scope: !2372)
!2606 = !DILocation(line: 1496, column: 9, scope: !2372)
!2607 = !DILocation(line: 1497, column: 9, scope: !2372)
!2608 = !DILocation(line: 1498, column: 9, scope: !2372)
!2609 = !DILocation(line: 1499, column: 9, scope: !2372)
!2610 = !DILocation(line: 1500, column: 9, scope: !2372)
!2611 = !DILocation(line: 1501, column: 9, scope: !2372)
!2612 = !DILocation(line: 1502, column: 9, scope: !2372)
!2613 = !DILocation(line: 1503, column: 9, scope: !2372)
!2614 = !DILocation(line: 1504, column: 9, scope: !2372)
!2615 = !DILocation(line: 1505, column: 9, scope: !2372)
!2616 = !DILocation(line: 1506, column: 9, scope: !2372)
!2617 = !DILocation(line: 1507, column: 9, scope: !2372)
!2618 = !DILocation(line: 1508, column: 9, scope: !2372)
!2619 = !DILocation(line: 1509, column: 9, scope: !2372)
!2620 = !DILocation(line: 1511, column: 15, scope: !2621, atomGroup: 53, atomRank: 1)
!2621 = distinct !DILexicalBlock(scope: !2360, file: !2, line: 1511, column: 9)
!2622 = !DILocation(line: 1512, column: 14, scope: !2623)
!2623 = distinct !DILexicalBlock(scope: !2621, file: !2, line: 1511, column: 21)
!2624 = !DILocation(line: 1512, column: 26, scope: !2623, atomGroup: 54, atomRank: 1)
!2625 = !DILocation(line: 1513, column: 9, scope: !2623)
!2626 = !DILocation(line: 1514, column: 5, scope: !2623)
!2627 = !DILocation(line: 1515, column: 1, scope: !2360, atomGroup: 55, atomRank: 1)
!2628 = !DISubprogram(name: "BtlAct_IsTechniqueId", scope: !2, file: !2, line: 82, type: !2629, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2629 = !DISubroutineType(types: !2630)
!2630 = !{!35, !35}
!2631 = !DISubprogram(name: "BtlAct_GetPrevClass", scope: !2, file: !2, line: 83, type: !345, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2632 = !DISubprogram(name: "BtlSuper_GetKiCost", scope: !2, file: !2, line: 85, type: !33, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2633 = !DISubprogram(name: "BtlChar_ClearFlagRange", scope: !2, file: !2, line: 75, type: !2634, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2634 = !DISubroutineType(types: !2635)
!2635 = !{null, !37, !402, !402}
!2636 = !DISubprogram(name: "Port_ClashCpuReset", scope: !2, file: !2, line: 1393, type: !2276, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2637 = !DISubprogram(name: "Port_ClashCpuPoint", scope: !2, file: !2, line: 1396, type: !2638, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2638 = !DISubroutineType(types: !2639)
!2639 = !{!36, !36, !36, !36}
!2640 = !DISubprogram(name: "BtlAct_CountAndMarkOpponent", scope: !2, file: !2, line: 84, type: !406, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2641 = !DISubprogram(name: "Port_ClashLog", scope: !2, file: !2, line: 1412, type: !2642, flags: DIFlagArtificial, spFlags: DISPFlagOptimized)
!2642 = !DISubroutineType(types: !2643)
!2643 = !{!36}
!2644 = !DISubprogram(name: "BtlMember_HasAbility", scope: !2, file: !2, line: 76, type: !33, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2645 = !DISubprogram(name: "BtlMember_AddKi", scope: !2, file: !2, line: 77, type: !33, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2646 = !DISubprogram(name: "BtlMember_AddMaxPower", scope: !2, file: !2, line: 78, type: !351, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2647 = !DISubprogram(name: "Port_AssistRushLaunch", scope: !2, file: !2, line: 1474, type: !2648, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2648 = !DISubroutineType(types: !2649)
!2649 = !{null, !36}
!2650 = !DISubprogram(name: "BtlAnim_PassedRatio", scope: !2, file: !2, line: 80, type: !2651, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2651 = !DISubroutineType(types: !2652)
!2652 = !{!35, !37, !10}
!2653 = !DISubprogram(name: "Port_AssistRushLocal", scope: !2, file: !2, line: 1480, type: !2642, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2654 = !DISubprogram(name: "BtlOpp_GetClashCountB", scope: !2, file: !2, line: 74, type: !345, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2655 = !DISubprogram(name: "Port_AssistRushFinish", scope: !2, file: !2, line: 1480, type: !2638, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2656 = !DISubprogram(name: "BtlMove_SteerAtOpponent", scope: !2, file: !2, line: 81, type: !2657, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2657 = !DISubroutineType(types: !2658)
!2658 = !{null, !37, !10, !10, !10, !10, !10, !10}
!2659 = distinct !DISubprogram(name: "BtlAct_ClashVanishHandler", scope: !2, file: !2, line: 1518, type: !33, scopeLine: 1518, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !2660, keyInstructions: true)
!2660 = !{!2661, !2662, !2663}
!2661 = !DILocalVariable(name: "chr", arg: 1, scope: !2659, file: !2, line: 1518, type: !37)
!2662 = !DILocalVariable(name: "phase", arg: 2, scope: !2659, file: !2, line: 1518, type: !35)
!2663 = !DILocalVariable(name: "counter", scope: !2659, file: !2, line: 1519, type: !119)
!2664 = !DILocation(line: 0, scope: !2659)
!2665 = !DILocation(line: 1519, column: 37, scope: !2659, atomGroup: 1, atomRank: 3)
!2666 = !DILocation(line: 1519, column: 36, scope: !2659, atomGroup: 1, atomRank: 2)
!2667 = !DILocation(line: 1521, column: 15, scope: !2668, atomGroup: 2, atomRank: 1)
!2668 = distinct !DILexicalBlock(scope: !2659, file: !2, line: 1521, column: 9)
!2669 = !DILocation(line: 1522, column: 9, scope: !2670)
!2670 = distinct !DILexicalBlock(scope: !2668, file: !2, line: 1521, column: 21)
!2671 = !DILocation(line: 1523, column: 14, scope: !2670)
!2672 = !DILocation(line: 1523, column: 26, scope: !2670, atomGroup: 3, atomRank: 1)
!2673 = !DILocation(line: 1524, column: 9, scope: !2670)
!2674 = !DILocation(line: 1525, column: 9, scope: !2670)
!2675 = !DILocation(line: 1526, column: 9, scope: !2670)
!2676 = !DILocation(line: 1526, column: 30, scope: !2670)
!2677 = !DILocation(line: 1526, column: 36, scope: !2670, atomGroup: 4, atomRank: 1)
!2678 = !DILocation(line: 1527, column: 9, scope: !2670)
!2679 = !DILocation(line: 1527, column: 30, scope: !2670)
!2680 = !DILocation(line: 1527, column: 36, scope: !2670, atomGroup: 5, atomRank: 1)
!2681 = !DILocation(line: 1529, column: 15, scope: !2682, atomGroup: 6, atomRank: 1)
!2682 = distinct !DILexicalBlock(scope: !2659, file: !2, line: 1529, column: 9)
!2683 = !DILocation(line: 1530, column: 13, scope: !2684)
!2684 = distinct !DILexicalBlock(scope: !2685, file: !2, line: 1530, column: 13)
!2685 = distinct !DILexicalBlock(scope: !2682, file: !2, line: 1529, column: 21)
!2686 = !DILocation(line: 1530, column: 13, scope: !2684, atomGroup: 7, atomRank: 2)
!2687 = !DILocation(line: 1530, column: 13, scope: !2684, atomGroup: 7, atomRank: 1)
!2688 = !DILocation(line: 1531, column: 13, scope: !2689)
!2689 = distinct !DILexicalBlock(scope: !2684, file: !2, line: 1530, column: 38)
!2690 = !DILocation(line: 1532, column: 17, scope: !2691)
!2691 = distinct !DILexicalBlock(scope: !2689, file: !2, line: 1532, column: 17)
!2692 = !DILocation(line: 1532, column: 17, scope: !2691, atomGroup: 8, atomRank: 2)
!2693 = !DILocation(line: 1532, column: 17, scope: !2691, atomGroup: 8, atomRank: 1)
!2694 = !DILocation(line: 1532, column: 28, scope: !2691, atomGroup: 9, atomRank: 2)
!2695 = !DILocation(line: 1532, column: 28, scope: !2691, atomGroup: 9, atomRank: 1)
!2696 = !DILocation(line: 1533, column: 17, scope: !2697)
!2697 = distinct !DILexicalBlock(scope: !2691, file: !2, line: 1532, column: 34)
!2698 = !DILocation(line: 1534, column: 13, scope: !2697)
!2699 = !DILocation(line: 1536, column: 9, scope: !2685)
!2700 = !DILocation(line: 1537, column: 9, scope: !2685)
!2701 = !DILocation(line: 1538, column: 9, scope: !2685)
!2702 = !DILocation(line: 1539, column: 9, scope: !2685)
!2703 = !DILocation(line: 1540, column: 9, scope: !2685)
!2704 = !DILocation(line: 1541, column: 9, scope: !2685)
!2705 = !DILocation(line: 1542, column: 9, scope: !2685)
!2706 = !DILocation(line: 1543, column: 9, scope: !2685)
!2707 = !DILocation(line: 1544, column: 9, scope: !2685)
!2708 = !DILocation(line: 1545, column: 5, scope: !2685)
!2709 = !DILocation(line: 1546, column: 1, scope: !2659, atomGroup: 10, atomRank: 1)
!2710 = distinct !DISubprogram(name: "BtlAct_ClashExchangeHandler", scope: !2, file: !2, line: 1554, type: !33, scopeLine: 1554, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !2711, keyInstructions: true)
!2711 = !{!2712, !2713, !2714, !2726, !2727, !2728, !2729, !2730, !2733, !2742, !2744, !2745, !2746, !2748}
!2712 = !DILocalVariable(name: "chr", arg: 1, scope: !2710, file: !2, line: 1554, type: !37)
!2713 = !DILocalVariable(name: "phase", arg: 2, scope: !2710, file: !2, line: 1554, type: !35)
!2714 = !DILocalVariable(name: "c", scope: !2710, file: !2, line: 1555, type: !2715)
!2715 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2716, size: 32)
!2716 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlActEClashC", file: !39, line: 92, baseType: !2717)
!2717 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlActEClashC", file: !39, line: 84, size: 224, elements: !2718)
!2718 = !{!2719, !2720, !2721, !2722, !2723, !2724, !2725}
!2719 = !DIDerivedType(tag: DW_TAG_member, name: "level", scope: !2717, file: !39, line: 85, baseType: !35, size: 32)
!2720 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !2717, file: !39, line: 86, baseType: !35, size: 32, offset: 32)
!2721 = !DIDerivedType(tag: DW_TAG_member, name: "path", scope: !2717, file: !39, line: 87, baseType: !35, size: 32, offset: 64)
!2722 = !DIDerivedType(tag: DW_TAG_member, name: "point", scope: !2717, file: !39, line: 88, baseType: !35, size: 32, offset: 96)
!2723 = !DIDerivedType(tag: DW_TAG_member, name: "hold", scope: !2717, file: !39, line: 89, baseType: !35, size: 32, offset: 128)
!2724 = !DIDerivedType(tag: DW_TAG_member, name: "pick", scope: !2717, file: !39, line: 90, baseType: !35, size: 32, offset: 160)
!2725 = !DIDerivedType(tag: DW_TAG_member, name: "prevPick", scope: !2717, file: !39, line: 91, baseType: !35, size: 32, offset: 192)
!2726 = !DILocalVariable(name: "counter", scope: !2710, file: !2, line: 1556, type: !119)
!2727 = !DILocalVariable(name: "wait", scope: !2710, file: !2, line: 1557, type: !35)
!2728 = !DILocalVariable(name: "duration", scope: !2710, file: !2, line: 1558, type: !10)
!2729 = !DILocalVariable(name: "speed", scope: !2710, file: !2, line: 1559, type: !10)
!2730 = !DILocalVariable(name: "anim", scope: !2731, file: !2, line: 1562, type: !35)
!2731 = distinct !DILexicalBlock(scope: !2732, file: !2, line: 1561, column: 21)
!2732 = distinct !DILexicalBlock(scope: !2710, file: !2, line: 1561, column: 9)
!2733 = !DILocalVariable(name: "__r2l84", scope: !2734, file: !2, line: 1670, type: !36)
!2734 = distinct !DILexicalBlock(scope: !2735, file: !2, line: 1670, column: 49)
!2735 = distinct !DILexicalBlock(scope: !2736, file: !2, line: 1670, column: 25)
!2736 = distinct !DILexicalBlock(scope: !2737, file: !2, line: 1669, column: 21)
!2737 = distinct !DILexicalBlock(scope: !2738, file: !2, line: 1667, column: 62)
!2738 = distinct !DILexicalBlock(scope: !2739, file: !2, line: 1667, column: 21)
!2739 = distinct !DILexicalBlock(scope: !2740, file: !2, line: 1607, column: 37)
!2740 = distinct !DILexicalBlock(scope: !2741, file: !2, line: 1591, column: 21)
!2741 = distinct !DILexicalBlock(scope: !2710, file: !2, line: 1591, column: 9)
!2742 = !DILocalVariable(name: "__r2l78", scope: !2743, file: !2, line: 1670, type: !35)
!2743 = distinct !DILexicalBlock(scope: !2734, file: !2, line: 1670, column: 75)
!2744 = !DILocalVariable(name: "__r2l79", scope: !2743, file: !2, line: 1670, type: !35)
!2745 = !DILocalVariable(name: "__r2l85", scope: !2734, file: !2, line: 1670, type: !37)
!2746 = !DILocalVariable(name: "__r2l80", scope: !2747, file: !2, line: 1671, type: !36)
!2747 = distinct !DILexicalBlock(scope: !2735, file: !2, line: 1671, column: 28)
!2748 = !DILocalVariable(name: "__r2l81", scope: !2747, file: !2, line: 1671, type: !37)
!2749 = !DILocation(line: 0, scope: !2710)
!2750 = !DILocation(line: 1555, column: 41, scope: !2710)
!2751 = !DILocation(line: 1556, column: 37, scope: !2710, atomGroup: 2, atomRank: 3)
!2752 = !DILocation(line: 1556, column: 36, scope: !2710, atomGroup: 2, atomRank: 2)
!2753 = !DILocation(line: 1561, column: 15, scope: !2732, atomGroup: 3, atomRank: 1)
!2754 = !DILocation(line: 0, scope: !2731)
!2755 = !DILocation(line: 1564, column: 13, scope: !2756)
!2756 = distinct !DILexicalBlock(scope: !2731, file: !2, line: 1564, column: 13)
!2757 = !DILocation(line: 1564, column: 33, scope: !2756, atomGroup: 5, atomRank: 2)
!2758 = !DILocation(line: 0, scope: !2756)
!2759 = !DILocation(line: 1564, column: 33, scope: !2756, atomGroup: 5, atomRank: 1)
!2760 = !DILocation(line: 1565, column: 25, scope: !2761, atomGroup: 6, atomRank: 1)
!2761 = distinct !DILexicalBlock(scope: !2756, file: !2, line: 1564, column: 42)
!2762 = !DILocation(line: 1572, column: 17, scope: !2763, atomGroup: 10, atomRank: 1)
!2763 = distinct !DILexicalBlock(scope: !2731, file: !2, line: 1569, column: 34)
!2764 = !DILocation(line: 1567, column: 24, scope: !2765)
!2765 = distinct !DILexicalBlock(scope: !2756, file: !2, line: 1566, column: 16)
!2766 = !DILocation(line: 1567, column: 24, scope: !2765, atomGroup: 7, atomRank: 2)
!2767 = !DILocation(line: 1567, column: 24, scope: !2765, atomGroup: 7, atomRank: 1)
!2768 = !DILocation(line: 1569, column: 29, scope: !2731, atomGroup: 8, atomRank: 2)
!2769 = !DILocation(line: 1569, column: 9, scope: !2731, atomGroup: 8, atomRank: 1)
!2770 = !DILocation(line: 1583, column: 9, scope: !2731)
!2771 = !DILocation(line: 1584, column: 9, scope: !2731)
!2772 = !DILocation(line: 1585, column: 9, scope: !2731)
!2773 = !DILocation(line: 1585, column: 30, scope: !2731)
!2774 = !DILocation(line: 1585, column: 36, scope: !2731, atomGroup: 17, atomRank: 1)
!2775 = !DILocation(line: 1586, column: 9, scope: !2731)
!2776 = !DILocation(line: 1586, column: 30, scope: !2731)
!2777 = !DILocation(line: 1586, column: 36, scope: !2731, atomGroup: 18, atomRank: 1)
!2778 = !DILocation(line: 1587, column: 9, scope: !2731)
!2779 = !DILocation(line: 1588, column: 9, scope: !2731)
!2780 = !DILocation(line: 1589, column: 14, scope: !2731)
!2781 = !DILocation(line: 1589, column: 21, scope: !2731, atomGroup: 19, atomRank: 1)
!2782 = !DILocation(line: 1591, column: 15, scope: !2741, atomGroup: 20, atomRank: 1)
!2783 = !DILocation(line: 1555, column: 52, scope: !2710, atomGroup: 1, atomRank: 2)
!2784 = !DILocation(line: 1595, column: 20, scope: !2740, atomGroup: 24, atomRank: 2)
!2785 = !DILocation(line: 1595, column: 9, scope: !2740, atomGroup: 24, atomRank: 1)
!2786 = !DILocation(line: 1599, column: 17, scope: !2787, atomGroup: 27, atomRank: 1)
!2787 = distinct !DILexicalBlock(scope: !2740, file: !2, line: 1595, column: 27)
!2788 = !DILocation(line: 1605, column: 17, scope: !2787, atomGroup: 30, atomRank: 1)
!2789 = !DILocation(line: 0, scope: !2740)
!2790 = !DILocation(line: 1607, column: 17, scope: !2740, atomGroup: 31, atomRank: 2)
!2791 = !DILocation(line: 1607, column: 9, scope: !2740, atomGroup: 31, atomRank: 1)
!2792 = !DILocation(line: 1612, column: 21, scope: !2793)
!2793 = distinct !DILexicalBlock(scope: !2739, file: !2, line: 1612, column: 21)
!2794 = !DILocation(line: 1612, column: 30, scope: !2793, atomGroup: 32, atomRank: 2)
!2795 = !DILocation(line: 1612, column: 30, scope: !2793, atomGroup: 32, atomRank: 1)
!2796 = !DILocation(line: 1613, column: 21, scope: !2797, atomGroup: 33, atomRank: 2)
!2797 = distinct !DILexicalBlock(scope: !2793, file: !2, line: 1612, column: 38)
!2798 = !DILocation(line: 1613, column: 21, scope: !2797, atomGroup: 33, atomRank: 1)
!2799 = !DILocation(line: 1615, column: 17, scope: !2797)
!2800 = !DILocation(line: 1616, column: 21, scope: !2801)
!2801 = distinct !DILexicalBlock(scope: !2793, file: !2, line: 1615, column: 24)
!2802 = !DILocation(line: 1617, column: 21, scope: !2801)
!2803 = !DILocation(line: 1618, column: 25, scope: !2804)
!2804 = distinct !DILexicalBlock(scope: !2801, file: !2, line: 1618, column: 25)
!2805 = !DILocation(line: 1618, column: 50, scope: !2804, atomGroup: 34, atomRank: 2)
!2806 = !DILocation(line: 1618, column: 50, scope: !2804, atomGroup: 34, atomRank: 1)
!2807 = !DILocation(line: 1619, column: 25, scope: !2808)
!2808 = distinct !DILexicalBlock(scope: !2804, file: !2, line: 1618, column: 67)
!2809 = !DILocation(line: 1620, column: 21, scope: !2808)
!2810 = !DILocation(line: 1623, column: 25, scope: !2811)
!2811 = distinct !DILexicalBlock(scope: !2801, file: !2, line: 1623, column: 25)
!2812 = !DILocation(line: 1623, column: 25, scope: !2811, atomGroup: 36, atomRank: 2)
!2813 = !DILocation(line: 1623, column: 25, scope: !2811, atomGroup: 36, atomRank: 1)
!2814 = !DILocation(line: 1624, column: 25, scope: !2815)
!2815 = distinct !DILexicalBlock(scope: !2811, file: !2, line: 1623, column: 66)
!2816 = !DILocation(line: 1625, column: 25, scope: !2815)
!2817 = !DILocation(line: 1626, column: 34, scope: !2818)
!2818 = distinct !DILexicalBlock(scope: !2815, file: !2, line: 1626, column: 29)
!2819 = !DILocation(line: 1626, column: 44, scope: !2818)
!2820 = !DILocation(line: 1626, column: 41, scope: !2818, atomGroup: 37, atomRank: 2)
!2821 = !DILocation(line: 1626, column: 41, scope: !2818, atomGroup: 37, atomRank: 1)
!2822 = !DILocation(line: 1627, column: 29, scope: !2823)
!2823 = distinct !DILexicalBlock(scope: !2818, file: !2, line: 1626, column: 59)
!2824 = !DILocation(line: 1628, column: 29, scope: !2823)
!2825 = !DILocation(line: 1629, column: 29, scope: !2823)
!2826 = !DILocation(line: 1630, column: 25, scope: !2823)
!2827 = !DILocation(line: 1632, column: 25, scope: !2828)
!2828 = distinct !DILexicalBlock(scope: !2801, file: !2, line: 1632, column: 25)
!2829 = !DILocation(line: 1632, column: 50, scope: !2828, atomGroup: 38, atomRank: 2)
!2830 = !DILocation(line: 1632, column: 50, scope: !2828, atomGroup: 38, atomRank: 1)
!2831 = !DILocation(line: 1633, column: 25, scope: !2832)
!2832 = distinct !DILexicalBlock(scope: !2828, file: !2, line: 1632, column: 67)
!2833 = !DILocation(line: 1635, column: 21, scope: !2832)
!2834 = !DILocation(line: 0, scope: !2793)
!2835 = !DILocation(line: 1637, column: 26, scope: !2836)
!2836 = distinct !DILexicalBlock(scope: !2739, file: !2, line: 1637, column: 21)
!2837 = !DILocation(line: 1593, column: 15, scope: !2740, atomGroup: 22, atomRank: 1)
!2838 = !DILocation(line: 1637, column: 38, scope: !2836, atomGroup: 39, atomRank: 2)
!2839 = !DILocation(line: 1637, column: 38, scope: !2836, atomGroup: 39, atomRank: 1)
!2840 = !DILocation(line: 1638, column: 45, scope: !2841)
!2841 = distinct !DILexicalBlock(scope: !2836, file: !2, line: 1637, column: 43)
!2842 = !DILocation(line: 1638, column: 50, scope: !2841)
!2843 = !DILocation(line: 1638, column: 21, scope: !2841)
!2844 = !DILocation(line: 1639, column: 30, scope: !2845)
!2845 = distinct !DILexicalBlock(scope: !2841, file: !2, line: 1639, column: 25)
!2846 = !DILocation(line: 1639, column: 37, scope: !2845, atomGroup: 40, atomRank: 2)
!2847 = !DILocation(line: 1639, column: 37, scope: !2845, atomGroup: 40, atomRank: 1)
!2848 = !DILocation(line: 1640, column: 29, scope: !2849)
!2849 = distinct !DILexicalBlock(scope: !2850, file: !2, line: 1640, column: 29)
!2850 = distinct !DILexicalBlock(scope: !2845, file: !2, line: 1639, column: 44)
!2851 = !DILocation(line: 1640, column: 29, scope: !2849, atomGroup: 41, atomRank: 2)
!2852 = !DILocation(line: 1640, column: 29, scope: !2849, atomGroup: 41, atomRank: 1)
!2853 = !DILocation(line: 1641, column: 73, scope: !2854)
!2854 = distinct !DILexicalBlock(scope: !2855, file: !2, line: 1641, column: 33)
!2855 = distinct !DILexicalBlock(scope: !2849, file: !2, line: 1640, column: 66)
!2856 = !DILocation(line: 1641, column: 67, scope: !2854)
!2857 = !DILocation(line: 1641, column: 33, scope: !2854)
!2858 = !DILocation(line: 1641, column: 33, scope: !2854, atomGroup: 42, atomRank: 2)
!2859 = !DILocation(line: 1641, column: 33, scope: !2854, atomGroup: 42, atomRank: 1)
!2860 = !DILocation(line: 1642, column: 52, scope: !2861, atomGroup: 43, atomRank: 2)
!2861 = distinct !DILexicalBlock(scope: !2854, file: !2, line: 1641, column: 80)
!2862 = !DILocation(line: 1642, column: 45, scope: !2861, atomGroup: 43, atomRank: 1)
!2863 = !DILocation(line: 1643, column: 43, scope: !2864)
!2864 = distinct !DILexicalBlock(scope: !2861, file: !2, line: 1643, column: 37)
!2865 = !DILocation(line: 1643, column: 38, scope: !2864, atomGroup: 44, atomRank: 2)
!2866 = !DILocation(line: 1643, column: 37, scope: !2864, atomGroup: 44, atomRank: 1)
!2867 = !DILocation(line: 1644, column: 37, scope: !2868)
!2868 = distinct !DILexicalBlock(scope: !2864, file: !2, line: 1643, column: 53)
!2869 = !DILocation(line: 1645, column: 33, scope: !2868)
!2870 = !DILocation(line: 1646, column: 43, scope: !2871)
!2871 = distinct !DILexicalBlock(scope: !2854, file: !2, line: 1646, column: 40)
!2872 = !DILocation(line: 1646, column: 52, scope: !2871, atomGroup: 45, atomRank: 2)
!2873 = !DILocation(line: 1646, column: 56, scope: !2871, atomGroup: 45, atomRank: 1)
!2874 = !DILocation(line: 1646, column: 94, scope: !2871)
!2875 = !DILocation(line: 1646, column: 60, scope: !2871)
!2876 = !DILocation(line: 1646, column: 60, scope: !2871, atomGroup: 46, atomRank: 2)
!2877 = !DILocation(line: 1646, column: 56, scope: !2871, atomGroup: 46, atomRank: 1)
!2878 = !DILocation(line: 1647, column: 45, scope: !2879, atomGroup: 47, atomRank: 1)
!2879 = distinct !DILexicalBlock(scope: !2871, file: !2, line: 1646, column: 111)
!2880 = !DILocation(line: 1648, column: 29, scope: !2879)
!2881 = !DILocation(line: 1652, column: 17, scope: !2739)
!2882 = !DILocation(line: 1653, column: 22, scope: !2739)
!2883 = !DILocation(line: 1653, column: 29, scope: !2739, atomGroup: 48, atomRank: 1)
!2884 = !DILocation(line: 1654, column: 17, scope: !2739, atomGroup: 49, atomRank: 1)
!2885 = !DILocation(line: 1656, column: 21, scope: !2886)
!2886 = distinct !DILexicalBlock(scope: !2739, file: !2, line: 1656, column: 21)
!2887 = !DILocation(line: 1656, column: 21, scope: !2886, atomGroup: 50, atomRank: 2)
!2888 = !DILocation(line: 1656, column: 21, scope: !2886, atomGroup: 50, atomRank: 1)
!2889 = !DILocation(line: 1657, column: 21, scope: !2890)
!2890 = distinct !DILexicalBlock(scope: !2886, file: !2, line: 1656, column: 46)
!2891 = !DILocation(line: 1658, column: 17, scope: !2890)
!2892 = !DILocation(line: 1661, column: 21, scope: !2893)
!2893 = distinct !DILexicalBlock(scope: !2739, file: !2, line: 1661, column: 21)
!2894 = !DILocation(line: 1661, column: 21, scope: !2893, atomGroup: 52, atomRank: 2)
!2895 = !DILocation(line: 1661, column: 21, scope: !2893, atomGroup: 52, atomRank: 1)
!2896 = !DILocation(line: 1663, column: 88, scope: !2897)
!2897 = distinct !DILexicalBlock(scope: !2898, file: !2, line: 1663, column: 21)
!2898 = distinct !DILexicalBlock(scope: !2893, file: !2, line: 1661, column: 46)
!2899 = !DILocation(line: 1663, column: 61, scope: !2897)
!2900 = !DILocation(line: 1665, column: 21, scope: !2898)
!2901 = !DILocation(line: 1666, column: 17, scope: !2898)
!2902 = !DILocation(line: 1667, column: 21, scope: !2738)
!2903 = !DILocation(line: 1667, column: 21, scope: !2738, atomGroup: 53, atomRank: 2)
!2904 = !DILocation(line: 1667, column: 21, scope: !2738, atomGroup: 53, atomRank: 1)
!2905 = !DILocation(line: 1670, column: 25, scope: !2735)
!2906 = !DILocation(line: 1670, column: 25, scope: !2735, atomGroup: 54, atomRank: 2)
!2907 = !DILocation(line: 0, scope: !2735)
!2908 = !DILocation(line: 1670, column: 25, scope: !2735, atomGroup: 54, atomRank: 1)
!2909 = !DILocation(line: 0, scope: !2743)
!2910 = !DILocation(line: 1670, column: 157, scope: !2743, atomGroup: 57, atomRank: 2)
!2911 = !DILocation(line: 1670, column: 166, scope: !2743, atomGroup: 55, atomRank: 2)
!2912 = !DILocation(line: 0, scope: !2734)
!2913 = !DILocation(line: 1670, column: 246, scope: !2734)
!2914 = !DILocation(line: 1670, column: 48, scope: !2735)
!2915 = !DILocation(line: 1671, column: 79, scope: !2747, atomGroup: 59, atomRank: 2)
!2916 = !DILocation(line: 0, scope: !2747)
!2917 = !DILocation(line: 1671, column: 115, scope: !2747)
!2918 = !DILocation(line: 1675, column: 21, scope: !2737)
!2919 = !DILocation(line: 1676, column: 17, scope: !2737)
!2920 = !DILocation(line: 1677, column: 17, scope: !2739)
!2921 = !DILocation(line: 1678, column: 17, scope: !2739)
!2922 = !DILocation(line: 1679, column: 17, scope: !2739, atomGroup: 61, atomRank: 1)
!2923 = !DILocation(line: 1681, column: 9, scope: !2740)
!2924 = !DILocation(line: 1682, column: 9, scope: !2740)
!2925 = !DILocation(line: 1683, column: 9, scope: !2740)
!2926 = !DILocation(line: 1684, column: 9, scope: !2740)
!2927 = !DILocation(line: 1685, column: 9, scope: !2740)
!2928 = !DILocation(line: 1686, column: 9, scope: !2740)
!2929 = !DILocation(line: 1687, column: 9, scope: !2740)
!2930 = !DILocation(line: 1688, column: 9, scope: !2740)
!2931 = !DILocation(line: 1689, column: 9, scope: !2740)
!2932 = !DILocation(line: 1690, column: 9, scope: !2740)
!2933 = !DILocation(line: 1691, column: 9, scope: !2740)
!2934 = !DILocation(line: 1692, column: 9, scope: !2740)
!2935 = !DILocation(line: 1694, column: 15, scope: !2936, atomGroup: 62, atomRank: 1)
!2936 = distinct !DILexicalBlock(scope: !2710, file: !2, line: 1694, column: 9)
!2937 = !DILocation(line: 1695, column: 13, scope: !2938)
!2938 = distinct !DILexicalBlock(scope: !2939, file: !2, line: 1695, column: 13)
!2939 = distinct !DILexicalBlock(scope: !2936, file: !2, line: 1694, column: 21)
!2940 = !DILocation(line: 1695, column: 13, scope: !2938, atomGroup: 63, atomRank: 2)
!2941 = !DILocation(line: 1695, column: 13, scope: !2938, atomGroup: 63, atomRank: 1)
!2942 = !DILocation(line: 1696, column: 13, scope: !2943)
!2943 = distinct !DILexicalBlock(scope: !2938, file: !2, line: 1695, column: 42)
!2944 = !DILocation(line: 1697, column: 9, scope: !2943)
!2945 = !DILocation(line: 1698, column: 13, scope: !2946)
!2946 = distinct !DILexicalBlock(scope: !2939, file: !2, line: 1698, column: 13)
!2947 = !DILocation(line: 1698, column: 13, scope: !2946, atomGroup: 64, atomRank: 2)
!2948 = !DILocation(line: 1698, column: 13, scope: !2946, atomGroup: 64, atomRank: 1)
!2949 = !DILocation(line: 1699, column: 13, scope: !2950)
!2950 = distinct !DILexicalBlock(scope: !2946, file: !2, line: 1698, column: 42)
!2951 = !DILocation(line: 1700, column: 9, scope: !2950)
!2952 = !DILocation(line: 1701, column: 13, scope: !2953)
!2953 = distinct !DILexicalBlock(scope: !2939, file: !2, line: 1701, column: 13)
!2954 = !DILocation(line: 1701, column: 13, scope: !2953, atomGroup: 65, atomRank: 2)
!2955 = !DILocation(line: 1701, column: 13, scope: !2953, atomGroup: 65, atomRank: 1)
!2956 = !DILocation(line: 1702, column: 13, scope: !2957)
!2957 = distinct !DILexicalBlock(scope: !2953, file: !2, line: 1701, column: 42)
!2958 = !DILocation(line: 1703, column: 18, scope: !2957)
!2959 = !DILocation(line: 1703, column: 25, scope: !2957, atomGroup: 66, atomRank: 1)
!2960 = !DILocation(line: 1704, column: 9, scope: !2957)
!2961 = !DILocation(line: 1705, column: 13, scope: !2962)
!2962 = distinct !DILexicalBlock(scope: !2939, file: !2, line: 1705, column: 13)
!2963 = !DILocation(line: 1705, column: 13, scope: !2962, atomGroup: 67, atomRank: 2)
!2964 = !DILocation(line: 1705, column: 13, scope: !2962, atomGroup: 67, atomRank: 1)
!2965 = !DILocation(line: 1706, column: 13, scope: !2966)
!2966 = distinct !DILexicalBlock(scope: !2962, file: !2, line: 1705, column: 42)
!2967 = !DILocation(line: 1707, column: 9, scope: !2966)
!2968 = !DILocation(line: 1710, column: 13, scope: !2969)
!2969 = distinct !DILexicalBlock(scope: !2970, file: !2, line: 1710, column: 13)
!2970 = distinct !DILexicalBlock(scope: !2971, file: !2, line: 1709, column: 21)
!2971 = distinct !DILexicalBlock(scope: !2710, file: !2, line: 1709, column: 9)
!2972 = !DILocation(line: 1710, column: 38, scope: !2969, atomGroup: 69, atomRank: 2)
!2973 = !DILocation(line: 1710, column: 38, scope: !2969, atomGroup: 69, atomRank: 1)
!2974 = !DILocation(line: 1711, column: 18, scope: !2975)
!2975 = distinct !DILexicalBlock(scope: !2969, file: !2, line: 1710, column: 47)
!2976 = !DILocation(line: 1711, column: 30, scope: !2975, atomGroup: 70, atomRank: 1)
!2977 = !DILocation(line: 1712, column: 9, scope: !2975)
!2978 = !DILocation(line: 1714, column: 1, scope: !2710, atomGroup: 71, atomRank: 1)
!2979 = !DISubprogram(name: "BtlAnim_EnableHandle", scope: !2, file: !2, line: 70, type: !406, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2980 = !DISubprogram(name: "BtlChar_RequestPlaceOnPath", scope: !2, file: !2, line: 69, type: !406, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2981 = !DISubprogram(name: "BtlInput_IsPressed", scope: !2, file: !2, line: 67, type: !400, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2982 = !DISubprogram(name: "BtlCharSnd_PlayCommonFar", scope: !2, file: !2, line: 68, type: !351, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2983 = !DISubprogram(name: "BtlAct_GetRequested", scope: !2, file: !2, line: 71, type: !345, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
